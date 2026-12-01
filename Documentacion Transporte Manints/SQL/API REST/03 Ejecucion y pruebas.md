# Ejecución y pruebas

Instalar sobre una base vacía con psql -v ON_ERROR_STOP=1 -f sql/00_instalar.sql desde la raíz. Configurar TRANSPORTE_DB_URL y ejecutar mvn spring-boot:run en API. Abrir la API en el navegador; no es necesario iniciar React.

Prueba reproducible: python3 API/tests/integracion.py --interfaz. Compila y levanta PostgreSQL/API temporales, verifica HTTP, procedimientos, RLS, BEFORE/AFTER, índices, subconsulta, vista, idempotencia, concurrencia, rollback y navegador. Los resultados reales de la última ejecución están en docs/evidencias; nunca se conecta a transporte. Guion de demostración en docs/SUSTENTACION.md.
