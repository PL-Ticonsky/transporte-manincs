# Evidencias de ejecución

Ejecución del 1 de diciembre de 2026 en PostgreSQL temporal independiente. Nunca se abrió transporte.

- resultados-http.json: respuestas HTTP y comprobaciones SQL/concurrencia; todos los registros deben tener passed=true.
- resultado-interfaz.json: comprobaciones del navegador, sin errores JavaScript.
- rollback-pago.json: antes, respuesta 409, después y ausencia de reserva idempotente residual.
- esquema.json: catálogo físico usado para el diagrama ER; 54 tablas incluyendo la tabla técnica.
- pago-exito.png / pago-rollback.png: mismo caso principal desde la interfaz.
- login-cedula.png / login-contrasena.png / bandeja-movil.png: acceso separado e interfaz adaptable.

Reproducir con python3 API/tests/integracion.py --interfaz. Los ID y fechas pueden variar en cada nueva base; las invariantes verificadas no dependen de esos valores.
