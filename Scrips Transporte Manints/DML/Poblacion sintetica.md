# TransporteManintz — Documentación de población sintética

## Ejecución

Ejecutar `poblacion_transporte.sql` una sola vez en DBeaver, sobre las 53 tablas vacías del DDL proporcionado y antes de implementar RLS, triggers o reglas de negocio. El script inserta filas con PK explícitas, respeta las FK y sincroniza secuencias `IDENTITY`. No crea cuentas LOGIN. `password_hash` queda en `NULL`. No es idempotente: ejecutarlo dos veces produce conflictos de PK.

## Inventario exacto

| Tabla | Filas |
|---|---:|
| `departamento` | 5 |
| `municipio` | 10 |
| `usuario` | 18 |
| `telefono` | 20 |
| `sudo` | 1 |
| `analista` | 2 |
| `admin` | 2 |
| `gerente` | 3 |
| `conductor` | 6 |
| `propietario` | 4 |
| `gestor_rutas` | 1 |
| `multa` | 6 |
| `proveedor` | 4 |
| `bodega` | 3 |
| `tractocamion` | 6 |
| `semirremolque` | 6 |
| `salario_base` | 7 |
| `arriendo_tractocamion` | 7 |
| `arriendo_semirremolque` | 7 |
| `tipo_carga` | 5 |
| `ruta` | 6 |
| `ruta_segmento` | 12 |
| `solicitud` | 12 |
| `cotizacion_solicitud` | 10 |
| `pago_proveedor` | 8 |
| `manifiesto` | 6 |
| `liquidacion_conductor` | 6 |
| `liquidacion_tractocamion` | 6 |
| `liquidacion_semirremolque` | 5 |
| 24 tablas `audit_*` | 0 cada una |
| **Total operativo** | **194** |

## Personas y roles

| Cédula | Nombre | Roles adicionales |
|---|---|---|
| `1000000001` | Ana Torres | sudo |
| `1000000002` | Luis Moreno | analista |
| `1000000003` | Carlos Rojas | admin |
| `1000000004` | Maria Diaz | gerente |
| `1000000005` | Pedro Vargas | conductor |
| `1000000006` | Laura Gomez | conductor |
| `1000000007` | Jorge Castro | conductor |
| `1000000008` | Sofia Ramirez | conductor |
| `1000000009` | Diego Perez | conductor, propietario |
| `1000000010` | Elena Ruiz | propietario |
| `1000000011` | Camila Lopez | analista |
| `1000000012` | Andres Silva | admin |
| `1000000013` | Natalia Ortiz | gerente |
| `1000000014` | Felipe Reyes | gerente |
| `1000000015` | Daniela Mora | conductor |
| `1000000016` | Ricardo Leon | propietario |
| `1000000017` | Paula Mejia | propietario |
| `1000000018` | Oscar Gil | gestor_rutas |

**Casos clave:** `1000000009` es simultáneamente conductor y propietario. `1000000005` es conductor con dos multas. `1000000018` es usuario inactivo y gestor de rutas. No se configura autenticación.

## Catálogos y activos

| ID | Departamento |
|---:|---|
| 1 | Bogota D.C. |
| 2 | Cundinamarca |
| 3 | Antioquia |
| 4 | Valle del Cauca |
| 5 | Atlantico |

Municipios: 1 Bogotá; 2 Soacha; 3 Funza; 4 Mosquera; 5 Medellín; 6 Rionegro; 7 Cali; 8 Palmira; 9 Barranquilla; 10 Facatativá.

Proveedores: `900000001-1` Alimentos Andinos, `900000002-1` Frio Nacional, `900000003-1` Carga Pacifico, `900000004-1` Distribuciones Caribe (inactivo). Bodegas: 1 Central (proveedor 1, gerente 1000000004), 2 Frio (proveedor 2, gerente 1000000013), 3 Pacifico (proveedor 3, gerente 1000000014).

Tractocamiones: TRK001 y TRK002 pertenecen a 1000000009; TRK003 y TRK004 a 1000000010; TRK005 a 1000000016; TRK006 a 1000000017.

Semirremolques: SRM001 y SRM002 pertenecen a 1000000009; SRM003 a 1000000010; SRM004 a 1000000016; SRM005 y SRM006 a 1000000017. SRM002 y SRM004 son refrigerados. TRK006 y SRM006 están en mantenimiento.

Tipos de carga: 1 SEC seca; 2 REF refrigerada; 3 GRA granel; 4 FAR farmacéutica refrigerada; 5 INA inactiva.

## Flujo comercial y operativo

| Solicitud | Bodega | Destino (municipio ID) | Carga | Peso kg | Cotización | Pago | Manifiesto |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 5 | 1 | 12,000 | 1 | 1 | 1 |
| 2 | 1 | 7 | 2 | 9,000 | 2 | 2 | 2 |
| 3 | 2 | 7 | 2 | 8,000 | 3 | 3 | 3 |
| 4 | 3 | 9 | 3 | 15,000 | 4 | 4 | 4 |
| 5 | 1 | 5 | 1 | 10,000 | 5 | 5 | 5 |
| 6 | 2 | 9 | 4 | 7,000 | 6 | 6 | 6 |
| 7 | 1 | 7 | 1 | 6,000 | 7 | 7 | — |
| 8 | 3 | 9 | 3 | 11,000 | 8 | 8 | — |
| 9 | 2 | 1 | 2 | 4,000 | 9 | — | — |
| 10 | 1 | 5 | 1 | 3,000 | 10 | — | — |
| 11 | 3 | 5 | 3 | 5,000 | — | — | — |
| 12 | 1 | 9 | 1 | 8,000 | — | — | — |

Cotizaciones 1–8 tienen estado `aceptada`, 9–10 `pendiente`. Pagos 1–6 tienen estado `realizado` y fecha de pago; 7–8 `pendiente` sin fecha. Manifiestos 1–6 están `finalizado`, con fecha de inicio y finalización.

| Manifiesto | Ruta | Tractocamión | Semirremolque | Conductor (cédula) |
|---:|---:|---|---|---|
| 1 | 1 | TRK001 | SRM001 | `1000000005` |
| 2 | 4 | TRK001 | SRM002 | `1000000006` |
| 3 | 2 | TRK002 | SRM002 | `1000000005` |
| 4 | 3 | TRK003 | SRM003 | `1000000007` |
| 5 | 1 | TRK004 | SRM004 | `1000000008` |
| 6 | 5 | TRK005 | SRM004 | `1000000009` |

**Rutas:** 1 Bogotá–Medellín (420 km), 2 Medellín–Cali (415 km), 3 Cali–Barranquilla (1200 km), 4 Bogotá–Cali (460 km), 5 Medellín–Barranquilla (700 km), 6 Bogotá–Soacha (25 km, inactiva). Cada ruta tiene dos segmentos; los identificadores Neo4j `TEST-*` son ficticios y no están verificados en Neo4j.

## Pagos, arriendos y liquidaciones

Arriendos de cada tipo: 7 registros. IDs 1, 3, 4 y 6 pagados; IDs 2, 5 y 7 pendientes. Cada tipo tiene dos arriendos del activo 001.

Liquidaciones: 6 de conductor, 6 de tractocamión y 5 de semirremolque. Para las tres clases los IDs 1, 3 y 4 están pagados; el resto pendiente. No existe liquidación de semirremolque para manifiesto 6. Valores finales: conductor $1.000.000 excepto manifiesto 2 ($900.000); tractocamión $1.500.000 excepto manifiesto 2 ($1.400.000); semirremolque $800.000 excepto manifiesto 2 ($700.000).

Salarios: conductor `1000000005` tiene vigencia 2025 ($2.200.000) y desde 2026 ($2.500.000); otros conductores tienen una vigencia desde 2026. `salario_base` no prueba pago de nómina.

## Resultados de control esperados

| Consulta o condición | Resultado esperado |
|---|---|
| Total de tablas existentes tras DDL | 53 |
| Total de filas operativas insertadas | 194 |
| Filas de auditoría | 0 |
| Roles de `1000000009` | conductor y propietario |
| Multas de `1000000005` | 2, valor total $750.000 |
| Manifiestos de `1000000005` | 2 (IDs 1 y 3) |
| Manifiestos de TRK001 | 2 (IDs 1 y 2) |
| Manifiestos de SRM002 | 2 (IDs 2 y 3) |
| Manifiestos por ruta | ruta 1: 2; rutas 2–5: 1 cada una; ruta 6: 0 |
| Solicitudes sin cotización | 2 (IDs 11 y 12) |
| Cotizaciones sin pago | 2 (IDs 9 y 10) |
| Pagos sin manifiesto | 2 (IDs 7 y 8) |
| Manifiestos sin liquidación de semirremolque | 1 (ID 6) |
| Arriendos TRK001 | 2, pactado $2.300.000, pagado $1.100.000 |
| Arriendos SRM001 | 2, pactado $1.150.000, pagado $550.000 |
| Liquidaciones de conductor pagadas | 3, valor final agregado $3.000.000 |
| Liquidaciones de tractocamión pagadas | 3, valor final agregado $4.500.000 |
| Liquidaciones de semirremolque pagadas | 3, valor final agregado $2.400.000 |
## Script Poblacional 

```sql
-- TransporteManintz: datos sinteticos para consultas. No modifica el DDL.

-- Ejecutar UNA VEZ sobre las 53 tablas vacias, antes de habilitar triggers/RLS.

-- No crea usuarios LOGIN ni funciones.

BEGIN;

  

-- departamento: 5 registros

INSERT INTO departamento (id_departamento, nombre) VALUES

(1, 'Bogota D.C.'),

(2, 'Cundinamarca'),

(3, 'Antioquia'),

(4, 'Valle del Cauca'),

(5, 'Atlantico');

  

-- municipio: 10 registros

INSERT INTO municipio (id_municipio, nombre, id_departamento) VALUES

(1, 'Bogota', 1),

(2, 'Soacha', 2),

(3, 'Funza', 2),

(4, 'Mosquera', 2),

(5, 'Medellin', 3),

(6, 'Rionegro', 3),

(7, 'Cali', 4),

(8, 'Palmira', 4),

(9, 'Barranquilla', 5),

(10, 'Facatativa', 2);

  

-- usuario: 18 registros

INSERT INTO usuario (cedula, nombres, apellidos, direccion, id_municipio, correo, fecha_nacimiento, fecha_creacion, activo, password_hash) VALUES

('1000000001', 'Ana', 'Torres', 'Direccion sintetica 1', 1, 'prueba01@example.invalid', '1981-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000002', 'Luis', 'Moreno', 'Direccion sintetica 2', 1, 'prueba02@example.invalid', '1982-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000003', 'Carlos', 'Rojas', 'Direccion sintetica 3', 5, 'prueba03@example.invalid', '1983-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000004', 'Maria', 'Diaz', 'Direccion sintetica 4', 7, 'prueba04@example.invalid', '1984-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000005', 'Pedro', 'Vargas', 'Direccion sintetica 5', 1, 'prueba05@example.invalid', '1985-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000006', 'Laura', 'Gomez', 'Direccion sintetica 6', 5, 'prueba06@example.invalid', '1986-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000007', 'Jorge', 'Castro', 'Direccion sintetica 7', 7, 'prueba07@example.invalid', '1987-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000008', 'Sofia', 'Ramirez', 'Direccion sintetica 8', 9, 'prueba08@example.invalid', '1988-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000009', 'Diego', 'Perez', 'Direccion sintetica 9', 1, 'prueba09@example.invalid', '1989-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000010', 'Elena', 'Ruiz', 'Direccion sintetica 10', 5, 'prueba10@example.invalid', '1990-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000011', 'Camila', 'Lopez', 'Direccion sintetica 11', 1, 'prueba11@example.invalid', '1991-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000012', 'Andres', 'Silva', 'Direccion sintetica 12', 7, 'prueba12@example.invalid', '1992-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000013', 'Natalia', 'Ortiz', 'Direccion sintetica 13', 9, 'prueba13@example.invalid', '1993-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000014', 'Felipe', 'Reyes', 'Direccion sintetica 14', 1, 'prueba14@example.invalid', '1994-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000015', 'Daniela', 'Mora', 'Direccion sintetica 15', 5, 'prueba15@example.invalid', '1995-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000016', 'Ricardo', 'Leon', 'Direccion sintetica 16', 7, 'prueba16@example.invalid', '1996-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000017', 'Paula', 'Mejia', 'Direccion sintetica 17', 1, 'prueba17@example.invalid', '1997-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000018', 'Oscar', 'Gil', 'Direccion sintetica 18', 9, 'prueba18@example.invalid', '1980-05-15', '2025-01-10 09:00:00-05', FALSE, NULL);

  

-- telefono: 20 registros

INSERT INTO telefono (telefono, codigo, cedula) VALUES

('3009000001', '+57', '1000000001'),

('3009000002', '+57', '1000000002'),

('3009000003', '+57', '1000000003'),

('3009000004', '+57', '1000000004'),

('3009000005', '+57', '1000000005'),

('3009000006', '+57', '1000000006'),

('3009000007', '+57', '1000000007'),

('3009000008', '+57', '1000000008'),

('3009000009', '+57', '1000000009'),

('3009000010', '+57', '1000000010'),

('3009000011', '+57', '1000000011'),

('3009000012', '+57', '1000000012'),

('3009000013', '+57', '1000000013'),

('3009000014', '+57', '1000000014'),

('3009000015', '+57', '1000000015'),

('3009000016', '+57', '1000000016'),

('3009000017', '+57', '1000000017'),

('3009000018', '+57', '1000000018'),

('3109000001', '+57', '1000000001'),

('3109000002', '+57', '1000000003');

  

-- sudo: 1 registros

INSERT INTO sudo (cedula, fecha_asignacion) VALUES

('1000000001', '2025-01-10 09:00:00-05');

  

-- analista: 2 registros

INSERT INTO analista (cedula, fecha_asignacion) VALUES

('1000000002', '2025-01-10 09:00:00-05'),

('1000000011', '2025-01-10 09:00:00-05');

  

-- admin: 2 registros

INSERT INTO admin (cedula, fecha_asignacion) VALUES

('1000000003', '2025-01-10 09:00:00-05'),

('1000000012', '2025-01-10 09:00:00-05');

  

-- gerente: 3 registros

INSERT INTO gerente (cedula, fecha_vinculacion, estado_vinculacion) VALUES

('1000000004', '2025-01-10 09:00:00-05', 'vigente'),

('1000000013', '2025-01-10 09:00:00-05', 'vigente'),

('1000000014', '2025-01-10 09:00:00-05', 'vigente');

  

-- conductor: 6 registros

INSERT INTO conductor (cedula, numero_licencia, categoria_licencia, fecha_vencimiento_licencia, estado_habilitacion) VALUES

('1000000005', 'LIC-005', 'C3', '2028-12-31', 'habilitado'),

('1000000006', 'LIC-006', 'C3', '2028-12-31', 'habilitado'),

('1000000007', 'LIC-007', 'C3', '2028-12-31', 'habilitado'),

('1000000008', 'LIC-008', 'C3', '2028-12-31', 'habilitado'),

('1000000009', 'LIC-009', 'C3', '2028-12-31', 'habilitado'),

('1000000015', 'LIC-015', 'C3', '2028-12-31', 'suspendido');

  

-- propietario: 4 registros

INSERT INTO propietario (cedula, fecha_registro) VALUES

('1000000009', '2025-01-10 09:00:00-05'),

('1000000010', '2025-01-10 09:00:00-05'),

('1000000016', '2025-01-10 09:00:00-05'),

('1000000017', '2025-01-10 09:00:00-05');

  

-- gestor_rutas: 1 registros

INSERT INTO gestor_rutas (cedula, fecha_asignacion) VALUES

('1000000018', '2025-01-10 09:00:00-05');

  

-- multa: 6 registros

INSERT INTO multa (id_multa, cedula_usuario, numero_referencia, descripcion, valor_multa, fecha_imposicion, fecha_vencimiento, fecha_pago, estado_multa, fecha_registro) VALUES

(1, '1000000005', 'MUL-TEST-001', 'Multa sintetica', 300000, '2026-01-15', '2026-02-15', '2026-02-01 10:00:00-05', 'pagada', '2026-01-15 10:00:00-05'),

(2, '1000000005', 'MUL-TEST-002', 'Multa sintetica', 450000, '2026-01-15', '2026-02-15', NULL, 'pendiente', '2026-01-15 10:00:00-05'),

(3, '1000000006', 'MUL-TEST-003', 'Multa sintetica', 200000, '2026-01-15', '2026-02-15', '2026-02-01 10:00:00-05', 'pagada', '2026-01-15 10:00:00-05'),

(4, '1000000007', 'MUL-TEST-004', 'Multa sintetica', 500000, '2026-01-15', '2026-02-15', NULL, 'pendiente', '2026-01-15 10:00:00-05'),

(5, '1000000009', 'MUL-TEST-005', 'Multa sintetica', 100000, '2026-01-15', '2026-02-15', NULL, 'pendiente', '2026-01-15 10:00:00-05'),

(6, '1000000015', 'MUL-TEST-006', 'Multa sintetica', 600000, '2026-01-15', '2026-02-15', NULL, 'pendiente', '2026-01-15 10:00:00-05');

  

-- proveedor: 4 registros

INSERT INTO proveedor (nit, nombre_empresa, direccion_sede_principal, id_municipio, telefono, correo_contacto, fecha_registro, activo) VALUES

('900000001-1', 'Alimentos Andinos', 'Sede sintetica', 1, '6019000001', 'empresa1@example.invalid', '2025-02-01 09:00:00-05', TRUE),

('900000002-1', 'Frio Nacional', 'Sede sintetica', 5, '6019000002', 'empresa2@example.invalid', '2025-02-01 09:00:00-05', TRUE),

('900000003-1', 'Carga Pacifico', 'Sede sintetica', 7, '6019000003', 'empresa3@example.invalid', '2025-02-01 09:00:00-05', TRUE),

('900000004-1', 'Distribuciones Caribe', 'Sede sintetica', 9, '6019000004', 'empresa4@example.invalid', '2025-02-01 09:00:00-05', FALSE);

  

-- bodega: 3 registros

INSERT INTO bodega (id_bodega, nit_proveedor, cedula_gerente, direccion, id_municipio, nombre_bodega, fecha_registro, activa) VALUES

(1, '900000001-1', '1000000004', 'Zona industrial', 1, 'Bodega Central', '2025-03-01 09:00:00-05', TRUE),

(2, '900000002-1', '1000000013', 'Parque industrial', 5, 'Bodega Frio', '2025-03-01 09:00:00-05', TRUE),

(3, '900000003-1', '1000000014', 'Zona franca', 7, 'Bodega Pacifico', '2025-03-01 09:00:00-05', TRUE);

  

-- tractocamion: 6 registros

INSERT INTO tractocamion (placa, cedula_propietario, numero_licencia_transito, marca, modelo, anio_fabricacion, numero_ejes, cilindraje_cc, capacidad_combustible_gal, peso_vacio_kg, capacidad_arrastre_kg, capacidad_quinta_rueda_kg, diametro_quinta_rueda_pulg, altura_quinta_rueda_mm, estado_operativo, fecha_registro) VALUES

('TRK001', '1000000009', 'TRANS-T-001', 'Kenworth', 'T680', 2021, 3, 12000, 200, 8500, 30000, 20000, 2, 1250, 'disponible', '2025-03-01 09:00:00-05'),

('TRK002', '1000000009', 'TRANS-T-002', 'Freightliner', 'T680', 2022, 3, 12000, 200, 8500, 30000, 20000, 2, 1250, 'disponible', '2025-03-01 09:00:00-05'),

('TRK003', '1000000010', 'TRANS-T-003', 'Kenworth', 'T680', 2023, 3, 12000, 200, 8500, 30000, 20000, 2, 1250, 'disponible', '2025-03-01 09:00:00-05'),

('TRK004', '1000000010', 'TRANS-T-004', 'Freightliner', 'T680', 2024, 3, 12000, 200, 8500, 30000, 20000, 2, 1250, 'disponible', '2025-03-01 09:00:00-05'),

('TRK005', '1000000016', 'TRANS-T-005', 'Kenworth', 'T680', 2020, 3, 12000, 200, 8500, 30000, 20000, 2, 1250, 'disponible', '2025-03-01 09:00:00-05'),

('TRK006', '1000000017', 'TRANS-T-006', 'Freightliner', 'T680', 2021, 3, 12000, 200, 8500, 30000, 20000, 2, 1250, 'mantenimiento', '2025-03-01 09:00:00-05');

  

-- semirremolque: 6 registros

INSERT INTO semirremolque (placa, cedula_propietario, numero_licencia_transito, marca, modelo, anio_fabricacion, numero_ejes, peso_vacio_kg, capacidad_carga_kg, tipo_semirremolque, refrigerado, diametro_perno_rey_pulg, altura_acoplamiento_mm, estado_operativo, fecha_registro) VALUES

('SRM001', '1000000009', 'TRANS-S-001', 'Utility', 'Serie X', 2021, 3, 7000, 25000, 'plataforma', FALSE, 2, 1250, 'disponible', '2025-03-01 09:00:00-05'),

('SRM002', '1000000009', 'TRANS-S-002', 'Utility', 'Serie X', 2022, 3, 7000, 25000, 'refrigerado', TRUE, 2, 1250, 'disponible', '2025-03-01 09:00:00-05'),

('SRM003', '1000000010', 'TRANS-S-003', 'Utility', 'Serie X', 2023, 3, 7000, 25000, 'plataforma', FALSE, 2, 1250, 'disponible', '2025-03-01 09:00:00-05'),

('SRM004', '1000000016', 'TRANS-S-004', 'Utility', 'Serie X', 2024, 3, 7000, 25000, 'refrigerado', TRUE, 2, 1250, 'disponible', '2025-03-01 09:00:00-05'),

('SRM005', '1000000017', 'TRANS-S-005', 'Utility', 'Serie X', 2020, 3, 7000, 25000, 'plataforma', FALSE, 2, 1250, 'disponible', '2025-03-01 09:00:00-05'),

('SRM006', '1000000017', 'TRANS-S-006', 'Utility', 'Serie X', 2021, 3, 7000, 25000, 'plataforma', FALSE, 2, 1250, 'mantenimiento', '2025-03-01 09:00:00-05');

  

-- salario_base: 7 registros

INSERT INTO salario_base (id_salario, cedula_conductor, valor_salario, fecha_inicio_vigencia, fecha_fin_vigencia, fecha_registro) VALUES

(1, '1000000005', 2200000, '2025-01-01', '2025-12-31', '2025-01-01 09:00:00-05'),

(2, '1000000005', 2500000, '2026-01-01', NULL, '2025-01-01 09:00:00-05'),

(3, '1000000006', 2300000, '2026-01-01', NULL, '2025-01-01 09:00:00-05'),

(4, '1000000007', 2400000, '2026-01-01', NULL, '2025-01-01 09:00:00-05'),

(5, '1000000008', 2100000, '2026-01-01', NULL, '2025-01-01 09:00:00-05'),

(6, '1000000009', 2600000, '2026-01-01', NULL, '2025-01-01 09:00:00-05'),

(7, '1000000015', 2000000, '2026-01-01', NULL, '2025-01-01 09:00:00-05');

  

-- arriendo_tractocamion: 7 registros

INSERT INTO arriendo_tractocamion (id_arriendo_tractocamion, placa_tractocamion, valor_arriendo, periodicidad, fecha_inicio, fecha_fin, fecha_pago, estado_pago) VALUES

(1, 'TRK001', 1100000, 'por_viaje', '2026-01-01', '2026-01-05', '2026-01-06 10:00:00-05', 'pagado'),

(2, 'TRK001', 1200000, 'por_viaje', '2026-02-01', '2026-02-05', NULL, 'pendiente'),

(3, 'TRK002', 1300000, 'por_viaje', '2026-03-01', '2026-03-05', '2026-03-06 10:00:00-05', 'pagado'),

(4, 'TRK003', 1400000, 'por_viaje', '2026-04-01', '2026-04-05', '2026-04-06 10:00:00-05', 'pagado'),

(5, 'TRK004', 1500000, 'por_viaje', '2026-05-01', '2026-05-05', NULL, 'pendiente'),

(6, 'TRK005', 1600000, 'por_viaje', '2026-06-01', '2026-06-05', '2026-06-06 10:00:00-05', 'pagado'),

(7, 'TRK006', 1700000, 'por_viaje', '2026-07-01', '2026-07-05', NULL, 'pendiente');

  

-- arriendo_semirremolque: 7 registros

INSERT INTO arriendo_semirremolque (id_arriendo_semirremolque, placa_semirremolque, valor_arriendo, periodicidad, fecha_inicio, fecha_fin, fecha_pago, estado_pago) VALUES

(1, 'SRM001', 550000, 'por_viaje', '2026-01-01', '2026-01-05', '2026-01-06 10:00:00-05', 'pagado'),

(2, 'SRM001', 600000, 'por_viaje', '2026-02-01', '2026-02-05', NULL, 'pendiente'),

(3, 'SRM002', 650000, 'por_viaje', '2026-03-01', '2026-03-05', '2026-03-06 10:00:00-05', 'pagado'),

(4, 'SRM003', 700000, 'por_viaje', '2026-04-01', '2026-04-05', '2026-04-06 10:00:00-05', 'pagado'),

(5, 'SRM004', 750000, 'por_viaje', '2026-05-01', '2026-05-05', NULL, 'pendiente'),

(6, 'SRM005', 800000, 'por_viaje', '2026-06-01', '2026-06-05', '2026-06-06 10:00:00-05', 'pagado'),

(7, 'SRM006', 850000, 'por_viaje', '2026-07-01', '2026-07-05', NULL, 'pendiente');

  

-- tipo_carga: 5 registros

INSERT INTO tipo_carga (id_tipo_carga, codigo_carga, descripcion, requiere_refrigeracion, precio_kg_km, activo) VALUES

(1, 'SEC', 'Carga seca', FALSE, 1.8, TRUE),

(2, 'REF', 'Alimentos refrigerados', TRUE, 2.5, TRUE),

(3, 'GRA', 'Granel', FALSE, 1.5, TRUE),

(4, 'FAR', 'Farmaceuticos refrigerados', TRUE, 3.2, TRUE),

(5, 'INA', 'Carga inactiva', FALSE, 1.0, FALSE);

  

-- ruta: 6 registros

INSERT INTO ruta (id_ruta, id_municipio_origen, id_municipio_destino, distancia_total_km, tiempo_estimado_min, costo_estimado, fecha_calculo, algoritmo_utilizado, version_grafo, estado_ruta, geometria_json) VALUES

(1, 1, 5, 420, 630.0, 1260000, '2026-01-01 08:00:00-05', 'dijkstra', 'test-v1', 'disponible', NULL),

(2, 5, 7, 415, 622.5, 1245000, '2026-01-01 08:00:00-05', 'dijkstra', 'test-v1', 'disponible', NULL),

(3, 7, 9, 1200, 1800.0, 3600000, '2026-01-01 08:00:00-05', 'dijkstra', 'test-v1', 'disponible', NULL),

(4, 1, 7, 460, 690.0, 1380000, '2026-01-01 08:00:00-05', 'dijkstra', 'test-v1', 'disponible', NULL),

(5, 5, 9, 700, 1050.0, 2100000, '2026-01-01 08:00:00-05', 'dijkstra', 'test-v1', 'disponible', NULL),

(6, 1, 2, 25, 37.5, 75000, '2026-01-01 08:00:00-05', 'dijkstra', 'test-v1', 'inactiva', NULL);

  

-- ruta_segmento: 12 registros

INSERT INTO ruta_segmento (id_ruta, orden_segmento, id_carretera_neo4j, distancia_segmento_km, tiempo_estimado_min, costo_estimado_segmento) VALUES

(1, 1, 'TEST-R1-S1', 210.0, 315.0, 630000),

(1, 2, 'TEST-R1-S2', 210.0, 315.0, 630000),

(2, 1, 'TEST-R2-S1', 207.5, 311.25, 622500),

(2, 2, 'TEST-R2-S2', 207.5, 311.25, 622500),

(3, 1, 'TEST-R3-S1', 600.0, 900.0, 1800000),

(3, 2, 'TEST-R3-S2', 600.0, 900.0, 1800000),

(4, 1, 'TEST-R4-S1', 230.0, 345.0, 690000),

(4, 2, 'TEST-R4-S2', 230.0, 345.0, 690000),

(5, 1, 'TEST-R5-S1', 350.0, 525.0, 1050000),

(5, 2, 'TEST-R5-S2', 350.0, 525.0, 1050000),

(6, 1, 'TEST-R6-S1', 12.5, 18.75, 37500),

(6, 2, 'TEST-R6-S2', 12.5, 18.75, 37500);

  

-- solicitud: 12 registros

INSERT INTO solicitud (id_solicitud, id_bodega_origen, id_municipio_destino, id_tipo_carga, direccion_destino, peso_carga_kg, descripcion_mercancia, fecha_creacion, fecha_recoleccion_solicitada, fecha_entrega_estimada, estado_solicitud, observaciones) VALUES

(1, 1, 5, 1, 'Destino sintetico', 12000, 'Mercancia de prueba', '2026-01-01 08:00:00-05', '2026-01-05 08:00:00-05', '2026-01-07 18:00:00-05', 'finalizada', 'TEST: no corresponde a operaciones reales'),

(2, 1, 7, 2, 'Destino sintetico', 9000, 'Mercancia de prueba', '2026-02-01 08:00:00-05', '2026-02-05 08:00:00-05', '2026-02-07 18:00:00-05', 'finalizada', 'TEST: no corresponde a operaciones reales'),

(3, 2, 7, 2, 'Destino sintetico', 8000, 'Mercancia de prueba', '2026-03-01 08:00:00-05', '2026-03-05 08:00:00-05', '2026-03-07 18:00:00-05', 'finalizada', 'TEST: no corresponde a operaciones reales'),

(4, 3, 9, 3, 'Destino sintetico', 15000, 'Mercancia de prueba', '2026-04-01 08:00:00-05', '2026-04-05 08:00:00-05', '2026-04-07 18:00:00-05', 'finalizada', 'TEST: no corresponde a operaciones reales'),

(5, 1, 5, 1, 'Destino sintetico', 10000, 'Mercancia de prueba', '2026-05-01 08:00:00-05', '2026-05-05 08:00:00-05', '2026-05-07 18:00:00-05', 'finalizada', 'TEST: no corresponde a operaciones reales'),

(6, 2, 9, 4, 'Destino sintetico', 7000, 'Mercancia de prueba', '2026-06-01 08:00:00-05', '2026-06-05 08:00:00-05', '2026-06-07 18:00:00-05', 'finalizada', 'TEST: no corresponde a operaciones reales'),

(7, 1, 7, 1, 'Destino sintetico', 6000, 'Mercancia de prueba', '2026-01-01 08:00:00-05', '2026-01-05 08:00:00-05', '2026-01-07 18:00:00-05', 'cotizada', 'TEST: no corresponde a operaciones reales'),

(8, 3, 9, 3, 'Destino sintetico', 11000, 'Mercancia de prueba', '2026-02-01 08:00:00-05', '2026-02-05 08:00:00-05', '2026-02-07 18:00:00-05', 'cotizada', 'TEST: no corresponde a operaciones reales'),

(9, 2, 1, 2, 'Destino sintetico', 4000, 'Mercancia de prueba', '2026-03-01 08:00:00-05', '2026-03-05 08:00:00-05', '2026-03-07 18:00:00-05', 'pendiente', 'TEST: no corresponde a operaciones reales'),

(10, 1, 5, 1, 'Destino sintetico', 3000, 'Mercancia de prueba', '2026-04-01 08:00:00-05', '2026-04-05 08:00:00-05', '2026-04-07 18:00:00-05', 'pendiente', 'TEST: no corresponde a operaciones reales'),

(11, 3, 5, 3, 'Destino sintetico', 5000, 'Mercancia de prueba', '2026-05-01 08:00:00-05', '2026-05-05 08:00:00-05', '2026-05-07 18:00:00-05', 'pendiente', 'TEST: no corresponde a operaciones reales'),

(12, 1, 9, 1, 'Destino sintetico', 8000, 'Mercancia de prueba', '2026-06-01 08:00:00-05', '2026-06-05 08:00:00-05', '2026-06-07 18:00:00-05', 'pendiente', 'TEST: no corresponde a operaciones reales');

  

-- cotizacion_solicitud: 10 registros

INSERT INTO cotizacion_solicitud (id_cotizacion, id_solicitud, cedula_analista, tarifa_kg_km, peso_cotizado_kg, distancia_estimada_km, duracion_estimada_horas, valor_total, fecha_cotizacion, fecha_vencimiento, estado_cotizacion) VALUES

(1, 1, '1000000002', 2, 12000, 420, 12, 10080000, '2026-01-02 09:00:00-05', '2026-01-04 09:00:00-05', 'aceptada'),

(2, 2, '1000000011', 2, 9000, 415, 12, 7470000, '2026-02-02 09:00:00-05', '2026-02-04 09:00:00-05', 'aceptada'),

(3, 3, '1000000002', 2, 8000, 1200, 12, 19200000, '2026-03-02 09:00:00-05', '2026-03-04 09:00:00-05', 'aceptada'),

(4, 4, '1000000011', 2, 15000, 460, 12, 13800000, '2026-04-02 09:00:00-05', '2026-04-04 09:00:00-05', 'aceptada'),

(5, 5, '1000000002', 2, 10000, 700, 12, 14000000, '2026-05-02 09:00:00-05', '2026-05-04 09:00:00-05', 'aceptada'),

(6, 6, '1000000011', 2, 7000, 420, 12, 5880000, '2026-06-02 09:00:00-05', '2026-06-04 09:00:00-05', 'aceptada'),

(7, 7, '1000000002', 2, 6000, 415, 12, 4980000, '2026-01-02 09:00:00-05', '2026-01-04 09:00:00-05', 'aceptada'),

(8, 8, '1000000011', 2, 11000, 1200, 12, 26400000, '2026-02-02 09:00:00-05', '2026-02-04 09:00:00-05', 'aceptada'),

(9, 9, '1000000002', 2, 4000, 460, 12, 3680000, '2026-03-02 09:00:00-05', '2026-03-04 09:00:00-05', 'pendiente'),

(10, 10, '1000000011', 2, 3000, 700, 12, 4200000, '2026-04-02 09:00:00-05', '2026-04-04 09:00:00-05', 'pendiente');

  

-- pago_proveedor: 8 registros

INSERT INTO pago_proveedor (id_pago_proveedor, id_cotizacion, nit_proveedor, estado_pago, fecha_pago) VALUES

(1, 1, '900000001-1', 'realizado', '2026-01-04 10:00:00-05'),

(2, 2, '900000001-1', 'realizado', '2026-02-04 10:00:00-05'),

(3, 3, '900000002-1', 'realizado', '2026-03-04 10:00:00-05'),

(4, 4, '900000003-1', 'realizado', '2026-04-04 10:00:00-05'),

(5, 5, '900000001-1', 'realizado', '2026-05-04 10:00:00-05'),

(6, 6, '900000002-1', 'realizado', '2026-06-04 10:00:00-05'),

(7, 7, '900000001-1', 'pendiente', NULL),

(8, 8, '900000003-1', 'pendiente', NULL);

  

-- manifiesto: 6 registros

INSERT INTO manifiesto (id_manifiesto, id_pago_proveedor, cedula_admin, id_ruta, placa_tractocamion, placa_semirremolque, cedula_conductor, numero_manifiesto_rndc, fecha_creacion, fecha_inicio, fecha_finalizacion, estado_manifiesto) VALUES

(1, 1, '1000000003', 1, 'TRK001', 'SRM001', '1000000005', 'RNDC-TEST-0001', '2026-01-04 11:00:00-05', '2026-01-05 08:00:00-05', '2026-01-07 18:00:00-05', 'finalizado'),

(2, 2, '1000000012', 4, 'TRK001', 'SRM002', '1000000006', 'RNDC-TEST-0002', '2026-02-04 11:00:00-05', '2026-02-05 08:00:00-05', '2026-02-07 18:00:00-05', 'finalizado'),

(3, 3, '1000000003', 2, 'TRK002', 'SRM002', '1000000005', 'RNDC-TEST-0003', '2026-03-04 11:00:00-05', '2026-03-05 08:00:00-05', '2026-03-07 18:00:00-05', 'finalizado'),

(4, 4, '1000000012', 3, 'TRK003', 'SRM003', '1000000007', 'RNDC-TEST-0004', '2026-04-04 11:00:00-05', '2026-04-05 08:00:00-05', '2026-04-07 18:00:00-05', 'finalizado'),

(5, 5, '1000000003', 1, 'TRK004', 'SRM004', '1000000008', 'RNDC-TEST-0005', '2026-05-04 11:00:00-05', '2026-05-05 08:00:00-05', '2026-05-07 18:00:00-05', 'finalizado'),

(6, 6, '1000000012', 5, 'TRK005', 'SRM004', '1000000009', 'RNDC-TEST-0006', '2026-06-04 11:00:00-05', '2026-06-05 08:00:00-05', '2026-06-07 18:00:00-05', 'finalizado');

  

-- liquidacion_conductor: 6 registros

INSERT INTO liquidacion_conductor (id_liquidacion_conductor, id_manifiesto, valor_base_carga, porcentaje_conductor, valor_comision, descuentos, valor_final, fecha_liquidacion, fecha_pago, estado_pago) VALUES

(1, 1, 10000000, 10, 1000000.0, 0, 1000000.0, '2026-01-08 10:00:00-05', '2026-01-09 10:00:00-05', 'pagado'),

(2, 2, 10000000, 10, 1000000.0, 100000, 900000.0, '2026-02-08 10:00:00-05', NULL, 'pendiente'),

(3, 3, 10000000, 10, 1000000.0, 0, 1000000.0, '2026-03-08 10:00:00-05', '2026-03-09 10:00:00-05', 'pagado'),

(4, 4, 10000000, 10, 1000000.0, 0, 1000000.0, '2026-04-08 10:00:00-05', '2026-04-09 10:00:00-05', 'pagado'),

(5, 5, 10000000, 10, 1000000.0, 0, 1000000.0, '2026-05-08 10:00:00-05', NULL, 'pendiente'),

(6, 6, 10000000, 10, 1000000.0, 0, 1000000.0, '2026-06-08 10:00:00-05', NULL, 'pendiente');

  

-- liquidacion_tractocamion: 6 registros

INSERT INTO liquidacion_tractocamion (id_liquidacion_tractocamion, id_manifiesto, valor_base, porcentaje_propietario, valor_comision, descuentos, valor_final, fecha_liquidacion, fecha_pago, estado_pago) VALUES

(1, 1, 10000000, 15, 1500000.0, 0, 1500000.0, '2026-01-08 10:00:00-05', '2026-01-09 10:00:00-05', 'pagado'),

(2, 2, 10000000, 15, 1500000.0, 100000, 1400000.0, '2026-02-08 10:00:00-05', NULL, 'pendiente'),

(3, 3, 10000000, 15, 1500000.0, 0, 1500000.0, '2026-03-08 10:00:00-05', '2026-03-09 10:00:00-05', 'pagado'),

(4, 4, 10000000, 15, 1500000.0, 0, 1500000.0, '2026-04-08 10:00:00-05', '2026-04-09 10:00:00-05', 'pagado'),

(5, 5, 10000000, 15, 1500000.0, 0, 1500000.0, '2026-05-08 10:00:00-05', NULL, 'pendiente'),

(6, 6, 10000000, 15, 1500000.0, 0, 1500000.0, '2026-06-08 10:00:00-05', NULL, 'pendiente');

  

-- liquidacion_semirremolque: 5 registros

INSERT INTO liquidacion_semirremolque (id_liquidacion_semirremolque, id_manifiesto, valor_base, porcentaje_propietario, valor_comision, descuentos, valor_final, fecha_liquidacion, fecha_pago, estado_pago) VALUES

(1, 1, 10000000, 8, 800000.0, 0, 800000.0, '2026-01-08 10:00:00-05', '2026-01-09 10:00:00-05', 'pagado'),

(2, 2, 10000000, 8, 800000.0, 100000, 700000.0, '2026-02-08 10:00:00-05', NULL, 'pendiente'),

(3, 3, 10000000, 8, 800000.0, 0, 800000.0, '2026-03-08 10:00:00-05', '2026-03-09 10:00:00-05', 'pagado'),

(4, 4, 10000000, 8, 800000.0, 0, 800000.0, '2026-04-08 10:00:00-05', '2026-04-09 10:00:00-05', 'pagado'),

(5, 5, 10000000, 8, 800000.0, 0, 800000.0, '2026-05-08 10:00:00-05', NULL, 'pendiente');

  

-- Las 24 tablas audit_* permanecen vacias: no hay triggers de auditoria instalados.

COMMIT;

  

-- Sincronizacion de secuencias identity con las PK insertadas:

SELECT setval(pg_get_serial_sequence('public.departamento', 'id_departamento'), (SELECT max(id_departamento) FROM public.departamento));

SELECT setval(pg_get_serial_sequence('public.municipio', 'id_municipio'), (SELECT max(id_municipio) FROM public.municipio));

SELECT setval(pg_get_serial_sequence('public.multa', 'id_multa'), (SELECT max(id_multa) FROM public.multa));

SELECT setval(pg_get_serial_sequence('public.bodega', 'id_bodega'), (SELECT max(id_bodega) FROM public.bodega));

SELECT setval(pg_get_serial_sequence('public.salario_base', 'id_salario'), (SELECT max(id_salario) FROM public.salario_base));

SELECT setval(pg_get_serial_sequence('public.arriendo_tractocamion', 'id_arriendo_tractocamion'), (SELECT max(id_arriendo_tractocamion) FROM public.arriendo_tractocamion));

SELECT setval(pg_get_serial_sequence('public.arriendo_semirremolque', 'id_arriendo_semirremolque'), (SELECT max(id_arriendo_semirremolque) FROM public.arriendo_semirremolque));

SELECT setval(pg_get_serial_sequence('public.tipo_carga', 'id_tipo_carga'), (SELECT max(id_tipo_carga) FROM public.tipo_carga));

SELECT setval(pg_get_serial_sequence('public.solicitud', 'id_solicitud'), (SELECT max(id_solicitud) FROM public.solicitud));

SELECT setval(pg_get_serial_sequence('public.cotizacion_solicitud', 'id_cotizacion'), (SELECT max(id_cotizacion) FROM public.cotizacion_solicitud));

SELECT setval(pg_get_serial_sequence('public.pago_proveedor', 'id_pago_proveedor'), (SELECT max(id_pago_proveedor) FROM public.pago_proveedor));

SELECT setval(pg_get_serial_sequence('public.manifiesto', 'id_manifiesto'), (SELECT max(id_manifiesto) FROM public.manifiesto));

SELECT setval(pg_get_serial_sequence('public.ruta', 'id_ruta'), (SELECT max(id_ruta) FROM public.ruta));

SELECT setval(pg_get_serial_sequence('public.liquidacion_conductor', 'id_liquidacion_conductor'), (SELECT max(id_liquidacion_conductor) FROM public.liquidacion_conductor));

SELECT setval(pg_get_serial_sequence('public.liquidacion_tractocamion', 'id_liquidacion_tractocamion'), (SELECT max(id_liquidacion_tractocamion) FROM public.liquidacion_tractocamion));

SELECT setval(pg_get_serial_sequence('public.liquidacion_semirremolque', 'id_liquidacion_semirremolque'), (SELECT max(id_liquidacion_semirremolque) FROM public.liquidacion_semirremolque));
```


## Consultas de verificación

```sql
SELECT count(*) FROM usuario; -- 18
SELECT count(*) FROM manifiesto; -- 6
SELECT count(*) FROM solicitud; -- 12
SELECT count(*) FROM cotizacion_solicitud; -- 10
SELECT count(*) FROM pago_proveedor; -- 8
SELECT count(*) FROM liquidacion_semirremolque; -- 5
SELECT id_ruta, count(*) AS viajes FROM manifiesto GROUP BY id_ruta ORDER BY viajes DESC, id_ruta;
SELECT placa_tractocamion, count(*) AS viajes FROM manifiesto GROUP BY placa_tractocamion ORDER BY placa_tractocamion;
SELECT count(*) FROM solicitud s LEFT JOIN cotizacion_solicitud c ON c.id_solicitud=s.id_solicitud WHERE c.id_cotizacion IS NULL; -- 2
```

