from pathlib import Path
import os,json
from playwright.sync_api import sync_playwright

def ejecutar(url,root):
    root=Path(root)
    errors=[]
    checks=[]
    with sync_playwright() as p:
        browser=p.chromium.launch(headless=True,executable_path=os.environ.get('PLAYWRIGHT_CHROMIUM_EXECUTABLE'),args=['--no-sandbox'])
        page=browser.new_page(viewport={'width':1440,'height':1000})
        page.on('pageerror',lambda error:errors.append(str(error)))
        def login(account):
            page.get_by_label('Cédula',exact=True).fill(account)
            page.get_by_role('button',name='Continuar').click()
            assert page.locator('#pending-identity').inner_text()==account
            page.get_by_label('Contraseña',exact=True).fill('123')
            page.get_by_role('button',name='Ingresar a mi espacio').click()
            page.locator('#workspace:not(.hidden)').wait_for()
            page.wait_for_load_state('networkidle')
        def logout():
            page.get_by_role('button',name='Cerrar sesión').click()
            page.locator('#identity-screen:not(.hidden)').wait_for()
            assert page.get_by_label('Cédula',exact=True).input_value()==''
            assert page.locator('#password').input_value()==''
        page.goto(url);page.wait_for_load_state('networkidle')
        assert not page.get_by_label('Contraseña',exact=True).is_visible()
        page.screenshot(path=str(root/'login-cedula.png'),full_page=True)
        page.get_by_label('Cédula',exact=True).fill('1000000010')
        page.get_by_role('button',name='Continuar').click()
        assert not page.get_by_label('Cédula',exact=True).is_visible()
        page.get_by_label('Contraseña',exact=True).fill('incorrecta')
        page.get_by_role('button',name='Mostrar contraseña',exact=True).click()
        assert page.locator('#password').get_attribute('type')=='text'
        page.get_by_role('button',name='Ocultar contraseña',exact=True).click()
        page.screenshot(path=str(root/'login-contrasena.png'),full_page=True)
        page.get_by_role('button',name='Ingresar a mi espacio').click()
        page.get_by_text('Usuario o contraseña incorrectos',exact=True).wait_for()
        assert page.locator('#password').input_value()==''
        assert page.locator('#pending-identity').inner_text()=='1000000010'
        page.get_by_role('button',name='Cambiar cédula').click()
        checks.append('Acceso separado: cedula, contraseña, mostrar/ocultar, cambio de cedula y error')
        login('1000000010')
        page.get_by_role('button',name='Tractocamiones',exact=True).click()
        page.get_by_text('TRK003',exact=True).wait_for()
        assert page.get_by_text('TRK001',exact=True).count()==0
        page.get_by_role('button',name='Abrir / editar').first.click()
        page.get_by_label('Marca',exact=True).fill('Marca desde interfaz')
        assert page.get_by_label('Cédula del propietario',exact=True).is_disabled()
        page.get_by_role('button',name='Guardar cambios',exact=True).click()
        page.get_by_text('Registro guardado.',exact=True).wait_for()
        page.get_by_text('Marca desde interfaz',exact=True).wait_for()
        page.screenshot(path=str(root/'bandeja-propietario.png'),full_page=True)
        page.get_by_label('Buscar en esta página',exact=True).fill('TRK004')
        assert page.locator('#records tr').count()==1
        page.get_by_label('Buscar en esta página',exact=True).fill('')
        assert page.locator('#records tr').count()==2
        checks.append('Filtrado, aislamiento de registros, edicion y campos protegidos')
        page.get_by_role('button',name='Mis endpoints',exact=True).click()
        text=page.locator('#endpoint-list').inner_text()
        assert '/tractocamiones' in text and '/cotizaciones' not in text
        assert page.locator('#endpoint-list .method.delete').count()==0
        page.screenshot(path=str(root/'endpoints-propietario.png'),full_page=True)
        checks.append('Endpoints segun permisos efectivos')
        page.get_by_role('button',name='Mapa del proceso',exact=True).click()
        page.get_by_role('button',name='Etapa: solicitud',exact=True).click()
        page.get_by_text('Tu cuenta no tiene operaciones habilitadas para esta etapa.',exact=True).wait_for()
        assert not page.locator('#task-open').is_visible()
        page.get_by_role('button',name='Etapa: programación',exact=True).click()
        assert page.get_by_role('button',name='Abrir bandeja').is_visible()
        before=page.locator('#zoom-label').inner_text()
        page.get_by_role('button',name='Acercar mapa',exact=True).click()
        assert page.locator('#zoom-label').inner_text()!=before
        page.get_by_role('button',name='Ajustar',exact=True).click()
        page.screenshot(path=str(root/'mapa-proceso.png'),full_page=True)
        checks.append('Mapa navegable, zoom y acceso por etapa')
        assert page.evaluate('localStorage.length')==0
        assert page.evaluate('sessionStorage.length')==0
        logout()
        for account,title,create in [('1000000001','Auditoría · Usuario',False),('1000000002','Cotizaciones',True),('1000000003','Manifiestos',True),('1000000013','Solicitudes',True),('1000000005','Manifiestos',False),('1000000009','Manifiestos',False),('1000000018','Rutas',True)]:
            login(account)
            assert page.locator('#title').inner_text()==title,(account,page.locator('#title').inner_text())
            assert page.locator('#new-record').is_visible()==create
            if account=='1000000013':
                page.screenshot(path=str(root/'bandeja-gerente.png'),full_page=True)
                page.get_by_role('button',name='Completados',exact=False).click()
                assert page.locator('#records .status.pending').count()==0
            if account=='1000000009':
                assert 'Conductor' in page.locator('#identity-role').inner_text()
                assert 'Propietario' in page.locator('#identity-role').inner_text()
                page.get_by_role('button',name='Tractocamiones',exact=True).wait_for()
            logout()
        checks.append('Bandejas por los siete roles y union de roles conductor-propietario')
        fixtures=json.loads((root/'fixtures-ui.json').read_text())
        login('1000000004')
        page.get_by_role('button',name='Operaciones',exact=True).click()
        page.locator('#operation-kind').select_option('pago')
        page.get_by_label('N.º cotización',exact=True).fill(str(fixtures['exito']))
        with page.expect_response(lambda response:response.url.endswith('/operaciones/confirmar-pago')) as response:
            page.get_by_role('button',name='Confirmar pago',exact=True).click()
        assert response.value.status==200,response.value.text()
        page.get_by_text('Pago confirmado. La cotización quedó pagada.',exact=True).wait_for()
        page.screenshot(path=str(root/'pago-exito.png'),full_page=True)
        page.get_by_label('N.º cotización',exact=True).fill(str(fixtures['rollback']))
        with page.expect_response(lambda response:response.url.endswith('/operaciones/confirmar-pago')) as response:
            page.get_by_role('button',name='Confirmar pago',exact=True).click()
        assert response.value.status==409,response.value.text()
        page.locator('#operation-error').filter(has_text='incumplen').wait_for()
        page.screenshot(path=str(root/'pago-rollback.png'),full_page=True)
        # Los errores de RAISE EXCEPTION llegan sin reemplazar su mensaje.
        page.get_by_label('N.º cotización',exact=True).fill(str(fixtures['exito']))
        with page.expect_response(lambda response:response.url.endswith('/operaciones/confirmar-pago')) as response:
            page.get_by_role('button',name='Confirmar pago',exact=True).click()
        assert response.value.status==400
        page.get_by_text('La cotizacion no esta aceptada o ya fue pagada',exact=True).wait_for()
        page.locator('#operation-kind').select_option('solicitud')
        for field,value in [('idBodegaOrigen','1'),('idMunicipioDestino','5'),('idTipoCarga','1'),('pesoCargaKg','20'),('descripcionMercancia','solicitud interfaz procedimiento')]:
            page.locator('#op-'+field).fill(value)
        with page.expect_response(lambda response:response.url.endswith('/operaciones/solicitudes')) as response:
            page.get_by_role('button',name='Registrar solicitud',exact=True).click()
        assert response.value.status==201
        sid=response.value.json()['idSolicitud']
        logout();login('1000000002')
        page.get_by_role('button',name='Operaciones',exact=True).click()
        page.locator('#operation-kind').select_option('cotizacion')
        for field,value in [('idSolicitud',str(sid)),('tarifaKgKm','2'),('distanciaEstimadaKm','10')]:
            page.locator('#op-'+field).fill(value)
        with page.expect_response(lambda response:response.url.endswith('/operaciones/cotizaciones')) as response:
            page.get_by_role('button',name='Crear cotización',exact=True).click()
        assert response.value.status==201
        page.locator('#operation-kind').select_option('rutas')
        page.get_by_role('button',name='Consultar',exact=True).click()
        page.get_by_text('Consulta completada',exact=True).wait_for()
        logout();login('1000000005')
        assert page.locator('#operations-tab').is_hidden()
        logout()
        checks.append('Procedimientos desde formularios; pago exitoso, fallo intermedio 409, mensaje RAISE 400 y accesos por rol')
        page.set_viewport_size({'width':390,'height':844})
        page.screenshot(path=str(root/'login-movil.png'),full_page=True)
        login('1000000010')
        assert page.evaluate('document.documentElement.scrollWidth <= innerWidth + 1')
        page.screenshot(path=str(root/'bandeja-movil.png'),full_page=True)
        logout()
        checks.append('Movil, credenciales sin persistencia y cierre de sesion')
        browser.close()
    assert not errors,errors
    (root/'resultado-interfaz.json').write_text(json.dumps({'comprobaciones':checks,'errores_javascript':errors},ensure_ascii=False,indent=2))
    print('Interfaz: dos pantallas de acceso, bandejas por rol, filtros, mapa, endpoints, edicion y movil correctos.')
