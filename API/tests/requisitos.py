"""R3–R9: CALL, autorización, BEFORE, vista, subconsulta y atomicidad del pago."""
import json,uuid,concurrent.futures

def ejecutar(check,request,sql,results,root):
    body={'idBodegaOrigen':1,'idMunicipioDestino':5,'idTipoCarga':1,'pesoCargaKg':120,'descripcionMercancia':'prueba procedimientos'}
    check('Procedimiento RF01 rechaza peso','POST','/operaciones/solicitudes',body|{'pesoCargaKg':-1},user='1000000004',status=400,predicate=lambda d:'peso debe ser mayor' in d['error'])
    s=check('RF01 CALL desde gerente','POST','/operaciones/solicitudes',body,user='1000000004',status=201)
    check('Conductor no ejecuta procedimiento','POST','/operaciones/solicitudes',body,user='1000000005',status=403)
    qbody={'idSolicitud':s['idSolicitud'],'tarifaKgKm':2,'distanciaEstimadaKm':10,'duracionEstimadaHoras':1}
    q=check('RF02 CALL y cambio solicitud','POST','/operaciones/cotizaciones',qbody,user='1000000002',status=201,predicate=lambda d:d['valorTotal']==2400)
    results.append(dict(test='RF02 solicitud cotizada y AFTER con actor',passed=sql(f"SELECT estado_solicitud FROM solicitud WHERE id_solicitud={s['idSolicitud']}")=='cotizada' and sql(f"SELECT count(*) FROM audit_cotizacion_solicitud WHERE id_registro='{q['idCotizacion']}' AND cedula_responsable='1000000002'")=='1'))
    check('RF02 mensaje RAISE visible','POST','/operaciones/cotizaciones',qbody,user='1000000002',status=400,predicate=lambda d:'no esta pendiente' in d['error'])
    sql("INSERT INTO analista(cedula) VALUES('1000000018'); UPDATE usuario SET activo=false WHERE cedula='1000000018';")
    check('BEFORE rechaza analista inactivo desde HTTP','POST','/cotizaciones',qbody|{'cedulaAnalista':'1000000018'},status=400,predicate=lambda d:'analista no existe o esta inactivo' in d['error'])
    sql("UPDATE usuario SET activo=true WHERE cedula='1000000018';")
    check('Subconsulta desde GET','GET','/reportes/rutas',user='1000000018',predicate=lambda d:len(d)>0 and 'segmentos' in d[0])
    check('Vista JOIN desde GET','GET','/reportes/disponibilidad',user='1000000003',predicate=lambda d:len(d)>0 and 'peso_carga_kg' in d[0])
    check('Conductor no lee vista operativa','GET','/reportes/disponibilidad',user='1000000005',status=403)
    check('Catalogo procedimientos gerente','GET','/api/operaciones',user='1000000013',predicate=lambda d: any(x['id']=='pago' for x in d) and not any(x['id']=='cotizacion' for x in d))
    check('Catalogo procedimientos conductor','GET','/api/operaciones',user='1000000005',predicate=lambda d: not any(x['metodo']=='POST' for x in d))
    sql(f"UPDATE cotizacion_solicitud SET estado_cotizacion='aceptada' WHERE id_cotizacion={q['idCotizacion']};")
    check('Gerente no confirma bodega ajena','POST','/operaciones/confirmar-pago',{'idCotizacion':q['idCotizacion']},user='1000000013',status=404)
    def snapshot(qid):
        return json.loads(sql(f"SELECT json_build_object('cotizacion',(SELECT row_to_json(c) FROM cotizacion_solicitud c WHERE id_cotizacion={qid}),'pagos',(SELECT coalesce(json_agg(p),'[]'::json) FROM pago_proveedor p WHERE id_cotizacion={qid}),'auditorias',(SELECT count(*) FROM audit_cotizacion_solicitud WHERE id_registro='{qid}'))"))
    # Fallo SOLO en esta base temporal, después de escribir el pago. No existe
    # encabezado ni parámetro de fallo en la API de producción.
    qid=q['idCotizacion']
    sql(f"ALTER TABLE cotizacion_solicitud ADD CONSTRAINT prueba_rollback_pago CHECK (id_cotizacion<>{qid} OR estado_cotizacion<>'pagada') NOT VALID;")
    before=snapshot(qid); key=uuid.uuid4()
    response=check('RF03 fallo intermedio devuelve 409','POST','/operaciones/confirmar-pago',{'idCotizacion':qid},user='1000000004',status=409,key=key)
    after=snapshot(qid)
    idem=sql(f"SELECT count(*) FROM api_idempotencia WHERE clave='{key}'")
    results.append(dict(test='RF03 rollback revierte pago cotizacion auditoria e idempotencia',passed=before==after and idem=='0'))
    (root/'evidencia-rollback-pago.json').write_text(json.dumps({'antes':before,'http':{'estado':409,'respuesta':response},'despues':after,'idempotencia_residual':int(idem),'rollback_verificado':before==after},ensure_ascii=False,indent=2))
    sql('ALTER TABLE cotizacion_solicitud DROP CONSTRAINT prueba_rollback_pago;')
    key=uuid.uuid4()
    payment=check('RF03 confirma pago desde gerente','POST','/operaciones/confirmar-pago',{'idCotizacion':qid},user='1000000004',key=key,predicate=lambda d:d['estadoPago']=='realizado')
    check('RF03 repetir clave no duplica','POST','/operaciones/confirmar-pago',{'idCotizacion':qid},user='1000000004',key=key,predicate=lambda d:d['idPagoProveedor']==payment['idPagoProveedor'])
    results.append(dict(test='RF03 cotizacion pagada',passed=sql(f'SELECT estado_cotizacion FROM cotizacion_solicitud WHERE id_cotizacion={qid}')=='pagada'))
    check('RF03 nuevo intento rechaza doble pago','POST','/operaciones/confirmar-pago',{'idCotizacion':qid},user='1000000004',status=400)
    check('Integridad CHECK devuelve 409','POST','/tipos-carga',{'codigoCarga':'RUBRICA','descripcion':'prueba','precioKgKm':-1},status=409)
    results.append(dict(test='Dos indices de consulta presentes',passed=sql("SELECT count(*) FROM pg_indexes WHERE schemaname='public' AND indexname IN ('ix_cotizacion_solicitud_id_solicitud','ix_manifiesto_conductor_inicio')")=='2'))
    schema=json.loads(sql("""SELECT json_agg(x) FROM (SELECT t.table_name,
      (SELECT json_agg(json_build_object('nombre',c.column_name,'tipo',c.data_type,'nullable',c.is_nullable) ORDER BY c.ordinal_position)
       FROM information_schema.columns c WHERE c.table_schema='public' AND c.table_name=t.table_name) AS columnas,
      (SELECT json_agg(json_build_object('nombre',c.conname,'tipo',c.contype,'definicion',pg_get_constraintdef(c.oid)))
       FROM pg_constraint c JOIN pg_class cl ON cl.oid=c.conrelid JOIN pg_namespace n ON n.oid=cl.relnamespace
       WHERE n.nspname='public' AND cl.relname=t.table_name) AS restricciones
      FROM information_schema.tables t WHERE t.table_schema='public' AND t.table_type='BASE TABLE' ORDER BY t.table_name) x"""))
    (root/'esquema.json').write_text(json.dumps(schema,ensure_ascii=False,indent=2))
    # Otra cotización para la carrera entre dos cuentas autorizadas.
    def pending(desc):
        new=check('Preparar '+desc,'POST','/operaciones/solicitudes',body|{'descripcionMercancia':desc},user='1000000004',status=201)
        quote=check('Cotizar '+desc,'POST','/operaciones/cotizaciones',qbody|{'idSolicitud':new['idSolicitud']},user='1000000002',status=201)
        sql(f"UPDATE cotizacion_solicitud SET estado_cotizacion='aceptada' WHERE id_cotizacion={quote['idCotizacion']};")
        return quote['idCotizacion']
    race=pending('pago concurrente')
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
        responses=list(pool.map(lambda user:request('POST','/operaciones/confirmar-pago',{'idCotizacion':race},user,None,uuid.uuid4()),['1000000004','1000000003']))
    results.append(dict(test='RF03 dos cuentas solo confirman un pago',passed=sorted(x[0] for x in responses)==[200,400] and sql(f'SELECT count(*) FROM pago_proveedor WHERE id_cotizacion={race}')=='1',responses=responses))
    # Fixtures de navegador: rechazo por negocio y fallo posterior a primera escritura.
    browser=pending('pago desde navegador'); failure=pending('rollback desde navegador')
    sql(f"ALTER TABLE cotizacion_solicitud ADD CONSTRAINT prueba_rollback_navegador CHECK(id_cotizacion<>{failure} OR estado_cotizacion<>'pagada') NOT VALID;")
    (root/'fixtures-ui.json').write_text(json.dumps({'exito':browser,'rollback':failure,'no_aceptada':1}))
