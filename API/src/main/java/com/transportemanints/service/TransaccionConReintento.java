package com.transportemanints.service;
import org.springframework.stereotype.Component;
import org.springframework.dao.DataAccessException;
import java.sql.SQLException;
import java.util.concurrent.ThreadLocalRandom;
import java.util.function.Supplier;

/** Deliberately outside the transactional proxy: each attempt starts a new transaction. */
@Component
public class TransaccionConReintento {
    private final OperacionTransaccional transaccion;
    public TransaccionConReintento(OperacionTransaccional transaccion) { this.transaccion=transaccion; }
    public <T> T ejecutar(Supplier<T> operation) {
        for(int attempt=1;;attempt++) {
            try { return transaccion.ejecutar(operation); }
            catch(RuntimeException e) {
                String state=sqlState(e);
                if(attempt==3 || !("40001".equals(state)||"40P01".equals(state))) throw e;
                try { Thread.sleep(ThreadLocalRandom.current().nextInt(10,31)*attempt); }
                catch(InterruptedException interrupted) { Thread.currentThread().interrupt();throw new IllegalStateException("Operación interrumpida",interrupted); }
            }
        }
    }
    public static String sqlState(Throwable e) {
        for(Throwable cause=e;cause!=null;cause=cause.getCause())if(cause instanceof SQLException sql)return sql.getSQLState();
        return null;
    }
}
