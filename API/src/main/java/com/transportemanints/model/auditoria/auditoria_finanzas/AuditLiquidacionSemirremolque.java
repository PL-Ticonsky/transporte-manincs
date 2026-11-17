package com.transportemanints.model.auditoria.auditoria_finanzas;

import java.time.OffsetDateTime;

/** Fila de la tabla audit_liquidacion_semirremolque. */
public class AuditLiquidacionSemirremolque {

    private Integer idAuditoria;
    private String idRegistro;
    private String operacion;
    private OffsetDateTime fechaOperacion;
    private String cedulaResponsable;
    private String datosAnteriores; // jsonb serializado como texto
    private String datosNuevos; // jsonb serializado como texto

    public AuditLiquidacionSemirremolque() { }

    public Integer getIdAuditoria() { return idAuditoria; }
    public void setIdAuditoria(Integer idAuditoria) { this.idAuditoria = idAuditoria; }

    public String getIdRegistro() { return idRegistro; }
    public void setIdRegistro(String idRegistro) { this.idRegistro = idRegistro; }

    public String getOperacion() { return operacion; }
    public void setOperacion(String operacion) { this.operacion = operacion; }

    public OffsetDateTime getFechaOperacion() { return fechaOperacion; }
    public void setFechaOperacion(OffsetDateTime fechaOperacion) { this.fechaOperacion = fechaOperacion; }

    public String getCedulaResponsable() { return cedulaResponsable; }
    public void setCedulaResponsable(String cedulaResponsable) { this.cedulaResponsable = cedulaResponsable; }

    public String getDatosAnteriores() { return datosAnteriores; }
    public void setDatosAnteriores(String datosAnteriores) { this.datosAnteriores = datosAnteriores; }

    public String getDatosNuevos() { return datosNuevos; }
    public void setDatosNuevos(String datosNuevos) { this.datosNuevos = datosNuevos; }

}
