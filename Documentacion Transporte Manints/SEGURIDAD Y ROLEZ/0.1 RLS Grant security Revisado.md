Los roles definidos para el sistema de transporte son: `usuario`, `conductor`, `sudo`, `gerente`, `gestor_rutas`, `analista`, `propietario` y `admin`.

La seguridad de la base de datos se implementará mediante dos mecanismos principales de PostgreSQL:

- **GRANT:** permite definir los permisos sobre tablas y columnas.
    
- **Row-Level Security (RLS):** permite restringir los registros a los que puede acceder cada usuario.
    

Todos los roles funcionales, excepto `sudo`, son especializaciones del rol `usuario`.

Una persona puede tener varias especializaciones simultáneamente. Por ejemplo, un usuario puede ser conductor y propietario, de manera que tendrá los permisos correspondientes a ambos roles.

Los permisos serán acumulativos y estarán asociados a la identidad del usuario, identificada mediante su cédula.

Los roles funcionales se definirán utilizando `NOLOGIN`, mientras que las cuentas que se conectan a PostgreSQL tendrán el atributo `LOGIN`.

---

## 1. Usuario

El usuario es el rol base del sistema. Todos los demás roles funcionales heredan sus permisos.

Los usuarios tendrán permisos de `SELECT` sobre su propio registro de la tabla `usuario` y sobre la tabla `multa`, únicamente para consultar las multas que les correspondan.

Podrán registrar su información personal una única vez, incluyendo su cédula. Después de realizar el registro inicial, no tendrán permitido modificar la cédula.

Tendrán permisos de `UPDATE` exclusivamente sobre los siguientes atributos:

- Nombres.
    
- Apellidos.
    
- Dirección.
    
- Correo electrónico.
    
- Estado activo.
    

No podrán modificar otros campos de la tabla `usuario`.

### RLS Usuario

Cada usuario únicamente podrá consultar y actualizar los registros cuya cédula coincida con la cédula asociada a su identidad autenticada.

No podrá consultar, modificar ni eliminar información perteneciente a otros usuarios.

En la tabla `multa`, únicamente podrá consultar aquellas multas relacionadas con su cédula.

Para la inserción inicial, el sistema deberá verificar que la cédula corresponda a la identidad registrada y que no exista previamente otro registro con la misma clave primaria.

---

## 2. SUDO

El rol `sudo` es el encargado de la administración técnica de la base de datos.

Tendrá permisos de `SELECT` sobre todas las tablas del sistema, por lo que podrá consultar cualquier información independientemente del usuario, vehículo, conductor, propietario o registro al que pertenezca.

Sin embargo, no tendrá permisos ordinarios de `INSERT`, `UPDATE` ni `DELETE` sobre los datos operativos.

Será el único rol funcional autorizado para crear y administrar funciones, procedimientos y triggers dentro de los esquemas correspondientes, además de los permisos técnicos necesarios para estas operaciones.

Aunque funcionalmente se denomina `sudo`, no se le asignará necesariamente el atributo `SUPERUSER` de PostgreSQL, debido a que este permitiría superar las restricciones de seguridad establecidas.

### RLS SUDO

El rol `sudo` tendrá acceso de lectura a todos los registros de las tablas, sin restricciones por cédula, propietario o conductor.

Para ello, se definirán las políticas o los privilegios administrativos correspondientes, de manera que pueda consultar la totalidad de la información.

Este acceso global no implica autorización para modificar los datos.

A futuro se podría establecer una separación entre administradores regionales, por ejemplo `sudo_bogota` y `sudo_barranquilla`, restringiendo sus consultas según la ubicación de los registros.

Sin embargo, esta funcionalidad queda fuera del alcance actual del proyecto.

---

## 3. Conductor

El conductor es una especialización del rol `usuario`, por lo que conserva todos los permisos generales de este.

Adicionalmente, tendrá permisos de `SELECT` sobre las siguientes tablas:

- `salario_base`
    
- `manifiesto`
    
- `liquidacion_conductor`
    

Estos permisos permitirán que el conductor consulte su información salarial, los manifiestos de los viajes que ha realizado o tiene asignados y las liquidaciones correspondientes a su actividad.

El conductor no tendrá permisos adicionales de `INSERT`, `UPDATE` ni `DELETE` sobre estas tablas.

### RLS Conductor

El conductor solamente podrá consultar registros asociados con su identidad.

En la tabla `manifiesto`, podrá visualizar los registros en los que aparezca asignado como conductor, mediante la relación correspondiente con su cédula y número de licencia.

En la tabla `liquidacion_conductor`, únicamente podrá consultar las liquidaciones relacionadas con sus viajes.

En la información salarial, podrá consultar los registros que correspondan a su categoría o condición salarial, según las relaciones definidas en el modelo.

No podrá consultar manifiestos ni liquidaciones de otros conductores, salvo que otra especialización que tenga asignada le otorgue legítimamente ese acceso.

---

## 4. Propietario

El propietario es una especialización del rol `usuario`, por lo que conserva los permisos generales de este.

Tendrá permisos de `SELECT` sobre las siguientes tablas:

- `tractocamion`
    
- `semirremolque`
    
- `arriendo_tractocamion`
    
- `arriendo_semirremolque`
    
- `manifiesto`
    
- `liquidacion_tractocamion`
    
- `liquidacion_semirremolque`
    

Estos permisos permitirán que el propietario consulte la información de sus vehículos, los contratos de arriendo, los manifiestos relacionados con sus activos y las liquidaciones económicas correspondientes.

Adicionalmente, tendrá permisos de `INSERT` sobre las tablas:

- `tractocamion`
    
- `semirremolque`
    

Una vez registrado un vehículo, el propietario no podrá actualizar directamente su información.

Los registros nuevos quedarán sujetos a un proceso de validación y aprobación por parte del personal autorizado.

Se utilizarán triggers y estados de aprobación para garantizar que únicamente los vehículos validados puedan incorporarse a la operación.

### RLS Propietario

El propietario únicamente podrá consultar los tractocamiones y semirremolques que estén asociados con su cédula.

En las tablas de arriendos, solamente podrá consultar los contratos correspondientes a los vehículos de su propiedad.

En las tablas de liquidaciones, tendrá acceso únicamente a aquellas relacionadas con sus tractocamiones o semirremolques.

En `manifiesto`, podrá consultar los viajes en los que hayan participado vehículos de su propiedad.

Para insertar un vehículo, el sistema deberá verificar que el propietario registrado corresponda con la identidad del usuario autenticado.

No podrá registrar vehículos a nombre de otros propietarios ni modificar los registros de vehículos después de su inserción.

---

## 5. Gerente

El gerente es una especialización del rol `usuario`, por lo que conserva sus permisos generales.

Tendrá permisos de `SELECT` sobre su propio registro de gerente y las siguientes tablas:

- `proveedor`
    
- `manifiesto`
    
- `pago_proveedor`
    
- `solicitud`
    
- `bodega`
    
- `tipo_carga`
    
- `cotizacion_solicitud`
    

Estos permisos permitirán al gerente consultar información relacionada con la operación comercial, las solicitudes de transporte, los proveedores, las cotizaciones y la disponibilidad de las bodegas.

Tendrá permisos de `INSERT` y `UPDATE` sobre la tabla `solicitud`.

También tendrá permisos de `UPDATE` sobre la tabla `bodega`.

No tendrá permisos de modificación sobre las tablas `proveedor`, `manifiesto`, `pago_proveedor`, `tipo_carga` ni `cotizacion_solicitud`, salvo que otra especialización se los conceda.

### RLS Gerente

El gerente podrá consultar su propio registro dentro de la tabla `gerente`.

En las tablas relacionadas con la operación comercial, tendrá acceso a los registros que correspondan a su ámbito de gestión.

En `solicitud`, podrá insertar nuevas solicitudes y actualizar aquellas sobre las que tenga responsabilidad administrativa.

En `bodega`, solamente podrá modificar los registros de las bodegas que tenga autorizadas para administrar.

No podrá modificar solicitudes o bodegas ajenas a su ámbito de gestión.

El criterio exacto para determinar las solicitudes y bodegas asignadas a cada gerente deberá establecerse mediante las relaciones del modelo de datos.

---

## 6. Analista

El analista es una especialización del rol `usuario`, por lo que conserva los permisos generales de este.

Tendrá permisos de `SELECT` sobre su propio registro de analista y sobre las siguientes tablas:

- `proveedor`
    
- `rutas`
    
- `tipo_carga`
    
- `solicitud`
    
- `cotizacion_solicitud`
    
- `pago_proveedor`
    

Estos permisos permitirán al analista consultar información comercial, operativa y económica para realizar análisis y apoyar la toma de decisiones.

Adicionalmente, tendrá permisos de `INSERT` y `UPDATE` sobre la tabla `cotizacion_solicitud`, permitiéndole crear y modificar cotizaciones.

No tendrá permisos de modificación sobre las demás tablas mencionadas.

### RLS Analista

El analista solamente podrá consultar su propio registro dentro de la tabla `analista`.

Sobre las tablas de proveedores, rutas, tipos de carga, solicitudes y pagos, tendrá acceso de lectura a la información necesaria para desarrollar sus funciones.

En la tabla `cotizacion_solicitud`, podrá insertar nuevas cotizaciones y actualizar aquellas que tenga autorizadas.

No podrá modificar registros de otras tablas ni eliminar información.

El alcance de lectura será general para las tablas indicadas, mientras que la actualización de cotizaciones estará limitada a las que correspondan a su responsabilidad, una vez se defina esa relación en el modelo.

---

## 7. Admin

El administrador operativo es una especialización del rol `usuario` y conserva sus permisos generales.

Tendrá permisos de `SELECT` sobre su propio registro de administrador y las siguientes tablas:

- `conductor`
    
- `propietario`
    
- `tractocamion`
    
- `semirremolque`
    
- `arriendo_tractocamion`
    
- `arriendo_semirremolque`
    
- `liquidacion_conductor`
    
- `liquidacion_tractocamion`
    
- `liquidacion_semirremolque`
    
- `manifiesto`
    
- `cotizacion_solicitud`
    
- `solicitud`
    
- `tipo_carga`
    

Estos permisos permitirán al administrador consultar la información relacionada con los conductores, propietarios, vehículos, contratos de arriendo, viajes y liquidaciones.

Tendrá permisos de `INSERT` y `UPDATE` sobre las siguientes tablas:

- `manifiesto`
    
- `liquidacion_conductor`
    
- `liquidacion_tractocamion`
    
- `liquidacion_semirremolque`
    
- `arriendo_tractocamion`
    
- `arriendo_semirremolque`
    
- `tipo_carga`
    

También será el encargado operativo de validar los registros de vehículos que hayan sido insertados por los propietarios, mediante el procedimiento de aprobación correspondiente.

No tendrá permisos generales de `DELETE` sobre estas tablas.

### RLS Admin

El administrador podrá consultar su propio registro dentro de la tabla `admin`.

Tendrá acceso a la información operativa necesaria para realizar sus funciones administrativas.

Podrá insertar y actualizar manifiestos, liquidaciones, arriendos y tipos de carga, siempre que dichos registros correspondan al ámbito operativo que tenga autorizado.

En el caso de los vehículos, podrá intervenir en el proceso de validación y aprobación sin necesidad de otorgarle permisos generales de modificación sobre todos sus atributos.

No podrá consultar ni modificar información ajena a su ámbito administrativo cuando se establezcan restricciones por región, sede u otra unidad operativa.

Por el momento, el alcance específico de estas restricciones deberá determinarse a partir de las relaciones existentes en el modelo de datos.

---

## 8. Gestor de rutas

El gestor de rutas es una especialización del rol `usuario`, por lo que conserva todos sus permisos generales.

Tendrá permisos de `SELECT` sobre su propio registro de gestor de rutas.

Adicionalmente, tendrá permisos completos de operación sobre las siguientes tablas:

- `rutas`
    
- `segmento_ruta`
    

Esto incluye los permisos de:

- `SELECT`
    
- `INSERT`
    
- `UPDATE`
    
- `DELETE`
    

El gestor será responsable de crear las rutas disponibles, definir sus segmentos, modificar la información de los recorridos y administrar las rutas que forman parte de la operación logística.

### RLS Gestor de rutas

El gestor de rutas podrá consultar, insertar, actualizar y eliminar registros de las tablas `rutas` y `segmento_ruta`.

En el alcance actual del proyecto, estos permisos se aplicarán a la totalidad de los registros de ambas tablas, sin restricciones por cédula.

Sin embargo, no tendrá permisos de modificación sobre otras tablas del sistema por el solo hecho de ser gestor de rutas.

Las operaciones de eliminación deberán respetar las restricciones de integridad referencial, particularmente cuando una ruta o un segmento se encuentre asociado con manifiestos u otros registros operativos.

---