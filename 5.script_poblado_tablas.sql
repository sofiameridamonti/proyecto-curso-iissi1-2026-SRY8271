USE cineapolis_cinenova;

-- ATENCIÓN: este script elimina los datos existentes.
START TRANSACTION;

-- Limpieza previa de tablas en orden inverso de dependencia para re-ejecución limpia
DELETE FROM LineaVenta;
DELETE FROM VentaProducto;
DELETE FROM Entrada;
DELETE FROM Sesion;
DELETE FROM Butaca;
DELETE FROM Sala;
DELETE FROM Pelicula;
DELETE FROM Producto;
DELETE FROM Cliente;
DELETE FROM Trabajador;
DELETE FROM Persona;

-- -----------------------------------------------------------------------------
-- 1. POBLADO DE PERSONAS, CLIENTES Y TRABAJADORES (Jerarquía Vertical)
-- -----------------------------------------------------------------------------

-- Personas (IDs 1 a 6 para Clientes, IDs 7 a 12 para Trabajadores)
INSERT INTO Persona (id, nombre, email, fechaNacimiento) VALUES
-- Clientes
(1, 'Ana López', 'ana@ejemplo.com', '1998-05-12'),
(2, 'Pablo Ruiz', 'pablo@ejemplo.com', '2003-08-20'),
(3, 'Carmen Benítez', 'carmen.benitez@ejemplo.com', '1955-11-04'),
(4, 'David Salgado', 'david.salgado@ejemplo.com', '2001-02-14'),
(5, 'Elena Gómez', 'elena.gomez@ejemplo.com', '1992-09-30'),
(6, 'Javier Martínez', 'javier.martinez@ejemplo.com', '1960-01-18'),

-- Trabajadores
(7, 'María García', 'maria@ejemplo.com', '1990-03-15'),
(8, 'Carlos Martín', 'carlos@ejemplo.com', '1995-07-21'),
(9, 'Roberto Fernández', 'roberto.fernandez@ejemplo.com', '1988-12-05'),
(10, 'Laura Alonso', 'laura.alonso@ejemplo.com', '1997-04-22'),
(11, 'Diego Torres', 'diego.torres@ejemplo.com', '1991-08-10'),
(12, 'Lucía Navarro', 'lucia.navarro@ejemplo.com', '1985-06-03');

-- Subclase Cliente (Hereda idPersona de Persona)
INSERT INTO Cliente (id, idPersona, puntos, tipo) VALUES
(1, 1, 50, 'NORMAL'),
(2, 2, 20, 'ESTUDIANTE'),
(3, 3, 110, 'MAYOR_65'),
(4, 4, 15, 'ESTUDIANTE'),
(5, 5, 85, 'NORMAL'),
(6, 6, 140, 'MAYOR_65');

-- Subclase Trabajador (Hereda idPersona de Persona)
INSERT INTO Trabajador (id, idPersona, tipo) VALUES
(7, 7, 'TAQUILLERO'),
(8, 8, 'TIENDA'),
(9, 9, 'GERENTE'),
(10, 10, 'TAQUILLERO'),
(11, 11, 'PROYECCIONISTA'),
(12, 12, 'ACOMODADOR');

-- -----------------------------------------------------------------------------
-- 2. POBLADO DE PELÍCULAS
-- -----------------------------------------------------------------------------
INSERT INTO Pelicula (id, titulo, duracion, genero, fechaEstreno, fechaFin) VALUES
(1, 'Viaje a Marte', 120, 'Ciencia ficción', '2026-10-20', '2026-12-15'),
(2, 'El misterio del bosque', 105, 'Aventura', '2026-11-01', '2026-12-20'),
(3, 'Risas en Montequinto', 95, 'Comedia', '2026-10-15', '2026-12-10'),
(4, 'Sombras en la Noche', 135, 'Terror', '2026-11-05', '2026-12-30'),
(5, 'Galaxia Perdida: El Origen', 150, 'Ciencia ficción', '2026-12-20', '2027-02-15'), -- Próximo estreno (RG1-RF-08)
(6, 'Aventura Polar 3D', 110, 'Animación', '2026-11-15', '2027-01-10');

-- -----------------------------------------------------------------------------
-- 3. POBLADO DE SALAS Y BUTACAS
-- -----------------------------------------------------------------------------
INSERT INTO Sala (id, numSala, capacidad, tipo) VALUES
(1, 1, 50, 'BASICA'),
(2, 2, 30, 'SUPER_PREMIUM'),
(3, 3, 40, '3D');

-- Butacas para Sala 1 (BÁSICA)
INSERT INTO Butaca (id, idSala, fila, numero) VALUES
(1, 1, 'A', 1),
(2, 1, 'A', 2),
(3, 1, 'A', 3),
(4, 1, 'A', 4),
(5, 1, 'B', 1),
(6, 1, 'B', 2);

-- Butacas para Sala 2 (SUPER_PREMIUM)
INSERT INTO Butaca (id, idSala, fila, numero) VALUES
(7, 2, 'A', 1),
(8, 2, 'A', 2),
(9, 2, 'B', 1);

-- Butacas para Sala 3 (3D)
INSERT INTO Butaca (id, idSala, fila, numero) VALUES
(10, 3, 'A', 1),
(11, 3, 'A', 2);

-- -----------------------------------------------------------------------------
-- 4. POBLADO DE SESIONES
-- -----------------------------------------------------------------------------
INSERT INTO Sesion (id, idPelicula, idSala, fecha, hora) VALUES
(1, 1, 1, '2026-11-10', '17:00:00'), -- SE01 (Escenario 1)
(2, 1, 1, '2026-11-10', '20:00:00'), -- SE02 (Escenario 1)
(3, 2, 2, '2026-11-12', '19:00:00'), -- SE03 (Escenario 2 - Superpremium)
(4, 3, 1, '2026-11-12', '22:00:00'),
(5, 6, 3, '2026-11-15', '18:30:00');

-- -----------------------------------------------------------------------------
-- 5. POBLADO DE ENTRADAS
-- -----------------------------------------------------------------------------
INSERT INTO Entrada (id, precio, descuento, fechaHoraCompra, idSesion, idButaca, idCliente, idTrabajador) VALUES
-- Escenario 1
(1, 8.00, 0.00, '2026-11-10 16:40:00', 1, 1, 1, 7), -- E01: SE01, B01 (Sala 1 A-1), Ana López (C01), María García (T01)
(2, 8.00, 2.00, '2026-11-10 16:45:00', 1, 2, 2, 7), -- E02: SE01, B02 (Sala 1 A-2), Pablo Ruiz (C02 - Estudiante), María García (T01)
(3, 8.00, 0.00, '2026-11-10 19:45:00', 2, 1, 1, 7), -- E03: SE02, B01 (Sala 1 A-1), Ana López (C01), María García (T01)

-- Escenario 2
(4, 15.00, 0.00, '2026-11-12 18:45:00', 3, 7, 1, 7), -- E04: SE03, B04 (Sala 2 A-1, Superpremium), Ana López (C01), María García (T01)

-- Entradas adicionales de prueba
(5, 9.50, 2.50, '2026-11-15 18:00:00', 5, 10, 3, 10); -- E05: SE05, B10 (Sala 3 A-1), Carmen Benítez (C03 - Mayor 65), Laura Alonso (T04)

-- -----------------------------------------------------------------------------
-- 6. POBLADO DE PRODUCTOS DE TIENDA
-- -----------------------------------------------------------------------------
INSERT INTO Producto (id, nombre, descripcion, precio, stock) VALUES
(1, 'Palomitas grandes', 'Cubo de palomitas grande recién hechas', 5.00, 40), -- PR01
(2, 'Refresco', 'Refresco de 500 ml a elegir', 3.00, 60),                       -- PR02
(3, 'Palomitas medianas', 'Cubo de palomitas mediano', 4.00, 35),
(4, 'Agua mineral', 'Botella de agua mineral 500 ml', 2.00, 100),
(5, 'Chocolate', 'Barrita de chocolate con leche 100g', 2.50, 50),
(6, 'Nachos con queso', 'Bandeja de nachos con salsa de queso caliente', 4.50, 25);

-- -----------------------------------------------------------------------------
-- 7. POBLADO DE VENTAS DE PRODUCTOS Y LÍNEAS DE VENTA
-- -----------------------------------------------------------------------------
INSERT INTO VentaProducto (id, fechaHora, estado, idTrabajador, idEntrada) VALUES
-- V01 (Escenario 2: Pedido en Butaca Sala Superpremium asociada a E04)
(1, '2026-11-12 18:45:00', 'EN_PREPARACIÓN', 8, 4), -- Carlos Martín (T02 - Tienda), Entrada E04

-- Ventas directas de tienda (Sin entrada asociada)
(2, '2026-11-10 16:50:00', 'ENTREGADO', 8, NULL),
(3, '2026-11-12 21:45:00', 'PENDIENTE', 8, NULL);

-- Líneas de Venta para V01 (Escenario 2)
INSERT INTO LineaVenta (idVenta, idProducto, unidades, precioUnitario) VALUES
(1, 1, 1, 5.00), -- 1 Palomitas grandes x 5.00 € = 5.00 €
(1, 2, 2, 3.00); -- 2 Refrescos x 3.00 € = 6.00 € (Total Venta 1 = 11.00 €)

-- Líneas de Venta adicionales
INSERT INTO LineaVenta (idVenta, idProducto, unidades, precioUnitario) VALUES
(2, 3, 1, 4.00), -- 1 Palomitas medianas x 4.00 €
(2, 2, 1, 3.00), -- 1 Refresco x 3.00 €
(2, 4, 1, 1.00), -- 1 Agua x 1.00 €
(3, 6, 1, 4.50), -- 1 Nachos x 4.50 €
(3, 5, 1, 2.50); -- 1 Chocolate x 2.50 €

-- RN-05: recalcular los importes a partir de las líneas registradas.
UPDATE VentaProducto v
SET importe = (SELECT COALESCE(SUM(l.unidades * l.precioUnitario), 0)
               FROM LineaVenta l WHERE l.idVenta = v.id);

COMMIT;
