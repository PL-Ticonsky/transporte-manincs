package com.transportemanints.model.finanzas;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.OffsetDateTime;

/** Fila de la tabla salario_base. */
public class SalarioBase {

    private Integer idSalario;
    private String cedulaConductor;
    private BigDecimal valorSalario;
    private LocalDate fechaInicioVigencia;
    private LocalDate fechaFinVigencia;
    private OffsetDateTime fechaRegistro;

    public SalarioBase() { }

    public Integer getIdSalario() { return idSalario; }
    public void setIdSalario(Integer idSalario) { this.idSalario = idSalario; }

    public String getCedulaConductor() { return cedulaConductor; }
    public void setCedulaConductor(String cedulaConductor) { this.cedulaConductor = cedulaConductor; }

    public BigDecimal getValorSalario() { return valorSalario; }
    public void setValorSalario(BigDecimal valorSalario) { this.valorSalario = valorSalario; }

    public LocalDate getFechaInicioVigencia() { return fechaInicioVigencia; }
    public void setFechaInicioVigencia(LocalDate fechaInicioVigencia) { this.fechaInicioVigencia = fechaInicioVigencia; }

    public LocalDate getFechaFinVigencia() { return fechaFinVigencia; }
    public void setFechaFinVigencia(LocalDate fechaFinVigencia) { this.fechaFinVigencia = fechaFinVigencia; }

    public OffsetDateTime getFechaRegistro() { return fechaRegistro; }
    public void setFechaRegistro(OffsetDateTime fechaRegistro) { this.fechaRegistro = fechaRegistro; }

}
