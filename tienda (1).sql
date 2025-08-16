-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 16-08-2025 a las 18:27:03
-- Versión del servidor: 10.4.28-MariaDB
-- Versión de PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `tienda`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `category`
--

CREATE TABLE `category` (
  `category_id` int(11) NOT NULL,
  `nombre_categoria` varchar(80) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `parent_category_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `category`
--

INSERT INTO `category` (`category_id`, `nombre_categoria`, `descripcion`, `parent_category_id`) VALUES
(1, 'Alimentos', 'Comestibles en general', NULL),
(2, 'Bebidas', 'Bebidas alcohólicas y no alcohólicas', NULL),
(3, 'Lácteos', 'Productos lácteos', 1),
(4, 'Snacks', 'Aperitivos y pasabocas', 1),
(5, 'Frutas y Verduras', 'Productos frescos', 1),
(6, 'Cereales', 'Granos y cereales', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `customer`
--

CREATE TABLE `customer` (
  `customer_id` int(11) NOT NULL,
  `nombre_contacto` varchar(120) NOT NULL,
  `nombre_empresa` varchar(120) DEFAULT NULL,
  `correo_electronico` varchar(120) DEFAULT NULL,
  `direccion` varchar(120) DEFAULT NULL,
  `ciudad` varchar(60) DEFAULT NULL,
  `pais` varchar(60) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `customer`
--

INSERT INTO `customer` (`customer_id`, `nombre_contacto`, `nombre_empresa`, `correo_electronico`, `direccion`, `ciudad`, `pais`) VALUES
(1, 'Ana Pérez', 'Frutales del Valle', 'ana@frutales.com', 'Cra 9 # 45-12', 'Cali', 'Colombia'),
(2, 'Carlos Díaz', 'Mercar S.A.', 'cdiaz@mercar.com', 'Calle 3 # 10-50', 'Popayán', 'Colombia'),
(3, 'John Smith', 'Global Foods', 'john.smith@globalfoods.com', '742 Evergreen', 'Knoxville', 'USA'),
(4, 'María Ortiz', NULL, 'maria.ortiz@mail.com', 'Calle 8 # 12-34', 'Bogotá', 'Colombia'),
(5, 'Li Wei', 'Pacific Imports', 'li.wei@pacific.com', '100 Stockton St', 'Stockton', 'USA'),
(6, 'Pedro Gómez', 'Comercializadora PG', 'pedro@pg.com', 'Cra 1 # 1-01', 'Cali', 'Colombia'),
(7, 'Lucía Navas', NULL, 'lucia.navas@mail.com', 'Cra 11 # 101-11', 'Medellín', 'Colombia');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `employee`
--

CREATE TABLE `employee` (
  `employee_id` int(11) NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `apellido` varchar(60) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `direccion` varchar(120) DEFAULT NULL,
  `ciudad` varchar(60) DEFAULT NULL,
  `pais` varchar(60) DEFAULT NULL,
  `supervisor_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `employee`
--

INSERT INTO `employee` (`employee_id`, `nombre`, `apellido`, `fecha_nacimiento`, `direccion`, `ciudad`, `pais`, `supervisor_id`) VALUES
(1, 'Laura', 'García', '1992-03-12', 'Calle 10 #5-21', 'Popayán', 'Colombia', NULL),
(2, 'Miguel', 'Ruiz', '1988-11-23', 'Cra 7 #12-45', 'Cali', 'Colombia', 1),
(3, 'Sofía', 'López', '1996-06-05', 'Av. 4N #30-10', 'Cali', 'Colombia', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `product`
--

CREATE TABLE `product` (
  `product_id` int(11) NOT NULL,
  `nombre_producto` varchar(120) NOT NULL,
  `category_id` int(11) NOT NULL,
  `cantidad_por_unidad` varchar(60) DEFAULT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `unidades_en_stock` int(11) DEFAULT 0,
  `descontinuado` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `product`
--

INSERT INTO `product` (`product_id`, `nombre_producto`, `category_id`, `cantidad_por_unidad`, `precio_unitario`, `unidades_en_stock`, `descontinuado`) VALUES
(1, 'Manzana Roja Kg', 5, '1 kg', 4.20, 150, 0),
(2, 'Banano Kg', 5, '1 kg', 2.80, 180, 0),
(3, 'Lechuga Romana Unidad', 5, '1 und', 3.70, 90, 0),
(4, 'Yogur Natural 1L', 3, '1 litro', 3.90, 60, 0),
(5, 'Queso Fresco 500g', 3, '500 g', 5.50, 40, 0),
(6, 'Galletas Avena 12u', 4, 'Paquete x12', 2.40, 120, 1),
(7, 'Papitas 50g', 4, 'Bolsa 50 g', 1.50, 200, 1),
(8, 'Cereal Maíz 500g', 6, 'Caja 500 g', 4.10, 70, 1),
(9, 'Arroz 1Kg', 6, '1 kg', 3.20, 300, 1),
(10, 'Aceite Vegetal 1L', 1, '1 litro', 6.30, 80, 0),
(11, 'Leche Entera 1L', 3, '1 litro', 3.20, 100, 0),
(12, 'Uvas Verdes Kg', 5, '1 kg', 5.80, 50, 1),
(13, 'Mango Tomy Kg', 5, '1 kg', 4.60, 60, 1),
(14, 'Pera Packham Kg', 5, '1 kg', 4.00, 30, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `purchase`
--

CREATE TABLE `purchase` (
  `purchase_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `fecha_pedido` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_requerida` datetime DEFAULT NULL,
  `fecha_envio` datetime DEFAULT NULL,
  `direccion_envio` varchar(120) DEFAULT NULL,
  `ciudad_envio` varchar(60) DEFAULT NULL,
  `pais_envio` varchar(60) DEFAULT NULL,
  `monto_total` decimal(12,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `purchase`
--

INSERT INTO `purchase` (`purchase_id`, `customer_id`, `employee_id`, `fecha_pedido`, `fecha_requerida`, `fecha_envio`, `direccion_envio`, `ciudad_envio`, `pais_envio`, `monto_total`) VALUES
(1, 1, 2, '2025-08-10 10:00:00', '2025-08-13 00:00:00', '2025-08-11 15:00:00', 'Cra 9 # 45-12', 'Cali', 'Colombia', 45.30),
(2, 2, 3, '2025-08-11 11:30:00', '2025-08-15 00:00:00', '2025-08-12 16:30:00', 'Calle 3 # 10-50', 'Popayán', 'Colombia', 24.90),
(3, 4, 1, '2025-08-12 09:20:00', '2025-08-16 00:00:00', '2025-08-13 14:10:00', 'Calle 8 # 12-34', 'Bogotá', 'Colombia', 29.40);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `purchase_item`
--

CREATE TABLE `purchase_item` (
  `purchase_item_id` int(11) NOT NULL,
  `purchase_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `precio_unitario_compra` decimal(10,2) NOT NULL,
  `cantidad` int(11) NOT NULL CHECK (`cantidad` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `purchase_item`
--

INSERT INTO `purchase_item` (`purchase_item_id`, `purchase_id`, `product_id`, `precio_unitario_compra`, `cantidad`) VALUES
(1, 1, 1, 4.20, 5),
(2, 1, 10, 6.30, 2),
(3, 1, 4, 3.90, 3),
(4, 2, 2, 2.80, 4),
(5, 2, 5, 5.50, 1),
(6, 2, 8, 4.10, 2),
(7, 3, 12, 5.80, 2),
(8, 3, 13, 4.60, 3),
(9, 3, 14, 4.00, 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`category_id`),
  ADD KEY `fk_category_parent` (`parent_category_id`);

--
-- Indices de la tabla `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indices de la tabla `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`employee_id`),
  ADD KEY `fk_employee_supervisor` (`supervisor_id`);

--
-- Indices de la tabla `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `fk_product_category` (`category_id`);

--
-- Indices de la tabla `purchase`
--
ALTER TABLE `purchase`
  ADD PRIMARY KEY (`purchase_id`),
  ADD KEY `fk_purchase_customer` (`customer_id`),
  ADD KEY `fk_purchase_employee` (`employee_id`);

--
-- Indices de la tabla `purchase_item`
--
ALTER TABLE `purchase_item`
  ADD PRIMARY KEY (`purchase_item_id`),
  ADD KEY `fk_purchase_item_purchase` (`purchase_id`),
  ADD KEY `fk_purchase_item_product` (`product_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `customer`
--
ALTER TABLE `customer`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `employee`
--
ALTER TABLE `employee`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `product`
--
ALTER TABLE `product`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `purchase`
--
ALTER TABLE `purchase`
  MODIFY `purchase_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `purchase_item`
--
ALTER TABLE `purchase_item`
  MODIFY `purchase_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `category`
--
ALTER TABLE `category`
  ADD CONSTRAINT `fk_category_parent` FOREIGN KEY (`parent_category_id`) REFERENCES `category` (`category_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `employee`
--
ALTER TABLE `employee`
  ADD CONSTRAINT `fk_employee_supervisor` FOREIGN KEY (`supervisor_id`) REFERENCES `employee` (`employee_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `fk_product_category` FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `purchase`
--
ALTER TABLE `purchase`
  ADD CONSTRAINT `fk_purchase_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_purchase_employee` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `purchase_item`
--
ALTER TABLE `purchase_item`
  ADD CONSTRAINT `fk_purchase_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_purchase_item_purchase` FOREIGN KEY (`purchase_id`) REFERENCES `purchase` (`purchase_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
