# Ejecución y pruebas

## Iniciar

Desde `transporte-manints-api`, configura `TRANSPORTE_DB_PASSWORD` en tu entorno y ejecuta `mvn spring-boot:run`. La aplicación usa el puerto 8080 por defecto. Abre `http://localhost:8080/` para la página del taller o `http://localhost:8080/solicitudes` para el JSON. Si la base usa otra URL o esquema, define `TRANSPORTE_DB_URL` antes de iniciar. La API no crea tablas automáticamente.

El frontend de inicio de sesión se inicia por separado desde `frontend/` con `npm install` y `npm run dev`. Esa pantalla sigue sin autenticación real.

## Verificación del 13 de noviembre de 2026

Se compiló el código Java de la API y se ejecutaron peticiones HTTP y SELECT en dos bases PostgreSQL temporales. Ambas bases se eliminaron al terminar. La base de trabajo existente no se modificó.

Después, una comprobación de solo lectura contra la base local confirmó que `/`, `/solicitudes` y `/tipos-carga` responden 200 con la URL predeterminada corregida al esquema `transporte`.

En Transporte: GET `/solicitudes` devolvió 200 y 12 registros; GET de un ID inexistente, 404; crear, consultar, actualizar y eliminar una solicitud devolvió 201, 200, 200 y 204. Una bodega inexistente y un código de tipo de carga duplicado devolvieron 409. El alta conjunta válida devolvió 201, solicitud 15 y cotización 11; los conteos pasaron de 12/10 a 13/11. Una segunda alta con analista inexistente devolvió 409 después de intentar el segundo INSERT: los conteos quedaron en 13/11 y no hubo solicitud con el marcador de fallo. La página `/` devolvió 200.

En GameShop S2: categorías devolvió 200/404/201/409/404/409/204 para los siete casos del taller. Facturas de los clientes 1 y 4 devolvieron 200; el cliente 99, 404. En S3, la compra sin transacción falló con 409 y dejó stock God of War 10→8 y una factura adicional; tras restablecer el stock, la compra transaccional fallida dejó 10/1 y el mismo número de facturas; la compra válida creó dos facturas con 201 y agotó el último Witcher. Estas pruebas fueron automatizadas, no realizadas en Postman.

Los talleres completados están en la carpeta `Trabajos` del curso. Sus respuestas incluyen los códigos y conteos medidos. La página estática del proyecto y la pantalla de inicio de sesión React tienen objetivos diferentes: la primera demuestra la operación del taller; la segunda sigue pendiente de integración.
