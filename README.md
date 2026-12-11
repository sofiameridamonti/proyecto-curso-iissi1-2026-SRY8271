# Cineápolis CINENOVA

## Miembros del grupo L3-G3 

1. Navarro Blázquez, Reyes
2. Mérida Montiel, Sofía
3. Loza Martínez, Nicolás


## 1. Introducción al problema

Cineápolis Cinenova es un cine que recién abre sus puertas en Montequinto.
Entre las gestiones y los retoques de última hora, se han visto obligados a iniciar con su apertura sin tener un medio online con el que comunicarse con el cliente.

Nuestro objetivo es diseñar un sistema de información centrado en la gestión de ventas de entradas y otros servicios de los que puedan disfrutar los clientes de Cineápolis. La herramienta integrará la información de películas, sesiones, entradas, productos de tienda y personal, buscando eliminar errores operativos, estructurar el trabajo diario y ofrecer un servicio ágil a los clientes.


## 2. Glosario de términos

- Butaca: Asiento perteneciente a una sala del cine, identificado por su fila y número. Cada butaca tiene un estado que permite conocer sus condiciones de uso.

- Cartelera: Conjunto de películas que cuentan con sesiones programadas en el cine durante una fecha o periodo determinado.

- Entrada: Registro que representa el acceso de un cliente a una sesión concreta. Contiene información como el precio, el descuento aplicado y la butaca asignada.

- Estreno: Fecha a partir de la cual una película comienza su exhibición en el cine.

- Historial de entradas: Conjunto de entradas adquiridas por un cliente, que permite consultar las películas y sesiones a las que ha asistido o tiene previsto asistir.

- Inventario: Conjunto de productos disponibles en la tienda del cine, junto con la información de sus precios y existencias.

- Puntos: Beneficios acumulados por un cliente y registrados en el sistema para su posible utilización en programas de fidelización.

- Sala 3D: Sala equipada para la proyección de películas en tres dimensiones.

- Sala básica: Sala convencional del cine destinada a la proyección de películas.

- Sala Superpremium: Sala que ofrece servicios adicionales a los de una sala convencional, como la posibilidad de solicitar productos de la tienda para recibirlos en la butaca.

- Sesión: Proyección programada de una película en una sala determinada, en una fecha y hora concretas.

- Stock: Cantidad de unidades disponibles de un producto en la tienda del cine.

- Tipo de sala: Clasificación de las salas según sus características y servicios: básica, 3D o Superpremium.

- Tipo de trabajador: Clasificación del personal según las funciones que desempeña en el cine, como taquillero, trabajador de tienda, limpiador, proyeccionista o acomodador.


## 3. Visión general del sistema

### 3.1. Requisitos generales

#### R.G.01. Gestión de películas y cartelera

El sistema deberá permitir gestionar la información de las películas del cine, así como organizar la cartelera actual y los próximos estrenos, facilitando a los clientes la consulta de las películas disponibles.

#### R.G.02. Gestión de salas y sesiones

El sistema deberá permitir gestionar las salas del cine, sus características y sus butacas, así como la programación de sesiones, para organizar correctamente las proyecciones y controlar su disponibilidad.

#### R.G.03. Gestión de entradas y clientes

El sistema deberá permitir gestionar la venta de entradas, la asignación de butacas y la información de los clientes, incluyendo los descuentos y beneficios correspondientes a su tipo de cliente, para facilitar la compra y el control de las entradas vendidas.

#### R.G.04. Gestión de trabajadores

El sistema deberá permitir gestionar la información de los trabajadores del cine y sus diferentes funciones, así como llevar un registro de las ventas realizadas por cada uno, para facilitar la organización y supervisión de su actividad.

#### R.G.05. Gestión de tienda y pedidos Superpremium

El sistema deberá permitir gestionar el inventario de productos, registrar sus ventas y controlar los pedidos asociados a entradas de salas Superpremium, para facilitar la venta de productos y su entrega a los clientes.


### 3.2. Usuarios del sistema
#### U.S.01. Cliente

Persona que utiliza el sistema para consultar la cartelera, los próximos estrenos, las sesiones disponibles y la disponibilidad de butacas. También puede consultar su historial de entradas adquiridas.
   
#### U.S.02. Taquillero

Trabajador encargado de la venta de entradas del cine. Utiliza el sistema para consultar las sesiones programadas, comprobar la disponibilidad de butacas y gestionar las entradas de los clientes.

#### U.S.03. Trabajador de tienda

Trabajador encargado de la venta de productos de la tienda del cine. Utiliza el sistema para consultar el inventario, controlar las existencias y revisar los pedidos de productos, incluidos los asociados a las entradas de salas Superpremium.

#### U.S.04. Gerente

Responsable de supervisar el funcionamiento del cine. Utiliza el sistema para consultar las ventas de entradas realizadas por los trabajadores, analizar los productos más vendidos y controlar la actividad general del establecimiento.

#### U.S.05. Administrador del sistema (informático)

Personal técnico encargado del mantenimiento y correcto funcionamiento del sistema de información del cine. Se encarga de administrar los usuarios y sus permisos, realizar copias de seguridad, resolver incidencias técnicas y supervisar el funcionamiento de la base de datos, para garantizar la seguridad, disponibilidad y continuidad del sistema.


## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

#### RG1-RF-01. Consultar la cartelera
Como cliente quiero consultar las películas que tengan sesiones programadas en una fecha seleccionada para elegir qué película ver.

#### RG1-RF-02. Consultar las sesiones de una película
Como cliente quiero consultar las sesiones disponibles de una película que haya seleccionado de la cartelera, mostrando sus horarios y salas, para elegir la sesión que mejor me convenga.

#### RG2-RF-03. Consultar la disponibilidad de butacas de una sesión
Como cliente quiero consultar las butacas disponibles para la sesión que he elegido, mostrando su fila y número, para seleccionar el asiento que mejor me convenga.

#### RG3-RF-04. Consultar el historial de entradas de un cliente
Como cliente quiero consultar las entradas que he adquirido, mostrando la película, fecha y hora de la sesión, precio y descuento aplicado, para llevar un registro de mis compras. (proximas).

#### RG4-RF-05. Consultar las ventas de entradas realizadas por un trabajador
Como gerente quiero consultar las entradas vendidas por un taquillero durante un intervalo de fechas, mostrando la película, sesión, precio y descuento de cada entrada, para llevar un control de las ventas realizadas por cada trabajador.

#### RG5-RF-06. Consultar el inventario de productos
Como trabajador de tienda quiero consultar los productos disponibles en la tienda, mostrando su nombre, precio y existencias, para detectar los productos que necesitan reponerse.

#### RG5-RF-07. Consultar los pedidos asociados a entradas Superpremium
Como trabajador de tienda quiero consultar los pedidos de productos asociados a entradas de sesiones celebradas en salas Superpremium, mostrando la película, fecha y hora de la sesión, los productos solicitados y sus cantidades, para preparar y gestionar los pedidos que deben entregarse en la sala.

#### RG1-RF-08. Consultar los próximos estrenos
Como cliente quiero consultar las películas cuya fecha de estreno sea posterior a la fecha actual, mostrando su título, género y fecha de estreno, para conocer las películas que llegarán próximamente al cine.

#### RG5-RF-09. Consultar los productos más vendidos
Como gerente quiero consultar los productos más vendidos durante un intervalo de fechas, mostrando las unidades vendidas y el importe generado por cada producto, para identificar los productos con mayor demanda.

#### RG5-RF-10. Consultar el estado de los pedidos
Como trabajador de tienda quiero consultar los pedidos de productos según su estado (pendiente, en preparación o entregado), mostrando la fecha y hora de cada pedido y los productos incluidos, para organizar la preparación y entrega de los pedidos.



#### 4.1.1. Requisitos de información

##### R.I.01. Información de las películas
Como gerente quiero que el sistema almacene la información de las películas, incluyendo su:
- título
- duración
- género
- fecha de estreno
- fecha de fin de exhibición

para gestionar el catálogo de películas del cine.

##### R.I.02. Información de las salas
Como gerente quiero que el sistema almacene la información de las salas, incluyendo su:
- número
- capacidad
- tipo de sala (BÁSICA, 3D, SUPER_PREMIUM)

para conocer las características de los espacios disponibles para las proyecciones.

##### R.I.03. Información de las butacas
Como taquillero quiero que el sistema almacene la información de las butacas de cada sala, incluyendo su:
- fila
- número
- estado (LIBRE, OCUPADA)

para identificar los asientos y conocer sus características.

##### R.I.04. Información de las sesiones
Como gerente quiero que el sistema almacene las sesiones programadas, incluyendo su:
- fecha
- hora
- película
- sala asignada

para organizar la programación de las proyecciones del cine.

##### R.I.05. Información de las entradas
Como taquillero quiero que el sistema almacene la información de las entradas vendidas, incluyendo su:
- precio
- descuento aplicado
- sesión
- butaca
- trabajador que realizó la venta
- cliente que realiza la compra

para llevar un registro de las entradas y los asientos reservados.

##### R.I.06. Información de los clientes (hereda de Persona)
Como gerente quiero que el sistema almacene la información de los clientes. Al ser una **Persona**, compartirá los datos básicos comunes:
- nombre
- email (correo electrónico)
- fecha de nacimiento

Y además, almacenará sus datos específicos como cliente:
- puntos acumulados
- tipo de cliente (NORMAL, ESTUDIANTE, MAYOR_65)

para identificar a los clientes y gestionar sus posibles beneficios.

##### R.I.07. Información de los trabajadores (hereda de Persona)
Como gerente quiero que el sistema almacene la información de los trabajadores. Al ser una **Persona**, compartirá los datos básicos comunes:
- nombre
- email (correo electrónico)
- fecha de nacimiento

Y además, almacenará sus datos específicos como trabajador:
- tipo de trabajador (TAQUILLERO, TIENDA, LIMPIADOR, PROYECCIONISTA, ACOMODADOR, GERENTE)

para identificar al personal y conocer las funciones que desempeña en el cine.

##### R.I.08. Información de los productos
Como trabajador de tienda quiero que el sistema almacene la información de los productos disponibles, incluyendo su:
- nombre
- descripción
- precio
- stock

para gestionar las existencias de la tienda del cine.

##### R.I.09. Información de las ventas de productos (VentaProducto)
Como trabajador de tienda quiero que el sistema almacene la información de las **Ventas de Productos** (anteriormente referidas genéricamente como pedidos), incluyendo su:
- fecha y hora
- importe total
- estado (PENDIENTE, EN_PREPARACIÓN, ENTREGADO)
- trabajador responsable
- entrada asociada (si corresponde a un servicio en butaca)

para llevar un registro centralizado de las operaciones de tienda realizadas.

##### R.I.10. Información de las líneas de venta (LineaVenta)
Como trabajador de tienda quiero que el sistema almacene el detalle de cada VentaProducto a través de sus **Líneas de Venta**, especificando:
- el producto incluido
- las unidades adquiridas
- el precio unitario aplicado

para conocer el desglose exacto de cada operación y permitir el cálculo correcto de su importe total.



#### 4.1.2. Reglas de negocio
##### RN-01. Una butaca no puede estar reservada dos veces en la misma sesión

Una misma butaca no podrá estar asociada a más de una entrada para una misma sesión. Sin embargo, podrá reservarse para sesiones diferentes.

**Prueba de aceptación**
- Comprobar que se puede registrar una entrada para una butaca que esté disponible en una sesión. 
Resultado esperado: la operación se realiza correctamente.
- Intentar registrar otra entrada para la misma butaca y la misma sesión. 
Resultado esperado: el sistema rechaza la operación.
- Comprobar que esa misma butaca puede reservarse para otra sesión diferente. 
Resultado esperado: la operación se realiza correctamente.

##### RN-02. Las entradas deben corresponder a butacas de la sala asignada

Toda entrada deberá estar asociada a una butaca que pertenezca a la sala donde se celebra la sesión correspondiente.

**Prueba de aceptación**
- Intentar registrar una entrada para una sesión utilizando una butaca perteneciente a la sala asignada. 
Resultado esperado: la operación se realiza correctamente.
- Intentar registrar una entrada utilizando una butaca de una sala diferente. 
Resultado esperado: el sistema rechaza la operación.

##### RN-03. No se pueden programar sesiones solapadas en una misma sala

No podrán programarse dos sesiones en una misma sala si sus horarios se solapan, teniendo en cuenta la duración de las películas proyectadas.

**Prueba de aceptación**
- Programar una sesión en una sala a las 17:00 para una película de 120 minutos. 
Resultado esperado: la sesión se registra correctamente si no existe ningún conflicto.
- Intentar programar otra sesión en esa misma sala a las 18:00 del mismo día. 
Resultado esperado: el sistema rechaza la operación porque los horarios se solapan.
- Programar una segunda sesión en la misma sala a las 19:00.
Resultado esperado: la operación se realiza correctamente, al no existir solapamiento.
- Comprobar que dos salas distintas pueden tener sesiones a la misma hora. 
Resultado esperado: ambas sesiones se registran correctamente.

##### RN-04. No se pueden vender más unidades de un producto que las disponibles

La cantidad de unidades vendidas de un producto no podrá superar su stock disponible. Además, el stock no podrá ser negativo.

**Prueba de aceptación**
- Registrar un producto con 10 unidades disponibles e intentar vender 4. 
Resultado esperado: la venta se realiza correctamente y quedan 6 unidades.
- Intentar vender 7 unidades del mismo producto. 
Resultado esperado: el sistema rechaza la operación porque no hay suficientes existencias.
- Intentar establecer un stock negativo para un producto. 
Resultado esperado: el sistema rechaza la operación.

##### RN-05. El importe de una venta de productos debe calcularse correctamente

El importe total de una venta de productos deberá ser igual a la suma de los importes de sus líneas de venta. Cada línea se calculará multiplicando las unidades adquiridas por su precio unitario.

**Prueba de aceptación**
- Registrar una venta con 2 refrescos a 3 € cada uno y 1 paquete de palomitas a 5 €. 
Resultado esperado: el importe total es de 11 €.
- Modificar las unidades de refrescos de 2 a 3. 
Resultado esperado: el importe total se actualiza a 14 €.
- Comprobar que una venta con varias líneas calcula correctamente la suma de todas ellas. 
Resultado esperado: el importe mostrado coincide con la suma de los importes de cada línea.

##### RN-06. Los pedidos asociados a entradas solo pueden corresponder a salas Superpremium

Una venta de productos asociada a una entrada para su entrega en la butaca solo podrá corresponder a una sesión celebrada en una sala de tipo SUPER_PREMIUM.

**Prueba de aceptación**
- Asociar un pedido de productos a una entrada correspondiente a una sesión en una sala SUPER_PREMIUM. 
Resultado esperado: la asociación se realiza correctamente.
- Intentar asociar un pedido de productos a una entrada de una sesión en una sala BASICA o 3D. 
Resultado esperado: el sistema rechaza la asociación.
- Registrar una venta de productos de tienda sin asociarla a ninguna entrada. 
Resultado esperado: la operación se realiza correctamente.

##### RN-07. Los descuentos de las entradas deben ser válidos

El descuento aplicado a una entrada no podrá ser negativo ni superar el precio original de la entrada. El importe final de la entrada nunca podrá ser negativo. Al calcular el precio final, se aplicará un descuento del 30 % a clientes de tipo `MAYOR_65` y del 20 % a clientes de tipo `ESTUDIANTE`. Los clientes de tipo `NORMAL` no tendrán descuento.

**Prueba de aceptación**
- Registrar una entrada con un precio de 10 € y un descuento de 2 €. 
Resultado esperado: el importe final es de 8 €.
- Calcular el precio de una entrada de 10 € para un cliente de tipo `MAYOR_65`. 
Resultado esperado: se aplica un descuento del 30 % y el precio final es de 7 €.
- Calcular el precio de una entrada de 10 € para un cliente tipo `ESTUDIANTE`. 
Resultado esperado: se aplica un descuento del 20 % y el precio final es de 8 €.
- Calcular el precio de una entrada para un cliente tipo `NORMAL`. 
Resultado esperado: no se aplica descuento y el precio final coincide con el original.
- Intentar aplicar un descuento de 12 € a una entrada de 10 €. 
Resultado esperado: el sistema rechaza la operación.
- Intentar aplicar un descuento negativo. 
Resultado esperado: el sistema rechaza la operación.
- Registrar una entrada sin descuento. 
Resultado esperado: el importe final coincide con el precio original.



### 4.2. Mapa de historias de usuario (opcional)

### 4.3. Requisitos no funcionales (opcional)
**RNF-01. Facilidad de uso**
Como cliente quiero que el sistema tenga una interfaz sencilla e intuitiva para poder consultar la cartelera, las sesiones y la disponibilidad de butacas sin necesidad de conocimientos técnicos.

**RNF-02. Rapidez de respuesta**
Como cliente quiero que las consultas de películas, sesiones y butacas se muestren en un tiempo máximo de 3 segundos en condiciones normales de funcionamiento para obtener la información sin esperas prolongadas.

**RNF-03. Seguridad de los datos**
Como administrador del sistema quiero que la información personal de clientes y trabajadores esté protegida mediante mecanismos de autenticación y control de acceso para evitar que usuarios no autorizados puedan consultarla o modificarla.

**RNF-04. Disponibilidad del sistema**
Como gerente quiero que el sistema esté disponible durante el horario de apertura del cine para que los trabajadores puedan realizar sus tareas sin interrupciones.

**RNF-05. Integridad de la información**
Como gerente quiero que el sistema mantenga la información almacenada de forma consistente, incluso cuando se produzcan errores durante una operación, para evitar pérdidas de datos o registros incompletos.

**RNF-06. Copias de seguridad**
Como administrador del sistema quiero que se realice una copia de seguridad de la base de datos al menos una vez al día para poder recuperar la información en caso de fallo técnico o pérdida de datos.

**RNF-07. Compatibilidad con dispositivos**
Como cliente quiero que el sistema pueda utilizarse desde ordenadores, tabletas y teléfonos móviles mediante un navegador web para consultar la información del cine desde distintos dispositivos.


-- fin entregable 1 --

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

<img width="1292" height="884" alt="CINEAPOLIS_CHIQUITINES_UML (2)" src="https://github.com/user-attachments/assets/fdf2c39f-823a-469f-b509-039681216de5" />

### 5.2. Escenarios de prueba

#### 5.2.1 Escenario de prueba 1: Venta de entradas y disponibilidad de butacas

**Descripción:** El cine tiene programadas dos sesiones de una misma película. Varios clientes compran entradas y seleccionan sus butacas. Este escenario permite comprobar que una butaca no puede reservarse dos veces para una misma sesión, pero sí puede utilizarse en sesiones diferentes.

#### Película

| ID | Título | Duración | Género | Fecha estreno | Fecha fin |
|---|---|---|---|---|---|
| P01 | Viaje a Marte | 120 | Ciencia ficción | 2026-10-20 | 2026-12-15 |

#### Sala

| ID | numSala | capacidad | tipo |
|---|---|---|---|
| S01 | 1 | 50 | BASICA |

#### Butaca

| ID | Sala | fila | numero |
|---|---|---|---|
| B01 | S01 | A | 1 |
| B02 | S01 | A | 2 |
| B03 | S01 | A | 3 |

#### Sesión

| ID | Película | Sala | fecha | hora |
|---|---|---|---|---|
| SE01 | P01 | S01 | 2026-11-10 | 17:00 |
| SE02 | P01 | S01 | 2026-11-10 | 20:00 |

#### Cliente

| ID | nombre | email | fechaNacimiento | puntos | tipo |
|---|---|---|---|---|---|
| C01 | Ana López | ana@ejemplo.com | 1998-05-12 | 50 | NORMAL |
| C02 | Pablo Ruiz | pablo@ejemplo.com | 2003-08-20 | 20 | ESTUDIANTE |

#### Trabajador

| ID | nombre | email | fechaNacimiento | tipo |
|---|---|---|---|---|
| T01 | María García | maria@ejemplo.com | 1990-03-15 | TAQUILLERO |

#### Entrada

| ID | Sesión | Butaca | Cliente | Trabajador | precio | descuento |
|---|---|---|---|---|---|---|
| E01 | SE01 | B01 | C01 | T01 | 8 € | 0 € |
| E02 | SE01 | B02 | C02 | T01 | 8 € | 2 € |
| E03 | SE02 | B01 | C01 | T01 | 8 € | 0 € |

#### Comprobaciones

- **RN-01:** La butaca B01 está reservada en SE01 y SE02, lo cual es válido porque son sesiones diferentes.
- **RN-01:** No se permite registrar otra entrada para B01 en SE01.
- **RN-02:** Todas las butacas de las entradas pertenecen a la sala S01, donde se celebran ambas sesiones.
- **RF-03:** En SE01, las butacas B01 y B02 están ocupadas y B03 está disponible.
- **RF-03:** En SE02, la butaca B01 está ocupada y B02 y B03 están disponibles.

---

#### 5.2.2 Escenario de prueba 2: Pedido de productos en una sala Superpremium

**Descripción:** Un cliente adquiere una entrada para una sesión en una sala Superpremium y solicita productos de la tienda para recibirlos en su butaca. El escenario permite comprobar la asociación entre la entrada y el pedido, así como el cálculo del importe total.

#### Película

| ID | Título | Duración | Género | Fecha estreno | Fecha fin |
|---|---|---|---|---|---|
| P02 | El misterio del bosque | 105 | Aventura | 2026-11-01 | 2026-12-20 |

#### Sala

| ID | numSala | capacidad | tipo |
|---|---|---|---|
| S02 | 2 | 30 | SUPER_PREMIUM |

#### Butaca

| ID | Sala | fila | numero |
|---|---|---|---|
| B04 | S02 | A | 1 |

#### Sesión

| ID | Película | Sala | fecha | hora |
|---|---|---|---|---|
| SE03 | P02 | S02 | 2026-11-12 | 19:00 |

#### Cliente

| ID | nombre | email | fechaNacimiento | puntos | tipo |
|---|---|---|---|---|---|
| C01 | Ana López | ana@ejemplo.com | 1998-05-12 | 50 | NORMAL |

#### Trabajador

| ID | nombre | email | fechaNacimiento | tipo |
|---|---|---|---|---|
| T01 | María García | maria@ejemplo.com | 1990-03-15 | TAQUILLERO |
| T02 | Carlos Martín | carlos@ejemplo.com | 1995-07-21 | TIENDA |

#### Entrada

| ID | Sesión | Butaca | Cliente | Trabajador | precio | descuento |
|---|---|---|---|---|---|---|
| E04 | SE03 | B04 | C01 | T01 | 15 € | 0 € |

#### Producto

| ID | nombre | descripción | precio | stock |
|---|---|---|---|---|
| PR01 | Palomitas grandes | Cubo de palomitas grande | 5 € | 40 |
| PR02 | Refresco | Refresco de 500 ml | 3 € | 60 |

#### VentaProducto

| ID | fechaHora | importe | estado | Trabajador | Entrada |
|---|---|---|---|---|---|
| V01 | 2026-11-12 18:45 | 11 € | EN_PREPARACIÓN | T02 | E04 |

#### LineaVenta

| Venta | Producto | unidades | precioUnitario |
|---|---|---|---|
| V01 | PR01 | 1 | 5 € |
| V01 | PR02 | 2 | 3 € |

#### Comprobaciones

- **RN-04:** La cantidad solicitada de cada producto no supera su stock disponible.
- **RN-05:** El importe de V01 es 11 €, calculado como (1 × 5 €) + (2 × 3 €).
- **RN-06:** El pedido V01 está asociado a E04, cuya sesión se celebra en una sala SUPER_PREMIUM.
- **RF-07:** Se pueden consultar los productos y las cantidades asociados a la entrada E04.
- **RF-10:** El pedido V01 aparece entre los pedidos con estado EN_PREPARACIÓN.


## 6. Matrices de trazabilidad

| ID Requisito | Persona | Pelicula | Sala | Butaca | Sesión | Entrada | Cliente | Trabajador | Producto | VentaProducto | LineaVenta |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **R.I.01** | | X | | | | | | | | | |
| **R.I.02** | | | X | | | | | | | | |
| **R.I.03** | | | X | X | | | | | | | |
| **R.I.04** | | X | X | | X | | | | | | |
| **R.I.05** | | | | X | X | X | | X | | | |
| **R.I.06** | X | | | | | | X | | | | |
| **R.I.07** | X | | | | | | | X | | | |
| **R.I.08** | | | | | | | | | X | | |
| **R.I.09** | | | | | | | | X | | X | |
| **R.I.10** | | | | | | | | | X | X | X |
| **RG1-RF-01**| | X | | | X | | | | | | |
| **RG1-RF-02**| | X | X | | X | | | | | | |
| **RG2-RF-03**| | | | X | X | X | | | | | |
| **RG3-RF-04**| | X | | | X | X | X | | | | |
| **RG4-RF-05**| | X | | | X | X | | X | | | |
| **RG5-RF-06**| | | | | | | | | X | | |
| **RG5-RF-07**| | | X | | X | X | | | X | X | X |
| **RG1-RF-08**| | X | | | | | | | | | |
| **RG5-RF-09**| | | | | | | | | X | X | X |
| **RG5-RF-10**| | | | | | | | | X | X | X |
| **RN-01** | | | | X | X | X | | | | | |
| **RN-02** | | | X | X | X | X | | | | | |
| **RN-03** | | X | X | | X | | | | | | |
| **RN-04** | | | | | | | | | X | | X |
| **RN-05** | | | | | | | | | X | X | X |
| **RN-06** | | | X | | X | X | | | | X | |
| **RN-07** | | | | | | X | | | | | |

-- fin entregable 2 --

## 7. Modelo relacional en 3FN

Pelicula(!id, titulo, duracion, genero, fechaEstreno, fechaFin)

Sala(!id, #numSala, capacidad, @tipoSalaId)

TipoSala(!id, nombre)

Butaca(!id, #(@salaId, fila, numero))

Sesion(!id, @peliculaId, #(@salaId, fecha, hora))

Persona(!id, nombre, #email, fechaNacimiento)

Trabajador(!id, @personaId, @tipoTrabajadorId)

TipoTrabajador(!id, nombre)

Cliente(!id, @personaId, puntos, @tipoClienteId)

TipoCliente(!id, nombre)

Entrada(!id, #(@sesionId, @butacaId), @clienteId, @trabajadorId, precio, descuento)

Producto(!id, #nombre, descripcion, precio, stock)

VentaProducto(!id, @trabajadorId, @entradaId, fechaHora, @estadoPedidoId)

EstadoPedido(!id, nombre)

LineaVenta(!id, #(@ventaProductoId, @productoId), unidades, precioUnitario)


### 7.1. Justificación de la estrategia de transformación de jerarquías

En el modelo conceptual se identifica una jerarquía de generalización/especialización donde la superclase **Persona** se especializa en las subclases **Trabajador** y **Cliente**. Para su paso a tablas se ha optado por la **estrategia de una relación por cada clase (superclase y subclases)** por las siguientes razones:

1. **Eliminación de valores nulos:** Cada subclase incorpora atributos propios y disjuntos (`tipoTrabajador` en `Trabajador`; `puntos` y `tipoCliente` en `Cliente`). Unificar todas las clases en una única tabla (`Persona`) obligaría a mantener múltiples campos nulos por registro.
2. **Integridad referencial estricta:** Al separar las tablas, las claves foráneas `@clienteId` y `@trabajadorId` apuntan directamente a `Cliente` y `Trabajador` respectivamente, garantizando a nivel de esquema que un cliente no pueda figurar como gestor de una venta ni un trabajador comprar sin perfil de cliente.
3. **Soporte de solapamiento (Overlapping):** Centralizar los datos comunes en `Persona` y propagar `@personaId` permite que una misma persona física sea simultáneamente cliente y trabajador del cine sin duplicar su nombre, correo electrónico o fecha de nacimiento.
4. **Cumplimiento de 3FN y escalabilidad:** Se evitan dependencias funcionales transitivas (extrayendo además los enumerados a sus respectivas tablas catálogo) y se facilita la incorporación futura de nuevos roles o atributos específicos sin alterar la estructura base.

## 8. Matriz de trazabilidad MC/SQL (opcional)

A continuación se detalla la trazabilidad entre los elementos del Modelo Conceptual (entidades, asociaciones y reglas de negocio) y los elementos del Modelo Tecnológico en SQL (tablas, restricciones declarativas y disparadores).

### 8.1. Catálogo de elementos SQL (Constraints y Triggers)

#### Restricciones declarativas (`CONST`)
* **CONST-01 (`UNIQUE` en `Entrada`):** Garantiza que no existan dos entradas para la misma sesión y la misma butaca (`UNIQUE(sesionId, butacaId)`), implementando **RN-01**.
* **CONST-02 (`UNIQUE` en `Sesion`):** Impide programar dos sesiones en la misma sala exactamente a la misma fecha y hora (`UNIQUE(salaId, fecha, hora)`), como apoyo parcial a **RN-03**.
* **CONST-03 (`UNIQUE` en `Butaca`):** Garantiza que dentro de una misma sala no existan dos butacas con la misma fila y número (`UNIQUE(salaId, fila, numero)`).
* **CONST-04 (`UNIQUE` en `LineaVenta`):** Evita duplicar el mismo producto en líneas distintas dentro de una misma venta (`UNIQUE(ventaProductoId, productoId)`).
* **CONST-05 (`UNIQUE` en `Sala`, `Persona` y `Producto`):** Garantiza la unicidad de claves alternativas: `numSala` en `Sala`, `email` en `Persona` y `nombre` en `Producto`.
* **CONST-06 (`CHECK` en `Producto`):** Impide que el stock o el precio sean negativos (`CHECK (stock >= 0 AND precio >= 0)`), implementando la segunda parte de **RN-04**.
* **CONST-07 (`CHECK` en `LineaVenta`):** Asegura que las unidades vendidas sean positivas (`CHECK (unidades > 0)`) y el precio unitario no sea negativo (`CHECK (precioUnitario >= 0)`).
* **CONST-08 (`CHECK` en `Entrada`):** Garantiza que el precio sea mayor o igual a cero, el descuento no sea negativo y el descuento no supere al precio original (`CHECK (precio >= 0 AND descuento >= 0 AND descuento <= precio)`), implementando **RN-07**.
* **CONST-09 (`CHECK` en `Pelicula` y `Sala`):** Valida que la duración y capacidad sean positivas (`duracion > 0`, `capacidad > 0`) y que `fechaFin >= fechaEstreno`.

#### Disparadores (`TRIG`)
* **TRIG-01 (`trg_entrada_butaca_sala` en `Entrada`):** Comprueba antes de insertar o actualizar una entrada que el `salaId` de la `Butaca` asociada coincida con el `salaId` de la `Sesion` correspondiente (**RN-02**).
* **TRIG-02 (`trg_sesion_sin_solapamiento` en `Sesion`):** Comprueba antes de insertar o actualizar una sesión que su intervalo `[hora, hora + Pelicula.duracion]` no se solape con ninguna otra sesión programada en la misma sala y fecha (**RN-03**).
* **TRIG-03 (`trg_linea_venta_stock` en `LineaVenta`):** Verifica antes de insertar/actualizar una línea de venta que `unidades <= Producto.stock` y actualiza automáticamente el stock disponible tras la venta (**RN-04**).
* **TRIG-04 (`trg_venta_superpremium` en `VentaProducto`):** Comprueba antes de insertar o actualizar una venta con `entradaId IS NOT NULL` que la sala de la sesión asociada a dicha entrada sea de tipo `SUPER_PREMIUM` (**RN-06**).
* **TRIG-05 (`trg_rol_persona_exclusivo` / `CHECK` de jerarquía en `Trabajador` y `Cliente`):** Asegura que todo registro en `Trabajador` o `Cliente` mantenga la integridad de especialización sobre `Persona`.

*(Nota sobre **RN-05**: El cálculo del importe total de `VentaProducto` se resuelve mediante una vista `VistaVentasProductos` o consulta agregada `SUM(unidades * precioUnitario)` sobre `LineaVenta`, evitando almacenar atributos derivados en tabla).*

---

### 8.2. Matriz de trazabilidad MC / SQL

| Elemento SQL \ Elemento MC | Pelicula | Sala | Butaca | Sesion | Persona | Trabajador | Cliente | Entrada | Producto | VentaProducto | LineaVenta | RN-01 | RN-02 | RN-03 | RN-04 | RN-05 | RN-06 | RN-07 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **TABLA: Pelicula** | X | | | | | | | | | | | | | | | | | |
| **TABLA: Sala** | | X | | | | | | | | | | | | | | | | |
| **TABLA: TipoSala** | | X | | | | | | | | | | | | | | | | |
| **TABLA: Butaca** | | X | X | | | | | | | | | | | | | | | |
| **TABLA: Sesion** | X | X | | X | | | | | | | | | | | | | | |
| **TABLA: Persona** | | | | | X | | | | | | | | | | | | | |
| **TABLA: Trabajador** | | | | | X | X | | | | | | | | | | | | |
| **TABLA: TipoTrabajador** | | | | | | X | | | | | | | | | | | | |
| **TABLA: Cliente** | | | | | X | | X | | | | | | | | | | | |
| **TABLA: TipoCliente** | | | | | | | X | | | | | | | | | | | |
| **TABLA: Entrada** | | | X | X | | X | X | X | | | | | | | | | | |
| **TABLA: Producto** | | | | | | | | | X | | | | | | | | | |
| **TABLA: VentaProducto** | | | | | | X | | X | | X | | | | | | | | |
| **TABLA: EstadoPedido** | | | | | | | | | | X | | | | | | | | |
| **TABLA: LineaVenta** | | | | | | | | | X | X | X | | | | | | | |
| **VISTA: VistaVentasProductos** | | | | | | | | | | X | X | | | | | X | | |
| **CONST-01 (`UNIQUE` Entrada)** | | | X | X | | | | X | | | | X | | | | | | |
| **CONST-02 (`UNIQUE` Sesion)** | | X | | X | | | | | | | | | | X | | | | |
| **CONST-03 (`UNIQUE` Butaca)** | | X | X | | | | | | | | | | | | | | | |
| **CONST-04 (`UNIQUE` LineaVenta)** | | | | | | | | | X | X | X | | | | | | | |
| **CONST-05 (`UNIQUE` AKs)** | | X | | | X | | | | X | | | | | | | | | |
| **CONST-06 (`CHECK` Producto)** | | | | | | | | | X | | | | | | X | | | |
| **CONST-07 (`CHECK` LineaVenta)** | | | | | | | | | | | X | | | | | | | |
| **CONST-08 (`CHECK` Entrada)** | | | | | | | | X | | | | | | | | | | X |
| **CONST-09 (`CHECK` Pelicula/Sala)** | X | X | | | | | | | | | | | | | | | | |
| **TRIG-01 (`trg_entrada_butaca_sala`)** | | X | X | X | | | | X | | | | | X | | | | | |
| **TRIG-02 (`trg_sesion_sin_solapamiento`)** | X | X | | X | | | | | | | | | | X | | | | |
| **TRIG-03 (`trg_linea_venta_stock`)** | | | | | | | | | X | | X | | | | X | | | |
| **TRIG-04 (`trg_venta_superpremium`)** | | X | | X | | | | X | | X | | | | | | | X | |
| **TRIG-05 (`trg_rol_persona`)** | | | | | X | X | X | | | | | | | | | | | |

Se consideran todo tipo de constraints declarativas (aquellas definidas durante el `CREATE TABLE`).

-- fin entregable 3 --

---- AUN NO LO BORRO
### 8. Matriz de trazabilidad MC/SQL (opcional):

- Restricciones sobre el MC / Elementos del modelo tecnológico (SQL) (Triggers, checks, etc.)
- Incluir Reglas de negocio — Constraints/Triggers en las matrices de trazabilidad para el entregable 3

|       | EntidadX   | AsociaciónX  | RestricciónX  | Entidad2 ...   | 
|:-------|:-------|:-------|:-------|:-------|
| TABLA-1 |        |        |        |        |
| TABLA-2 |        |        |        |        |
| TABLA-3 |        |        |        |        |
| TABLA-4 |        |        |        |        |
| TRIG-1 |        |        |        |        |
| TRIG-2 | X      | X      |        | X      |
| TRIG-3 |        | X      |        | X      |
| TRIG-4 |        |        | X      |        |
| CONST-1 |        |        |        |        |
| CONST-2 | X      | X      |        | X      |
| CONST-3 |        | X      |        | X      |
| CONST-4 |        |        | X      |        |

Se consideran todo tipo de constraints declarativas (aquellas definidas durante el CREATE TABLE).
-- fin entregable 3 --

## Referencias


