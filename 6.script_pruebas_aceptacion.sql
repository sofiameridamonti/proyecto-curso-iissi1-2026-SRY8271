USE cineapolis_cinenova;

-- Ejecutar después de los scripts 1, 2, 4 y 5.
-- Los casos negativos se ejecutan individualmente porque deben producir un error.

-- Requisito 1 / RN-01: aceptar la compra de una entrada con butaca libre.
CALL sp_comprar_entrada(1, 3, 1, 7, 8.00);

-- Requisito 1 / RN-01: rechazar una butaca ya ocupada en la misma sesión.
-- CALL sp_comprar_entrada(1, 1, 4, 7, 8.00);

-- Requisito 1 / RN-02: rechazar una butaca que no pertenece a la sala de la sesión.
-- CALL sp_comprar_entrada(1, 7, 4, 7, 8.00);

-- Requisito 1 / RN-07: calcular automáticamente el descuento de un estudiante (20 %).
CALL sp_comprar_entrada(1, 4, 4, 7, 10.00);
-- Esperado: descuento 2.00 y precio final 8.00.
SELECT idCliente, precio, descuento, precio - descuento AS precioFinal
FROM Entrada
WHERE idSesion = 1 AND idButaca = 4;

-- RN-07: un INSERT directo también calcula el descuento automáticamente.
INSERT INTO Entrada (idSesion, idButaca, idCliente, idTrabajador, precio)
VALUES (1, 5, 3, 7, 10.00);
-- Esperado: descuento 3.00 y precio final 7.00.
SELECT idCliente, precio, descuento, precio - descuento AS precioFinal
FROM Entrada
WHERE idSesion = 1 AND idButaca = 5;


-- Requisito 2 / RN-03: aceptar sesiones sin conflictos y rechazar sesiones solapadas.
-- Ejecutar primero la llamada válida; después, la llamada solapada.
CALL sp_programar_sesion(1, 1, '2026-12-14', '10:00:00');

-- Rechazo esperado: se solapa con la sesión anterior (duración de 120 minutos).
-- CALL sp_programar_sesion(1, 1, '2026-12-14', '11:00:00');


-- Requisito 3 / RN-06: aceptar pedidos asociados a entradas de salas SUPER_PREMIUM.
INSERT INTO VentaProducto (idTrabajador, idEntrada)
VALUES (8, 4);

-- Requisito 3 / RN-06: rechazar la asociación a una entrada de otra clase de sala.
-- INSERT INTO VentaProducto (idTrabajador, idEntrada) VALUES (8, 1);


-- Requisito 4 / RN-04 y RN-05: descontar el stock y actualizar el importe al registrar la compra.
-- Con los datos del script 5, el stock inicial de Producto 1 es 39.
CALL sp_registrar_compra_producto(8, 4, 1, 2);

-- Debe mostrar stock 37.
SELECT id, nombre, stock
FROM Producto
WHERE id = 1;

-- El pedido más reciente debe tener importe 10.00.
SELECT id, importe, idEntrada
FROM VentaProducto
ORDER BY id DESC
LIMIT 1;

-- Requisito 4 / RN-04: ante un fallo por falta de stock, revertir toda la transacción.
-- Ejecutar esta llamada por separado; después, ejecutar las consultas de verificación.
-- CALL sp_registrar_compra_producto(8, 4, 1, 1000);

-- Tras el fallo, el stock debe seguir en 37.
-- SELECT id, nombre, stock FROM Producto WHERE id = 1;

-- Tras el fallo, el último pedido debe seguir siendo el pedido válido de importe 10.00.
-- SELECT id, importe, idEntrada FROM VentaProducto ORDER BY id DESC LIMIT 1;

-- Requisito 5 / RF-01 a RF-10: ejecutar las diez consultas con los datos de prueba
-- mediante 3.scripts_cursores_consultas.sql y comprobar los resultados.

