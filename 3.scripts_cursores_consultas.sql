USE cineapolis_cinenova;

DROP VIEW IF EXISTS VistaDetallePedidos;
DROP VIEW IF EXISTS VistaDisponibilidadButacas;
DROP VIEW IF EXISTS VistaCartelera;

-- Peliculas con sus sesiones y salas para consultar la cartelera por fecha.
CREATE VIEW VistaCartelera AS
SELECT
    s.id AS idSesion,
    s.fecha,
    s.hora,
    p.id AS idPelicula,
    p.titulo,
    p.duracion,
    p.genero,
    p.fechaEstreno,
    p.fechaFin,
    sa.id AS idSala,
    sa.numSala,
    sa.tipo AS tipoSala
FROM Sesion AS s
JOIN Pelicula AS p ON p.id = s.idPelicula
JOIN Sala AS sa ON sa.id = s.idSala;

-- Una fila por butaca y sesion; la disponibilidad depende de sus entradas.
CREATE VIEW VistaDisponibilidadButacas AS
SELECT
    s.id AS idSesion,
    s.fecha,
    s.hora,
    sa.id AS idSala,
    sa.numSala,
    b.id AS idButaca,
    b.fila,
    b.numero,
    CASE
        WHEN e.id IS NULL THEN 'LIBRE'
        ELSE 'OCUPADA'
    END AS disponibilidad
FROM Sesion AS s
JOIN Sala AS sa ON sa.id = s.idSala
JOIN Butaca AS b ON b.idSala = sa.id
LEFT JOIN Entrada AS e --para conservar todas las butacas, aunque no tengan entrada asociada
    ON e.idSesion = s.id
   AND e.idButaca = b.id;

-- Incluye ventas sin lineas gracias a los LEFT JOIN.
CREATE VIEW VistaDetallePedidos AS
SELECT
    vp.id AS idVenta,
    vp.fechaHora,
    vp.importe,
    vp.estado,
    vp.idTrabajador,
    vp.idEntrada,
    lv.id AS idLinea,
    lv.idProducto,
    pr.nombre AS producto,
    lv.unidades,
    lv.precioUnitario,
    lv.unidades * lv.precioUnitario AS subtotal,
    e.idSesion,
    e.idButaca,
    se.fecha AS fechaSesion,
    se.hora AS horaSesion,
    se.idSala,
    sa.numSala,
    sa.tipo AS tipoSala,
    se.idPelicula,
    pe.titulo AS pelicula
FROM VentaProducto AS vp
LEFT JOIN LineaVenta AS lv ON lv.idVenta = vp.id
LEFT JOIN Producto AS pr ON pr.id = lv.idProducto
LEFT JOIN Entrada AS e ON e.id = vp.idEntrada
LEFT JOIN Sesion AS se ON se.id = e.idSesion
LEFT JOIN Sala AS sa ON sa.id = se.idSala
LEFT JOIN Pelicula AS pe ON pe.id = se.idPelicula;

-- Valores simulados que son utilizados en algunas consultas.
SET @fechaCartelera = '2026-11-10';
SET @idPelicula = 1;
SET @idSesion = 1;
SET @idCliente = 1;
SET @idTrabajador = 7;
SET @desde = '2026-11-10';
SET @hasta = '2026-11-15';
SET @estadoPedido = 'PENDIENTE';

-- RF-01: cartelera para una fecha.
SELECT
    idSesion,
    idPelicula,
    titulo,
    duracion,
    genero,
    idSala,
    numSala,
    tipoSala,
    fecha,
    hora
FROM VistaCartelera
WHERE fecha = @fechaCartelera
ORDER BY hora, titulo;

-- RF-02: sesiones futuras de una pelicula.
SELECT
    idSesion,
    titulo,
    fecha,
    hora,
    idSala,
    numSala,
    tipoSala
FROM VistaCartelera
WHERE idPelicula = @idPelicula
  AND TIMESTAMP(fecha, hora) >= CURRENT_TIMESTAMP
ORDER BY fecha, hora;

-- RF-03: butacas disponibles de una sesion.
SELECT idButaca, fila, numero
FROM VistaDisponibilidadButacas
WHERE idSesion = @idSesion
  AND disponibilidad = 'LIBRE'
ORDER BY fila, numero;

-- RF-04: historial de entradas de un cliente.
SELECT
    e.id AS idEntrada,
    p.titulo AS pelicula,
    s.fecha AS fechaSesion,
    s.hora AS horaSesion,
    b.fila,
    b.numero AS butaca,
    e.precio,
    e.descuento,
    e.precio - e.descuento AS importeFinal,
    e.fechaHoraCompra
FROM Entrada AS e
JOIN Sesion AS s ON s.id = e.idSesion
JOIN Pelicula AS p ON p.id = s.idPelicula
JOIN Butaca AS b ON b.id = e.idButaca
WHERE e.idCliente = @idCliente
ORDER BY e.fechaHoraCompra DESC, e.id DESC;

-- RF-05: entradas vendidas por un trabajador en un intervalo inclusivo.
SELECT
    e.id AS idEntrada,
    p.titulo AS pelicula,
    s.fecha AS fechaSesion,
    s.hora AS horaSesion,
    e.precio,
    e.descuento,
    e.precio - e.descuento AS importeFinal,
    e.fechaHoraCompra
FROM Entrada AS e
JOIN Sesion AS s ON s.id = e.idSesion
JOIN Pelicula AS p ON p.id = s.idPelicula
WHERE e.idTrabajador = @idTrabajador
  AND e.fechaHoraCompra >= @desde
  AND e.fechaHoraCompra < DATE_ADD(@hasta, INTERVAL 1 DAY)
ORDER BY e.fechaHoraCompra, e.id;

-- RF-06: inventario de productos.
SELECT id, nombre, descripcion, precio, stock
FROM Producto
ORDER BY stock ASC;

-- RF-07: pedidos asociados a entradas de sesiones en salas Superpremium.
SELECT
    idVenta,
    estado,
    fechaHora,
    pelicula,
    fechaSesion,
    horaSesion,
    numSala,
    idEntrada,
    producto,
    unidades,
    precioUnitario,
    subtotal
FROM VistaDetallePedidos
WHERE tipoSala = 'SUPER_PREMIUM'
  AND idEntrada IS NOT NULL
ORDER BY fechaHora, idVenta, idLinea;

-- RF-08: peliculas cuyo estreno es posterior al dia actual.
SELECT id, titulo, genero, fechaEstreno
FROM Pelicula
WHERE fechaEstreno > CURRENT_DATE
ORDER BY fechaEstreno, titulo;

-- RF-09: productos vendidos en el intervalo, ordenados por unidades e importe.
SELECT
    pr.id AS idProducto,
    pr.nombre AS producto,
    SUM(lv.unidades) AS unidadesVendidas,
    SUM(lv.unidades * lv.precioUnitario) AS importeGenerado
FROM LineaVenta AS lv
JOIN VentaProducto AS vp ON vp.id = lv.idVenta
JOIN Producto AS pr ON pr.id = lv.idProducto
WHERE vp.fechaHora >= @desde
  AND vp.fechaHora < DATE_ADD(@hasta, INTERVAL 1 DAY)
GROUP BY pr.id, pr.nombre
ORDER BY unidadesVendidas DESC, importeGenerado DESC, pr.nombre;

-- RF-10: pedidos con el estado seleccionado y sus productos.
SELECT
    idVenta,
    fechaHora,
    importe,
    estado,
    idEntrada,
    producto,
    unidades,
    precioUnitario,
    subtotal
FROM VistaDetallePedidos
WHERE estado = @estadoPedido
ORDER BY fechaHora, idVenta, idLinea;