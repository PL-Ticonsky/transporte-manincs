#!/usr/bin/env python3
"""Genera el SQL de actualización existente desde maestros y catálogo verificado.
No conecta a PostgreSQL, no ejecuta SQL y no borra ni repuebla registros.
"""
from pathlib import Path
import json,re
root=Path(__file__).resolve().parents[2];expected=json.loads((root/'docs/evidencias/esquema.json').read_text())
def qi(s):return '"'+s.replace('"','""')+'"'
def ql(s):return "'"+s.replace("'","''")+"'"
def fragment(path):
 s=(root/path).read_text();return re.sub(r'(?m)^\s*(?:BEGIN|COMMIT);\s*$','',s)
out=['-- Actualización no destructiva de una base existente compatible con el modelo.\n-- Generada desde los SQL maestros; no borra ni repuebla tablas.\n-- Hacer respaldo primero. Ejecutar con ON_ERROR_STOP=1 y una cuenta de instalación.\nBEGIN;\nSET LOCAL lock_timeout=\'10s\';\nSET LOCAL search_path=pg_catalog,public;']
# Preflight: faltas estructurales requieren revisión explícita, no crear tablas vacías a ciegas.
for t in expected:
 if t['table_name']=='api_idempotencia':continue
 out.append(f"DO $pre$ BEGIN IF to_regclass('public.{t['table_name']}') IS NULL THEN RAISE EXCEPTION 'Falta tabla {t['table_name']}; la base no corresponde al modelo'; END IF; END $pre$;")
 for c in t['columnas']:
  out.append(f"DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name={ql(t['table_name'])} AND column_name={ql(c['nombre'])} AND data_type={ql(c['tipo'])}) THEN RAISE EXCEPTION 'Columna incompatible: {t['table_name']}.{c['nombre']}'; END IF; END $pre$;")
  if c['nullable']=='NO':out.append(f"ALTER TABLE public.{qi(t['table_name'])} ALTER COLUMN {qi(c['nombre'])} SET NOT NULL;")
 for c in t['restricciones'] or []:
  if c['tipo']=='n':continue
  statement=f"ALTER TABLE public.{qi(t['table_name'])} ADD CONSTRAINT {qi(c['nombre'])} {c['definicion']}"
  out.append(f"DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.{t['table_name']}'::regclass AND conname={ql(c['nombre'])}) THEN EXECUTE {ql(statement)}; END IF; END $integridad$;")
# Crear solo roles faltantes y conservar contraseñas de los ya existentes.
s=fragment('SQL/SEGURIDAD Y ROLEZ/3. Creacion de Roles DB.sql')
s=re.sub(r'CREATE ROLE (\w+) NOLOGIN;',lambda m:f"DO $rol$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_roles WHERE rolname='{m[1]}') THEN CREATE ROLE {m[1]} NOLOGIN; END IF; END $rol$;",s)
out.append(s)
s=fragment('SQL/SEGURIDAD Y ROLEZ/4. RLS.sql')
# Quitar únicamente políticas que se reinstalan, por tabla y nombre.
for name,table in re.findall(r'CREATE POLICY\s+(\w+)\s+ON\s+(?:public\.)?(\w+)',s,re.I):
 out.append(f'DROP POLICY IF EXISTS {qi(name)} ON public.{qi(table)};')
out.append("DO $politicas$ DECLARE t record; BEGIN FOR t IN SELECT tablename FROM pg_tables WHERE schemaname='public' LOOP EXECUTE format('DROP POLICY IF EXISTS rls_sudo_select ON public.%I',t.tablename); END LOOP; END $politicas$;")
s=s.replace("AND c.relrowsecurity = true","AND c.relrowsecurity = true AND c.relname <> 'api_idempotencia'")
out.append(s)
for path in ['SQL/TRIGGERS (TIGRES)/NORMALIZACION/1. Normalizacion.sql','SQL/TRIGGERS (TIGRES)/AUDITORIA/1. Auditoria.sql','SQL/FUNCIONES ALMACENADAS/2. Implementacion de las funciones.sql','API/sql/03_soporte_backend.sql','SQL/FUNCIONES ALMACENADAS/3. Procedimientos de negocio.sql','SQL/DDL/3. Indices de consulta.sql']:
 out.append('-- Maestro: '+path+'\n'+fragment(path))
out.append('''-- Habilitar cuentas de las fichas existentes; no sobrescribe contraseñas.
-- La clave 123 solo se asigna a los LOGIN sintéticos que antes no existían.
DO $cuentas$
DECLARE u record; grupo text; tabla text;
BEGIN
 FOR u IN SELECT cedula FROM public.usuario LOOP
  IF NOT EXISTS(SELECT 1 FROM pg_roles WHERE rolname=u.cedula) THEN
   EXECUTE format('CREATE ROLE %I LOGIN INHERIT NOSUPERUSER NOCREATEDB NOCREATEROLE NOBYPASSRLS PASSWORD %L',u.cedula,'123');
  ELSIF EXISTS(SELECT 1 FROM pg_roles WHERE rolname=u.cedula AND (rolsuper OR rolbypassrls OR rolcreatedb OR rolcreaterole OR NOT rolcanlogin)) THEN
   RAISE EXCEPTION 'El LOGIN existente % requiere revisión de privilegios',u.cedula;
  END IF;
  EXECUTE format('GRANT usuario TO %I',u.cedula);
  FOREACH grupo IN ARRAY ARRAY['sudo','admin','gerente','analista','conductor','propietario','gestor_rutas'] LOOP
   tabla:=grupo;
   IF EXISTS(SELECT 1 FROM information_schema.tables WHERE table_schema='public' AND table_name=tabla) THEN
    EXECUTE format('SELECT EXISTS(SELECT 1 FROM public.%I WHERE cedula=$1)',tabla) INTO u.especializado USING u.cedula;
    IF u.especializado THEN EXECUTE format('GRANT %I TO %I',grupo,u.cedula); END IF;
   END IF;
  END LOOP;
 END LOOP;
END $cuentas$;
COMMIT;
'''.replace('DECLARE u record; grupo text; tabla text;','DECLARE u record; grupo text; tabla text; especializado boolean;').replace('INTO u.especializado','INTO especializado').replace('IF u.especializado','IF especializado'))
path=root/'sql/20_actualizar_existente.sql';path.write_text(re.sub(r'(?m)^[ \t]+$', '', '\n\n'.join(out)));print('Generada actualización:',len(out),'bloques',path.stat().st_size,'bytes')
