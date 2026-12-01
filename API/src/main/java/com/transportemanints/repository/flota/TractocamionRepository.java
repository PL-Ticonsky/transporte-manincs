package com.transportemanints.repository.flota;

import com.transportemanints.model.flota.Tractocamion;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class TractocamionRepository extends JdbcEntityRepository<Tractocamion> {
    private static final String SELECT = "SELECT placa, cedula_propietario, numero_licencia_transito, marca, modelo, anio_fabricacion, numero_ejes, cilindraje_cc, capacidad_combustible_gal, peso_vacio_kg, capacidad_arrastre_kg, capacidad_quinta_rueda_kg, diametro_quinta_rueda_pulg, altura_quinta_rueda_mm, estado_operativo, fecha_registro FROM tractocamion";
    private static final String WHERE = "placa = ?";
    private static final String ORDER = "placa";
    private static final RowMapper<Tractocamion> MAPPER = (rs, n) -> {
        Tractocamion row = new Tractocamion();
        row.setPlaca(rs.getString("placa"));
        row.setCedulaPropietario(rs.getString("cedula_propietario"));
        row.setNumeroLicenciaTransito(rs.getString("numero_licencia_transito"));
        row.setMarca(rs.getString("marca"));
        row.setModelo(rs.getString("modelo"));
        row.setAnioFabricacion(rs.getObject("anio_fabricacion", Integer.class));
        row.setNumeroEjes(rs.getObject("numero_ejes", Integer.class));
        row.setCilindrajeCc(rs.getObject("cilindraje_cc", Integer.class));
        row.setCapacidadCombustibleGal(rs.getBigDecimal("capacidad_combustible_gal"));
        row.setPesoVacioKg(rs.getBigDecimal("peso_vacio_kg"));
        row.setCapacidadArrastreKg(rs.getBigDecimal("capacidad_arrastre_kg"));
        row.setCapacidadQuintaRuedaKg(rs.getBigDecimal("capacidad_quinta_rueda_kg"));
        row.setDiametroQuintaRuedaPulg(rs.getBigDecimal("diametro_quinta_rueda_pulg"));
        row.setAlturaQuintaRuedaMm(rs.getBigDecimal("altura_quinta_rueda_mm"));
        row.setEstadoOperativo(rs.getString("estado_operativo"));
        row.setFechaRegistro(rs.getObject("fecha_registro", OffsetDateTime.class));
        return row;
    };

    public TractocamionRepository(JdbcTemplate jdbc) {
        super(jdbc, "tractocamion", "/tractocamiones", Tractocamion.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public Tractocamion save(Tractocamion row) {
        return jdbc.queryForObject("INSERT INTO tractocamion (placa, cedula_propietario, numero_licencia_transito, marca, modelo, anio_fabricacion, numero_ejes, cilindraje_cc, capacidad_combustible_gal, peso_vacio_kg, capacidad_arrastre_kg, capacidad_quinta_rueda_kg, diametro_quinta_rueda_pulg, altura_quinta_rueda_mm, estado_operativo, fecha_registro) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, COALESCE(?, CURRENT_TIMESTAMP)) RETURNING placa, cedula_propietario, numero_licencia_transito, marca, modelo, anio_fabricacion, numero_ejes, cilindraje_cc, capacidad_combustible_gal, peso_vacio_kg, capacidad_arrastre_kg, capacidad_quinta_rueda_kg, diametro_quinta_rueda_pulg, altura_quinta_rueda_mm, estado_operativo, fecha_registro", MAPPER, row.getPlaca(), row.getCedulaPropietario(), row.getNumeroLicenciaTransito(), row.getMarca(), row.getModelo(), row.getAnioFabricacion(), row.getNumeroEjes(), row.getCilindrajeCc(), row.getCapacidadCombustibleGal(), row.getPesoVacioKg(), row.getCapacidadArrastreKg(), row.getCapacidadQuintaRuedaKg(), row.getDiametroQuintaRuedaPulg(), row.getAlturaQuintaRuedaMm(), row.getEstadoOperativo(), row.getFechaRegistro());
    }

    @Override
    public java.util.Optional<Tractocamion> update(Tractocamion row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("cedula_propietario")) { columns.add("cedula_propietario = ?"); values.add(row.getCedulaPropietario()); }
        if (allowed.contains("numero_licencia_transito")) { columns.add("numero_licencia_transito = ?"); values.add(row.getNumeroLicenciaTransito()); }
        if (allowed.contains("marca")) { columns.add("marca = ?"); values.add(row.getMarca()); }
        if (allowed.contains("modelo")) { columns.add("modelo = ?"); values.add(row.getModelo()); }
        if (allowed.contains("anio_fabricacion")) { columns.add("anio_fabricacion = ?"); values.add(row.getAnioFabricacion()); }
        if (allowed.contains("numero_ejes")) { columns.add("numero_ejes = ?"); values.add(row.getNumeroEjes()); }
        if (allowed.contains("cilindraje_cc")) { columns.add("cilindraje_cc = ?"); values.add(row.getCilindrajeCc()); }
        if (allowed.contains("capacidad_combustible_gal")) { columns.add("capacidad_combustible_gal = ?"); values.add(row.getCapacidadCombustibleGal()); }
        if (allowed.contains("peso_vacio_kg")) { columns.add("peso_vacio_kg = ?"); values.add(row.getPesoVacioKg()); }
        if (allowed.contains("capacidad_arrastre_kg")) { columns.add("capacidad_arrastre_kg = ?"); values.add(row.getCapacidadArrastreKg()); }
        if (allowed.contains("capacidad_quinta_rueda_kg")) { columns.add("capacidad_quinta_rueda_kg = ?"); values.add(row.getCapacidadQuintaRuedaKg()); }
        if (allowed.contains("diametro_quinta_rueda_pulg")) { columns.add("diametro_quinta_rueda_pulg = ?"); values.add(row.getDiametroQuintaRuedaPulg()); }
        if (allowed.contains("altura_quinta_rueda_mm")) { columns.add("altura_quinta_rueda_mm = ?"); values.add(row.getAlturaQuintaRuedaMm()); }
        if (allowed.contains("estado_operativo")) { columns.add("estado_operativo = ?"); values.add(row.getEstadoOperativo()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE tractocamion SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING placa, cedula_propietario, numero_licencia_transito, marca, modelo, anio_fabricacion, numero_ejes, cilindraje_cc, capacidad_combustible_gal, peso_vacio_kg, capacidad_arrastre_kg, capacidad_quinta_rueda_kg, diametro_quinta_rueda_pulg, altura_quinta_rueda_mm, estado_operativo, fecha_registro", MAPPER, values.toArray()).stream().findFirst();
    }
}
