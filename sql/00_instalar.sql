-- Ejecutar SOLO en una base vacía; requiere cuenta de instalación SUPERUSER.
-- psql -X -v ON_ERROR_STOP=1 -d base_temporal -f sql/00_instalar.sql
-- No ejecuta ClearDB ni Restaurar registros. Detiene la instalación ante errores.
\set ON_ERROR_STOP on
\ir 01_create.sql
\ir 02_datos.sql
\ir 03_roles.sql
\ir 04_rls.sql
\ir 05_normalizacion.sql
\ir 06_auditoria.sql
\ir 07_funciones.sql
\ir 08_cuentas.sql
\ir 09_vistas_backend.sql
\ir 10_procedimientos_triggers.sql
\ir 11_indices.sql
