DELIMITER //

-- RN-02: la butaca debe pertenecer a la sala de la sesion.
DROP TRIGGER IF EXISTS trg_entrada_butaca_sala_insert//
CREATE TRIGGER trg_entrada_butaca_sala_insert
BEFORE INSERT ON Entrada
FOR EACH ROW
BEGIN
    DECLARE vSalaSesion INT;
    DECLARE vSalaButaca INT;

    -- RN-07: calcular el descuento según el tipo de cliente.
    SET NEW.descuento = NEW.precio
        - fn_precio_final_entrada(NEW.precio, NEW.idCliente);

    SELECT idSala INTO vSalaSesion
    FROM Sesion
    WHERE id = NEW.idSesion;

    SELECT idSala INTO vSalaButaca
    FROM Butaca
    WHERE id = NEW.idButaca;

    IF vSalaSesion IS NULL OR vSalaButaca IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La sesion o la butaca indicada no existe';
    ELSEIF vSalaSesion <> vSalaButaca THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La butaca no pertenece a la sala de la sesion';
    END IF;
END//

DROP TRIGGER IF EXISTS trg_entrada_butaca_sala_update//
CREATE TRIGGER trg_entrada_butaca_sala_update
BEFORE UPDATE ON Entrada
FOR EACH ROW
BEGIN
    DECLARE vSalaSesion INT;
    DECLARE vSalaButaca INT;

    -- RN-07: recalcular el descuento si cambia el precio o el cliente.
    SET NEW.descuento = NEW.precio
        - fn_precio_final_entrada(NEW.precio, NEW.idCliente);

    SELECT idSala INTO vSalaSesion
    FROM Sesion
    WHERE id = NEW.idSesion;

    SELECT idSala INTO vSalaButaca
    FROM Butaca
    WHERE id = NEW.idButaca;

    IF vSalaSesion IS NULL OR vSalaButaca IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La sesion o la butaca indicada no existe';
    ELSEIF vSalaSesion <> vSalaButaca THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La butaca no pertenece a la sala de la sesion';
    END IF;
END//

-- RN-03: las sesiones no pueden solaparse en la misma sala y fecha.
DROP TRIGGER IF EXISTS trg_sesion_sin_solapamiento_insert//
CREATE TRIGGER trg_sesion_sin_solapamiento_insert
BEFORE INSERT ON Sesion
FOR EACH ROW
BEGIN
    DECLARE vDuracion INT;
    DECLARE vCoincidencias INT DEFAULT 0;

    SELECT duracion INTO vDuracion
    FROM Pelicula
    WHERE id = NEW.idPelicula;

    IF vDuracion IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La pelicula indicada no existe';
    END IF;

    SELECT COUNT(*)
    INTO vCoincidencias
    FROM Sesion AS s
    JOIN Pelicula AS p ON p.id = s.idPelicula
    WHERE s.idSala = NEW.idSala
      AND s.fecha = NEW.fecha
      AND TIMESTAMP(NEW.fecha, NEW.hora) <
          TIMESTAMP(s.fecha, ADDTIME(s.hora, SEC_TO_TIME(p.duracion * 60)))
      AND TIMESTAMP(s.fecha, s.hora) <
          TIMESTAMP(NEW.fecha, ADDTIME(NEW.hora, SEC_TO_TIME(vDuracion * 60)));

    IF vCoincidencias > 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La sesion se solapa con otra sesion de la misma sala';
    END IF;
END//

DROP TRIGGER IF EXISTS trg_sesion_sin_solapamiento_update//
CREATE TRIGGER trg_sesion_sin_solapamiento_update
BEFORE UPDATE ON Sesion
FOR EACH ROW
BEGIN
    DECLARE vDuracion INT;
    DECLARE vCoincidencias INT DEFAULT 0;

    SELECT duracion INTO vDuracion
    FROM Pelicula
    WHERE id = NEW.idPelicula;

    IF vDuracion IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La pelicula indicada no existe';
    END IF;

    SELECT COUNT(*)
    INTO vCoincidencias
    FROM Sesion AS s
    JOIN Pelicula AS p ON p.id = s.idPelicula
    WHERE s.id <> OLD.id
      AND s.idSala = NEW.idSala
      AND s.fecha = NEW.fecha
      AND TIMESTAMP(NEW.fecha, NEW.hora) <
          TIMESTAMP(s.fecha, ADDTIME(s.hora, SEC_TO_TIME(p.duracion * 60)))
      AND TIMESTAMP(s.fecha, s.hora) <
          TIMESTAMP(NEW.fecha, ADDTIME(NEW.hora, SEC_TO_TIME(vDuracion * 60)));

    IF vCoincidencias > 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La sesion se solapa con otra sesion de la misma sala';
    END IF;
END//

-- RN-06: una venta vinculada a una entrada solo puede usar salas SUPER_PREMIUM.
DROP TRIGGER IF EXISTS trg_venta_superpremium_insert//
CREATE TRIGGER trg_venta_superpremium_insert
BEFORE INSERT ON VentaProducto
FOR EACH ROW
BEGIN
    DECLARE vTipoSala VARCHAR(20);

    IF NEW.idEntrada IS NOT NULL THEN
        SELECT sa.tipo
        INTO vTipoSala
        FROM Entrada AS e
        JOIN Sesion AS se ON se.id = e.idSesion
        JOIN Sala AS sa ON sa.id = se.idSala
        WHERE e.id = NEW.idEntrada;

        IF vTipoSala IS NULL THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'La entrada indicada no existe';
        ELSEIF vTipoSala <> 'SUPER_PREMIUM' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'La entrada debe pertenecer a una sala SUPER_PREMIUM';
        END IF;
    END IF;
END//

DROP TRIGGER IF EXISTS trg_venta_superpremium_update//
CREATE TRIGGER trg_venta_superpremium_update
BEFORE UPDATE ON VentaProducto
FOR EACH ROW
BEGIN
    DECLARE vTipoSala VARCHAR(20);

    IF NEW.idEntrada IS NOT NULL THEN
        SELECT sa.tipo
        INTO vTipoSala
        FROM Entrada AS e
        JOIN Sesion AS se ON se.id = e.idSesion
        JOIN Sala AS sa ON sa.id = se.idSala
        WHERE e.id = NEW.idEntrada;

        IF vTipoSala IS NULL THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'La entrada indicada no existe';
        ELSEIF vTipoSala <> 'SUPER_PREMIUM' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'La entrada debe pertenecer a una sala SUPER_PREMIUM';
        END IF;
    END IF;
END//

-- RN-04 y RN-05: controlar stock y recalcular el importe al modificar lineas.
DROP TRIGGER IF EXISTS trg_linea_venta_stock_insert//
CREATE TRIGGER trg_linea_venta_stock_insert
BEFORE INSERT ON LineaVenta
FOR EACH ROW
BEGIN
    DECLARE vStock INT;

    SELECT stock INTO vStock
    FROM Producto
    WHERE id = NEW.idProducto
    FOR UPDATE;

    IF vStock IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El producto indicado no existe';
    ELSEIF NEW.unidades > vStock THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No hay stock suficiente para el producto';
    END IF;
END//

DROP TRIGGER IF EXISTS trg_linea_venta_stock_after_insert//
CREATE TRIGGER trg_linea_venta_stock_after_insert
AFTER INSERT ON LineaVenta
FOR EACH ROW
BEGIN
    UPDATE Producto
    SET stock = stock - NEW.unidades
    WHERE id = NEW.idProducto;

    UPDATE VentaProducto
    SET importe = (
        SELECT COALESCE(SUM(unidades * precioUnitario), 0)
        FROM LineaVenta
        WHERE idVenta = NEW.idVenta
    )
    WHERE id = NEW.idVenta;
END//

DROP TRIGGER IF EXISTS trg_linea_venta_stock_update//
CREATE TRIGGER trg_linea_venta_stock_update
BEFORE UPDATE ON LineaVenta
FOR EACH ROW
BEGIN
    DECLARE vStockDisponible INT;

    IF NEW.idProducto <> OLD.idProducto THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede cambiar el producto de una linea de venta';
    END IF;

    SELECT stock + OLD.unidades
    INTO vStockDisponible
    FROM Producto
    WHERE id = OLD.idProducto;

    IF NEW.unidades > vStockDisponible THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No hay stock suficiente para el producto';
    END IF;
END//

DROP TRIGGER IF EXISTS trg_linea_venta_stock_after_update//
CREATE TRIGGER trg_linea_venta_stock_after_update
AFTER UPDATE ON LineaVenta
FOR EACH ROW
BEGIN
    UPDATE Producto
    SET stock = stock + OLD.unidades - NEW.unidades
    WHERE id = NEW.idProducto;

    UPDATE VentaProducto
    SET importe = (
        SELECT COALESCE(SUM(unidades * precioUnitario), 0)
        FROM LineaVenta
        WHERE idVenta = NEW.idVenta
    )
    WHERE id = NEW.idVenta;
END//

DROP TRIGGER IF EXISTS trg_linea_venta_stock_delete//
CREATE TRIGGER trg_linea_venta_stock_delete
AFTER DELETE ON LineaVenta
FOR EACH ROW
BEGIN
    UPDATE Producto
    SET stock = stock + OLD.unidades
    WHERE id = OLD.idProducto;

    UPDATE VentaProducto
    SET importe = (
        SELECT COALESCE(SUM(unidades * precioUnitario), 0)
        FROM LineaVenta
        WHERE idVenta = OLD.idVenta
    )
    WHERE id = OLD.idVenta;
END//

DELIMITER ;