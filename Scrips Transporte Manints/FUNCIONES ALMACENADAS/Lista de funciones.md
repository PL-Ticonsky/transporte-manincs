# Funciones de la base de datos

| N.º | Función                            | Parámetros                                  | Resultado esperado                                                     | Estado |
| --- | ---------------------------------- | ------------------------------------------- | ---------------------------------------------------------------------- | ------ |
| 1   | `fn_roles_usuario`                 | `p_cedula text`                             | Roles vigentes de una persona.                                         | check  |
| 2   | `fn_historial_semirremolque`       | `p_placa text`                              | Historial de manifiestos, arriendos y liquidaciones asociadas.         | check  |
| 3   | `fn_historial_tractocamion`        | `p_placa text`                              | Historial de manifiestos, arriendos y liquidaciones asociadas.         | check  |
| 4   | `fn_total_arriendos_semirremolque` | `p_placa text`                              | Número de arriendos, total pactado y total pagado.                     |        |
| 5   | `fn_total_arriendos_tractocamion`  | `p_placa text`                              | Número de arriendos, total pactado y total pagado.                     |        |
| 6   | `fn_pagos_semirremolque`           | `p_placa text`                              | Pagos de arriendos y liquidaciones, separados por origen.              |        |
| 7   | `fn_pagos_tractocamion`            | `p_placa text`                              | Pagos de arriendos y liquidaciones, separados por origen.              |        |
| 8   | `fn_ingresos_conductor`            | `p_cedula text, p_desde date, p_hasta date` | Liquidaciones pagadas y salario contractual por vigencia, desglosados. |        |
| 9   | `fn_ingresos_propietario`          | `p_cedula text, p_desde date, p_hasta date` | Liquidaciones y arriendos pagados a su favor, evitando duplicados.     |        |
| 10  | `fn_manifiestos_conductor`         | `p_cedula text`                             | Cantidad de manifiestos por estado y período.                          |        |
| 11  | `fn_utilizacion_equipos`           | `p_desde date, p_hasta date`                | Manifiestos y ocupación estimada por tractocamión y semirremolque.     |        |
| 12  | `fn_flujo_mensual`                 | `p_anio int, p_mes int`                     | Entradas y salidas pagadas.                                            |        |
| 13  | `fn_cargas_por_tipo`               | `p_desde date, p_hasta date`                | Solicitudes, toneladas cotizadas y valor por tipo de carga.            |        |
| 14  | `fn_rutas_mas_utilizadas`          | `p_limite int`                              | Frecuencia de manifiestos por ruta.                                    |        |
| 15  | `fn_liquidaciones_pendientes`      | `p_tipo text`                               | Liquidaciones no pagadas por beneficiario.                             |        |
| 16  | `fn_historial_auditoria`           | `p_tabla text, p_id text`                   | Eventos autorizados de una entidad, ordenados cronológicamente.        |        |
| 17  | `fn_solicitudes_bodega`            | `p_id_bodega int`                           | Solicitudes y estado de cotización y pago.                             |        |
| 18  | `fn_estadisticas_proveedor`        | `p_nit text`                                | Solicitudes, cotizaciones, pagos y manifiestos vinculados.             |        |