package com.transportemanints.repository.flota;

import com.transportemanints.model.flota.Semirremolque;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class SemirremolqueRepository extends JdbcEntityRepository<Semirremolque> {
    private static final String SELECT = "SELECT placa, cedula_propietario, numero_licencia_transito, marca, modelo, anio_fabricacion, numero_ejes, peso_vacio_kg, capacidad_carga_kg, tipo_semirremolque, refrigerado, diametro_perno_rey_pulg, altura_acoplamiento_mm, estado_operativo, fecha_registro FROM semirremolque";
    private static final String WHERE = "placa = ?";
    private static final String ORDER = "placa";
    private static final RowMapper<Semirremolque> MAPPER = (rs, n) -> {
        Semirremolque row = new Semirremolque();
        row.setPlaca(rs.getString("placa"));
        row.setCedulaPropietario(rs.getString("cedula_propietario"));
        row.setNumeroLicenciaTransito(rs.getString("numero_licencia_transito"));
        row.setMarca(rs.getString("marca"));
        row.setModelo(rs.getString("modelo"));
        row.setAnioFabricacion(rs.getObject("anio_fabricacion", Integer.class));
        row.setNumeroEjes(rs.getObject("numero_ejes", Integer.class));
        row.setPesoVacioKg(rs.getBigDecimal("peso_vacio_kg"));
        row.setCapacidadCargaKg(rs.getBigDecimal("capacidad_carga_kg"));
        row.setTipoSemirremolque(rs.getString("tipo_semirremolque"));
        row.setRefrigerado(rs.getObject("refrigerado", Boolean.class));
        row.setDiametroPernoReyPulg(rs.getBigDecimal("diametro_perno_rey_pulg"));
        row.setAlturaAcoplamientoMm(rs.getBigDecimal("altura_acoplamiento_mm"));
        row.setEstadoOperativo(rs.getString("estado_operativo"));
        row.setFechaRegistro(rs.getObject("fecha_registro", OffsetDateTime.class));
        return row;
    };

    public SemirremolqueRepository(JdbcTemplate jdbc) {
        super(jdbc, "semirremolque", "/semirremolques", Semirremolque.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public Semirremolque save(Semirremolque row) {
        return jdbc.queryForObject("INSERT INTO semirremolque (placa, cedula_propietario, numero_licencia_transito, marca, modelo, anio_fabricacion, numero_ejes, peso_vacio_kg, capacidad_carga_kg, tipo_semirremolque, refrigerado, diametro_perno_rey_pulg, altura_acoplamiento_mm, estado_operativo, fecha_registro) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, COALESCE(?, CURRENT_TIMESTAMP)) RETURNING placa, cedula_propietario, numero_licencia_transito, marca, modelo, anio_fabricacion, numero_ejes, peso_vacio_kg, capacidad_carga_kg, tipo_semirremolque, refrigerado, diametro_perno_rey_pulg, altura_acoplamiento_mm, estado_operativo, fecha_registro", MAPPER, row.getPlaca(), row.getCedulaPropietario(), row.getNumeroLicenciaTransito(), row.getMarca(), row.getModelo(), row.getAnioFabricacion(), row.getNumeroEjes(), row.getPesoVacioKg(), row.getCapacidadCargaKg(), row.getTipoSemirremolque(), row.getRefrigerado(), row.getDiametroPernoReyPulg(), row.getAlturaAcoplamientoMm(), row.getEstadoOperativo(), row.getFechaRegistro());
    }

    @Override
    public java.util.Optional<Semirremolque> update(Semirremolque row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("cedula_propietario")) { columns.add("cedula_propietario = ?"); values.add(row.getCedulaPropietario()); }
        if (allowed.contains("numero_licencia_transito")) { columns.add("numero_licencia_transito = ?"); values.add(row.getNumeroLicenciaTransito()); }
        if (allowed.contains("marca")) { columns.add("marca = ?"); values.add(row.getMarca()); }
        if (allowed.contains("modelo")) { columns.add("modelo = ?"); values.add(row.getModelo()); }
        if (allowed.contains("anio_fabricacion")) { columns.add("anio_fabricacion = ?"); values.add(row.getAnioFabricacion()); }
        if (allowed.contains("numero_ejes")) { columns.add("numero_ejes = ?"); values.add(row.getNumeroEjes()); }
        if (allowed.contains("peso_vacio_kg")) { columns.add("peso_vacio_kg = ?"); values.add(row.getPesoVacioKg()); }
        if (allowed.contains("capacidad_carga_kg")) { columns.add("capacidad_carga_kg = ?"); values.add(row.getCapacidadCargaKg()); }
        if (allowed.contains("tipo_semirremolque")) { columns.add("tipo_semirremolque = ?"); values.add(row.getTipoSemirremolque()); }
        if (allowed.contains("refrigerado")) { columns.add("refrigerado = ?"); values.add(row.getRefrigerado()); }
        if (allowed.contains("diametro_perno_rey_pulg")) { columns.add("diametro_perno_rey_pulg = ?"); values.add(row.getDiametroPernoReyPulg()); }
        if (allowed.contains("altura_acoplamiento_mm")) { columns.add("altura_acoplamiento_mm = ?"); values.add(row.getAlturaAcoplamientoMm()); }
        if (allowed.contains("estado_operativo")) { columns.add("estado_operativo = ?"); values.add(row.getEstadoOperativo()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE semirremolque SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING placa, cedula_propietario, numero_licencia_transito, marca, modelo, anio_fabricacion, numero_ejes, peso_vacio_kg, capacidad_carga_kg, tipo_semirremolque, refrigerado, diametro_perno_rey_pulg, altura_acoplamiento_mm, estado_operativo, fecha_registro", MAPPER, values.toArray()).stream().findFirst();
    }
}
