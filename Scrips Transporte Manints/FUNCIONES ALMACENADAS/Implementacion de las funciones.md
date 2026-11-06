Estas son las funciones documentadas que tenemos que programar 
#### Funcion para ver los roles de un usuario 


```sql 
CREATE OR REPLACE FUNCTION fn_roles_usuario(p_cedula text)
RETURNS TABLE (rol text)
LANGUAGE sql
STABLE
AS $$
    SELECT r.rol
    FROM usuario u
    LEFT JOIN sudo s ON s.cedula = u.cedula
    LEFT JOIN admin a ON a.cedula = u.cedula
    LEFT JOIN analista an ON an.cedula = u.cedula
    LEFT JOIN gerente g ON g.cedula = u.cedula
    LEFT JOIN conductor c ON c.cedula = u.cedula
    LEFT JOIN propietario p ON p.cedula = u.cedula
    LEFT JOIN gestor_rutas gr ON gr.cedula = u.cedula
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
      AND r.cedula_rol IS NOT NULL;
$$;
```
#### Funcion historial semirremolque 

```sql 
CREATE OR REPLACE FUNCTION fn_historial_semirremolque(p_placa text,estado)
RETURNS SETOF manifiesto
LANGUAGE plpgsql
STABLE
AS $$
BEGIN
    RETURN QUERY
    SELECT *
    FROM manifiesto
    WHERE placa_semirremolque = p_placa;
END;
$$;
```
#### Funcion historial tractocamion
```sql
CREATE OR REPLACE FUNCTION fn_historial_tractocamion(p_placa text)
RETURNS SETOF manifiesto
LANGUAGE plpgsql
STABLE
AS $$
BEGIN
    RETURN QUERY
    SELECT *
    FROM manifiesto
    WHERE placa_tractocamion = p_placa;
END;
$$;
```
### Funcion historial liquidaciones 

### dto // llamar a la funcion con query en stringboot 