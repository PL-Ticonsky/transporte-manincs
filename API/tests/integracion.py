#!/usr/bin/env python3
"""Pruebas HTTP con PostgreSQL temporal. Nunca abre la base de trabajo.
Requiere Java 17+, PostgreSQL (initdb/psql/pg_ctl) y dependencias Maven locales.
Ejecutar desde cualquier carpeta: python3 API/tests/integracion.py
"""
from pathlib import Path
import subprocess,json,os,secrets,time,urllib.request,urllib.error,base64,uuid,concurrent.futures,tempfile,argparse,shutil,sys
args=argparse.ArgumentParser()
args.add_argument('--puerto-api',type=int,default=18092)
args.add_argument('--puerto-db',type=int,default=55448)
args.add_argument('--demostracion',action='store_true',help='Mantiene el entorno temporal hasta Ctrl+C')
args.add_argument('--sql-root',type=Path,help='Carpeta de los SQL maestros; por defecto, SQL junto a API')
args.add_argument('--interfaz',action='store_true',help='Ejecuta también las pruebas Playwright dentro del entorno temporal')
options=args.parse_args()
API=Path(__file__).resolve().parents[1]
SQL=options.sql_root or API.parent/'SQL'
if not (SQL/'DDL/2. DDL.sql').exists():raise SystemExit('No se encontraron los SQL maestros. Usa --sql-root.')
URL=f'http://127.0.0.1:{options.puerto_api}'
ROOT=Path(tempfile.mkdtemp(prefix='manints-integracion-'))
PG=ROOT/'pgdata'
BASE=['psql','-U','manints_pruebas_admin','-X','-h',str(ROOT),'-p',str(options.puerto_db),'-d','backend_prueba','-v','ON_ERROR_STOP=1','-At']
RESULTS=[]
proc=None
# Se compila fuera del repositorio. No se instalan librerias ni se modifican datos existentes.
repo=Path.home()/'.m2/repository'
groups=['org/springframework','org/slf4j','ch/qos/logback','org/apache/tomcat','com/fasterxml','tools/jackson','com/zaxxer','io/micrometer','jakarta','org/apache/logging/log4j','org/jspecify','org/postgresql','org/yaml','commons-logging']
jars=[str(f) for g in groups for f in (repo/g).rglob('*.jar') if not f.name.endswith(('-sources.jar','-javadoc.jar')) and '/1.7.36/' not in str(f) and 'maven-plugin' not in str(f)]
if not jars:raise SystemExit('Descarga primero las dependencias: mvn dependency:go-offline desde API.')
(ROOT/'classpath.txt').write_text(':'.join(jars));(ROOT/'classes').mkdir()
subprocess.run(['javac','--release','17','-parameters','-cp',':'.join(jars),'-d',str(ROOT/'classes')]+[str(f) for f in (API/'src/main/java').rglob('*.java')],check=True)
def sql(q):
 r=subprocess.run(BASE,input=q,capture_output=True,text=True)
 if r.returncode:raise RuntimeError(r.stderr)
 return r.stdout.strip()
def request(method,path,body=None,user='manints_pruebas_admin',password=None,key=None):
 if password is None:password=SECRET if user=='manints_pruebas_admin' else '123'
 headers={'Content-Type':'application/json'}
 if user is not None:headers['Authorization']='Basic '+base64.b64encode((user+':'+password).encode()).decode()
 if key is not None:headers['Idempotency-Key']=str(key)
 req=urllib.request.Request(URL+path,method=method,headers=headers,data=None if body is None else json.dumps(body).encode())
 try:
  with urllib.request.urlopen(req,timeout=20) as r:status=r.status;raw=r.read().decode()
 except urllib.error.HTTPError as r:status=r.code;raw=r.read().decode()
 try:data=json.loads(raw) if raw else None
 except:data=raw[:200]
 return status,data
def check(name,method,path,body=None,status=200,user='manints_pruebas_admin',password=None,key=None,predicate=None):
 actual,data=request(method,path,body,user,password,key)
 ok=actual==status and (predicate is None or predicate(data))
 RESULTS.append(dict(test=name,passed=ok,status=actual,expected=status,response=data))
 print(('OK ' if ok else 'FALLO ')+name+': '+str(actual)+' '+(json.dumps(data,ensure_ascii=False)[:250] if not ok else ''),flush=True)
 return data


try:
    subprocess.run(['initdb','-U','manints_pruebas_admin','-D',str(PG),'--auth-local=trust','--auth-host=scram-sha-256','--no-locale','-E','UTF8'],stdout=(ROOT/'initdb.log').open('w'),stderr=subprocess.STDOUT,check=True)
    subprocess.run(['pg_ctl','-D',str(PG),'-l',str(ROOT/'postgres.log'),'-o',f'-k {ROOT} -p {options.puerto_db} -h 127.0.0.1','-w','start'],check=True)
    subprocess.run(['createdb','-U','manints_pruebas_admin','-h',str(ROOT),'-p',str(options.puerto_db),'backend_prueba'],check=True)
    SECRET=secrets.token_hex(24)
    sql("ALTER ROLE manints_pruebas_admin PASSWORD '"+SECRET+"';")
    installer=API.parent/'sql/00_instalar.sql'
    if options.sql_root:
        wrapper=ROOT/'instalar.sql'
        content=chr(92)+'set ON_ERROR_STOP on'+chr(10)
        for entry in sorted((API.parent/'sql').glob('[0-9][0-9]_*.sql')):
            if entry.name.startswith('00_'):continue
            text=entry.read_text().replace('../SQL/',str(SQL.resolve())+'/').replace('../API/',str(API.resolve())+'/')
            content+=text
        wrapper.write_text(content);installer=wrapper
    r=subprocess.run(BASE+['-f',str(installer)],capture_output=True,text=True)
    (ROOT/'instalacion-completa.log').write_text(r.stdout+r.stderr)
    if r.returncode:raise RuntimeError(r.stderr)
    env=os.environ.copy();env.update(TRANSPORTE_DB_URL=f'jdbc:postgresql://127.0.0.1:{options.puerto_db}/backend_prueba?currentSchema=public&connectTimeout=5&socketTimeout=30',PORT=str(options.puerto_api))
    cp=str(ROOT/'classes')+':'+str(API/'src/main/resources')+':'+(ROOT/'classpath.txt').read_text()
    proc=subprocess.Popen(['java','-cp',cp,'com.transportemanints.TransporteManintsApplication'],stdout=(ROOT/'api.log').open('w'),stderr=subprocess.STDOUT,env=env,start_new_session=True)
    (ROOT/'api.pid').write_text(str(proc.pid))
    for i in range(40):
     if proc.poll() is not None:raise RuntimeError((ROOT/'api.log').read_text()[-6000:])
     try:
      with urllib.request.urlopen(URL+'/',timeout=1) as r:
       if r.status==200:break
     except Exception:time.sleep(.3)
    else:raise RuntimeError('La API no arranco')

    check('Sin credenciales','GET','/solicitudes',status=401,user=None)
    check('Clave incorrecta','GET','/api/sesion',status=401,user='1000000005',password='incorrecta')
    check('Cuenta inactiva','GET','/api/sesion',status=403,user='1000000018')
    for i in range(1,18):
     u=f'10000000{i:02d}';check('Sesion '+u,'GET','/api/sesion',user=u,predicate=lambda d,u=u:d['cedula']==u and 'clave' not in d)
    check('Conductor solo ve su usuario','GET','/usuarios',user='1000000005',predicate=lambda d:len(d)==1 and d[0]['cedula']=='1000000005' and 'passwordHash' not in d[0])
    check('Conductor manifiestos propios','GET','/manifiestos',user='1000000005',predicate=lambda d:[x['idManifiesto'] for x in d]==[1,3])
    check('Conductor no ve a otro','GET','/usuarios/1000000006',user='1000000005',status=404)
    check('Conductor no crea rutas','POST','/rutas',{'idMunicipioOrigen':1,'idMunicipioDestino':2},user='1000000005',status=403,key=uuid.uuid4())
    check('Conductor no cambia cedula','PUT','/usuarios/1000000005',{'cedula':'9999999999'},user='1000000005',status=403)
    catalog=check('Catalogo de 53 entidades','GET','/api/catalogo',user='1000000010',predicate=lambda d:len(d)==53)
    for entity in request('GET','/api/catalogo')[1]:
     check('Listar '+entity['tabla'],'GET',entity['ruta'],predicate=lambda d:isinstance(d,list))
    check('Auditoria no admite POST','POST','/auditorias/usuario',{},status=405)
    check('Paginacion limitada','GET','/solicitudes?limite=9999',status=400)
    check('Clave compuesta','GET','/segmentos-ruta/1/1',predicate=lambda d:d['ordenSegmento']==1)

    profile=check('Perfil propio','GET','/usuarios/1000000005',user='1000000005');profile['nombres']='  PRUEBA   API '
    check('Perfil actualiza columnas autorizadas','PUT','/usuarios/1000000005',profile,user='1000000005',predicate=lambda d:d['nombres']=='prueba api')
    RESULTS.append(dict(test='Auditoria conserva actor HTTP',passed=sql("SELECT count(*) FROM audit_usuario WHERE cedula_responsable='1000000005' AND datos_nuevos->>'nombres'='prueba api'")=='1'))

    body={'idBodegaOrigen':1,'idMunicipioDestino':5,'idTipoCarga':1,'pesoCargaKg':12.5,'descripcionMercancia':'alta-api'}
    key=uuid.uuid4();created=check('Gerente crea solicitud','POST','/solicitudes',body,user='1000000004',status=201,key=key)
    repeated=check('Repetir alta no duplica','POST','/solicitudes',body,user='1000000004',status=201,key=key,predicate=lambda d:d.get('idSolicitud')==created.get('idSolicitud'))
    check('Clave no se reutiliza con otro cuerpo','POST','/solicitudes',body|{'pesoCargaKg':13},user='1000000004',status=409,key=key)
    check('Gerente no inserta en bodega ajena','POST','/solicitudes',body|{'idBodegaOrigen':2},user='1000000004',status=404,key=uuid.uuid4())
    check('Rechazar peso negativo','POST','/solicitudes',body|{'pesoCargaKg':-4},user='1000000004',status=400,key=uuid.uuid4())
    quote=check('Analista crea cotizacion calculada','POST','/cotizaciones',{'idSolicitud':created.get('idSolicitud'),'distanciaEstimadaKm':10,'tarifaKgKm':2.5,'duracionEstimadaHoras':1},user='1000000002',status=201,key=uuid.uuid4(),predicate=lambda d:d['valorTotal']==312.5 and d['cedulaAnalista']=='1000000002')

    # Una sola cuenta temporal con ambos roles para el caso de uso conjunto.
    sql('GRANT analista TO "1000000004";')
    joint={'solicitud':body|{'descripcionMercancia':'rollback-http'},'cotizacion':{'tarifaKgKm':2,'distanciaEstimadaKm':10}}
    before=sql('SELECT count(*) FROM solicitud;')
    check('Error segundo INSERT revierte solicitud','POST','/solicitudes/con-cotizacion',joint,user='1000000004',status=400,key=uuid.uuid4())
    RESULTS.append(dict(test='Rollback real no deja solicitud',passed=sql('SELECT count(*) FROM solicitud;')==before))
    # Gerente 4 no es una fila de analista: la FK del segundo INSERT falla.
    sql("INSERT INTO analista(cedula) VALUES('1000000004');")
    check('Alta conjunta atomica','POST','/solicitudes/con-cotizacion',joint|{'solicitud':body|{'descripcionMercancia':'alta-conjunta'}},user='1000000004',status=201,key=uuid.uuid4())

    def paid_for(request_id):
     q=check('Cotizacion aceptada '+str(request_id),'POST','/cotizaciones',{'idSolicitud':request_id,'cedulaAnalista':'1000000002','tarifaKgKm':2,'distanciaEstimadaKm':10,'duracionEstimadaHoras':1,'estadoCotizacion':'aceptada'},status=201,key=uuid.uuid4())
     return check('Pago '+str(request_id),'POST','/pagos-proveedor',{'idCotizacion':q.get('idCotizacion'),'estadoPago':'realizado'},status=201,key=uuid.uuid4())
    payment1=paid_for(11);payment2=paid_for(12)
    from datetime import date,timedelta
    start=(date.today()+timedelta(days=30)).isoformat()
    end=(date.today()+timedelta(days=31)).isoformat()
    expiry=(date.today()+timedelta(days=400)).isoformat()
    sql("UPDATE conductor SET fecha_vencimiento_licencia='"+expiry+"' WHERE cedula='1000000005';")
    manifest={'idPagoProveedor':payment1.get('idPagoProveedor'),'idRuta':1,'placaTractocamion':'TRK005','placaSemirremolque':'SRM005','cedulaConductor':'1000000005','fechaInicio':start+'T08:00:00-05:00','fechaFinalizacion':end+'T08:00:00-05:00','estadoManifiesto':'programado'}
    check('No asignar conductor suspendido','POST','/manifiestos',manifest|{'cedulaConductor':'1000000015'},user='1000000003',status=400,key=uuid.uuid4())
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
     futures=[pool.submit(request,'POST','/manifiestos',manifest|{'idPagoProveedor':p.get('idPagoProveedor')},u,None,uuid.uuid4()) for p,u in [(payment1,'1000000003'),(payment2,'1000000012')]]
     concurrent_results=[f.result() for f in futures]
    RESULTS.append(dict(test='Dos administradores no asignan el mismo recurso',passed=sorted(x[0] for x in concurrent_results)==[201,400],responses=concurrent_results))
    print('CONCURRENCIA_MANIFIESTOS',[(x[0],x[1]) for x in concurrent_results],flush=True)
    winner=next((data for status,data in concurrent_results if status==201),{})
    winner_user=winner.get('cedulaAdmin','1000000003')
    check('No liquidar antes del cierre','POST','/liquidaciones-conductor',{'idManifiesto':winner.get('idManifiesto'),'porcentajeConductor':10},user=winner_user,status=400,key=uuid.uuid4())
    if winner:
     check('Finalizar manifiesto','PUT','/manifiestos/'+str(winner['idManifiesto']),winner|{'estadoManifiesto':'finalizado'},user=winner_user)
     check('Liquidacion calculada en servidor','POST','/liquidaciones-conductor',{'idManifiesto':winner['idManifiesto'],'porcentajeConductor':10,'descuentos':0},user=winner_user,status=201,key=uuid.uuid4(),predicate=lambda d:d['valorComision']==d['valorFinal'] and d['valorFinal']>0)

    sql("UPDATE usuario SET activo=true WHERE cedula='1000000018';")
    route=check('Gestor crea ruta','POST','/rutas',{'idMunicipioOrigen':1,'idMunicipioDestino':2},user='1000000018',status=201,key=uuid.uuid4())
    if 'idRuta' in route:check('Gestor elimina ruta','DELETE','/rutas/'+str(route['idRuta']),user='1000000018',status=204)
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
     key=uuid.uuid4();dupe=body|{'descripcionMercancia':'concurrente-idempotente'}
     responses=list(pool.map(lambda _:request('POST','/solicitudes',dupe,'1000000004',None,key),range(2)))
    RESULTS.append(dict(test='Doble clic concurrente devuelve mismo resultado',passed=all(s==201 for s,d in responses) and len({d.get('idSolicitud') for s,d in responses})==1,responses=responses))
    RESULTS.append(dict(test='Una sola fila por doble clic',passed=sql("SELECT count(*) FROM solicitud WHERE descripcion_mercancia='concurrente-idempotente'")=='1'))
    (ROOT/'resultados-http.json').write_text(json.dumps(RESULTS,ensure_ascii=False,indent=2))
    sys.path.insert(0,str(API/'tests'))
    from requisitos import ejecutar as requisitos
    requisitos(check,request,sql,RESULTS,ROOT)
    print('TOTAL',len(RESULTS),'OK',sum(x['passed'] for x in RESULTS),'FALLOS',sum(not x['passed'] for x in RESULTS),flush=True)
    if not all(x['passed'] for x in RESULTS):raise SystemExit(1)
    if options.interfaz:
        sys.path.insert(0,str(API/'tests'))
        from navegador import ejecutar
        ejecutar(URL,ROOT)
        fixtures=json.loads((ROOT/'fixtures-ui.json').read_text());qid=fixtures['rollback']
        rollback=sql(f"SELECT estado_cotizacion FROM cotizacion_solicitud WHERE id_cotizacion={qid}")=='aceptada' and sql(f"SELECT count(*) FROM pago_proveedor WHERE id_cotizacion={qid}")=='0'
        RESULTS.append(dict(test='Rollback desde interfaz sin pago residual',passed=rollback))
        if not rollback:raise SystemExit('El rollback desde interfaz dejó cambios')
    if options.demostracion:
        fixtures=json.loads((ROOT/'fixtures-ui.json').read_text())
        print(f"\nDEMO DISPONIBLE: {URL}/\nBase temporal: backend_prueba, PostgreSQL 127.0.0.1:{options.puerto_db}\nGerente: 1000000004 / 123; analista: 1000000002 / 123; admin: 1000000003 / 123\nCotizacion de exito: {fixtures['exito']}; cotizacion de fallo intermedio: {fixtures['rollback']}\nConsultas de evidencia: psql -U manints_pruebas_admin -h {ROOT} -p {options.puerto_db} -d backend_prueba\nCtrl+C detiene API y base temporal.\n",flush=True)
        try:
            while proc.poll() is None:time.sleep(1)
        except KeyboardInterrupt:pass
finally:
    (ROOT/'resultados-http.json').write_text(json.dumps(RESULTS,ensure_ascii=False,indent=2))
    if proc is not None:
        proc.terminate()
        try:proc.wait(timeout=10)
        except subprocess.TimeoutExpired:proc.kill();proc.wait()
    if (PG/'postmaster.pid').exists():subprocess.run(['pg_ctl','-D',str(PG),'-m','fast','-w','stop'],check=True)
    print('Evidencias de la prueba:',ROOT)
