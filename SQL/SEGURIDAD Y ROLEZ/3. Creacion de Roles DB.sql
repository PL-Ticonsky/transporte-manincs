CREATE ROLE usuario NOLOGIN;

CREATE ROLE conductor NOLOGIN;

CREATE ROLE sudo NOLOGIN;

CREATE ROLE gerente NOLOGIN;

CREATE ROLE gestor_rutas NOLOGIN;

CREATE ROLE analista NOLOGIN;

CREATE ROLE propietario NOLOGIN;

CREATE ROLE admin NOLOGIN;

GRANT usuario TO conductor;

GRANT usuario TO gerente;

GRANT usuario TO gestor_rutas;

GRANT usuario TO analista;

GRANT usuario TO propietario;

GRANT usuario TO admin;

GRANT USAGE ON SCHEMA public TO
    usuario,
    conductor,
    propietario,
    gerente,
    analista,
    admin,
    gestor_rutas,
    sudo;

-- Consultar información personal y multas
GRANT SELECT ON usuario, multa TO usuario;

-- Registrar información personal
GRANT INSERT ON usuario TO usuario;

-- Modificar únicamente las columnas autorizadas
GRANT UPDATE (
    nombres,
    apellidos,
    direccion,
    correo,
    activo
) ON usuario TO usuario;

GRANT SELECT ON
    salario_base,
    manifiesto,
    liquidacion_conductor
TO conductor;

GRANT SELECT ON
    tractocamion,
    semirremolque,
    arriendo_tractocamion,
    arriendo_semirremolque,
    manifiesto,
    liquidacion_tractocamion,
    liquidacion_semirremolque
TO propietario;

GRANT INSERT ON
    tractocamion,
    semirremolque
TO propietario;

GRANT UPDATE (
    numero_licencia_transito,
    marca,
    modelo,
    anio_fabricacion,
    numero_ejes,
    cilindraje_cc,
    capacidad_combustible_gal,
    peso_vacio_kg,
    capacidad_arrastre_kg,
    capacidad_quinta_rueda_kg,
    diametro_quinta_rueda_pulg,
    altura_quinta_rueda_mm
) ON tractocamion TO propietario;

GRANT UPDATE (
    numero_licencia_transito,
    marca,
    modelo,
    anio_fabricacion,
    numero_ejes,
    peso_vacio_kg,
    capacidad_carga_kg,
    tipo_semirremolque,
    refrigerado,
    diametro_perno_rey_pulg,
    altura_acoplamiento_mm
) ON semirremolque TO propietario;

GRANT SELECT ON
    tractocamion,
    semirremolque,
    arriendo_tractocamion,
    arriendo_semirremolque,
    manifiesto,
    liquidacion_tractocamion,
    liquidacion_semirremolque
TO propietario;

GRANT INSERT ON
    tractocamion,
    semirremolque
TO propietario;

-- Gerente: operacion comercial sujeta a sus politicas RLS.
GRANT SELECT ON
    gerente,
    proveedor,
    manifiesto,
    pago_proveedor,
    solicitud,
    bodega,
    tipo_carga,
    cotizacion_solicitud
TO gerente;

GRANT INSERT, UPDATE ON solicitud TO gerente;

GRANT UPDATE ON bodega TO gerente;

-- fn_roles_usuario solo lee la cedula en las especializaciones.
-- El rol base permite descubrir las propias sin exponer atributos de terceros.
GRANT SELECT (cedula) ON
    sudo,
    admin,
    analista,
    gerente,
    conductor,
    propietario,
    gestor_rutas
TO usuario;

GRANT SELECT ON
    analista,
    proveedor,
    ruta,
    tipo_carga,
    solicitud,
    cotizacion_solicitud,
    pago_proveedor
TO analista;

GRANT INSERT, UPDATE
ON cotizacion_solicitud
TO analista;

GRANT SELECT ON
    admin,
    conductor,
    propietario,
    tractocamion,
    semirremolque,
    arriendo_tractocamion,
    arriendo_semirremolque,
    liquidacion_conductor,
    liquidacion_tractocamion,
    liquidacion_semirremolque,
    manifiesto,
    cotizacion_solicitud,
    solicitud,
    tipo_carga
TO admin;

GRANT INSERT, UPDATE ON
    manifiesto,
    liquidacion_conductor,
    liquidacion_tractocamion,
    liquidacion_semirremolque,
    arriendo_tractocamion,
    arriendo_semirremolque,
    tipo_carga
TO admin;

GRANT SELECT ON gestor_rutas TO gestor_rutas;

GRANT SELECT, INSERT, UPDATE, DELETE ON
    ruta,
    ruta_segmento
TO gestor_rutas;

GRANT SELECT ON ALL TABLES
IN SCHEMA public
TO sudo;
