# Tareas pendientes de implementación

Lista ordenada por dependencias. Los procedimientos realizan operaciones de inserción o modificación; las consultas de lectura se implementan como `SELECT`.

## 1. Alinear el esquema con los requisitos

En [`1.scripts_tablas_restricciones.sql`](./1.scripts_tablas_restricciones.sql):

- [x] Añadir `fechaHora` a `Entrada`, con valor predeterminado actual. Es necesaria para consultar cuándo se vendieron las entradas en un intervalo, como pide RF-05.

## 2. Crear las funciones

En [`2.scripts_funciones_procedimientos.sql`](./2.scripts_funciones_procedimientos.sql):

- [x] `fn_precio_final_entrada(precio, idCliente)`: devuelve el precio final con el descuento correspondiente al tipo de cliente.
- [ ] `fn_butacas_libres(idSesion)`: devuelve el número de butacas libres para una sesión.
- [ ] `fn_ocupacion_sesion(idSesion)`: devuelve el porcentaje de ocupación de una sesión.
- [ ] `fn_entradas_cliente(idCliente)`: devuelve cuántas entradas ha adquirido un cliente.
- [ ] `fn_unidades_producto_vendidas(idProducto, desde, hasta)`: devuelve las unidades vendidas de un producto durante un intervalo.

## 3. Crear los procedimientos de acción

En [`2.scripts_funciones_procedimientos.sql`](./2.scripts_funciones_procedimientos.sql):

- [ ] `sp_comprar_entrada(...)`: registra una entrada con su sesión, butaca, cliente, trabajador, precio y descuento.
- [ ] `sp_programar_sesion(...)`: añade una sesión para una película en una sala y horario.
- [ ] `sp_registrar_compra_producto(idTrabajador, idEntrada, idProducto, unidades)`: registra en una transacción una venta nueva y sus líneas, usando el precio actual del producto. Una compra ya registrada no se modifica; otra compra crea otro `VentaProducto`.
- [ ] `sp_cambiar_estado_pedido(idVenta, nuevoEstado)`: actualiza el estado del pedido.

Los procedimientos pueden definirse antes que los triggers; se ejecutarán cuando ya estén instalados. Evitar que el procedimiento y un trigger actualicen el stock o el importe por duplicado.

## 4. Crear los triggers

En [`4.scripts_triggers.sql`](./4.scripts_triggers.sql):

- [ ] **RN-02:** impedir entradas en una butaca que no pertenezca a la sala de la sesión.
- [ ] **RN-03:** impedir programar sesiones que se solapen en una sala.
- [ ] **RN-06:** impedir pedidos asociados a entradas de salas que no sean `SUPER_PREMIUM`.
- [ ] **RN-04:** comprobar y descontar el stock al insertar una línea de venta.
- [ ] **RN-05:** recalcular `VentaProducto.importe` al insertar cada línea de venta.

RN-01 y RN-07 ya están cubiertas por `UNIQUE` y `CHECK`, así que no hace falta crear triggers para ellas.

## 5. Crear las vistas y consultas

En [`3.scripts_cursores_consultas.sql`](./3.scripts_cursores_consultas.sql), crear primero las vistas y después las consultas que las usen:

- [ ] `VistaCartelera`: películas, sesiones y salas; las consultas pueden filtrarla por fecha.
- [ ] `VistaDisponibilidadButacas`: butacas de las sesiones e indicador de disponibilidad.
- [ ] `VistaDetallePedidos`: pedido, estado, entrada asociada y productos.
- [ ] **RF-01:** cartelera para una fecha.
- [ ] **RF-02:** sesiones futuras de una película.
- [ ] **RF-03:** butacas disponibles de una sesión.
- [ ] **RF-04:** historial de entradas de un cliente.
- [ ] **RF-05:** entradas vendidas por un trabajador en un intervalo.
- [ ] **RF-06:** inventario de productos.
- [ ] **RF-07:** pedidos asociados a entradas Superpremium.
- [ ] **RF-08:** próximos estrenos.
- [ ] **RF-09:** productos más vendidos en un intervalo, con unidades e importe.
- [ ] **RF-10:** pedidos filtrados por estado, con sus productos.

## 6. Poblar y comprobar el conjunto

En [`5.script_poblado_tablas.sql`](./5.script_poblado_tablas.sql) y al probar la base de datos:

- [ ] Actualizar los datos de prueba para incluir la nueva fecha y hora de venta de las entradas.
- [ ] Comprobar que comprar una entrada válida funciona y que se rechazan butacas ocupadas, butacas de otra sala y descuentos inválidos.
- [ ] Comprobar que se acepta una sesión sin conflictos y se rechaza una solapada.
- [ ] Comprobar pedidos Superpremium y rechazar la asociación a una entrada de otra clase de sala.
- [ ] Comprobar que registrar una compra descuenta el stock y actualiza el importe, y que un fallo durante el registro revierte la transacción.
- [ ] Ejecutar las diez consultas con los datos de prueba y verificar sus resultados.

## Orden de ejecución de los scripts

Ejecutar los scripts en este orden: **1 → 2 → 3 → 4 → 5**. Las llamadas de prueba a los procedimientos deben hacerse después de instalar todos los scripts.
