# TransporteManintz — Diagrama entidad-relación

Código Mermaid original extraído del archivo JSON de draw.io.

```mermaid
---
config:
  theme: base
  themeVariables:
    fontFamily: "Helvetica, Arial, sans-serif"
    fontSize: "14px"
    primaryColor: "#ffffff"
    primaryTextColor: "#000000"
    primaryBorderColor: "#000000"
    lineColor: "#000000"
    secondaryColor: "#ffffff"
    tertiaryColor: "#ffffff"
    background: "#ffffff"
    mainBkg: "#ffffff"
    nodeBorder: "#000000"
    edgeLabelBackground: "#ffffff"
    clusterBkg: "#ffffff"
    clusterBorder: "#000000"
---
erDiagram
    direction TB

    %% =====================================
    %% RELACIONES: USUARIOS
    %% =====================================

    USUARIO ||--o| SUDO : es
    USUARIO ||--o| ANALISTA : es
    USUARIO ||--o| ADMIN : es
    USUARIO ||--o| GERENTE : es
    USUARIO ||--o| CONDUCTOR : es
    USUARIO ||--o| PROPIETARIO : es
    USUARIO ||--o| GESTOR_RUTAS : es
    USUARIO ||--o{ TELEFONO : tiene
    MUNICIPIO ||--o{ USUARIO : reside_en
    USUARIO ||--o{ MULTA : recibe

    %% =====================================
    %% RELACIONES: UBICACIONES Y BODEGAS
    %% =====================================

    DEPARTAMENTO ||--o{ MUNICIPIO : contiene
    MUNICIPIO ||--o{ PROVEEDOR : ubica
    MUNICIPIO ||--o{ BODEGA : ubica
    MUNICIPIO ||--o{ SOLICITUD : destino
    PROVEEDOR ||--o{ BODEGA : posee
    GERENTE ||--|| BODEGA : administra

    %% =====================================
    %% RELACIONES: VEHICULOS
    %% =====================================

    PROPIETARIO ||--o{ TRACTOCAMION : posee
    PROPIETARIO ||--o{ SEMIRREMOLQUE : posee
    TRACTOCAMION ||--o{ ARRIENDO_TRACTOCAMION : registra
    SEMIRREMOLQUE ||--o{ ARRIENDO_SEMIRREMOLQUE : registra
    CONDUCTOR ||--o{ SALARIO_BASE : historial

    %% =====================================
    %% RELACIONES: SOLICITUD Y COTIZACION
    %% =====================================

    BODEGA ||--o{ SOLICITUD : origina
    TIPO_CARGA ||--o{ SOLICITUD : clasifica
    SOLICITUD ||--o{ COTIZACION_SOLICITUD : recibe
    ANALISTA ||--o{ COTIZACION_SOLICITUD : genera

    %% =====================================
    %% RELACIONES: PAGOS Y CONTRATOS
    %% =====================================

    COTIZACION_SOLICITUD ||--o| PAGO_PROVEEDOR : genera
    PROVEEDOR ||--o{ PAGO_PROVEEDOR : realiza
    PAGO_PROVEEDOR ||--o| MANIFIESTO : habilita
    ADMIN ||--o{ MANIFIESTO : asigna
    TRACTOCAMION ||--o{ MANIFIESTO : utiliza
    SEMIRREMOLQUE ||--o{ MANIFIESTO : utiliza
    CONDUCTOR ||--o{ MANIFIESTO : conduce
    RUTA ||--o{ MANIFIESTO : asignada

    %% Postulaciones eliminadas: la asignacion es administrativa.

    %% =====================================
    %% RELACIONES: RUTAS
    %% =====================================

    MUNICIPIO ||--o{ RUTA : origen
    MUNICIPIO ||--o{ RUTA : destino
    RUTA ||--|{ RUTA_SEGMENTO : contiene

    %% =====================================
    %% RELACIONES: LIQUIDACIONES
    %% =====================================

    MANIFIESTO ||--o| LIQUIDACION_CONDUCTOR : genera
    MANIFIESTO ||--o| LIQUIDACION_TRACTOCAMION : genera
    MANIFIESTO ||--o| LIQUIDACION_SEMIRREMOLQUE : genera

    %% =====================================
    %% ENTIDADES: USUARIOS
    %% =====================================

    USUARIO {
        string cedula PK
        string nombres
        string apellidos
        string direccion
        int id_municipio FK
        string correo UK
        date fecha_nacimiento
        datetime fecha_creacion
        boolean activo
        string password_hash
    }

    TELEFONO {
        string telefono PK
        string codigo
        string cedula FK
    }

    SUDO {
        string cedula PK,FK
        datetime fecha_asignacion
    }

    ANALISTA {
        string cedula PK,FK
        datetime fecha_asignacion
    }

    ADMIN {
        string cedula PK,FK
        datetime fecha_asignacion
    }

    GERENTE {
        string cedula PK,FK
        datetime fecha_vinculacion
        string estado_vinculacion
    }

    CONDUCTOR {
        string cedula PK,FK
        string numero_licencia UK
        string categoria_licencia
        date fecha_vencimiento_licencia
        string estado_habilitacion
    }

    PROPIETARIO {
        string cedula PK,FK
        datetime fecha_registro
    }

    GESTOR_RUTAS {
        string cedula PK,FK
        datetime fecha_asignacion
    }

    %% =====================================
    %% ENTIDADES: MULTAS
    %% =====================================

    MULTA {
        int id_multa PK
        string cedula_usuario FK
        string numero_referencia UK
        string descripcion
        float valor_multa
        date fecha_imposicion
        date fecha_vencimiento
        datetime fecha_pago
        string estado_multa
        datetime fecha_registro
    }

    %% =====================================
    %% ENTIDADES: UBICACIONES
    %% =====================================

    DEPARTAMENTO {
        int id_departamento PK
        string nombre
    }

    MUNICIPIO {
        int id_municipio PK
        string nombre
        int id_departamento FK
    }

    %% =====================================
    %% ENTIDADES: PROVEEDORES
    %% =====================================

    PROVEEDOR {
        string nit PK
        string nombre_empresa
        string direccion_sede_principal
        int id_municipio FK
        string telefono
        string correo_contacto
        datetime fecha_registro
        boolean activo
    }

    BODEGA {
        int id_bodega PK
        string nit_proveedor FK
        string cedula_gerente FK,UK
        string direccion
        int id_municipio FK
        string nombre_bodega
        datetime fecha_registro
        boolean activa
    }

    %% =====================================
    %% ENTIDADES: VEHICULOS
    %% =====================================

    TRACTOCAMION {
        string placa PK
        string cedula_propietario FK
        string numero_licencia_transito UK
        string marca
        string modelo
        int anio_fabricacion
        int numero_ejes
        int cilindraje_cc
        float capacidad_combustible_gal
        float peso_vacio_kg
        float capacidad_arrastre_kg
        float capacidad_quinta_rueda_kg
        float diametro_quinta_rueda_pulg
        float altura_quinta_rueda_mm
        string estado_operativo
        datetime fecha_registro
    }

    SEMIRREMOLQUE {
        string placa PK
        string cedula_propietario FK
        string numero_licencia_transito UK
        string marca
        string modelo
        int anio_fabricacion
        int numero_ejes
        float peso_vacio_kg
        float capacidad_carga_kg
        string tipo_semirremolque
        boolean refrigerado
        float diametro_perno_rey_pulg
        float altura_acoplamiento_mm
        string estado_operativo
        datetime fecha_registro
    }

    SALARIO_BASE {
        int id_salario PK
        string cedula_conductor FK
        float valor_salario
        date fecha_inicio_vigencia
        date fecha_fin_vigencia
        datetime fecha_registro
    }

    ARRIENDO_TRACTOCAMION {
        int id_arriendo_tractocamion PK
        string placa_tractocamion FK
        float valor_arriendo
        string periodicidad
        date fecha_inicio
        date fecha_fin
        datetime fecha_pago
        string estado_pago
    }

    ARRIENDO_SEMIRREMOLQUE {
        int id_arriendo_semirremolque PK
        string placa_semirremolque FK
        float valor_arriendo
        string periodicidad
        date fecha_inicio
        date fecha_fin
        datetime fecha_pago
        string estado_pago
    }


    %% =====================================
    %% ENTIDADES: TIPO DE CARGA
    %% =====================================

    TIPO_CARGA {
        int id_tipo_carga PK
        string codigo_carga UK
        string descripcion
        boolean requiere_refrigeracion
        float precio_kg_km
        boolean activo
    }

    %% =====================================
    %% ENTIDADES: SOLICITUD
    %% =====================================

    SOLICITUD {
        int id_solicitud PK
        int id_bodega_origen FK
        int id_municipio_destino FK
        int id_tipo_carga FK
        string direccion_destino
        float peso_carga_kg
        string descripcion_mercancia
        datetime fecha_creacion
        datetime fecha_recoleccion_solicitada
        datetime fecha_entrega_estimada
        string estado_solicitud
        string observaciones
    }

    %% =====================================
    %% ENTIDADES: COTIZACION
    %% =====================================

    COTIZACION_SOLICITUD {
        int id_cotizacion PK
        int id_solicitud FK
        string cedula_analista FK
        float tarifa_kg_km
        float peso_cotizado_kg
        float distancia_estimada_km
        float duracion_estimada_horas
        float valor_total
        datetime fecha_cotizacion
        datetime fecha_vencimiento
        string estado_cotizacion
    }

    %% =====================================
    %% ENTIDADES: PAGO PROVEEDOR
    %% =====================================

    PAGO_PROVEEDOR {
        int id_pago_proveedor PK
        int id_cotizacion FK,UK
        string nit_proveedor FK
        string estado_pago
        datetime fecha_pago
    }

    %% =====================================
    %% ENTIDADES: CONTRATO
    %% =====================================

    MANIFIESTO {
        int id_manifiesto PK
        int id_pago_proveedor FK,UK
        string cedula_admin FK
        int id_ruta FK
        string placa_tractocamion FK
        string placa_semirremolque FK
        string cedula_conductor FK
        string numero_manifiesto_rndc UK
        datetime fecha_creacion
        datetime fecha_inicio
        datetime fecha_finalizacion
        string estado_manifiesto
    }

    %% =====================================
    %% ENTIDADES: RUTAS
    %% =====================================

    RUTA {
        int id_ruta PK
        int id_municipio_origen FK
        int id_municipio_destino FK
        float distancia_total_km
        float tiempo_estimado_min
        float costo_estimado
        datetime fecha_calculo
        string algoritmo_utilizado
        string version_grafo
        string estado_ruta
        string geometria_json
    }

    RUTA_SEGMENTO {
        int id_ruta PK,FK
        int orden_segmento PK
        string id_carretera_neo4j
        float distancia_segmento_km
        float tiempo_estimado_min
        float costo_estimado_segmento
    }

    %% =====================================
    %% ENTIDADES: LIQUIDACION CONDUCTOR
    %% =====================================

    LIQUIDACION_CONDUCTOR {
        int id_liquidacion_conductor PK
        int id_manifiesto FK,UK
        float valor_base_carga
        float porcentaje_conductor
        float valor_comision
        float descuentos
        float valor_final
        datetime fecha_liquidacion
        datetime fecha_pago
        string estado_pago
    }

    LIQUIDACION_TRACTOCAMION {
        int id_liquidacion_tractocamion PK
        int id_manifiesto FK,UK
        float valor_base
        float porcentaje_propietario
        float valor_comision
        float descuentos
        float valor_final
        datetime fecha_liquidacion
        datetime fecha_pago
        string estado_pago
    }

    LIQUIDACION_SEMIRREMOLQUE {
        int id_liquidacion_semirremolque PK
        int id_manifiesto FK,UK
        float valor_base
        float porcentaje_propietario
        float valor_comision
        float descuentos
        float valor_final
        datetime fecha_liquidacion
        datetime fecha_pago
        string estado_pago
    }

    %% =====================================
    %% RELACIONES: AUDITORIA
    %% =====================================

    USUARIO ||--o{ AUDIT_USUARIO : audita
    MULTA ||--o{ AUDIT_MULTA : audita
    TELEFONO ||--o{ AUDIT_TELEFONO : audita
    SUDO ||--o{ AUDIT_SUDO : audita
    ANALISTA ||--o{ AUDIT_ANALISTA : audita
    ADMIN ||--o{ AUDIT_ADMIN : audita
    GERENTE ||--o{ AUDIT_GERENTE : audita
    CONDUCTOR ||--o{ AUDIT_CONDUCTOR : audita
    PROPIETARIO ||--o{ AUDIT_PROPIETARIO : audita
    GESTOR_RUTAS ||--o{ AUDIT_GESTOR_RUTAS : audita
    PROVEEDOR ||--o{ AUDIT_PROVEEDOR : audita
    BODEGA ||--o{ AUDIT_BODEGA : audita
    COTIZACION_SOLICITUD ||--o{ AUDIT_COTIZACION_SOLICITUD : audita
    RUTA ||--o{ AUDIT_RUTA : audita
    TIPO_CARGA ||--o{ AUDIT_TIPO_CARGA : audita

    SALARIO_BASE ||--o{ AUDIT_SALARIO_BASE : audita
    TRACTOCAMION ||--o{ AUDIT_TRACTOCAMION : audita
    SEMIRREMOLQUE ||--o{ AUDIT_SEMIRREMOLQUE : audita
    ARRIENDO_TRACTOCAMION ||--o{ AUDIT_ARRIENDO_TRACTOCAMION : audita
    ARRIENDO_SEMIRREMOLQUE ||--o{ AUDIT_ARRIENDO_SEMIRREMOLQUE : audita
    MANIFIESTO ||--o{ AUDIT_MANIFIESTO : audita
    LIQUIDACION_CONDUCTOR ||--o{ AUDIT_LIQUIDACION_CONDUCTOR : audita
    LIQUIDACION_TRACTOCAMION ||--o{ AUDIT_LIQUIDACION_TRACTOCAMION : audita
    LIQUIDACION_SEMIRREMOLQUE ||--o{ AUDIT_LIQUIDACION_SEMIRREMOLQUE : audita

    %% =====================================
    %% ENTIDADES: AUDITORIA
    %% =====================================

    AUDIT_USUARIO {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_MULTA {
        int id_auditoria PK
        int id_multa FK
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_TELEFONO {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_SUDO {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_ANALISTA {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_ADMIN {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_GERENTE {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_CONDUCTOR {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_PROPIETARIO {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_GESTOR_RUTAS {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_PROVEEDOR {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_BODEGA {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_COTIZACION_SOLICITUD {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_RUTA {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_TIPO_CARGA {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_SALARIO_BASE {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_TRACTOCAMION {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_SEMIRREMOLQUE {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_ARRIENDO_TRACTOCAMION {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_ARRIENDO_SEMIRREMOLQUE {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_MANIFIESTO {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_LIQUIDACION_CONDUCTOR {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_LIQUIDACION_TRACTOCAMION {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    AUDIT_LIQUIDACION_SEMIRREMOLQUE {
        int id_auditoria PK
        string id_registro
        string operacion
        datetime fecha_operacion
        string cedula_responsable
        string datos_anteriores
        string datos_nuevos
    }

    %% =====================================
    %% ESTILOS
    %% =====================================

    %% Tablas base: fondo blanco y contorno negro
    style USUARIO fill:#ffffff,stroke:#000000,color:#000000
    style MULTA fill:#ffffff,stroke:#000000,color:#000000
    style TELEFONO fill:#ffffff,stroke:#000000,color:#000000
    style SUDO fill:#ffffff,stroke:#000000,color:#000000
    style ANALISTA fill:#ffffff,stroke:#000000,color:#000000
    style ADMIN fill:#ffffff,stroke:#000000,color:#000000
    style GERENTE fill:#ffffff,stroke:#000000,color:#000000
    style CONDUCTOR fill:#ffffff,stroke:#000000,color:#000000
    style PROPIETARIO fill:#ffffff,stroke:#000000,color:#000000
    style GESTOR_RUTAS fill:#ffffff,stroke:#000000,color:#000000
    style DEPARTAMENTO fill:#ffffff,stroke:#000000,color:#000000
    style MUNICIPIO fill:#ffffff,stroke:#000000,color:#000000
    style PROVEEDOR fill:#ffffff,stroke:#000000,color:#000000
    style BODEGA fill:#ffffff,stroke:#000000,color:#000000
    style TRACTOCAMION fill:#ffffff,stroke:#000000,color:#000000
    style SEMIRREMOLQUE fill:#ffffff,stroke:#000000,color:#000000
    style SALARIO_BASE fill:#ffffff,stroke:#000000,color:#000000
    style ARRIENDO_TRACTOCAMION fill:#ffffff,stroke:#000000,color:#000000
    style ARRIENDO_SEMIRREMOLQUE fill:#ffffff,stroke:#000000,color:#000000
    style TIPO_CARGA fill:#ffffff,stroke:#000000,color:#000000
    style SOLICITUD fill:#ffffff,stroke:#000000,color:#000000
    style COTIZACION_SOLICITUD fill:#ffffff,stroke:#000000,color:#000000
    style PAGO_PROVEEDOR fill:#ffffff,stroke:#000000,color:#000000
    style MANIFIESTO fill:#ffffff,stroke:#000000,color:#000000
    style RUTA fill:#ffffff,stroke:#000000,color:#000000
    style RUTA_SEGMENTO fill:#ffffff,stroke:#000000,color:#000000
    style LIQUIDACION_CONDUCTOR fill:#ffffff,stroke:#000000,color:#000000
    style LIQUIDACION_TRACTOCAMION fill:#ffffff,stroke:#000000,color:#000000
    style LIQUIDACION_SEMIRREMOLQUE fill:#ffffff,stroke:#000000,color:#000000

    %% Tablas de auditoria: unico grupo coloreado
    style AUDIT_USUARIO fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_MULTA fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_TELEFONO fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_SUDO fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_ANALISTA fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_ADMIN fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_GERENTE fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_CONDUCTOR fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_PROPIETARIO fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_GESTOR_RUTAS fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_PROVEEDOR fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_BODEGA fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_COTIZACION_SOLICITUD fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_RUTA fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_TIPO_CARGA fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_SALARIO_BASE fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_TRACTOCAMION fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_SEMIRREMOLQUE fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_ARRIENDO_TRACTOCAMION fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_ARRIENDO_SEMIRREMOLQUE fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_MANIFIESTO fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_LIQUIDACION_CONDUCTOR fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_LIQUIDACION_TRACTOCAMION fill:#fff2cc,stroke:#b45f06,color:#000000
    style AUDIT_LIQUIDACION_SEMIRREMOLQUE fill:#fff2cc,stroke:#b45f06,color:#000000
```
