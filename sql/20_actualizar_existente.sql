-- Actualización no destructiva de una base existente compatible con el modelo.
-- Generada desde los SQL maestros; no borra ni repuebla tablas.
-- Hacer respaldo primero. Ejecutar con ON_ERROR_STOP=1 y una cuenta de instalación.
BEGIN;
SET LOCAL lock_timeout='10s';
SET LOCAL search_path=pg_catalog,public;

DO $pre$ BEGIN IF to_regclass('public.admin') IS NULL THEN RAISE EXCEPTION 'Falta tabla admin; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='admin' AND column_name='cedula' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: admin.cedula'; END IF; END $pre$;

ALTER TABLE public."admin" ALTER COLUMN "cedula" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='admin' AND column_name='fecha_asignacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: admin.fecha_asignacion'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.admin'::regclass AND conname='pk_admin') THEN EXECUTE 'ALTER TABLE public."admin" ADD CONSTRAINT "pk_admin" PRIMARY KEY (cedula)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.admin'::regclass AND conname='fk_admin_cedula') THEN EXECUTE 'ALTER TABLE public."admin" ADD CONSTRAINT "fk_admin_cedula" FOREIGN KEY (cedula) REFERENCES usuario(cedula)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.analista') IS NULL THEN RAISE EXCEPTION 'Falta tabla analista; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='analista' AND column_name='cedula' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: analista.cedula'; END IF; END $pre$;

ALTER TABLE public."analista" ALTER COLUMN "cedula" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='analista' AND column_name='fecha_asignacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: analista.fecha_asignacion'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.analista'::regclass AND conname='pk_analista') THEN EXECUTE 'ALTER TABLE public."analista" ADD CONSTRAINT "pk_analista" PRIMARY KEY (cedula)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.analista'::regclass AND conname='fk_analista_cedula') THEN EXECUTE 'ALTER TABLE public."analista" ADD CONSTRAINT "fk_analista_cedula" FOREIGN KEY (cedula) REFERENCES usuario(cedula)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.arriendo_semirremolque') IS NULL THEN RAISE EXCEPTION 'Falta tabla arriendo_semirremolque; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='arriendo_semirremolque' AND column_name='id_arriendo_semirremolque' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: arriendo_semirremolque.id_arriendo_semirremolque'; END IF; END $pre$;

ALTER TABLE public."arriendo_semirremolque" ALTER COLUMN "id_arriendo_semirremolque" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='arriendo_semirremolque' AND column_name='placa_semirremolque' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: arriendo_semirremolque.placa_semirremolque'; END IF; END $pre$;

ALTER TABLE public."arriendo_semirremolque" ALTER COLUMN "placa_semirremolque" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='arriendo_semirremolque' AND column_name='valor_arriendo' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: arriendo_semirremolque.valor_arriendo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='arriendo_semirremolque' AND column_name='periodicidad' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: arriendo_semirremolque.periodicidad'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='arriendo_semirremolque' AND column_name='fecha_inicio' AND data_type='date') THEN RAISE EXCEPTION 'Columna incompatible: arriendo_semirremolque.fecha_inicio'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='arriendo_semirremolque' AND column_name='fecha_fin' AND data_type='date') THEN RAISE EXCEPTION 'Columna incompatible: arriendo_semirremolque.fecha_fin'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='arriendo_semirremolque' AND column_name='fecha_pago' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: arriendo_semirremolque.fecha_pago'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='arriendo_semirremolque' AND column_name='estado_pago' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: arriendo_semirremolque.estado_pago'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.arriendo_semirremolque'::regclass AND conname='pk_arriendo_semirremolque') THEN EXECUTE 'ALTER TABLE public."arriendo_semirremolque" ADD CONSTRAINT "pk_arriendo_semirremolque" PRIMARY KEY (id_arriendo_semirremolque)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.arriendo_semirremolque'::regclass AND conname='fk_arriendo_semirremolque_placa_semirremolque') THEN EXECUTE 'ALTER TABLE public."arriendo_semirremolque" ADD CONSTRAINT "fk_arriendo_semirremolque_placa_semirremolque" FOREIGN KEY (placa_semirremolque) REFERENCES semirremolque(placa)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.arriendo_semirremolque'::regclass AND conname='ck_arriendo_semirremolque_valor_arriendo') THEN EXECUTE 'ALTER TABLE public."arriendo_semirremolque" ADD CONSTRAINT "ck_arriendo_semirremolque_valor_arriendo" CHECK (((valor_arriendo IS NULL) OR ((valor_arriendo > (0)::numeric) AND (valor_arriendo < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.arriendo_semirremolque'::regclass AND conname='ck_arriendo_semirremolque_fecha_inicio_fecha_fin') THEN EXECUTE 'ALTER TABLE public."arriendo_semirremolque" ADD CONSTRAINT "ck_arriendo_semirremolque_fecha_inicio_fecha_fin" CHECK (((fecha_inicio IS NULL) OR (fecha_fin IS NULL) OR (fecha_fin >= fecha_inicio)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.arriendo_semirremolque'::regclass AND conname='ck_arriendo_semirremolque_estado_pago') THEN EXECUTE 'ALTER TABLE public."arriendo_semirremolque" ADD CONSTRAINT "ck_arriendo_semirremolque_estado_pago" CHECK (((estado_pago IS NULL) OR (lower(btrim(estado_pago)) = ANY (ARRAY[''pendiente''::text, ''pagado''::text, ''cancelado''::text]))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.arriendo_semirremolque'::regclass AND conname='ck_arriendo_semirremolque_pago_con_fecha') THEN EXECUTE 'ALTER TABLE public."arriendo_semirremolque" ADD CONSTRAINT "ck_arriendo_semirremolque_pago_con_fecha" CHECK (((lower(btrim(estado_pago)) IS DISTINCT FROM ''pagado''::text) OR (fecha_pago IS NOT NULL)))'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.arriendo_tractocamion') IS NULL THEN RAISE EXCEPTION 'Falta tabla arriendo_tractocamion; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='arriendo_tractocamion' AND column_name='id_arriendo_tractocamion' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: arriendo_tractocamion.id_arriendo_tractocamion'; END IF; END $pre$;

ALTER TABLE public."arriendo_tractocamion" ALTER COLUMN "id_arriendo_tractocamion" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='arriendo_tractocamion' AND column_name='placa_tractocamion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: arriendo_tractocamion.placa_tractocamion'; END IF; END $pre$;

ALTER TABLE public."arriendo_tractocamion" ALTER COLUMN "placa_tractocamion" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='arriendo_tractocamion' AND column_name='valor_arriendo' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: arriendo_tractocamion.valor_arriendo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='arriendo_tractocamion' AND column_name='periodicidad' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: arriendo_tractocamion.periodicidad'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='arriendo_tractocamion' AND column_name='fecha_inicio' AND data_type='date') THEN RAISE EXCEPTION 'Columna incompatible: arriendo_tractocamion.fecha_inicio'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='arriendo_tractocamion' AND column_name='fecha_fin' AND data_type='date') THEN RAISE EXCEPTION 'Columna incompatible: arriendo_tractocamion.fecha_fin'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='arriendo_tractocamion' AND column_name='fecha_pago' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: arriendo_tractocamion.fecha_pago'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='arriendo_tractocamion' AND column_name='estado_pago' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: arriendo_tractocamion.estado_pago'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.arriendo_tractocamion'::regclass AND conname='pk_arriendo_tractocamion') THEN EXECUTE 'ALTER TABLE public."arriendo_tractocamion" ADD CONSTRAINT "pk_arriendo_tractocamion" PRIMARY KEY (id_arriendo_tractocamion)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.arriendo_tractocamion'::regclass AND conname='fk_arriendo_tractocamion_placa_tractocamion') THEN EXECUTE 'ALTER TABLE public."arriendo_tractocamion" ADD CONSTRAINT "fk_arriendo_tractocamion_placa_tractocamion" FOREIGN KEY (placa_tractocamion) REFERENCES tractocamion(placa)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.arriendo_tractocamion'::regclass AND conname='ck_arriendo_tractocamion_valor_arriendo') THEN EXECUTE 'ALTER TABLE public."arriendo_tractocamion" ADD CONSTRAINT "ck_arriendo_tractocamion_valor_arriendo" CHECK (((valor_arriendo IS NULL) OR ((valor_arriendo > (0)::numeric) AND (valor_arriendo < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.arriendo_tractocamion'::regclass AND conname='ck_arriendo_tractocamion_fecha_inicio_fecha_fin') THEN EXECUTE 'ALTER TABLE public."arriendo_tractocamion" ADD CONSTRAINT "ck_arriendo_tractocamion_fecha_inicio_fecha_fin" CHECK (((fecha_inicio IS NULL) OR (fecha_fin IS NULL) OR (fecha_fin >= fecha_inicio)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.arriendo_tractocamion'::regclass AND conname='ck_arriendo_tractocamion_estado_pago') THEN EXECUTE 'ALTER TABLE public."arriendo_tractocamion" ADD CONSTRAINT "ck_arriendo_tractocamion_estado_pago" CHECK (((estado_pago IS NULL) OR (lower(btrim(estado_pago)) = ANY (ARRAY[''pendiente''::text, ''pagado''::text, ''cancelado''::text]))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.arriendo_tractocamion'::regclass AND conname='ck_arriendo_tractocamion_pago_con_fecha') THEN EXECUTE 'ALTER TABLE public."arriendo_tractocamion" ADD CONSTRAINT "ck_arriendo_tractocamion_pago_con_fecha" CHECK (((lower(btrim(estado_pago)) IS DISTINCT FROM ''pagado''::text) OR (fecha_pago IS NOT NULL)))'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_admin') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_admin; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_admin' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_admin.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_admin" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_admin' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_admin.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_admin' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_admin.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_admin' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_admin.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_admin' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_admin.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_admin' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_admin.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_admin' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_admin.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_admin'::regclass AND conname='pk_audit_admin') THEN EXECUTE 'ALTER TABLE public."audit_admin" ADD CONSTRAINT "pk_audit_admin" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_analista') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_analista; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_analista' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_analista.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_analista" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_analista' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_analista.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_analista' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_analista.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_analista' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_analista.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_analista' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_analista.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_analista' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_analista.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_analista' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_analista.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_analista'::regclass AND conname='pk_audit_analista') THEN EXECUTE 'ALTER TABLE public."audit_analista" ADD CONSTRAINT "pk_audit_analista" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_arriendo_semirremolque') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_arriendo_semirremolque; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_arriendo_semirremolque' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_arriendo_semirremolque.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_arriendo_semirremolque" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_arriendo_semirremolque' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_arriendo_semirremolque.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_arriendo_semirremolque' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_arriendo_semirremolque.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_arriendo_semirremolque' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_arriendo_semirremolque.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_arriendo_semirremolque' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_arriendo_semirremolque.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_arriendo_semirremolque' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_arriendo_semirremolque.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_arriendo_semirremolque' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_arriendo_semirremolque.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_arriendo_semirremolque'::regclass AND conname='pk_audit_arriendo_semirremolque') THEN EXECUTE 'ALTER TABLE public."audit_arriendo_semirremolque" ADD CONSTRAINT "pk_audit_arriendo_semirremolque" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_arriendo_tractocamion') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_arriendo_tractocamion; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_arriendo_tractocamion' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_arriendo_tractocamion.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_arriendo_tractocamion" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_arriendo_tractocamion' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_arriendo_tractocamion.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_arriendo_tractocamion' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_arriendo_tractocamion.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_arriendo_tractocamion' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_arriendo_tractocamion.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_arriendo_tractocamion' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_arriendo_tractocamion.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_arriendo_tractocamion' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_arriendo_tractocamion.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_arriendo_tractocamion' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_arriendo_tractocamion.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_arriendo_tractocamion'::regclass AND conname='pk_audit_arriendo_tractocamion') THEN EXECUTE 'ALTER TABLE public."audit_arriendo_tractocamion" ADD CONSTRAINT "pk_audit_arriendo_tractocamion" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_bodega') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_bodega; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_bodega' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_bodega.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_bodega" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_bodega' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_bodega.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_bodega' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_bodega.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_bodega' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_bodega.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_bodega' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_bodega.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_bodega' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_bodega.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_bodega' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_bodega.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_bodega'::regclass AND conname='pk_audit_bodega') THEN EXECUTE 'ALTER TABLE public."audit_bodega" ADD CONSTRAINT "pk_audit_bodega" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_conductor') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_conductor; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_conductor' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_conductor.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_conductor" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_conductor' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_conductor.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_conductor' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_conductor.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_conductor' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_conductor.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_conductor' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_conductor.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_conductor' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_conductor.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_conductor' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_conductor.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_conductor'::regclass AND conname='pk_audit_conductor') THEN EXECUTE 'ALTER TABLE public."audit_conductor" ADD CONSTRAINT "pk_audit_conductor" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_cotizacion_solicitud') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_cotizacion_solicitud; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_cotizacion_solicitud' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_cotizacion_solicitud.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_cotizacion_solicitud" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_cotizacion_solicitud' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_cotizacion_solicitud.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_cotizacion_solicitud' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_cotizacion_solicitud.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_cotizacion_solicitud' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_cotizacion_solicitud.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_cotizacion_solicitud' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_cotizacion_solicitud.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_cotizacion_solicitud' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_cotizacion_solicitud.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_cotizacion_solicitud' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_cotizacion_solicitud.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_cotizacion_solicitud'::regclass AND conname='pk_audit_cotizacion_solicitud') THEN EXECUTE 'ALTER TABLE public."audit_cotizacion_solicitud" ADD CONSTRAINT "pk_audit_cotizacion_solicitud" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_gerente') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_gerente; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_gerente' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_gerente.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_gerente" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_gerente' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_gerente.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_gerente' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_gerente.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_gerente' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_gerente.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_gerente' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_gerente.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_gerente' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_gerente.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_gerente' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_gerente.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_gerente'::regclass AND conname='pk_audit_gerente') THEN EXECUTE 'ALTER TABLE public."audit_gerente" ADD CONSTRAINT "pk_audit_gerente" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_gestor_rutas') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_gestor_rutas; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_gestor_rutas' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_gestor_rutas.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_gestor_rutas" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_gestor_rutas' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_gestor_rutas.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_gestor_rutas' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_gestor_rutas.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_gestor_rutas' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_gestor_rutas.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_gestor_rutas' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_gestor_rutas.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_gestor_rutas' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_gestor_rutas.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_gestor_rutas' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_gestor_rutas.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_gestor_rutas'::regclass AND conname='pk_audit_gestor_rutas') THEN EXECUTE 'ALTER TABLE public."audit_gestor_rutas" ADD CONSTRAINT "pk_audit_gestor_rutas" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_liquidacion_conductor') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_liquidacion_conductor; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_conductor' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_conductor.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_liquidacion_conductor" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_conductor' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_conductor.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_conductor' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_conductor.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_conductor' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_conductor.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_conductor' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_conductor.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_conductor' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_conductor.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_conductor' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_conductor.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_liquidacion_conductor'::regclass AND conname='pk_audit_liquidacion_conductor') THEN EXECUTE 'ALTER TABLE public."audit_liquidacion_conductor" ADD CONSTRAINT "pk_audit_liquidacion_conductor" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_liquidacion_semirremolque') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_liquidacion_semirremolque; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_semirremolque' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_semirremolque.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_liquidacion_semirremolque" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_semirremolque' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_semirremolque.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_semirremolque' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_semirremolque.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_semirremolque' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_semirremolque.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_semirremolque' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_semirremolque.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_semirremolque' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_semirremolque.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_semirremolque' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_semirremolque.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_liquidacion_semirremolque'::regclass AND conname='pk_audit_liquidacion_semirremolque') THEN EXECUTE 'ALTER TABLE public."audit_liquidacion_semirremolque" ADD CONSTRAINT "pk_audit_liquidacion_semirremolque" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_liquidacion_tractocamion') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_liquidacion_tractocamion; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_tractocamion' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_tractocamion.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_liquidacion_tractocamion" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_tractocamion' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_tractocamion.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_tractocamion' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_tractocamion.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_tractocamion' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_tractocamion.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_tractocamion' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_tractocamion.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_tractocamion' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_tractocamion.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_liquidacion_tractocamion' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_liquidacion_tractocamion.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_liquidacion_tractocamion'::regclass AND conname='pk_audit_liquidacion_tractocamion') THEN EXECUTE 'ALTER TABLE public."audit_liquidacion_tractocamion" ADD CONSTRAINT "pk_audit_liquidacion_tractocamion" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_manifiesto') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_manifiesto; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_manifiesto' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_manifiesto.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_manifiesto" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_manifiesto' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_manifiesto.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_manifiesto' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_manifiesto.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_manifiesto' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_manifiesto.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_manifiesto' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_manifiesto.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_manifiesto' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_manifiesto.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_manifiesto' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_manifiesto.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_manifiesto'::regclass AND conname='pk_audit_manifiesto') THEN EXECUTE 'ALTER TABLE public."audit_manifiesto" ADD CONSTRAINT "pk_audit_manifiesto" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_multa') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_multa; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_multa' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_multa.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_multa" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_multa' AND column_name='id_multa' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_multa.id_multa'; END IF; END $pre$;

ALTER TABLE public."audit_multa" ALTER COLUMN "id_multa" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_multa' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_multa.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_multa' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_multa.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_multa' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_multa.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_multa' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_multa.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_multa' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_multa.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_multa'::regclass AND conname='pk_audit_multa') THEN EXECUTE 'ALTER TABLE public."audit_multa" ADD CONSTRAINT "pk_audit_multa" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_multa'::regclass AND conname='fk_audit_multa_id_multa') THEN EXECUTE 'ALTER TABLE public."audit_multa" ADD CONSTRAINT "fk_audit_multa_id_multa" FOREIGN KEY (id_multa) REFERENCES multa(id_multa)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_propietario') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_propietario; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_propietario' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_propietario.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_propietario" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_propietario' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_propietario.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_propietario' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_propietario.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_propietario' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_propietario.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_propietario' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_propietario.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_propietario' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_propietario.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_propietario' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_propietario.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_propietario'::regclass AND conname='pk_audit_propietario') THEN EXECUTE 'ALTER TABLE public."audit_propietario" ADD CONSTRAINT "pk_audit_propietario" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_proveedor') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_proveedor; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_proveedor' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_proveedor.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_proveedor" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_proveedor' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_proveedor.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_proveedor' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_proveedor.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_proveedor' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_proveedor.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_proveedor' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_proveedor.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_proveedor' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_proveedor.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_proveedor' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_proveedor.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_proveedor'::regclass AND conname='pk_audit_proveedor') THEN EXECUTE 'ALTER TABLE public."audit_proveedor" ADD CONSTRAINT "pk_audit_proveedor" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_ruta') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_ruta; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_ruta' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_ruta.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_ruta" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_ruta' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_ruta.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_ruta' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_ruta.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_ruta' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_ruta.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_ruta' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_ruta.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_ruta' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_ruta.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_ruta' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_ruta.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_ruta'::regclass AND conname='pk_audit_ruta') THEN EXECUTE 'ALTER TABLE public."audit_ruta" ADD CONSTRAINT "pk_audit_ruta" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_salario_base') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_salario_base; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_salario_base' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_salario_base.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_salario_base" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_salario_base' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_salario_base.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_salario_base' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_salario_base.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_salario_base' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_salario_base.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_salario_base' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_salario_base.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_salario_base' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_salario_base.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_salario_base' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_salario_base.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_salario_base'::regclass AND conname='pk_audit_salario_base') THEN EXECUTE 'ALTER TABLE public."audit_salario_base" ADD CONSTRAINT "pk_audit_salario_base" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_semirremolque') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_semirremolque; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_semirremolque' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_semirremolque.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_semirremolque" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_semirremolque' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_semirremolque.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_semirremolque' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_semirremolque.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_semirremolque' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_semirremolque.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_semirremolque' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_semirremolque.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_semirremolque' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_semirremolque.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_semirremolque' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_semirremolque.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_semirremolque'::regclass AND conname='pk_audit_semirremolque') THEN EXECUTE 'ALTER TABLE public."audit_semirremolque" ADD CONSTRAINT "pk_audit_semirremolque" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_sudo') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_sudo; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_sudo' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_sudo.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_sudo" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_sudo' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_sudo.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_sudo' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_sudo.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_sudo' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_sudo.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_sudo' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_sudo.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_sudo' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_sudo.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_sudo' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_sudo.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_sudo'::regclass AND conname='pk_audit_sudo') THEN EXECUTE 'ALTER TABLE public."audit_sudo" ADD CONSTRAINT "pk_audit_sudo" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_telefono') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_telefono; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_telefono' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_telefono.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_telefono" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_telefono' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_telefono.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_telefono' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_telefono.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_telefono' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_telefono.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_telefono' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_telefono.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_telefono' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_telefono.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_telefono' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_telefono.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_telefono'::regclass AND conname='pk_audit_telefono') THEN EXECUTE 'ALTER TABLE public."audit_telefono" ADD CONSTRAINT "pk_audit_telefono" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_tipo_carga') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_tipo_carga; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_tipo_carga' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_tipo_carga.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_tipo_carga" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_tipo_carga' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_tipo_carga.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_tipo_carga' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_tipo_carga.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_tipo_carga' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_tipo_carga.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_tipo_carga' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_tipo_carga.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_tipo_carga' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_tipo_carga.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_tipo_carga' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_tipo_carga.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_tipo_carga'::regclass AND conname='pk_audit_tipo_carga') THEN EXECUTE 'ALTER TABLE public."audit_tipo_carga" ADD CONSTRAINT "pk_audit_tipo_carga" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_tractocamion') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_tractocamion; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_tractocamion' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_tractocamion.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_tractocamion" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_tractocamion' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_tractocamion.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_tractocamion' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_tractocamion.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_tractocamion' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_tractocamion.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_tractocamion' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_tractocamion.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_tractocamion' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_tractocamion.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_tractocamion' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_tractocamion.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_tractocamion'::regclass AND conname='pk_audit_tractocamion') THEN EXECUTE 'ALTER TABLE public."audit_tractocamion" ADD CONSTRAINT "pk_audit_tractocamion" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.audit_usuario') IS NULL THEN RAISE EXCEPTION 'Falta tabla audit_usuario; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_usuario' AND column_name='id_auditoria' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: audit_usuario.id_auditoria'; END IF; END $pre$;

ALTER TABLE public."audit_usuario" ALTER COLUMN "id_auditoria" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_usuario' AND column_name='id_registro' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_usuario.id_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_usuario' AND column_name='operacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: audit_usuario.operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_usuario' AND column_name='fecha_operacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: audit_usuario.fecha_operacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_usuario' AND column_name='cedula_responsable' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: audit_usuario.cedula_responsable'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_usuario' AND column_name='datos_anteriores' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_usuario.datos_anteriores'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='audit_usuario' AND column_name='datos_nuevos' AND data_type='jsonb') THEN RAISE EXCEPTION 'Columna incompatible: audit_usuario.datos_nuevos'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.audit_usuario'::regclass AND conname='pk_audit_usuario') THEN EXECUTE 'ALTER TABLE public."audit_usuario" ADD CONSTRAINT "pk_audit_usuario" PRIMARY KEY (id_auditoria)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.bodega') IS NULL THEN RAISE EXCEPTION 'Falta tabla bodega; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='bodega' AND column_name='id_bodega' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: bodega.id_bodega'; END IF; END $pre$;

ALTER TABLE public."bodega" ALTER COLUMN "id_bodega" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='bodega' AND column_name='nit_proveedor' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: bodega.nit_proveedor'; END IF; END $pre$;

ALTER TABLE public."bodega" ALTER COLUMN "nit_proveedor" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='bodega' AND column_name='cedula_gerente' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: bodega.cedula_gerente'; END IF; END $pre$;

ALTER TABLE public."bodega" ALTER COLUMN "cedula_gerente" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='bodega' AND column_name='direccion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: bodega.direccion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='bodega' AND column_name='id_municipio' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: bodega.id_municipio'; END IF; END $pre$;

ALTER TABLE public."bodega" ALTER COLUMN "id_municipio" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='bodega' AND column_name='nombre_bodega' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: bodega.nombre_bodega'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='bodega' AND column_name='fecha_registro' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: bodega.fecha_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='bodega' AND column_name='activa' AND data_type='boolean') THEN RAISE EXCEPTION 'Columna incompatible: bodega.activa'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.bodega'::regclass AND conname='pk_bodega') THEN EXECUTE 'ALTER TABLE public."bodega" ADD CONSTRAINT "pk_bodega" PRIMARY KEY (id_bodega)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.bodega'::regclass AND conname='bodega_cedula_gerente_key') THEN EXECUTE 'ALTER TABLE public."bodega" ADD CONSTRAINT "bodega_cedula_gerente_key" UNIQUE (cedula_gerente)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.bodega'::regclass AND conname='fk_bodega_nit_proveedor') THEN EXECUTE 'ALTER TABLE public."bodega" ADD CONSTRAINT "fk_bodega_nit_proveedor" FOREIGN KEY (nit_proveedor) REFERENCES proveedor(nit)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.bodega'::regclass AND conname='fk_bodega_cedula_gerente') THEN EXECUTE 'ALTER TABLE public."bodega" ADD CONSTRAINT "fk_bodega_cedula_gerente" FOREIGN KEY (cedula_gerente) REFERENCES gerente(cedula)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.bodega'::regclass AND conname='fk_bodega_id_municipio') THEN EXECUTE 'ALTER TABLE public."bodega" ADD CONSTRAINT "fk_bodega_id_municipio" FOREIGN KEY (id_municipio) REFERENCES municipio(id_municipio)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.conductor') IS NULL THEN RAISE EXCEPTION 'Falta tabla conductor; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='conductor' AND column_name='cedula' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: conductor.cedula'; END IF; END $pre$;

ALTER TABLE public."conductor" ALTER COLUMN "cedula" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='conductor' AND column_name='numero_licencia' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: conductor.numero_licencia'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='conductor' AND column_name='categoria_licencia' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: conductor.categoria_licencia'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='conductor' AND column_name='fecha_vencimiento_licencia' AND data_type='date') THEN RAISE EXCEPTION 'Columna incompatible: conductor.fecha_vencimiento_licencia'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='conductor' AND column_name='estado_habilitacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: conductor.estado_habilitacion'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.conductor'::regclass AND conname='pk_conductor') THEN EXECUTE 'ALTER TABLE public."conductor" ADD CONSTRAINT "pk_conductor" PRIMARY KEY (cedula)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.conductor'::regclass AND conname='conductor_numero_licencia_key') THEN EXECUTE 'ALTER TABLE public."conductor" ADD CONSTRAINT "conductor_numero_licencia_key" UNIQUE (numero_licencia)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.conductor'::regclass AND conname='fk_conductor_cedula') THEN EXECUTE 'ALTER TABLE public."conductor" ADD CONSTRAINT "fk_conductor_cedula" FOREIGN KEY (cedula) REFERENCES usuario(cedula)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.cotizacion_solicitud') IS NULL THEN RAISE EXCEPTION 'Falta tabla cotizacion_solicitud; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='cotizacion_solicitud' AND column_name='id_cotizacion' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: cotizacion_solicitud.id_cotizacion'; END IF; END $pre$;

ALTER TABLE public."cotizacion_solicitud" ALTER COLUMN "id_cotizacion" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='cotizacion_solicitud' AND column_name='id_solicitud' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: cotizacion_solicitud.id_solicitud'; END IF; END $pre$;

ALTER TABLE public."cotizacion_solicitud" ALTER COLUMN "id_solicitud" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='cotizacion_solicitud' AND column_name='cedula_analista' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: cotizacion_solicitud.cedula_analista'; END IF; END $pre$;

ALTER TABLE public."cotizacion_solicitud" ALTER COLUMN "cedula_analista" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='cotizacion_solicitud' AND column_name='tarifa_kg_km' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: cotizacion_solicitud.tarifa_kg_km'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='cotizacion_solicitud' AND column_name='peso_cotizado_kg' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: cotizacion_solicitud.peso_cotizado_kg'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='cotizacion_solicitud' AND column_name='distancia_estimada_km' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: cotizacion_solicitud.distancia_estimada_km'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='cotizacion_solicitud' AND column_name='duracion_estimada_horas' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: cotizacion_solicitud.duracion_estimada_horas'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='cotizacion_solicitud' AND column_name='valor_total' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: cotizacion_solicitud.valor_total'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='cotizacion_solicitud' AND column_name='fecha_cotizacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: cotizacion_solicitud.fecha_cotizacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='cotizacion_solicitud' AND column_name='fecha_vencimiento' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: cotizacion_solicitud.fecha_vencimiento'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='cotizacion_solicitud' AND column_name='estado_cotizacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: cotizacion_solicitud.estado_cotizacion'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.cotizacion_solicitud'::regclass AND conname='pk_cotizacion_solicitud') THEN EXECUTE 'ALTER TABLE public."cotizacion_solicitud" ADD CONSTRAINT "pk_cotizacion_solicitud" PRIMARY KEY (id_cotizacion)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.cotizacion_solicitud'::regclass AND conname='fk_cotizacion_solicitud_id_solicitud') THEN EXECUTE 'ALTER TABLE public."cotizacion_solicitud" ADD CONSTRAINT "fk_cotizacion_solicitud_id_solicitud" FOREIGN KEY (id_solicitud) REFERENCES solicitud(id_solicitud)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.cotizacion_solicitud'::regclass AND conname='fk_cotizacion_solicitud_cedula_analista') THEN EXECUTE 'ALTER TABLE public."cotizacion_solicitud" ADD CONSTRAINT "fk_cotizacion_solicitud_cedula_analista" FOREIGN KEY (cedula_analista) REFERENCES analista(cedula)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.cotizacion_solicitud'::regclass AND conname='ck_cotizacion_solicitud_tarifa_kg_km') THEN EXECUTE 'ALTER TABLE public."cotizacion_solicitud" ADD CONSTRAINT "ck_cotizacion_solicitud_tarifa_kg_km" CHECK (((tarifa_kg_km IS NOT NULL) AND (tarifa_kg_km > (0)::numeric) AND (tarifa_kg_km < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.cotizacion_solicitud'::regclass AND conname='ck_cotizacion_solicitud_peso_cotizado_kg') THEN EXECUTE 'ALTER TABLE public."cotizacion_solicitud" ADD CONSTRAINT "ck_cotizacion_solicitud_peso_cotizado_kg" CHECK (((peso_cotizado_kg IS NOT NULL) AND (peso_cotizado_kg > (0)::numeric) AND (peso_cotizado_kg < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.cotizacion_solicitud'::regclass AND conname='ck_cotizacion_solicitud_distancia_estimada_km') THEN EXECUTE 'ALTER TABLE public."cotizacion_solicitud" ADD CONSTRAINT "ck_cotizacion_solicitud_distancia_estimada_km" CHECK (((distancia_estimada_km IS NOT NULL) AND (distancia_estimada_km > (0)::numeric) AND (distancia_estimada_km < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.cotizacion_solicitud'::regclass AND conname='ck_cotizacion_solicitud_duracion_estimada_horas') THEN EXECUTE 'ALTER TABLE public."cotizacion_solicitud" ADD CONSTRAINT "ck_cotizacion_solicitud_duracion_estimada_horas" CHECK (((duracion_estimada_horas IS NULL) OR ((duracion_estimada_horas > (0)::numeric) AND (duracion_estimada_horas < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.cotizacion_solicitud'::regclass AND conname='ck_cotizacion_solicitud_valor_total') THEN EXECUTE 'ALTER TABLE public."cotizacion_solicitud" ADD CONSTRAINT "ck_cotizacion_solicitud_valor_total" CHECK (((valor_total IS NOT NULL) AND (valor_total >= (0)::numeric) AND (valor_total < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.cotizacion_solicitud'::regclass AND conname='ck_cotizacion_solicitud_valor_total_calculado') THEN EXECUTE 'ALTER TABLE public."cotizacion_solicitud" ADD CONSTRAINT "ck_cotizacion_solicitud_valor_total_calculado" CHECK ((valor_total = ((tarifa_kg_km * peso_cotizado_kg) * distancia_estimada_km)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.cotizacion_solicitud'::regclass AND conname='ck_cotizacion_solicitud_fecha_cotizacion_fecha_vencimiento') THEN EXECUTE 'ALTER TABLE public."cotizacion_solicitud" ADD CONSTRAINT "ck_cotizacion_solicitud_fecha_cotizacion_fecha_vencimiento" CHECK (((fecha_cotizacion IS NULL) OR (fecha_vencimiento IS NULL) OR (fecha_vencimiento > fecha_cotizacion)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.cotizacion_solicitud'::regclass AND conname='ck_cotizacion_solicitud_estado_cotizacion') THEN EXECUTE 'ALTER TABLE public."cotizacion_solicitud" ADD CONSTRAINT "ck_cotizacion_solicitud_estado_cotizacion" CHECK (((estado_cotizacion IS NULL) OR (lower(btrim(estado_cotizacion)) = ANY (ARRAY[''pendiente''::text, ''emitida''::text, ''aceptada''::text, ''rechazada''::text, ''vencida''::text, ''cancelada''::text, ''pagada''::text]))))'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.departamento') IS NULL THEN RAISE EXCEPTION 'Falta tabla departamento; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='departamento' AND column_name='id_departamento' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: departamento.id_departamento'; END IF; END $pre$;

ALTER TABLE public."departamento" ALTER COLUMN "id_departamento" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='departamento' AND column_name='nombre' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: departamento.nombre'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.departamento'::regclass AND conname='pk_departamento') THEN EXECUTE 'ALTER TABLE public."departamento" ADD CONSTRAINT "pk_departamento" PRIMARY KEY (id_departamento)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.gerente') IS NULL THEN RAISE EXCEPTION 'Falta tabla gerente; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='gerente' AND column_name='cedula' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: gerente.cedula'; END IF; END $pre$;

ALTER TABLE public."gerente" ALTER COLUMN "cedula" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='gerente' AND column_name='fecha_vinculacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: gerente.fecha_vinculacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='gerente' AND column_name='estado_vinculacion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: gerente.estado_vinculacion'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.gerente'::regclass AND conname='pk_gerente') THEN EXECUTE 'ALTER TABLE public."gerente" ADD CONSTRAINT "pk_gerente" PRIMARY KEY (cedula)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.gerente'::regclass AND conname='fk_gerente_cedula') THEN EXECUTE 'ALTER TABLE public."gerente" ADD CONSTRAINT "fk_gerente_cedula" FOREIGN KEY (cedula) REFERENCES usuario(cedula)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.gestor_rutas') IS NULL THEN RAISE EXCEPTION 'Falta tabla gestor_rutas; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='gestor_rutas' AND column_name='cedula' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: gestor_rutas.cedula'; END IF; END $pre$;

ALTER TABLE public."gestor_rutas" ALTER COLUMN "cedula" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='gestor_rutas' AND column_name='fecha_asignacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: gestor_rutas.fecha_asignacion'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.gestor_rutas'::regclass AND conname='pk_gestor_rutas') THEN EXECUTE 'ALTER TABLE public."gestor_rutas" ADD CONSTRAINT "pk_gestor_rutas" PRIMARY KEY (cedula)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.gestor_rutas'::regclass AND conname='fk_gestor_rutas_cedula') THEN EXECUTE 'ALTER TABLE public."gestor_rutas" ADD CONSTRAINT "fk_gestor_rutas_cedula" FOREIGN KEY (cedula) REFERENCES usuario(cedula)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.liquidacion_conductor') IS NULL THEN RAISE EXCEPTION 'Falta tabla liquidacion_conductor; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_conductor' AND column_name='id_liquidacion_conductor' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_conductor.id_liquidacion_conductor'; END IF; END $pre$;

ALTER TABLE public."liquidacion_conductor" ALTER COLUMN "id_liquidacion_conductor" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_conductor' AND column_name='id_manifiesto' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_conductor.id_manifiesto'; END IF; END $pre$;

ALTER TABLE public."liquidacion_conductor" ALTER COLUMN "id_manifiesto" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_conductor' AND column_name='valor_base_carga' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_conductor.valor_base_carga'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_conductor' AND column_name='porcentaje_conductor' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_conductor.porcentaje_conductor'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_conductor' AND column_name='valor_comision' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_conductor.valor_comision'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_conductor' AND column_name='descuentos' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_conductor.descuentos'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_conductor' AND column_name='valor_final' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_conductor.valor_final'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_conductor' AND column_name='fecha_liquidacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_conductor.fecha_liquidacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_conductor' AND column_name='fecha_pago' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_conductor.fecha_pago'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_conductor' AND column_name='estado_pago' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_conductor.estado_pago'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_conductor'::regclass AND conname='pk_liquidacion_conductor') THEN EXECUTE 'ALTER TABLE public."liquidacion_conductor" ADD CONSTRAINT "pk_liquidacion_conductor" PRIMARY KEY (id_liquidacion_conductor)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_conductor'::regclass AND conname='liquidacion_conductor_id_manifiesto_key') THEN EXECUTE 'ALTER TABLE public."liquidacion_conductor" ADD CONSTRAINT "liquidacion_conductor_id_manifiesto_key" UNIQUE (id_manifiesto)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_conductor'::regclass AND conname='fk_liquidacion_conductor_id_manifiesto') THEN EXECUTE 'ALTER TABLE public."liquidacion_conductor" ADD CONSTRAINT "fk_liquidacion_conductor_id_manifiesto" FOREIGN KEY (id_manifiesto) REFERENCES manifiesto(id_manifiesto)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_conductor'::regclass AND conname='ck_liquidacion_conductor_pago_con_fecha') THEN EXECUTE 'ALTER TABLE public."liquidacion_conductor" ADD CONSTRAINT "ck_liquidacion_conductor_pago_con_fecha" CHECK (((lower(btrim(estado_pago)) IS DISTINCT FROM ''pagado''::text) OR (fecha_pago IS NOT NULL)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_conductor'::regclass AND conname='ck_liquidacion_conductor_valor_base_carga') THEN EXECUTE 'ALTER TABLE public."liquidacion_conductor" ADD CONSTRAINT "ck_liquidacion_conductor_valor_base_carga" CHECK (((valor_base_carga IS NOT NULL) AND (valor_base_carga >= (0)::numeric) AND (valor_base_carga < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_conductor'::regclass AND conname='ck_liquidacion_conductor_valor_comision') THEN EXECUTE 'ALTER TABLE public."liquidacion_conductor" ADD CONSTRAINT "ck_liquidacion_conductor_valor_comision" CHECK (((valor_comision IS NOT NULL) AND (valor_comision >= (0)::numeric) AND (valor_comision < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_conductor'::regclass AND conname='ck_liquidacion_conductor_descuentos') THEN EXECUTE 'ALTER TABLE public."liquidacion_conductor" ADD CONSTRAINT "ck_liquidacion_conductor_descuentos" CHECK (((descuentos IS NOT NULL) AND (descuentos >= (0)::numeric) AND (descuentos < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_conductor'::regclass AND conname='ck_liquidacion_conductor_valor_final') THEN EXECUTE 'ALTER TABLE public."liquidacion_conductor" ADD CONSTRAINT "ck_liquidacion_conductor_valor_final" CHECK (((valor_final IS NOT NULL) AND (valor_final >= (0)::numeric) AND (valor_final < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_conductor'::regclass AND conname='ck_liquidacion_conductor_porcentaje') THEN EXECUTE 'ALTER TABLE public."liquidacion_conductor" ADD CONSTRAINT "ck_liquidacion_conductor_porcentaje" CHECK (((porcentaje_conductor IS NOT NULL) AND ((porcentaje_conductor >= (0)::numeric) AND (porcentaje_conductor <= (100)::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_conductor'::regclass AND conname='ck_liquidacion_conductor_comision_calculada') THEN EXECUTE 'ALTER TABLE public."liquidacion_conductor" ADD CONSTRAINT "ck_liquidacion_conductor_comision_calculada" CHECK ((valor_comision = ((valor_base_carga * porcentaje_conductor) / (100)::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_conductor'::regclass AND conname='ck_liquidacion_conductor_descuentos_limite') THEN EXECUTE 'ALTER TABLE public."liquidacion_conductor" ADD CONSTRAINT "ck_liquidacion_conductor_descuentos_limite" CHECK ((descuentos <= valor_comision))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_conductor'::regclass AND conname='ck_liquidacion_conductor_valor_final_calculado') THEN EXECUTE 'ALTER TABLE public."liquidacion_conductor" ADD CONSTRAINT "ck_liquidacion_conductor_valor_final_calculado" CHECK ((valor_final = (valor_comision - descuentos)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_conductor'::regclass AND conname='ck_liquidacion_conductor_fecha_liquidacion_fecha_pago') THEN EXECUTE 'ALTER TABLE public."liquidacion_conductor" ADD CONSTRAINT "ck_liquidacion_conductor_fecha_liquidacion_fecha_pago" CHECK (((fecha_liquidacion IS NULL) OR (fecha_pago IS NULL) OR (fecha_pago >= fecha_liquidacion)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_conductor'::regclass AND conname='ck_liquidacion_conductor_estado_pago') THEN EXECUTE 'ALTER TABLE public."liquidacion_conductor" ADD CONSTRAINT "ck_liquidacion_conductor_estado_pago" CHECK (((estado_pago IS NULL) OR (lower(btrim(estado_pago)) = ANY (ARRAY[''pendiente''::text, ''pagado''::text, ''cancelado''::text]))))'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.liquidacion_semirremolque') IS NULL THEN RAISE EXCEPTION 'Falta tabla liquidacion_semirremolque; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_semirremolque' AND column_name='id_liquidacion_semirremolque' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_semirremolque.id_liquidacion_semirremolque'; END IF; END $pre$;

ALTER TABLE public."liquidacion_semirremolque" ALTER COLUMN "id_liquidacion_semirremolque" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_semirremolque' AND column_name='id_manifiesto' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_semirremolque.id_manifiesto'; END IF; END $pre$;

ALTER TABLE public."liquidacion_semirremolque" ALTER COLUMN "id_manifiesto" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_semirremolque' AND column_name='valor_base' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_semirremolque.valor_base'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_semirremolque' AND column_name='porcentaje_propietario' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_semirremolque.porcentaje_propietario'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_semirremolque' AND column_name='valor_comision' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_semirremolque.valor_comision'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_semirremolque' AND column_name='descuentos' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_semirremolque.descuentos'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_semirremolque' AND column_name='valor_final' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_semirremolque.valor_final'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_semirremolque' AND column_name='fecha_liquidacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_semirremolque.fecha_liquidacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_semirremolque' AND column_name='fecha_pago' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_semirremolque.fecha_pago'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_semirremolque' AND column_name='estado_pago' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_semirremolque.estado_pago'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_semirremolque'::regclass AND conname='pk_liquidacion_semirremolque') THEN EXECUTE 'ALTER TABLE public."liquidacion_semirremolque" ADD CONSTRAINT "pk_liquidacion_semirremolque" PRIMARY KEY (id_liquidacion_semirremolque)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_semirremolque'::regclass AND conname='liquidacion_semirremolque_id_manifiesto_key') THEN EXECUTE 'ALTER TABLE public."liquidacion_semirremolque" ADD CONSTRAINT "liquidacion_semirremolque_id_manifiesto_key" UNIQUE (id_manifiesto)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_semirremolque'::regclass AND conname='fk_liquidacion_semirremolque_id_manifiesto') THEN EXECUTE 'ALTER TABLE public."liquidacion_semirremolque" ADD CONSTRAINT "fk_liquidacion_semirremolque_id_manifiesto" FOREIGN KEY (id_manifiesto) REFERENCES manifiesto(id_manifiesto)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_semirremolque'::regclass AND conname='ck_liquidacion_semirremolque_comision_calculada') THEN EXECUTE 'ALTER TABLE public."liquidacion_semirremolque" ADD CONSTRAINT "ck_liquidacion_semirremolque_comision_calculada" CHECK ((valor_comision = ((valor_base * porcentaje_propietario) / (100)::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_semirremolque'::regclass AND conname='ck_liquidacion_semirremolque_valor_base') THEN EXECUTE 'ALTER TABLE public."liquidacion_semirremolque" ADD CONSTRAINT "ck_liquidacion_semirremolque_valor_base" CHECK (((valor_base IS NOT NULL) AND (valor_base >= (0)::numeric) AND (valor_base < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_semirremolque'::regclass AND conname='ck_liquidacion_semirremolque_valor_comision') THEN EXECUTE 'ALTER TABLE public."liquidacion_semirremolque" ADD CONSTRAINT "ck_liquidacion_semirremolque_valor_comision" CHECK (((valor_comision IS NOT NULL) AND (valor_comision >= (0)::numeric) AND (valor_comision < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_semirremolque'::regclass AND conname='ck_liquidacion_semirremolque_descuentos') THEN EXECUTE 'ALTER TABLE public."liquidacion_semirremolque" ADD CONSTRAINT "ck_liquidacion_semirremolque_descuentos" CHECK (((descuentos IS NOT NULL) AND (descuentos >= (0)::numeric) AND (descuentos < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_semirremolque'::regclass AND conname='ck_liquidacion_semirremolque_valor_final') THEN EXECUTE 'ALTER TABLE public."liquidacion_semirremolque" ADD CONSTRAINT "ck_liquidacion_semirremolque_valor_final" CHECK (((valor_final IS NOT NULL) AND (valor_final >= (0)::numeric) AND (valor_final < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_semirremolque'::regclass AND conname='ck_liquidacion_semirremolque_porcentaje') THEN EXECUTE 'ALTER TABLE public."liquidacion_semirremolque" ADD CONSTRAINT "ck_liquidacion_semirremolque_porcentaje" CHECK (((porcentaje_propietario IS NOT NULL) AND ((porcentaje_propietario >= (0)::numeric) AND (porcentaje_propietario <= (100)::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_semirremolque'::regclass AND conname='ck_liquidacion_semirremolque_descuentos_limite') THEN EXECUTE 'ALTER TABLE public."liquidacion_semirremolque" ADD CONSTRAINT "ck_liquidacion_semirremolque_descuentos_limite" CHECK ((descuentos <= valor_comision))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_semirremolque'::regclass AND conname='ck_liquidacion_semirremolque_valor_final_calculado') THEN EXECUTE 'ALTER TABLE public."liquidacion_semirremolque" ADD CONSTRAINT "ck_liquidacion_semirremolque_valor_final_calculado" CHECK ((valor_final = (valor_comision - descuentos)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_semirremolque'::regclass AND conname='ck_liquidacion_semirremolque_fecha_liquidacion_fecha_pago') THEN EXECUTE 'ALTER TABLE public."liquidacion_semirremolque" ADD CONSTRAINT "ck_liquidacion_semirremolque_fecha_liquidacion_fecha_pago" CHECK (((fecha_liquidacion IS NULL) OR (fecha_pago IS NULL) OR (fecha_pago >= fecha_liquidacion)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_semirremolque'::regclass AND conname='ck_liquidacion_semirremolque_estado_pago') THEN EXECUTE 'ALTER TABLE public."liquidacion_semirremolque" ADD CONSTRAINT "ck_liquidacion_semirremolque_estado_pago" CHECK (((estado_pago IS NULL) OR (lower(btrim(estado_pago)) = ANY (ARRAY[''pendiente''::text, ''pagado''::text, ''cancelado''::text]))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_semirremolque'::regclass AND conname='ck_liquidacion_semirremolque_pago_con_fecha') THEN EXECUTE 'ALTER TABLE public."liquidacion_semirremolque" ADD CONSTRAINT "ck_liquidacion_semirremolque_pago_con_fecha" CHECK (((lower(btrim(estado_pago)) IS DISTINCT FROM ''pagado''::text) OR (fecha_pago IS NOT NULL)))'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.liquidacion_tractocamion') IS NULL THEN RAISE EXCEPTION 'Falta tabla liquidacion_tractocamion; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_tractocamion' AND column_name='id_liquidacion_tractocamion' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_tractocamion.id_liquidacion_tractocamion'; END IF; END $pre$;

ALTER TABLE public."liquidacion_tractocamion" ALTER COLUMN "id_liquidacion_tractocamion" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_tractocamion' AND column_name='id_manifiesto' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_tractocamion.id_manifiesto'; END IF; END $pre$;

ALTER TABLE public."liquidacion_tractocamion" ALTER COLUMN "id_manifiesto" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_tractocamion' AND column_name='valor_base' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_tractocamion.valor_base'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_tractocamion' AND column_name='porcentaje_propietario' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_tractocamion.porcentaje_propietario'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_tractocamion' AND column_name='valor_comision' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_tractocamion.valor_comision'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_tractocamion' AND column_name='descuentos' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_tractocamion.descuentos'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_tractocamion' AND column_name='valor_final' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_tractocamion.valor_final'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_tractocamion' AND column_name='fecha_liquidacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_tractocamion.fecha_liquidacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_tractocamion' AND column_name='fecha_pago' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_tractocamion.fecha_pago'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='liquidacion_tractocamion' AND column_name='estado_pago' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: liquidacion_tractocamion.estado_pago'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_tractocamion'::regclass AND conname='pk_liquidacion_tractocamion') THEN EXECUTE 'ALTER TABLE public."liquidacion_tractocamion" ADD CONSTRAINT "pk_liquidacion_tractocamion" PRIMARY KEY (id_liquidacion_tractocamion)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_tractocamion'::regclass AND conname='liquidacion_tractocamion_id_manifiesto_key') THEN EXECUTE 'ALTER TABLE public."liquidacion_tractocamion" ADD CONSTRAINT "liquidacion_tractocamion_id_manifiesto_key" UNIQUE (id_manifiesto)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_tractocamion'::regclass AND conname='fk_liquidacion_tractocamion_id_manifiesto') THEN EXECUTE 'ALTER TABLE public."liquidacion_tractocamion" ADD CONSTRAINT "fk_liquidacion_tractocamion_id_manifiesto" FOREIGN KEY (id_manifiesto) REFERENCES manifiesto(id_manifiesto)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_tractocamion'::regclass AND conname='ck_liquidacion_tractocamion_valor_base') THEN EXECUTE 'ALTER TABLE public."liquidacion_tractocamion" ADD CONSTRAINT "ck_liquidacion_tractocamion_valor_base" CHECK (((valor_base IS NOT NULL) AND (valor_base >= (0)::numeric) AND (valor_base < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_tractocamion'::regclass AND conname='ck_liquidacion_tractocamion_valor_comision') THEN EXECUTE 'ALTER TABLE public."liquidacion_tractocamion" ADD CONSTRAINT "ck_liquidacion_tractocamion_valor_comision" CHECK (((valor_comision IS NOT NULL) AND (valor_comision >= (0)::numeric) AND (valor_comision < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_tractocamion'::regclass AND conname='ck_liquidacion_tractocamion_descuentos') THEN EXECUTE 'ALTER TABLE public."liquidacion_tractocamion" ADD CONSTRAINT "ck_liquidacion_tractocamion_descuentos" CHECK (((descuentos IS NOT NULL) AND (descuentos >= (0)::numeric) AND (descuentos < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_tractocamion'::regclass AND conname='ck_liquidacion_tractocamion_valor_final') THEN EXECUTE 'ALTER TABLE public."liquidacion_tractocamion" ADD CONSTRAINT "ck_liquidacion_tractocamion_valor_final" CHECK (((valor_final IS NOT NULL) AND (valor_final >= (0)::numeric) AND (valor_final < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_tractocamion'::regclass AND conname='ck_liquidacion_tractocamion_porcentaje') THEN EXECUTE 'ALTER TABLE public."liquidacion_tractocamion" ADD CONSTRAINT "ck_liquidacion_tractocamion_porcentaje" CHECK (((porcentaje_propietario IS NOT NULL) AND ((porcentaje_propietario >= (0)::numeric) AND (porcentaje_propietario <= (100)::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_tractocamion'::regclass AND conname='ck_liquidacion_tractocamion_comision_calculada') THEN EXECUTE 'ALTER TABLE public."liquidacion_tractocamion" ADD CONSTRAINT "ck_liquidacion_tractocamion_comision_calculada" CHECK ((valor_comision = ((valor_base * porcentaje_propietario) / (100)::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_tractocamion'::regclass AND conname='ck_liquidacion_tractocamion_descuentos_limite') THEN EXECUTE 'ALTER TABLE public."liquidacion_tractocamion" ADD CONSTRAINT "ck_liquidacion_tractocamion_descuentos_limite" CHECK ((descuentos <= valor_comision))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_tractocamion'::regclass AND conname='ck_liquidacion_tractocamion_valor_final_calculado') THEN EXECUTE 'ALTER TABLE public."liquidacion_tractocamion" ADD CONSTRAINT "ck_liquidacion_tractocamion_valor_final_calculado" CHECK ((valor_final = (valor_comision - descuentos)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_tractocamion'::regclass AND conname='ck_liquidacion_tractocamion_fecha_liquidacion_fecha_pago') THEN EXECUTE 'ALTER TABLE public."liquidacion_tractocamion" ADD CONSTRAINT "ck_liquidacion_tractocamion_fecha_liquidacion_fecha_pago" CHECK (((fecha_liquidacion IS NULL) OR (fecha_pago IS NULL) OR (fecha_pago >= fecha_liquidacion)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_tractocamion'::regclass AND conname='ck_liquidacion_tractocamion_estado_pago') THEN EXECUTE 'ALTER TABLE public."liquidacion_tractocamion" ADD CONSTRAINT "ck_liquidacion_tractocamion_estado_pago" CHECK (((estado_pago IS NULL) OR (lower(btrim(estado_pago)) = ANY (ARRAY[''pendiente''::text, ''pagado''::text, ''cancelado''::text]))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.liquidacion_tractocamion'::regclass AND conname='ck_liquidacion_tractocamion_pago_con_fecha') THEN EXECUTE 'ALTER TABLE public."liquidacion_tractocamion" ADD CONSTRAINT "ck_liquidacion_tractocamion_pago_con_fecha" CHECK (((lower(btrim(estado_pago)) IS DISTINCT FROM ''pagado''::text) OR (fecha_pago IS NOT NULL)))'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.manifiesto') IS NULL THEN RAISE EXCEPTION 'Falta tabla manifiesto; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='manifiesto' AND column_name='id_manifiesto' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: manifiesto.id_manifiesto'; END IF; END $pre$;

ALTER TABLE public."manifiesto" ALTER COLUMN "id_manifiesto" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='manifiesto' AND column_name='id_pago_proveedor' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: manifiesto.id_pago_proveedor'; END IF; END $pre$;

ALTER TABLE public."manifiesto" ALTER COLUMN "id_pago_proveedor" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='manifiesto' AND column_name='cedula_admin' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: manifiesto.cedula_admin'; END IF; END $pre$;

ALTER TABLE public."manifiesto" ALTER COLUMN "cedula_admin" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='manifiesto' AND column_name='id_ruta' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: manifiesto.id_ruta'; END IF; END $pre$;

ALTER TABLE public."manifiesto" ALTER COLUMN "id_ruta" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='manifiesto' AND column_name='placa_tractocamion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: manifiesto.placa_tractocamion'; END IF; END $pre$;

ALTER TABLE public."manifiesto" ALTER COLUMN "placa_tractocamion" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='manifiesto' AND column_name='placa_semirremolque' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: manifiesto.placa_semirremolque'; END IF; END $pre$;

ALTER TABLE public."manifiesto" ALTER COLUMN "placa_semirremolque" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='manifiesto' AND column_name='cedula_conductor' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: manifiesto.cedula_conductor'; END IF; END $pre$;

ALTER TABLE public."manifiesto" ALTER COLUMN "cedula_conductor" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='manifiesto' AND column_name='numero_manifiesto_rndc' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: manifiesto.numero_manifiesto_rndc'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='manifiesto' AND column_name='fecha_creacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: manifiesto.fecha_creacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='manifiesto' AND column_name='fecha_inicio' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: manifiesto.fecha_inicio'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='manifiesto' AND column_name='fecha_finalizacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: manifiesto.fecha_finalizacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='manifiesto' AND column_name='estado_manifiesto' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: manifiesto.estado_manifiesto'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.manifiesto'::regclass AND conname='pk_manifiesto') THEN EXECUTE 'ALTER TABLE public."manifiesto" ADD CONSTRAINT "pk_manifiesto" PRIMARY KEY (id_manifiesto)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.manifiesto'::regclass AND conname='manifiesto_id_pago_proveedor_key') THEN EXECUTE 'ALTER TABLE public."manifiesto" ADD CONSTRAINT "manifiesto_id_pago_proveedor_key" UNIQUE (id_pago_proveedor)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.manifiesto'::regclass AND conname='manifiesto_numero_manifiesto_rndc_key') THEN EXECUTE 'ALTER TABLE public."manifiesto" ADD CONSTRAINT "manifiesto_numero_manifiesto_rndc_key" UNIQUE (numero_manifiesto_rndc)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.manifiesto'::regclass AND conname='fk_manifiesto_id_pago_proveedor') THEN EXECUTE 'ALTER TABLE public."manifiesto" ADD CONSTRAINT "fk_manifiesto_id_pago_proveedor" FOREIGN KEY (id_pago_proveedor) REFERENCES pago_proveedor(id_pago_proveedor)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.manifiesto'::regclass AND conname='fk_manifiesto_cedula_admin') THEN EXECUTE 'ALTER TABLE public."manifiesto" ADD CONSTRAINT "fk_manifiesto_cedula_admin" FOREIGN KEY (cedula_admin) REFERENCES admin(cedula)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.manifiesto'::regclass AND conname='fk_manifiesto_id_ruta') THEN EXECUTE 'ALTER TABLE public."manifiesto" ADD CONSTRAINT "fk_manifiesto_id_ruta" FOREIGN KEY (id_ruta) REFERENCES ruta(id_ruta)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.manifiesto'::regclass AND conname='fk_manifiesto_placa_tractocamion') THEN EXECUTE 'ALTER TABLE public."manifiesto" ADD CONSTRAINT "fk_manifiesto_placa_tractocamion" FOREIGN KEY (placa_tractocamion) REFERENCES tractocamion(placa)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.manifiesto'::regclass AND conname='fk_manifiesto_placa_semirremolque') THEN EXECUTE 'ALTER TABLE public."manifiesto" ADD CONSTRAINT "fk_manifiesto_placa_semirremolque" FOREIGN KEY (placa_semirremolque) REFERENCES semirremolque(placa)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.manifiesto'::regclass AND conname='fk_manifiesto_cedula_conductor') THEN EXECUTE 'ALTER TABLE public."manifiesto" ADD CONSTRAINT "fk_manifiesto_cedula_conductor" FOREIGN KEY (cedula_conductor) REFERENCES conductor(cedula)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.manifiesto'::regclass AND conname='ck_manifiesto_fecha_creacion_fecha_inicio') THEN EXECUTE 'ALTER TABLE public."manifiesto" ADD CONSTRAINT "ck_manifiesto_fecha_creacion_fecha_inicio" CHECK (((fecha_creacion IS NULL) OR (fecha_inicio IS NULL) OR (fecha_inicio >= fecha_creacion)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.manifiesto'::regclass AND conname='ck_manifiesto_fecha_creacion_fecha_finalizacion') THEN EXECUTE 'ALTER TABLE public."manifiesto" ADD CONSTRAINT "ck_manifiesto_fecha_creacion_fecha_finalizacion" CHECK (((fecha_creacion IS NULL) OR (fecha_finalizacion IS NULL) OR (fecha_finalizacion >= fecha_creacion)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.manifiesto'::regclass AND conname='ck_manifiesto_fecha_inicio_fecha_finalizacion') THEN EXECUTE 'ALTER TABLE public."manifiesto" ADD CONSTRAINT "ck_manifiesto_fecha_inicio_fecha_finalizacion" CHECK (((fecha_inicio IS NULL) OR (fecha_finalizacion IS NULL) OR (fecha_finalizacion >= fecha_inicio)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.manifiesto'::regclass AND conname='ck_manifiesto_estado_manifiesto') THEN EXECUTE 'ALTER TABLE public."manifiesto" ADD CONSTRAINT "ck_manifiesto_estado_manifiesto" CHECK (((estado_manifiesto IS NULL) OR (lower(btrim(estado_manifiesto)) = ANY (ARRAY[''pendiente''::text, ''programado''::text, ''asignado''::text, ''en_curso''::text, ''en_transito''::text, ''finalizado''::text, ''cancelado''::text]))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.manifiesto'::regclass AND conname='ck_manifiesto_finalizado_con_fechas') THEN EXECUTE 'ALTER TABLE public."manifiesto" ADD CONSTRAINT "ck_manifiesto_finalizado_con_fechas" CHECK (((lower(btrim(estado_manifiesto)) IS DISTINCT FROM ''finalizado''::text) OR ((fecha_inicio IS NOT NULL) AND (fecha_finalizacion IS NOT NULL))))'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.multa') IS NULL THEN RAISE EXCEPTION 'Falta tabla multa; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='multa' AND column_name='id_multa' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: multa.id_multa'; END IF; END $pre$;

ALTER TABLE public."multa" ALTER COLUMN "id_multa" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='multa' AND column_name='cedula_usuario' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: multa.cedula_usuario'; END IF; END $pre$;

ALTER TABLE public."multa" ALTER COLUMN "cedula_usuario" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='multa' AND column_name='numero_referencia' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: multa.numero_referencia'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='multa' AND column_name='descripcion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: multa.descripcion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='multa' AND column_name='valor_multa' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: multa.valor_multa'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='multa' AND column_name='fecha_imposicion' AND data_type='date') THEN RAISE EXCEPTION 'Columna incompatible: multa.fecha_imposicion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='multa' AND column_name='fecha_vencimiento' AND data_type='date') THEN RAISE EXCEPTION 'Columna incompatible: multa.fecha_vencimiento'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='multa' AND column_name='fecha_pago' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: multa.fecha_pago'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='multa' AND column_name='estado_multa' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: multa.estado_multa'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='multa' AND column_name='fecha_registro' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: multa.fecha_registro'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.multa'::regclass AND conname='pk_multa') THEN EXECUTE 'ALTER TABLE public."multa" ADD CONSTRAINT "pk_multa" PRIMARY KEY (id_multa)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.multa'::regclass AND conname='multa_numero_referencia_key') THEN EXECUTE 'ALTER TABLE public."multa" ADD CONSTRAINT "multa_numero_referencia_key" UNIQUE (numero_referencia)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.multa'::regclass AND conname='fk_multa_cedula_usuario') THEN EXECUTE 'ALTER TABLE public."multa" ADD CONSTRAINT "fk_multa_cedula_usuario" FOREIGN KEY (cedula_usuario) REFERENCES usuario(cedula)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.multa'::regclass AND conname='ck_multa_valor_multa') THEN EXECUTE 'ALTER TABLE public."multa" ADD CONSTRAINT "ck_multa_valor_multa" CHECK (((valor_multa IS NULL) OR ((valor_multa > (0)::numeric) AND (valor_multa < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.multa'::regclass AND conname='ck_multa_fecha_imposicion_fecha_vencimiento') THEN EXECUTE 'ALTER TABLE public."multa" ADD CONSTRAINT "ck_multa_fecha_imposicion_fecha_vencimiento" CHECK (((fecha_imposicion IS NULL) OR (fecha_vencimiento IS NULL) OR (fecha_vencimiento >= fecha_imposicion)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.multa'::regclass AND conname='ck_multa_fecha_imposicion_fecha_pago') THEN EXECUTE 'ALTER TABLE public."multa" ADD CONSTRAINT "ck_multa_fecha_imposicion_fecha_pago" CHECK (((fecha_imposicion IS NULL) OR (fecha_pago IS NULL) OR (fecha_pago >= fecha_imposicion)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.multa'::regclass AND conname='ck_multa_estado_multa') THEN EXECUTE 'ALTER TABLE public."multa" ADD CONSTRAINT "ck_multa_estado_multa" CHECK (((estado_multa IS NULL) OR (lower(btrim(estado_multa)) = ANY (ARRAY[''pendiente''::text, ''pagada''::text, ''anulada''::text]))))'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.municipio') IS NULL THEN RAISE EXCEPTION 'Falta tabla municipio; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='municipio' AND column_name='id_municipio' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: municipio.id_municipio'; END IF; END $pre$;

ALTER TABLE public."municipio" ALTER COLUMN "id_municipio" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='municipio' AND column_name='nombre' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: municipio.nombre'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='municipio' AND column_name='id_departamento' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: municipio.id_departamento'; END IF; END $pre$;

ALTER TABLE public."municipio" ALTER COLUMN "id_departamento" SET NOT NULL;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.municipio'::regclass AND conname='pk_municipio') THEN EXECUTE 'ALTER TABLE public."municipio" ADD CONSTRAINT "pk_municipio" PRIMARY KEY (id_municipio)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.municipio'::regclass AND conname='fk_municipio_id_departamento') THEN EXECUTE 'ALTER TABLE public."municipio" ADD CONSTRAINT "fk_municipio_id_departamento" FOREIGN KEY (id_departamento) REFERENCES departamento(id_departamento)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.pago_proveedor') IS NULL THEN RAISE EXCEPTION 'Falta tabla pago_proveedor; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='pago_proveedor' AND column_name='id_pago_proveedor' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: pago_proveedor.id_pago_proveedor'; END IF; END $pre$;

ALTER TABLE public."pago_proveedor" ALTER COLUMN "id_pago_proveedor" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='pago_proveedor' AND column_name='id_cotizacion' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: pago_proveedor.id_cotizacion'; END IF; END $pre$;

ALTER TABLE public."pago_proveedor" ALTER COLUMN "id_cotizacion" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='pago_proveedor' AND column_name='nit_proveedor' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: pago_proveedor.nit_proveedor'; END IF; END $pre$;

ALTER TABLE public."pago_proveedor" ALTER COLUMN "nit_proveedor" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='pago_proveedor' AND column_name='estado_pago' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: pago_proveedor.estado_pago'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='pago_proveedor' AND column_name='fecha_pago' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: pago_proveedor.fecha_pago'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.pago_proveedor'::regclass AND conname='pk_pago_proveedor') THEN EXECUTE 'ALTER TABLE public."pago_proveedor" ADD CONSTRAINT "pk_pago_proveedor" PRIMARY KEY (id_pago_proveedor)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.pago_proveedor'::regclass AND conname='pago_proveedor_id_cotizacion_key') THEN EXECUTE 'ALTER TABLE public."pago_proveedor" ADD CONSTRAINT "pago_proveedor_id_cotizacion_key" UNIQUE (id_cotizacion)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.pago_proveedor'::regclass AND conname='fk_pago_proveedor_id_cotizacion') THEN EXECUTE 'ALTER TABLE public."pago_proveedor" ADD CONSTRAINT "fk_pago_proveedor_id_cotizacion" FOREIGN KEY (id_cotizacion) REFERENCES cotizacion_solicitud(id_cotizacion)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.pago_proveedor'::regclass AND conname='fk_pago_proveedor_nit_proveedor') THEN EXECUTE 'ALTER TABLE public."pago_proveedor" ADD CONSTRAINT "fk_pago_proveedor_nit_proveedor" FOREIGN KEY (nit_proveedor) REFERENCES proveedor(nit)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.pago_proveedor'::regclass AND conname='ck_pago_proveedor_estado_pago') THEN EXECUTE 'ALTER TABLE public."pago_proveedor" ADD CONSTRAINT "ck_pago_proveedor_estado_pago" CHECK (((estado_pago IS NULL) OR (lower(btrim(estado_pago)) = ANY (ARRAY[''pendiente''::text, ''realizado''::text, ''cancelado''::text, ''revertido''::text]))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.pago_proveedor'::regclass AND conname='ck_pago_proveedor_pago_con_fecha') THEN EXECUTE 'ALTER TABLE public."pago_proveedor" ADD CONSTRAINT "ck_pago_proveedor_pago_con_fecha" CHECK (((lower(btrim(estado_pago)) IS DISTINCT FROM ''realizado''::text) OR (fecha_pago IS NOT NULL)))'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.propietario') IS NULL THEN RAISE EXCEPTION 'Falta tabla propietario; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='propietario' AND column_name='cedula' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: propietario.cedula'; END IF; END $pre$;

ALTER TABLE public."propietario" ALTER COLUMN "cedula" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='propietario' AND column_name='fecha_registro' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: propietario.fecha_registro'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.propietario'::regclass AND conname='pk_propietario') THEN EXECUTE 'ALTER TABLE public."propietario" ADD CONSTRAINT "pk_propietario" PRIMARY KEY (cedula)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.propietario'::regclass AND conname='fk_propietario_cedula') THEN EXECUTE 'ALTER TABLE public."propietario" ADD CONSTRAINT "fk_propietario_cedula" FOREIGN KEY (cedula) REFERENCES usuario(cedula)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.proveedor') IS NULL THEN RAISE EXCEPTION 'Falta tabla proveedor; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='proveedor' AND column_name='nit' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: proveedor.nit'; END IF; END $pre$;

ALTER TABLE public."proveedor" ALTER COLUMN "nit" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='proveedor' AND column_name='nombre_empresa' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: proveedor.nombre_empresa'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='proveedor' AND column_name='direccion_sede_principal' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: proveedor.direccion_sede_principal'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='proveedor' AND column_name='id_municipio' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: proveedor.id_municipio'; END IF; END $pre$;

ALTER TABLE public."proveedor" ALTER COLUMN "id_municipio" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='proveedor' AND column_name='telefono' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: proveedor.telefono'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='proveedor' AND column_name='correo_contacto' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: proveedor.correo_contacto'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='proveedor' AND column_name='fecha_registro' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: proveedor.fecha_registro'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='proveedor' AND column_name='activo' AND data_type='boolean') THEN RAISE EXCEPTION 'Columna incompatible: proveedor.activo'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.proveedor'::regclass AND conname='pk_proveedor') THEN EXECUTE 'ALTER TABLE public."proveedor" ADD CONSTRAINT "pk_proveedor" PRIMARY KEY (nit)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.proveedor'::regclass AND conname='fk_proveedor_id_municipio') THEN EXECUTE 'ALTER TABLE public."proveedor" ADD CONSTRAINT "fk_proveedor_id_municipio" FOREIGN KEY (id_municipio) REFERENCES municipio(id_municipio)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.ruta') IS NULL THEN RAISE EXCEPTION 'Falta tabla ruta; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta' AND column_name='id_ruta' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: ruta.id_ruta'; END IF; END $pre$;

ALTER TABLE public."ruta" ALTER COLUMN "id_ruta" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta' AND column_name='id_municipio_origen' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: ruta.id_municipio_origen'; END IF; END $pre$;

ALTER TABLE public."ruta" ALTER COLUMN "id_municipio_origen" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta' AND column_name='id_municipio_destino' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: ruta.id_municipio_destino'; END IF; END $pre$;

ALTER TABLE public."ruta" ALTER COLUMN "id_municipio_destino" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta' AND column_name='distancia_total_km' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: ruta.distancia_total_km'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta' AND column_name='tiempo_estimado_min' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: ruta.tiempo_estimado_min'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta' AND column_name='costo_estimado' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: ruta.costo_estimado'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta' AND column_name='fecha_calculo' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: ruta.fecha_calculo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta' AND column_name='algoritmo_utilizado' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: ruta.algoritmo_utilizado'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta' AND column_name='version_grafo' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: ruta.version_grafo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta' AND column_name='estado_ruta' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: ruta.estado_ruta'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta' AND column_name='geometria_json' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: ruta.geometria_json'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.ruta'::regclass AND conname='pk_ruta') THEN EXECUTE 'ALTER TABLE public."ruta" ADD CONSTRAINT "pk_ruta" PRIMARY KEY (id_ruta)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.ruta'::regclass AND conname='fk_ruta_id_municipio_origen') THEN EXECUTE 'ALTER TABLE public."ruta" ADD CONSTRAINT "fk_ruta_id_municipio_origen" FOREIGN KEY (id_municipio_origen) REFERENCES municipio(id_municipio)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.ruta'::regclass AND conname='fk_ruta_id_municipio_destino') THEN EXECUTE 'ALTER TABLE public."ruta" ADD CONSTRAINT "fk_ruta_id_municipio_destino" FOREIGN KEY (id_municipio_destino) REFERENCES municipio(id_municipio)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.ruta'::regclass AND conname='ck_ruta_distancia_total_km') THEN EXECUTE 'ALTER TABLE public."ruta" ADD CONSTRAINT "ck_ruta_distancia_total_km" CHECK (((distancia_total_km IS NULL) OR ((distancia_total_km > (0)::numeric) AND (distancia_total_km < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.ruta'::regclass AND conname='ck_ruta_tiempo_estimado_min') THEN EXECUTE 'ALTER TABLE public."ruta" ADD CONSTRAINT "ck_ruta_tiempo_estimado_min" CHECK (((tiempo_estimado_min IS NULL) OR ((tiempo_estimado_min > (0)::numeric) AND (tiempo_estimado_min < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.ruta'::regclass AND conname='ck_ruta_costo_estimado') THEN EXECUTE 'ALTER TABLE public."ruta" ADD CONSTRAINT "ck_ruta_costo_estimado" CHECK (((costo_estimado IS NULL) OR ((costo_estimado >= (0)::numeric) AND (costo_estimado < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.ruta_segmento') IS NULL THEN RAISE EXCEPTION 'Falta tabla ruta_segmento; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta_segmento' AND column_name='id_ruta' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: ruta_segmento.id_ruta'; END IF; END $pre$;

ALTER TABLE public."ruta_segmento" ALTER COLUMN "id_ruta" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta_segmento' AND column_name='orden_segmento' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: ruta_segmento.orden_segmento'; END IF; END $pre$;

ALTER TABLE public."ruta_segmento" ALTER COLUMN "orden_segmento" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta_segmento' AND column_name='id_carretera_neo4j' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: ruta_segmento.id_carretera_neo4j'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta_segmento' AND column_name='distancia_segmento_km' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: ruta_segmento.distancia_segmento_km'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta_segmento' AND column_name='tiempo_estimado_min' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: ruta_segmento.tiempo_estimado_min'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='ruta_segmento' AND column_name='costo_estimado_segmento' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: ruta_segmento.costo_estimado_segmento'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.ruta_segmento'::regclass AND conname='pk_ruta_segmento') THEN EXECUTE 'ALTER TABLE public."ruta_segmento" ADD CONSTRAINT "pk_ruta_segmento" PRIMARY KEY (id_ruta, orden_segmento)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.ruta_segmento'::regclass AND conname='fk_ruta_segmento_id_ruta') THEN EXECUTE 'ALTER TABLE public."ruta_segmento" ADD CONSTRAINT "fk_ruta_segmento_id_ruta" FOREIGN KEY (id_ruta) REFERENCES ruta(id_ruta)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.ruta_segmento'::regclass AND conname='ck_ruta_segmento_distancia_segmento_km') THEN EXECUTE 'ALTER TABLE public."ruta_segmento" ADD CONSTRAINT "ck_ruta_segmento_distancia_segmento_km" CHECK (((distancia_segmento_km IS NULL) OR ((distancia_segmento_km > (0)::numeric) AND (distancia_segmento_km < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.ruta_segmento'::regclass AND conname='ck_ruta_segmento_tiempo_estimado_min') THEN EXECUTE 'ALTER TABLE public."ruta_segmento" ADD CONSTRAINT "ck_ruta_segmento_tiempo_estimado_min" CHECK (((tiempo_estimado_min IS NULL) OR ((tiempo_estimado_min > (0)::numeric) AND (tiempo_estimado_min < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.ruta_segmento'::regclass AND conname='ck_ruta_segmento_costo_estimado_segmento') THEN EXECUTE 'ALTER TABLE public."ruta_segmento" ADD CONSTRAINT "ck_ruta_segmento_costo_estimado_segmento" CHECK (((costo_estimado_segmento IS NULL) OR ((costo_estimado_segmento >= (0)::numeric) AND (costo_estimado_segmento < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.ruta_segmento'::regclass AND conname='ck_ruta_segmento_orden_positivo') THEN EXECUTE 'ALTER TABLE public."ruta_segmento" ADD CONSTRAINT "ck_ruta_segmento_orden_positivo" CHECK ((orden_segmento > 0))'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.salario_base') IS NULL THEN RAISE EXCEPTION 'Falta tabla salario_base; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='salario_base' AND column_name='id_salario' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: salario_base.id_salario'; END IF; END $pre$;

ALTER TABLE public."salario_base" ALTER COLUMN "id_salario" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='salario_base' AND column_name='cedula_conductor' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: salario_base.cedula_conductor'; END IF; END $pre$;

ALTER TABLE public."salario_base" ALTER COLUMN "cedula_conductor" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='salario_base' AND column_name='valor_salario' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: salario_base.valor_salario'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='salario_base' AND column_name='fecha_inicio_vigencia' AND data_type='date') THEN RAISE EXCEPTION 'Columna incompatible: salario_base.fecha_inicio_vigencia'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='salario_base' AND column_name='fecha_fin_vigencia' AND data_type='date') THEN RAISE EXCEPTION 'Columna incompatible: salario_base.fecha_fin_vigencia'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='salario_base' AND column_name='fecha_registro' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: salario_base.fecha_registro'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.salario_base'::regclass AND conname='pk_salario_base') THEN EXECUTE 'ALTER TABLE public."salario_base" ADD CONSTRAINT "pk_salario_base" PRIMARY KEY (id_salario)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.salario_base'::regclass AND conname='fk_salario_base_cedula_conductor') THEN EXECUTE 'ALTER TABLE public."salario_base" ADD CONSTRAINT "fk_salario_base_cedula_conductor" FOREIGN KEY (cedula_conductor) REFERENCES conductor(cedula)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.salario_base'::regclass AND conname='ck_salario_base_valor_salario') THEN EXECUTE 'ALTER TABLE public."salario_base" ADD CONSTRAINT "ck_salario_base_valor_salario" CHECK (((valor_salario IS NULL) OR ((valor_salario > (0)::numeric) AND (valor_salario < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.salario_base'::regclass AND conname='ck_salario_base_fecha_inicio_vigencia_fecha_fin_vigencia') THEN EXECUTE 'ALTER TABLE public."salario_base" ADD CONSTRAINT "ck_salario_base_fecha_inicio_vigencia_fecha_fin_vigencia" CHECK (((fecha_inicio_vigencia IS NULL) OR (fecha_fin_vigencia IS NULL) OR (fecha_fin_vigencia >= fecha_inicio_vigencia)))'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.semirremolque') IS NULL THEN RAISE EXCEPTION 'Falta tabla semirremolque; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='semirremolque' AND column_name='placa' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: semirremolque.placa'; END IF; END $pre$;

ALTER TABLE public."semirremolque" ALTER COLUMN "placa" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='semirremolque' AND column_name='cedula_propietario' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: semirremolque.cedula_propietario'; END IF; END $pre$;

ALTER TABLE public."semirremolque" ALTER COLUMN "cedula_propietario" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='semirremolque' AND column_name='numero_licencia_transito' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: semirremolque.numero_licencia_transito'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='semirremolque' AND column_name='marca' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: semirremolque.marca'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='semirremolque' AND column_name='modelo' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: semirremolque.modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='semirremolque' AND column_name='anio_fabricacion' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: semirremolque.anio_fabricacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='semirremolque' AND column_name='numero_ejes' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: semirremolque.numero_ejes'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='semirremolque' AND column_name='peso_vacio_kg' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: semirremolque.peso_vacio_kg'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='semirremolque' AND column_name='capacidad_carga_kg' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: semirremolque.capacidad_carga_kg'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='semirremolque' AND column_name='tipo_semirremolque' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: semirremolque.tipo_semirremolque'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='semirremolque' AND column_name='refrigerado' AND data_type='boolean') THEN RAISE EXCEPTION 'Columna incompatible: semirremolque.refrigerado'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='semirremolque' AND column_name='diametro_perno_rey_pulg' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: semirremolque.diametro_perno_rey_pulg'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='semirremolque' AND column_name='altura_acoplamiento_mm' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: semirremolque.altura_acoplamiento_mm'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='semirremolque' AND column_name='estado_operativo' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: semirremolque.estado_operativo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='semirremolque' AND column_name='fecha_registro' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: semirremolque.fecha_registro'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.semirremolque'::regclass AND conname='pk_semirremolque') THEN EXECUTE 'ALTER TABLE public."semirremolque" ADD CONSTRAINT "pk_semirremolque" PRIMARY KEY (placa)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.semirremolque'::regclass AND conname='semirremolque_numero_licencia_transito_key') THEN EXECUTE 'ALTER TABLE public."semirremolque" ADD CONSTRAINT "semirremolque_numero_licencia_transito_key" UNIQUE (numero_licencia_transito)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.semirremolque'::regclass AND conname='fk_semirremolque_cedula_propietario') THEN EXECUTE 'ALTER TABLE public."semirremolque" ADD CONSTRAINT "fk_semirremolque_cedula_propietario" FOREIGN KEY (cedula_propietario) REFERENCES propietario(cedula)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.semirremolque'::regclass AND conname='ck_semirremolque_numero_ejes') THEN EXECUTE 'ALTER TABLE public."semirremolque" ADD CONSTRAINT "ck_semirremolque_numero_ejes" CHECK (((numero_ejes IS NULL) OR ((numero_ejes > 0) AND ((numero_ejes)::numeric < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.semirremolque'::regclass AND conname='ck_semirremolque_peso_vacio_kg') THEN EXECUTE 'ALTER TABLE public."semirremolque" ADD CONSTRAINT "ck_semirremolque_peso_vacio_kg" CHECK (((peso_vacio_kg IS NULL) OR ((peso_vacio_kg > (0)::numeric) AND (peso_vacio_kg < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.semirremolque'::regclass AND conname='ck_semirremolque_capacidad_carga_kg') THEN EXECUTE 'ALTER TABLE public."semirremolque" ADD CONSTRAINT "ck_semirremolque_capacidad_carga_kg" CHECK (((capacidad_carga_kg IS NULL) OR ((capacidad_carga_kg > (0)::numeric) AND (capacidad_carga_kg < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.semirremolque'::regclass AND conname='ck_semirremolque_diametro_perno_rey_pulg') THEN EXECUTE 'ALTER TABLE public."semirremolque" ADD CONSTRAINT "ck_semirremolque_diametro_perno_rey_pulg" CHECK (((diametro_perno_rey_pulg IS NULL) OR ((diametro_perno_rey_pulg > (0)::numeric) AND (diametro_perno_rey_pulg < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.semirremolque'::regclass AND conname='ck_semirremolque_altura_acoplamiento_mm') THEN EXECUTE 'ALTER TABLE public."semirremolque" ADD CONSTRAINT "ck_semirremolque_altura_acoplamiento_mm" CHECK (((altura_acoplamiento_mm IS NULL) OR ((altura_acoplamiento_mm > (0)::numeric) AND (altura_acoplamiento_mm < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.semirremolque'::regclass AND conname='ck_semirremolque_anio_fabricacion') THEN EXECUTE 'ALTER TABLE public."semirremolque" ADD CONSTRAINT "ck_semirremolque_anio_fabricacion" CHECK (((anio_fabricacion IS NULL) OR ((anio_fabricacion > 0) AND ((anio_fabricacion)::numeric < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.solicitud') IS NULL THEN RAISE EXCEPTION 'Falta tabla solicitud; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='solicitud' AND column_name='id_solicitud' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: solicitud.id_solicitud'; END IF; END $pre$;

ALTER TABLE public."solicitud" ALTER COLUMN "id_solicitud" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='solicitud' AND column_name='id_bodega_origen' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: solicitud.id_bodega_origen'; END IF; END $pre$;

ALTER TABLE public."solicitud" ALTER COLUMN "id_bodega_origen" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='solicitud' AND column_name='id_municipio_destino' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: solicitud.id_municipio_destino'; END IF; END $pre$;

ALTER TABLE public."solicitud" ALTER COLUMN "id_municipio_destino" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='solicitud' AND column_name='id_tipo_carga' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: solicitud.id_tipo_carga'; END IF; END $pre$;

ALTER TABLE public."solicitud" ALTER COLUMN "id_tipo_carga" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='solicitud' AND column_name='direccion_destino' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: solicitud.direccion_destino'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='solicitud' AND column_name='peso_carga_kg' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: solicitud.peso_carga_kg'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='solicitud' AND column_name='descripcion_mercancia' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: solicitud.descripcion_mercancia'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='solicitud' AND column_name='fecha_creacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: solicitud.fecha_creacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='solicitud' AND column_name='fecha_recoleccion_solicitada' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: solicitud.fecha_recoleccion_solicitada'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='solicitud' AND column_name='fecha_entrega_estimada' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: solicitud.fecha_entrega_estimada'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='solicitud' AND column_name='estado_solicitud' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: solicitud.estado_solicitud'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='solicitud' AND column_name='observaciones' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: solicitud.observaciones'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.solicitud'::regclass AND conname='pk_solicitud') THEN EXECUTE 'ALTER TABLE public."solicitud" ADD CONSTRAINT "pk_solicitud" PRIMARY KEY (id_solicitud)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.solicitud'::regclass AND conname='fk_solicitud_id_bodega_origen') THEN EXECUTE 'ALTER TABLE public."solicitud" ADD CONSTRAINT "fk_solicitud_id_bodega_origen" FOREIGN KEY (id_bodega_origen) REFERENCES bodega(id_bodega)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.solicitud'::regclass AND conname='fk_solicitud_id_municipio_destino') THEN EXECUTE 'ALTER TABLE public."solicitud" ADD CONSTRAINT "fk_solicitud_id_municipio_destino" FOREIGN KEY (id_municipio_destino) REFERENCES municipio(id_municipio)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.solicitud'::regclass AND conname='fk_solicitud_id_tipo_carga') THEN EXECUTE 'ALTER TABLE public."solicitud" ADD CONSTRAINT "fk_solicitud_id_tipo_carga" FOREIGN KEY (id_tipo_carga) REFERENCES tipo_carga(id_tipo_carga)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.solicitud'::regclass AND conname='ck_solicitud_peso_carga_kg') THEN EXECUTE 'ALTER TABLE public."solicitud" ADD CONSTRAINT "ck_solicitud_peso_carga_kg" CHECK (((peso_carga_kg IS NOT NULL) AND (peso_carga_kg > (0)::numeric) AND (peso_carga_kg < ''Infinity''::numeric)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.solicitud'::regclass AND conname='ck_solicitud_fecha_creacion_fecha_recoleccion_solicitada') THEN EXECUTE 'ALTER TABLE public."solicitud" ADD CONSTRAINT "ck_solicitud_fecha_creacion_fecha_recoleccion_solicitada" CHECK (((fecha_creacion IS NULL) OR (fecha_recoleccion_solicitada IS NULL) OR (fecha_recoleccion_solicitada >= fecha_creacion)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.solicitud'::regclass AND conname='ck_solicitud_fecha_creacion_fecha_entrega_estimada') THEN EXECUTE 'ALTER TABLE public."solicitud" ADD CONSTRAINT "ck_solicitud_fecha_creacion_fecha_entrega_estimada" CHECK (((fecha_creacion IS NULL) OR (fecha_entrega_estimada IS NULL) OR (fecha_entrega_estimada >= fecha_creacion)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.solicitud'::regclass AND conname='ck_solicitud_fechas_recoleccion_entrega') THEN EXECUTE 'ALTER TABLE public."solicitud" ADD CONSTRAINT "ck_solicitud_fechas_recoleccion_entrega" CHECK (((fecha_recoleccion_solicitada IS NULL) OR (fecha_entrega_estimada IS NULL) OR (fecha_entrega_estimada > fecha_recoleccion_solicitada)))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.solicitud'::regclass AND conname='ck_solicitud_estado_solicitud') THEN EXECUTE 'ALTER TABLE public."solicitud" ADD CONSTRAINT "ck_solicitud_estado_solicitud" CHECK (((estado_solicitud IS NULL) OR (lower(btrim(estado_solicitud)) = ANY (ARRAY[''pendiente''::text, ''cotizada''::text, ''aceptada''::text, ''aprobada''::text, ''programada''::text, ''en_proceso''::text, ''en_transito''::text, ''finalizada''::text, ''rechazada''::text, ''cancelada''::text]))))'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.sudo') IS NULL THEN RAISE EXCEPTION 'Falta tabla sudo; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='sudo' AND column_name='cedula' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: sudo.cedula'; END IF; END $pre$;

ALTER TABLE public."sudo" ALTER COLUMN "cedula" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='sudo' AND column_name='fecha_asignacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: sudo.fecha_asignacion'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.sudo'::regclass AND conname='pk_sudo') THEN EXECUTE 'ALTER TABLE public."sudo" ADD CONSTRAINT "pk_sudo" PRIMARY KEY (cedula)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.sudo'::regclass AND conname='fk_sudo_cedula') THEN EXECUTE 'ALTER TABLE public."sudo" ADD CONSTRAINT "fk_sudo_cedula" FOREIGN KEY (cedula) REFERENCES usuario(cedula)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.telefono') IS NULL THEN RAISE EXCEPTION 'Falta tabla telefono; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='telefono' AND column_name='telefono' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: telefono.telefono'; END IF; END $pre$;

ALTER TABLE public."telefono" ALTER COLUMN "telefono" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='telefono' AND column_name='codigo' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: telefono.codigo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='telefono' AND column_name='cedula' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: telefono.cedula'; END IF; END $pre$;

ALTER TABLE public."telefono" ALTER COLUMN "cedula" SET NOT NULL;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.telefono'::regclass AND conname='pk_telefono') THEN EXECUTE 'ALTER TABLE public."telefono" ADD CONSTRAINT "pk_telefono" PRIMARY KEY (telefono)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.telefono'::regclass AND conname='fk_telefono_cedula') THEN EXECUTE 'ALTER TABLE public."telefono" ADD CONSTRAINT "fk_telefono_cedula" FOREIGN KEY (cedula) REFERENCES usuario(cedula)'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.tipo_carga') IS NULL THEN RAISE EXCEPTION 'Falta tabla tipo_carga; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tipo_carga' AND column_name='id_tipo_carga' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: tipo_carga.id_tipo_carga'; END IF; END $pre$;

ALTER TABLE public."tipo_carga" ALTER COLUMN "id_tipo_carga" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tipo_carga' AND column_name='codigo_carga' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: tipo_carga.codigo_carga'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tipo_carga' AND column_name='descripcion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: tipo_carga.descripcion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tipo_carga' AND column_name='requiere_refrigeracion' AND data_type='boolean') THEN RAISE EXCEPTION 'Columna incompatible: tipo_carga.requiere_refrigeracion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tipo_carga' AND column_name='precio_kg_km' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: tipo_carga.precio_kg_km'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tipo_carga' AND column_name='activo' AND data_type='boolean') THEN RAISE EXCEPTION 'Columna incompatible: tipo_carga.activo'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.tipo_carga'::regclass AND conname='pk_tipo_carga') THEN EXECUTE 'ALTER TABLE public."tipo_carga" ADD CONSTRAINT "pk_tipo_carga" PRIMARY KEY (id_tipo_carga)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.tipo_carga'::regclass AND conname='tipo_carga_codigo_carga_key') THEN EXECUTE 'ALTER TABLE public."tipo_carga" ADD CONSTRAINT "tipo_carga_codigo_carga_key" UNIQUE (codigo_carga)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.tipo_carga'::regclass AND conname='ck_tipo_carga_precio_kg_km') THEN EXECUTE 'ALTER TABLE public."tipo_carga" ADD CONSTRAINT "ck_tipo_carga_precio_kg_km" CHECK (((precio_kg_km IS NULL) OR ((precio_kg_km > (0)::numeric) AND (precio_kg_km < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.tractocamion') IS NULL THEN RAISE EXCEPTION 'Falta tabla tractocamion; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tractocamion' AND column_name='placa' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: tractocamion.placa'; END IF; END $pre$;

ALTER TABLE public."tractocamion" ALTER COLUMN "placa" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tractocamion' AND column_name='cedula_propietario' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: tractocamion.cedula_propietario'; END IF; END $pre$;

ALTER TABLE public."tractocamion" ALTER COLUMN "cedula_propietario" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tractocamion' AND column_name='numero_licencia_transito' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: tractocamion.numero_licencia_transito'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tractocamion' AND column_name='marca' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: tractocamion.marca'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tractocamion' AND column_name='modelo' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: tractocamion.modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tractocamion' AND column_name='anio_fabricacion' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: tractocamion.anio_fabricacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tractocamion' AND column_name='numero_ejes' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: tractocamion.numero_ejes'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tractocamion' AND column_name='cilindraje_cc' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: tractocamion.cilindraje_cc'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tractocamion' AND column_name='capacidad_combustible_gal' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: tractocamion.capacidad_combustible_gal'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tractocamion' AND column_name='peso_vacio_kg' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: tractocamion.peso_vacio_kg'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tractocamion' AND column_name='capacidad_arrastre_kg' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: tractocamion.capacidad_arrastre_kg'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tractocamion' AND column_name='capacidad_quinta_rueda_kg' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: tractocamion.capacidad_quinta_rueda_kg'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tractocamion' AND column_name='diametro_quinta_rueda_pulg' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: tractocamion.diametro_quinta_rueda_pulg'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tractocamion' AND column_name='altura_quinta_rueda_mm' AND data_type='numeric') THEN RAISE EXCEPTION 'Columna incompatible: tractocamion.altura_quinta_rueda_mm'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tractocamion' AND column_name='estado_operativo' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: tractocamion.estado_operativo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='tractocamion' AND column_name='fecha_registro' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: tractocamion.fecha_registro'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.tractocamion'::regclass AND conname='pk_tractocamion') THEN EXECUTE 'ALTER TABLE public."tractocamion" ADD CONSTRAINT "pk_tractocamion" PRIMARY KEY (placa)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.tractocamion'::regclass AND conname='tractocamion_numero_licencia_transito_key') THEN EXECUTE 'ALTER TABLE public."tractocamion" ADD CONSTRAINT "tractocamion_numero_licencia_transito_key" UNIQUE (numero_licencia_transito)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.tractocamion'::regclass AND conname='fk_tractocamion_cedula_propietario') THEN EXECUTE 'ALTER TABLE public."tractocamion" ADD CONSTRAINT "fk_tractocamion_cedula_propietario" FOREIGN KEY (cedula_propietario) REFERENCES propietario(cedula)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.tractocamion'::regclass AND conname='ck_tractocamion_numero_ejes') THEN EXECUTE 'ALTER TABLE public."tractocamion" ADD CONSTRAINT "ck_tractocamion_numero_ejes" CHECK (((numero_ejes IS NULL) OR ((numero_ejes > 0) AND ((numero_ejes)::numeric < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.tractocamion'::regclass AND conname='ck_tractocamion_cilindraje_cc') THEN EXECUTE 'ALTER TABLE public."tractocamion" ADD CONSTRAINT "ck_tractocamion_cilindraje_cc" CHECK (((cilindraje_cc IS NULL) OR ((cilindraje_cc > 0) AND ((cilindraje_cc)::numeric < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.tractocamion'::regclass AND conname='ck_tractocamion_capacidad_combustible_gal') THEN EXECUTE 'ALTER TABLE public."tractocamion" ADD CONSTRAINT "ck_tractocamion_capacidad_combustible_gal" CHECK (((capacidad_combustible_gal IS NULL) OR ((capacidad_combustible_gal > (0)::numeric) AND (capacidad_combustible_gal < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.tractocamion'::regclass AND conname='ck_tractocamion_peso_vacio_kg') THEN EXECUTE 'ALTER TABLE public."tractocamion" ADD CONSTRAINT "ck_tractocamion_peso_vacio_kg" CHECK (((peso_vacio_kg IS NULL) OR ((peso_vacio_kg > (0)::numeric) AND (peso_vacio_kg < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.tractocamion'::regclass AND conname='ck_tractocamion_capacidad_arrastre_kg') THEN EXECUTE 'ALTER TABLE public."tractocamion" ADD CONSTRAINT "ck_tractocamion_capacidad_arrastre_kg" CHECK (((capacidad_arrastre_kg IS NULL) OR ((capacidad_arrastre_kg > (0)::numeric) AND (capacidad_arrastre_kg < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.tractocamion'::regclass AND conname='ck_tractocamion_capacidad_quinta_rueda_kg') THEN EXECUTE 'ALTER TABLE public."tractocamion" ADD CONSTRAINT "ck_tractocamion_capacidad_quinta_rueda_kg" CHECK (((capacidad_quinta_rueda_kg IS NULL) OR ((capacidad_quinta_rueda_kg > (0)::numeric) AND (capacidad_quinta_rueda_kg < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.tractocamion'::regclass AND conname='ck_tractocamion_diametro_quinta_rueda_pulg') THEN EXECUTE 'ALTER TABLE public."tractocamion" ADD CONSTRAINT "ck_tractocamion_diametro_quinta_rueda_pulg" CHECK (((diametro_quinta_rueda_pulg IS NULL) OR ((diametro_quinta_rueda_pulg > (0)::numeric) AND (diametro_quinta_rueda_pulg < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.tractocamion'::regclass AND conname='ck_tractocamion_altura_quinta_rueda_mm') THEN EXECUTE 'ALTER TABLE public."tractocamion" ADD CONSTRAINT "ck_tractocamion_altura_quinta_rueda_mm" CHECK (((altura_quinta_rueda_mm IS NULL) OR ((altura_quinta_rueda_mm > (0)::numeric) AND (altura_quinta_rueda_mm < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.tractocamion'::regclass AND conname='ck_tractocamion_anio_fabricacion') THEN EXECUTE 'ALTER TABLE public."tractocamion" ADD CONSTRAINT "ck_tractocamion_anio_fabricacion" CHECK (((anio_fabricacion IS NULL) OR ((anio_fabricacion > 0) AND ((anio_fabricacion)::numeric < ''Infinity''::numeric))))'; END IF; END $integridad$;

DO $pre$ BEGIN IF to_regclass('public.usuario') IS NULL THEN RAISE EXCEPTION 'Falta tabla usuario; la base no corresponde al modelo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='usuario' AND column_name='cedula' AND data_type='character varying') THEN RAISE EXCEPTION 'Columna incompatible: usuario.cedula'; END IF; END $pre$;

ALTER TABLE public."usuario" ALTER COLUMN "cedula" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='usuario' AND column_name='nombres' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: usuario.nombres'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='usuario' AND column_name='apellidos' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: usuario.apellidos'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='usuario' AND column_name='direccion' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: usuario.direccion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='usuario' AND column_name='id_municipio' AND data_type='integer') THEN RAISE EXCEPTION 'Columna incompatible: usuario.id_municipio'; END IF; END $pre$;

ALTER TABLE public."usuario" ALTER COLUMN "id_municipio" SET NOT NULL;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='usuario' AND column_name='correo' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: usuario.correo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='usuario' AND column_name='fecha_nacimiento' AND data_type='date') THEN RAISE EXCEPTION 'Columna incompatible: usuario.fecha_nacimiento'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='usuario' AND column_name='fecha_creacion' AND data_type='timestamp with time zone') THEN RAISE EXCEPTION 'Columna incompatible: usuario.fecha_creacion'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='usuario' AND column_name='activo' AND data_type='boolean') THEN RAISE EXCEPTION 'Columna incompatible: usuario.activo'; END IF; END $pre$;

DO $pre$ BEGIN IF NOT EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema='public' AND table_name='usuario' AND column_name='password_hash' AND data_type='text') THEN RAISE EXCEPTION 'Columna incompatible: usuario.password_hash'; END IF; END $pre$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.usuario'::regclass AND conname='pk_usuario') THEN EXECUTE 'ALTER TABLE public."usuario" ADD CONSTRAINT "pk_usuario" PRIMARY KEY (cedula)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.usuario'::regclass AND conname='usuario_correo_key') THEN EXECUTE 'ALTER TABLE public."usuario" ADD CONSTRAINT "usuario_correo_key" UNIQUE (correo)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.usuario'::regclass AND conname='fk_usuario_id_municipio') THEN EXECUTE 'ALTER TABLE public."usuario" ADD CONSTRAINT "fk_usuario_id_municipio" FOREIGN KEY (id_municipio) REFERENCES municipio(id_municipio)'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.usuario'::regclass AND conname='ck_usuario_cedula_formato') THEN EXECUTE 'ALTER TABLE public."usuario" ADD CONSTRAINT "ck_usuario_cedula_formato" CHECK (((cedula)::text ~ ''^[0-9]{1,10}$''::text))'; END IF; END $integridad$;

DO $integridad$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_constraint WHERE conrelid='public.usuario'::regclass AND conname='ck_usuario_fecha_nacimiento_fecha_creacion') THEN EXECUTE 'ALTER TABLE public."usuario" ADD CONSTRAINT "ck_usuario_fecha_nacimiento_fecha_creacion" CHECK (((fecha_nacimiento IS NULL) OR (fecha_creacion IS NULL) OR (fecha_creacion >= fecha_nacimiento)))'; END IF; END $integridad$;

DO $rol$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_roles WHERE rolname='usuario') THEN CREATE ROLE usuario NOLOGIN; END IF; END $rol$;

DO $rol$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_roles WHERE rolname='conductor') THEN CREATE ROLE conductor NOLOGIN; END IF; END $rol$;

DO $rol$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_roles WHERE rolname='sudo') THEN CREATE ROLE sudo NOLOGIN; END IF; END $rol$;

DO $rol$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_roles WHERE rolname='gerente') THEN CREATE ROLE gerente NOLOGIN; END IF; END $rol$;

DO $rol$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_roles WHERE rolname='gestor_rutas') THEN CREATE ROLE gestor_rutas NOLOGIN; END IF; END $rol$;

DO $rol$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_roles WHERE rolname='analista') THEN CREATE ROLE analista NOLOGIN; END IF; END $rol$;

DO $rol$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_roles WHERE rolname='propietario') THEN CREATE ROLE propietario NOLOGIN; END IF; END $rol$;

DO $rol$ BEGIN IF NOT EXISTS(SELECT 1 FROM pg_roles WHERE rolname='admin') THEN CREATE ROLE admin NOLOGIN; END IF; END $rol$;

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


DROP POLICY IF EXISTS "rls_usuario_select" ON public."usuario";

DROP POLICY IF EXISTS "rls_usuario_insert" ON public."usuario";

DROP POLICY IF EXISTS "rls_usuario_update" ON public."usuario";

DROP POLICY IF EXISTS "rls_usuario_multa_select" ON public."multa";

DROP POLICY IF EXISTS "rls_conductor_salario_select" ON public."salario_base";

DROP POLICY IF EXISTS "rls_conductor_manifiesto_select" ON public."manifiesto";

DROP POLICY IF EXISTS "rls_conductor_liquidacion_select" ON public."liquidacion_conductor";

DROP POLICY IF EXISTS "rls_propietario_tractocamion_select" ON public."tractocamion";

DROP POLICY IF EXISTS "rls_propietario_tractocamion_insert" ON public."tractocamion";

DROP POLICY IF EXISTS "rls_propietario_semirremolque_select" ON public."semirremolque";

DROP POLICY IF EXISTS "rls_propietario_semirremolque_insert" ON public."semirremolque";

DROP POLICY IF EXISTS "rls_propietario_arriendo_tractocamion_select" ON public."arriendo_tractocamion";

DROP POLICY IF EXISTS "rls_propietario_arriendo_semirremolque_select" ON public."arriendo_semirremolque";

DROP POLICY IF EXISTS "rls_propietario_manifiesto_select" ON public."manifiesto";

DROP POLICY IF EXISTS "rls_propietario_liquidacion_tractocamion_select" ON public."liquidacion_tractocamion";

DROP POLICY IF EXISTS "rls_propietario_liquidacion_semirremolque_select" ON public."liquidacion_semirremolque";

DROP POLICY IF EXISTS "rls_propietario_tractocamion_update" ON public."tractocamion";

DROP POLICY IF EXISTS "rls_propietario_semirremolque_update" ON public."semirremolque";

DROP POLICY IF EXISTS "rls_gerente_select" ON public."gerente";

DROP POLICY IF EXISTS "rls_gerente_bodega_select" ON public."bodega";

DROP POLICY IF EXISTS "rls_gerente_bodega_update" ON public."bodega";

DROP POLICY IF EXISTS "rls_gerente_solicitud_select" ON public."solicitud";

DROP POLICY IF EXISTS "rls_gerente_solicitud_insert" ON public."solicitud";

DROP POLICY IF EXISTS "rls_gerente_solicitud_update" ON public."solicitud";

DROP POLICY IF EXISTS "rls_gerente_cotizacion_select" ON public."cotizacion_solicitud";

DROP POLICY IF EXISTS "rls_gerente_pago_select" ON public."pago_proveedor";

DROP POLICY IF EXISTS "rls_gerente_manifiesto_select" ON public."manifiesto";

DROP POLICY IF EXISTS "rls_analista_select" ON public."analista";

DROP POLICY IF EXISTS "rls_analista_solicitud_select" ON public."solicitud";

DROP POLICY IF EXISTS "rls_analista_cotizacion_select" ON public."cotizacion_solicitud";

DROP POLICY IF EXISTS "rls_analista_cotizacion_insert" ON public."cotizacion_solicitud";

DROP POLICY IF EXISTS "rls_analista_cotizacion_update" ON public."cotizacion_solicitud";

DROP POLICY IF EXISTS "rls_analista_pago_select" ON public."pago_proveedor";

DROP POLICY IF EXISTS "rls_admin_select" ON public."admin";

DROP POLICY IF EXISTS "rls_admin_conductor_select" ON public."conductor";

DROP POLICY IF EXISTS "rls_admin_propietario_select" ON public."propietario";

DROP POLICY IF EXISTS "rls_admin_tractocamion_select" ON public."tractocamion";

DROP POLICY IF EXISTS "rls_admin_semirremolque_select" ON public."semirremolque";

DROP POLICY IF EXISTS "rls_admin_arriendo_tractocamion_select" ON public."arriendo_tractocamion";

DROP POLICY IF EXISTS "rls_admin_arriendo_semirremolque_select" ON public."arriendo_semirremolque";

DROP POLICY IF EXISTS "rls_admin_arriendo_tractocamion_insert" ON public."arriendo_tractocamion";

DROP POLICY IF EXISTS "rls_admin_arriendo_tractocamion_update" ON public."arriendo_tractocamion";

DROP POLICY IF EXISTS "rls_admin_arriendo_semirremolque_insert" ON public."arriendo_semirremolque";

DROP POLICY IF EXISTS "rls_admin_arriendo_semirremolque_update" ON public."arriendo_semirremolque";

DROP POLICY IF EXISTS "rls_admin_manifiesto_select" ON public."manifiesto";

DROP POLICY IF EXISTS "rls_admin_manifiesto_insert" ON public."manifiesto";

DROP POLICY IF EXISTS "rls_admin_manifiesto_update" ON public."manifiesto";

DROP POLICY IF EXISTS "rls_admin_liquidacion_conductor_select" ON public."liquidacion_conductor";

DROP POLICY IF EXISTS "rls_admin_liquidacion_conductor_insert" ON public."liquidacion_conductor";

DROP POLICY IF EXISTS "rls_admin_liquidacion_conductor_update" ON public."liquidacion_conductor";

DROP POLICY IF EXISTS "rls_admin_liquidacion_tractocamion_select" ON public."liquidacion_tractocamion";

DROP POLICY IF EXISTS "rls_admin_liquidacion_tractocamion_insert" ON public."liquidacion_tractocamion";

DROP POLICY IF EXISTS "rls_admin_liquidacion_tractocamion_update" ON public."liquidacion_tractocamion";

DROP POLICY IF EXISTS "rls_admin_liquidacion_semirremolque_select" ON public."liquidacion_semirremolque";

DROP POLICY IF EXISTS "rls_admin_liquidacion_semirremolque_insert" ON public."liquidacion_semirremolque";

DROP POLICY IF EXISTS "rls_admin_liquidacion_semirremolque_update" ON public."liquidacion_semirremolque";

DROP POLICY IF EXISTS "rls_admin_cotizacion_select" ON public."cotizacion_solicitud";

DROP POLICY IF EXISTS "rls_admin_solicitud_select" ON public."solicitud";

DROP POLICY IF EXISTS "rls_admin_tipo_carga_select" ON public."tipo_carga";

DROP POLICY IF EXISTS "rls_admin_tipo_carga_insert" ON public."tipo_carga";

DROP POLICY IF EXISTS "rls_admin_tipo_carga_update" ON public."tipo_carga";

DROP POLICY IF EXISTS "rls_gestor_rutas_select" ON public."gestor_rutas";

DROP POLICY IF EXISTS "rls_gestor_ruta_select" ON public."ruta";

DROP POLICY IF EXISTS "rls_gestor_ruta_insert" ON public."ruta";

DROP POLICY IF EXISTS "rls_gestor_ruta_update" ON public."ruta";

DROP POLICY IF EXISTS "rls_gestor_ruta_delete" ON public."ruta";

DROP POLICY IF EXISTS "rls_gestor_segmento_select" ON public."ruta_segmento";

DROP POLICY IF EXISTS "rls_gestor_segmento_insert" ON public."ruta_segmento";

DROP POLICY IF EXISTS "rls_gestor_segmento_update" ON public."ruta_segmento";

DROP POLICY IF EXISTS "rls_gestor_segmento_delete" ON public."ruta_segmento";

DROP POLICY IF EXISTS "rls_gerente_tipo_carga_select" ON public."tipo_carga";

DROP POLICY IF EXISTS "rls_analista_tipo_carga_select" ON public."tipo_carga";

DROP POLICY IF EXISTS "rls_analista_ruta_select" ON public."ruta";

DROP POLICY IF EXISTS "rls_usuario_sudo_select" ON public."sudo";

DROP POLICY IF EXISTS "rls_usuario_admin_select" ON public."admin";

DROP POLICY IF EXISTS "rls_usuario_analista_select" ON public."analista";

DROP POLICY IF EXISTS "rls_usuario_gerente_select" ON public."gerente";

DROP POLICY IF EXISTS "rls_usuario_conductor_select" ON public."conductor";

DROP POLICY IF EXISTS "rls_usuario_propietario_select" ON public."propietario";

DROP POLICY IF EXISTS "rls_usuario_gestor_rutas_select" ON public."gestor_rutas";

DO $politicas$ DECLARE t record; BEGIN FOR t IN SELECT tablename FROM pg_tables WHERE schemaname='public' LOOP EXECUTE format('DROP POLICY IF EXISTS rls_sudo_select ON public.%I',t.tablename); END LOOP; END $politicas$;

------------------------------------------------------------
-- 1. ACTIVAR RLS EN LAS TABLAS
------------------------------------------------------------

ALTER TABLE usuario ENABLE ROW LEVEL SECURITY;

ALTER TABLE multa ENABLE ROW LEVEL SECURITY;


------------------------------------------------------------
-- 2. SELECT: CONSULTAR SU PROPIO REGISTRO
------------------------------------------------------------

CREATE POLICY rls_usuario_select
ON usuario
FOR SELECT
TO usuario
USING (
    cedula = session_user
);


------------------------------------------------------------
-- 3. INSERT: REGISTRAR SU PROPIA INFORMACION
------------------------------------------------------------

CREATE POLICY rls_usuario_insert
ON usuario
FOR INSERT
TO usuario
WITH CHECK (
    cedula = session_user
);


------------------------------------------------------------
-- 4. UPDATE: MODIFICAR SU PROPIO REGISTRO
------------------------------------------------------------

CREATE POLICY rls_usuario_update
ON usuario
FOR UPDATE
TO usuario
USING (
    cedula = session_user
)
WITH CHECK (
    cedula = session_user
);


------------------------------------------------------------
-- 5. SELECT: CONSULTAR SUS PROPIAS MULTAS
------------------------------------------------------------

CREATE POLICY rls_usuario_multa_select
ON multa
FOR SELECT
TO usuario
USING (
    cedula_usuario = session_user
);

------------------------------------------------------------
-- 1. ACTIVAR RLS EN LAS TABLAS
------------------------------------------------------------

ALTER TABLE salario_base ENABLE ROW LEVEL SECURITY;

ALTER TABLE manifiesto ENABLE ROW LEVEL SECURITY;

ALTER TABLE liquidacion_conductor ENABLE ROW LEVEL SECURITY;


------------------------------------------------------------
-- 2. SELECT: CONSULTAR SU SALARIO BASE
------------------------------------------------------------

CREATE POLICY rls_conductor_salario_select
ON salario_base
FOR SELECT
TO conductor
USING (
    cedula_conductor = session_user
);


------------------------------------------------------------
-- 3. SELECT: CONSULTAR SUS MANIFIESTOS
------------------------------------------------------------

CREATE POLICY rls_conductor_manifiesto_select
ON manifiesto
FOR SELECT
TO conductor
USING (
    cedula_conductor = session_user
);


------------------------------------------------------------
-- 4. SELECT: CONSULTAR SUS LIQUIDACIONES
------------------------------------------------------------

CREATE POLICY rls_conductor_liquidacion_select
ON liquidacion_conductor
FOR SELECT
TO conductor
USING (
    EXISTS (
        SELECT 1
        FROM manifiesto m
        WHERE m.id_manifiesto =
              liquidacion_conductor.id_manifiesto
          AND m.cedula_conductor = session_user
    )
);

------------------------------------------------------------
-- 1. ACTIVAR RLS EN LAS TABLAS
------------------------------------------------------------

ALTER TABLE tractocamion ENABLE ROW LEVEL SECURITY;
ALTER TABLE semirremolque ENABLE ROW LEVEL SECURITY;

ALTER TABLE arriendo_tractocamion ENABLE ROW LEVEL SECURITY;
ALTER TABLE arriendo_semirremolque ENABLE ROW LEVEL SECURITY;

ALTER TABLE liquidacion_tractocamion ENABLE ROW LEVEL SECURITY;
ALTER TABLE liquidacion_semirremolque ENABLE ROW LEVEL SECURITY;

-- RLS de manifiesto ya fue activado para conductor.


------------------------------------------------------------
-- 2. SELECT: SUS TRACTOCAMIONES
------------------------------------------------------------

CREATE POLICY rls_propietario_tractocamion_select
ON tractocamion
FOR SELECT
TO propietario
USING (
    cedula_propietario = session_user
);


------------------------------------------------------------
-- 3. INSERT: REGISTRAR TRACTOCAMIONES PROPIOS
------------------------------------------------------------

CREATE POLICY rls_propietario_tractocamion_insert
ON tractocamion
FOR INSERT
TO propietario
WITH CHECK (
    cedula_propietario = session_user
);


------------------------------------------------------------
-- 4. SELECT: SUS SEMIRREMOLQUES
------------------------------------------------------------

CREATE POLICY rls_propietario_semirremolque_select
ON semirremolque
FOR SELECT
TO propietario
USING (
    cedula_propietario = session_user
);


------------------------------------------------------------
-- 5. INSERT: REGISTRAR SEMIRREMOLQUES PROPIOS
------------------------------------------------------------

CREATE POLICY rls_propietario_semirremolque_insert
ON semirremolque
FOR INSERT
TO propietario
WITH CHECK (
    cedula_propietario = session_user
);


------------------------------------------------------------
-- 6. SELECT: ARRIENDOS DE SUS TRACTOCAMIONES
------------------------------------------------------------

CREATE POLICY rls_propietario_arriendo_tractocamion_select
ON arriendo_tractocamion
FOR SELECT
TO propietario
USING (
    EXISTS (
        SELECT 1
        FROM tractocamion t
        WHERE t.placa = arriendo_tractocamion.placa_tractocamion
          AND t.cedula_propietario = session_user
    )
);


------------------------------------------------------------
-- 7. SELECT: ARRIENDOS DE SUS SEMIRREMOLQUES
------------------------------------------------------------

CREATE POLICY rls_propietario_arriendo_semirremolque_select
ON arriendo_semirremolque
FOR SELECT
TO propietario
USING (
    EXISTS (
        SELECT 1
        FROM semirremolque s
        WHERE s.placa = arriendo_semirremolque.placa_semirremolque
          AND s.cedula_propietario = session_user
    )
);


------------------------------------------------------------
-- 8. SELECT: MANIFIESTOS DE SUS VEHICULOS
------------------------------------------------------------

CREATE POLICY rls_propietario_manifiesto_select
ON manifiesto
FOR SELECT
TO propietario
USING (
    EXISTS (
        SELECT 1
        FROM tractocamion t
        WHERE t.placa = manifiesto.placa_tractocamion
          AND t.cedula_propietario = session_user
    )
    OR
    EXISTS (
        SELECT 1
        FROM semirremolque s
        WHERE s.placa = manifiesto.placa_semirremolque
          AND s.cedula_propietario = session_user
    )
);


------------------------------------------------------------
-- 9. SELECT: LIQUIDACIONES DE SUS TRACTOCAMIONES
------------------------------------------------------------

CREATE POLICY rls_propietario_liquidacion_tractocamion_select
ON liquidacion_tractocamion
FOR SELECT
TO propietario
USING (
    EXISTS (
        SELECT 1
        FROM manifiesto m
        JOIN tractocamion t
          ON t.placa = m.placa_tractocamion
        WHERE m.id_manifiesto = liquidacion_tractocamion.id_manifiesto
          AND t.cedula_propietario = session_user
    )
);


------------------------------------------------------------
-- 10. SELECT: LIQUIDACIONES DE SUS SEMIRREMOLQUES
------------------------------------------------------------

CREATE POLICY rls_propietario_liquidacion_semirremolque_select
ON liquidacion_semirremolque
FOR SELECT
TO propietario
USING (
    EXISTS (
        SELECT 1
        FROM manifiesto m
        JOIN semirremolque s
          ON s.placa = m.placa_semirremolque
        WHERE m.id_manifiesto = liquidacion_semirremolque.id_manifiesto
          AND s.cedula_propietario = session_user
    )
);

------------------------------------------------------------
-- PROPIETARIO: UPDATE TRACTOCAMION
------------------------------------------------------------

CREATE POLICY rls_propietario_tractocamion_update
ON tractocamion
FOR UPDATE
TO propietario
USING (
    cedula_propietario = session_user
)
WITH CHECK (
    cedula_propietario = session_user
);


------------------------------------------------------------
-- PROPIETARIO: UPDATE SEMIRREMOLQUE
------------------------------------------------------------

CREATE POLICY rls_propietario_semirremolque_update
ON semirremolque
FOR UPDATE
TO propietario
USING (
    cedula_propietario = session_user
)
WITH CHECK (
    cedula_propietario = session_user
);

------------------------------------------------------------
-- 1. ACTIVAR RLS
------------------------------------------------------------

ALTER TABLE gerente ENABLE ROW LEVEL SECURITY;
ALTER TABLE bodega ENABLE ROW LEVEL SECURITY;
ALTER TABLE solicitud ENABLE ROW LEVEL SECURITY;
ALTER TABLE cotizacion_solicitud ENABLE ROW LEVEL SECURITY;
ALTER TABLE pago_proveedor ENABLE ROW LEVEL SECURITY;

-- manifiesto ya tiene RLS habilitado.


------------------------------------------------------------
-- 2. SELECT: SU REGISTRO COMO GERENTE
------------------------------------------------------------

CREATE POLICY rls_gerente_select
ON gerente
FOR SELECT
TO gerente
USING (
    cedula = session_user
);


------------------------------------------------------------
-- 3. SELECT: SU BODEGA
------------------------------------------------------------

CREATE POLICY rls_gerente_bodega_select
ON bodega
FOR SELECT
TO gerente
USING (
    cedula_gerente = session_user
);


------------------------------------------------------------
-- 4. UPDATE: SU BODEGA
------------------------------------------------------------

CREATE POLICY rls_gerente_bodega_update
ON bodega
FOR UPDATE
TO gerente
USING (
    cedula_gerente = session_user
)
WITH CHECK (
    cedula_gerente = session_user
);


------------------------------------------------------------
-- 5. SELECT: SOLICITUDES DE SU BODEGA
------------------------------------------------------------

CREATE POLICY rls_gerente_solicitud_select
ON solicitud
FOR SELECT
TO gerente
USING (
    EXISTS (
        SELECT 1
        FROM bodega b
        WHERE b.id_bodega = solicitud.id_bodega_origen
          AND b.cedula_gerente = session_user
    )
);


------------------------------------------------------------
-- 6. INSERT: SOLICITUDES DE SU BODEGA
------------------------------------------------------------

CREATE POLICY rls_gerente_solicitud_insert
ON solicitud
FOR INSERT
TO gerente
WITH CHECK (
    EXISTS (
        SELECT 1
        FROM bodega b
        WHERE b.id_bodega = solicitud.id_bodega_origen
          AND b.cedula_gerente = session_user
    )
);


------------------------------------------------------------
-- 7. UPDATE: SOLICITUDES DE SU BODEGA
------------------------------------------------------------

CREATE POLICY rls_gerente_solicitud_update
ON solicitud
FOR UPDATE
TO gerente
USING (
    EXISTS (
        SELECT 1
        FROM bodega b
        WHERE b.id_bodega = solicitud.id_bodega_origen
          AND b.cedula_gerente = session_user
    )
)
WITH CHECK (
    EXISTS (
        SELECT 1
        FROM bodega b
        WHERE b.id_bodega = solicitud.id_bodega_origen
          AND b.cedula_gerente = session_user
    )
);


------------------------------------------------------------
-- 8. SELECT: COTIZACIONES DE SUS SOLICITUDES
------------------------------------------------------------

CREATE POLICY rls_gerente_cotizacion_select
ON cotizacion_solicitud
FOR SELECT
TO gerente
USING (
    EXISTS (
        SELECT 1
        FROM solicitud s
        JOIN bodega b
          ON b.id_bodega = s.id_bodega_origen
        WHERE s.id_solicitud = cotizacion_solicitud.id_solicitud
          AND b.cedula_gerente = session_user
    )
);


------------------------------------------------------------
-- 9. SELECT: PAGOS RELACIONADOS CON SU BODEGA
------------------------------------------------------------

CREATE POLICY rls_gerente_pago_select
ON pago_proveedor
FOR SELECT
TO gerente
USING (
    EXISTS (
        SELECT 1
        FROM cotizacion_solicitud c
        JOIN solicitud s
          ON s.id_solicitud = c.id_solicitud
        JOIN bodega b
          ON b.id_bodega = s.id_bodega_origen
        WHERE c.id_cotizacion = pago_proveedor.id_cotizacion
          AND b.cedula_gerente = session_user
    )
);


------------------------------------------------------------
-- 10. SELECT: MANIFIESTOS RELACIONADOS
------------------------------------------------------------

CREATE POLICY rls_gerente_manifiesto_select
ON manifiesto
FOR SELECT
TO gerente
USING (
    EXISTS (
        SELECT 1
        FROM pago_proveedor p
        JOIN cotizacion_solicitud c
          ON c.id_cotizacion = p.id_cotizacion
        JOIN solicitud s
          ON s.id_solicitud = c.id_solicitud
        JOIN bodega b
          ON b.id_bodega = s.id_bodega_origen
        WHERE p.id_pago_proveedor = manifiesto.id_pago_proveedor
          AND b.cedula_gerente = session_user
    )
);

------------------------------------------------------------
-- FIN RLS GERENTE
------------------------------------------------------------

------------------------------------------------------------
-- 1. ACTIVAR RLS
------------------------------------------------------------

ALTER TABLE analista ENABLE ROW LEVEL SECURITY;

-- solicitud, cotizacion_solicitud y pago_proveedor
-- ya tienen RLS habilitado en el bloque de gerente.


------------------------------------------------------------
-- 2. SELECT: CONSULTAR SU REGISTRO COMO ANALISTA
------------------------------------------------------------

CREATE POLICY rls_analista_select
ON analista
FOR SELECT
TO analista
USING (
    cedula = session_user
);


------------------------------------------------------------
-- 3. SELECT: CONSULTAR TODAS LAS SOLICITUDES
------------------------------------------------------------

CREATE POLICY rls_analista_solicitud_select
ON solicitud
FOR SELECT
TO analista
USING (true);


------------------------------------------------------------
-- 4. SELECT: CONSULTAR TODAS LAS COTIZACIONES
------------------------------------------------------------

CREATE POLICY rls_analista_cotizacion_select
ON cotizacion_solicitud
FOR SELECT
TO analista
USING (true);


------------------------------------------------------------
-- 5. INSERT: CREAR SUS PROPIAS COTIZACIONES
------------------------------------------------------------

CREATE POLICY rls_analista_cotizacion_insert
ON cotizacion_solicitud
FOR INSERT
TO analista
WITH CHECK (
    cedula_analista = session_user
);


------------------------------------------------------------
-- 6. UPDATE: MODIFICAR SUS PROPIAS COTIZACIONES
------------------------------------------------------------

CREATE POLICY rls_analista_cotizacion_update
ON cotizacion_solicitud
FOR UPDATE
TO analista
USING (
    cedula_analista = session_user
)
WITH CHECK (
    cedula_analista = session_user
);


------------------------------------------------------------
-- 7. SELECT: CONSULTAR TODOS LOS PAGOS
------------------------------------------------------------

CREATE POLICY rls_analista_pago_select
ON pago_proveedor
FOR SELECT
TO analista
USING (true);


------------------------------------------------------------
-- FIN RLS ANALISTA
------------------------------------------------------------

------------------------------------------------------------

-- 6. RLS ADMIN

------------------------------------------------------------



ALTER TABLE admin ENABLE ROW LEVEL SECURITY;

ALTER TABLE conductor ENABLE ROW LEVEL SECURITY;

ALTER TABLE propietario ENABLE ROW LEVEL SECURITY;

ALTER TABLE tipo_carga ENABLE ROW LEVEL SECURITY;



-- SELECT: registro propio

CREATE POLICY rls_admin_select

ON admin FOR SELECT TO admin

USING (cedula = session_user);



-- SELECT: conductores

CREATE POLICY rls_admin_conductor_select

ON conductor FOR SELECT TO admin

USING (true);



-- SELECT: propietarios

CREATE POLICY rls_admin_propietario_select

ON propietario FOR SELECT TO admin

USING (true);



-- SELECT: tractocamiones

CREATE POLICY rls_admin_tractocamion_select

ON tractocamion FOR SELECT TO admin

USING (true);



-- SELECT: semirremolques

CREATE POLICY rls_admin_semirremolque_select

ON semirremolque FOR SELECT TO admin

USING (true);



-- SELECT: arriendos de tractocamiones

CREATE POLICY rls_admin_arriendo_tractocamion_select

ON arriendo_tractocamion FOR SELECT TO admin

USING (true);



-- SELECT: arriendos de semirremolques

CREATE POLICY rls_admin_arriendo_semirremolque_select

ON arriendo_semirremolque FOR SELECT TO admin

USING (true);



-- INSERT: arriendos de tractocamiones

CREATE POLICY rls_admin_arriendo_tractocamion_insert

ON arriendo_tractocamion FOR INSERT TO admin

WITH CHECK (true);



-- UPDATE: arriendos de tractocamiones

CREATE POLICY rls_admin_arriendo_tractocamion_update

ON arriendo_tractocamion FOR UPDATE TO admin

USING (true)

WITH CHECK (true);



-- INSERT: arriendos de semirremolques

CREATE POLICY rls_admin_arriendo_semirremolque_insert

ON arriendo_semirremolque FOR INSERT TO admin

WITH CHECK (true);



-- UPDATE: arriendos de semirremolques

CREATE POLICY rls_admin_arriendo_semirremolque_update

ON arriendo_semirremolque FOR UPDATE TO admin

USING (true)

WITH CHECK (true);



-- SELECT: manifiestos creados por este administrador

CREATE POLICY rls_admin_manifiesto_select

ON manifiesto FOR SELECT TO admin

USING (cedula_admin = session_user);



-- INSERT: manifiestos con su propia cedula

CREATE POLICY rls_admin_manifiesto_insert

ON manifiesto FOR INSERT TO admin

WITH CHECK (cedula_admin = session_user);



-- UPDATE: manifiestos propios

CREATE POLICY rls_admin_manifiesto_update

ON manifiesto FOR UPDATE TO admin

USING (cedula_admin = session_user)

WITH CHECK (cedula_admin = session_user);



-- SELECT: liquidaciones de conductor de manifiestos propios

CREATE POLICY rls_admin_liquidacion_conductor_select

ON liquidacion_conductor FOR SELECT TO admin

USING (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_conductor.id_manifiesto

AND m.cedula_admin = session_user

)

);



-- INSERT: liquidaciones de conductor de manifiestos propios

CREATE POLICY rls_admin_liquidacion_conductor_insert

ON liquidacion_conductor FOR INSERT TO admin

WITH CHECK (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_conductor.id_manifiesto

AND m.cedula_admin = session_user

)

);



-- UPDATE: liquidaciones de conductor de manifiestos propios

CREATE POLICY rls_admin_liquidacion_conductor_update

ON liquidacion_conductor FOR UPDATE TO admin

USING (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_conductor.id_manifiesto

AND m.cedula_admin = session_user

)

)

WITH CHECK (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_conductor.id_manifiesto

AND m.cedula_admin = session_user

)

);



-- SELECT: liquidaciones de tractocamion de manifiestos propios

CREATE POLICY rls_admin_liquidacion_tractocamion_select

ON liquidacion_tractocamion FOR SELECT TO admin

USING (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_tractocamion.id_manifiesto

AND m.cedula_admin = session_user

)

);



-- INSERT: liquidaciones de tractocamion de manifiestos propios

CREATE POLICY rls_admin_liquidacion_tractocamion_insert

ON liquidacion_tractocamion FOR INSERT TO admin

WITH CHECK (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_tractocamion.id_manifiesto

AND m.cedula_admin = session_user

)

);



-- UPDATE: liquidaciones de tractocamion de manifiestos propios

CREATE POLICY rls_admin_liquidacion_tractocamion_update

ON liquidacion_tractocamion FOR UPDATE TO admin

USING (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_tractocamion.id_manifiesto

AND m.cedula_admin = session_user

)

)

WITH CHECK (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_tractocamion.id_manifiesto

AND m.cedula_admin = session_user

)

);



-- SELECT: liquidaciones de semirremolque de manifiestos propios

CREATE POLICY rls_admin_liquidacion_semirremolque_select

ON liquidacion_semirremolque FOR SELECT TO admin

USING (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_semirremolque.id_manifiesto

AND m.cedula_admin = session_user

)

);



-- INSERT: liquidaciones de semirremolque de manifiestos propios

CREATE POLICY rls_admin_liquidacion_semirremolque_insert

ON liquidacion_semirremolque FOR INSERT TO admin

WITH CHECK (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_semirremolque.id_manifiesto

AND m.cedula_admin = session_user

)

);



-- UPDATE: liquidaciones de semirremolque de manifiestos propios

CREATE POLICY rls_admin_liquidacion_semirremolque_update

ON liquidacion_semirremolque FOR UPDATE TO admin

USING (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_semirremolque.id_manifiesto

AND m.cedula_admin = session_user

)

)

WITH CHECK (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_semirremolque.id_manifiesto

AND m.cedula_admin = session_user

)

);



-- SELECT: cotizaciones

CREATE POLICY rls_admin_cotizacion_select

ON cotizacion_solicitud FOR SELECT TO admin

USING (true);



-- SELECT: solicitudes

CREATE POLICY rls_admin_solicitud_select

ON solicitud FOR SELECT TO admin

USING (true);



-- SELECT: tipo de carga

CREATE POLICY rls_admin_tipo_carga_select

ON tipo_carga FOR SELECT TO admin

USING (true);



-- INSERT: tipo de carga

CREATE POLICY rls_admin_tipo_carga_insert

ON tipo_carga FOR INSERT TO admin

WITH CHECK (true);



-- UPDATE: tipo de carga

CREATE POLICY rls_admin_tipo_carga_update

ON tipo_carga FOR UPDATE TO admin

USING (true)

WITH CHECK (true);

------------------------------------------------------------
-- 1. ACTIVAR RLS
------------------------------------------------------------

ALTER TABLE gestor_rutas ENABLE ROW LEVEL SECURITY;

ALTER TABLE ruta ENABLE ROW LEVEL SECURITY;

ALTER TABLE ruta_segmento ENABLE ROW LEVEL SECURITY;


------------------------------------------------------------
-- 2. SELECT: SU REGISTRO COMO GESTOR DE RUTAS
------------------------------------------------------------

CREATE POLICY rls_gestor_rutas_select
ON gestor_rutas
FOR SELECT
TO gestor_rutas
USING (
    cedula = session_user
);


------------------------------------------------------------
-- 3. SELECT: CONSULTAR TODAS LAS RUTAS
------------------------------------------------------------

CREATE POLICY rls_gestor_ruta_select
ON ruta
FOR SELECT
TO gestor_rutas
USING (true);


------------------------------------------------------------
-- 4. INSERT: CREAR RUTAS
------------------------------------------------------------

CREATE POLICY rls_gestor_ruta_insert
ON ruta
FOR INSERT
TO gestor_rutas
WITH CHECK (true);


------------------------------------------------------------
-- 5. UPDATE: MODIFICAR RUTAS
------------------------------------------------------------

CREATE POLICY rls_gestor_ruta_update
ON ruta
FOR UPDATE
TO gestor_rutas
USING (true)
WITH CHECK (true);


------------------------------------------------------------
-- 6. DELETE: ELIMINAR RUTAS
------------------------------------------------------------

CREATE POLICY rls_gestor_ruta_delete
ON ruta
FOR DELETE
TO gestor_rutas
USING (true);


------------------------------------------------------------
-- 7. SELECT: CONSULTAR TODOS LOS SEGMENTOS
------------------------------------------------------------

CREATE POLICY rls_gestor_segmento_select
ON ruta_segmento
FOR SELECT
TO gestor_rutas
USING (true);


------------------------------------------------------------
-- 8. INSERT: CREAR SEGMENTOS
------------------------------------------------------------

CREATE POLICY rls_gestor_segmento_insert
ON ruta_segmento
FOR INSERT
TO gestor_rutas
WITH CHECK (true);


------------------------------------------------------------
-- 9. UPDATE: MODIFICAR SEGMENTOS
------------------------------------------------------------

CREATE POLICY rls_gestor_segmento_update
ON ruta_segmento
FOR UPDATE
TO gestor_rutas
USING (true)
WITH CHECK (true);


------------------------------------------------------------
-- 10. DELETE: ELIMINAR SEGMENTOS
------------------------------------------------------------

CREATE POLICY rls_gestor_segmento_delete
ON ruta_segmento
FOR DELETE
TO gestor_rutas
USING (true);


------------------------------------------------------------
-- FIN RLS GESTOR_RUTAS
------------------------------------------------------------

------------------------------------------------------------
-- LECTURAS COMPLEMENTARIAS: GERENTE, ANALISTA E IDENTIDAD
------------------------------------------------------------

-- El catalogo de cargas es compartido; las solicitudes siguen filtradas
-- por la bodega del gerente mediante las politicas anteriores.
CREATE POLICY rls_gerente_tipo_carga_select
ON tipo_carga FOR SELECT TO gerente
USING (true);

CREATE POLICY rls_analista_tipo_carga_select
ON tipo_carga FOR SELECT TO analista
USING (true);

CREATE POLICY rls_analista_ruta_select
ON ruta FOR SELECT TO analista
USING (true);

-- Lectura de la identidad propia para los JOIN de fn_roles_usuario.
-- Los GRANT del rol usuario solo exponen cedula en estas tablas.
-- Las politicas existentes conservan el acceso operativo de cada rol.
ALTER TABLE sudo ENABLE ROW LEVEL SECURITY;

CREATE POLICY rls_usuario_sudo_select
ON sudo FOR SELECT TO usuario
USING (cedula = session_user);

CREATE POLICY rls_usuario_admin_select
ON admin FOR SELECT TO usuario
USING (cedula = session_user);

CREATE POLICY rls_usuario_analista_select
ON analista FOR SELECT TO usuario
USING (cedula = session_user);

CREATE POLICY rls_usuario_gerente_select
ON gerente FOR SELECT TO usuario
USING (cedula = session_user);

CREATE POLICY rls_usuario_conductor_select
ON conductor FOR SELECT TO usuario
USING (cedula = session_user);

CREATE POLICY rls_usuario_propietario_select
ON propietario FOR SELECT TO usuario
USING (cedula = session_user);

CREATE POLICY rls_usuario_gestor_rutas_select
ON gestor_rutas FOR SELECT TO usuario
USING (cedula = session_user);

------------------------------------------------------------
-- 1. RLS SUDO: ACCESO GLOBAL DE LECTURA
------------------------------------------------------------

DO $$
DECLARE
    tabla RECORD;
BEGIN
    FOR tabla IN
        SELECT
            n.nspname AS esquema,
            c.relname AS nombre_tabla
        FROM pg_class c
        JOIN pg_namespace n
            ON n.oid = c.relnamespace
        WHERE n.nspname = 'public'
          AND c.relkind IN ('r', 'p')
          AND c.relrowsecurity = true AND c.relname <> 'api_idempotencia'
    LOOP
        EXECUTE format(
            'CREATE POLICY rls_sudo_select
             ON %I.%I
             FOR SELECT
             TO sudo
             USING (true)',
            tabla.esquema,
            tabla.nombre_tabla
        );
    END LOOP;
END;
$$;

------------------------------------------------------------
-- FIN RLS SUDO
------------------------------------------------------------


-- Maestro: SQL/TRIGGERS (TIGRES)/NORMALIZACION/1. Normalizacion.sql

CREATE EXTENSION IF NOT EXISTS unaccent WITH SCHEMA public;

-- Reduce los espacios, quita las tildes y convierte a minúsculas.
CREATE OR REPLACE FUNCTION public.fn_normalizar_texto(p_texto text)
RETURNS text
LANGUAGE sql
STABLE
RETURNS NULL ON NULL INPUT
AS $$
    SELECT lower(public.unaccent(
        btrim(regexp_replace(p_texto, '[[:space:]]+', ' ', 'g'))
    ));
$$;

-- 1. Usuario
-- fn_norm_usuario: BEFORE INSERT/UPDATE de los campos de texto indicados abajo.
-- Normaliza NEW antes de guardar y devuelve la fila; no cambia otras tablas.
CREATE OR REPLACE FUNCTION public.fn_norm_usuario()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    NEW.nombres := public.fn_normalizar_texto(NEW.nombres);
    NEW.apellidos := public.fn_normalizar_texto(NEW.apellidos);
    NEW.correo := lower(btrim(NEW.correo));

    RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_norm_usuario
BEFORE INSERT OR UPDATE OF nombres, apellidos, correo ON public.usuario
FOR EACH ROW
EXECUTE FUNCTION public.fn_norm_usuario();

-- 2. Proveedor
-- fn_norm_proveedor: BEFORE INSERT/UPDATE de los campos de texto indicados abajo.
-- Normaliza NEW antes de guardar y devuelve la fila; no cambia otras tablas.
CREATE OR REPLACE FUNCTION public.fn_norm_proveedor()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    NEW.nombre_empresa := public.fn_normalizar_texto(NEW.nombre_empresa);
    NEW.correo_contacto := lower(btrim(NEW.correo_contacto));

    RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_norm_proveedor
BEFORE INSERT OR UPDATE OF nombre_empresa, correo_contacto ON public.proveedor
FOR EACH ROW
EXECUTE FUNCTION public.fn_norm_proveedor();

-- 3. Bodega
-- fn_norm_bodega: BEFORE INSERT/UPDATE de los campos de texto indicados abajo.
-- Normaliza NEW antes de guardar y devuelve la fila; no cambia otras tablas.
CREATE OR REPLACE FUNCTION public.fn_norm_bodega()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    NEW.nombre_bodega := public.fn_normalizar_texto(NEW.nombre_bodega);

    RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_norm_bodega
BEFORE INSERT OR UPDATE OF nombre_bodega ON public.bodega
FOR EACH ROW
EXECUTE FUNCTION public.fn_norm_bodega();

-- 4. Departamento
-- fn_norm_departamento: BEFORE INSERT/UPDATE de los campos de texto indicados abajo.
-- Normaliza NEW antes de guardar y devuelve la fila; no cambia otras tablas.
CREATE OR REPLACE FUNCTION public.fn_norm_departamento()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    NEW.nombre := public.fn_normalizar_texto(NEW.nombre);

    RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_norm_departamento
BEFORE INSERT OR UPDATE OF nombre ON public.departamento
FOR EACH ROW
EXECUTE FUNCTION public.fn_norm_departamento();

-- 5. Municipio
-- fn_norm_municipio: BEFORE INSERT/UPDATE de los campos de texto indicados abajo.
-- Normaliza NEW antes de guardar y devuelve la fila; no cambia otras tablas.
CREATE OR REPLACE FUNCTION public.fn_norm_municipio()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    NEW.nombre := public.fn_normalizar_texto(NEW.nombre);

    RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_norm_municipio
BEFORE INSERT OR UPDATE OF nombre ON public.municipio
FOR EACH ROW
EXECUTE FUNCTION public.fn_norm_municipio();

-- 6. Tipo de carga
-- fn_norm_tipo_carga: BEFORE INSERT/UPDATE de los campos de texto indicados abajo.
-- Normaliza NEW antes de guardar y devuelve la fila; no cambia otras tablas.
CREATE OR REPLACE FUNCTION public.fn_norm_tipo_carga()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    NEW.descripcion := public.fn_normalizar_texto(NEW.descripcion);

    RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_norm_tipo_carga
BEFORE INSERT OR UPDATE OF descripcion ON public.tipo_carga
FOR EACH ROW
EXECUTE FUNCTION public.fn_norm_tipo_carga();

-- 7. Solicitud
-- fn_norm_solicitud: BEFORE INSERT/UPDATE de los campos de texto indicados abajo.
-- Normaliza NEW antes de guardar y devuelve la fila; no cambia otras tablas.
CREATE OR REPLACE FUNCTION public.fn_norm_solicitud()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    NEW.descripcion_mercancia :=
        public.fn_normalizar_texto(NEW.descripcion_mercancia);

    RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_norm_solicitud
BEFORE INSERT OR UPDATE OF descripcion_mercancia ON public.solicitud
FOR EACH ROW
EXECUTE FUNCTION public.fn_norm_solicitud();


-- Maestro: SQL/TRIGGERS (TIGRES)/AUDITORIA/1. Auditoria.sql

-- Ejecutar con una cuenta PostgreSQL SUPERUSER de instalacion.
-- El rol tecnico es NOLOGIN y solo escribe mediante las funciones de trigger.
-- La autorizacion de la operacion original permanece en GRANT y RLS.
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_catalog.pg_roles WHERE rolname = 'transporte_auditor') THEN
        CREATE ROLE transporte_auditor
            NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT
            NOREPLICATION NOBYPASSRLS;
    END IF;

    -- No reutilizar silenciosamente una cuenta privilegiada o con miembros.
    IF EXISTS (
        SELECT 1 FROM pg_catalog.pg_roles
        WHERE rolname = 'transporte_auditor'
          AND (rolcanlogin OR rolsuper OR rolcreatedb OR rolcreaterole
               OR rolinherit OR rolreplication OR rolbypassrls)
    ) OR EXISTS (
        SELECT 1 FROM pg_catalog.pg_auth_members
        WHERE roleid = 'transporte_auditor'::regrole
           OR member = 'transporte_auditor'::regrole
    ) THEN
        RAISE EXCEPTION 'transporte_auditor debe ser un rol tecnico aislado, NOLOGIN y sin privilegios administrativos ni membresias';
    END IF;
END;
$$;

GRANT USAGE ON SCHEMA public TO transporte_auditor;

-- Permisos limitados a insertar registros de auditoria.
GRANT INSERT ON
    public.audit_usuario,
    public.audit_multa,
    public.audit_telefono,
    public.audit_sudo,
    public.audit_analista,
    public.audit_admin,
    public.audit_gerente,
    public.audit_conductor,
    public.audit_propietario,
    public.audit_gestor_rutas,
    public.audit_proveedor,
    public.audit_bodega,
    public.audit_cotizacion_solicitud,
    public.audit_ruta,
    public.audit_tipo_carga,
    public.audit_salario_base,
    public.audit_tractocamion,
    public.audit_semirremolque,
    public.audit_arriendo_tractocamion,
    public.audit_arriendo_semirremolque,
    public.audit_manifiesto,
    public.audit_liquidacion_conductor,
    public.audit_liquidacion_tractocamion,
    public.audit_liquidacion_semirremolque
TO transporte_auditor;

-- 1. Usuario
-- fn_audit_usuario: función del trigger AFTER de usuario.
-- Construye los datos anteriores/nuevos y los inserta en audit_usuario.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_usuario()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_usuario (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.cedula ELSE NEW.cedula END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) - 'password_hash' END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) - 'password_hash' END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_usuario
AFTER INSERT OR UPDATE OR DELETE ON public.usuario
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_usuario();

-- fn_audit_multa: función del trigger AFTER de multa.
-- Construye los datos anteriores/nuevos y los inserta en audit_multa.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_multa()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_multa (
        id_multa, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        NEW.id_multa,
        TG_OP,
        clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$'
             THEN session_user::text END,
        CASE WHEN TG_OP = 'UPDATE' THEN to_jsonb(OLD) END,
        to_jsonb(NEW)
    );

    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_multa
AFTER INSERT OR UPDATE ON public.multa
FOR EACH ROW
EXECUTE FUNCTION public.fn_audit_multa();

-- 3. Teléfono
-- fn_audit_telefono: función del trigger AFTER de telefono.
-- Construye los datos anteriores/nuevos y los inserta en audit_telefono.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_telefono()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_telefono (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.telefono ELSE NEW.telefono END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_telefono
AFTER INSERT OR UPDATE OR DELETE ON public.telefono
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_telefono();

-- 4. Sudo
-- fn_audit_sudo: función del trigger AFTER de sudo.
-- Construye los datos anteriores/nuevos y los inserta en audit_sudo.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_sudo()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_sudo (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.cedula ELSE NEW.cedula END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_sudo
AFTER INSERT OR UPDATE OR DELETE ON public.sudo
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_sudo();

-- 5. Analista
-- fn_audit_analista: función del trigger AFTER de analista.
-- Construye los datos anteriores/nuevos y los inserta en audit_analista.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_analista()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_analista (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.cedula ELSE NEW.cedula END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_analista
AFTER INSERT OR UPDATE OR DELETE ON public.analista
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_analista();

-- 6. Administrador
-- fn_audit_admin: función del trigger AFTER de admin.
-- Construye los datos anteriores/nuevos y los inserta en audit_admin.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_admin()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_admin (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.cedula ELSE NEW.cedula END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_admin
AFTER INSERT OR UPDATE OR DELETE ON public.admin
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_admin();

-- 7. Gerente
-- fn_audit_gerente: función del trigger AFTER de gerente.
-- Construye los datos anteriores/nuevos y los inserta en audit_gerente.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_gerente()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_gerente (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.cedula ELSE NEW.cedula END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_gerente
AFTER INSERT OR UPDATE OR DELETE ON public.gerente
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_gerente();

-- 8. Conductor
-- fn_audit_conductor: función del trigger AFTER de conductor.
-- Construye los datos anteriores/nuevos y los inserta en audit_conductor.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_conductor()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_conductor (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.cedula ELSE NEW.cedula END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_conductor
AFTER INSERT OR UPDATE OR DELETE ON public.conductor
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_conductor();

-- 9. Propietario
-- fn_audit_propietario: función del trigger AFTER de propietario.
-- Construye los datos anteriores/nuevos y los inserta en audit_propietario.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_propietario()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_propietario (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.cedula ELSE NEW.cedula END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_propietario
AFTER INSERT OR UPDATE OR DELETE ON public.propietario
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_propietario();

-- 10. Gestor de rutas
-- fn_audit_gestor_rutas: función del trigger AFTER de gestor_rutas.
-- Construye los datos anteriores/nuevos y los inserta en audit_gestor_rutas.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_gestor_rutas()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_gestor_rutas (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.cedula ELSE NEW.cedula END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_gestor_rutas
AFTER INSERT OR UPDATE OR DELETE ON public.gestor_rutas
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_gestor_rutas();

-- 11. Proveedor
-- fn_audit_proveedor: función del trigger AFTER de proveedor.
-- Construye los datos anteriores/nuevos y los inserta en audit_proveedor.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_proveedor()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_proveedor (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.nit ELSE NEW.nit END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_proveedor
AFTER INSERT OR UPDATE OR DELETE ON public.proveedor
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_proveedor();

-- 12. Bodega
-- fn_audit_bodega: función del trigger AFTER de bodega.
-- Construye los datos anteriores/nuevos y los inserta en audit_bodega.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_bodega()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_bodega (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_bodega ELSE NEW.id_bodega END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_bodega
AFTER INSERT OR UPDATE OR DELETE ON public.bodega
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_bodega();

-- 13. Cotización de solicitud
-- fn_audit_cotizacion_solicitud: función del trigger AFTER de cotizacion_solicitud.
-- Construye los datos anteriores/nuevos y los inserta en audit_cotizacion_solicitud.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_cotizacion_solicitud()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_cotizacion_solicitud (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_cotizacion ELSE NEW.id_cotizacion END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_cotizacion_solicitud
AFTER INSERT OR UPDATE OR DELETE ON public.cotizacion_solicitud
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_cotizacion_solicitud();

-- 14. Ruta
-- fn_audit_ruta: función del trigger AFTER de ruta.
-- Construye los datos anteriores/nuevos y los inserta en audit_ruta.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_ruta()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_ruta (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_ruta ELSE NEW.id_ruta END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_ruta
AFTER INSERT OR UPDATE OR DELETE ON public.ruta
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_ruta();

-- 15. Tipo de carga
-- fn_audit_tipo_carga: función del trigger AFTER de tipo_carga.
-- Construye los datos anteriores/nuevos y los inserta en audit_tipo_carga.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_tipo_carga()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_tipo_carga (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_tipo_carga ELSE NEW.id_tipo_carga END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_tipo_carga
AFTER INSERT OR UPDATE OR DELETE ON public.tipo_carga
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_tipo_carga();

-- 16. Salario base
-- fn_audit_salario_base: función del trigger AFTER de salario_base.
-- Construye los datos anteriores/nuevos y los inserta en audit_salario_base.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_salario_base()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_salario_base (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_salario ELSE NEW.id_salario END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_salario_base
AFTER INSERT OR UPDATE OR DELETE ON public.salario_base
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_salario_base();

-- 17. Tractocamión
-- fn_audit_tractocamion: función del trigger AFTER de tractocamion.
-- Construye los datos anteriores/nuevos y los inserta en audit_tractocamion.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_tractocamion()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_tractocamion (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.placa ELSE NEW.placa END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_tractocamion
AFTER INSERT OR UPDATE OR DELETE ON public.tractocamion
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_tractocamion();

-- 18. Semirremolque
-- fn_audit_semirremolque: función del trigger AFTER de semirremolque.
-- Construye los datos anteriores/nuevos y los inserta en audit_semirremolque.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_semirremolque()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_semirremolque (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.placa ELSE NEW.placa END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_semirremolque
AFTER INSERT OR UPDATE OR DELETE ON public.semirremolque
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_semirremolque();

-- 19. Arriendo de tractocamión
-- fn_audit_arriendo_tractocamion: función del trigger AFTER de arriendo_tractocamion.
-- Construye los datos anteriores/nuevos y los inserta en audit_arriendo_tractocamion.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_arriendo_tractocamion()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_arriendo_tractocamion (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_arriendo_tractocamion
              ELSE NEW.id_arriendo_tractocamion END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_arriendo_tractocamion
AFTER INSERT OR UPDATE OR DELETE ON public.arriendo_tractocamion
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_arriendo_tractocamion();

-- 20. Arriendo de semirremolque
-- fn_audit_arriendo_semirremolque: función del trigger AFTER de arriendo_semirremolque.
-- Construye los datos anteriores/nuevos y los inserta en audit_arriendo_semirremolque.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_arriendo_semirremolque()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_arriendo_semirremolque (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_arriendo_semirremolque
              ELSE NEW.id_arriendo_semirremolque END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_arriendo_semirremolque
AFTER INSERT OR UPDATE OR DELETE ON public.arriendo_semirremolque
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_arriendo_semirremolque();

-- 21. Manifiesto
-- fn_audit_manifiesto: función del trigger AFTER de manifiesto.
-- Construye los datos anteriores/nuevos y los inserta en audit_manifiesto.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_manifiesto()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_manifiesto (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_manifiesto ELSE NEW.id_manifiesto END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_manifiesto
AFTER INSERT OR UPDATE OR DELETE ON public.manifiesto
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_manifiesto();

-- 22. Liquidación de conductor
-- fn_audit_liquidacion_conductor: función del trigger AFTER de liquidacion_conductor.
-- Construye los datos anteriores/nuevos y los inserta en audit_liquidacion_conductor.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_liquidacion_conductor()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_liquidacion_conductor (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_liquidacion_conductor
              ELSE NEW.id_liquidacion_conductor END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_liquidacion_conductor
AFTER INSERT OR UPDATE OR DELETE ON public.liquidacion_conductor
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_liquidacion_conductor();

-- 23. Liquidación de tractocamión
-- fn_audit_liquidacion_tractocamion: función del trigger AFTER de liquidacion_tractocamion.
-- Construye los datos anteriores/nuevos y los inserta en audit_liquidacion_tractocamion.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_liquidacion_tractocamion()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_liquidacion_tractocamion (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_liquidacion_tractocamion
              ELSE NEW.id_liquidacion_tractocamion END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_liquidacion_tractocamion
AFTER INSERT OR UPDATE OR DELETE ON public.liquidacion_tractocamion
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_liquidacion_tractocamion();

-- 24. Liquidación de semirremolque
-- fn_audit_liquidacion_semirremolque: función del trigger AFTER de liquidacion_semirremolque.
-- Construye los datos anteriores/nuevos y los inserta en audit_liquidacion_semirremolque.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_liquidacion_semirremolque()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_liquidacion_semirremolque (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_liquidacion_semirremolque
              ELSE NEW.id_liquidacion_semirremolque END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_liquidacion_semirremolque
AFTER INSERT OR UPDATE OR DELETE ON public.liquidacion_semirremolque
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_liquidacion_semirremolque();

-- El propietario de las funciones no es un usuario operativo ni un superusuario.
-- Se conserva session_user como responsable aunque current_user cambie al auditor.
-- Los usuarios no necesitan EXECUTE directo para activar triggers ya instalados.
DO $$
DECLARE
    nombre text;
    secuencia text;
BEGIN
    FOREACH nombre IN ARRAY ARRAY[
        'fn_audit_usuario',
        'fn_audit_multa',
        'fn_audit_telefono',
        'fn_audit_sudo',
        'fn_audit_analista',
        'fn_audit_admin',
        'fn_audit_gerente',
        'fn_audit_conductor',
        'fn_audit_propietario',
        'fn_audit_gestor_rutas',
        'fn_audit_proveedor',
        'fn_audit_bodega',
        'fn_audit_cotizacion_solicitud',
        'fn_audit_ruta',
        'fn_audit_tipo_carga',
        'fn_audit_salario_base',
        'fn_audit_tractocamion',
        'fn_audit_semirremolque',
        'fn_audit_arriendo_tractocamion',
        'fn_audit_arriendo_semirremolque',
        'fn_audit_manifiesto',
        'fn_audit_liquidacion_conductor',
        'fn_audit_liquidacion_tractocamion',
        'fn_audit_liquidacion_semirremolque'
    ] LOOP
        EXECUTE format('ALTER FUNCTION public.%I() OWNER TO transporte_auditor', nombre);
        EXECUTE format('REVOKE ALL ON FUNCTION public.%I() FROM PUBLIC', nombre);
    END LOOP;

    -- Solo las secuencias identity de las tablas auditadas; no las operativas.
    FOREACH nombre IN ARRAY ARRAY[
        'audit_usuario',
        'audit_multa',
        'audit_telefono',
        'audit_sudo',
        'audit_analista',
        'audit_admin',
        'audit_gerente',
        'audit_conductor',
        'audit_propietario',
        'audit_gestor_rutas',
        'audit_proveedor',
        'audit_bodega',
        'audit_cotizacion_solicitud',
        'audit_ruta',
        'audit_tipo_carga',
        'audit_salario_base',
        'audit_tractocamion',
        'audit_semirremolque',
        'audit_arriendo_tractocamion',
        'audit_arriendo_semirremolque',
        'audit_manifiesto',
        'audit_liquidacion_conductor',
        'audit_liquidacion_tractocamion',
        'audit_liquidacion_semirremolque'
    ] LOOP
        secuencia := pg_catalog.pg_get_serial_sequence(
            format('public.%I', nombre), 'id_auditoria'
        );
        IF secuencia IS NOT NULL THEN
            EXECUTE format('GRANT USAGE ON SEQUENCE %s TO transporte_auditor', secuencia);
        END IF;
    END LOOP;
END;
$$;


-- Maestro: SQL/FUNCIONES ALMACENADAS/2. Implementacion de las funciones.sql
-- FUNCIÓN fn_roles_usuario: consulta roles usuario.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_roles_usuario(p_cedula text)
RETURNS TABLE (rol text)
LANGUAGE sql
STABLE
AS $$
    SELECT r.rol
    FROM public.usuario u
    LEFT JOIN public.sudo s ON s.cedula = u.cedula
    LEFT JOIN public.admin a ON a.cedula = u.cedula
    LEFT JOIN public.analista an ON an.cedula = u.cedula
    LEFT JOIN public.gerente g ON g.cedula = u.cedula
    LEFT JOIN public.conductor c ON c.cedula = u.cedula
    LEFT JOIN public.propietario p ON p.cedula = u.cedula
    LEFT JOIN public.gestor_rutas gr ON gr.cedula = u.cedula
    CROSS JOIN LATERAL (
        VALUES
            ('sudo', s.cedula),
            ('admin', a.cedula),
            ('analista', an.cedula),
            ('gerente', g.cedula),
            ('conductor', c.cedula),
            ('propietario', p.cedula),
            ('gestor_rutas', gr.cedula)
    ) AS r(rol, cedula_rol)
    WHERE u.cedula = p_cedula
      AND r.cedula_rol IS NOT NULL
    ORDER BY r.rol;
$$;

-- FUNCIÓN fn_historial_semirremolque: consulta historial semirremolque.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_historial_semirremolque(p_placa text)
RETURNS TABLE (tipo text, fecha timestamptz, datos jsonb)
LANGUAGE sql
STABLE
AS $$
    SELECT 'manifiesto'::text,
           COALESCE(m.fecha_inicio, m.fecha_creacion),
           to_jsonb(m)
    FROM public.manifiesto m
    WHERE m.placa_semirremolque = p_placa

    UNION ALL

    SELECT 'arriendo',
           a.fecha_inicio::timestamp AT TIME ZONE 'America/Bogota',
           to_jsonb(a)
    FROM public.arriendo_semirremolque a
    WHERE a.placa_semirremolque = p_placa

    UNION ALL

    SELECT 'liquidacion', l.fecha_liquidacion, to_jsonb(l)
    FROM public.liquidacion_semirremolque l
    JOIN public.manifiesto m ON m.id_manifiesto = l.id_manifiesto
    WHERE m.placa_semirremolque = p_placa

    ORDER BY 2 DESC NULLS LAST, 1;
$$;

-- FUNCIÓN fn_historial_tractocamion: consulta historial tractocamion.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_historial_tractocamion(p_placa text)
RETURNS TABLE (tipo text, fecha timestamptz, datos jsonb)
LANGUAGE sql
STABLE
AS $$
    SELECT 'manifiesto'::text,
           COALESCE(m.fecha_inicio, m.fecha_creacion),
           to_jsonb(m)
    FROM public.manifiesto m
    WHERE m.placa_tractocamion = p_placa

    UNION ALL

    SELECT 'arriendo',
           a.fecha_inicio::timestamp AT TIME ZONE 'America/Bogota',
           to_jsonb(a)
    FROM public.arriendo_tractocamion a
    WHERE a.placa_tractocamion = p_placa

    UNION ALL

    SELECT 'liquidacion', l.fecha_liquidacion, to_jsonb(l)
    FROM public.liquidacion_tractocamion l
    JOIN public.manifiesto m ON m.id_manifiesto = l.id_manifiesto
    WHERE m.placa_tractocamion = p_placa

    ORDER BY 2 DESC NULLS LAST, 1;
$$;

-- FUNCIÓN fn_total_arriendos_semirremolque: consulta total arriendos semirremolque.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_total_arriendos_semirremolque(p_placa text)
RETURNS TABLE (
    cantidad_arriendos bigint,
    total_pactado numeric,
    total_pagado numeric
)
LANGUAGE sql
STABLE
AS $$
    SELECT count(*),
           COALESCE(sum(a.valor_arriendo), 0),
           COALESCE(
               sum(a.valor_arriendo) FILTER (
                   WHERE a.estado_pago = 'pagado' AND a.fecha_pago IS NOT NULL
               ),
               0
           )
    FROM public.arriendo_semirremolque a
    WHERE a.placa_semirremolque = p_placa;
$$;

-- FUNCIÓN fn_total_arriendos_tractocamion: consulta total arriendos tractocamion.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_total_arriendos_tractocamion(p_placa text)
RETURNS TABLE (
    cantidad_arriendos bigint,
    total_pactado numeric,
    total_pagado numeric
)
LANGUAGE sql
STABLE
AS $$
    SELECT count(*),
           COALESCE(sum(a.valor_arriendo), 0),
           COALESCE(
               sum(a.valor_arriendo) FILTER (
                   WHERE a.estado_pago = 'pagado' AND a.fecha_pago IS NOT NULL
               ),
               0
           )
    FROM public.arriendo_tractocamion a
    WHERE a.placa_tractocamion = p_placa;
$$;

-- FUNCIÓN fn_pagos_semirremolque: consulta pagos semirremolque.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_pagos_semirremolque(p_placa text)
RETURNS TABLE (
    origen text,
    id_registro integer,
    fecha_pago timestamptz,
    valor numeric
)
LANGUAGE sql
STABLE
AS $$
    SELECT 'arriendo'::text,
           a.id_arriendo_semirremolque,
           a.fecha_pago,
           a.valor_arriendo
    FROM public.arriendo_semirremolque a
    WHERE a.placa_semirremolque = p_placa
      AND a.estado_pago = 'pagado'
      AND a.fecha_pago IS NOT NULL

    UNION ALL

    SELECT 'liquidacion',
           l.id_liquidacion_semirremolque,
           l.fecha_pago,
           l.valor_final
    FROM public.liquidacion_semirremolque l
    JOIN public.manifiesto m ON m.id_manifiesto = l.id_manifiesto
    WHERE m.placa_semirremolque = p_placa
      AND l.estado_pago = 'pagado'
      AND l.fecha_pago IS NOT NULL

    ORDER BY 3 DESC, 1, 2;
$$;

-- FUNCIÓN fn_pagos_tractocamion: consulta pagos tractocamion.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_pagos_tractocamion(p_placa text)
RETURNS TABLE (
    origen text,
    id_registro integer,
    fecha_pago timestamptz,
    valor numeric
)
LANGUAGE sql
STABLE
AS $$
    SELECT 'arriendo'::text,
           a.id_arriendo_tractocamion,
           a.fecha_pago,
           a.valor_arriendo
    FROM public.arriendo_tractocamion a
    WHERE a.placa_tractocamion = p_placa
      AND a.estado_pago = 'pagado'
      AND a.fecha_pago IS NOT NULL

    UNION ALL

    SELECT 'liquidacion',
           l.id_liquidacion_tractocamion,
           l.fecha_pago,
           l.valor_final
    FROM public.liquidacion_tractocamion l
    JOIN public.manifiesto m ON m.id_manifiesto = l.id_manifiesto
    WHERE m.placa_tractocamion = p_placa
      AND l.estado_pago = 'pagado'
      AND l.fecha_pago IS NOT NULL

    ORDER BY 3 DESC, 1, 2;
$$;

-- FUNCIÓN fn_ingresos_conductor: consulta ingresos conductor.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_ingresos_conductor(
    p_cedula text,
    p_desde date,
    p_hasta date
)
RETURNS TABLE (
    concepto text,
    id_registro integer,
    desde date,
    hasta date,
    valor numeric
)
LANGUAGE sql
STABLE
AS $$
    SELECT 'liquidacion_pagada'::text,
           l.id_liquidacion_conductor,
           (l.fecha_pago AT TIME ZONE 'America/Bogota')::date,
           (l.fecha_pago AT TIME ZONE 'America/Bogota')::date,
           l.valor_final
    FROM public.liquidacion_conductor l
    JOIN public.manifiesto m ON m.id_manifiesto = l.id_manifiesto
    WHERE m.cedula_conductor = p_cedula
      AND l.estado_pago = 'pagado'
      AND (l.fecha_pago AT TIME ZONE 'America/Bogota')::date
          BETWEEN p_desde AND p_hasta

    UNION ALL

    SELECT 'salario_base_contractual',
           s.id_salario,
           GREATEST(s.fecha_inicio_vigencia, p_desde),
           LEAST(COALESCE(s.fecha_fin_vigencia, p_hasta), p_hasta),
           s.valor_salario
    FROM public.salario_base s
    WHERE s.cedula_conductor = p_cedula
      AND p_desde <= p_hasta
      AND s.fecha_inicio_vigencia <= p_hasta
      AND (s.fecha_fin_vigencia IS NULL OR s.fecha_fin_vigencia >= p_desde)

    ORDER BY 3 DESC, 1, 2;
$$;

-- FUNCIÓN fn_ingresos_propietario: consulta ingresos propietario.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_ingresos_propietario(
    p_cedula text,
    p_desde date,
    p_hasta date
)
RETURNS TABLE (
    tipo_equipo text,
    placa text,
    origen text,
    id_registro integer,
    fecha_pago timestamptz,
    valor numeric
)
LANGUAGE sql
STABLE
AS $$
    SELECT 'tractocamion'::text,
           t.placa,
           p.origen,
           p.id_registro,
           p.fecha_pago,
           p.valor
    FROM public.tractocamion t
    CROSS JOIN LATERAL public.fn_pagos_tractocamion(t.placa) p
    WHERE t.cedula_propietario = p_cedula
      AND (p.fecha_pago AT TIME ZONE 'America/Bogota')::date
          BETWEEN p_desde AND p_hasta

    UNION ALL

    SELECT 'semirremolque',
           s.placa,
           p.origen,
           p.id_registro,
           p.fecha_pago,
           p.valor
    FROM public.semirremolque s
    CROSS JOIN LATERAL public.fn_pagos_semirremolque(s.placa) p
    WHERE s.cedula_propietario = p_cedula
      AND (p.fecha_pago AT TIME ZONE 'America/Bogota')::date
          BETWEEN p_desde AND p_hasta

    ORDER BY 5 DESC, 1, 2, 3, 4;
$$;

-- FUNCIÓN fn_manifiestos_conductor: consulta manifiestos conductor.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_manifiestos_conductor(p_cedula text)
RETURNS TABLE (
    mes date,
    estado text,
    cantidad_manifiestos bigint
)
LANGUAGE sql
STABLE
AS $$
    SELECT date_trunc(
               'month', m.fecha_creacion AT TIME ZONE 'America/Bogota'
           )::date,
           m.estado_manifiesto,
           count(*)
    FROM public.manifiesto m
    WHERE m.cedula_conductor = p_cedula
    GROUP BY 1, 2
    ORDER BY 1 DESC NULLS LAST, 2;
$$;

-- FUNCIÓN fn_utilizacion_equipos: consulta utilizacion equipos.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_utilizacion_equipos(
    p_desde date,
    p_hasta date
)
RETURNS TABLE (
    tipo_equipo text,
    placa text,
    cantidad_manifiestos bigint,
    horas_ocupacion numeric
)
LANGUAGE sql
STABLE
AS $$
    WITH periodo AS (
        SELECT p_desde::timestamp AT TIME ZONE 'America/Bogota' AS inicio,
               (p_hasta + 1)::timestamp AT TIME ZONE 'America/Bogota' AS fin
        WHERE p_desde <= p_hasta
    ),
    viajes AS (
        SELECT m.placa_tractocamion,
               m.placa_semirremolque,
               GREATEST(m.fecha_inicio, p.inicio) AS inicio,
               LEAST(COALESCE(m.fecha_finalizacion, CURRENT_TIMESTAMP), p.fin) AS fin
        FROM public.manifiesto m
        CROSS JOIN periodo p
        WHERE m.fecha_inicio IS NOT NULL
    ),
    equipos AS (
        SELECT 'tractocamion'::text AS tipo, placa_tractocamion AS placa, inicio, fin
        FROM viajes
        UNION ALL
        SELECT 'semirremolque', placa_semirremolque, inicio, fin
        FROM viajes
    ),
    ocupacion AS (
        SELECT e.tipo,
               e.placa,
               count(*) AS cantidad,
               range_agg(tstzrange(e.inicio, e.fin, '[)')) AS intervalos
        FROM equipos e
        WHERE e.inicio < e.fin
        GROUP BY e.tipo, e.placa
    )
    SELECT o.tipo,
           o.placa,
           o.cantidad,
           (
               SELECT sum(extract(epoch FROM (upper(r.tramo) - lower(r.tramo)))) / 3600
               FROM unnest(o.intervalos) AS r(tramo)
           )
    FROM ocupacion o
    ORDER BY o.tipo, o.placa;
$$;

-- FUNCIÓN fn_flujo_mensual: consulta flujo mensual.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_flujo_mensual(p_anio int, p_mes int)
RETURNS TABLE (
    entradas_estimadas numeric,
    salidas_pagadas numeric
)
LANGUAGE sql
STABLE
AS $$
    WITH mes AS (
        SELECT make_date(p_anio, p_mes, 1) AS inicio
    ),
    movimientos AS (
        SELECT 'entrada'::text AS tipo, p.fecha_pago, c.valor_total AS valor
        FROM public.pago_proveedor p
        JOIN public.cotizacion_solicitud c ON c.id_cotizacion = p.id_cotizacion
        WHERE p.estado_pago = 'realizado'

        UNION ALL

        SELECT 'salida', a.fecha_pago, a.valor_arriendo
        FROM public.arriendo_tractocamion a
        WHERE a.estado_pago = 'pagado'

        UNION ALL

        SELECT 'salida', a.fecha_pago, a.valor_arriendo
        FROM public.arriendo_semirremolque a
        WHERE a.estado_pago = 'pagado'

        UNION ALL

        SELECT 'salida', l.fecha_pago, l.valor_final
        FROM public.liquidacion_conductor l
        WHERE l.estado_pago = 'pagado'

        UNION ALL

        SELECT 'salida', l.fecha_pago, l.valor_final
        FROM public.liquidacion_tractocamion l
        WHERE l.estado_pago = 'pagado'

        UNION ALL

        SELECT 'salida', l.fecha_pago, l.valor_final
        FROM public.liquidacion_semirremolque l
        WHERE l.estado_pago = 'pagado'
    )
    SELECT COALESCE(sum(m.valor) FILTER (WHERE m.tipo = 'entrada'), 0),
           COALESCE(sum(m.valor) FILTER (WHERE m.tipo = 'salida'), 0)
    FROM movimientos m
    CROSS JOIN mes
    WHERE (m.fecha_pago AT TIME ZONE 'America/Bogota')::date >= mes.inicio
      AND (m.fecha_pago AT TIME ZONE 'America/Bogota')::date
          < (mes.inicio + interval '1 month')::date;
$$;

-- FUNCIÓN fn_cargas_por_tipo: consulta cargas por tipo.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_cargas_por_tipo(
    p_desde date,
    p_hasta date
)
RETURNS TABLE (
    id_tipo_carga integer,
    codigo_carga text,
    cantidad_solicitudes bigint,
    toneladas_cotizadas numeric,
    valor_cotizado numeric
)
LANGUAGE sql
STABLE
AS $$
    SELECT t.id_tipo_carga,
           t.codigo_carga,
           count(DISTINCT s.id_solicitud),
           COALESCE(sum(c.peso_cotizado_kg), 0) / 1000,
           COALESCE(sum(c.valor_total), 0)
    FROM public.solicitud s
    JOIN public.tipo_carga t ON t.id_tipo_carga = s.id_tipo_carga
    LEFT JOIN public.cotizacion_solicitud c ON c.id_solicitud = s.id_solicitud
    WHERE (s.fecha_creacion AT TIME ZONE 'America/Bogota')::date
          BETWEEN p_desde AND p_hasta
    GROUP BY t.id_tipo_carga, t.codigo_carga
    ORDER BY t.id_tipo_carga;
$$;

-- FUNCIÓN fn_rutas_mas_utilizadas: consulta rutas mas utilizadas.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_rutas_mas_utilizadas(p_limite int)
RETURNS TABLE (
    id_ruta integer,
    cantidad_manifiestos bigint
)
LANGUAGE sql
STABLE
AS $$
    SELECT m.id_ruta, count(*)
    FROM public.manifiesto m
    GROUP BY m.id_ruta
    ORDER BY count(*) DESC, m.id_ruta
    LIMIT GREATEST(p_limite, 0);
$$;

-- FUNCIÓN fn_liquidaciones_pendientes: consulta liquidaciones pendientes.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_liquidaciones_pendientes(p_tipo text)
RETURNS TABLE (
    tipo text,
    id_liquidacion integer,
    id_manifiesto integer,
    cedula_beneficiario text,
    fecha_liquidacion timestamptz,
    valor_pendiente numeric
)
LANGUAGE sql
STABLE
AS $$
    SELECT 'conductor'::text,
           l.id_liquidacion_conductor,
           l.id_manifiesto,
           m.cedula_conductor::text,
           l.fecha_liquidacion,
           l.valor_final
    FROM public.liquidacion_conductor l
    JOIN public.manifiesto m ON m.id_manifiesto = l.id_manifiesto
    WHERE p_tipo = 'conductor' AND l.estado_pago = 'pendiente'

    UNION ALL

    SELECT 'tractocamion',
           l.id_liquidacion_tractocamion,
           l.id_manifiesto,
           t.cedula_propietario::text,
           l.fecha_liquidacion,
           l.valor_final
    FROM public.liquidacion_tractocamion l
    JOIN public.manifiesto m ON m.id_manifiesto = l.id_manifiesto
    JOIN public.tractocamion t ON t.placa = m.placa_tractocamion
    WHERE p_tipo = 'tractocamion' AND l.estado_pago = 'pendiente'

    UNION ALL

    SELECT 'semirremolque',
           l.id_liquidacion_semirremolque,
           l.id_manifiesto,
           s.cedula_propietario::text,
           l.fecha_liquidacion,
           l.valor_final
    FROM public.liquidacion_semirremolque l
    JOIN public.manifiesto m ON m.id_manifiesto = l.id_manifiesto
    JOIN public.semirremolque s ON s.placa = m.placa_semirremolque
    WHERE p_tipo = 'semirremolque' AND l.estado_pago = 'pendiente'

    ORDER BY 5 NULLS LAST, 1, 2;
$$;

-- FUNCIÓN fn_historial_auditoria: consulta historial auditoria.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_historial_auditoria(
    p_tabla text,
    p_id text
)
RETURNS TABLE (
    id_auditoria integer,
    id_registro text,
    operacion text,
    fecha_operacion timestamptz,
    cedula_responsable varchar,
    datos_anteriores jsonb,
    datos_nuevos jsonb
)
LANGUAGE sql
STABLE
AS $$
    WITH historial AS (
        SELECT 'usuario'::text AS tabla, a.* FROM public.audit_usuario a
        UNION ALL
        SELECT 'telefono', a.* FROM public.audit_telefono a
        UNION ALL
        SELECT 'sudo', a.* FROM public.audit_sudo a
        UNION ALL
        SELECT 'analista', a.* FROM public.audit_analista a
        UNION ALL
        SELECT 'admin', a.* FROM public.audit_admin a
        UNION ALL
        SELECT 'gerente', a.* FROM public.audit_gerente a
        UNION ALL
        SELECT 'conductor', a.* FROM public.audit_conductor a
        UNION ALL
        SELECT 'propietario', a.* FROM public.audit_propietario a
        UNION ALL
        SELECT 'gestor_rutas', a.* FROM public.audit_gestor_rutas a
        UNION ALL
        SELECT 'proveedor', a.* FROM public.audit_proveedor a
        UNION ALL
        SELECT 'bodega', a.* FROM public.audit_bodega a
        UNION ALL
        SELECT 'cotizacion_solicitud', a.* FROM public.audit_cotizacion_solicitud a
        UNION ALL
        SELECT 'ruta', a.* FROM public.audit_ruta a
        UNION ALL
        SELECT 'tipo_carga', a.* FROM public.audit_tipo_carga a
        UNION ALL
        SELECT 'salario_base', a.* FROM public.audit_salario_base a
        UNION ALL
        SELECT 'tractocamion', a.* FROM public.audit_tractocamion a
        UNION ALL
        SELECT 'semirremolque', a.* FROM public.audit_semirremolque a
        UNION ALL
        SELECT 'arriendo_tractocamion', a.* FROM public.audit_arriendo_tractocamion a
        UNION ALL
        SELECT 'arriendo_semirremolque', a.* FROM public.audit_arriendo_semirremolque a
        UNION ALL
        SELECT 'manifiesto', a.* FROM public.audit_manifiesto a
        UNION ALL
        SELECT 'liquidacion_conductor', a.* FROM public.audit_liquidacion_conductor a
        UNION ALL
        SELECT 'liquidacion_tractocamion', a.* FROM public.audit_liquidacion_tractocamion a
        UNION ALL
        SELECT 'liquidacion_semirremolque', a.* FROM public.audit_liquidacion_semirremolque a
        UNION ALL
        SELECT 'multa',
               a.id_auditoria,
               a.id_multa::text,
               a.operacion,
               a.fecha_operacion,
               a.cedula_responsable,
               a.datos_anteriores,
               a.datos_nuevos
        FROM public.audit_multa a
    )
    SELECT h.id_auditoria,
           h.id_registro,
           h.operacion,
           h.fecha_operacion,
           h.cedula_responsable,
           h.datos_anteriores,
           h.datos_nuevos
    FROM historial h
    WHERE h.tabla = p_tabla AND h.id_registro = p_id
    ORDER BY h.fecha_operacion NULLS LAST, h.id_auditoria;
$$;

-- FUNCIÓN fn_solicitudes_bodega: consulta solicitudes bodega.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_solicitudes_bodega(p_id_bodega int)
RETURNS TABLE (
    id_solicitud integer,
    estado_solicitud text,
    id_cotizacion integer,
    estado_cotizacion text,
    id_pago_proveedor integer,
    estado_pago text
)
LANGUAGE sql
STABLE
AS $$
    SELECT s.id_solicitud,
           s.estado_solicitud,
           c.id_cotizacion,
           c.estado_cotizacion,
           p.id_pago_proveedor,
           p.estado_pago
    FROM public.solicitud s
    LEFT JOIN public.cotizacion_solicitud c ON c.id_solicitud = s.id_solicitud
    LEFT JOIN public.pago_proveedor p ON p.id_cotizacion = c.id_cotizacion
    WHERE s.id_bodega_origen = p_id_bodega
    ORDER BY s.id_solicitud, c.id_cotizacion;
$$;

-- FUNCIÓN fn_estadisticas_proveedor: consulta estadisticas proveedor.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_estadisticas_proveedor(p_nit text)
RETURNS TABLE (
    cantidad_solicitudes bigint,
    cantidad_cotizaciones bigint,
    cantidad_pagos bigint,
    cantidad_manifiestos bigint
)
LANGUAGE sql
STABLE
AS $$
    SELECT count(DISTINCT s.id_solicitud),
           count(DISTINCT c.id_cotizacion),
           count(DISTINCT p.id_pago_proveedor),
           count(DISTINCT m.id_manifiesto)
    FROM public.bodega b
    LEFT JOIN public.solicitud s ON s.id_bodega_origen = b.id_bodega
    LEFT JOIN public.cotizacion_solicitud c ON c.id_solicitud = s.id_solicitud
    LEFT JOIN public.pago_proveedor p
        ON p.id_cotizacion = c.id_cotizacion
       AND p.nit_proveedor = b.nit_proveedor
    LEFT JOIN public.manifiesto m ON m.id_pago_proveedor = p.id_pago_proveedor
    WHERE b.nit_proveedor = p_nit;
$$;


-- Maestro: API/sql/03_soporte_backend.sql
-- Complemento para el backend. Ejecutar como administrador después de los SQL
-- maestros del proyecto. No modifica las 53 tablas operativas/de auditoría.

-- Lecturas necesarias para validar asignaciones en Java sin ampliar escrituras.
GRANT SELECT ON public.pago_proveedor, public.bodega, public.proveedor,
                public.ruta, public.ruta_segmento TO admin;
GRANT SELECT ON public.ruta_segmento TO analista;

DROP POLICY IF EXISTS rls_backend_admin_pago_select ON public.pago_proveedor;
CREATE POLICY rls_backend_admin_pago_select ON public.pago_proveedor
FOR SELECT TO admin USING (true);
DROP POLICY IF EXISTS rls_backend_admin_bodega_select ON public.bodega;
CREATE POLICY rls_backend_admin_bodega_select ON public.bodega
FOR SELECT TO admin USING (true);
DROP POLICY IF EXISTS rls_backend_admin_ruta_select ON public.ruta;
CREATE POLICY rls_backend_admin_ruta_select ON public.ruta
FOR SELECT TO admin USING (true);
DROP POLICY IF EXISTS rls_backend_admin_segmento_select ON public.ruta_segmento;
CREATE POLICY rls_backend_admin_segmento_select ON public.ruta_segmento
FOR SELECT TO admin USING (true);
DROP POLICY IF EXISTS rls_backend_analista_segmento_select ON public.ruta_segmento;
CREATE POLICY rls_backend_analista_segmento_select ON public.ruta_segmento
FOR SELECT TO analista USING (true);

-- Proyección limitada para detectar ocupación entre administradores distintos.
-- El propietario de la vista debe ser la cuenta de instalación, nunca un LOGIN
-- operativo. La lógica de validación y las transacciones permanecen en Java.
CREATE OR REPLACE VIEW public.disponibilidad_manifiestos
WITH (security_barrier=true) AS
SELECT m.id_manifiesto, m.placa_tractocamion, m.placa_semirremolque,
       m.cedula_conductor, m.id_ruta, m.id_pago_proveedor,
       m.fecha_inicio, m.fecha_finalizacion, m.estado_manifiesto,
       c.id_cotizacion, s.id_solicitud, s.id_bodega_origen, s.id_tipo_carga,
       c.peso_cotizado_kg, s.peso_carga_kg, tc.requiere_refrigeracion
FROM public.manifiesto m
JOIN public.pago_proveedor p ON p.id_pago_proveedor=m.id_pago_proveedor
JOIN public.cotizacion_solicitud c ON c.id_cotizacion=p.id_cotizacion
JOIN public.solicitud s ON s.id_solicitud=c.id_solicitud
JOIN public.bodega b ON b.id_bodega=s.id_bodega_origen
JOIN public.tipo_carga tc ON tc.id_tipo_carga=s.id_tipo_carga
JOIN public.tractocamion t ON t.placa=m.placa_tractocamion
JOIN public.semirremolque r ON r.placa=m.placa_semirremolque
WHERE pg_has_role(session_user,'admin','member')
   OR pg_has_role(session_user,'gestor_rutas','member')
   OR (pg_has_role(session_user,'propietario','member')
       AND session_user::text IN (t.cedula_propietario,r.cedula_propietario))
   OR (pg_has_role(session_user,'gerente','member') AND b.cedula_gerente=session_user::text)
   OR (pg_has_role(session_user,'analista','member') AND c.cedula_analista=session_user::text);
REVOKE ALL ON public.disponibilidad_manifiestos FROM PUBLIC;
GRANT SELECT ON public.disponibilidad_manifiestos
TO admin, propietario, gestor_rutas, gerente, analista;

-- Registro técnico de idempotencia; no es una entidad comercial ni se publica
-- como CRUD. La reserva, el resultado y los datos se confirman juntos.
CREATE TABLE IF NOT EXISTS public.api_idempotencia (
    cedula text NOT NULL,
    clave uuid NOT NULL,
    huella text NOT NULL,
    respuesta text,
    fecha_creacion timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (cedula,clave)
);
ALTER TABLE public.api_idempotencia ENABLE ROW LEVEL SECURITY;
GRANT SELECT,INSERT ON public.api_idempotencia TO usuario,sudo;
GRANT UPDATE (respuesta) ON public.api_idempotencia TO usuario,sudo;
DROP POLICY IF EXISTS rls_idempotencia_propia ON public.api_idempotencia;
CREATE POLICY rls_idempotencia_propia ON public.api_idempotencia
TO usuario,sudo USING (cedula=session_user::text)
WITH CHECK (cedula=session_user::text);


-- Maestro: SQL/FUNCIONES ALMACENADAS/3. Procedimientos de negocio.sql
-- RF-01, RF-02 y RF-03. Instalar después de roles, RLS, auditoría y soporte backend.
-- Las reglas de manifiestos y liquidaciones continúan en Java/JdbcTemplate.

-- Permiso técnico limitado: no es un usuario de aplicación ni tiene miembros.
DO $$ BEGIN
 IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname='transporte_operador') THEN
  CREATE ROLE transporte_operador NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT NOBYPASSRLS;
 END IF;
 IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname='transporte_operador'
    AND (rolcanlogin OR rolsuper OR rolcreatedb OR rolcreaterole OR rolinherit OR rolbypassrls OR rolreplication))
 OR EXISTS (SELECT 1 FROM pg_auth_members WHERE roleid='transporte_operador'::regrole OR member='transporte_operador'::regrole) THEN
  RAISE EXCEPTION 'transporte_operador debe ser un rol tecnico aislado sin LOGIN ni miembros';
 END IF;
END $$;
GRANT USAGE ON SCHEMA public TO transporte_operador;
-- Catálogos geográficos de lectura para seleccionar destinos desde la aplicación.
GRANT SELECT ON public.municipio,public.departamento TO usuario,sudo;
-- PostgreSQL exige UPDATE para FOR SHARE; el rol técnico solo lo usa para bloquear.
GRANT UPDATE (activo) ON public.proveedor TO transporte_operador;
DROP POLICY IF EXISTS rls_operador_proveedor_update ON public.proveedor;
CREATE POLICY rls_operador_proveedor_update ON public.proveedor FOR UPDATE TO transporte_operador USING (true) WITH CHECK (true);
GRANT SELECT (cedula,activo) ON public.usuario TO transporte_operador;
GRANT SELECT ON public.analista, public.solicitud, public.cotizacion_solicitud,
 public.pago_proveedor, public.bodega, public.proveedor, public.tipo_carga, public.municipio TO transporte_operador;
GRANT INSERT ON public.cotizacion_solicitud,public.pago_proveedor TO transporte_operador;
GRANT UPDATE (estado_solicitud) ON public.solicitud TO transporte_operador;
GRANT UPDATE (estado_cotizacion) ON public.cotizacion_solicitud TO transporte_operador;
GRANT UPDATE (estado_pago,fecha_pago,nit_proveedor) ON public.pago_proveedor TO transporte_operador;
GRANT USAGE,SELECT ON SEQUENCE public.cotizacion_solicitud_id_cotizacion_seq,
 public.pago_proveedor_id_pago_proveedor_seq TO transporte_operador;
-- Las capacidades técnicas solo se alcanzan desde rutinas con identidad comprobada.
DO $$ DECLARE t text; BEGIN
 FOREACH t IN ARRAY ARRAY['usuario','analista','solicitud','cotizacion_solicitud','pago_proveedor','bodega','proveedor','tipo_carga','municipio'] LOOP
  EXECUTE format('DROP POLICY IF EXISTS rls_operador_select ON public.%I',t);
  EXECUTE format('CREATE POLICY rls_operador_select ON public.%I FOR SELECT TO transporte_operador USING (true)',t);
 END LOOP;
END $$;
DROP POLICY IF EXISTS rls_operador_solicitud_update ON public.solicitud;
CREATE POLICY rls_operador_solicitud_update ON public.solicitud FOR UPDATE TO transporte_operador USING (true) WITH CHECK (true);
DROP POLICY IF EXISTS rls_operador_cotizacion_insert ON public.cotizacion_solicitud;
CREATE POLICY rls_operador_cotizacion_insert ON public.cotizacion_solicitud FOR INSERT TO transporte_operador WITH CHECK (true);
DROP POLICY IF EXISTS rls_operador_cotizacion_update ON public.cotizacion_solicitud;
CREATE POLICY rls_operador_cotizacion_update ON public.cotizacion_solicitud FOR UPDATE TO transporte_operador USING (true) WITH CHECK (true);
DROP POLICY IF EXISTS rls_operador_pago_insert ON public.pago_proveedor;
CREATE POLICY rls_operador_pago_insert ON public.pago_proveedor FOR INSERT TO transporte_operador WITH CHECK (true);
DROP POLICY IF EXISTS rls_operador_pago_update ON public.pago_proveedor;
CREATE POLICY rls_operador_pago_update ON public.pago_proveedor FOR UPDATE TO transporte_operador USING (true) WITH CHECK (true);

-- Migración aditiva de estado para el cierre comercial de RF-03.
ALTER TABLE public.cotizacion_solicitud DROP CONSTRAINT IF EXISTS ck_cotizacion_solicitud_estado_cotizacion;
ALTER TABLE public.cotizacion_solicitud ADD CONSTRAINT ck_cotizacion_solicitud_estado_cotizacion
 CHECK (estado_cotizacion IS NULL OR lower(btrim(estado_cotizacion)) IN ('pendiente','emitida','aceptada','rechazada','vencida','cancelada','pagada'));

-- RN-07. BEFORE rechaza el INSERT o cambio de analista si su ficha está inactiva.
-- Subconsulta EXISTS: comprueba especialización y actividad en un único predicado.
-- El definer NOLOGIN únicamente permite leer esas fichas; no altera la operación.
CREATE OR REPLACE FUNCTION public.fn_validar_analista_activo()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public AS $$
BEGIN
 IF NOT EXISTS (SELECT 1 FROM public.analista a JOIN public.usuario u USING(cedula)
                WHERE a.cedula=NEW.cedula_analista AND u.activo IS TRUE) THEN
  RAISE EXCEPTION USING ERRCODE='P0001', MESSAGE='El analista no existe o esta inactivo';
 END IF;
 RETURN NEW;
END $$;
ALTER FUNCTION public.fn_validar_analista_activo() OWNER TO transporte_operador;
REVOKE ALL ON FUNCTION public.fn_validar_analista_activo() FROM PUBLIC;
DROP TRIGGER IF EXISTS trg_validar_analista_activo ON public.cotizacion_solicitud;
CREATE TRIGGER trg_validar_analista_activo BEFORE INSERT OR UPDATE OF cedula_analista
ON public.cotizacion_solicitud FOR EACH ROW EXECUTE FUNCTION public.fn_validar_analista_activo();

-- RF-01. Conserva los permisos y RLS del gerente (SECURITY INVOKER).
-- Valida datos de entrada y referencias visibles antes del INSERT.
-- INOUT entrega el identificador generado a JdbcTemplate sin buscar por contenido.
CREATE OR REPLACE PROCEDURE public.sp_registrar_solicitud(
 p_bodega integer,p_municipio integer,p_tipo_carga integer,p_peso numeric,
 p_descripcion text,p_recoleccion timestamptz,p_entrega timestamptz,INOUT p_id integer)
LANGUAGE plpgsql SECURITY INVOKER SET search_path=pg_catalog,public AS $$
BEGIN
 IF p_peso IS NULL OR p_peso<=0 THEN RAISE EXCEPTION 'El peso debe ser mayor que cero'; END IF;
 IF nullif(btrim(p_descripcion),'') IS NULL THEN RAISE EXCEPTION 'La mercancia requiere descripcion'; END IF;
 IF p_entrega<p_recoleccion THEN RAISE EXCEPTION 'La entrega no puede preceder a la recoleccion'; END IF;
 IF NOT EXISTS (SELECT 1 FROM public.bodega b JOIN public.proveedor p ON p.nit=b.nit_proveedor
   WHERE b.id_bodega=p_bodega AND b.activa IS TRUE AND p.activo IS TRUE) THEN
  RAISE EXCEPTION 'La bodega o su proveedor no estan activos o disponibles'; END IF;
 IF NOT EXISTS (SELECT 1 FROM public.tipo_carga WHERE id_tipo_carga=p_tipo_carga AND activo IS TRUE) THEN
  RAISE EXCEPTION 'El tipo de carga no esta activo o disponible'; END IF;
 IF NOT EXISTS (SELECT 1 FROM public.municipio WHERE id_municipio=p_municipio) THEN RAISE EXCEPTION 'El municipio no existe'; END IF;
 INSERT INTO public.solicitud(id_bodega_origen,id_municipio_destino,id_tipo_carga,peso_carga_kg,
 descripcion_mercancia,fecha_recoleccion_solicitada,fecha_entrega_estimada,fecha_creacion,estado_solicitud)
 VALUES(p_bodega,p_municipio,p_tipo_carga,p_peso,p_descripcion,p_recoleccion,p_entrega,CURRENT_TIMESTAMP,'pendiente') RETURNING id_solicitud INTO p_id;
END $$;
REVOKE ALL ON PROCEDURE public.sp_registrar_solicitud(integer,integer,integer,numeric,text,timestamptz,timestamptz,integer) FROM PUBLIC;
GRANT EXECUTE ON PROCEDURE public.sp_registrar_solicitud(integer,integer,integer,numeric,text,timestamptz,timestamptz,integer) TO gerente;

-- RF-02. La identidad procede de session_user, nunca de una cédula suplantada.
-- Bloquea la solicitud antes de crear la cotización y cambiarla a cotizada.
-- El AFTER de auditoría vigente registra la cotización en la misma transacción.
CREATE OR REPLACE PROCEDURE public.sp_crear_cotizacion(
 p_solicitud integer,p_analista text,p_tarifa numeric,p_distancia numeric,p_duracion numeric,INOUT p_id integer)
LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public AS $$
DECLARE v_peso numeric;v_estado text;v_tecnico boolean;
BEGIN
 SELECT rolsuper INTO v_tecnico FROM pg_catalog.pg_roles WHERE rolname=session_user;
 IF NOT v_tecnico AND (NOT pg_has_role(session_user,'analista','member') OR p_analista IS DISTINCT FROM session_user::text
   OR NOT EXISTS(SELECT 1 FROM public.usuario WHERE cedula=session_user::text AND activo IS TRUE)) THEN
  RAISE EXCEPTION USING ERRCODE='42501',MESSAGE='La cotizacion requiere un analista autenticado activo'; END IF;
 IF p_tarifa IS NULL OR p_tarifa<=0 OR p_distancia IS NULL OR p_distancia<=0 OR (p_duracion IS NOT NULL AND p_duracion<=0) THEN
  RAISE EXCEPTION 'Tarifa, distancia y duracion deben ser positivas'; END IF;
 SELECT estado_solicitud,peso_carga_kg INTO v_estado,v_peso FROM public.solicitud
 WHERE id_solicitud=p_solicitud FOR UPDATE;
 IF NOT FOUND THEN RAISE EXCEPTION USING ERRCODE='P0002',MESSAGE='La solicitud no existe'; END IF;
 IF coalesce(lower(v_estado),'')<>'pendiente' THEN RAISE EXCEPTION 'La solicitud no esta pendiente'; END IF;
 INSERT INTO public.cotizacion_solicitud(id_solicitud,cedula_analista,tarifa_kg_km,peso_cotizado_kg,
 distancia_estimada_km,duracion_estimada_horas,valor_total,fecha_cotizacion,estado_cotizacion)
 VALUES(p_solicitud,p_analista,p_tarifa,v_peso,p_distancia,p_duracion,p_tarifa*v_peso*p_distancia,CURRENT_TIMESTAMP,'pendiente')
 RETURNING id_cotizacion INTO p_id;
 UPDATE public.solicitud SET estado_solicitud='cotizada' WHERE id_solicitud=p_solicitud;
END $$;
ALTER PROCEDURE public.sp_crear_cotizacion(integer,text,numeric,numeric,numeric,integer) OWNER TO transporte_operador;
REVOKE ALL ON PROCEDURE public.sp_crear_cotizacion(integer,text,numeric,numeric,numeric,integer) FROM PUBLIC;
GRANT EXECUTE ON PROCEDURE public.sp_crear_cotizacion(integer,text,numeric,numeric,numeric,integer) TO analista;

-- RF-03 (principal). Orden de bloqueo: cotización, proveedor, pago existente.
-- El gerente solo confirma cotizaciones de su bodega; admin puede operar todas.
-- Primero guarda pago y después cambia cotización. Un fallo posterior revierte
-- ambos cambios y la auditoría; NO hay COMMIT dentro del procedimiento.
CREATE OR REPLACE PROCEDURE public.sp_confirmar_pago(p_cotizacion integer,p_proveedor text,INOUT p_id integer)
LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public AS $$
DECLARE v_estado text;v_proveedor text;v_gerente text;v_pagado text;v_tecnico boolean;
BEGIN
 SELECT rolsuper INTO v_tecnico FROM pg_catalog.pg_roles WHERE rolname=session_user;
 IF NOT v_tecnico AND (NOT (pg_has_role(session_user,'gerente','member') OR pg_has_role(session_user,'admin','member'))
   OR NOT EXISTS(SELECT 1 FROM public.usuario WHERE cedula=session_user::text AND activo IS TRUE)) THEN
  RAISE EXCEPTION USING ERRCODE='42501',MESSAGE='No tienes permiso para confirmar pagos'; END IF;
 SELECT c.estado_cotizacion,b.nit_proveedor,b.cedula_gerente INTO v_estado,v_proveedor,v_gerente
 FROM public.cotizacion_solicitud c JOIN public.solicitud s USING(id_solicitud)
 JOIN public.bodega b ON b.id_bodega=s.id_bodega_origen WHERE c.id_cotizacion=p_cotizacion FOR UPDATE OF c;
 -- No revelar la existencia de cotizaciones ajenas al gerente.
 IF NOT FOUND OR (NOT v_tecnico AND NOT pg_has_role(session_user,'admin','member') AND v_gerente<>session_user::text) THEN
  RAISE EXCEPTION USING ERRCODE='P0002',MESSAGE='La cotizacion no existe o no esta disponible para tu usuario'; END IF;
 IF lower(coalesce(v_estado,''))<>'aceptada' THEN RAISE EXCEPTION 'La cotizacion no esta aceptada o ya fue pagada'; END IF;
 IF p_proveedor IS NOT NULL AND p_proveedor<>v_proveedor THEN RAISE EXCEPTION 'El proveedor no corresponde a la cotizacion'; END IF;
 PERFORM 1 FROM public.proveedor WHERE nit=v_proveedor AND activo IS TRUE FOR SHARE;
 IF NOT FOUND THEN RAISE EXCEPTION 'El proveedor no esta activo'; END IF;
 SELECT id_pago_proveedor,estado_pago INTO p_id,v_pagado FROM public.pago_proveedor WHERE id_cotizacion=p_cotizacion FOR UPDATE;
 IF FOUND THEN
  IF lower(coalesce(v_pagado,''))='realizado' THEN RAISE EXCEPTION 'La cotizacion ya fue pagada'; END IF;
  UPDATE public.pago_proveedor SET estado_pago='realizado',fecha_pago=CURRENT_TIMESTAMP,nit_proveedor=v_proveedor WHERE id_pago_proveedor=p_id;
 ELSE
  INSERT INTO public.pago_proveedor(id_cotizacion,nit_proveedor,estado_pago,fecha_pago)
  VALUES(p_cotizacion,v_proveedor,'realizado',CURRENT_TIMESTAMP) RETURNING id_pago_proveedor INTO p_id;
 END IF;
 UPDATE public.cotizacion_solicitud SET estado_cotizacion='pagada' WHERE id_cotizacion=p_cotizacion;
END $$;
ALTER PROCEDURE public.sp_confirmar_pago(integer,text,integer) OWNER TO transporte_operador;
REVOKE ALL ON PROCEDURE public.sp_confirmar_pago(integer,text,integer) FROM PUBLIC;
GRANT EXECUTE ON PROCEDURE public.sp_confirmar_pago(integer,text,integer) TO gerente,admin;


-- Maestro: SQL/DDL/3. Indices de consulta.sql
-- Índices para consultas reales; ejecutar después del DDL.

-- Las cotizaciones se buscan por solicitud en el flujo comercial y las FK.
-- La PK de cotización no cubre esta columna de referencia.
CREATE INDEX IF NOT EXISTS ix_cotizacion_solicitud_id_solicitud ON public.cotizacion_solicitud(id_solicitud);
-- Las bandejas RLS del conductor y la detección de ocupación filtran por conductor.
-- Añadir fecha_inicio permite acotar intervalos de viajes del mismo conductor.
CREATE INDEX IF NOT EXISTS ix_manifiesto_conductor_inicio ON public.manifiesto(cedula_conductor,fecha_inicio);
-- Las políticas del propietario consultan sus equipos por cédula, no por placa.
CREATE INDEX IF NOT EXISTS ix_tractocamion_propietario ON public.tractocamion(cedula_propietario);


-- Habilitar cuentas de las fichas existentes; no sobrescribe contraseñas.
-- La clave 123 solo se asigna a los LOGIN sintéticos que antes no existían.
DO $cuentas$
DECLARE u record; grupo text; tabla text; especializado boolean;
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
    EXECUTE format('SELECT EXISTS(SELECT 1 FROM public.%I WHERE cedula=$1)',tabla) INTO especializado USING u.cedula;
    IF especializado THEN EXECUTE format('GRANT %I TO %I',grupo,u.cedula); END IF;
   END IF;
  END LOOP;
 END LOOP;
END $cuentas$;
COMMIT;
