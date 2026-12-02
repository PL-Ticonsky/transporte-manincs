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

('1000000001', 'Ana', 'Torres', 'Carrera 15 1', 1, 'persona01@personas.example.com', '1981-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000002', 'Luis', 'Moreno', 'Carrera 15 2', 1, 'persona02@personas.example.com', '1982-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000003', 'Carlos', 'Rojas', 'Carrera 15 3', 5, 'persona03@personas.example.com', '1983-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000004', 'Maria', 'Diaz', 'Carrera 15 4', 7, 'persona04@personas.example.com', '1984-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000005', 'Pedro', 'Vargas', 'Carrera 15 5', 1, 'persona05@personas.example.com', '1985-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000006', 'Laura', 'Gomez', 'Carrera 15 6', 5, 'persona06@personas.example.com', '1986-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000007', 'Jorge', 'Castro', 'Carrera 15 7', 7, 'persona07@personas.example.com', '1987-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000008', 'Sofia', 'Ramirez', 'Carrera 15 8', 9, 'persona08@personas.example.com', '1988-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000009', 'Diego', 'Perez', 'Carrera 15 9', 1, 'persona09@personas.example.com', '1989-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000010', 'Elena', 'Ruiz', 'Carrera 15 10', 5, 'persona10@personas.example.com', '1990-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000011', 'Camila', 'Lopez', 'Carrera 15 11', 1, 'persona11@personas.example.com', '1991-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000012', 'Andres', 'Silva', 'Carrera 15 12', 7, 'persona12@personas.example.com', '1992-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000013', 'Natalia', 'Ortiz', 'Carrera 15 13', 9, 'persona13@personas.example.com', '1993-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000014', 'Felipe', 'Reyes', 'Carrera 15 14', 1, 'persona14@personas.example.com', '1994-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000015', 'Daniela', 'Mora', 'Carrera 15 15', 5, 'persona15@personas.example.com', '1995-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000016', 'Ricardo', 'Leon', 'Carrera 15 16', 7, 'persona16@personas.example.com', '1996-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000017', 'Paula', 'Mejia', 'Carrera 15 17', 1, 'persona17@personas.example.com', '1997-05-15', '2025-01-10 09:00:00-05', TRUE, NULL),

('1000000018', 'Oscar', 'Gil', 'Carrera 15 18', 9, 'persona18@personas.example.com', '1980-05-15', '2025-01-10 09:00:00-05', FALSE, NULL);

  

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

(1, '1000000005', 'CMP-2026-001', 'Infraccion de transito', 300000, '2026-01-15', '2026-02-15', '2026-02-01 10:00:00-05', 'pagada', '2026-01-15 10:00:00-05'),

(2, '1000000005', 'CMP-2026-002', 'Infraccion de transito', 450000, '2026-01-15', '2026-02-15', NULL, 'pendiente', '2026-01-15 10:00:00-05'),

(3, '1000000006', 'CMP-2026-003', 'Infraccion de transito', 200000, '2026-01-15', '2026-02-15', '2026-02-01 10:00:00-05', 'pagada', '2026-01-15 10:00:00-05'),

(4, '1000000007', 'CMP-2026-004', 'Infraccion de transito', 500000, '2026-01-15', '2026-02-15', NULL, 'pendiente', '2026-01-15 10:00:00-05'),

(5, '1000000009', 'CMP-2026-005', 'Infraccion de transito', 100000, '2026-01-15', '2026-02-15', NULL, 'pendiente', '2026-01-15 10:00:00-05'),

(6, '1000000015', 'CMP-2026-006', 'Infraccion de transito', 600000, '2026-01-15', '2026-02-15', NULL, 'pendiente', '2026-01-15 10:00:00-05');

  

-- proveedor: 4 registros

INSERT INTO proveedor (nit, nombre_empresa, direccion_sede_principal, id_municipio, telefono, correo_contacto, fecha_registro, activo) VALUES

('900000001-1', 'Alimentos Andinos', 'Centro logistico', 1, '6019000001', 'empresa1@personas.example.com', '2025-02-01 09:00:00-05', TRUE),

('900000002-1', 'Frio Nacional', 'Centro logistico', 5, '6019000002', 'empresa2@personas.example.com', '2025-02-01 09:00:00-05', TRUE),

('900000003-1', 'Carga Pacifico', 'Centro logistico', 7, '6019000003', 'empresa3@personas.example.com', '2025-02-01 09:00:00-05', TRUE),

('900000004-1', 'Distribuciones Caribe', 'Centro logistico', 9, '6019000004', 'empresa4@personas.example.com', '2025-02-01 09:00:00-05', FALSE);

  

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

(1, 1, 5, 420, 630.0, 1260000, '2026-01-01 08:00:00-05', 'dijkstra', 'dijkstra-v1', 'disponible', NULL),

(2, 5, 7, 415, 622.5, 1245000, '2026-01-01 08:00:00-05', 'dijkstra', 'dijkstra-v1', 'disponible', NULL),

(3, 7, 9, 1200, 1800.0, 3600000, '2026-01-01 08:00:00-05', 'dijkstra', 'dijkstra-v1', 'disponible', NULL),

(4, 1, 7, 460, 690.0, 1380000, '2026-01-01 08:00:00-05', 'dijkstra', 'dijkstra-v1', 'disponible', NULL),

(5, 5, 9, 700, 1050.0, 2100000, '2026-01-01 08:00:00-05', 'dijkstra', 'dijkstra-v1', 'disponible', NULL),

(6, 1, 2, 25, 37.5, 75000, '2026-01-01 08:00:00-05', 'dijkstra', 'dijkstra-v1', 'inactiva', NULL);

  

-- ruta_segmento: 12 registros

INSERT INTO ruta_segmento (id_ruta, orden_segmento, id_carretera_neo4j, distancia_segmento_km, tiempo_estimado_min, costo_estimado_segmento) VALUES

(1, 1, 'TRAMO-R1-S1', 210.0, 315.0, 630000),

(1, 2, 'TRAMO-R1-S2', 210.0, 315.0, 630000),

(2, 1, 'TRAMO-R2-S1', 207.5, 311.25, 622500),

(2, 2, 'TRAMO-R2-S2', 207.5, 311.25, 622500),

(3, 1, 'TRAMO-R3-S1', 600.0, 900.0, 1800000),

(3, 2, 'TRAMO-R3-S2', 600.0, 900.0, 1800000),

(4, 1, 'TRAMO-R4-S1', 230.0, 345.0, 690000),

(4, 2, 'TRAMO-R4-S2', 230.0, 345.0, 690000),

(5, 1, 'TRAMO-R5-S1', 350.0, 525.0, 1050000),

(5, 2, 'TRAMO-R5-S2', 350.0, 525.0, 1050000),

(6, 1, 'TRAMO-R6-S1', 12.5, 18.75, 37500),

(6, 2, 'TRAMO-R6-S2', 12.5, 18.75, 37500);

  

-- solicitud: 12 registros

INSERT INTO solicitud (id_solicitud, id_bodega_origen, id_municipio_destino, id_tipo_carga, direccion_destino, peso_carga_kg, descripcion_mercancia, fecha_creacion, fecha_recoleccion_solicitada, fecha_entrega_estimada, estado_solicitud, observaciones) VALUES

(1, 1, 5, 1, 'Centro de distribucion', 12000, 'Carga seca en cajas', '2026-01-01 08:00:00-05', '2026-01-05 08:00:00-05', '2026-01-07 18:00:00-05', 'finalizada', 'Registro historico de demostracion'),

(2, 1, 7, 2, 'Centro de distribucion', 9000, 'Carga seca en cajas', '2026-02-01 08:00:00-05', '2026-02-05 08:00:00-05', '2026-02-07 18:00:00-05', 'finalizada', 'Registro historico de demostracion'),

(3, 2, 7, 2, 'Centro de distribucion', 8000, 'Carga seca en cajas', '2026-03-01 08:00:00-05', '2026-03-05 08:00:00-05', '2026-03-07 18:00:00-05', 'finalizada', 'Registro historico de demostracion'),

(4, 3, 9, 3, 'Centro de distribucion', 15000, 'Carga seca en cajas', '2026-04-01 08:00:00-05', '2026-04-05 08:00:00-05', '2026-04-07 18:00:00-05', 'finalizada', 'Registro historico de demostracion'),

(5, 1, 5, 1, 'Centro de distribucion', 10000, 'Carga seca en cajas', '2026-05-01 08:00:00-05', '2026-05-05 08:00:00-05', '2026-05-07 18:00:00-05', 'finalizada', 'Registro historico de demostracion'),

(6, 2, 9, 4, 'Centro de distribucion', 7000, 'Carga seca en cajas', '2026-06-01 08:00:00-05', '2026-06-05 08:00:00-05', '2026-06-07 18:00:00-05', 'finalizada', 'Registro historico de demostracion'),

(7, 1, 7, 1, 'Centro de distribucion', 6000, 'Carga seca en cajas', '2026-01-01 08:00:00-05', '2026-01-05 08:00:00-05', '2026-01-07 18:00:00-05', 'cotizada', 'Registro historico de demostracion'),

(8, 3, 9, 3, 'Centro de distribucion', 11000, 'Carga seca en cajas', '2026-02-01 08:00:00-05', '2026-02-05 08:00:00-05', '2026-02-07 18:00:00-05', 'cotizada', 'Registro historico de demostracion'),

(9, 2, 1, 2, 'Centro de distribucion', 4000, 'Carga seca en cajas', '2026-03-01 08:00:00-05', '2026-03-05 08:00:00-05', '2026-03-07 18:00:00-05', 'pendiente', 'Registro historico de demostracion'),

(10, 1, 5, 1, 'Centro de distribucion', 3000, 'Carga seca en cajas', '2026-04-01 08:00:00-05', '2026-04-05 08:00:00-05', '2026-04-07 18:00:00-05', 'pendiente', 'Registro historico de demostracion'),

(11, 3, 5, 3, 'Centro de distribucion', 5000, 'Carga seca en cajas', '2026-05-01 08:00:00-05', '2026-05-05 08:00:00-05', '2026-05-07 18:00:00-05', 'pendiente', 'Registro historico de demostracion'),

(12, 1, 9, 1, 'Centro de distribucion', 8000, 'Carga seca en cajas', '2026-06-01 08:00:00-05', '2026-06-05 08:00:00-05', '2026-06-07 18:00:00-05', 'pendiente', 'Registro historico de demostracion');

  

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

(1, 1, '1000000003', 1, 'TRK001', 'SRM001', '1000000005', 'RNDC-2026-0001', '2026-01-04 11:00:00-05', '2026-01-05 08:00:00-05', '2026-01-07 18:00:00-05', 'finalizado'),

(2, 2, '1000000012', 4, 'TRK001', 'SRM002', '1000000006', 'RNDC-2026-0002', '2026-02-04 11:00:00-05', '2026-02-05 08:00:00-05', '2026-02-07 18:00:00-05', 'finalizado'),

(3, 3, '1000000003', 2, 'TRK002', 'SRM002', '1000000005', 'RNDC-2026-0003', '2026-03-04 11:00:00-05', '2026-03-05 08:00:00-05', '2026-03-07 18:00:00-05', 'finalizado'),

(4, 4, '1000000012', 3, 'TRK003', 'SRM003', '1000000007', 'RNDC-2026-0004', '2026-04-04 11:00:00-05', '2026-04-05 08:00:00-05', '2026-04-07 18:00:00-05', 'finalizado'),

(5, 5, '1000000003', 1, 'TRK004', 'SRM004', '1000000008', 'RNDC-2026-0005', '2026-05-04 11:00:00-05', '2026-05-05 08:00:00-05', '2026-05-07 18:00:00-05', 'finalizado'),

(6, 6, '1000000012', 5, 'TRK005', 'SRM004', '1000000009', 'RNDC-2026-0006', '2026-06-04 11:00:00-05', '2026-06-05 08:00:00-05', '2026-06-07 18:00:00-05', 'finalizado');

  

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

SELECT count(*) FROM usuario; -- 18
SELECT count(*) FROM manifiesto; -- 6
SELECT count(*) FROM solicitud; -- 12
SELECT count(*) FROM cotizacion_solicitud; -- 10
SELECT count(*) FROM pago_proveedor; -- 8
SELECT count(*) FROM liquidacion_semirremolque; -- 5
SELECT id_ruta, count(*) AS viajes FROM manifiesto GROUP BY id_ruta ORDER BY viajes DESC, id_ruta;
SELECT placa_tractocamion, count(*) AS viajes FROM manifiesto GROUP BY placa_tractocamion ORDER BY placa_tractocamion;
SELECT count(*) FROM solicitud s LEFT JOIN cotizacion_solicitud c ON c.id_solicitud=s.id_solicitud WHERE c.id_cotizacion IS NULL; -- 2


-- Ampliacion de la poblacion para la Entrega 2. Todos los datos son ficticios.
BEGIN;

-- Completar cinco personas por rol usando personas ya registradas.
INSERT INTO sudo (cedula, fecha_asignacion)
SELECT u.cedula, '2026-02-01 09:00-05'::timestamptz FROM usuario u
WHERE NOT EXISTS (SELECT 1 FROM sudo r WHERE r.cedula=u.cedula)
ORDER BY u.cedula LIMIT 4;
INSERT INTO analista (cedula, fecha_asignacion)
SELECT u.cedula, '2026-02-02 09:00-05'::timestamptz FROM usuario u
WHERE u.activo AND NOT EXISTS (SELECT 1 FROM analista r WHERE r.cedula=u.cedula)
ORDER BY u.cedula LIMIT 3;
-- La persona 1000000018 esta inactiva: sirve para probar RN-07.
INSERT INTO analista (cedula, fecha_asignacion)
VALUES ('1000000018','2026-02-02 09:00-05');
INSERT INTO admin (cedula, fecha_asignacion)
SELECT u.cedula, '2026-02-03 09:00-05'::timestamptz FROM usuario u
WHERE u.activo AND NOT EXISTS (SELECT 1 FROM admin r WHERE r.cedula=u.cedula)
ORDER BY u.cedula LIMIT 3;
INSERT INTO gerente (cedula, fecha_vinculacion, estado_vinculacion)
SELECT u.cedula, '2026-02-04 09:00-05'::timestamptz, 'activo' FROM usuario u
WHERE u.activo AND NOT EXISTS (SELECT 1 FROM gerente r WHERE r.cedula=u.cedula)
ORDER BY u.cedula LIMIT 2;
INSERT INTO propietario (cedula, fecha_registro)
SELECT u.cedula, '2026-02-05 09:00-05'::timestamptz FROM usuario u
WHERE u.activo AND NOT EXISTS (SELECT 1 FROM propietario r WHERE r.cedula=u.cedula)
ORDER BY u.cedula LIMIT 1;
INSERT INTO gestor_rutas (cedula, fecha_asignacion)
SELECT u.cedula, '2026-02-06 09:00-05'::timestamptz FROM usuario u
WHERE u.activo AND NOT EXISTS (SELECT 1 FROM gestor_rutas r WHERE r.cedula=u.cedula)
ORDER BY u.cedula LIMIT 4;

INSERT INTO proveedor (nit, nombre_empresa, direccion_sede_principal, id_municipio,
                       telefono, correo_contacto, fecha_registro, activo)
VALUES ('900000005-1', 'Logistica Sabana', 'Avenida Centenario 42, Bogota', 1,
        '6019000005', 'contacto@logisticasabana.example', '2026-02-05 09:00-05', true);
INSERT INTO bodega (id_bodega, nit_proveedor, cedula_gerente, direccion,
                    id_municipio, nombre_bodega, fecha_registro, activa)
SELECT 3 + row_number() OVER (ORDER BY g.cedula),
       CASE WHEN row_number() OVER (ORDER BY g.cedula)=1 THEN '900000005-1'
            ELSE '900000004-1' END,
       g.cedula,
       CASE WHEN row_number() OVER (ORDER BY g.cedula)=1
            THEN 'Carrera 68 22 15, Bogota' ELSE 'Via 40 85 20, Barranquilla' END,
       CASE WHEN row_number() OVER (ORDER BY g.cedula)=1 THEN 1 ELSE 9 END,
       CASE WHEN row_number() OVER (ORDER BY g.cedula)=1
            THEN 'Centro Logistico Sabana' ELSE 'Terminal Caribe' END,
       '2026-02-10 09:00-05'::timestamptz, true
FROM (SELECT cedula FROM gerente WHERE cedula NOT IN
      (SELECT cedula_gerente FROM bodega) ORDER BY cedula LIMIT 2) g;

-- Vocabulario de carga y destinos verificables para veinte solicitudes.
UPDATE solicitud SET
  descripcion_mercancia = CASE id_tipo_carga
    WHEN 1 THEN 'Conservas y productos secos'
    WHEN 2 THEN 'Lacteos refrigerados'
    WHEN 3 THEN 'Cereales a granel'
    ELSE 'Medicamentos termocontrolados' END,
  direccion_destino = CASE id_municipio_destino
    WHEN 5 THEN 'Calle 10 43 50, Medellin'
    WHEN 7 THEN 'Carrera 8 22 40, Cali'
    WHEN 9 THEN 'Via 40 85 20, Barranquilla'
    ELSE 'Avenida El Dorado 72 50, Bogota' END,
  observaciones = 'Entrega coordinada con bodega de destino'
WHERE id_solicitud BETWEEN 1 AND 12;
INSERT INTO solicitud (id_solicitud,id_bodega_origen,id_municipio_destino,id_tipo_carga,
                      direccion_destino,peso_carga_kg,descripcion_mercancia,
                      fecha_creacion,fecha_recoleccion_solicitada,fecha_entrega_estimada,
                      estado_solicitud,observaciones)
SELECT 12+g, ((g-1)%5)+1, (ARRAY[1,5,7,9])[((g-1)%4)+1], ((g-1)%4)+1,
       format('Carrera %s 24 18, zona de recepcion', 10+g),
       2500+g*350,
       (ARRAY['Aceite vegetal en cajas','Frutas refrigeradas','Maiz a granel',
              'Insumos farmaceuticos'])[((g-1)%4)+1],
       make_timestamptz(2026,7,g+1,8,0,0,'America/Bogota'),
       make_timestamptz(2026,7,g+3,8,0,0,'America/Bogota'),
       make_timestamptz(2026,7,g+5,18,0,0,'America/Bogota'),
       'pendiente','Recepcion programada con el destinatario'
FROM generate_series(1,8) g;

UPDATE usuario SET direccion = format('Calle %s 15 30, Colombia', right(cedula,2)::int + 10),
  correo = replace(correo, 'example.invalid', 'personas.example.com');
UPDATE proveedor SET direccion_sede_principal =
  CASE id_municipio WHEN 1 THEN 'Zona industrial de Bogota'
    WHEN 5 THEN 'Parque empresarial de Medellin'
    WHEN 7 THEN 'Centro logistico de Cali'
    ELSE 'Parque portuario de Barranquilla' END
WHERE nit <> '900000005-1';
UPDATE multa SET descripcion='Infraccion de transito registrada para operacion de carga',
  numero_referencia=replace(numero_referencia,'MUL-TEST','CMP-2026');

-- Las tablas de auditoria reciben cinco instantaneas de la carga inicial.
-- Se identifican como IMPORTACION_INICIAL; no se presentan como eventos del trigger.
DO $datos$
DECLARE a record; clave text;
BEGIN
  FOR a IN SELECT tablename AS audit, substring(tablename from 7) AS base
           FROM pg_tables WHERE schemaname='public' AND tablename LIKE 'audit_%'
           ORDER BY tablename LOOP
    IF a.base = 'multa' THEN
      INSERT INTO audit_multa(id_multa,operacion,fecha_operacion,datos_nuevos)
      SELECT id_multa,'IMPORTACION_INICIAL','2026-11-13 12:00-05'::timestamptz,to_jsonb(m)
      FROM multa m ORDER BY id_multa LIMIT 5;
    ELSE
      SELECT att.attname INTO clave FROM pg_constraint c
      JOIN pg_attribute att ON att.attrelid=c.conrelid AND att.attnum=ANY(c.conkey)
      WHERE c.conrelid=to_regclass(format('public.%I',a.base)) AND c.contype='p'
      LIMIT 1;
      EXECUTE format('INSERT INTO %I(id_registro,operacion,fecha_operacion,datos_nuevos)
        SELECT to_jsonb(t)->>%L, %L, %L::timestamptz,
        CASE WHEN %L=%L THEN to_jsonb(t)-%L ELSE to_jsonb(t) END
        FROM %I t ORDER BY to_jsonb(t)->>%L LIMIT 5',
        a.audit,clave,'IMPORTACION_INICIAL','2026-11-13 12:00-05',
        a.base,'usuario','password_hash',a.base,clave);
    END IF;
  END LOOP;
END $datos$;

-- Reajustar secuencias de las dos tablas extendidas.
SELECT setval(pg_get_serial_sequence('public.bodega','id_bodega'),(SELECT max(id_bodega) FROM bodega));
SELECT setval(pg_get_serial_sequence('public.solicitud','id_solicitud'),(SELECT max(id_solicitud) FROM solicitud));
COMMIT;
