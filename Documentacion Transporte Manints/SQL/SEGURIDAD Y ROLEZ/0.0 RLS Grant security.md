los roles actulamente son usuario, conductor  ,sudo , gerente, gestor_rutas, analista, propietario , admin 
## Usuario 

los usuarios van a poder tener permisos de select sobre su misma tabla, la tabla de multas y ya 
Pueden insertar una unica vez la cedula , no pueden updatear a cedula, pueden updatear los nombres, apellidos y direccion , estado activo y correo , 
#### RLS Usuario
solo pueden tener acceso sobre los registros cuya PK=PK , no puede ver los demas usuarios

## SUDO 
El usuario sudo es el que tiene acceso completo a toda la base de datos, pudiendo consultar todo lo que quiera de cualquier lugar, ( luego se podria hacer una diferencia entre sudo bogota y sudo barranquilla , pero se sale del scope) , el usuario sudo puede consultar , pero no puede actualizar , ni insertar informacion, en la teoria es el unico que puede generar funciones , procedimientos y triggers, 

#### RLS SUDO 
Al poder seleccionar cualquier cosa , por que es el super usuario , no tiene RLS, PUEDE ACCEDER A TODO

## Conductor 
Un conductor al ser una especializacion de usuario , tiene todos los permisos anteriores pero se le agregan permisos de select sobre salaria base , manifiesto y liquidacion , no tiene permisos de update ni de insert 
#### RLS Conductor 
puede ver los registros donde su cedula y numero_licencia estan dentro del registro 

## Propietario 

Un propietario al ser una especlalizacion de usuario , tienen todos los permisos anteriores pero se le agregan permisos de select sobre arriendo tanto de tractocamion como de semirremolque ,tambien sobre las tablas de semirremolque como de tractocamion , manifiesto , liquidacion tractocamion y liqiudacion semirremolque , tiene permisos de insert sobre las tablas de tractocamion y semirremolque , pero luego de insertarlos no puede generar una actualizacion , (trigger after insert para validacion de datos y que alguien acepte este insert), 

## Gerente 

El gerente al ser una especalizacion de usuario , tiene todos los permisos anteiores, pero se le agrega permiso de select sobre su misma tabla y sobre las tablas de proveedor, manifiesto, pago_proveedor, solicitud , bodega , tipo_carga, cotizacion_solicitud 

tiene permisos de insert/update sobre las solicitud, tiene permiso de update sobre la bodega , tiene permiso de select sobre el proveedor, tiene permiso 


## Analista 

El analista al ser una especliazacion de usuario , tiene todos los permisos anteriores , pero se le agrega permiso de select sobre su misma tabla , sobre las tablas proveedor, rutas, tipo_carga, solicitud , cotizacion_solicitud  y pago_proveedor 

tiene permisos de update/insert sobre la cotizacion_solicitud 

## Admin

El admin al ser una especliazacion de usuario , tiene todos los permisos anteriores , pero se le agrega permiso de select sobre su misma tabla , sobre las tablas de conductor, propietario , tractocamion, semiremolque , arriendo_tractocamion, arriendo_semiremolque , liquidacion_conductor, liquidacion_tractocamion, liquidacion_semiremolque, manifiesto , cotizacion solicitud , solicitud , tipo_carga

tiene permiso de update/insert sobre el manifiesto , liquidaciones , arriendosj, tipo_carga

## Gestor de rutas
El gestor de rutas al ser una especliazacion de usuario , tiene todos los permisos anteriores , pero se le agrega permiso de select sobre su misma tabla, y acceso total sobre rutas, segmento_ruta




