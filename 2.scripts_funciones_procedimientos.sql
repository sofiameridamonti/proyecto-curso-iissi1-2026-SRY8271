DELIMITER //

-- Devuelve el precio final de una entrada según el tipo de cliente.
-- Los porcentajes se aplican al precio original: 30 % para MAYOR_65,
-- 20 % para ESTUDIANTE y 0 % para NORMAL.
DROP FUNCTION IF EXISTS fn_precio_final_entrada//
CREATE FUNCTION fn_precio_final_entrada(
    pPrecio DECIMAL(6,2),
    pIdCliente INT
)
RETURNS DECIMAL(6,2)
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    -- Variables para el tipo de cliente y el porcentaje que corresponda.
    DECLARE vTipoCliente VARCHAR(20);
    DECLARE vDescuento DECIMAL(4,2) DEFAULT 0.00;
    DECLARE vClienteExiste INT DEFAULT 0;

    -- Evita calcular un precio final a partir de un precio nulo o negativo.
    IF pPrecio IS NULL OR pPrecio < 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El precio de la entrada no puede ser nulo ni negativo';
    END IF;

    -- La entrada debe corresponder a un cliente existente.
    SELECT COUNT(*)
    INTO vClienteExiste
    FROM Cliente
    WHERE id = pIdCliente;

    IF vClienteExiste = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El cliente indicado no existe';
    END IF;

    -- Obtiene el tipo de cliente, que determina el descuento aplicable.
    SELECT c.tipo
    INTO vTipoCliente
    FROM Cliente AS c
    WHERE c.id = pIdCliente;

    -- Asigna el porcentaje definido para cada tipo de cliente.
    IF vTipoCliente = 'MAYOR_65' THEN
        SET vDescuento = 0.30;
    ELSEIF vTipoCliente = 'ESTUDIANTE' THEN
        SET vDescuento = 0.20;
    END IF;

    -- Devuelve el importe tras aplicar el porcentaje correspondiente.
    RETURN ROUND(pPrecio * (1 - vDescuento), 2);
END//

DELIMITER ;


--  devuelve el número de butacas libres para una sesión.
DELIMITER //

CREATE OR REPLACE FUNCTION fn_butacas_libres(p_idSesion INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_butacas_libres INT;

    SELECT COUNT(b.id) INTO v_butacas_libres
    FROM Sesion se
    JOIN Butaca b ON b.idSala = se.idSala
    LEFT JOIN Entrada e ON e.idButaca = b.id AND e.idSesion = se.id  -- conserva todas las butacas, las que no tienen entrada asociada tendrán e.id IS NULL
    WHERE se.id = p_idSesion AND e.id IS NULL;

    RETURN v_butacas_libres;
END //

DELIMITER ;

-- Devuelve el porcentaje de ocupación de una sesión.
DELIMITER //

CREATE OR REPLACE FUNCTION fn_ocupacion_sesion(p_idSesion INT)
RETURNS DECIMAL(5,2)
READS SQL DATA
BEGIN
    DECLARE v_ocupacion DECIMAL(5,2);
    DECLARE v_totales INT;
    DECLARE v_ocupadas INT;

    SELECT COUNT(b.id), COUNT(e.id)
    INTO v_totales, v_ocupadas
    FROM Sesion se
    JOIN Butaca b ON b.idSala = se.idSala
    LEFT JOIN Entrada e ON e.idButaca = b.id 
                        AND e.idSesion = se.id
    WHERE se.id = p_idSesion;

    IF v_totales > 0 THEN
        SET v_ocupacion = (v_ocupadas / v_totales) * 100;
    ELSE
        SET v_ocupacion = 0;
    END IF;

    RETURN v_ocupacion;
END //

DELIMITER ;

-- devuelve el numero de entradas adquiridas por un cliente
DELIMITER //

CREATE OR REPLACE FUNCTION fn_entradas_cliente(p_idCliente INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_entradas INT;

    SELECT COUNT(id)
    INTO v_entradas
    FROM Entrada
    WHERE idCliente = p_idCliente;

    RETURN v_entradas;
END //

DELIMITER ;


-- devuelve las unidades vendidas de un producto durante un intervalo.
DELIMITER //

CREATE OR REPLACE FUNCTION fn_unidades_producto_vendidas(
    p_idProducto INT,
    p_desde DATE,
    p_hasta DATE
)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_unidades INT;

    SELECT SUM(lv.unidades)
    INTO v_unidades FROM LineaVenta lv
    JOIN VentaProducto vp ON lv.idVenta = vp.id
    WHERE lv.idProducto = p_idProducto
        AND DATE(vp.fechaHora) BETWEEN p_desde AND p_hasta;

    IF v_unidades IS NULL THEN
        SET v_unidades = 0;
    END IF;

    RETURN v_unidades;
END //

DELIMITER ;







-- PROCEDURES

-- Registra la compra de una entrada para una sesión y butaca determinadas,
-- asociándola al cliente y al trabajador que realiza la venta.

DELIMITER //

CREATE OR REPLACE PROCEDURE sp_comprar_entrada(
    IN p_idSesion INT,
    IN p_idButaca INT,
    IN p_idCliente INT,
    IN p_idTrabajador INT,
    IN p_precio DECIMAL(6,2)
)
BEGIN
    INSERT INTO Entrada (
        idSesion,
        idButaca,
        idCliente,
        idTrabajador,
        precio
    )
    VALUES (
        p_idSesion,
        p_idButaca,
        p_idCliente,
        p_idTrabajador,
        p_precio
    );

END //

DELIMITER ;


-- Programa una nueva sesión de una película en una sala,
-- indicando la fecha y hora de la proyección.

DELIMITER //

CREATE OR REPLACE PROCEDURE sp_programar_sesion(
    IN p_idPelicula INT,
    IN p_idSala INT,
    IN p_fecha DATE,
    IN p_hora TIME
)
BEGIN
    INSERT INTO Sesion (
        idPelicula,
        idSala,
        fecha,
        hora
    )
    VALUES (
        p_idPelicula,
        p_idSala,
        p_fecha,
        p_hora
    );

END //

DELIMITER ;


-- Actualiza el estado de un pedido existente,
-- permitiendo establecerlo como pendiente, en preparación o entregado.

DELIMITER //

CREATE OR REPLACE PROCEDURE sp_cambiar_estado_pedido(
    IN p_idVenta INT,
    IN p_nuevoEstado ENUM(
        'PENDIENTE',
        'EN_PREPARACIÓN',
        'ENTREGADO'
    )
)
BEGIN
    UPDATE VentaProducto
    SET estado = p_nuevoEstado
    WHERE id = p_idVenta;

END //

DELIMITER ;


-- Registra la compra de un producto, creando una venta y su
-- correspondiente línea de venta. Utiliza una transacción
-- para garantizar que ambas operaciones se realicen correctamente.

DELIMITER //

CREATE OR REPLACE PROCEDURE sp_registrar_compra_producto(
    IN p_idTrabajador INT,
    IN p_idEntrada INT,
    IN p_idProducto INT,
    IN p_unidades INT
)
BEGIN
    -- Variables para almacenar el precio y el identificador de la venta.
    DECLARE v_precio DECIMAL(6,2);
    DECLARE v_idVenta INT;

    -- Si se produce un error SQL, deshace la transacción
    -- y vuelve a lanzar el error.
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    -- Inicia la transacción.
    START TRANSACTION;

    -- Obtiene el precio actual del producto.
    SELECT precio
    INTO v_precio
    FROM Producto
    WHERE id = p_idProducto;

    -- Registra la venta, asociada opcionalmente a una entrada.
    INSERT INTO VentaProducto (
        idTrabajador,
        idEntrada
    )
    VALUES (
        p_idTrabajador,
        p_idEntrada
    );

    -- Recupera el identificador de la venta recién creada.
    SET v_idVenta = LAST_INSERT_ID();

    -- Registra el producto, las unidades y su precio unitario.
    INSERT INTO LineaVenta (
        idVenta,
        idProducto,
        unidades,
        precioUnitario
    )
    VALUES (
        v_idVenta,
        p_idProducto,
        p_unidades,
        v_precio
    );

    -- Confirma los cambios realizados.
    COMMIT;

END //

DELIMITER ;