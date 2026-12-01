package com.transportemanints.repository;
import org.springframework.stereotype.Repository;
import org.springframework.jdbc.core.JdbcTemplate;
import java.util.*;

@Repository
public class CatalogoRepository {
    private final JdbcTemplate jdbc;
    public CatalogoRepository(JdbcTemplate jdbc) { this.jdbc=jdbc; }
    public Map<String,Object> permisos(String table) {
        return jdbc.queryForMap("SELECT has_table_privilege(current_user,?,'SELECT') AS consultar,has_table_privilege(current_user,?,'INSERT') AS crear,has_any_column_privilege(current_user,?,'UPDATE') AS actualizar,has_table_privilege(current_user,?,'DELETE') AS eliminar",table,table,table,table);
    }
    public List<String> columnasActualizables(String table) {
        return jdbc.queryForList("SELECT attname FROM pg_catalog.pg_attribute WHERE attrelid=to_regclass(?) AND attnum>0 AND NOT attisdropped AND has_column_privilege(current_user,attrelid,attnum,'UPDATE')",String.class,table);
    }
}
