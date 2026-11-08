/* Ejemplo opcional de alta manual
CREATE ROLE "1000000020" LOGIN PASSWORD 'ClaveDePrueba20!';
GRANT usuario TO "1000000020";
*/

-- Cuentas sintéticas de prueba con la contraseña 123.
BEGIN;

SET LOCAL password_encryption = 'scram-sha-256';

CREATE ROLE "1000000001" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000002" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000003" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000004" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000005" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000006" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000007" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000008" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000009" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000010" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000011" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000012" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000013" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000014" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000015" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000016" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000017" LOGIN INHERIT PASSWORD '123';
CREATE ROLE "1000000018" LOGIN INHERIT PASSWORD '123';

GRANT sudo TO "1000000001";
GRANT analista TO "1000000002", "1000000011";
GRANT admin TO "1000000003", "1000000012";
GRANT gerente TO "1000000004", "1000000013", "1000000014";
GRANT conductor TO "1000000005", "1000000006", "1000000007",
                   "1000000008", "1000000009", "1000000015";
GRANT propietario TO "1000000009", "1000000010",
                     "1000000016", "1000000017";
GRANT gestor_rutas TO "1000000018";

COMMIT;

-- Pruebas manuales de roles y RLS. Ejecutar cada bloque por separado
-- desde una sesión de superusuario. Dos casos esperan errores de permisos.

/* 1. Sudo · 1000000001
BEGIN;
SET LOCAL SESSION AUTHORIZATION "1000000001";

SELECT session_user AS cedula_conectada, current_user AS rol_efectivo;
-- Ambas columnas devuelven 1000000001.

SELECT id_manifiesto FROM public.manifiesto ORDER BY id_manifiesto;
-- Se esperan 1, 2, 3, 4, 5 y 6.

ROLLBACK;
*/

/* 2. Usuario base y conductor · 1000000005
BEGIN;
SET LOCAL SESSION AUTHORIZATION "1000000005";

SELECT cedula FROM public.usuario;
-- Se espera solo 1000000005.

SELECT id_manifiesto FROM public.manifiesto ORDER BY id_manifiesto;
-- Se esperan 1 y 3.

ROLLBACK;
*/

/* 3. Segundo conductor · 1000000006
BEGIN;
SET LOCAL SESSION AUTHORIZATION "1000000006";

SELECT id_manifiesto FROM public.manifiesto ORDER BY id_manifiesto;
-- Se espera solo 2.

ROLLBACK;
*/

/* 4. Conductor y propietario · 1000000009
BEGIN;
SET LOCAL SESSION AUTHORIZATION "1000000009";

SELECT id_manifiesto FROM public.manifiesto ORDER BY id_manifiesto;
-- Se esperan 1, 2 y 3 por los equipos de su propiedad, y 6 como conductor.

ROLLBACK;
*/

/* 5. Propietario · 1000000010
BEGIN;
SET LOCAL SESSION AUTHORIZATION "1000000010";

SELECT placa FROM public.tractocamion ORDER BY placa;
-- Se esperan TRK003 y TRK004.

ROLLBACK;
*/

/* 6. Analista · 1000000002
BEGIN;
SET LOCAL SESSION AUTHORIZATION "1000000002";

SELECT count(*) FROM public.solicitud;
-- Se esperan 12 solicitudes.

SELECT count(*) FROM public.ruta;
-- Se espera 0 con el script actual. Falta una política RLS de lectura para analista.

ROLLBACK;
*/

/* 7. Administrador · 1000000003
BEGIN;
SET LOCAL SESSION AUTHORIZATION "1000000003";

SELECT id_manifiesto FROM public.manifiesto ORDER BY id_manifiesto;
-- Se esperan 1, 3 y 5.

ROLLBACK;
*/

/* 8. Gerente · 1000000004
BEGIN;
SET LOCAL SESSION AUTHORIZATION "1000000004";

SELECT id_bodega FROM public.bodega;
-- Se espera un error de permisos con los GRANT actuales.
-- Al corregir el GRANT de lectura para gerente, se espera solo la bodega 1.

ROLLBACK;
*/

/* 9. Gestor de rutas · 1000000018
BEGIN;
SET LOCAL SESSION AUTHORIZATION "1000000018";

SELECT count(*) FROM public.ruta;
-- Se esperan 6 rutas.

SELECT count(*) FROM public.ruta_segmento;
-- Se esperan 12 segmentos.

ROLLBACK;
*/

/* 10. Escritura denegada al conductor · 1000000005
BEGIN;
SET LOCAL SESSION AUTHORIZATION "1000000005";

UPDATE public.manifiesto
SET estado_manifiesto = estado_manifiesto
WHERE id_manifiesto = 1;
-- Se espera un error de permisos. El conductor puede leer el manifiesto.

ROLLBACK;
*/
