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