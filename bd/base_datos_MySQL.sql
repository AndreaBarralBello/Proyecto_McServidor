-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 13-12-2026 a las 17:30:12
-- Versión del servidor: 10.11.14-MariaDB-0ubuntu0.24.04.1
-- Versión de PHP: 8.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `abarral`
--
CREATE DATABASE IF NOT EXISTS `abarral` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `abarral`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`id`, `nombre`) VALUES
(1, 'hamburguesa'),
(2, 'bebida'),
(3, 'postre');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `precio` double DEFAULT NULL,
  `id_categoria` int(11) NOT NULL,
  `imagen` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`id`, `nombre`, `precio`, `id_categoria`, `imagen`) VALUES
(1, 'Big Mac', 6, 1, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/1.jpeg'),
(2, 'Cuarto de Libra con Queso', 5, 1, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/2.jpeg'),
(3, 'McPollo', 4, 1, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/3.jpeg'),
(4, 'McRoyal Deluxe', 5, 1, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/4.jpeg'),
(5, 'CBO', 6, 1, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/5.jpeg'),
(6, 'Hamburguesa con Queso', 1, 1, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/6.jpeg'),
(7, 'McRib', 5, 1, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/7.jpeg'),
(8, 'Grand McExtreme Bacon', 6, 1, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/8.jpeg'),
(9, 'Coca-Cola', 2, 2, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/9.jpeg'),
(10, 'Coca-Cola Zero', 2, 2, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/10.jpeg'),
(11, 'Fanta Naranja', 2, 2, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/11.jpeg'),
(12, 'Fanta Limón', 2, 2, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/12.jpeg'),
(13, 'Sprite', 2, 2, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/13.jpeg'),
(14, 'Aquarius Limón', 2, 2, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/14.jpeg'),
(15, 'Agua Mineral', 2, 2, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/15.jpeg'),
(16, 'Zumo de Naranja', 2, 2, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/16.jpeg'),
(17, 'McFlurry Oreo', 3, 3, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/17.jpeg'),
(18, 'McFlurry KitKat', 3, 3, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/18.jpeg'),
(19, 'McFlurry M&Ms', 3, 3, 'http://dam2.colexio-karbo.com/2025-27/abarral/imagenes_productos/19.jpeg'),
(31, 'Apple', 8.9, 3, 'imagenes_productos/31.jpeg');

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista1`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista1` (
`tamano` int(10)
);

-- --------------------------------------------------------

--
-- Estructura para la vista `vista1`
--
DROP TABLE IF EXISTS `vista1`;

CREATE ALGORITHM=UNDEFINED DEFINER=`dam2`@`localhost` SQL SECURITY DEFINER VIEW `vista1`  AS SELECT octet_length(`categoria`.`nombre`) AS `tamano` FROM `categoria` ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_categoria` (`id_categoria`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `producto`
--
ALTER TABLE `producto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id`);
--
-- Base de datos: `afernandez_fastfood`
--
CREATE DATABASE IF NOT EXISTS `afernandez_fastfood` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `afernandez_fastfood`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `category`
--

CREATE TABLE `category` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(50) NOT NULL,
  `sort_order` tinyint(3) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `category`
--

INSERT INTO `category` (`id`, `name`, `sort_order`) VALUES
(1, 'Menús', 1),
(2, 'Hamburguesas', 2),
(3, 'Bebidas', 3),
(4, 'Postres', 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `product`
--

CREATE TABLE `product` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(80) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `price` decimal(6,2) NOT NULL,
  `prep_time_sec` smallint(5) UNSIGNED NOT NULL,
  `image` varchar(100) DEFAULT NULL,
  `available` tinyint(1) NOT NULL DEFAULT 1
) ;

--
-- Volcado de datos para la tabla `product`
--

INSERT INTO `product` (`id`, `category_id`, `name`, `description`, `price`, `prep_time_sec`, `image`, `available`) VALUES
(1, 1, 'Menú Clásica', 'Hamburguesa clásica, patatas medianas y bebida', 8.95, 300, 'menu_clasica.webp', 1),
(2, 1, 'Menú Doble Queso', 'Doble Queso, patatas medianas y bebida', 9.95, 330, 'menu_doble_queso.webp', 1),
(3, 1, 'Menú Pollo Crujiente', 'Pollo crujiente, patatas medianas y bebida', 9.50, 360, 'menu_pollo.webp', 1),
(4, 1, 'Menú Infantil', 'Mini hamburguesa, patatas pequeñas, zumo y sorpresa', 5.95, 240, 'menu_infantil.webp', 1),
(5, 2, 'Hamburguesa Clásica', 'Ternera 120 g, lechuga, tomate y salsa de la casa', 4.95, 300, 'hamb_clasica.webp', 1),
(6, 2, 'Doble Queso', 'Doble ternera con doble cheddar', 5.95, 330, 'hamb_doble_queso.webp', 1),
(7, 2, 'Pollo Crujiente', 'Pechuga empanada, lechuga y mayonesa', 5.50, 360, 'hamb_pollo.webp', 1),
(8, 2, 'Bacon BBQ', 'Ternera, bacon, cebolla crujiente y salsa barbacoa', 6.50, 360, 'hamb_bacon_bbq.webp', 1),
(9, 2, 'Veggie', 'Hamburguesa vegetal con aguacate', 5.75, 300, 'hamb_veggie.webp', 1),
(10, 3, 'Refresco de cola', 'Vaso de 500 ml', 2.20, 30, 'beb_cola.webp', 1),
(11, 3, 'Refresco de naranja', 'Vaso de 500 ml', 2.20, 30, 'beb_naranja.webp', 1),
(12, 3, 'Agua mineral', 'Botella de 500 ml', 1.50, 15, 'beb_agua.webp', 1),
(13, 3, 'Zumo de manzana', 'Brick de 200 ml', 1.80, 15, 'beb_zumo.webp', 1),
(14, 3, 'Café', 'Café solo o con leche', 1.60, 90, 'beb_cafe.webp', 1),
(15, 4, 'Helado de vainilla', 'Cucurucho de vainilla', 1.50, 45, 'pos_helado.webp', 1),
(16, 4, 'Sundae de chocolate', 'Helado con sirope de chocolate', 2.50, 60, 'pos_sundae.webp', 1),
(17, 4, 'Tarta de queso', 'Porción de tarta de queso', 3.25, 45, 'pos_tarta_queso.webp', 1),
(18, 4, 'Batido de fresa', 'Batido de 400 ml', 2.95, 120, 'pos_batido_fresa.webp', 0);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_category_name` (`name`);

--
-- Indices de la tabla `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_product_category` (`category_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `category`
--
ALTER TABLE `category`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `product`
--
ALTER TABLE `product`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `fk_product_category` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`) ON UPDATE CASCADE;
--
-- Base de datos: `bgutierrez`
--
CREATE DATABASE IF NOT EXISTS `bgutierrez` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bgutierrez`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ALQUILERES`
--

CREATE TABLE `ALQUILERES` (
  `IDALQUILER` int(11) NOT NULL,
  `IDCLIENTE` int(11) DEFAULT NULL,
  `IDPRODUCTO` int(11) DEFAULT NULL,
  `TIPO` varchar(10) DEFAULT NULL,
  `DURACION` int(11) DEFAULT NULL,
  `FECHAALQUILER` datetime DEFAULT NULL,
  `FECHADEVOLUCION` datetime DEFAULT NULL,
  `TOTAL` decimal(8,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ALQUILERES`
--

INSERT INTO `ALQUILERES` (`IDALQUILER`, `IDCLIENTE`, `IDPRODUCTO`, `TIPO`, `DURACION`, `FECHAALQUILER`, `FECHADEVOLUCION`, `TOTAL`) VALUES
(5, 1, 6, 'horas', 3, '2026-12-05 16:15:57', '2026-12-05 19:15:57', 132.00),
(6, 1, 7, 'horas', 1, '2026-12-05 18:04:19', '2026-12-05 19:04:19', 123.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `CATEGORIAS`
--

CREATE TABLE `CATEGORIAS` (
  `IDCATEGORIA` int(11) NOT NULL,
  `NOMBRE` varchar(50) NOT NULL,
  `FOTO` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `CATEGORIAS`
--

INSERT INTO `CATEGORIAS` (`IDCATEGORIA`, `NOMBRE`, `FOTO`) VALUES
(1, 'tablas de surf', 'tabla.jpg'),
(2, 'Tablas de paddle surf', 'paddle.jpg'),
(3, 'Kayaks', 'kayak.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `CLIENTES`
--

CREATE TABLE `CLIENTES` (
  `IDCLIENTE` int(11) NOT NULL,
  `NOMBRE` varchar(50) DEFAULT NULL,
  `APELLIDOS` varchar(100) DEFAULT NULL,
  `DNI` varchar(15) DEFAULT NULL,
  `TELEFONO` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `CLIENTES`
--

INSERT INTO `CLIENTES` (`IDCLIENTE`, `NOMBRE`, `APELLIDOS`, `DNI`, `TELEFONO`) VALUES
(1, 'PEPE', 'PEPON', '123123d', '6037813');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `PRODUCTOS`
--

CREATE TABLE `PRODUCTOS` (
  `IDPRODUCTO` int(11) NOT NULL,
  `NOMBRE` varchar(50) DEFAULT NULL,
  `CARACTERISTICAS` varchar(150) DEFAULT NULL,
  `FOTO` varchar(100) DEFAULT NULL,
  `PRECIOHORA` decimal(8,2) DEFAULT NULL,
  `PRECIODIA` decimal(8,2) DEFAULT NULL,
  `ESTADO` varchar(20) DEFAULT NULL,
  `IDCATEGORIA` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `PRODUCTOS`
--

INSERT INTO `PRODUCTOS` (`IDPRODUCTO`, `NOMBRE`, `CARACTERISTICAS`, `FOTO`, `PRECIOHORA`, `PRECIODIA`, `ESTADO`, `IDCATEGORIA`) VALUES
(2, 'tabla de surf', 'tabla corta de fibra', 'tabla.jpg', 5.00, 25.00, 'no disponible', 1),
(6, 'tablamadera', 'tablas de madera', 'tablamadera.jpg', 44.00, 444.00, 'no disponible', 1),
(7, 'kayaknaranja', 'kayak de colo naranja', 'kayak.jpg', 123.00, 12.00, 'no disponible', 3);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `ALQUILERES`
--
ALTER TABLE `ALQUILERES`
  ADD PRIMARY KEY (`IDALQUILER`),
  ADD KEY `IDCLIENTE` (`IDCLIENTE`),
  ADD KEY `IDPRODUCTO` (`IDPRODUCTO`);

--
-- Indices de la tabla `CATEGORIAS`
--
ALTER TABLE `CATEGORIAS`
  ADD PRIMARY KEY (`IDCATEGORIA`),
  ADD UNIQUE KEY `NOMBRE` (`NOMBRE`);

--
-- Indices de la tabla `CLIENTES`
--
ALTER TABLE `CLIENTES`
  ADD PRIMARY KEY (`IDCLIENTE`);

--
-- Indices de la tabla `PRODUCTOS`
--
ALTER TABLE `PRODUCTOS`
  ADD PRIMARY KEY (`IDPRODUCTO`),
  ADD KEY `fk_productos_categorias` (`IDCATEGORIA`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `ALQUILERES`
--
ALTER TABLE `ALQUILERES`
  MODIFY `IDALQUILER` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `CATEGORIAS`
--
ALTER TABLE `CATEGORIAS`
  MODIFY `IDCATEGORIA` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `CLIENTES`
--
ALTER TABLE `CLIENTES`
  MODIFY `IDCLIENTE` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `PRODUCTOS`
--
ALTER TABLE `PRODUCTOS`
  MODIFY `IDPRODUCTO` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `ALQUILERES`
--
ALTER TABLE `ALQUILERES`
  ADD CONSTRAINT `ALQUILERES_ibfk_1` FOREIGN KEY (`IDCLIENTE`) REFERENCES `CLIENTES` (`IDCLIENTE`),
  ADD CONSTRAINT `ALQUILERES_ibfk_2` FOREIGN KEY (`IDPRODUCTO`) REFERENCES `PRODUCTOS` (`IDPRODUCTO`);

--
-- Filtros para la tabla `PRODUCTOS`
--
ALTER TABLE `PRODUCTOS`
  ADD CONSTRAINT `fk_productos_categorias` FOREIGN KEY (`IDCATEGORIA`) REFERENCES `CATEGORIAS` (`IDCATEGORIA`);
--
-- Base de datos: `bruibal`
--
CREATE DATABASE IF NOT EXISTS `bruibal` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bruibal`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `Categorias`
--

CREATE TABLE `Categorias` (
  `ID` int(11) NOT NULL,
  `Nombre` varchar(255) NOT NULL,
  `Descripcion` varchar(255) NOT NULL,
  `Foto` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `Categorias`
--

INSERT INTO `Categorias` (`ID`, `Nombre`, `Descripcion`, `Foto`) VALUES
(1, 'Baos Artesanales', 'Nuestros famosos panecillos al vapor esponjosos rellenos al momento, la especialidad de la casa.', 'cat_baos.png'),
(2, 'Woks Salteados', 'Fideos y arroces salteados al momento a fuego vivo con verduras frescas y salsas asiáticas.', 'cat_woks.png'),
(3, 'Entrantes Asiáticos', 'Bocados crujientes y al vapor ideales para compartir antes del plato principal.', 'cat_entrantes.png'),
(4, 'Bebidas', 'Refrescos, cervezas asiáticas y tés fríos naturales para acompañar tu comida.', 'cat_bebidas.png'),
(5, 'Postres', 'El toque dulce tradicional y fusión para terminar la experiencia.', 'cat_postres.png'),
(6, 'Especialidades de la casa', 'Los platos más famosos de Wok Master, creados por el maestro Kenji', 'especialidad.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `Productos`
--

CREATE TABLE `Productos` (
  `ID` int(11) NOT NULL,
  `Nombre` varchar(255) NOT NULL,
  `Descripcion` varchar(255) NOT NULL,
  `Foto` varchar(255) NOT NULL,
  `Precio` double(5,2) NOT NULL,
  `ID_Categoria` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `Productos`
--

INSERT INTO `Productos` (`ID`, `Nombre`, `Descripcion`, `Foto`, `Precio`, `ID_Categoria`) VALUES
(1, 'Bao de Panceta Glaseada', 'Pan bao al vapor con panceta de cerdo cocinada a baja temperatura, salsa hoisin, pepino encurtido y cacahuete picado.', '1.png', 5.50, 1),
(2, 'Bao de Pollo Crujiente Korean', 'Pollo marinado extra crujiente bañado en salsa gochujang dulce-picante, sésamo tostado y col lombarda.', '2.png', 5.20, 1),
(3, 'Bao de Pato Pekín', 'Pato deshilachado estilo Pekín con cebolleta china, tiras de pepino fresco y salsa de ciruelas.', '3.png', 5.90, 1),
(4, 'Bao Veggie de Setas Shiitake', 'Salteado de setas shiitake y tofu marinado en soja dulce con mayonesa de trufa y cebollino.', '4.png', 4.90, 1),
(5, 'Bao de Langostino en Tempura', 'Langostinos crujientes en tempura con salsa mayo-kimchi suave y cilantro fresco.', '5.png', 5.80, 1),
(6, 'Wok Pad Thai de Langostinos', 'Tallarines de arroz salteados al wok con langostinos, huevo, brotes de soja, tamarindo, lima y cacahuetes.', '6.png', 10.50, 2),
(7, 'Wok Yakisoba de Ternera', 'Fideos de trigo salteados a fuego fuerte con tiras de ternera, pimientos, zanahoria, col y salsa yakisoba.', '7.png', 9.90, 2),
(8, 'Wok Udon Teriyaki de Pollo', 'Fideos gruesos udon salteados con pechuga de pollo, brócoli, champiñones y glaseado teriyaki casero.', '8.png', 9.50, 2),
(9, 'Wok Arroz Frito Tres Delicias Especial', 'Arroz jazmín salteado al wok con char siu (cerdo asado), gambas, tortilla francesa, guisantes y aceite de sésamo.', '9.png', 8.90, 2),
(10, 'Gyozas de Cerdo y Verduras (5 uds)', 'Empanadillas japonesas a la plancha rellenas de cerdo jugoso y cebollino, acompañadas de salsa ponzu.', '10.png', 5.50, 3),
(11, 'Edamames Salteados con Sésamo', 'Vainas de soja tiernas al vapor salteadas con escamas de sal marina y aceite de sésamo.', '11.png', 4.20, 3),
(12, 'Rollitos Nem Vietnamitas (3 uds)', 'Rollitos crujientes de papel de arroz rellenos de carne picada, fideos cristal y verduras con salsa agridulce.', '12.png', 5.00, 3),
(13, 'Cerveza Japonesa Asahi Super Dry', 'Botellín de 33cl de cerveza lager japonesa refrescante y seca.', '13.png', 3.20, 4),
(14, 'Cerveza Tsingtao', 'Botellín de 33cl de cerveza tradicional china suave, ideal para platos especiados.', '14.png', 3.00, 4),
(15, 'Té Helado de Jazmín y Lichi', 'Infusión fría artesanal de té verde al jazmín con toque dulce de lichi y hielo.', '15.png', 2.80, 4),
(16, 'Refresco de Cola / Limón', 'Lata de 33cl bien fría.', '16.png', 2.20, 4),
(17, 'Agua Mineral 50cl', 'Botella de agua mineral natural.', '17.png', 1.80, 4),
(18, 'Bao Dulce de Nutella y Plátano', 'Pan bao frito dorado por fuera y tierno por dentro, relleno de crema de cacao, plátano y azúcar glas.', '18.png', 4.50, 5),
(19, 'Mochis Variados (2 uds)', 'Pastelitos tradicionales japoneses de arroz glutinoso rellenos de helado de té matcha y mango.', '19.png', 4.80, 5),
(20, 'Dorayaki de Chocolate Blanco', 'Bizcocho esponjoso japonés relleno de crema suave de chocolate blanco y frambuesa.', '20.png', 4.20, 5),
(21, 'Ramen clásico', 'Fideos japoneses servidos en un caldo preparado a base de hueso de cerdo y pollo, distintas verduras y pasta de miso. Contiene diferentes guarniciones a elegir como rebanadas de carne de cerdo, nori (algas marinas) y cebolleta.', '21.png', 12.00, 6),
(22, 'Niguiris de Salmón', 'Arroz blanco japonés con salmón de primerísima calidad', '22.png', 3.00, 6),
(24, 'Pan chino', 'Pan chino casero estilo tradicional', '24.png', 1.50, 6);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `Categorias`
--
ALTER TABLE `Categorias`
  ADD PRIMARY KEY (`ID`);

--
-- Indices de la tabla `Productos`
--
ALTER TABLE `Productos`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `Categorias`
--
ALTER TABLE `Categorias`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `Productos`
--
ALTER TABLE `Productos`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;
--
-- Base de datos: `carla`
--
CREATE DATABASE IF NOT EXISTS `carla` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `carla`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `2026_27_biblioteca`
--

CREATE TABLE `2026_27_biblioteca` (
  `ID` int(11) NOT NULL,
  `CATEGORIA` varchar(255) NOT NULL,
  `FOTO` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `2026_27_biblioteca`
--

INSERT INTO `2026_27_biblioteca` (`ID`, `CATEGORIA`, `FOTO`) VALUES
(1, 'ACCION', 'accion.jpg'),
(2, 'COCINA', 'cocina.jpg'),
(3, 'RV', 'realidad.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `2026_27_facturas`
--

CREATE TABLE `2026_27_facturas` (
  `NFACT` int(11) NOT NULL,
  `FECHA` date NOT NULL,
  `CLIENTE` varchar(255) NOT NULL,
  `BASE` decimal(10,2) NOT NULL,
  `IVA` decimal(10,2) NOT NULL,
  `TOTAL` decimal(10,2) NOT NULL,
  `FORMAPAGO` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `2026_27_facturas`
--

INSERT INTO `2026_27_facturas` (`NFACT`, `FECHA`, `CLIENTE`, `BASE`, `IVA`, `TOTAL`, `FORMAPAGO`) VALUES
(1, '2026-11-30', 'CLIENTE CONTADO', 0.00, 0.00, 0.00, 'CONTADO'),
(2, '2026-11-30', 'CLIENTE CONTADO', 6.27, 0.63, 6.90, 'CONTADO'),
(3, '2026-11-30', 'CLIENTE CONTADO', 6.27, 0.63, 6.90, 'CONTADO'),
(4, '2026-11-30', 'CLIENTE CONTADO', 3.00, 0.30, 3.30, 'CONTADO'),
(5, '2026-11-30', 'CLIENTE CONTADO', 4.09, 0.41, 4.50, 'CONTADO'),
(6, '2026-11-30', 'CLIENTE CONTADO', 5.18, 0.52, 5.70, 'CONTADO'),
(7, '2026-11-30', 'CLIENTE CONTADO', 5.18, 0.52, 5.70, 'CONTADO'),
(8, '2026-11-30', 'CLIENTE CONTADO', 5.18, 0.52, 5.70, 'CONTADO'),
(9, '2026-11-30', 'CLIENTE CONTADO', 5.64, 0.56, 6.20, 'CONTADO'),
(10, '2026-11-30', 'CLIENTE CONTADO', 6.45, 0.65, 7.10, 'CONTADO'),
(11, '2026-11-30', '', 1.00, 0.10, 1.10, 'CONTADO'),
(12, '2026-11-30', '1', 3.00, 0.30, 3.30, 'CONTADO'),
(13, '2026-11-30', '2', 2.00, 0.20, 2.20, 'CONTADO'),
(14, '2026-11-30', '1', 3.00, 0.30, 3.30, 'CONTADO'),
(15, '2026-11-30', '3', 2.00, 0.20, 2.20, 'CONTADO'),
(16, '2026-11-30', '2', 2.00, 0.20, 2.20, 'CONTADO'),
(17, '2026-11-30', '1', 3.00, 0.30, 3.30, 'CONTADO'),
(18, '2026-11-30', '', 54.41, 5.44, 59.85, 'CONTADO'),
(19, '2026-11-30', '', 90.23, 9.02, 99.25, 'CONTADO'),
(20, '2026-11-30', '', 90.23, 9.02, 99.25, 'CONTADO'),
(21, '2026-11-30', '', 90.23, 9.02, 99.25, 'CONTADO'),
(22, '2026-11-30', '', 90.23, 9.02, 99.25, 'CONTADO'),
(23, '2026-11-30', '', 90.23, 9.02, 99.25, 'CONTADO'),
(24, '2026-11-30', '', 90.23, 9.02, 99.25, 'CONTADO'),
(25, '2026-11-30', '', 90.23, 9.02, 99.25, 'CONTADO'),
(26, '2026-11-30', '', 36.27, 3.63, 39.90, 'CONTADO'),
(27, '2026-11-30', '', 54.41, 5.44, 59.85, 'CONTADO'),
(28, '2026-11-30', '', 45.27, 4.53, 49.80, 'CONTADO'),
(29, '2026-11-30', '', 40.77, 4.08, 44.85, 'CONTADO'),
(30, '2026-11-30', '', 19.09, 1.91, 21.00, 'CONTADO'),
(31, '2026-11-30', '2', 53.36, 5.34, 58.70, 'CONTADO'),
(32, '2026-11-30', '', 15.27, 1.53, 16.80, 'CONTADO'),
(33, '2026-11-30', '', 15.27, 1.53, 16.80, 'CONTADO'),
(34, '2026-11-30', '', 15.27, 1.53, 16.80, 'CONTADO'),
(35, '2026-11-30', '', 15.27, 1.53, 16.80, 'CONTADO'),
(36, '2026-11-30', '', 12.91, 1.29, 14.20, 'CONTADO'),
(37, '2026-11-30', '', 140.91, 14.09, 155.00, 'CONTADO'),
(38, '2026-11-30', '', 45.68, 4.57, 50.25, 'CONTADO'),
(39, '2026-11-30', '', 38.18, 3.82, 42.00, 'CONTADO'),
(40, '2026-11-30', '', 54.32, 5.43, 59.75, 'CONTADO'),
(41, '2026-11-30', '', 15.27, 1.53, 16.80, 'CONTADO'),
(42, '2026-11-30', '', 54.41, 5.44, 59.85, 'CONTADO'),
(43, '2026-11-30', '3', 40.77, 4.08, 44.85, 'CONTADO'),
(44, '2026-11-30', '3', 86.05, 8.60, 94.65, 'CONTADO'),
(45, '2026-11-30', '1', 19.09, 1.91, 21.00, 'CONTADO'),
(46, '2026-11-30', '1', 19.09, 1.91, 21.00, 'CONTADO'),
(47, '2026-11-30', '', 36.27, 3.63, 39.90, 'CONTADO'),
(48, '2026-11-30', '1', 153.95, 15.40, 169.35, 'CONTADO'),
(49, '2026-11-30', '1', 36.27, 3.63, 39.90, 'CONTADO'),
(50, '2026-11-30', '', 19.09, 1.91, 21.00, 'CONTADO'),
(51, '2026-11-30', '', 36.27, 3.63, 39.90, 'CONTADO'),
(52, '2026-12-01', '5', 107.27, 10.73, 118.00, 'CONTADO'),
(53, '2026-12-01', '', 183.86, 18.39, 202.25, 'CONTADO'),
(54, '2026-12-01', '3', 36.27, 3.63, 39.90, 'CONTADO'),
(55, '2026-12-01', '3', 36.27, 3.63, 39.90, 'CONTADO'),
(56, '2026-12-01', '3', 36.27, 3.63, 39.90, 'CONTADO'),
(57, '2026-12-01', '3', 36.27, 3.63, 39.90, 'CONTADO'),
(58, '2026-12-01', '3', 36.27, 3.63, 39.90, 'CONTADO'),
(59, '2026-12-01', '3', 36.27, 3.63, 39.90, 'CONTADO'),
(60, '2026-12-01', '3', 36.27, 3.63, 39.90, 'CONTADO'),
(61, '2026-12-01', '3', 36.27, 3.63, 39.90, 'CONTADO'),
(62, '2026-12-01', '3', 36.27, 3.63, 39.90, 'CONTADO'),
(63, '2026-12-01', '3', 36.27, 3.63, 39.90, 'CONTADO'),
(64, '2026-12-01', '', 45.82, 4.58, 50.40, 'CONTADO'),
(65, '2026-12-01', '', 45.82, 4.58, 50.40, 'CONTADO'),
(66, '2026-12-01', '', 26.82, 2.68, 29.50, 'CONTADO'),
(67, '2026-12-01', '', 0.00, 0.00, 0.00, 'CONTADO'),
(68, '2026-12-01', '', 18.14, 1.81, 19.95, 'CONTADO'),
(69, '2026-12-01', '', 70.45, 7.05, 77.50, 'CONTADO'),
(70, '2026-12-01', '', 70.45, 7.05, 77.50, 'CONTADO'),
(71, '2026-12-01', '', 70.45, 7.05, 77.50, 'CONTADO'),
(72, '2026-12-01', '', 70.45, 7.05, 77.50, 'CONTADO'),
(73, '2026-12-01', '', 36.27, 3.63, 39.90, 'CONTADO'),
(74, '2026-12-01', '', 36.27, 3.63, 39.90, 'CONTADO'),
(75, '2026-12-01', '', 36.27, 3.63, 39.90, 'CONTADO'),
(76, '2026-12-01', '', 36.27, 3.63, 39.90, 'CONTADO'),
(77, '2026-12-01', '', 152.73, 15.27, 168.00, 'CONTADO'),
(78, '2026-12-01', '', 171.82, 17.18, 189.00, 'CONTADO'),
(79, '2026-12-01', '', 19.09, 1.91, 21.00, 'CONTADO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `2026_27_lin_fact`
--

CREATE TABLE `2026_27_lin_fact` (
  `NUMLIN` int(11) NOT NULL,
  `NUMFACT` int(11) NOT NULL,
  `PRODUCTO` varchar(255) NOT NULL,
  `PRECIO` decimal(10,2) NOT NULL,
  `CANTIDAD` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `2026_27_lin_fact`
--

INSERT INTO `2026_27_lin_fact` (`NUMLIN`, `NUMFACT`, `PRODUCTO`, `PRECIO`, `CANTIDAD`) VALUES
(1, 1, 'TE', 0.00, 0.00),
(2, 2, 'CAPUCCINO', 1.90, 1.00),
(3, 2, 'CAFE FRAPPE', 1.80, 1.00),
(4, 2, 'CAFE BOMBON', 1.60, 2.00),
(5, 3, 'CAPUCCINO', 1.90, 1.00),
(6, 3, 'CAFE FRAPPE', 1.80, 1.00),
(7, 3, 'CAFE BOMBON', 1.60, 2.00),
(8, 4, 'TORTILLA', 0.90, 1.00),
(9, 4, 'BRAVAS', 1.20, 2.00),
(10, 5, 'CROISSANT', 1.10, 1.00),
(11, 5, 'PALMERA', 1.20, 1.00),
(12, 5, 'NAPOLITANA', 1.10, 2.00),
(13, 6, 'CROISSANT', 1.10, 3.00),
(14, 6, 'PALMERA', 1.20, 2.00),
(15, 7, 'CROISSANT', 1.10, 3.00),
(16, 7, 'PALMERA', 1.20, 2.00),
(17, 8, 'CROISSANT', 1.10, 3.00),
(18, 8, 'PALMERA', 1.20, 2.00),
(19, 9, 'CAFE SOLO', 1.10, 1.00),
(20, 9, 'CAFE VIENES', 1.50, 1.00),
(21, 9, 'CAFE FRAPPE', 1.80, 2.00),
(22, 10, 'CAFE SOLO', 1.10, 4.00),
(23, 10, 'CAFE VIENES', 1.50, 1.00),
(24, 10, 'BRAVAS', 1.20, 1.00),
(25, 11, 'CAFE SOLO', 1.10, 1.00),
(26, 12, 'CAFE SOLO', 1.10, 3.00),
(27, 13, 'CAFE CON LECHE', 1.10, 2.00),
(28, 14, 'CAFE SOLO', 1.10, 3.00),
(29, 15, 'CAFE CON LECHE', 1.10, 2.00),
(30, 16, 'CAFE SOLO', 1.10, 2.00),
(31, 17, 'CAFE SOLO', 1.10, 3.00),
(32, 18, 'GTA VI', 19.95, 3.00),
(33, 19, 'GTA VI', 19.95, 1.00),
(34, 19, 'Fornite', 29.50, 1.00),
(35, 19, 'Call Of Duty', 24.90, 2.00),
(36, 20, 'GTA VI', 19.95, 1.00),
(37, 20, 'Fornite', 29.50, 1.00),
(38, 20, 'Call Of Duty', 24.90, 2.00),
(39, 21, 'GTA VI', 19.95, 1.00),
(40, 21, 'Fornite', 29.50, 1.00),
(41, 21, 'Call Of Duty', 24.90, 2.00),
(42, 22, 'GTA VI', 19.95, 1.00),
(43, 22, 'Fornite', 29.50, 1.00),
(44, 22, 'Call Of Duty', 24.90, 2.00),
(45, 23, 'GTA VI', 19.95, 1.00),
(46, 23, 'Fornite', 29.50, 1.00),
(47, 23, 'Call Of Duty', 24.90, 2.00),
(48, 24, 'GTA VI', 19.95, 1.00),
(49, 24, 'Fornite', 29.50, 1.00),
(50, 24, 'Call Of Duty', 24.90, 2.00),
(51, 25, 'GTA VI', 19.95, 1.00),
(52, 25, 'Fornite', 29.50, 1.00),
(53, 25, 'Call Of Duty', 24.90, 2.00),
(54, 26, 'GTA VI', 19.95, 2.00),
(55, 27, 'GTA VI', 19.95, 3.00),
(56, 28, 'Call Of Duty', 24.90, 2.00),
(57, 29, 'GTA VI', 19.95, 1.00),
(58, 29, 'Call Of Duty', 24.90, 1.00),
(59, 30, 'Overcooked', 21.00, 1.00),
(60, 31, 'GTA VI', 19.95, 1.00),
(61, 31, 'Coocking Mama', 38.75, 1.00),
(62, 32, 'Batman', 16.80, 1.00),
(63, 33, 'Batman', 16.80, 1.00),
(64, 34, 'Batman', 16.80, 1.00),
(65, 35, 'Batman', 16.80, 1.00),
(66, 36, 'Alyx', 14.20, 1.00),
(67, 37, 'Coocking Mama', 38.75, 4.00),
(68, 38, 'Craze', 11.50, 1.00),
(69, 38, 'Coocking Mama', 38.75, 1.00),
(70, 39, 'Overcooked', 21.00, 2.00),
(71, 40, 'Overcooked', 21.00, 1.00),
(72, 40, 'Coocking Mama', 38.75, 1.00),
(73, 41, 'Batman', 16.80, 1.00),
(74, 42, 'GTA VI', 19.95, 3.00),
(75, 43, 'GTA VI', 19.95, 1.00),
(76, 43, 'Call Of Duty', 24.90, 1.00),
(77, 44, 'GTA VI', 19.95, 1.00),
(78, 44, 'Call Of Duty', 24.90, 3.00),
(79, 45, 'Overcooked', 21.00, 1.00),
(80, 46, 'Overcooked', 21.00, 1.00),
(81, 47, 'GTA VI', 19.95, 2.00),
(82, 48, 'GTA VI', 19.95, 1.00),
(83, 48, 'Call Of Duty', 24.90, 6.00),
(84, 49, 'GTA VI', 19.95, 2.00),
(85, 50, 'Overcooked', 21.00, 1.00),
(86, 51, 'GTA VI', 19.95, 2.00),
(87, 52, 'Fornite', 29.50, 4.00),
(88, 53, 'GTA VI', 19.95, 1.00),
(89, 53, 'Fornite', 29.50, 1.00),
(90, 53, 'Batman', 16.80, 1.00),
(91, 53, 'Beat', 34.00, 4.00),
(92, 75, 'GTA VI', 19.95, 2.00),
(93, 76, 'GTA VI', 19.95, 2.00),
(94, 77, 'Overcooked', 21.00, 8.00),
(95, 78, 'Overcooked', 21.00, 9.00),
(96, 79, 'Overcooked', 21.00, 1.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `2026_27_prodbiblioteca`
--

CREATE TABLE `2026_27_prodbiblioteca` (
  `ID` int(11) NOT NULL,
  `CATEGORIA` varchar(255) NOT NULL,
  `PRODUCTO` varchar(255) NOT NULL,
  `CARACTERISTICA` varchar(255) NOT NULL,
  `PRECIO` decimal(10,2) NOT NULL,
  `FOTO` varchar(255) NOT NULL,
  `ESTADO` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `2026_27_prodbiblioteca`
--

INSERT INTO `2026_27_prodbiblioteca` (`ID`, `CATEGORIA`, `PRODUCTO`, `CARACTERISTICA`, `PRECIO`, `FOTO`, `ESTADO`) VALUES
(10, 'ACCION', 'GTA VI', 'Divertido', 19.95, 'gta.jpg', 1),
(11, 'ACCION', 'Fornite', 'Para +16 años', 29.50, 'fornite.jpg', 1),
(12, 'ACCION', 'Call Of Duty', 'Edición especial', 24.90, 'call.jpg', 0),
(13, 'COCINA', 'Overcooked', 'Ganador de premio', 21.00, 'over.jpg', 1),
(14, 'COCINA', 'Coocking Mama', 'Vintage', 38.75, 'mama.jpg', 1),
(15, 'COCINA', 'Craze', 'Novedad', 11.50, 'craze.jpg', 0),
(16, 'RV', 'Batman', 'Best-Seller', 16.80, 'batman.jpg', 1),
(17, 'RV', 'Alyx', 'Edición 2027', 14.20, 'alyx.jpg', 0),
(18, 'RV', 'Beat', 'Para toda la familia', 34.00, 'beat.jpg', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias_mc`
--

CREATE TABLE `categorias_mc` (
  `id` int(11) NOT NULL,
  `nombre_categoria` varchar(100) NOT NULL,
  `foto_categoria` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias_mc`
--

INSERT INTO `categorias_mc` (`id`, `nombre_categoria`, `foto_categoria`) VALUES
(1, 'Hamburguesas', 'http://dam2.colexio-karbo.com:7000/2025-27/cpineiro/imagenes/burguers.jpg'),
(2, 'Bebidas', 'http://dam2.colexio-karbo.com:7000/2025-27/cpineiro/imagenes/bebidas.jpg'),
(3, 'Postres', 'http://dam2.colexio-karbo.com:7000/2025-27/cpineiro/imagenes/postres.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados`
--

CREATE TABLE `empleados` (
  `ID` int(11) NOT NULL,
  `NOMBRE` varchar(255) NOT NULL,
  `DIRECCION` varchar(255) NOT NULL,
  `TELEFONO` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleados`
--

INSERT INTO `empleados` (`ID`, `NOMBRE`, `DIRECCION`, `TELEFONO`) VALUES
(1, 'CARLA PIÑEIRO', '222222222222', '23456'),
(2, 'CARLA PIÑEIRO', '222222222222', '23456'),
(3, '', '', ''),
(4, '', '', ''),
(5, '', '', ''),
(6, 'prueba', '1', '3'),
(7, 'wwwwww', '1', '1'),
(8, 'pepit', 'wwwwwwww', '34567890');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `examen_cliente`
--

CREATE TABLE `examen_cliente` (
  `ID` int(11) NOT NULL,
  `NOMBRE` varchar(255) NOT NULL,
  `DIRECCION` varchar(255) NOT NULL,
  `TELEFONO` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `examen_cliente`
--

INSERT INTO `examen_cliente` (`ID`, `NOMBRE`, `DIRECCION`, `TELEFONO`) VALUES
(1, 'Sofía Rodríguez', 'Calle del Sol 15, A Coruña', '611234567'),
(2, 'Daniel Castro', 'Avenida de Galicia 28, Vigo', '622345678'),
(3, 'Paula Fernández', 'Calle Mayor 7, Santiago de Compostela', '633456789'),
(4, 'Sara Pérez', 'Calle del Sol 15, A Coruña', '611234567'),
(5, 'Pepito Castro', 'Avenida de Galicia 28, Vigo', '622345678'),
(6, 'Paula López', 'Calle Mayor 7, Santiago de Compostela', '633456789');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos_mc`
--

CREATE TABLE `productos_mc` (
  `id` int(11) NOT NULL,
  `nombre_producto` varchar(100) NOT NULL,
  `precio_producto` decimal(6,2) NOT NULL,
  `foto_producto` varchar(255) DEFAULT NULL,
  `id_categoria` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos_mc`
--

INSERT INTO `productos_mc` (`id`, `nombre_producto`, `precio_producto`, `foto_producto`, `id_categoria`) VALUES
(1, 'Big Mac', 5.50, 'http://dam2.colexio-karbo.com:7000/2025-27/cpineiro/imagenes/bigmc.jpg', 1),
(2, 'McRoyal Deluxe', 6.00, 'http://dam2.colexio-karbo.com:7000/2025-27/cpineiro/imagenes/mcroyal.jpg', 1),
(3, 'CBO', 6.20, 'http://dam2.colexio-karbo.com:7000/2025-27/cpineiro/imagenes/cbo.jpg', 1),
(4, 'Coca Cola', 2.00, 'http://dam2.colexio-karbo.com:7000/2025-27/cpineiro/imagenes/cocacola.jpg', 2),
(5, 'Aquarius', 2.00, 'http://dam2.colexio-karbo.com:7000/2025-27/cpineiro/imagenes/aquarius.jpg', 2),
(6, 'Agua', 1.50, 'http://dam2.colexio-karbo.com:7000/2025-27/cpineiro/imagenes/agua.jpg', 2),
(7, 'McFlurry KitKat', 3.50, 'http://dam2.colexio-karbo.com:7000/2025-27/cpineiro/imagenes/helado.jpg', 3),
(8, 'Cono de nata', 1.50, 'http://dam2.colexio-karbo.com:7000/2025-27/cpineiro/imagenes/cono.jpg', 3),
(9, 'Muffin Chocolate', 2.00, 'http://dam2.colexio-karbo.com:7000/2025-27/cpineiro/imagenes/muffin.jpg', 3),
(10, 'Hamburguesa de prueba', 4.95, NULL, 1),
(12, 'Patatas fritas', 2.30, 'https://mcdonalds.es/api/cms/images/Z9wMsTiBA97GitlI_Hero-patatas-fritas_desk.png?auto=compress&fm=webp', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `2026_27_biblioteca`
--
ALTER TABLE `2026_27_biblioteca`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `CATEGORIA` (`CATEGORIA`);

--
-- Indices de la tabla `2026_27_facturas`
--
ALTER TABLE `2026_27_facturas`
  ADD PRIMARY KEY (`NFACT`);

--
-- Indices de la tabla `2026_27_lin_fact`
--
ALTER TABLE `2026_27_lin_fact`
  ADD PRIMARY KEY (`NUMLIN`),
  ADD KEY `NUMFACT` (`NUMFACT`);

--
-- Indices de la tabla `2026_27_prodbiblioteca`
--
ALTER TABLE `2026_27_prodbiblioteca`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `CATEGORIA` (`CATEGORIA`);

--
-- Indices de la tabla `categorias_mc`
--
ALTER TABLE `categorias_mc`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD PRIMARY KEY (`ID`);

--
-- Indices de la tabla `examen_cliente`
--
ALTER TABLE `examen_cliente`
  ADD PRIMARY KEY (`ID`);

--
-- Indices de la tabla `productos_mc`
--
ALTER TABLE `productos_mc`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_categoria` (`id_categoria`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `2026_27_biblioteca`
--
ALTER TABLE `2026_27_biblioteca`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `2026_27_facturas`
--
ALTER TABLE `2026_27_facturas`
  MODIFY `NFACT` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=80;

--
-- AUTO_INCREMENT de la tabla `2026_27_lin_fact`
--
ALTER TABLE `2026_27_lin_fact`
  MODIFY `NUMLIN` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=97;

--
-- AUTO_INCREMENT de la tabla `2026_27_prodbiblioteca`
--
ALTER TABLE `2026_27_prodbiblioteca`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de la tabla `categorias_mc`
--
ALTER TABLE `categorias_mc`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `empleados`
--
ALTER TABLE `empleados`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `examen_cliente`
--
ALTER TABLE `examen_cliente`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `productos_mc`
--
ALTER TABLE `productos_mc`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `2026_27_lin_fact`
--
ALTER TABLE `2026_27_lin_fact`
  ADD CONSTRAINT `2026_27_lin_fact_ibfk_1` FOREIGN KEY (`NUMFACT`) REFERENCES `2026_27_facturas` (`NFACT`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `2026_27_prodbiblioteca`
--
ALTER TABLE `2026_27_prodbiblioteca`
  ADD CONSTRAINT `2026_27_prodbiblioteca_ibfk_1` FOREIGN KEY (`CATEGORIA`) REFERENCES `2026_27_biblioteca` (`CATEGORIA`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `productos_mc`
--
ALTER TABLE `productos_mc`
  ADD CONSTRAINT `productos_mc_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categorias_mc` (`id`);
--
-- Base de datos: `ffernandez`
--
CREATE DATABASE IF NOT EXISTS `ffernandez` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `ffernandez`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `foto` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id`, `nombre`, `foto`) VALUES
(1, 'Hamburguesas', 'hamburguesas.jpg'),
(2, 'Entrantes', 'entrantes.jpg'),
(3, 'Bebidas', 'bebidas.jpg'),
(4, 'Postres', 'postres.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `categoria_id` int(11) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `disponible` tinyint(1) NOT NULL DEFAULT 1,
  `tiempo_estimado_min` int(11) NOT NULL DEFAULT 5,
  `descripcion` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `categoria_id`, `precio`, `disponible`, `tiempo_estimado_min`, `descripcion`) VALUES
(1, 'Burger BBQ Bacon', 1, 11.00, 1, 12, 'Doble carne, bacon crujiente, cebolla caramelizada y salsa BBQ'),
(2, 'Burger Veggie', 1, 9.50, 1, 9, 'Medallón de garbanzos y espinacas con aguacate'),
(3, 'Patatas Bravas', 2, 4.50, 1, 6, 'Patatas caseras con salsa brava y alioli'),
(4, 'Aros de Cebolla', 2, 5.00, 1, 5, '8 unidades crujientes con salsa ranchera'),
(5, 'Refresco Cola 33cl', 3, 2.20, 1, 1, 'Lata fría'),
(6, 'Agua Mineral 50cl', 3, 1.80, 1, 1, 'Botella sin gas'),
(7, 'Helado de Crema', 4, 4.80, 1, 2, 'Helado de crema sabor vainilla');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_productos_categoria` (`categoria_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `fk_productos_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`) ON UPDATE CASCADE;
--
-- Base de datos: `hlens`
--
CREATE DATABASE IF NOT EXISTS `hlens` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `hlens`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id_categoria` int(11) NOT NULL,
  `categoria` varchar(100) NOT NULL,
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id_categoria`, `categoria`, `foto`) VALUES
(1, 'Hamburguesas', 'hamburguesas.png');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `producto` varchar(150) NOT NULL,
  `id_categoria` int(11) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `disponibilidad` tinyint(1) NOT NULL DEFAULT 1,
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `producto`, `id_categoria`, `precio`, `disponibilidad`, `foto`) VALUES
(1, 'Big Mac', 1, 5.50, 1, 'bigmac.png');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `id_categoria` (`id_categoria`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `fk_producto_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`) ON UPDATE CASCADE;
--
-- Base de datos: `javalos`
--
CREATE DATABASE IF NOT EXISTS `javalos` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `javalos`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id` int(11) NOT NULL,
  `nombre` varchar(80) NOT NULL,
  `imagen` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id`, `nombre`, `imagen`) VALUES
(1, 'Hamburguesas', 'hamburguesas.png'),
(2, 'Bebidas', 'Bebidas.png');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `categoria_id` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `disponible` tinyint(1) NOT NULL DEFAULT 1,
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `categoria_id`, `nombre`, `descripcion`, `precio`, `disponible`, `foto`) VALUES
(1, 1, 'Doble Cheeseburger', 'Doble carne, queso cheddar, cebolla y salsa especial', 6.50, 1, 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=600'),
(2, 1, 'Hamburguesa clasica', 'Carne de vacuno, Lechuga, Tomate, Queso', 3.50, 1, 'https://images.unsplash.com/photo-1550547660-d9450f859349?w=600'),
(3, 2, 'Coca cola', '225ml', 1.30, 1, 'https://images.unsplash.com/photo-1583310697016-c8fdf642bd4b?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categoria_id` (`categoria_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`);
--
-- Base de datos: `lmella`
--
CREATE DATABASE IF NOT EXISTS `lmella` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `lmella`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alquiler_vehiculos`
--

CREATE TABLE `alquiler_vehiculos` (
  `ID` int(11) NOT NULL,
  `ID_VEHICULO` int(11) DEFAULT NULL,
  `ID_USUARIO` int(11) DEFAULT NULL,
  `FECHA_RECOGIDA` datetime NOT NULL,
  `FECHA_DEVOLUCION` datetime DEFAULT NULL,
  `TIEMPO_ALQUILADO` int(11) DEFAULT NULL,
  `TIPO_ALQUILER` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `alquiler_vehiculos`
--

INSERT INTO `alquiler_vehiculos` (`ID`, `ID_VEHICULO`, `ID_USUARIO`, `FECHA_RECOGIDA`, `FECHA_DEVOLUCION`, `TIEMPO_ALQUILADO`, `TIPO_ALQUILER`) VALUES
(17, 3, 1, '2026-12-05 00:00:00', '2026-12-10 00:00:00', NULL, 'dias'),
(18, 5, 1, '2026-12-04 00:00:00', NULL, 1, 'horas'),
(19, 6, 10, '2026-12-04 00:00:00', NULL, 1, 'horas'),
(20, 6, 10, '2026-12-04 00:00:00', NULL, 1, 'horas');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `autores`
--

CREATE TABLE `autores` (
  `id_autor` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `fecha_fallecimiento` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `autores`
--

INSERT INTO `autores` (`id_autor`, `nombre`, `fecha_nacimiento`, `fecha_fallecimiento`) VALUES
(1, 'Miguel de Cervantes', '1547-09-29', '1616-04-22'),
(2, 'Fernando de Rojas', '1470-01-01', '1541-04-01'),
(3, 'Leopoldo Alas \'Clarín\'', '1852-04-25', '1901-06-13'),
(4, 'Benito Pérez Galdós', '1843-05-10', '1920-01-04'),
(5, 'Carmen Laforet', '1921-09-06', '2004-02-28'),
(6, 'Federico García Lorca', '1898-06-05', '1936-08-18'),
(7, 'Emilia Pardo Bazán', '1851-09-16', '1921-05-12'),
(8, 'Miguel Mihura', '1905-07-21', '1977-10-28'),
(9, 'Lope de Vega', '1562-11-25', '1635-08-27');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `ID` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados`
--

CREATE TABLE `empleados` (
  `ID` int(11) NOT NULL,
  `USUARIO` varchar(255) NOT NULL,
  `CONTRASENA` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleados`
--

INSERT INTO `empleados` (`ID`, `USUARIO`, `CONTRASENA`) VALUES
(1, 'usuario1', 'contrasena');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `libros`
--

CREATE TABLE `libros` (
  `id_libro` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `numero_ejemplares` int(11) NOT NULL DEFAULT 0,
  `editorial` varchar(255) NOT NULL,
  `numero_paginas` int(11) DEFAULT NULL,
  `anno_edicion` int(11) DEFAULT NULL,
  `id_autor` int(11) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `libros`
--

INSERT INTO `libros` (`id_libro`, `titulo`, `numero_ejemplares`, `editorial`, `numero_paginas`, `anno_edicion`, `id_autor`, `activo`) VALUES
(1, 'Don Quijote de la Mancha', 10, 'Francisco de Robles', 1056, 1615, 1, 1),
(2, 'La Celestina', 8, 'Fadrique de Basilea', 320, 1499, 2, 1),
(3, 'La Regenta', 6, 'Daniel Cortezo y Cía.', 928, 1884, 3, 1),
(4, 'Fortunata y Jacinta', 7, 'La Guirnalda', 1120, 1887, 4, 1),
(5, 'Doña Perfecta', 5, 'La Guirnalda', 288, 1876, 4, 1),
(6, 'Fuenteovejuna', 12, 'Viuda de Alonso Martín', 160, 1619, 9, 1),
(7, 'Nada', 9, 'Ediciones Destino', 304, 1945, 5, 1),
(8, 'La insolación', 4, 'Editorial Planeta', 368, 1963, 5, 1),
(9, 'Poema del cante jondo', 6, 'Ediciones Ulises', 144, 1931, 6, 1),
(10, 'Bodas de sangre', 11, 'Ediciones del Árbol', 128, 1933, 6, 1),
(11, 'Los pazos de Ulloa', 7, 'Daniel Cortezo y Cía.', 384, 1886, 7, 1),
(12, 'Insolación', 5, 'Sucesores de Rivadeneyra', 256, 1889, 7, 1),
(13, 'Tres sombreros de copa', 10, 'Alfil', 112, 1952, 8, 1),
(14, 'Romancero gitano', 14, 'Revista de Occidente', 160, 1928, 6, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `prestamos`
--

CREATE TABLE `prestamos` (
  `id_prestamo` int(11) NOT NULL,
  `id_libro` int(11) NOT NULL,
  `id_socio` int(11) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `fecha_devolucion` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `ID` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `precio` decimal(4,2) NOT NULL,
  `categoria` int(11) NOT NULL,
  `disponible` tinyint(1) NOT NULL,
  `imagen` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ps_categorias`
--

CREATE TABLE `ps_categorias` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ps_categorias`
--

INSERT INTO `ps_categorias` (`id`, `nombre`) VALUES
(1, 'Perros'),
(2, 'Gatos'),
(3, 'Aves'),
(4, 'Peces');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ps_productos`
--

CREATE TABLE `ps_productos` (
  `id` int(11) NOT NULL,
  `categoria_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(8,2) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ps_productos`
--

INSERT INTO `ps_productos` (`id`, `categoria_id`, `nombre`, `descripcion`, `precio`, `stock`) VALUES
(1, 1, 'Pienso adulto 3 kg', 'Pienso completo para perros adultos.', 14.95, 20),
(2, 2, 'Rascador', 'Rascador de sisal con base estable.', 24.50, 8),
(3, 3, 'Mezcla de semillas', 'Alimento para canarios, 1 kg.', 4.20, 35),
(4, 4, 'Pecera 20 L', 'Pecera de cristal con filtro.', 39.90, 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `socios`
--

CREATE TABLE `socios` (
  `id_socio` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `apellidos` varchar(255) NOT NULL,
  `edad` int(11) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  `telefono` char(9) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `ID` int(11) NOT NULL,
  `NOMBRE` varchar(255) NOT NULL,
  `APELLIDOS` varchar(255) NOT NULL,
  `EDAD` smallint(6) DEFAULT NULL,
  `PROVINCIA` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`ID`, `NOMBRE`, `APELLIDOS`, `EDAD`, `PROVINCIA`) VALUES
(1, 'Carlos', 'García López', 34, 'Madrid'),
(2, 'María', 'Rodríguez Sánchez', 28, 'A Coruña'),
(3, 'Javier', 'Martínez Fernández', 45, 'Barcelona'),
(4, 'Lucía', 'Gómez Pérez', 31, 'Valencia'),
(5, 'David', 'López González', 52, 'Sevilla'),
(6, 'Ana', 'Sánchez Ruiz', 24, 'Pontevedra'),
(7, 'Pablo', 'Díaz Moreno', 39, 'Málaga'),
(8, 'Elena', 'Álvarez Jiménez', 41, 'Vizcaya'),
(9, 'Miguel', 'Muñoz Romero', 29, NULL),
(10, 'Sara', 'Alonso Navarro', NULL, 'Zaragoza');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vehiculos`
--

CREATE TABLE `vehiculos` (
  `ID` int(11) NOT NULL,
  `NOMBRE` varchar(255) NOT NULL,
  `CARACTERISTICA_ESPECIAL` text DEFAULT NULL,
  `TIPO_VEHICULO` varchar(255) NOT NULL,
  `MATRICULA` char(7) NOT NULL,
  `NUM_PLAZAS` smallint(6) DEFAULT NULL,
  `FOTO` varchar(255) DEFAULT NULL,
  `PRECIO_ALQUILER` decimal(5,2) DEFAULT NULL,
  `ESTADO` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `vehiculos`
--

INSERT INTO `vehiculos` (`ID`, `NOMBRE`, `CARACTERISTICA_ESPECIAL`, `TIPO_VEHICULO`, `MATRICULA`, `NUM_PLAZAS`, `FOTO`, `PRECIO_ALQUILER`, `ESTADO`) VALUES
(1, 'Seat Ibiza 1.0 TSI', 'Equipado con pantalla táctil de 8 pulgadas, conectividad Apple CarPlay y Android Auto, sensores de aparcamiento traseros y control de crucero adaptativo. Consumo urbano muy reducido.', 'coches', '1234BCD', 5, 'ibiza.jpg', 3.50, 'No disponible'),
(2, 'Toyota Corolla Hybrid', 'Sistema híbrido autorrecargable con etiqueta ambiental ECO, cambio automático e-CVT, cámara de visión trasera y asistente de mantenimiento de carril. Ideal para zonas de bajas emisiones.', 'coches', '5678FGH', 5, 'corolla.jpg', 4.80, 'No disponible'),
(3, 'Volkswagen Golf GTI', 'Motor deportivo turboalimentado de 245 CV, suspensión deportiva rebajada, asientos tipo bucket con tapicería clásica a cuadros, faros Matrix LED y selector de modos de conducción.', 'coches', '9012JKL', 5, 'golf.jpg', 6.50, 'No disponible'),
(4, 'Ford Transit Custom', 'Zona de carga panelada con suelo antideslizante, puerta lateral corredera de gran apertura, mampara separadora de acero y capacidad para transportar hasta 3 europalets.', 'furgonetas', '3456MNP', 3, 'transit.jpg', 7.50, 'No disponible'),
(5, 'Mercedes-Benz Vito Tourer', 'Configuración de 9 plazas modulables sobre raíles, doble puerta lateral deslizante, climatización independiente para las filas traseras y cristales tintados de privacidad.', 'furgonetas', '7890QRS', 9, 'vito.jpg', 9.55, 'No disponible'),
(6, 'Renault Kangoo Express', 'Furgoneta compacta muy maniobrable en ciudad, asiento del pasajero abatible para ampliar la longitud de carga hasta 3 metros y puertas traseras asimétricas con apertura de 180 grados.', 'furgonetas', '2345TVW', 2, 'kangoo.jpg', 5.20, 'No disponible'),
(7, 'Iveco Daily Caja Cerrada', 'Caja cerrada de aluminio de 20 metros cúbicos equipada con plataforma elevadora trasera hidráulica de 750 kg y rieles interiores de sujeción de carga. Conducible con carnet B.', 'camiones', '6789XYZ', 3, 'iveco.jpg', 13.00, 'Disponible'),
(8, 'Mercedes-Benz Actros 1845', 'Cabeza tractora de largo recorrido con cabina GigaSpace de suelo plano, doble litera, retardador hidráulico secundario, control predictivo de tren de rodaje y nevera integrada.', 'camiones', '1122BBC', 2, 'actros.jpg', 28.00, 'Disponible'),
(9, 'Mercedes-Benz Sprinter Minibus', 'Minibús adaptado con escalón eléctrico retráctil, butacas reclinables con cinturones de tres puntos, puerto USB en cada asiento, bodega trasera para equipaje y aire acondicionado reforzado.', 'buses', '3344DDF', 22, 'sprinter.jpg', 19.00, 'Disponible'),
(10, 'Irizar i6 Autocar Gran Turismo', 'Autocar de lujo para rutas internacionales equipado con aseo a bordo, pantallas individuales de entretenimiento, conexión Wi-Fi, máquina de café, sistema de sonido envolvente y amplio maletero inferior.', 'buses', '5566GGH', 55, 'irizar.jpg', 45.00, 'Disponible');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alquiler_vehiculos`
--
ALTER TABLE `alquiler_vehiculos`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `ID_VEHICULO` (`ID_VEHICULO`),
  ADD KEY `ID_USUARIO` (`ID_USUARIO`);

--
-- Indices de la tabla `autores`
--
ALTER TABLE `autores`
  ADD PRIMARY KEY (`id_autor`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`ID`);

--
-- Indices de la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `USUARIO` (`USUARIO`);

--
-- Indices de la tabla `libros`
--
ALTER TABLE `libros`
  ADD PRIMARY KEY (`id_libro`),
  ADD KEY `id_autor` (`id_autor`);

--
-- Indices de la tabla `prestamos`
--
ALTER TABLE `prestamos`
  ADD PRIMARY KEY (`id_prestamo`),
  ADD KEY `id_libro` (`id_libro`),
  ADD KEY `id_socio` (`id_socio`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`ID`);

--
-- Indices de la tabla `ps_categorias`
--
ALTER TABLE `ps_categorias`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `ps_productos`
--
ALTER TABLE `ps_productos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categoria_id` (`categoria_id`);

--
-- Indices de la tabla `socios`
--
ALTER TABLE `socios`
  ADD PRIMARY KEY (`id_socio`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`ID`);

--
-- Indices de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `alquiler_vehiculos`
--
ALTER TABLE `alquiler_vehiculos`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `autores`
--
ALTER TABLE `autores`
  MODIFY `id_autor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `empleados`
--
ALTER TABLE `empleados`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `libros`
--
ALTER TABLE `libros`
  MODIFY `id_libro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `prestamos`
--
ALTER TABLE `prestamos`
  MODIFY `id_prestamo` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `ps_categorias`
--
ALTER TABLE `ps_categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `ps_productos`
--
ALTER TABLE `ps_productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `socios`
--
ALTER TABLE `socios`
  MODIFY `id_socio` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `alquiler_vehiculos`
--
ALTER TABLE `alquiler_vehiculos`
  ADD CONSTRAINT `alquiler_vehiculos_ibfk_1` FOREIGN KEY (`ID_VEHICULO`) REFERENCES `vehiculos` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `alquiler_vehiculos_ibfk_2` FOREIGN KEY (`ID_USUARIO`) REFERENCES `usuarios` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `libros`
--
ALTER TABLE `libros`
  ADD CONSTRAINT `libros_ibfk_1` FOREIGN KEY (`id_autor`) REFERENCES `autores` (`id_autor`);

--
-- Filtros para la tabla `prestamos`
--
ALTER TABLE `prestamos`
  ADD CONSTRAINT `prestamos_ibfk_1` FOREIGN KEY (`id_libro`) REFERENCES `libros` (`id_libro`),
  ADD CONSTRAINT `prestamos_ibfk_2` FOREIGN KEY (`id_socio`) REFERENCES `socios` (`id_socio`);

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`categoria`) REFERENCES `categorias` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `ps_productos`
--
ALTER TABLE `ps_productos`
  ADD CONSTRAINT `ps_productos_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `ps_categorias` (`id`);
--
-- Base de datos: `lrodriguez_db`
--
CREATE DATABASE IF NOT EXISTS `lrodriguez_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `lrodriguez_db`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `imagen` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id`, `nombre`, `imagen`) VALUES
(1, 'Hamburguesas', 'hamburguesas.png'),
(2, 'Bebidas', 'bebidas.png'),
(3, 'Complementos', 'complementos.png');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT 1,
  `tiempo_preparacion` int(11) NOT NULL DEFAULT 60,
  `categoria_id` int(11) NOT NULL,
  `imagen` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `precio`, `estado`, `tiempo_preparacion`, `categoria_id`, `imagen`) VALUES
(1, 'Hamburguesa Clásica', 8.50, 1, 10, 1, 'clasica.png'),
(2, 'Hamburguesa Peruana', 10.90, 1, 12, 1, 'peruana.png'),
(3, 'Cocacola', 2.20, 1, 1, 2, 'cola.png'),
(4, 'Patatas Fritas', 3.50, 1, 5, 3, 'patatas.png'),
(6, 'Hamburguesa Clásica', 9.00, 1, 10, 1, 'clasica.png');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_producto_categoria` (`categoria_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `fk_producto_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`) ON UPDATE CASCADE;
--
-- Base de datos: `mmarquez_comida`
--
CREATE DATABASE IF NOT EXISTS `mmarquez_comida` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `mmarquez_comida`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `precio` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `precio`) VALUES
(1, 'Hamburguesa clásica', 5.5),
(2, 'Hamburguesa con queso', 6),
(3, 'Patatas fritas', 2.5),
(4, 'Nuggets', 4),
(5, 'Refresco', 2),
(6, 'Helado', 2.5);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
--
-- Base de datos: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Settings related to Designer';

--
-- Volcado de datos para la tabla `pma__designer_settings`
--

INSERT INTO `pma__designer_settings` (`username`, `settings_data`) VALUES
('dam2', '{\"angular_direct\":\"direct\",\"snap_to_grid\":\"off\",\"relation_lines\":\"true\",\"full_screen\":\"off\"}');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Saved export templates';

--
-- Volcado de datos para la tabla `pma__export_templates`
--

INSERT INTO `pma__export_templates` (`id`, `username`, `export_type`, `template_name`, `template_data`) VALUES
(1, 'dam2', 'database', 'kahoot_lemartinez', '{\"quick_or_custom\":\"quick\",\"what\":\"sql\",\"structure_or_data_forced\":\"0\",\"table_select[]\":[\"cuestionarios\",\"opciones\",\"preguntas\",\"respuestas\",\"usuarios\"],\"table_structure[]\":[\"cuestionarios\",\"opciones\",\"preguntas\",\"respuestas\",\"usuarios\"],\"table_data[]\":[\"cuestionarios\",\"opciones\",\"preguntas\",\"respuestas\",\"usuarios\"],\"aliases_new\":\"\",\"output_format\":\"sendit\",\"filename_template\":\"@DATABASE@\",\"remember_template\":\"on\",\"charset\":\"utf-8\",\"compression\":\"none\",\"maxsize\":\"\",\"codegen_structure_or_data\":\"data\",\"codegen_format\":\"0\",\"csv_separator\":\",\",\"csv_enclosed\":\"\\\"\",\"csv_escaped\":\"\\\"\",\"csv_terminated\":\"AUTO\",\"csv_null\":\"NULL\",\"csv_columns\":\"something\",\"csv_structure_or_data\":\"data\",\"excel_null\":\"NULL\",\"excel_columns\":\"something\",\"excel_edition\":\"win\",\"excel_structure_or_data\":\"data\",\"json_structure_or_data\":\"data\",\"json_unicode\":\"something\",\"latex_caption\":\"something\",\"latex_structure_or_data\":\"structure_and_data\",\"latex_structure_caption\":\"Estructura de la tabla @TABLE@\",\"latex_structure_continued_caption\":\"Estructura de la tabla @TABLE@ (continúa)\",\"latex_structure_label\":\"tab:@TABLE@-structure\",\"latex_relation\":\"something\",\"latex_comments\":\"something\",\"latex_mime\":\"something\",\"latex_columns\":\"something\",\"latex_data_caption\":\"Contenido de la tabla @TABLE@\",\"latex_data_continued_caption\":\"Contenido de la tabla @TABLE@ (continúa)\",\"latex_data_label\":\"tab:@TABLE@-data\",\"latex_null\":\"\\\\textit{NULL}\",\"mediawiki_structure_or_data\":\"structure_and_data\",\"mediawiki_caption\":\"something\",\"mediawiki_headers\":\"something\",\"htmlword_structure_or_data\":\"structure_and_data\",\"htmlword_null\":\"NULL\",\"ods_null\":\"NULL\",\"ods_structure_or_data\":\"data\",\"odt_structure_or_data\":\"structure_and_data\",\"odt_relation\":\"something\",\"odt_comments\":\"something\",\"odt_mime\":\"something\",\"odt_columns\":\"something\",\"odt_null\":\"NULL\",\"pdf_report_title\":\"\",\"pdf_structure_or_data\":\"structure_and_data\",\"phparray_structure_or_data\":\"data\",\"sql_include_comments\":\"something\",\"sql_header_comment\":\"\",\"sql_use_transaction\":\"something\",\"sql_compatibility\":\"NONE\",\"sql_structure_or_data\":\"structure_and_data\",\"sql_create_table\":\"something\",\"sql_auto_increment\":\"something\",\"sql_create_view\":\"something\",\"sql_procedure_function\":\"something\",\"sql_create_trigger\":\"something\",\"sql_backquotes\":\"something\",\"sql_type\":\"INSERT\",\"sql_insert_syntax\":\"both\",\"sql_max_query_size\":\"50000\",\"sql_hex_for_binary\":\"something\",\"sql_utc_time\":\"something\",\"texytext_structure_or_data\":\"structure_and_data\",\"texytext_null\":\"NULL\",\"xml_structure_or_data\":\"data\",\"xml_export_events\":\"something\",\"xml_export_functions\":\"something\",\"xml_export_procedures\":\"something\",\"xml_export_tables\":\"something\",\"xml_export_triggers\":\"something\",\"xml_export_views\":\"something\",\"xml_export_contents\":\"something\",\"yaml_structure_or_data\":\"data\",\"\":null,\"lock_tables\":null,\"as_separate_files\":null,\"csv_removeCRLF\":null,\"excel_removeCRLF\":null,\"json_pretty_print\":null,\"htmlword_columns\":null,\"ods_columns\":null,\"sql_dates\":null,\"sql_relation\":null,\"sql_mime\":null,\"sql_disable_fk\":null,\"sql_views_as_tables\":null,\"sql_metadata\":null,\"sql_create_database\":null,\"sql_drop_table\":null,\"sql_if_not_exists\":null,\"sql_simple_view_export\":null,\"sql_view_current_user\":null,\"sql_or_replace_view\":null,\"sql_truncate\":null,\"sql_delayed\":null,\"sql_ignore\":null,\"texytext_columns\":null}'),
(2, 'dam2', 'database', 'kahoot', '{\"quick_or_custom\":\"quick\",\"what\":\"sql\",\"structure_or_data_forced\":\"0\",\"table_select[]\":[\"Cuestionarios\",\"Opciones\",\"Preguntas\",\"Usuarios\"],\"table_structure[]\":[\"Cuestionarios\",\"Opciones\",\"Preguntas\",\"Usuarios\"],\"table_data[]\":[\"Cuestionarios\",\"Opciones\",\"Preguntas\",\"Usuarios\"],\"aliases_new\":\"\",\"output_format\":\"sendit\",\"filename_template\":\"@DATABASE@\",\"remember_template\":\"on\",\"charset\":\"utf-8\",\"compression\":\"none\",\"maxsize\":\"\",\"codegen_structure_or_data\":\"data\",\"codegen_format\":\"0\",\"csv_separator\":\",\",\"csv_enclosed\":\"\\\"\",\"csv_escaped\":\"\\\"\",\"csv_terminated\":\"AUTO\",\"csv_null\":\"NULL\",\"csv_columns\":\"something\",\"csv_structure_or_data\":\"data\",\"excel_null\":\"NULL\",\"excel_columns\":\"something\",\"excel_edition\":\"win\",\"excel_structure_or_data\":\"data\",\"json_structure_or_data\":\"data\",\"json_unicode\":\"something\",\"latex_caption\":\"something\",\"latex_structure_or_data\":\"structure_and_data\",\"latex_structure_caption\":\"Structure of table @TABLE@\",\"latex_structure_continued_caption\":\"Structure of table @TABLE@ (continued)\",\"latex_structure_label\":\"tab:@TABLE@-structure\",\"latex_relation\":\"something\",\"latex_comments\":\"something\",\"latex_mime\":\"something\",\"latex_columns\":\"something\",\"latex_data_caption\":\"Content of table @TABLE@\",\"latex_data_continued_caption\":\"Content of table @TABLE@ (continued)\",\"latex_data_label\":\"tab:@TABLE@-data\",\"latex_null\":\"\\\\textit{NULL}\",\"mediawiki_structure_or_data\":\"structure_and_data\",\"mediawiki_caption\":\"something\",\"mediawiki_headers\":\"something\",\"htmlword_structure_or_data\":\"structure_and_data\",\"htmlword_null\":\"NULL\",\"ods_null\":\"NULL\",\"ods_structure_or_data\":\"data\",\"odt_structure_or_data\":\"structure_and_data\",\"odt_relation\":\"something\",\"odt_comments\":\"something\",\"odt_mime\":\"something\",\"odt_columns\":\"something\",\"odt_null\":\"NULL\",\"pdf_report_title\":\"\",\"pdf_structure_or_data\":\"structure_and_data\",\"phparray_structure_or_data\":\"data\",\"sql_include_comments\":\"something\",\"sql_header_comment\":\"\",\"sql_use_transaction\":\"something\",\"sql_compatibility\":\"NONE\",\"sql_structure_or_data\":\"structure_and_data\",\"sql_create_table\":\"something\",\"sql_auto_increment\":\"something\",\"sql_create_view\":\"something\",\"sql_procedure_function\":\"something\",\"sql_create_trigger\":\"something\",\"sql_backquotes\":\"something\",\"sql_type\":\"INSERT\",\"sql_insert_syntax\":\"both\",\"sql_max_query_size\":\"50000\",\"sql_hex_for_binary\":\"something\",\"sql_utc_time\":\"something\",\"texytext_structure_or_data\":\"structure_and_data\",\"texytext_null\":\"NULL\",\"xml_structure_or_data\":\"data\",\"xml_export_events\":\"something\",\"xml_export_functions\":\"something\",\"xml_export_procedures\":\"something\",\"xml_export_tables\":\"something\",\"xml_export_triggers\":\"something\",\"xml_export_views\":\"something\",\"xml_export_contents\":\"something\",\"yaml_structure_or_data\":\"data\",\"\":null,\"lock_tables\":null,\"as_separate_files\":null,\"csv_removeCRLF\":null,\"excel_removeCRLF\":null,\"json_pretty_print\":null,\"htmlword_columns\":null,\"ods_columns\":null,\"sql_dates\":null,\"sql_relation\":null,\"sql_mime\":null,\"sql_disable_fk\":null,\"sql_views_as_tables\":null,\"sql_metadata\":null,\"sql_create_database\":null,\"sql_drop_table\":null,\"sql_if_not_exists\":null,\"sql_simple_view_export\":null,\"sql_view_current_user\":null,\"sql_or_replace_view\":null,\"sql_truncate\":null,\"sql_delayed\":null,\"sql_ignore\":null,\"texytext_columns\":null}'),
(5, 'dam2', 'database', 'karbo_aviqueira', '{\"quick_or_custom\":\"quick\",\"what\":\"sql\",\"structure_or_data_forced\":\"0\",\"table_select[]\":[\"clase\",\"cliente\",\"cliente_membresia\",\"entrenador_conversaciones\",\"entrenador_mensajes\",\"pedido\",\"pedido_detalle\",\"producto\",\"reserva_clase\",\"soporte_mensajes\",\"soporte_tickets\"],\"table_structure[]\":[\"clase\",\"cliente\",\"cliente_membresia\",\"entrenador_conversaciones\",\"entrenador_mensajes\",\"pedido\",\"pedido_detalle\",\"producto\",\"reserva_clase\",\"soporte_mensajes\",\"soporte_tickets\"],\"table_data[]\":[\"clase\",\"cliente\",\"cliente_membresia\",\"entrenador_conversaciones\",\"entrenador_mensajes\",\"pedido\",\"pedido_detalle\",\"producto\",\"reserva_clase\",\"soporte_mensajes\",\"soporte_tickets\"],\"aliases_new\":\"\",\"output_format\":\"sendit\",\"filename_template\":\"@DATABASE@\",\"remember_template\":\"on\",\"charset\":\"utf-8\",\"compression\":\"none\",\"maxsize\":\"\",\"codegen_structure_or_data\":\"data\",\"codegen_format\":\"0\",\"csv_separator\":\",\",\"csv_enclosed\":\"\\\"\",\"csv_escaped\":\"\\\"\",\"csv_terminated\":\"AUTO\",\"csv_null\":\"NULL\",\"csv_columns\":\"something\",\"csv_structure_or_data\":\"data\",\"excel_null\":\"NULL\",\"excel_columns\":\"something\",\"excel_edition\":\"win\",\"excel_structure_or_data\":\"data\",\"json_structure_or_data\":\"data\",\"json_unicode\":\"something\",\"latex_caption\":\"something\",\"latex_structure_or_data\":\"structure_and_data\",\"latex_structure_caption\":\"Structure of table @TABLE@\",\"latex_structure_continued_caption\":\"Structure of table @TABLE@ (continued)\",\"latex_structure_label\":\"tab:@TABLE@-structure\",\"latex_relation\":\"something\",\"latex_comments\":\"something\",\"latex_mime\":\"something\",\"latex_columns\":\"something\",\"latex_data_caption\":\"Content of table @TABLE@\",\"latex_data_continued_caption\":\"Content of table @TABLE@ (continued)\",\"latex_data_label\":\"tab:@TABLE@-data\",\"latex_null\":\"\\\\textit{NULL}\",\"mediawiki_structure_or_data\":\"structure_and_data\",\"mediawiki_caption\":\"something\",\"mediawiki_headers\":\"something\",\"htmlword_structure_or_data\":\"structure_and_data\",\"htmlword_null\":\"NULL\",\"ods_null\":\"NULL\",\"ods_structure_or_data\":\"data\",\"odt_structure_or_data\":\"structure_and_data\",\"odt_relation\":\"something\",\"odt_comments\":\"something\",\"odt_mime\":\"something\",\"odt_columns\":\"something\",\"odt_null\":\"NULL\",\"pdf_report_title\":\"\",\"pdf_structure_or_data\":\"structure_and_data\",\"phparray_structure_or_data\":\"data\",\"sql_include_comments\":\"something\",\"sql_header_comment\":\"\",\"sql_use_transaction\":\"something\",\"sql_compatibility\":\"NONE\",\"sql_structure_or_data\":\"structure_and_data\",\"sql_create_table\":\"something\",\"sql_auto_increment\":\"something\",\"sql_create_view\":\"something\",\"sql_procedure_function\":\"something\",\"sql_create_trigger\":\"something\",\"sql_backquotes\":\"something\",\"sql_type\":\"INSERT\",\"sql_insert_syntax\":\"both\",\"sql_max_query_size\":\"50000\",\"sql_hex_for_binary\":\"something\",\"sql_utc_time\":\"something\",\"texytext_structure_or_data\":\"structure_and_data\",\"texytext_null\":\"NULL\",\"xml_structure_or_data\":\"data\",\"xml_export_events\":\"something\",\"xml_export_functions\":\"something\",\"xml_export_procedures\":\"something\",\"xml_export_tables\":\"something\",\"xml_export_triggers\":\"something\",\"xml_export_views\":\"something\",\"xml_export_contents\":\"something\",\"yaml_structure_or_data\":\"data\",\"\":null,\"lock_tables\":null,\"as_separate_files\":null,\"csv_removeCRLF\":null,\"excel_removeCRLF\":null,\"json_pretty_print\":null,\"htmlword_columns\":null,\"ods_columns\":null,\"sql_dates\":null,\"sql_relation\":null,\"sql_mime\":null,\"sql_disable_fk\":null,\"sql_views_as_tables\":null,\"sql_metadata\":null,\"sql_create_database\":null,\"sql_drop_table\":null,\"sql_if_not_exists\":null,\"sql_simple_view_export\":null,\"sql_view_current_user\":null,\"sql_or_replace_view\":null,\"sql_truncate\":null,\"sql_delayed\":null,\"sql_ignore\":null,\"texytext_columns\":null}'),
(6, 'dam2', 'database', 'cmosquera', '{\"quick_or_custom\":\"quick\",\"what\":\"sql\",\"structure_or_data_forced\":\"0\",\"table_select[]\":[\"candidaturas\",\"ofertas\",\"perfiles\",\"perfiles_empresas\",\"perfiles_estudiantes\",\"perfiles_particulares\",\"usuarios\"],\"table_structure[]\":[\"candidaturas\",\"ofertas\",\"perfiles\",\"perfiles_empresas\",\"perfiles_estudiantes\",\"perfiles_particulares\",\"usuarios\"],\"table_data[]\":[\"candidaturas\",\"ofertas\",\"perfiles\",\"perfiles_empresas\",\"perfiles_estudiantes\",\"perfiles_particulares\",\"usuarios\"],\"aliases_new\":\"\",\"output_format\":\"sendit\",\"filename_template\":\"@DATABASE@\",\"remember_template\":\"on\",\"charset\":\"utf-8\",\"compression\":\"none\",\"maxsize\":\"\",\"codegen_structure_or_data\":\"data\",\"codegen_format\":\"0\",\"csv_separator\":\",\",\"csv_enclosed\":\"\\\"\",\"csv_escaped\":\"\\\"\",\"csv_terminated\":\"AUTO\",\"csv_null\":\"NULL\",\"csv_columns\":\"something\",\"csv_structure_or_data\":\"data\",\"excel_null\":\"NULL\",\"excel_columns\":\"something\",\"excel_edition\":\"win\",\"excel_structure_or_data\":\"data\",\"json_structure_or_data\":\"data\",\"json_unicode\":\"something\",\"latex_caption\":\"something\",\"latex_structure_or_data\":\"structure_and_data\",\"latex_structure_caption\":\"Estructura de la tabla @TABLE@\",\"latex_structure_continued_caption\":\"Estructura de la tabla @TABLE@ (continúa)\",\"latex_structure_label\":\"tab:@TABLE@-structure\",\"latex_relation\":\"something\",\"latex_comments\":\"something\",\"latex_mime\":\"something\",\"latex_columns\":\"something\",\"latex_data_caption\":\"Contenido de la tabla @TABLE@\",\"latex_data_continued_caption\":\"Contenido de la tabla @TABLE@ (continúa)\",\"latex_data_label\":\"tab:@TABLE@-data\",\"latex_null\":\"\\\\textit{NULL}\",\"mediawiki_structure_or_data\":\"structure_and_data\",\"mediawiki_caption\":\"something\",\"mediawiki_headers\":\"something\",\"htmlword_structure_or_data\":\"structure_and_data\",\"htmlword_null\":\"NULL\",\"ods_null\":\"NULL\",\"ods_structure_or_data\":\"data\",\"odt_structure_or_data\":\"structure_and_data\",\"odt_relation\":\"something\",\"odt_comments\":\"something\",\"odt_mime\":\"something\",\"odt_columns\":\"something\",\"odt_null\":\"NULL\",\"pdf_report_title\":\"\",\"pdf_structure_or_data\":\"structure_and_data\",\"phparray_structure_or_data\":\"data\",\"sql_include_comments\":\"something\",\"sql_header_comment\":\"\",\"sql_use_transaction\":\"something\",\"sql_compatibility\":\"NONE\",\"sql_structure_or_data\":\"structure_and_data\",\"sql_create_table\":\"something\",\"sql_auto_increment\":\"something\",\"sql_create_view\":\"something\",\"sql_procedure_function\":\"something\",\"sql_create_trigger\":\"something\",\"sql_backquotes\":\"something\",\"sql_type\":\"INSERT\",\"sql_insert_syntax\":\"both\",\"sql_max_query_size\":\"50000\",\"sql_hex_for_binary\":\"something\",\"sql_utc_time\":\"something\",\"texytext_structure_or_data\":\"structure_and_data\",\"texytext_null\":\"NULL\",\"xml_structure_or_data\":\"data\",\"xml_export_events\":\"something\",\"xml_export_functions\":\"something\",\"xml_export_procedures\":\"something\",\"xml_export_tables\":\"something\",\"xml_export_triggers\":\"something\",\"xml_export_views\":\"something\",\"xml_export_contents\":\"something\",\"yaml_structure_or_data\":\"data\",\"\":null,\"lock_tables\":null,\"as_separate_files\":null,\"csv_removeCRLF\":null,\"excel_removeCRLF\":null,\"json_pretty_print\":null,\"htmlword_columns\":null,\"ods_columns\":null,\"sql_dates\":null,\"sql_relation\":null,\"sql_mime\":null,\"sql_disable_fk\":null,\"sql_views_as_tables\":null,\"sql_metadata\":null,\"sql_create_database\":null,\"sql_drop_table\":null,\"sql_if_not_exists\":null,\"sql_simple_view_export\":null,\"sql_view_current_user\":null,\"sql_or_replace_view\":null,\"sql_truncate\":null,\"sql_delayed\":null,\"sql_ignore\":null,\"texytext_columns\":null}'),
(7, 'dam2', 'database', 'bd_productos', '{\"quick_or_custom\":\"quick\",\"what\":\"sql\",\"structure_or_data_forced\":\"0\",\"table_select[]\":[\"categoria\",\"producto\"],\"table_structure[]\":[\"categoria\",\"producto\"],\"table_data[]\":[\"categoria\",\"producto\"],\"aliases_new\":\"\",\"output_format\":\"sendit\",\"filename_template\":\"@DATABASE@\",\"remember_template\":\"on\",\"charset\":\"utf-8\",\"compression\":\"none\",\"maxsize\":\"\",\"codegen_structure_or_data\":\"data\",\"codegen_format\":\"0\",\"csv_separator\":\",\",\"csv_enclosed\":\"\\\"\",\"csv_escaped\":\"\\\"\",\"csv_terminated\":\"AUTO\",\"csv_null\":\"NULL\",\"csv_columns\":\"something\",\"csv_structure_or_data\":\"data\",\"excel_null\":\"NULL\",\"excel_columns\":\"something\",\"excel_edition\":\"win\",\"excel_structure_or_data\":\"data\",\"json_structure_or_data\":\"data\",\"json_unicode\":\"something\",\"latex_caption\":\"something\",\"latex_structure_or_data\":\"structure_and_data\",\"latex_structure_caption\":\"Estructura de la tabla @TABLE@\",\"latex_structure_continued_caption\":\"Estructura de la tabla @TABLE@ (continúa)\",\"latex_structure_label\":\"tab:@TABLE@-structure\",\"latex_relation\":\"something\",\"latex_comments\":\"something\",\"latex_mime\":\"something\",\"latex_columns\":\"something\",\"latex_data_caption\":\"Contenido de la tabla @TABLE@\",\"latex_data_continued_caption\":\"Contenido de la tabla @TABLE@ (continúa)\",\"latex_data_label\":\"tab:@TABLE@-data\",\"latex_null\":\"\\\\textit{NULL}\",\"mediawiki_structure_or_data\":\"structure_and_data\",\"mediawiki_caption\":\"something\",\"mediawiki_headers\":\"something\",\"htmlword_structure_or_data\":\"structure_and_data\",\"htmlword_null\":\"NULL\",\"ods_null\":\"NULL\",\"ods_structure_or_data\":\"data\",\"odt_structure_or_data\":\"structure_and_data\",\"odt_relation\":\"something\",\"odt_comments\":\"something\",\"odt_mime\":\"something\",\"odt_columns\":\"something\",\"odt_null\":\"NULL\",\"pdf_report_title\":\"\",\"pdf_structure_or_data\":\"structure_and_data\",\"phparray_structure_or_data\":\"data\",\"sql_include_comments\":\"something\",\"sql_header_comment\":\"\",\"sql_use_transaction\":\"something\",\"sql_compatibility\":\"NONE\",\"sql_structure_or_data\":\"structure_and_data\",\"sql_create_table\":\"something\",\"sql_auto_increment\":\"something\",\"sql_create_view\":\"something\",\"sql_procedure_function\":\"something\",\"sql_create_trigger\":\"something\",\"sql_backquotes\":\"something\",\"sql_type\":\"INSERT\",\"sql_insert_syntax\":\"both\",\"sql_max_query_size\":\"50000\",\"sql_hex_for_binary\":\"something\",\"sql_utc_time\":\"something\",\"texytext_structure_or_data\":\"structure_and_data\",\"texytext_null\":\"NULL\",\"xml_structure_or_data\":\"data\",\"xml_export_events\":\"something\",\"xml_export_functions\":\"something\",\"xml_export_procedures\":\"something\",\"xml_export_tables\":\"something\",\"xml_export_triggers\":\"something\",\"xml_export_views\":\"something\",\"xml_export_contents\":\"something\",\"yaml_structure_or_data\":\"data\",\"\":null,\"lock_tables\":null,\"as_separate_files\":null,\"csv_removeCRLF\":null,\"excel_removeCRLF\":null,\"json_pretty_print\":null,\"htmlword_columns\":null,\"ods_columns\":null,\"sql_dates\":null,\"sql_relation\":null,\"sql_mime\":null,\"sql_disable_fk\":null,\"sql_views_as_tables\":null,\"sql_metadata\":null,\"sql_create_database\":null,\"sql_drop_table\":null,\"sql_if_not_exists\":null,\"sql_simple_view_export\":null,\"sql_view_current_user\":null,\"sql_or_replace_view\":null,\"sql_truncate\":null,\"sql_delayed\":null,\"sql_ignore\":null,\"texytext_columns\":null}');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Recently accessed tables';

--
-- Volcado de datos para la tabla `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('dam2', '[{\"db\":\"tzhang\",\"table\":\"wok_productos\"},{\"db\":\"tzhang\",\"table\":\"wok_categoria\"},{\"db\":\"\",\"table\":\"producto\"},{\"db\":\"tzhang\",\"table\":\"animal_productos\"},{\"db\":\"tzhang\",\"table\":\"animal_categoria\"},{\"db\":\"carla\",\"table\":\"categorias_mc\"},{\"db\":\"carla\",\"table\":\"productos_mc\"},{\"db\":\"abarral\",\"table\":\"producto\"},{\"db\":\"afernandez_fastfood\",\"table\":\"category\"},{\"db\":\"abarral\",\"table\":\"categoria\"}]'),
('root', '[{\"db\":\"proyecto_aguillen\",\"table\":\"PeliSerieReparto\"},{\"db\":\"proyecto_aguillen\",\"table\":\"PeliSerieGeneros\"},{\"db\":\"proyecto_aguillen\",\"table\":\"PeliSerie\"},{\"db\":\"proyecto_aguillen\",\"table\":\"Generos\"},{\"db\":\"proyecto_aguillen\",\"table\":\"Episodios\"},{\"db\":\"proyecto_aguillen\",\"table\":\"Empleados\"},{\"db\":\"proyecto_aguillen\",\"table\":\"CelebridadesTrabajos\"},{\"db\":\"proyecto_aguillen\",\"table\":\"Celebridades\"},{\"db\":\"proyecto_aguillen\",\"table\":\"Usuarios\"},{\"db\":\"kahoot_aguillen\",\"table\":\"Preguntas\"}]');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Table information for phpMyAdmin';

--
-- Volcado de datos para la tabla `pma__table_info`
--

INSERT INTO `pma__table_info` (`db_name`, `table_name`, `display_field`) VALUES
('smella', 'productos', 'nombre');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Tables'' UI preferences';

--
-- Volcado de datos para la tabla `pma__table_uiprefs`
--

INSERT INTO `pma__table_uiprefs` (`username`, `db_name`, `table_name`, `prefs`, `last_update`) VALUES
('dam2', '', 'producto', '{\"sorted_col\":\"`producto`.`imagen` ASC\"}', '2026-12-13 14:57:40'),
('dam2', 'abarral', 'producto', '{\"sorted_col\":\"`producto`.`imagen` ASC\"}', '2026-12-12 13:46:04'),
('dam2', 'bgutierrez', 'PRODUCTOS', '[]', '2026-12-06 01:39:47'),
('dam2', 'carla', 'categorias_mc', '{\"sorted_col\":\"`foto_categoria` ASC\"}', '2026-12-03 18:21:54'),
('dam2', 'riqui', 'categorias', '{\"sorted_col\":\"`categorias`.`foto_categoria` ASC\"}', '2026-12-06 22:37:06'),
('dam2', 'riqui', 'productos', '{\"sorted_col\":\"`productos`.`id_producto` ASC\"}', '2026-12-09 17:54:13');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Volcado de datos para la tabla `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('dam2', '2026-12-13 16:11:08', '{\"Console\\/Mode\":\"show\",\"Console\\/Height\":-5.00938,\"ThemeDefault\":\"bootstrap\",\"NavigationWidth\":314,\"lang\":\"es\"}'),
('root', '2025-06-16 15:20:31', '{\"lang\":\"es\",\"Console\\/Mode\":\"collapse\",\"ThemeDefault\":\"bootstrap\",\"NavigationWidth\":304}');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Users and their assignments to user groups';

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indices de la tabla `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indices de la tabla `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indices de la tabla `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indices de la tabla `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indices de la tabla `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indices de la tabla `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indices de la tabla `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indices de la tabla `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indices de la tabla `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indices de la tabla `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indices de la tabla `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indices de la tabla `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indices de la tabla `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indices de la tabla `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indices de la tabla `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indices de la tabla `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indices de la tabla `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Base de datos: `riqui`
--
CREATE DATABASE IF NOT EXISTS `riqui` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `riqui`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id_categoria` int(11) NOT NULL,
  `nombre_categoria` varchar(255) NOT NULL,
  `foto_categoria` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id_categoria`, `nombre_categoria`, `foto_categoria`) VALUES
(1, 'Hamburguesas', 'http://dam2.colexio-karbo.com:7000/node/2025-27/rduarte/McDonads/imagenes/hamburguesas.webp'),
(2, 'Bebidas', 'http://dam2.colexio-karbo.com:7000/node/2025-27/rduarte/McDonads/imagenes/bebidas.webp'),
(3, 'Postres', 'http://dam2.colexio-karbo.com:7000/node/2025-27/rduarte/McDonads/imagenes/postres.webp');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `id_categoria` int(11) NOT NULL,
  `nombre_producto` varchar(255) NOT NULL,
  `foto_producto` varchar(255) NOT NULL,
  `precio` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `id_categoria`, `nombre_producto`, `foto_producto`, `precio`) VALUES
(1, 1, 'Hamburguesa', 'http://dam2.colexio-karbo.com:7000/node/2025-27/rduarte/McDonads/imagenes/Hamburguesa.webp', 8.50),
(2, 1, 'CheeseBurguer', 'http://dam2.colexio-karbo.com:7000/node/2025-27/rduarte/McDonads/imagenes/CheeseBurguer.webp', 10.90),
(3, 1, 'Mac Extreme Bacon', 'http://dam2.colexio-karbo.com:7000/node/2025-27/rduarte/McDonads/imagenes/McExtremeBacon.webp', 12.75),
(4, 2, 'Coca-Cola', 'http://dam2.colexio-karbo.com:7000/node/2025-27/rduarte/McDonads/imagenes/Cocacola.webp', 2.50),
(5, 2, 'Agua Mineral', 'http://dam2.colexio-karbo.com:7000/node/2025-27/rduarte/McDonads/imagenes/Aguamineral.webp', 1.80),
(6, 2, 'Shandy', 'http://dam2.colexio-karbo.com:7000/node/2025-27/rduarte/McDonads/imagenes/Shandy.webp', 2.00),
(7, 3, 'McFlurry Nocilla Pistachio', 'http://dam2.colexio-karbo.com:7000/node/2025-27/rduarte/McDonads/imagenes/McFlurryNocillaPistachio.webp', 3.90),
(8, 3, 'McFlurry Oreo', 'http://dam2.colexio-karbo.com:7000/node/2025-27/rduarte/McDonads/imagenes/McFlurryOreo.webp', 3.90),
(10, 3, 'Arroz con leche', 'http://dam2.colexio-karbo.com:7000/node/2025-27/rduarte/McDonads/imagenes/Arroz-con-Leche.png', 2.99);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `fk_producto_categoria` (`id_categoria`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `fk_producto_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`);
--
-- Base de datos: `sascencio`
--
CREATE DATABASE IF NOT EXISTS `sascencio` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci;
USE `sascencio`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alquileres`
--

CREATE TABLE `alquileres` (
  `ID` int(11) NOT NULL,
  `CLIENTE_ID` int(11) NOT NULL,
  `VIDEOJUEGO_ID` int(11) NOT NULL,
  `TIPO` varchar(10) NOT NULL,
  `TIEMPO` int(11) NOT NULL,
  `PRECIO_TOTAL` decimal(10,2) NOT NULL,
  `FECHA` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `alquileres`
--

INSERT INTO `alquileres` (`ID`, `CLIENTE_ID`, `VIDEOJUEGO_ID`, `TIPO`, `TIEMPO`, `PRECIO_TOTAL`, `FECHA`) VALUES
(1, 1, 3, 'dias', 1, 9.00, '2026-12-01 15:07:07'),
(2, 1, 1, 'dias', 1, 8.00, '2026-12-01 15:07:48'),
(3, 2, 1, 'horas', 1, 1.50, '2026-12-01 15:22:04'),
(4, 2, 1, 'horas', 1, 1.50, '2026-12-01 15:31:29'),
(5, 3, 4, 'dias', 1, 10.00, '2026-12-01 15:57:28'),
(6, 3, 4, 'horas', 1, 0.02, '2026-12-01 16:02:57'),
(7, 2, 5, 'horas', 1, 8.00, '2026-12-01 16:05:06'),
(8, 2, 1, 'horas', 1, 1.50, '2026-12-01 16:26:36');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias_fastfood`
--

CREATE TABLE `categorias_fastfood` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `categorias_fastfood`
--

INSERT INTO `categorias_fastfood` (`id`, `nombre`, `descripcion`) VALUES
(1, 'Hamburguesas', 'Hamburguesas y bocadillos'),
(2, 'Acompañamientos', 'Patatas y otros acompañamientos'),
(3, 'Bebidas', 'Refrescos y agua'),
(4, 'Postres', 'Helados y dulces');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias_petshop`
--

CREATE TABLE `categorias_petshop` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `categorias_petshop`
--

INSERT INTO `categorias_petshop` (`id`, `nombre`) VALUES
(1, 'Perros'),
(2, 'Gatos'),
(3, 'Aves'),
(4, 'Peces');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `ID` int(11) NOT NULL,
  `NOMBRE` varchar(100) NOT NULL,
  `APELLIDOS` varchar(150) NOT NULL,
  `DNI` varchar(20) NOT NULL,
  `TELEFONO` varchar(30) DEFAULT NULL,
  `EMAIL` varchar(120) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`ID`, `NOMBRE`, `APELLIDOS`, `DNI`, `TELEFONO`, `EMAIL`) VALUES
(1, 'Cliente', 'De prueba', '00000000A', '600000000', 'cliente@ejemplo.com'),
(2, 'santiago', 'ascencio', 'aaxxax', '667385257', 'santiagoascsuarez@gmail.com'),
(3, 'moncho', 'carrasco', 'xxxx', '124142414', '2241412@gmail.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `Aid` int(11) NOT NULL,
  `categoria` varchar(100) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `imagen` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`Aid`, `categoria`, `nombre`, `descripcion`, `precio`, `imagen`) VALUES
(1, 'Aves', 'Canario', 'Canario amarillo', 25.50, 'imagenes/canario.jpg'),
(2, 'Aves', 'Periquito', 'Periquito verde', 30.00, 'imagenes/periquito.jpg'),
(3, 'Perros', 'Pienso', 'Comida para perros adultos', 45.90, 'imagenes/pienso.jpg'),
(4, 'Gatos', 'Rascador', 'Rascador para gatos', 35.00, 'imagenes/rascador.jpg'),
(5, 'Gatos', 'Comedero', 'Comedero para gatos', 12.50, 'imagenes/comedero.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos_fastfood`
--

CREATE TABLE `productos_fastfood` (
  `id` int(11) NOT NULL,
  `categoria_id` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `activo` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `productos_fastfood`
--

INSERT INTO `productos_fastfood` (`id`, `categoria_id`, `nombre`, `descripcion`, `precio`, `imagen`, `activo`) VALUES
(1, 1, 'Hamburguesa clásica', 'Hamburguesa con carne y queso', 8.50, NULL, 1),
(2, 1, 'Hamburguesa doble', 'Hamburguesa con doble carne', 10.50, NULL, 1),
(3, 2, 'Patatas fritas', 'Ración de patatas fritas', 2.50, NULL, 1),
(4, 2, 'Nuggets', 'Ración de nuggets de pollo', 4.00, NULL, 1),
(5, 3, 'Coca Cola', 'Refresco de cola', 2.00, NULL, 1),
(6, 3, 'Agua', 'Botella de agua', 1.50, NULL, 1),
(7, 4, 'Helado', 'Helado de vainilla', 2.50, NULL, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos_petshop`
--

CREATE TABLE `productos_petshop` (
  `id` int(11) NOT NULL,
  `categoria_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `productos_petshop`
--

INSERT INTO `productos_petshop` (`id`, `categoria_id`, `nombre`, `precio`, `descripcion`, `stock`, `imagen`) VALUES
(1, 1, 'Pienso para perros', 25.00, 'Alimento completo para perros.', 20, 'http://dam2.colexio-karbo.com:7000/node/2025-27/sascencio/moviles/petshop/imagenes/Pienso_Premium_10kg.jpg'),
(2, 1, 'Collar para perros', 12.00, 'Collar cómodo y resistente.', 15, 'http://dam2.colexio-karbo.com:7000/node/2025-27/sascencio/moviles/petshop/imagenes/CollarPerros.jpg'),
(3, 2, 'Comida para gatos', 18.00, 'Comida nutritiva para gatos.', 25, 'http://dam2.colexio-karbo.com:7000/node/2025-27/sascencio/moviles/petshop/imagenes/ComidaGatos.jpg'),
(4, 2, 'Rascador', 30.00, 'Rascador para gatos.', 10, 'http://dam2.colexio-karbo.com:7000/node/2025-27/sascencio/moviles/petshop/imagenes/Rascador_3_alturas.jpg'),
(5, 3, 'Semillas para aves', 8.00, 'Mezcla de semillas.', 30, 'http://dam2.colexio-karbo.com:7000/node/2025-27/sascencio/moviles/petshop/imagenes/Alpiste_1kg.jpg'),
(6, 3, 'Jaula', 45.00, 'Jaula para pájaros.', 8, 'http://dam2.colexio-karbo.com:7000/node/2025-27/sascencio/moviles/petshop/imagenes/Jaula_para_canarios.jpg'),
(7, 4, 'Comida para peces', 6.00, 'Alimento para peces.', 40, 'http://dam2.colexio-karbo.com:7000/node/2025-27/sascencio/moviles/petshop/imagenes/Comida_para_peces.jpg'),
(8, 4, 'Acuario', 55.00, 'Acuario para peces.', 5, 'http://dam2.colexio-karbo.com:7000/node/2025-27/sascencio/moviles/petshop/imagenes/Pecera_30L.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `videojuegos`
--

CREATE TABLE `videojuegos` (
  `ID` int(11) NOT NULL,
  `PRODUCTO` varchar(120) NOT NULL,
  `CARACTERISTICA` varchar(255) NOT NULL,
  `FOTO` varchar(255) NOT NULL,
  `PRECIO_HORA` decimal(8,2) NOT NULL,
  `PRECIO_DIA` decimal(8,2) NOT NULL,
  `ESTADO` varchar(20) NOT NULL DEFAULT 'Disponible'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `videojuegos`
--

INSERT INTO `videojuegos` (`ID`, `PRODUCTO`, `CARACTERISTICA`, `FOTO`, `PRECIO_HORA`, `PRECIO_DIA`, `ESTADO`) VALUES
(1, 'Minecraft', 'Mundo abierto y construcción', 'minecraft.jpg', 1.50, 8.00, 'Disponible'),
(2, 'FIFA', 'Juego de fútbol', 'fifa.jpg', 2.00, 10.00, 'Disponible'),
(3, 'Mario Kart', 'Carreras multijugador', 'mariokart.jpg', 1.75, 9.00, 'Disponible'),
(4, 'Marvel Spider-Man', 'accion', 'spiderman.jpg', 0.02, 10.00, 'Disponible'),
(5, 'Marvel Wolverine', 'Mundo abierto, accion', 'wolverine.jpg', 8.00, 15.00, 'Disponible');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alquileres`
--
ALTER TABLE `alquileres`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `CLIENTE_ID` (`CLIENTE_ID`),
  ADD KEY `VIDEOJUEGO_ID` (`VIDEOJUEGO_ID`);

--
-- Indices de la tabla `categorias_fastfood`
--
ALTER TABLE `categorias_fastfood`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `categorias_petshop`
--
ALTER TABLE `categorias_petshop`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`ID`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`Aid`);

--
-- Indices de la tabla `productos_fastfood`
--
ALTER TABLE `productos_fastfood`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_producto_categoria_fastfood` (`categoria_id`);

--
-- Indices de la tabla `productos_petshop`
--
ALTER TABLE `productos_petshop`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categoria_id` (`categoria_id`);

--
-- Indices de la tabla `videojuegos`
--
ALTER TABLE `videojuegos`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `alquileres`
--
ALTER TABLE `alquileres`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `categorias_fastfood`
--
ALTER TABLE `categorias_fastfood`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `categorias_petshop`
--
ALTER TABLE `categorias_petshop`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `Aid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `productos_fastfood`
--
ALTER TABLE `productos_fastfood`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `productos_petshop`
--
ALTER TABLE `productos_petshop`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `videojuegos`
--
ALTER TABLE `videojuegos`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `alquileres`
--
ALTER TABLE `alquileres`
  ADD CONSTRAINT `alquileres_ibfk_1` FOREIGN KEY (`CLIENTE_ID`) REFERENCES `clientes` (`ID`),
  ADD CONSTRAINT `alquileres_ibfk_2` FOREIGN KEY (`VIDEOJUEGO_ID`) REFERENCES `videojuegos` (`ID`);

--
-- Filtros para la tabla `productos_fastfood`
--
ALTER TABLE `productos_fastfood`
  ADD CONSTRAINT `fk_producto_categoria_fastfood` FOREIGN KEY (`categoria_id`) REFERENCES `categorias_fastfood` (`id`);

--
-- Filtros para la tabla `productos_petshop`
--
ALTER TABLE `productos_petshop`
  ADD CONSTRAINT `productos_petshop_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `categorias_petshop` (`id`);
--
-- Base de datos: `smella`
--
CREATE DATABASE IF NOT EXISTS `smella` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `smella`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`id`, `nombre`) VALUES
(3, 'Bebidas'),
(2, 'Complementos'),
(1, 'Hamburguesas');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `id` int(11) NOT NULL,
  `categoria_id` int(11) NOT NULL,
  `nombre` varchar(80) NOT NULL,
  `precio` decimal(6,2) NOT NULL CHECK (`precio` >= 0),
  `minutos_preparacion` int(11) NOT NULL DEFAULT 3,
  `disponible` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`id`, `categoria_id`, `nombre`, `precio`, `minutos_preparacion`, `disponible`) VALUES
(1, 1, 'Hamburguesa clásica', 4.50, 6, 1),
(2, 1, 'Hamburguesa doble', 6.20, 8, 1),
(3, 2, 'Patatas medianas', 2.10, 4, 1),
(4, 3, 'Refresco', 1.80, 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `tiempo_prep_estimado` int(11) NOT NULL DEFAULT 3,
  `categoria_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categoria_id` (`categoria_id`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categoria_id` (`categoria_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `producto`
--
ALTER TABLE `producto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `categoria` (`id`);

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`);
--
-- Base de datos: `tzhang`
--
CREATE DATABASE IF NOT EXISTS `tzhang` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `tzhang`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `animal_categoria`
--

CREATE TABLE `animal_categoria` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Volcado de datos para la tabla `animal_categoria`
--

INSERT INTO `animal_categoria` (`id`, `nombre`) VALUES
(1, 'Alimentación'),
(2, 'Accesorios'),
(3, 'Higiene y salud');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `animal_productos`
--

CREATE TABLE `animal_productos` (
  `id` int(11) NOT NULL,
  `categoria_id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` text NOT NULL,
  `precio` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Volcado de datos para la tabla `animal_productos`
--

INSERT INTO `animal_productos` (`id`, `categoria_id`, `nombre`, `descripcion`, `precio`) VALUES
(1, 1, 'Pienso para perros adultos', 'Alimento seco completo y equilibrado para perros adultos de raza media. Elaborado con pollo y arroz, favorece una buena digestión y mantiene un pelaje sano y brillante. Saco de 3 kg.', 14.95),
(2, 1, 'Pienso para gatos esterilizados', 'Alimento seco formulado para gatos esterilizados, con bajo contenido en grasa para ayudar a controlar el peso. Incluye fibra para facilitar la eliminación de bolas de pelo. Saco de 2 kg.', 12.50),
(3, 1, 'Comida para peces tropicales', 'Copos nutritivos para peces tropicales de agua dulce. Rica en vitaminas y minerales, realza los colores de los peces y no enturbia el agua del acuario. Bote de 100 ml.', 4.25),
(4, 1, 'Mezcla de semillas para pájaros', 'Mezcla de semillas seleccionadas para canarios, periquitos y otros pájaros pequeños. Aporta energía y variedad a su dieta diaria. Bolsa de 1 kg.', 3.80),
(5, 2, 'Cama para perro', 'Cama mullida y lavable con base antideslizante y bordes elevados que ofrecen al perro un lugar cómodo y seguro donde descansar. Tamaño mediano.', 29.90),
(6, 2, 'Rascador para gatos', 'Torre rascador de varias alturas con postes de sisal, plataformas y una cueva para descansar. Ideal para que el gato se ejercite y cuide sus uñas sin dañar los muebles.', 45.00),
(7, 2, 'Correa extensible', 'Correa retráctil con cinta resistente y sistema de bloqueo de seguridad. Permite al perro moverse con libertad durante el paseo. Longitud de 5 metros.', 11.75),
(8, 2, 'Jaula para pájaros', 'Jaula metálica con comedero, bebedero y dos perchas de madera. Incluye bandeja extraíble para facilitar la limpieza. Adecuada para canarios y periquitos.', 32.40),
(9, 3, 'Champú para perros', 'Champú suave con aloe vera que limpia en profundidad sin irritar la piel del perro. Deja el pelo suave y con un agradable aroma. Botella de 250 ml.', 6.50),
(10, 3, 'Arena aglomerante para gatos', 'Arena de arcilla que forma bolas compactas al contacto con la humedad, lo que facilita la limpieza y controla los malos olores. Saco de 10 kg.', 9.90);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `examen_categorias`
--

CREATE TABLE `examen_categorias` (
  `ID` int(11) NOT NULL,
  `CATEGORIA` varchar(255) NOT NULL,
  `FOTO` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `examen_categorias`
--

INSERT INTO `examen_categorias` (`ID`, `CATEGORIA`, `FOTO`) VALUES
(1, 'ACCION', 'accion.png'),
(2, 'AVENTURA', 'aventura.png'),
(3, 'DEPORTES', 'deportes.png');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `examen_cliente`
--

CREATE TABLE `examen_cliente` (
  `ID` int(11) NOT NULL,
  `NOMBRE` varchar(255) NOT NULL,
  `DIRECCION` varchar(255) NOT NULL,
  `TELEFONO` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `examen_cliente`
--

INSERT INTO `examen_cliente` (`ID`, `NOMBRE`, `DIRECCION`, `TELEFONO`) VALUES
(1, 'Carlos Méndez', 'Calle Mayor 12, Madrid', '612345678'),
(2, 'Laura Gómez', 'Avenida de la Libertad 45, Valencia', '623456789'),
(3, 'Javier Ruiz', 'Calle Real 8, Sevilla', '634567890'),
(4, 'Ana Martínez', 'Paseo de Gracia 102, Barcelona', '645678901');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `examen_facturas`
--

CREATE TABLE `examen_facturas` (
  `NFACT` int(11) NOT NULL,
  `CLIENTE` varchar(255) NOT NULL,
  `PRODUCTO` varchar(255) NOT NULL,
  `DURACION` int(11) NOT NULL,
  `TOTAL` decimal(7,2) NOT NULL,
  `FECHA_ALQUILER` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `examen_facturas`
--

INSERT INTO `examen_facturas` (`NFACT`, `CLIENTE`, `PRODUCTO`, `DURACION`, `TOTAL`, `FECHA_ALQUILER`) VALUES
(1, 'Ana Martínez', 'gta5, Mario Kart, Minecraft', 14, 37.00, '2026-11-27'),
(2, 'Ana Martínez', 'gta5, Mario Kart, Minecraft', 14, 37.00, '2026-11-27'),
(3, 'Ana Martínez', 'gta5, Mario Kart, Minecraft', 14, 37.00, '2026-11-27'),
(4, 'Javier Ruiz', 'gta5, Mario Kart', 13, 32.60, '2026-11-27'),
(5, 'Laura Gómez', 'gta5, Mario Kart, NBA 2K26, Minecraft', 32, 87.60, '2026-11-27'),
(6, 'Javier Ruiz', 'gta5, Mario Kart, Minecraft, NBA 2K26', 19, 50.20, '2026-11-27'),
(7, 'Carlos Méndez', 'Mario Kart', 1, 2.60, '2026-11-30'),
(8, 'Laura Gómez', 'Zelda: Breath of the Wild, Minecraft, gta5', 4, 10.50, '2026-11-30'),
(9, 'Javier Ruiz', 'Zelda: Breath of the Wild, Minecraft, gta5', 4, 10.50, '2026-11-30');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `examen_lin_fact`
--

CREATE TABLE `examen_lin_fact` (
  `NUMLIN` int(11) NOT NULL,
  `NUMFACT` int(11) NOT NULL,
  `PRODUCTO` varchar(255) NOT NULL,
  `PRECIO` decimal(7,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `examen_lin_fact`
--

INSERT INTO `examen_lin_fact` (`NUMLIN`, `NUMFACT`, `PRODUCTO`, `PRECIO`) VALUES
(1, 1, 'gta5', 2.40),
(2, 1, 'Mario Kart', 2.60),
(3, 1, 'Minecraft', 2.80),
(4, 2, 'gta5', 2.40),
(5, 2, 'Mario Kart', 2.60),
(6, 2, 'Minecraft', 2.80),
(7, 3, 'gta5', 2.40),
(8, 3, 'Mario Kart', 2.60),
(9, 3, 'Minecraft', 2.80),
(10, 4, 'gta5', 2.40),
(11, 4, 'Mario Kart', 2.60),
(12, 5, 'gta5', 2.40),
(13, 5, 'Mario Kart', 2.60),
(14, 5, 'NBA 2K26', 2.80),
(15, 5, 'Minecraft', 2.80),
(16, 6, 'gta5', 2.40),
(17, 6, 'Mario Kart', 2.60),
(18, 6, 'Minecraft', 2.80),
(19, 6, 'NBA 2K26', 2.80),
(20, 7, 'Mario Kart', 2.60),
(21, 8, 'Zelda: Breath of the Wild', 2.90),
(22, 8, 'Minecraft', 2.80),
(23, 8, 'gta5', 2.40),
(24, 9, 'Zelda: Breath of the Wild', 2.90),
(25, 9, 'Minecraft', 2.80),
(26, 9, 'gta5', 2.40);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `examen_prodvideojuegos`
--

CREATE TABLE `examen_prodvideojuegos` (
  `ID` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `precio` double(5,2) NOT NULL,
  `estado` tinyint(1) NOT NULL,
  `foto` varchar(255) NOT NULL,
  `CATEGORIAS` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `examen_prodvideojuegos`
--

INSERT INTO `examen_prodvideojuegos` (`ID`, `nombre`, `precio`, `estado`, `foto`, `CATEGORIAS`) VALUES
(1, 'gta5', 2.40, 1, 'gta5.jpg', 'accion'),
(2, 'fifa27', 2.50, 0, 'fifa27.jpg', 'accion'),
(3, 'Mario Kart', 2.60, 1, 'marioK.jpg', 'accion'),
(4, 'wolverine', 2.70, 0, 'wolverine.jpg', 'accion'),
(5, 'Minecraft', 2.80, 1, 'minecraft.jpg', 'aventura'),
(6, 'Zelda: Breath of the Wild', 2.90, 1, 'zelda.jpg', 'aventura'),
(7, 'Uncharted 4', 2.70, 0, 'uncharted4.jpg', 'aventura'),
(8, 'NBA 2K26', 2.80, 1, 'nba2k26.jpg', 'deportes'),
(9, 'Rocket League', 2.60, 0, 'rocketleague.jpg', 'deportes'),
(10, 'Tony Hawk\'s Pro Skater 1+2', 2.50, 1, 'tonyhawk.jpg', 'deportes');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `wok_categoria`
--

CREATE TABLE `wok_categoria` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `wok_categoria`
--

INSERT INTO `wok_categoria` (`id`, `nombre`) VALUES
(1, 'Tallarines'),
(2, 'Arroces'),
(3, 'Platos de pollo'),
(4, 'Platos de cerdo y ternera'),
(5, 'Acompañamientos'),
(6, 'Entrantes y fritos');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `wok_productos`
--

CREATE TABLE `wok_productos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `precio` decimal(6,2) NOT NULL,
  `tiempo_preparacion` int(11) NOT NULL DEFAULT 5,
  `categoria_id` int(11) NOT NULL,
  `foto` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `wok_productos`
--

INSERT INTO `wok_productos` (`id`, `nombre`, `descripcion`, `precio`, `tiempo_preparacion`, `categoria_id`, `foto`) VALUES
(1, 'Tallarines salteados', 'Tallarines de trigo salteados al wok con col y salsa de soja.', 5.50, 6, 1, '1.jpg'),
(2, 'Tallarines con pechuga de pollo', 'Tallarines salteados con pechuga de pollo rebozada y crujiente.', 7.50, 8, 1, '2.jpg'),
(3, 'Tallarines con muslo de pollo', 'Tallarines salteados con muslo de pollo deshuesado y glaseado.', 7.50, 8, 1, '3.jpg'),
(4, 'Tallarines con pato', 'Tallarines salteados con verduras y pato asado en láminas.', 8.90, 9, 1, '4.jpg'),
(5, 'Tallarines con marisco', 'Tallarines salteados con gambas, calamar y verduras.', 8.50, 8, 1, '5.jpg'),
(6, 'Arroz frito tres delicias', 'Arroz frito con jamón, guisantes, maíz y tortilla.', 5.50, 5, 2, '6.jpg'),
(7, 'Arroz frito con marisco', 'Arroz frito con gambas, palitos de cangrejo y huevo.', 7.00, 6, 2, '7.jpg'),
(8, 'Arroz frito con pollo', 'Arroz frito con dados de pollo, guisantes y huevo.', 6.50, 6, 2, '8.jpg'),
(9, 'Arroz frito estilo cantonés', 'Arroz frito con salsa de soja oscura y gambas salteadas.', 7.50, 7, 2, '9.jpg'),
(10, 'Arroz frito con verduras', 'Arroz frito con lechuga, zanahoria, maíz y huevo. Opción vegetariana.', 5.50, 5, 2, '10.jpg'),
(11, 'Arroz frito estilo tailandés', 'Arroz frito con gambas, piña y un toque de curry.', 7.50, 7, 2, '11.jpg'),
(12, 'Arroz bulgogi blanco con ternera', 'Arroz blanco con ternera marinada al estilo coreano.', 8.50, 8, 2, '12.jpg'),
(13, 'Pollo con champiñones', 'Tiras de pollo salteadas con champiñones en salsa de soja.', 7.00, 7, 3, '13.jpg'),
(14, 'Pollo con almendras', 'Pollo salteado con almendras tostadas, zanahoria y apio.', 7.20, 7, 3, '14.jpg'),
(15, 'Pollo con bambú y setas', 'Pollo salteado con brotes de bambú y setas shiitake.', 7.20, 7, 3, '15.jpg'),
(16, 'Pollo con salsa curry', 'Pollo con pimiento y cebolla en salsa de curry. Picante.', 7.20, 7, 3, '16.jpg'),
(17, 'Pollo salteado y picante', 'Pollo salteado con pimiento, cebolla y guindilla. Picante.', 7.20, 7, 3, '17.jpg'),
(18, 'Bolas de lomo con salsa agridulce', 'Bolas de lomo de cerdo rebozadas con salsa agridulce y pimiento.', 7.00, 8, 4, '18.jpg'),
(19, 'Ternera con champiñones', 'Ternera en tiras salteada con champiñones.', 8.00, 8, 4, '19.jpg'),
(20, 'Ternera con salsa de ostras', 'Ternera salteada con salsa de ostras y cebolla.', 8.00, 8, 4, '20.jpg'),
(21, 'Ternera con salsa curry', 'Ternera con bambú y pimiento en salsa de curry. Picante.', 8.20, 8, 4, '21.jpg'),
(22, 'Ternera con bambú y setas', 'Ternera salteada con brotes de bambú y setas.', 8.20, 8, 4, '22.jpg'),
(23, 'Ternera salteada y picante', 'Ternera salteada con champiñones, pimiento y guindilla. Picante.', 8.20, 8, 4, '23.jpg'),
(24, 'Arroz blanco', 'Ración de arroz jazmín cocido al vapor.', 2.50, 2, 5, '24.jpg'),
(25, 'Kimchi', 'Col fermentada coreana con guindilla y zanahoria.', 3.50, 1, 5, '25.jpg'),
(26, 'Wakame', 'Ensalada de algas wakame con sésamo.', 3.90, 1, 5, '26.jpg'),
(27, 'Rollitos de primavera (6 uds)', 'Rollitos crujientes de verduras con salsa agridulce.', 4.50, 5, 6, '27.jpg'),
(28, 'Gyozas de pollo (6 uds)', 'Empanadillas japonesas a la plancha rellenas de pollo, con salsa.', 5.50, 6, 6, '28.jpg'),
(29, 'Pan de gambas', 'Ración de pan de gambas crujiente.', 2.00, 2, 5, '29.jpg'),
(30, 'Pechuga de pollo rebozada', 'Tiras de pechuga de pollo rebozadas y fritas.', 5.00, 6, 6, '30.jpg'),
(31, 'Alitas de pollo', 'Alitas de pollo fritas y crujientes.', 5.50, 7, 6, '31.jpg'),
(32, 'Gambas en tempura', 'Gambas rebozadas en tempura ligera.', 6.50, 6, 6, '32.jpg');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `animal_categoria`
--
ALTER TABLE `animal_categoria`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `animal_productos`
--
ALTER TABLE `animal_productos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `examen_categorias`
--
ALTER TABLE `examen_categorias`
  ADD PRIMARY KEY (`ID`);

--
-- Indices de la tabla `examen_cliente`
--
ALTER TABLE `examen_cliente`
  ADD PRIMARY KEY (`ID`);

--
-- Indices de la tabla `examen_facturas`
--
ALTER TABLE `examen_facturas`
  ADD PRIMARY KEY (`NFACT`);

--
-- Indices de la tabla `examen_lin_fact`
--
ALTER TABLE `examen_lin_fact`
  ADD PRIMARY KEY (`NUMLIN`);

--
-- Indices de la tabla `examen_prodvideojuegos`
--
ALTER TABLE `examen_prodvideojuegos`
  ADD PRIMARY KEY (`ID`);

--
-- Indices de la tabla `wok_categoria`
--
ALTER TABLE `wok_categoria`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `wok_productos`
--
ALTER TABLE `wok_productos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categoria_id` (`categoria_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `animal_categoria`
--
ALTER TABLE `animal_categoria`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `animal_productos`
--
ALTER TABLE `animal_productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `examen_categorias`
--
ALTER TABLE `examen_categorias`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `examen_cliente`
--
ALTER TABLE `examen_cliente`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `examen_facturas`
--
ALTER TABLE `examen_facturas`
  MODIFY `NFACT` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `examen_lin_fact`
--
ALTER TABLE `examen_lin_fact`
  MODIFY `NUMLIN` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de la tabla `examen_prodvideojuegos`
--
ALTER TABLE `examen_prodvideojuegos`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `wok_categoria`
--
ALTER TABLE `wok_categoria`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `wok_productos`
--
ALTER TABLE `wok_productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `wok_productos`
--
ALTER TABLE `wok_productos`
  ADD CONSTRAINT `fk_producto_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `wok_categoria` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
