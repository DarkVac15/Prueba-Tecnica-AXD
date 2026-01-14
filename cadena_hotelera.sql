-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 14-01-2026 a las 23:00:06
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
-- Base de datos: `cadena_hotelera`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `habitacion`
--

CREATE TABLE `habitacion` (
  `id_habitacion` int(11) NOT NULL,
  `id_sede` int(11) NOT NULL,
  `id_tipo` int(11) NOT NULL,
  `cupo_max_personas` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `habitacion`
--

INSERT INTO `habitacion` (`id_habitacion`, `id_sede`, `id_tipo`, `cupo_max_personas`) VALUES
(1, 1, 1, 4),
(2, 1, 1, 4),
(3, 1, 1, 4),
(4, 1, 1, 4),
(5, 1, 1, 4),
(6, 1, 1, 4),
(7, 1, 1, 4),
(8, 1, 1, 4),
(9, 1, 1, 4),
(10, 1, 1, 4),
(11, 1, 1, 4),
(12, 1, 1, 4),
(13, 1, 1, 4),
(14, 1, 1, 4),
(15, 1, 1, 4),
(16, 1, 1, 4),
(17, 1, 1, 4),
(18, 1, 1, 4),
(19, 1, 1, 4),
(20, 1, 1, 4),
(21, 1, 1, 4),
(22, 1, 1, 4),
(23, 1, 1, 4),
(24, 1, 1, 4),
(25, 1, 1, 4),
(26, 1, 1, 4),
(27, 1, 1, 4),
(28, 1, 1, 4),
(29, 1, 1, 4),
(30, 1, 1, 4),
(31, 1, 2, 4),
(32, 1, 2, 4),
(33, 1, 2, 4),
(34, 2, 2, 6),
(35, 2, 2, 6),
(36, 2, 2, 6),
(37, 2, 2, 6),
(38, 2, 2, 6),
(39, 2, 2, 6),
(40, 2, 2, 6),
(41, 2, 2, 6),
(42, 2, 2, 6),
(43, 2, 2, 6),
(44, 2, 2, 6),
(45, 2, 2, 6),
(46, 2, 2, 6),
(47, 2, 2, 6),
(48, 2, 2, 6),
(49, 2, 2, 6),
(50, 2, 2, 6),
(51, 2, 2, 6),
(52, 2, 2, 6),
(53, 2, 2, 6),
(54, 2, 3, 6),
(55, 2, 3, 6),
(56, 3, 1, 8),
(57, 3, 1, 8),
(58, 3, 1, 8),
(59, 3, 1, 8),
(60, 3, 1, 8),
(61, 3, 1, 8),
(62, 3, 1, 8),
(63, 3, 1, 8),
(64, 3, 1, 8),
(65, 3, 1, 8),
(66, 3, 2, 8),
(67, 4, 1, 6),
(68, 4, 1, 6),
(69, 4, 1, 6),
(70, 4, 1, 6),
(71, 4, 1, 6),
(72, 4, 1, 6),
(73, 4, 1, 6),
(74, 4, 1, 6),
(75, 4, 1, 6),
(76, 4, 1, 6),
(77, 4, 1, 6),
(78, 4, 1, 6),
(79, 4, 1, 6),
(80, 4, 1, 6),
(81, 4, 1, 6),
(82, 4, 1, 6),
(83, 4, 1, 6),
(84, 4, 1, 6),
(85, 4, 1, 6),
(86, 4, 1, 6),
(87, 4, 2, 6),
(88, 4, 2, 6),
(89, 4, 2, 6),
(90, 4, 2, 6),
(91, 4, 2, 6),
(92, 4, 2, 6),
(93, 4, 2, 6),
(94, 4, 2, 6),
(95, 4, 2, 6),
(96, 4, 2, 6),
(97, 4, 2, 6),
(98, 4, 2, 6),
(99, 4, 2, 6),
(100, 4, 2, 6),
(101, 4, 2, 6),
(102, 4, 2, 6),
(103, 4, 2, 6),
(104, 4, 2, 6),
(105, 4, 2, 6),
(106, 4, 2, 6),
(107, 4, 3, 6),
(108, 4, 3, 6);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reserva`
--

CREATE TABLE `reserva` (
  `id_reserva` int(11) NOT NULL,
  `id_habitacion` int(11) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `cantidad_personas` int(11) NOT NULL,
  `total_pagado` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sede`
--

CREATE TABLE `sede` (
  `id_sede` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `ciudad` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sede`
--

INSERT INTO `sede` (`id_sede`, `nombre`, `ciudad`) VALUES
(1, 'Hotel Barranquilla', 'Barranquilla'),
(2, 'Hotel Cali', 'Cali'),
(3, 'Hotel Cartagena', 'Cartagena'),
(4, 'Hotel Bogotá', 'Bogotá');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tarifa`
--

CREATE TABLE `tarifa` (
  `id_tarifa` int(11) NOT NULL,
  `id_sede` int(11) NOT NULL,
  `id_tipo` int(11) NOT NULL,
  `id_temporada` int(11) NOT NULL,
  `personas_min` int(11) NOT NULL,
  `personas_max` int(11) NOT NULL,
  `valor_noche` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tarifa`
--

INSERT INTO `tarifa` (`id_tarifa`, `id_sede`, `id_tipo`, `id_temporada`, `personas_min`, `personas_max`, `valor_noche`) VALUES
(1, 1, 1, 2, 1, 2, 120000.00),
(2, 1, 1, 2, 3, 4, 160000.00),
(3, 1, 1, 1, 1, 2, 180000.00),
(4, 1, 1, 1, 3, 4, 220000.00),
(5, 1, 2, 2, 1, 2, 200000.00),
(6, 1, 2, 2, 3, 4, 240000.00),
(7, 1, 2, 1, 1, 2, 260000.00),
(8, 1, 2, 1, 3, 4, 300000.00),
(9, 2, 2, 2, 1, 3, 250000.00),
(10, 2, 2, 2, 4, 6, 320000.00),
(11, 2, 2, 1, 1, 3, 300000.00),
(12, 2, 2, 1, 4, 6, 380000.00),
(13, 2, 3, 2, 1, 3, 400000.00),
(14, 2, 3, 2, 4, 6, 480000.00),
(15, 2, 3, 1, 1, 3, 500000.00),
(16, 2, 3, 1, 4, 6, 600000.00),
(17, 3, 1, 2, 1, 4, 200000.00),
(18, 3, 1, 2, 5, 8, 260000.00),
(19, 3, 1, 1, 1, 4, 280000.00),
(20, 3, 1, 1, 5, 8, 340000.00),
(21, 3, 2, 2, 1, 4, 320000.00),
(22, 3, 2, 2, 5, 8, 380000.00),
(23, 3, 2, 1, 1, 4, 420000.00),
(24, 3, 2, 1, 5, 8, 500000.00),
(25, 4, 1, 2, 1, 3, 150000.00),
(26, 4, 1, 2, 4, 6, 200000.00),
(27, 4, 1, 1, 1, 3, 200000.00),
(28, 4, 1, 1, 4, 6, 260000.00),
(29, 4, 2, 2, 1, 3, 230000.00),
(30, 4, 2, 2, 4, 6, 300000.00),
(31, 4, 2, 1, 1, 3, 300000.00),
(32, 4, 2, 1, 4, 6, 380000.00),
(33, 4, 3, 2, 1, 3, 350000.00),
(34, 4, 3, 2, 4, 6, 450000.00),
(35, 4, 3, 1, 1, 3, 450000.00),
(36, 4, 3, 1, 4, 6, 600000.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `temporada`
--

CREATE TABLE `temporada` (
  `id_temporada` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `temporada`
--

INSERT INTO `temporada` (`id_temporada`, `nombre`, `fecha_inicio`, `fecha_fin`) VALUES
(1, 'Alta', '2026-06-01', '2026-08-31'),
(2, 'Baja', '2026-01-01', '2026-05-31');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_habitacion`
--

CREATE TABLE `tipo_habitacion` (
  `id_tipo` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipo_habitacion`
--

INSERT INTO `tipo_habitacion` (`id_tipo`, `nombre`) VALUES
(1, 'Estándar'),
(2, 'Premium'),
(3, 'VIP');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `habitacion`
--
ALTER TABLE `habitacion`
  ADD PRIMARY KEY (`id_habitacion`),
  ADD KEY `id_sede` (`id_sede`),
  ADD KEY `id_tipo` (`id_tipo`);

--
-- Indices de la tabla `reserva`
--
ALTER TABLE `reserva`
  ADD PRIMARY KEY (`id_reserva`),
  ADD KEY `id_habitacion` (`id_habitacion`);

--
-- Indices de la tabla `sede`
--
ALTER TABLE `sede`
  ADD PRIMARY KEY (`id_sede`);

--
-- Indices de la tabla `tarifa`
--
ALTER TABLE `tarifa`
  ADD PRIMARY KEY (`id_tarifa`),
  ADD KEY `id_sede` (`id_sede`),
  ADD KEY `id_tipo` (`id_tipo`),
  ADD KEY `id_temporada` (`id_temporada`);

--
-- Indices de la tabla `temporada`
--
ALTER TABLE `temporada`
  ADD PRIMARY KEY (`id_temporada`);

--
-- Indices de la tabla `tipo_habitacion`
--
ALTER TABLE `tipo_habitacion`
  ADD PRIMARY KEY (`id_tipo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `habitacion`
--
ALTER TABLE `habitacion`
  MODIFY `id_habitacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=109;

--
-- AUTO_INCREMENT de la tabla `reserva`
--
ALTER TABLE `reserva`
  MODIFY `id_reserva` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sede`
--
ALTER TABLE `sede`
  MODIFY `id_sede` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `tarifa`
--
ALTER TABLE `tarifa`
  MODIFY `id_tarifa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `temporada`
--
ALTER TABLE `temporada`
  MODIFY `id_temporada` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `tipo_habitacion`
--
ALTER TABLE `tipo_habitacion`
  MODIFY `id_tipo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `habitacion`
--
ALTER TABLE `habitacion`
  ADD CONSTRAINT `habitacion_ibfk_1` FOREIGN KEY (`id_sede`) REFERENCES `sede` (`id_sede`),
  ADD CONSTRAINT `habitacion_ibfk_2` FOREIGN KEY (`id_tipo`) REFERENCES `tipo_habitacion` (`id_tipo`);

--
-- Filtros para la tabla `reserva`
--
ALTER TABLE `reserva`
  ADD CONSTRAINT `reserva_ibfk_1` FOREIGN KEY (`id_habitacion`) REFERENCES `habitacion` (`id_habitacion`);

--
-- Filtros para la tabla `tarifa`
--
ALTER TABLE `tarifa`
  ADD CONSTRAINT `tarifa_ibfk_1` FOREIGN KEY (`id_sede`) REFERENCES `sede` (`id_sede`),
  ADD CONSTRAINT `tarifa_ibfk_2` FOREIGN KEY (`id_tipo`) REFERENCES `tipo_habitacion` (`id_tipo`),
  ADD CONSTRAINT `tarifa_ibfk_3` FOREIGN KEY (`id_temporada`) REFERENCES `temporada` (`id_temporada`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
