```sql
CREATE OR REPLACE FUNCTION fn_auditar_cambio()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_tabla_auditoria TEXT;
    v_columna_id TEXT;
    v_id_registro TEXT;
    v_cedula_responsable TEXT;
    v_datos_anteriores JSONB;
    v_datos_nuevos JSONB;
BEGIN

    -- 1. Identificar la tabla de auditoría
    v_tabla_auditoria := 'audit_' || TG_TABLE_NAME;

    -- 2. Obtener el nombre de la clave primaria
    IF TG_NARGS <> 1 THEN
        RAISE EXCEPTION
            'El trigger de auditoría requiere el nombre de la clave primaria';
    END IF;

    -- Se obtiene del argumento del trigger
    v_columna_id := TG_ARGV[0];

    -- 3. Obtener la identidad autenticada
    -- Función pendiente de implementar con el mecanismo
    -- de autenticación validada definido para el proyecto.
    v_cedula_responsable := fn_cedula_sesion_validada();

    IF v_cedula_responsable IS NULL THEN
        RAISE EXCEPTION
            'No se pudo identificar al responsable de la operación';
    END IF;

    -- 4. Identificar el tipo de operación
    IF TG_OP = 'INSERT' THEN

        v_id_registro := to_jsonb(NEW) ->> v_columna_id;

        v_datos_anteriores := NULL;
        v_datos_nuevos := to_jsonb(NEW) - 'password_hash';

    ELSIF TG_OP = 'UPDATE' THEN

        v_id_registro := to_jsonb(NEW) ->> v_columna_id;

        v_datos_anteriores := to_jsonb(OLD) - 'password_hash';
        v_datos_nuevos := to_jsonb(NEW) - 'password_hash';

    ELSIF TG_OP = 'DELETE' THEN

        v_id_registro := to_jsonb(OLD) ->> v_columna_id;

        v_datos_anteriores := to_jsonb(OLD) - 'password_hash';
        v_datos_nuevos := NULL;

    END IF;

    -- 5. Caso particular de audit_multa
    IF TG_TABLE_NAME = 'multa' THEN

        EXECUTE format(
            'INSERT INTO %I.%I (
                id_multa,
                operacion,
                fecha_operacion,
                cedula_responsable,
                datos_anteriores,
                datos_nuevos
            )
            VALUES ($1, $2, $3, $4, $5, $6)',
            TG_TABLE_SCHEMA,
            v_tabla_auditoria
        )
        USING
            v_id_registro::INTEGER,
            TG_OP,
            CURRENT_TIMESTAMP,
            v_cedula_responsable,
            v_datos_anteriores,
            v_datos_nuevos;

    ELSE

        -- 6. Caso general de las demás tablas
        EXECUTE format(
            'INSERT INTO %I.%I (
                id_registro,
                operacion,
                fecha_operacion,
                cedula_responsable,
                datos_anteriores,
                datos_nuevos
            )
            VALUES ($1, $2, $3, $4, $5, $6)',
            TG_TABLE_SCHEMA,
            v_tabla_auditoria
        )
        USING
            v_id_registro,
            TG_OP,
            CURRENT_TIMESTAMP,
            v_cedula_responsable,
            v_datos_anteriores,
            v_datos_nuevos;

    END IF;

    -- 7. Finalizar ejecución
    RETURN NULL;

END;
$$;
```