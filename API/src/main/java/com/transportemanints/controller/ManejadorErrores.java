package com.transportemanints.controller;
import com.transportemanints.service.*;
import org.springframework.dao.DataAccessException;
import org.springframework.http.ResponseEntity;
import org.springframework.http.converter.HttpMessageNotReadableException;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.method.annotation.MethodArgumentTypeMismatchException;
import java.util.Map;

@RestControllerAdvice
public class ManejadorErrores {
    private static final org.slf4j.Logger LOG=org.slf4j.LoggerFactory.getLogger(ManejadorErrores.class);
    private ResponseEntity<Map<String,String>> error(int status,String code,String message) { return ResponseEntity.status(status).body(Map.of("codigo",code,"error",message)); }
    @ExceptionHandler(ProblemaNegocio.class)
    public ResponseEntity<Map<String,String>> negocio(ProblemaNegocio e) { return error(e.status(),e.codigo(),e.getMessage()); }
    @ExceptionHandler(ReglaNegocioException.class)
    public ResponseEntity<Map<String,String>> regla(ReglaNegocioException e) { return error(400,"REGLA_NEGOCIO",e.getMessage()); }
    @ExceptionHandler({IllegalArgumentException.class,HttpMessageNotReadableException.class,MethodArgumentTypeMismatchException.class})
    public ResponseEntity<Map<String,String>> entrada(Exception e) { return error(400,"ENTRADA_INVALIDA","Revisa los campos y sus tipos de datos"); }
    @ExceptionHandler({DataAccessException.class,org.springframework.transaction.TransactionException.class})
    public ResponseEntity<Map<String,String>> sql(RuntimeException e) {
        String state=TransaccionConReintento.sqlState(e);
        if(state==null)state="";
        return switch(state) {
            case "22003","22007","22008","22P02" -> error(400,"ENTRADA_INVALIDA","Revisa los valores y formatos enviados");
            case "P0001" -> error(400,"REGLA_NEGOCIO",mensajeRutina(e));
            case "P0002" -> error(404,"NO_ENCONTRADO",mensajeRutina(e));
            case "42501" -> error(403,"SIN_PERMISO","Tu usuario no tiene permiso para esta operación");
            case "23505" -> error(409,"DUPLICADO","Ya existe un registro con esa identificación o referencia");
            case "23503" -> error(409,"REFERENCIA_INVALIDA","Hay registros relacionados que faltan o impiden esta operación");
            case "23514","23502" -> error(409,"INTEGRIDAD","Los datos incumplen una regla de valores, fechas, estados o cálculos");
            case "40001","40P01","55P03" -> error(409,"CONCURRENCIA","Otro usuario modificó estos datos; vuelve a consultar e intenta de nuevo");
            default -> { LOG.error("Fallo de base de datos; SQLSTATE={}",state,e);yield error(500,"ERROR_INTERNO","No fue posible completar la operación"); }
        };
    }
    // Solo se divulga el mensaje principal de SQLSTATE de negocio controlados;
    // nunca el contexto PL/pgSQL, la sentencia, credenciales o stack trace.
    private String mensajeRutina(Throwable e) {
        for(Throwable t=e;t!=null;t=t.getCause())if(t instanceof java.sql.SQLException sql &&
            ("P0001".equals(sql.getSQLState())||"P0002".equals(sql.getSQLState()))) {
            String message=sql.getMessage().split("\\n",2)[0].replaceFirst("^ERROR: *", "");
            return message.length()>500?message.substring(0,500):message;
        }
        return "No fue posible completar la operación";
    }
}
