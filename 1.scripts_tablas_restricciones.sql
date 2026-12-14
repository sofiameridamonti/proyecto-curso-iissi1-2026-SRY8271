DROP TABLE IF EXISTS LineaVenta;
DROP TABLE IF EXISTS VentaProducto;
DROP TABLE IF EXISTS Entrada;
DROP TABLE IF EXISTS Sesion;
DROP TABLE IF EXISTS Butaca;
DROP TABLE IF EXISTS Sala;
DROP TABLE IF EXISTS Pelicula;
DROP TABLE IF EXISTS Producto;
DROP TABLE IF EXISTS Cliente;
DROP TABLE IF EXISTS Trabajador;
DROP TABLE IF EXISTS Persona;

CREATE TABLE Pelicula (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(150) NOT NULL,
    duracion INT NOT NULL,              -- Duración en minutos
    genero VARCHAR(50) NOT NULL,
    fechaEstreno DATE NOT NULL,
    fechaFin DATE,                 -- Fecha fin de exhibición (opcional)

    CONSTRAINT chk_pelicula_duracion CHECK (duracion > 0),
    CONSTRAINT chk_pelicula_fechas CHECK (fechaFin IS NULL OR fechaFin >= fechaEstreno)
); 

-- -----------------------------------------------------------------------------
-- 2. TABLA: Sala
-- Requisito de Información: R.I.02
-- -----------------------------------------------------------------------------
CREATE TABLE Sala (
    id INT PRIMARY KEY AUTO_INCREMENT,
    numSala INT NOT NULL,
    capacidad INT NOT NULL,
    tipo ENUM('BASICA', '3D', 'SUPER_PREMIUM') NOT NULL DEFAULT 'BASICA',

    CONSTRAINT uk_sala_numSala UNIQUE (numSala),
    CONSTRAINT chk_sala_numSala CHECK (numSala > 0),
    CONSTRAINT chk_sala_capacidad CHECK (capacidad > 0)
) ;

-- -----------------------------------------------------------------------------
-- 3. TABLA: Butaca
-- Requisito de Información: R.I.03
-- Relación de composición con Sala: 1 Sala compuesta por 1..* Butacas
-- Nota: En el modelo conceptual el atributo '/estadoButaca' es derivado
--       (se calcula dinámicamente según la ocupación en cada sesión).
-- -----------------------------------------------------------------------------
CREATE TABLE Butaca (
    id INT PRIMARY KEY AUTO_INCREMENT,
    idSala INT NOT NULL,
    fila VARCHAR(5) NOT NULL,
    numero INT NOT NULL,

    CONSTRAINT uk_butaca_sala_fila_numero UNIQUE (idSala, fila, numero),	-- COMPROBAR
    CONSTRAINT chk_butaca_numero CHECK (numero > 0),
    
    FOREIGN KEY (idSala) REFERENCES Sala(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- -----------------------------------------------------------------------------
-- 4. TABLA: Sesion
-- Requisito de Información: R.I.04
-- Asociaciones: Pelicula (1) contiene (0..*) Sesión; Sala (1) reproduce (0..*) Sesión
-- RN-03: No se pueden solapar sesiones en una sala (restricción temporal reforzada por Trigger)
-- -----------------------------------------------------------------------------
CREATE TABLE Sesion (
    id INT PRIMARY KEY AUTO_INCREMENT,
    idPelicula INT NOT NULL,
    idSala INT NOT NULL,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,

   
    CONSTRAINT uk_sesion_sala_fecha_hora UNIQUE (idSala, fecha, hora),
    
    FOREIGN KEY (idPelicula) REFERENCES Pelicula(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (idSala) REFERENCES Sala(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- -----------------------------------------------------------------------------
-- 5. TABLA: Persona (Superclase para Cliente y Trabajador)
-- Requisitos de Información: R.I.06, R.I.07
-- Estrategia de transformación: Tabla por superclase y subclases (vertical).
-- Garantiza 3FN, evita valores nulos y centraliza datos comunes de personas.
-- -----------------------------------------------------------------------------
CREATE TABLE Persona (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    fechaNacimiento DATE NOT NULL,

    CONSTRAINT uk_persona_email UNIQUE (email),
    CONSTRAINT chk_persona_email CHECK (email LIKE '%_@__%.__%')
);

-- -----------------------------------------------------------------------------
-- 6. TABLA: Cliente (Subclase de Persona)
-- Requisito de Información: R.I.06
-- -----------------------------------------------------------------------------
CREATE TABLE Cliente (
		id INT PRIMARY KEY AUTO_INCREMENT,
    idPersona INT NOT NULL,
    puntos INT NOT NULL DEFAULT 0,
    tipo ENUM('NORMAL', 'ESTUDIANTE', 'MAYOR_65') NOT NULL DEFAULT 'NORMAL',

    CONSTRAINT chk_cliente_puntos CHECK (puntos >= 0),
    FOREIGN KEY (idPersona) REFERENCES Persona(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- -----------------------------------------------------------------------------
-- 7. TABLA: Trabajador (Subclase de Persona)
-- Requisito de Información: R.I.07
-- -----------------------------------------------------------------------------
CREATE TABLE Trabajador (
	id INT PRIMARY KEY AUTO_INCREMENT,
    idPersona INT NOT NULL,
    tipo ENUM('TAQUILLERO', 'TIENDA', 'LIMPIADOR', 'PROYECCIONISTA', 'ACOMODADOR', 'GERENTE') NOT NULL,
    
    FOREIGN KEY (idPersona) REFERENCES Persona(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ;

-- -----------------------------------------------------------------------------
-- 8. TABLA: Entrada
-- Requisito de Información: R.I.05
-- Reglas de negocio:
--   RN-01: Una butaca no puede estar reservada dos veces en la misma sesión (uk_entrada_sesion_butaca).
--   RN-07: El descuento se calcula según el tipo de cliente en el trigger de Entrada;
--          los CHECK validan que el precio y el descuento sean válidos.
--   RN-02: La butaca debe pertenecer a la sala de la sesión (validación por Trigger en script 4).
-- -----------------------------------------------------------------------------
CREATE TABLE Entrada (
    id INT PRIMARY KEY AUTO_INCREMENT,
    precio DECIMAL(6,2) NOT NULL,
    descuento DECIMAL(6,2) NOT NULL DEFAULT 0.00,
    fechaHoraCompra DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    idSesion INT NOT NULL,
    idButaca INT NOT NULL,
    idCliente INT NOT NULL,
    idTrabajador INT NOT NULL,

    CONSTRAINT uk_entrada_sesion_butaca UNIQUE (idSesion, idButaca),
    CONSTRAINT chk_entrada_precio CHECK (precio >= 0),
    CONSTRAINT chk_entrada_descuento CHECK (descuento >= 0 AND descuento <= precio),
    
    FOREIGN KEY (idSesion) REFERENCES Sesion(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (idButaca) REFERENCES Butaca(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (idCliente) REFERENCES Cliente(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (idTrabajador) REFERENCES Trabajador(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ;

-- -----------------------------------------------------------------------------
-- 9. TABLA: Producto
-- Requisito de Información: R.I.08
-- Reglas de negocio:
--   RN-04: El stock no puede ser negativo.
-- -----------------------------------------------------------------------------
CREATE TABLE Producto (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT NULL,
    precio DECIMAL(6,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,

    CONSTRAINT chk_producto_precio CHECK (precio >= 0),
    CONSTRAINT chk_producto_stock CHECK (stock >= 0)
);

-- -----------------------------------------------------------------------------
-- 10. TABLA: VentaProducto
-- Requisito de Información: R.I.09
-- Reglas de negocio:
--   RN-05: El importe es un atributo derivado (/importe) calculado a partir de sus líneas.
--   RN-06: Si idEntrada IS NOT NULL, debe corresponder a una sala SUPER_PREMIUM (controlado por Trigger).
-- -----------------------------------------------------------------------------
CREATE TABLE VentaProducto (
    id INT PRIMARY KEY AUTO_INCREMENT,
    fechaHora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    importe DECIMAL(7,2) NOT NULL DEFAULT 0.00,
    estado ENUM('PENDIENTE', 'EN_PREPARACIÓN', 'ENTREGADO') NOT NULL DEFAULT 'PENDIENTE',
    idTrabajador INT NOT NULL,
    idEntrada INT,                 -- 0..1 (opcional, servicio a butaca en sala Superpremium)
   
    CONSTRAINT chk_ventaproducto_importe CHECK (importe >= 0),
    
    FOREIGN KEY (idTrabajador) REFERENCES Trabajador(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (idEntrada) REFERENCES Entrada(id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

-- -----------------------------------------------------------------------------
-- 11. TABLA: LineaVenta (Clase asociación entre VentaProducto y Producto)
-- Requisito de Información: R.I.10
-- Reglas de negocio:
--   RN-04 / RN-05: Unidades positivas y precio unitario no negativo.
-- -----------------------------------------------------------------------------
CREATE TABLE LineaVenta (
	id INT PRIMARY KEY AUTO_INCREMENT,
    idVenta INT NOT NULL,
    idProducto INT NOT NULL,
    unidades INT NOT NULL,
    precioUnitario DECIMAL(6,2) NOT NULL,

    CONSTRAINT chk_lineaventa_unidades CHECK (unidades > 0),
    CONSTRAINT chk_lineaventa_precioUnitario CHECK (precioUnitario >= 0),
    
    FOREIGN KEY (idVenta) REFERENCES VentaProducto(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (idProducto) REFERENCES Producto(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);