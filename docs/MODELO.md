# Modelo relacional verificado

Catálogo exportado por la instalación temporal: 54 tablas (29 operativas, 24 auditorías y api_idempotencia). El SVG/PDF completo muestra todas las columnas y señala PK, FK y UQ.

Las cardinalidades representan las restricciones reales: una FK NOT NULL exige un padre por fila; una FK nullable permite 0..1. El extremo hijo es 0..1 si la FK es única y 0..N en otro caso. Una FK no obliga al padre a tener hijos. Las tablas de auditoría histórica sin FK no se dibujan con una FK ficticia. Solo audit_multa conserva la relación física indicada por el DDL.

api_idempotencia tiene PK compuesta (cedula, clave), RLS por identidad y no es un recurso comercial. Conserva su independencia de la ficha usuario; no tiene una FK que el DDL no declare.

[Diagrama completo](diagrama-er.svg) y [PDF vectorial](diagrama-er.pdf).

## admin

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| cedula | character varying | NO | PK, FK |
| fecha_asignacion | timestamp with time zone | YES |  |

- PRIMARY KEY (cedula)
- FOREIGN KEY (cedula) REFERENCES usuario(cedula)

## analista

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| cedula | character varying | NO | PK, FK |
| fecha_asignacion | timestamp with time zone | YES |  |

- PRIMARY KEY (cedula)
- FOREIGN KEY (cedula) REFERENCES usuario(cedula)

## api_idempotencia

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| cedula | text | NO | PK |
| clave | uuid | NO | PK |
| huella | text | NO |  |
| respuesta | text | YES |  |
| fecha_creacion | timestamp with time zone | NO |  |

- PRIMARY KEY (cedula, clave)

## arriendo_semirremolque

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_arriendo_semirremolque | integer | NO | PK |
| placa_semirremolque | text | NO | FK |
| valor_arriendo | numeric | YES |  |
| periodicidad | text | YES |  |
| fecha_inicio | date | YES |  |
| fecha_fin | date | YES |  |
| fecha_pago | timestamp with time zone | YES |  |
| estado_pago | text | YES |  |

- PRIMARY KEY (id_arriendo_semirremolque)
- FOREIGN KEY (placa_semirremolque) REFERENCES semirremolque(placa)
- CHECK (((valor_arriendo IS NULL) OR ((valor_arriendo > (0)::numeric) AND (valor_arriendo < 'Infinity'::numeric))))
- CHECK (((fecha_inicio IS NULL) OR (fecha_fin IS NULL) OR (fecha_fin >= fecha_inicio)))
- CHECK (((estado_pago IS NULL) OR (lower(btrim(estado_pago)) = ANY (ARRAY['pendiente'::text, 'pagado'::text, 'cancelado'::text]))))
- CHECK (((lower(btrim(estado_pago)) IS DISTINCT FROM 'pagado'::text) OR (fecha_pago IS NOT NULL)))

## arriendo_tractocamion

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_arriendo_tractocamion | integer | NO | PK |
| placa_tractocamion | text | NO | FK |
| valor_arriendo | numeric | YES |  |
| periodicidad | text | YES |  |
| fecha_inicio | date | YES |  |
| fecha_fin | date | YES |  |
| fecha_pago | timestamp with time zone | YES |  |
| estado_pago | text | YES |  |

- PRIMARY KEY (id_arriendo_tractocamion)
- FOREIGN KEY (placa_tractocamion) REFERENCES tractocamion(placa)
- CHECK (((valor_arriendo IS NULL) OR ((valor_arriendo > (0)::numeric) AND (valor_arriendo < 'Infinity'::numeric))))
- CHECK (((fecha_inicio IS NULL) OR (fecha_fin IS NULL) OR (fecha_fin >= fecha_inicio)))
- CHECK (((estado_pago IS NULL) OR (lower(btrim(estado_pago)) = ANY (ARRAY['pendiente'::text, 'pagado'::text, 'cancelado'::text]))))
- CHECK (((lower(btrim(estado_pago)) IS DISTINCT FROM 'pagado'::text) OR (fecha_pago IS NOT NULL)))

## audit_admin

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_analista

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_arriendo_semirremolque

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_arriendo_tractocamion

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_bodega

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_conductor

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_cotizacion_solicitud

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_gerente

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_gestor_rutas

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_liquidacion_conductor

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_liquidacion_semirremolque

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_liquidacion_tractocamion

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_manifiesto

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_multa

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_multa | integer | NO | FK |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)
- FOREIGN KEY (id_multa) REFERENCES multa(id_multa)

## audit_propietario

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_proveedor

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_ruta

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_salario_base

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_semirremolque

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_sudo

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_telefono

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_tipo_carga

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_tractocamion

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## audit_usuario

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_auditoria | integer | NO | PK |
| id_registro | text | YES |  |
| operacion | text | YES |  |
| fecha_operacion | timestamp with time zone | YES |  |
| cedula_responsable | character varying | YES |  |
| datos_anteriores | jsonb | YES |  |
| datos_nuevos | jsonb | YES |  |

- PRIMARY KEY (id_auditoria)

## bodega

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_bodega | integer | NO | PK |
| nit_proveedor | text | NO | FK |
| cedula_gerente | character varying | NO | FK, UQ |
| direccion | text | YES |  |
| id_municipio | integer | NO | FK |
| nombre_bodega | text | YES |  |
| fecha_registro | timestamp with time zone | YES |  |
| activa | boolean | YES |  |

- PRIMARY KEY (id_bodega)
- UNIQUE (cedula_gerente)
- FOREIGN KEY (nit_proveedor) REFERENCES proveedor(nit)
- FOREIGN KEY (cedula_gerente) REFERENCES gerente(cedula)
- FOREIGN KEY (id_municipio) REFERENCES municipio(id_municipio)

## conductor

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| cedula | character varying | NO | PK, FK |
| numero_licencia | text | YES | UQ |
| categoria_licencia | text | YES |  |
| fecha_vencimiento_licencia | date | YES |  |
| estado_habilitacion | text | YES |  |

- PRIMARY KEY (cedula)
- UNIQUE (numero_licencia)
- FOREIGN KEY (cedula) REFERENCES usuario(cedula)

## cotizacion_solicitud

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_cotizacion | integer | NO | PK |
| id_solicitud | integer | NO | FK |
| cedula_analista | character varying | NO | FK |
| tarifa_kg_km | numeric | YES |  |
| peso_cotizado_kg | numeric | YES |  |
| distancia_estimada_km | numeric | YES |  |
| duracion_estimada_horas | numeric | YES |  |
| valor_total | numeric | YES |  |
| fecha_cotizacion | timestamp with time zone | YES |  |
| fecha_vencimiento | timestamp with time zone | YES |  |
| estado_cotizacion | text | YES |  |

- PRIMARY KEY (id_cotizacion)
- FOREIGN KEY (id_solicitud) REFERENCES solicitud(id_solicitud)
- FOREIGN KEY (cedula_analista) REFERENCES analista(cedula)
- CHECK (((tarifa_kg_km IS NOT NULL) AND (tarifa_kg_km > (0)::numeric) AND (tarifa_kg_km < 'Infinity'::numeric)))
- CHECK (((peso_cotizado_kg IS NOT NULL) AND (peso_cotizado_kg > (0)::numeric) AND (peso_cotizado_kg < 'Infinity'::numeric)))
- CHECK (((distancia_estimada_km IS NOT NULL) AND (distancia_estimada_km > (0)::numeric) AND (distancia_estimada_km < 'Infinity'::numeric)))
- CHECK (((duracion_estimada_horas IS NULL) OR ((duracion_estimada_horas > (0)::numeric) AND (duracion_estimada_horas < 'Infinity'::numeric))))
- CHECK (((valor_total IS NOT NULL) AND (valor_total >= (0)::numeric) AND (valor_total < 'Infinity'::numeric)))
- CHECK ((valor_total = ((tarifa_kg_km * peso_cotizado_kg) * distancia_estimada_km)))
- CHECK (((fecha_cotizacion IS NULL) OR (fecha_vencimiento IS NULL) OR (fecha_vencimiento > fecha_cotizacion)))
- CHECK (((estado_cotizacion IS NULL) OR (lower(btrim(estado_cotizacion)) = ANY (ARRAY['pendiente'::text, 'emitida'::text, 'aceptada'::text, 'rechazada'::text, 'vencida'::text, 'cancelada'::text, 'pagada'::text]))))

## departamento

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_departamento | integer | NO | PK |
| nombre | text | YES |  |

- PRIMARY KEY (id_departamento)

## gerente

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| cedula | character varying | NO | PK, FK |
| fecha_vinculacion | timestamp with time zone | YES |  |
| estado_vinculacion | text | YES |  |

- PRIMARY KEY (cedula)
- FOREIGN KEY (cedula) REFERENCES usuario(cedula)

## gestor_rutas

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| cedula | character varying | NO | PK, FK |
| fecha_asignacion | timestamp with time zone | YES |  |

- PRIMARY KEY (cedula)
- FOREIGN KEY (cedula) REFERENCES usuario(cedula)

## liquidacion_conductor

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_liquidacion_conductor | integer | NO | PK |
| id_manifiesto | integer | NO | FK, UQ |
| valor_base_carga | numeric | YES |  |
| porcentaje_conductor | numeric | YES |  |
| valor_comision | numeric | YES |  |
| descuentos | numeric | YES |  |
| valor_final | numeric | YES |  |
| fecha_liquidacion | timestamp with time zone | YES |  |
| fecha_pago | timestamp with time zone | YES |  |
| estado_pago | text | YES |  |

- PRIMARY KEY (id_liquidacion_conductor)
- UNIQUE (id_manifiesto)
- FOREIGN KEY (id_manifiesto) REFERENCES manifiesto(id_manifiesto)
- CHECK (((lower(btrim(estado_pago)) IS DISTINCT FROM 'pagado'::text) OR (fecha_pago IS NOT NULL)))
- CHECK (((valor_base_carga IS NOT NULL) AND (valor_base_carga >= (0)::numeric) AND (valor_base_carga < 'Infinity'::numeric)))
- CHECK (((valor_comision IS NOT NULL) AND (valor_comision >= (0)::numeric) AND (valor_comision < 'Infinity'::numeric)))
- CHECK (((descuentos IS NOT NULL) AND (descuentos >= (0)::numeric) AND (descuentos < 'Infinity'::numeric)))
- CHECK (((valor_final IS NOT NULL) AND (valor_final >= (0)::numeric) AND (valor_final < 'Infinity'::numeric)))
- CHECK (((porcentaje_conductor IS NOT NULL) AND ((porcentaje_conductor >= (0)::numeric) AND (porcentaje_conductor <= (100)::numeric))))
- CHECK ((valor_comision = ((valor_base_carga * porcentaje_conductor) / (100)::numeric)))
- CHECK ((descuentos <= valor_comision))
- CHECK ((valor_final = (valor_comision - descuentos)))
- CHECK (((fecha_liquidacion IS NULL) OR (fecha_pago IS NULL) OR (fecha_pago >= fecha_liquidacion)))
- CHECK (((estado_pago IS NULL) OR (lower(btrim(estado_pago)) = ANY (ARRAY['pendiente'::text, 'pagado'::text, 'cancelado'::text]))))

## liquidacion_semirremolque

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_liquidacion_semirremolque | integer | NO | PK |
| id_manifiesto | integer | NO | FK, UQ |
| valor_base | numeric | YES |  |
| porcentaje_propietario | numeric | YES |  |
| valor_comision | numeric | YES |  |
| descuentos | numeric | YES |  |
| valor_final | numeric | YES |  |
| fecha_liquidacion | timestamp with time zone | YES |  |
| fecha_pago | timestamp with time zone | YES |  |
| estado_pago | text | YES |  |

- PRIMARY KEY (id_liquidacion_semirremolque)
- UNIQUE (id_manifiesto)
- FOREIGN KEY (id_manifiesto) REFERENCES manifiesto(id_manifiesto)
- CHECK ((valor_comision = ((valor_base * porcentaje_propietario) / (100)::numeric)))
- CHECK (((valor_base IS NOT NULL) AND (valor_base >= (0)::numeric) AND (valor_base < 'Infinity'::numeric)))
- CHECK (((valor_comision IS NOT NULL) AND (valor_comision >= (0)::numeric) AND (valor_comision < 'Infinity'::numeric)))
- CHECK (((descuentos IS NOT NULL) AND (descuentos >= (0)::numeric) AND (descuentos < 'Infinity'::numeric)))
- CHECK (((valor_final IS NOT NULL) AND (valor_final >= (0)::numeric) AND (valor_final < 'Infinity'::numeric)))
- CHECK (((porcentaje_propietario IS NOT NULL) AND ((porcentaje_propietario >= (0)::numeric) AND (porcentaje_propietario <= (100)::numeric))))
- CHECK ((descuentos <= valor_comision))
- CHECK ((valor_final = (valor_comision - descuentos)))
- CHECK (((fecha_liquidacion IS NULL) OR (fecha_pago IS NULL) OR (fecha_pago >= fecha_liquidacion)))
- CHECK (((estado_pago IS NULL) OR (lower(btrim(estado_pago)) = ANY (ARRAY['pendiente'::text, 'pagado'::text, 'cancelado'::text]))))
- CHECK (((lower(btrim(estado_pago)) IS DISTINCT FROM 'pagado'::text) OR (fecha_pago IS NOT NULL)))

## liquidacion_tractocamion

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_liquidacion_tractocamion | integer | NO | PK |
| id_manifiesto | integer | NO | FK, UQ |
| valor_base | numeric | YES |  |
| porcentaje_propietario | numeric | YES |  |
| valor_comision | numeric | YES |  |
| descuentos | numeric | YES |  |
| valor_final | numeric | YES |  |
| fecha_liquidacion | timestamp with time zone | YES |  |
| fecha_pago | timestamp with time zone | YES |  |
| estado_pago | text | YES |  |

- PRIMARY KEY (id_liquidacion_tractocamion)
- UNIQUE (id_manifiesto)
- FOREIGN KEY (id_manifiesto) REFERENCES manifiesto(id_manifiesto)
- CHECK (((valor_base IS NOT NULL) AND (valor_base >= (0)::numeric) AND (valor_base < 'Infinity'::numeric)))
- CHECK (((valor_comision IS NOT NULL) AND (valor_comision >= (0)::numeric) AND (valor_comision < 'Infinity'::numeric)))
- CHECK (((descuentos IS NOT NULL) AND (descuentos >= (0)::numeric) AND (descuentos < 'Infinity'::numeric)))
- CHECK (((valor_final IS NOT NULL) AND (valor_final >= (0)::numeric) AND (valor_final < 'Infinity'::numeric)))
- CHECK (((porcentaje_propietario IS NOT NULL) AND ((porcentaje_propietario >= (0)::numeric) AND (porcentaje_propietario <= (100)::numeric))))
- CHECK ((valor_comision = ((valor_base * porcentaje_propietario) / (100)::numeric)))
- CHECK ((descuentos <= valor_comision))
- CHECK ((valor_final = (valor_comision - descuentos)))
- CHECK (((fecha_liquidacion IS NULL) OR (fecha_pago IS NULL) OR (fecha_pago >= fecha_liquidacion)))
- CHECK (((estado_pago IS NULL) OR (lower(btrim(estado_pago)) = ANY (ARRAY['pendiente'::text, 'pagado'::text, 'cancelado'::text]))))
- CHECK (((lower(btrim(estado_pago)) IS DISTINCT FROM 'pagado'::text) OR (fecha_pago IS NOT NULL)))

## manifiesto

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_manifiesto | integer | NO | PK |
| id_pago_proveedor | integer | NO | FK, UQ |
| cedula_admin | character varying | NO | FK |
| id_ruta | integer | NO | FK |
| placa_tractocamion | text | NO | FK |
| placa_semirremolque | text | NO | FK |
| cedula_conductor | character varying | NO | FK |
| numero_manifiesto_rndc | text | YES | UQ |
| fecha_creacion | timestamp with time zone | YES |  |
| fecha_inicio | timestamp with time zone | YES |  |
| fecha_finalizacion | timestamp with time zone | YES |  |
| estado_manifiesto | text | YES |  |

- PRIMARY KEY (id_manifiesto)
- UNIQUE (id_pago_proveedor)
- UNIQUE (numero_manifiesto_rndc)
- FOREIGN KEY (id_pago_proveedor) REFERENCES pago_proveedor(id_pago_proveedor)
- FOREIGN KEY (cedula_admin) REFERENCES admin(cedula)
- FOREIGN KEY (id_ruta) REFERENCES ruta(id_ruta)
- FOREIGN KEY (placa_tractocamion) REFERENCES tractocamion(placa)
- FOREIGN KEY (placa_semirremolque) REFERENCES semirremolque(placa)
- FOREIGN KEY (cedula_conductor) REFERENCES conductor(cedula)
- CHECK (((fecha_creacion IS NULL) OR (fecha_inicio IS NULL) OR (fecha_inicio >= fecha_creacion)))
- CHECK (((fecha_creacion IS NULL) OR (fecha_finalizacion IS NULL) OR (fecha_finalizacion >= fecha_creacion)))
- CHECK (((fecha_inicio IS NULL) OR (fecha_finalizacion IS NULL) OR (fecha_finalizacion >= fecha_inicio)))
- CHECK (((estado_manifiesto IS NULL) OR (lower(btrim(estado_manifiesto)) = ANY (ARRAY['pendiente'::text, 'programado'::text, 'asignado'::text, 'en_curso'::text, 'en_transito'::text, 'finalizado'::text, 'cancelado'::text]))))
- CHECK (((lower(btrim(estado_manifiesto)) IS DISTINCT FROM 'finalizado'::text) OR ((fecha_inicio IS NOT NULL) AND (fecha_finalizacion IS NOT NULL))))

## multa

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_multa | integer | NO | PK |
| cedula_usuario | character varying | NO | FK |
| numero_referencia | text | YES | UQ |
| descripcion | text | YES |  |
| valor_multa | numeric | YES |  |
| fecha_imposicion | date | YES |  |
| fecha_vencimiento | date | YES |  |
| fecha_pago | timestamp with time zone | YES |  |
| estado_multa | text | YES |  |
| fecha_registro | timestamp with time zone | YES |  |

- PRIMARY KEY (id_multa)
- UNIQUE (numero_referencia)
- FOREIGN KEY (cedula_usuario) REFERENCES usuario(cedula)
- CHECK (((valor_multa IS NULL) OR ((valor_multa > (0)::numeric) AND (valor_multa < 'Infinity'::numeric))))
- CHECK (((fecha_imposicion IS NULL) OR (fecha_vencimiento IS NULL) OR (fecha_vencimiento >= fecha_imposicion)))
- CHECK (((fecha_imposicion IS NULL) OR (fecha_pago IS NULL) OR (fecha_pago >= fecha_imposicion)))
- CHECK (((estado_multa IS NULL) OR (lower(btrim(estado_multa)) = ANY (ARRAY['pendiente'::text, 'pagada'::text, 'anulada'::text]))))

## municipio

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_municipio | integer | NO | PK |
| nombre | text | YES |  |
| id_departamento | integer | NO | FK |

- PRIMARY KEY (id_municipio)
- FOREIGN KEY (id_departamento) REFERENCES departamento(id_departamento)

## pago_proveedor

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_pago_proveedor | integer | NO | PK |
| id_cotizacion | integer | NO | FK, UQ |
| nit_proveedor | text | NO | FK |
| estado_pago | text | YES |  |
| fecha_pago | timestamp with time zone | YES |  |

- PRIMARY KEY (id_pago_proveedor)
- UNIQUE (id_cotizacion)
- FOREIGN KEY (id_cotizacion) REFERENCES cotizacion_solicitud(id_cotizacion)
- FOREIGN KEY (nit_proveedor) REFERENCES proveedor(nit)
- CHECK (((estado_pago IS NULL) OR (lower(btrim(estado_pago)) = ANY (ARRAY['pendiente'::text, 'realizado'::text, 'cancelado'::text, 'revertido'::text]))))
- CHECK (((lower(btrim(estado_pago)) IS DISTINCT FROM 'realizado'::text) OR (fecha_pago IS NOT NULL)))

## propietario

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| cedula | character varying | NO | PK, FK |
| fecha_registro | timestamp with time zone | YES |  |

- PRIMARY KEY (cedula)
- FOREIGN KEY (cedula) REFERENCES usuario(cedula)

## proveedor

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| nit | text | NO | PK |
| nombre_empresa | text | YES |  |
| direccion_sede_principal | text | YES |  |
| id_municipio | integer | NO | FK |
| telefono | text | YES |  |
| correo_contacto | text | YES |  |
| fecha_registro | timestamp with time zone | YES |  |
| activo | boolean | YES |  |

- PRIMARY KEY (nit)
- FOREIGN KEY (id_municipio) REFERENCES municipio(id_municipio)

## ruta

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_ruta | integer | NO | PK |
| id_municipio_origen | integer | NO | FK |
| id_municipio_destino | integer | NO | FK |
| distancia_total_km | numeric | YES |  |
| tiempo_estimado_min | numeric | YES |  |
| costo_estimado | numeric | YES |  |
| fecha_calculo | timestamp with time zone | YES |  |
| algoritmo_utilizado | text | YES |  |
| version_grafo | text | YES |  |
| estado_ruta | text | YES |  |
| geometria_json | text | YES |  |

- PRIMARY KEY (id_ruta)
- FOREIGN KEY (id_municipio_origen) REFERENCES municipio(id_municipio)
- FOREIGN KEY (id_municipio_destino) REFERENCES municipio(id_municipio)
- CHECK (((distancia_total_km IS NULL) OR ((distancia_total_km > (0)::numeric) AND (distancia_total_km < 'Infinity'::numeric))))
- CHECK (((tiempo_estimado_min IS NULL) OR ((tiempo_estimado_min > (0)::numeric) AND (tiempo_estimado_min < 'Infinity'::numeric))))
- CHECK (((costo_estimado IS NULL) OR ((costo_estimado >= (0)::numeric) AND (costo_estimado < 'Infinity'::numeric))))

## ruta_segmento

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_ruta | integer | NO | PK, FK |
| orden_segmento | integer | NO | PK |
| id_carretera_neo4j | text | YES |  |
| distancia_segmento_km | numeric | YES |  |
| tiempo_estimado_min | numeric | YES |  |
| costo_estimado_segmento | numeric | YES |  |

- PRIMARY KEY (id_ruta, orden_segmento)
- FOREIGN KEY (id_ruta) REFERENCES ruta(id_ruta)
- CHECK (((distancia_segmento_km IS NULL) OR ((distancia_segmento_km > (0)::numeric) AND (distancia_segmento_km < 'Infinity'::numeric))))
- CHECK (((tiempo_estimado_min IS NULL) OR ((tiempo_estimado_min > (0)::numeric) AND (tiempo_estimado_min < 'Infinity'::numeric))))
- CHECK (((costo_estimado_segmento IS NULL) OR ((costo_estimado_segmento >= (0)::numeric) AND (costo_estimado_segmento < 'Infinity'::numeric))))
- CHECK ((orden_segmento > 0))

## salario_base

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_salario | integer | NO | PK |
| cedula_conductor | character varying | NO | FK |
| valor_salario | numeric | YES |  |
| fecha_inicio_vigencia | date | YES |  |
| fecha_fin_vigencia | date | YES |  |
| fecha_registro | timestamp with time zone | YES |  |

- PRIMARY KEY (id_salario)
- FOREIGN KEY (cedula_conductor) REFERENCES conductor(cedula)
- CHECK (((valor_salario IS NULL) OR ((valor_salario > (0)::numeric) AND (valor_salario < 'Infinity'::numeric))))
- CHECK (((fecha_inicio_vigencia IS NULL) OR (fecha_fin_vigencia IS NULL) OR (fecha_fin_vigencia >= fecha_inicio_vigencia)))

## semirremolque

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| placa | text | NO | PK |
| cedula_propietario | character varying | NO | FK |
| numero_licencia_transito | text | YES | UQ |
| marca | text | YES |  |
| modelo | text | YES |  |
| anio_fabricacion | integer | YES |  |
| numero_ejes | integer | YES |  |
| peso_vacio_kg | numeric | YES |  |
| capacidad_carga_kg | numeric | YES |  |
| tipo_semirremolque | text | YES |  |
| refrigerado | boolean | YES |  |
| diametro_perno_rey_pulg | numeric | YES |  |
| altura_acoplamiento_mm | numeric | YES |  |
| estado_operativo | text | YES |  |
| fecha_registro | timestamp with time zone | YES |  |

- PRIMARY KEY (placa)
- UNIQUE (numero_licencia_transito)
- FOREIGN KEY (cedula_propietario) REFERENCES propietario(cedula)
- CHECK (((numero_ejes IS NULL) OR ((numero_ejes > 0) AND ((numero_ejes)::numeric < 'Infinity'::numeric))))
- CHECK (((peso_vacio_kg IS NULL) OR ((peso_vacio_kg > (0)::numeric) AND (peso_vacio_kg < 'Infinity'::numeric))))
- CHECK (((capacidad_carga_kg IS NULL) OR ((capacidad_carga_kg > (0)::numeric) AND (capacidad_carga_kg < 'Infinity'::numeric))))
- CHECK (((diametro_perno_rey_pulg IS NULL) OR ((diametro_perno_rey_pulg > (0)::numeric) AND (diametro_perno_rey_pulg < 'Infinity'::numeric))))
- CHECK (((altura_acoplamiento_mm IS NULL) OR ((altura_acoplamiento_mm > (0)::numeric) AND (altura_acoplamiento_mm < 'Infinity'::numeric))))
- CHECK (((anio_fabricacion IS NULL) OR ((anio_fabricacion > 0) AND ((anio_fabricacion)::numeric < 'Infinity'::numeric))))

## solicitud

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_solicitud | integer | NO | PK |
| id_bodega_origen | integer | NO | FK |
| id_municipio_destino | integer | NO | FK |
| id_tipo_carga | integer | NO | FK |
| direccion_destino | text | YES |  |
| peso_carga_kg | numeric | YES |  |
| descripcion_mercancia | text | YES |  |
| fecha_creacion | timestamp with time zone | YES |  |
| fecha_recoleccion_solicitada | timestamp with time zone | YES |  |
| fecha_entrega_estimada | timestamp with time zone | YES |  |
| estado_solicitud | text | YES |  |
| observaciones | text | YES |  |

- PRIMARY KEY (id_solicitud)
- FOREIGN KEY (id_bodega_origen) REFERENCES bodega(id_bodega)
- FOREIGN KEY (id_municipio_destino) REFERENCES municipio(id_municipio)
- FOREIGN KEY (id_tipo_carga) REFERENCES tipo_carga(id_tipo_carga)
- CHECK (((peso_carga_kg IS NOT NULL) AND (peso_carga_kg > (0)::numeric) AND (peso_carga_kg < 'Infinity'::numeric)))
- CHECK (((fecha_creacion IS NULL) OR (fecha_recoleccion_solicitada IS NULL) OR (fecha_recoleccion_solicitada >= fecha_creacion)))
- CHECK (((fecha_creacion IS NULL) OR (fecha_entrega_estimada IS NULL) OR (fecha_entrega_estimada >= fecha_creacion)))
- CHECK (((fecha_recoleccion_solicitada IS NULL) OR (fecha_entrega_estimada IS NULL) OR (fecha_entrega_estimada > fecha_recoleccion_solicitada)))
- CHECK (((estado_solicitud IS NULL) OR (lower(btrim(estado_solicitud)) = ANY (ARRAY['pendiente'::text, 'cotizada'::text, 'aceptada'::text, 'aprobada'::text, 'programada'::text, 'en_proceso'::text, 'en_transito'::text, 'finalizada'::text, 'rechazada'::text, 'cancelada'::text]))))

## sudo

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| cedula | character varying | NO | PK, FK |
| fecha_asignacion | timestamp with time zone | YES |  |

- PRIMARY KEY (cedula)
- FOREIGN KEY (cedula) REFERENCES usuario(cedula)

## telefono

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| telefono | text | NO | PK |
| codigo | text | YES |  |
| cedula | character varying | NO | FK |

- PRIMARY KEY (telefono)
- FOREIGN KEY (cedula) REFERENCES usuario(cedula)

## tipo_carga

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| id_tipo_carga | integer | NO | PK |
| codigo_carga | text | YES | UQ |
| descripcion | text | YES |  |
| requiere_refrigeracion | boolean | YES |  |
| precio_kg_km | numeric | YES |  |
| activo | boolean | YES |  |

- PRIMARY KEY (id_tipo_carga)
- UNIQUE (codigo_carga)
- CHECK (((precio_kg_km IS NULL) OR ((precio_kg_km > (0)::numeric) AND (precio_kg_km < 'Infinity'::numeric))))

## tractocamion

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| placa | text | NO | PK |
| cedula_propietario | character varying | NO | FK |
| numero_licencia_transito | text | YES | UQ |
| marca | text | YES |  |
| modelo | text | YES |  |
| anio_fabricacion | integer | YES |  |
| numero_ejes | integer | YES |  |
| cilindraje_cc | integer | YES |  |
| capacidad_combustible_gal | numeric | YES |  |
| peso_vacio_kg | numeric | YES |  |
| capacidad_arrastre_kg | numeric | YES |  |
| capacidad_quinta_rueda_kg | numeric | YES |  |
| diametro_quinta_rueda_pulg | numeric | YES |  |
| altura_quinta_rueda_mm | numeric | YES |  |
| estado_operativo | text | YES |  |
| fecha_registro | timestamp with time zone | YES |  |

- PRIMARY KEY (placa)
- UNIQUE (numero_licencia_transito)
- FOREIGN KEY (cedula_propietario) REFERENCES propietario(cedula)
- CHECK (((numero_ejes IS NULL) OR ((numero_ejes > 0) AND ((numero_ejes)::numeric < 'Infinity'::numeric))))
- CHECK (((cilindraje_cc IS NULL) OR ((cilindraje_cc > 0) AND ((cilindraje_cc)::numeric < 'Infinity'::numeric))))
- CHECK (((capacidad_combustible_gal IS NULL) OR ((capacidad_combustible_gal > (0)::numeric) AND (capacidad_combustible_gal < 'Infinity'::numeric))))
- CHECK (((peso_vacio_kg IS NULL) OR ((peso_vacio_kg > (0)::numeric) AND (peso_vacio_kg < 'Infinity'::numeric))))
- CHECK (((capacidad_arrastre_kg IS NULL) OR ((capacidad_arrastre_kg > (0)::numeric) AND (capacidad_arrastre_kg < 'Infinity'::numeric))))
- CHECK (((capacidad_quinta_rueda_kg IS NULL) OR ((capacidad_quinta_rueda_kg > (0)::numeric) AND (capacidad_quinta_rueda_kg < 'Infinity'::numeric))))
- CHECK (((diametro_quinta_rueda_pulg IS NULL) OR ((diametro_quinta_rueda_pulg > (0)::numeric) AND (diametro_quinta_rueda_pulg < 'Infinity'::numeric))))
- CHECK (((altura_quinta_rueda_mm IS NULL) OR ((altura_quinta_rueda_mm > (0)::numeric) AND (altura_quinta_rueda_mm < 'Infinity'::numeric))))
- CHECK (((anio_fabricacion IS NULL) OR ((anio_fabricacion > 0) AND ((anio_fabricacion)::numeric < 'Infinity'::numeric))))

## usuario

| Columna | Tipo | Nullable | Claves |
|---|---|---|---|
| cedula | character varying | NO | PK |
| nombres | text | YES |  |
| apellidos | text | YES |  |
| direccion | text | YES |  |
| id_municipio | integer | NO | FK |
| correo | text | YES | UQ |
| fecha_nacimiento | date | YES |  |
| fecha_creacion | timestamp with time zone | YES |  |
| activo | boolean | YES |  |
| password_hash | text | YES |  |

- PRIMARY KEY (cedula)
- UNIQUE (correo)
- FOREIGN KEY (id_municipio) REFERENCES municipio(id_municipio)
- CHECK (((cedula)::text ~ '^[0-9]{1,10}$'::text))
- CHECK (((fecha_nacimiento IS NULL) OR (fecha_creacion IS NULL) OR (fecha_creacion >= fecha_nacimiento)))
