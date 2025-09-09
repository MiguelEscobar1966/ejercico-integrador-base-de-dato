-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 09-09-2025 a las 19:46:56
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `restaurantet`
--
CREATE DATABASE IF NOT EXISTS `restaurantet` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `restaurantet`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `menu`
--

CREATE TABLE `menu` (
  `id` int(3) NOT NULL,
  `producto` varchar(50) NOT NULL,
  `precio` decimal(10,0) NOT NULL,
  `stock` int(10) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `foto` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `menu`
--

INSERT INTO `menu` (`id`, `producto`, `precio`, `stock`, `tipo`, `foto`) VALUES
(1, 'milanesa toscana', 23000, 10, 'milanesa', 'C/descargas/resta/toscana.jpg'),
(2, 'milanesa napolitana', 23000, 10, 'milanesa', 'C/descarga/restau/napolitna.jpg'),
(3, 'milanesa siciliana', 23000, 10, 'milanesa', 'C/descargas/resta/siciliana.jpg'),
(4, 'milanesa romana', 23000, 10, 'milanesa', 'C/descargas/resta/romana.jpg'),
(5, 'milanesa norteña', 23000, 10, 'milanesa', 'C/descargas/resta/romana.jpg'),
(6, 'milanesa sureña', 23000, 10, 'milanesa', 'C/descargas/resta/sureña.jpg'),
(7, 'pizza fugazzeta pequeña', 32000, 10, 'pizza', 'C/descargas/resta/fugazzeta.jpg'),
(8, 'pizza fugazzeta familiar', 43000, 10, 'pizza', 'C/descargas/resta/fugazzeta.jpg'),
(9, 'pizza napolitana pequeña', 32000, 10, 'pizza', 'C/descarga/restau/pizzanapolitana.jpg'),
(10, 'pizza napolitana familiar', 43000, 10, 'pizza', 'C/descarga/restau/pizzanapolitana.jpg'),
(11, 'pizza 4 quesos pequeña', 32000, 10, 'pizza', 'C/descargas/resta/pizz4queso.jpg'),
(12, 'pizza 4 quesos familiar', 43000, 10, 'pizza', 'C/descargas/resta/pizza4quesos.jpg'),
(13, 'pizza farola pequeña', 32000, 10, 'pizza', 'C/descargas/resta/pizzafarola.jpg'),
(14, 'pizza farola familiar', 43000, 10, 'pizza', 'C/descargas/resta/pizzafarola.jpg'),
(15, 'pizza cordobesa pequeña', 32000, 10, 'pizza', 'C/descargas/resta/pizzacordobesa.jpg'),
(16, 'pizza cordobesa familiar', 32000, 10, 'pizza', 'C/descargas/resta/pizzacordobesa.jpg'),
(17, 'pizza mexicana pequeña', 32000, 10, 'pizza', 'C/descargas/resta/pizzamexicana.jpg'),
(18, 'pizza mexicana familiar', 43000, 10, 'pizza', 'C/descargas/resta/pizzamexicana.jpg'),
(19, 'pasta corta bologna', 32000, 10, 'pasta', 'C/descargas/resta/pastabologna.jpg'),
(20, 'pasta larga bologna', 32000, 10, 'pasta', 'C/descargas/resta/pastalargabologna.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mesas`
--

CREATE TABLE `mesas` (
  `id` int(3) NOT NULL,
  `numero` varchar(50) NOT NULL,
  `reservado` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mesas`
--

INSERT INTO `mesas` (`id`, `numero`, `reservado`) VALUES
(1, 'mesa 01', ''),
(2, 'mesa 02', ''),
(3, 'mesa 03', ''),
(4, 'mesa 04', ''),
(5, 'mesa 05', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `promociones`
--

CREATE TABLE `promociones` (
  `id` int(11) NOT NULL,
  `descuento` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `promociones`
--

INSERT INTO `promociones` (`id`, `descuento`) VALUES
(1, 10),
(2, 15);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `nickname` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `correo` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id`, `nombre`, `nickname`, `password`, `correo`) VALUES
(1, 'juan', 'elmono', '1234', 'juan@gmail.com'),
(4, 'carmen', 'lamona', '1234', 'carmen@gmail.com'),
(5, 'enrique', 'elburro', '1234', 'enrique@gmail.com'),
(8, 'rodolfo', 'elefante', '1234', 'rodolfo@gmail.com'),
(9, 'fatima', 'perra', '1234', 'fatima@gmail.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `venta`
--

CREATE TABLE `venta` (
  `id` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `total` int(11) NOT NULL,
  `horario` time NOT NULL,
  `cantidad` int(11) NOT NULL,
  `comensales` int(11) NOT NULL,
  `estado` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `venta`
--

INSERT INTO `venta` (`id`, `fecha`, `total`, `horario`, `cantidad`, `comensales`, `estado`) VALUES
(1, '2025-09-09', 2, '12:25:21', 2, 2, 0),
(2, '2025-09-10', 1, '14:38:16', 1, 1, 1),
(3, '2025-09-11', 0, '00:00:00', 0, 0, 0),
(4, '2025-09-11', 1, '00:00:12', 1, 1, 1),
(5, '2025-09-11', 1, '13:00:00', 2, 2, 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `mesas`
--
ALTER TABLE `mesas`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `promociones`
--
ALTER TABLE `promociones`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- Indices de la tabla `venta`
--
ALTER TABLE `venta`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `menu`
--
ALTER TABLE `menu`
  MODIFY `id` int(3) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `mesas`
--
ALTER TABLE `mesas`
  MODIFY `id` int(3) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `promociones`
--
ALTER TABLE `promociones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `venta`
--
ALTER TABLE `venta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
