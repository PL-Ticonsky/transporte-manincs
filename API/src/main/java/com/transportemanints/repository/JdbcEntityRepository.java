package com.transportemanints.repository;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.dao.EmptyResultDataAccessException;
import java.util.*;

/** SQL identifiers come exclusively from the fixed repository definitions. */
public abstract class JdbcEntityRepository<T> {
    protected final JdbcTemplate jdbc;
    private final String table, route, select, where, order;
    private final Class<T> type;
    private final RowMapper<T> mapper;
    private final boolean readOnly;
    protected JdbcEntityRepository(JdbcTemplate jdbc, String table, String route, Class<T> type,
                                   String select, String where, String order, RowMapper<T> mapper, boolean readOnly) {
        this.jdbc=jdbc; this.table=table; this.route=route; this.type=type;
        this.select=select; this.where=where; this.order=order; this.mapper=mapper; this.readOnly=readOnly;
    }
    public String table() { return table; }
    public String route() { return route; }
    public Class<T> type() { return type; }
    public boolean readOnly() { return readOnly; }
    public Set<String> keyColumns() { return new HashSet<>(Arrays.asList(order.split(", "))); }
    public Set<String> updateColumns() {
        return new HashSet<>(jdbc.queryForList("SELECT attname FROM pg_catalog.pg_attribute WHERE attrelid=to_regclass(?) AND attnum>0 AND NOT attisdropped AND has_column_privilege(current_user,attrelid,attnum,'UPDATE')",String.class,"public."+table));
    }
    public List<T> findAll() { return findAll(100,0); }
    public List<T> findAll(int limit, int offset) {
        if(limit<1 || limit>500 || offset<0) throw new IllegalArgumentException("El límite debe estar entre 1 y 500 y el desplazamiento no puede ser negativo");
        return jdbc.query(select+" ORDER BY "+order+" LIMIT ? OFFSET ?",mapper,limit,offset);
    }
    public Optional<T> findById(Object... ids) {
        return jdbc.query(select+" WHERE "+where,mapper,ids).stream().findFirst();
    }
    public Optional<T> lockById(Object... ids) {
        return jdbc.query(select+" WHERE "+where+" FOR UPDATE",mapper,ids).stream().findFirst();
    }
    public T save(T row) { throw new UnsupportedOperationException("Historial de solo lectura"); }
    public Optional<T> update(T row,Object... ids) { throw new UnsupportedOperationException("Historial de solo lectura"); }
    public boolean delete(Object... ids) {
        if(readOnly) throw new UnsupportedOperationException("Historial de solo lectura");
        return jdbc.update("DELETE FROM "+table+" WHERE "+where,ids)>0;
    }
    protected static Object[] parameters(Object[] values,Object[] ids) {
        Object[] result=Arrays.copyOf(values,values.length+ids.length);
        System.arraycopy(ids,0,result,values.length,ids.length);
        return result;
    }
}
