"""Genera ER desde el catálogo exportado por pruebas y el informe PDF final.
Requiere Graphviz y reportlab. No conecta ni modifica bases de datos.
"""
from pathlib import Path
import json,re,html,subprocess
from reportlab.platypus import SimpleDocTemplate,Paragraph,Spacer,Table,TableStyle,PageBreak,Image
from reportlab.lib.styles import getSampleStyleSheet,ParagraphStyle
from reportlab.lib import colors
from reportlab.lib.enums import TA_LEFT
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
# Incrustar TTF evita sustituciones de fuente con métricas incompatibles.
for face,query in [('Times-Roman','Liberation Serif:style=Regular'),('Times-Bold','Liberation Serif:style=Bold')]:
    fontfile=subprocess.check_output(['fc-match','-f','%{file}',query],text=True)
    pdfmetrics.registerFont(TTFont(face,fontfile))
D=Path(__file__).resolve().parent
schema=json.loads((D/'evidencias/esquema.json').read_text())
rollback=json.loads((D/'evidencias/rollback-pago.json').read_text())
results=json.loads((D/'evidencias/resultados-http.json').read_text())
browser=json.loads((D/'evidencias/resultado-interfaz.json').read_text())

def keys(t,kind):
    out=[]
    for c in t['restricciones'] or []:
        if c['tipo']==kind:
            m=re.search(r'\(([^)]+)\)',c['definicion'])
            if m:out.append([s.strip() for s in m[1].split(',')])
    return out

def diagram(filename,tables,full=True):
    names={t['table_name'] for t in tables}
    lines=['digraph ER {','graph [rankdir=LR, bgcolor="white", nodesep=0.45, ranksep=1.8, splines=polyline, pad=0.3, label="Transporte Manints: catálogo PostgreSQL real | PK / FK / UQ", labelloc=t, fontname="DejaVu Sans", fontsize=18];','node [shape=plain,fontname="DejaVu Sans",fontsize=10];','edge [fontname="DejaVu Sans",fontsize=9,color="#607485",arrowsize=0.7,labeldistance=2.4];']
    if not full:lines[1]=lines[1].replace('rankdir=LR','rankdir=TB').replace('ranksep=1.8','ranksep=0.6')
    edges=[]
    for t in tables:
        name=t['table_name'];pk=set(sum(keys(t,'p'),[]));fk=set(sum(keys(t,'f'),[]));uq=keys(t,'u');uc=set(sum(uq,[]));columns=t['columnas']
        if not full:columns=[c for c in columns if c['nombre'] in pk|fk]
        bg='#fff2cc' if name.startswith('audit_') else '#e6f1f8' if name=='api_idempotencia' else '#edf4ef'
        rows=[f'<TR><TD COLSPAN="2" BGCOLOR="{bg}"><B>{name}</B></TD></TR>']
        for c in columns:
            field=c['nombre'];tags=' '.join(k for k,b in [('PK',field in pk),('FK',field in fk),('UQ',field in uc)] if b)
            desc=html.escape(field)+(' ?' if c['nullable']=='YES' else '')
            rows.append(f'<TR><TD ALIGN="LEFT">{desc}</TD><TD ALIGN="LEFT">{tags}</TD></TR>')
        lines.append(f'"{name}" [label=<<TABLE BORDER="1" CELLBORDER="0" CELLSPACING="0" CELLPADDING="4">'+''.join(rows)+'</TABLE>>];')
        for c in t['restricciones'] or []:
            if c['tipo']!='f':continue
            m=re.search(r'FOREIGN KEY \(([^)]+)\) REFERENCES (?:public\.)?(\w+)\(([^)]+)\)',c['definicion'])
            if not m or m[2] not in names:continue
            child=[v.strip() for v in m[1].split(',')];head='0..1' if any(set(k)<=set(child) for k in [list(pk)]+uq if k) else '0..N'
            tail='1' if all(x['nullable']=='NO' for x in t['columnas'] if x['nombre'] in child) else '0..1'
            edges.append(f'"{m[2]}" -> "{name}" [label="{m[1]}",taillabel="{tail}",headlabel="{head}"];')
    lines+=edges+['}'];dot=D/(filename+'.dot');dot.write_text('\n'.join(lines))
    subprocess.run(['dot','-Tsvg',str(dot),'-o',str(D/(filename+'.svg'))],check=True)
    subprocess.run(['dot','-Tpdf',str(dot),'-o',str(D/(filename+'.pdf'))],check=True)
    if not full:subprocess.run(['dot','-Tpng','-Gdpi=110',str(dot),'-o',str(D/(filename+'.png'))],check=True)

diagram('diagrama-er',schema)
core={'solicitud','bodega','cotizacion_solicitud','pago_proveedor','manifiesto','ruta','ruta_segmento','liquidacion_conductor','liquidacion_tractocamion','liquidacion_semirremolque'}
diagram('resumen-er',[t for t in schema if t['table_name'] in core],False)
model=['# Modelo relacional verificado','',f'Catálogo exportado por la instalación temporal: {len(schema)} tablas (29 operativas, 24 auditorías y api_idempotencia). El SVG/PDF completo muestra todas las columnas y señala PK, FK y UQ.','', 'Las cardinalidades representan las restricciones reales: una FK NOT NULL exige un padre por fila; una FK nullable permite 0..1. El extremo hijo es 0..1 si la FK es única y 0..N en otro caso. Una FK no obliga al padre a tener hijos. Las tablas de auditoría histórica sin FK no se dibujan con una FK ficticia. Solo audit_multa conserva la relación física indicada por el DDL.','', 'api_idempotencia tiene PK compuesta (cedula, clave), RLS por identidad y no es un recurso comercial. Conserva su independencia de la ficha usuario; no tiene una FK que el DDL no declare.','', '[Diagrama completo](diagrama-er.svg) y [PDF vectorial](diagrama-er.pdf).','']
for t in schema:
    model+=['## '+t['table_name'],'','| Columna | Tipo | Nullable | Claves |','|---|---|---|---|']
    for c in t['columnas']:
        name=c['nombre'];tags=[tag for kind,tag in [('p','PK'),('f','FK'),('u','UQ')] if any(name in k for k in keys(t,kind))]
        model.append(f"| {name} | {c['tipo']} | {c['nullable']} | {', '.join(tags)} |")
    model+=['']+[ '- '+c['definicion'] for c in t['restricciones'] or [] if c['tipo'] in ('p','f','u','c')]+['']
(D/'MODELO.md').write_text('\n'.join(model))
uses=[('RF-01','Registrar solicitud','Gerente','Registra carga, origen y destino mediante procedimiento; deja la solicitud pendiente.'),('RF-02','Crear cotización','Analista','Calcula tarifa por peso y distancia y actualiza la solicitud a cotizada.'),('RF-03','Confirmar pago (principal)','Gerente / admin','Guarda pago realizado y estado pagada conjuntamente; revierte todo ante un fallo.'),('RF-04','Aceptar cotización','Analista','Actualiza una cotización visible antes de confirmar su pago.'),('RF-05','Programar manifiesto','Administrador','Asigna pago, conductor, ruta y equipos sin ocupaciones incompatibles.'),('RF-06','Finalizar viaje','Administrador','Actualiza el manifiesto y sus datos de cierre.'),('RF-07','Liquidar conductor','Administrador','Calcula comisión, descuentos y neto de un manifiesto finalizado.'),('RF-08','Liquidar equipos','Administrador','Genera liquidaciones de tractocamión y semirremolque sin duplicarlas.'),('RF-09','Consultar vehículos propios','Propietario','Consulta y actualiza las columnas autorizadas de sus equipos.'),('RF-10','Consultar viajes propios','Conductor','Consulta los manifiestos asignados a su cédula.'),('RF-11','Gestionar rutas','Gestor de rutas','Crea, consulta, modifica y elimina rutas y segmentos permitidos.'),('RF-12','Consultar auditoría','Sudo / rol autorizado','Consulta cambios, momento y actor sin modificar el historial.'),('RF-13','Consultar disponibilidad','Rol autorizado','Consulta la proyección con JOINs limitada por identidad.'),('RF-14','Consultar segmentos por ruta','Rol autorizado','Obtiene rutas visibles y cantidad de segmentos con subconsulta.'),('RF-15','Registrar salario base','Administrador','Registra vigencias salariales sin superposición.')]
ok=sum(x['passed'] for x in results)
sections=[]
sections.append(('Descripción del sistema',[
('p','Transporte Manints gestiona el transporte de carga desde la solicitud hasta la liquidación. Centraliza referencias comerciales y recursos operativos para evitar pagos parciales, asignaciones incompatibles y cálculos manuales inconsistentes.'),
('p','Los gerentes registran solicitudes y confirman pagos de su bodega; los analistas cotizan; los administradores programan viajes y liquidaciones; los propietarios consultan sus equipos; los conductores consultan sus viajes; los gestores mantienen rutas y Sudo dispone de consulta global conforme a permisos.'),
('p','El sistema usa Java 17+, Spring Boot, Spring MVC, JdbcTemplate y PostgreSQL. La interfaz web se sirve desde la API. Cada petición conecta con el usuario PostgreSQL autenticado para conservar RLS y auditoría por identidad.'),
('p','Integrante único: Josué Urrego López, código 20222020131. Responsable de análisis, modelo, SQL, API, interfaz, pruebas y documentación. Fecha: 1 de diciembre de 2026.'),
('p','Se conservan 53 tablas del modelo y se añade una tabla técnica de idempotencia. Existen 29 recursos CRUD, 24 auditorías de consulta, tres endpoints que llaman procedimientos y dos reportes demostrativos.'),
('p','Alcance: la interfaz incluye acceso separado por cédula y contraseña, bandejas y mapa navegable. El mapa no es un editor BPMN. El cálculo de rutas con Neo4j queda fuera del flujo REST final; el material NoSQL se conserva por separado.')]))
sections.append(('Casos de uso', [('table',[['Código / caso','Actor y comportamiento']]+[[f'{a}. {b}',f'{c}. {e}'] for a,b,c,e in uses])]))
sections.append(('Modelo entidad-relación',[
('p','El diagrama completo se genera del catálogo PostgreSQL exportado por la instalación probada. Contiene las 54 tablas, sus columnas, PK, FK, UNIQUE y cardinalidades físicas. Los archivos diagrama-er.svg y diagrama-er.pdf son ampliables y forman parte del entregable.'),
('image','resumen-er.png'),
('p','Resumen del flujo comercial, operativo y financiero. Para leer todas las tablas, abrir el diagrama completo; este esquema es una vista parcial del flujo.'),
('p','Una FK no nula implica un padre por fila; una FK única limita a un hijo por padre. Sin UNIQUE hay 0..N hijos. Las auditorías históricas sin FK no se dibujan como relaciones físicas. audit_multa conserva la FK declarada en el DDL.'),
('p','api_idempotencia se identifica por (cedula, clave), conserva huella/respuesta y tiene RLS propio. No altera las claves de las entidades del dominio. MODELO.md documenta cada columna y restricción del catálogo real.')]))
sections.append(('Procedimientos, triggers y seguridad',[
('table',[['Objeto','Propósito y ejecución'],['sp_registrar_solicitud','RF-01: valida referencias, peso, descripción y fechas; inserta solicitud. SECURITY INVOKER.'],['sp_crear_cotizacion','RF-02: bloquea solicitud pendiente, inserta cotización calculada y cambia solicitud a cotizada.'],['sp_confirmar_pago','RF-03: verifica actor/bodega, bloquea cotización, proveedor y pago; guarda pago y estado pagada.'],['BEFORE analista activo','Rechaza el INSERT o cambio de analista si su ficha no existe o está inactiva; se demuestra mediante HTTP.'],['AFTER auditoría','Inserta datos anteriores/nuevos en otra tabla, con session_user como actor y dentro de la misma transacción.']]),
('p','Los tres procedimientos se invocan con CALL parametrizado desde JdbcTemplate. Los errores RAISE EXCEPTION de negocio llegan como 400 con su mensaje; un registro ajeno/no visible devuelve 404 y las restricciones devuelven 409.'),
('p','transporte_operador y transporte_auditor son roles NOLOGIN, sin miembros ni privilegios administrativos ni BYPASSRLS. Las rutinas definer usan nombres calificados, search_path fijo y session_user para autorizar. PUBLIC no tiene EXECUTE. El gerente no recibe escritura genérica sobre pagos.'),
('p','Las reglas complejas de manifiestos y liquidaciones permanecen en Java. La integración de procedimientos cumple el requisito académico sin trasladar toda la aplicación a PostgreSQL.')]))
sections.append(('Diseño transaccional del caso principal',[
('p','Se conserva RF-03 Confirmar pago de la segunda entrega. POST /operaciones/confirmar-pago recibe idCotizacion y NIT opcional. El servicio @Transactional envuelve CALL, la reserva idempotente, el resultado y la auditoría. No hay COMMIT dentro del procedimiento.'),
('table',[['Orden','Operación'],['1','Reservar clave idempotente por actor y comprobar que el cuerpo coincide.'],['2','Validar sesión activa gerente/admin y bloquear cotización con FOR UPDATE OF c.'],['3','Verificar bodega, estado aceptada y proveedor correspondiente.'],['4','Leer proveedor activo con FOR SHARE y bloquear pago existente con FOR UPDATE.'],['5','Insertar o actualizar pago realizado, cambiar cotización a pagada y ejecutar AFTER.'],['6','Guardar respuesta idempotente y confirmar; ante excepción revertir todos los cambios.']]),
('p','La transacción es SERIALIZABLE. El orden del caso principal es cotización → proveedor → pago. Dos confirmaciones concurrentes se serializan o provocan 40001; el servicio reintenta la transacción completa hasta tres veces. Solo reintenta 40001/40P01. UNIQUE(id_cotizacion) protege además la rama de INSERT.'),
('p','La prueba concurrente usa dos cuentas autorizadas, espera exactamente un 200, un 400 y un solo pago. Una repetición con la misma Idempotency-Key devuelve la respuesta guardada; con otra clave ve la cotización pagada y se rechaza. El detalle está en TRANSACCION.md.')]))
b=rollback['antes'];a=rollback['despues']
sections.append(('Evidencia real de rollback',[
('p','La prueba instala únicamente en el clúster temporal un CHECK que prohíbe cambiar una cotización concreta a pagada. El procedimiento ya escribió el pago cuando falla la actualización de cotización. Se verifica el estado completo antes y después, no solo el código HTTP.'),
('table',[['Dato','Antes','Después del fallo'],['Cotización',str(b['cotizacion']['id_cotizacion']),str(a['cotizacion']['id_cotizacion'])],['Estado',b['cotizacion']['estado_cotizacion'],a['cotizacion']['estado_cotizacion']],['Pagos de esa cotización',str(len(b['pagos'])),str(len(a['pagos']))],['Filas de auditoría',str(b['auditorias']),str(a['auditorias'])],['Reserva idempotente residual','0',str(rollback['idempotencia_residual'])],['Respuesta HTTP','—',str(rollback['http']['estado'])]]),
('p','Respuesta: '+rollback['http']['respuesta']['error']+'. Los objetos JSON antes/después son iguales. El archivo evidencias/rollback-pago.json conserva los datos completos y rollback_verificado=true.'),
('image','evidencias/pago-rollback.png'),
('p','La interfaz también ejecuta el caso con éxito y muestra el mensaje de una nueva confirmación inválida. No existe un parámetro de simulación de fallos en la API; la restricción se crea solo por las herramientas de prueba.')]))
sections.append(('API, interfaz, consultas e índices',[
('table',[['Método y ruta','Comportamiento'],['POST /operaciones/solicitudes','RF-01 mediante CALL, devuelve 201.'],['POST /operaciones/cotizaciones','RF-02 mediante CALL, devuelve 201.'],['POST /operaciones/confirmar-pago','RF-03 mediante CALL, devuelve 200.'],['GET /reportes/rutas','Subconsulta correlacionada que cuenta segmentos por ruta.'],['GET /reportes/disponibilidad','Consulta la VIEW disponibilidad_manifiestos con JOINs y filtro por session_user.'],['GET /api/operaciones','Devuelve capacidades efectivas EXECUTE/SELECT.'],['GET/POST/PUT/DELETE /recurso','29 entidades operativas; auditorías solo GET.']]),
('p','Los códigos son 200/201/204 al completar; 400 en entrada o regla de negocio; 401 sin credenciales válidas; 403 sin permiso; 404 no encontrado/no visible; 409 en CHECK, NOT NULL, UNIQUE, FK o conflicto. El contexto SQL y las contraseñas no se exponen.'),
('p','La interfaz consume HTTP, no la base directamente. El acceso tiene dos pantallas y presenta bandejas, CRUD, formularios de los tres casos de uso, reportes y errores del servidor según permisos. Las credenciales se conservan solo en memoria y se descartan al salir.'),
('p','Índices comentados: ix_cotizacion_solicitud_id_solicitud para búsquedas comerciales por solicitud; ix_manifiesto_conductor_inicio para viajes/ocupación por conductor y fecha; ix_tractocamion_propietario para equipos propios. No se cuentan como sustituto los índices implícitos de PK/UNIQUE.')]))
sections.append(('Instalación, pruebas y trazabilidad',[
('p','En una base vacía, ejecutar con cuenta de instalación SUPERUSER: psql -X -v ON_ERROR_STOP=1 -d manints_pruebas -f sql/00_instalar.sql. Los once scripts numerados referencian los maestros conservados: estructura, datos, roles, RLS, normalización, auditoría, funciones, cuentas, vista/backend, procedimientos y índices. No incluyen limpieza ni restauración.'),
('p','Configurar TRANSPORTE_DB_URL con JDBC a esa base y esquema public. En API ejecutar mvn spring-boot:run y abrir http://127.0.0.1:8080/. PORT y TRANSPORTE_BIND permiten cambiar puerto y escucha. Las cuentas sintéticas están en API/GUIA_PRUEBAS.md.'),
('p',f'Última evidencia incluida: {ok}/{len(results)} comprobaciones HTTP/SQL correctas y {len(browser["comprobaciones"])} grupos de comprobaciones de navegador, sin errores JavaScript. Incluyen instalación, recursos CRUD, RLS, procedimientos, BEFORE/AFTER, vista, subconsulta, índices, idempotencia, concurrencia y rollback desde HTTP e interfaz.'),
('p','Reproducir: preparar dependencias Maven y ejecutar python3 API/tests/integracion.py --interfaz. Requiere herramientas PostgreSQL, JDK y Playwright/Chromium. Compila e instala en directorios temporales, con puertos 55448/18092, y detiene ambos servicios al terminar. No abre transporte.'),
('p','REQUISITOS.md mapea R1–R9 a archivos y evidencias. Los resultados JSON y capturas seleccionadas están en docs/evidencias. El catálogo usado para generar el ER está en evidencias/esquema.json. La prueba de rollback no se instala en el entorno de aplicación.')]))
sections.append(('Entrega y sustentación',[
('p','Repositorio de entrega: https://github.com/PL-Ticonsky/transporte-manincs. Conserva el historial anterior y añade cambios reales por componente. No se alteran fechas, no se atribuyen autores ficticios ni se divide el trabajo para aparentar participación de otras personas.'),
('p','Autor único: Josué Urrego López. El enunciado indica grupos de 2–5 estudiantes; este entregable declara su autoría real y la aceptación del formato individual corresponde al docente. La entrega se solicita para el 1 de diciembre de 2026 antes de las 11:59 p. m.'),
('p','La sustentación dura 15 minutos: 7 de demostración y 8 de preguntas. Guion: mostrar CRUD, registrar/cotizar, confirmar pago exitoso, repetir con fallo intermedio y consultar antes/después en DBeaver/pgAdmin; después explicar BEFORE, AFTER, vista, subconsulta, índices y concurrencia.'),
('p','Preparar entorno aislado: python3 API/tests/demostracion.py. La herramienta ejecuta pruebas, mantiene una API temporal e imprime URL, conexión e IDs de las cotizaciones de éxito y rollback. Ctrl+C detiene sus procesos. No usar los CHECK de demostración en una base de trabajo.'),
('p','Josué debe poder explicar CALL y FUNCTION, rollback, bloqueos de fila, SERIALIZABLE, reintentos, idempotencia, GRANT/RLS, roles definer y la propagación de errores. El uso de IA está permitido por el enunciado, pero la comprensión del código y las respuestas de sustentación son responsabilidad del autor.'),
('p','Fuentes del entregable: enunciado BDAvanzadas_ProyectoFinal(1).docx; Entrega2.pdf del proyecto; scripts maestros y código fuente; resultados de la instalación temporal. Las evidencias incluidas proceden de ejecuciones reales.')]))
styles=getSampleStyleSheet();styles.add(ParagraphStyle(name='BodyTM',fontName='Times-Roman',fontSize=12,leading=15,spaceAfter=10));styles.add(ParagraphStyle(name='HeadTM',fontName='Times-Bold',fontSize=17,leading=21,spaceAfter=15));styles.add(ParagraphStyle(name='CellTM',fontName='Times-Roman',fontSize=10,leading=12));styles.add(ParagraphStyle(name='SmallTM',fontName='Times-Roman',fontSize=9,leading=12))
W=468
flow=[];md=['# Proyecto final: Transporte Manints','']
for number,(title,items) in enumerate(sections,1):
    if number>1:flow.append(PageBreak())
    flow.append(Paragraph(html.escape(title),styles['HeadTM']));md+=['## '+title,'']
    for kind,value in items:
        if kind=='p':flow.append(Paragraph(html.escape(value),styles['BodyTM']));md+=[value,'']
        elif kind=='table':
            n=len(value[0]);widths=[W*.31,W*.69] if n==2 else [W*.45,W*.275,W*.275]
            data=[[Paragraph(html.escape(str(c)),styles['CellTM']) for c in row] for row in value]
            t=Table(data,colWidths=widths,hAlign='LEFT',repeatRows=1);t.setStyle(TableStyle([('VALIGN',(0,0),(-1,-1),'TOP'),('BACKGROUND',(0,0),(-1,0),colors.HexColor('#e9edf0')),('GRID',(0,0),(-1,-1),.4,colors.HexColor('#d9d9d9')),('LEFTPADDING',(0,0),(-1,-1),7),('RIGHTPADDING',(0,0),(-1,-1),7),('TOPPADDING',(0,0),(-1,-1),6),('BOTTOMPADDING',(0,0),(-1,-1),6)]));flow+=[t,Spacer(1,12)]
            md+=['| '+' | '.join(value[0])+' |','|'+'---|'*n]+['| '+' | '.join(str(c) for c in row)+' |' for row in value[1:]]+['']
        elif kind=='image':
            path=D/value;img=Image(str(path));scale=min(W/img.imageWidth,(280 if value=='resumen-er.png' else 205)/img.imageHeight);img.drawWidth=img.imageWidth*scale;img.drawHeight=img.imageHeight*scale;flow+=[img,Spacer(1,12)];md+=[f'![{title}]({value})','']

def footer(canvas,doc):
    canvas.setFont('Times-Roman',9);canvas.drawString(72,40,'Transporte Manints — Proyecto final — 1 de diciembre de 2026');canvas.drawRightString(540,40,str(doc.page))
pdf=SimpleDocTemplate(str(D/'Proyecto_Final_Transporte_Manints.pdf'),pagesize=(612,792),rightMargin=72,leftMargin=72,topMargin=65,bottomMargin=60,title='Transporte Manints — Proyecto final',author='Josué Urrego López')
pdf.build(flow,onFirstPage=footer,onLaterPages=footer)
(D/'PROYECTO_FINAL.md').write_text('\n'.join(md))
print('Generados ER y documento final')
