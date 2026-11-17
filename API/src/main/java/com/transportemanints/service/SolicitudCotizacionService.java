package com.transportemanints.service;

import com.transportemanints.model.comercial.CotizacionSolicitud;
import com.transportemanints.model.comercial.RegistroSolicitudCotizacion;
import com.transportemanints.model.comercial.Solicitud;
import com.transportemanints.model.comercial.SolicitudCotizacionCreada;
import com.transportemanints.repository.comercial.CotizacionSolicitudRepository;
import com.transportemanints.repository.comercial.SolicitudRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;

@Service
public class SolicitudCotizacionService {

    private final SolicitudRepository solicitudes;
    private final CotizacionSolicitudRepository cotizaciones;

    public SolicitudCotizacionService(SolicitudRepository solicitudes,
                                     CotizacionSolicitudRepository cotizaciones) {
        this.solicitudes = solicitudes;
        this.cotizaciones = cotizaciones;
    }

    @Transactional
    public SolicitudCotizacionCreada registrar(RegistroSolicitudCotizacion request) {
        if (request == null || request.solicitud() == null || request.cotizacion() == null) {
            throw new ReglaNegocioException("Se requieren la solicitud y la cotización");
        }

        Solicitud solicitud = request.solicitud();
        CotizacionSolicitud cotizacion = request.cotizacion();
        if (solicitud.getIdBodegaOrigen() == null
                || solicitud.getIdMunicipioDestino() == null
                || solicitud.getIdTipoCarga() == null) {
            throw new ReglaNegocioException("Faltan la bodega, el municipio o el tipo de carga");
        }
        if (solicitud.getPesoCargaKg() == null
                || solicitud.getPesoCargaKg().signum() <= 0) {
            throw new ReglaNegocioException("El peso de la carga debe ser mayor que cero");
        }
        if (cotizacion.getCedulaAnalista() == null
                || cotizacion.getCedulaAnalista().isBlank()) {
            throw new ReglaNegocioException("La cotización requiere la cédula del analista");
        }
        if (cotizacion.getTarifaKgKm() == null
                || cotizacion.getTarifaKgKm().signum() <= 0
                || cotizacion.getDistanciaEstimadaKm() == null
                || cotizacion.getDistanciaEstimadaKm().signum() <= 0) {
            throw new ReglaNegocioException("La tarifa y la distancia deben ser mayores que cero");
        }

        Solicitud creada = solicitudes.save(solicitud);
        cotizacion.setIdSolicitud(creada.getIdSolicitud());
        cotizacion.setPesoCotizadoKg(creada.getPesoCargaKg());
        BigDecimal total = cotizacion.getTarifaKgKm()
                .multiply(cotizacion.getDistanciaEstimadaKm())
                .multiply(cotizacion.getPesoCotizadoKg());
        cotizacion.setValorTotal(total);
        CotizacionSolicitud emitida = cotizaciones.save(cotizacion);
        return new SolicitudCotizacionCreada(creada, emitida);
    }
}
