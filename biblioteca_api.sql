-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 29-11-2026 a las 03:44:02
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
-- Base de datos: `biblioteca_api`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `libros`
--

CREATE TABLE `libros` (
  `id` int(11) NOT NULL,
  `titulo` varchar(120) NOT NULL,
  `autor` varchar(100) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `libros`
--

INSERT INTO `libros` (`id`, `titulo`, `autor`, `stock`) VALUES
(1, 'Python para principiantes', 'Ana Torres', 2),
(2, 'Introduccion a base de datos', 'Luis Perez', 2),
(3, 'Flask paso a paso', 'Maria Lopez', 5),
(4, 'Fundamentos de programacion', 'Carlos Diaz', 2),
(5, 'Felipe Delgado', 'Jaime Saenz', 10),
(6, 'Logica difuza', 'Roberto Gomez', 1),
(8, 'Juan de la Rosa', 'Nataniel Aguirre', 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `prestamos`
--

CREATE TABLE `prestamos` (
  `id` int(11) NOT NULL,
  `libro_id` int(11) NOT NULL,
  `estudiante` varchar(100) NOT NULL,
  `fecha_prestamo` datetime DEFAULT current_timestamp(),
  `estado` enum('pendiente','devuelto') DEFAULT 'pendiente',
  `fecha_devolucion` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `prestamos`
--

INSERT INTO `prestamos` (`id`, `libro_id`, `estudiante`, `fecha_prestamo`, `estado`, `fecha_devolucion`) VALUES
(1, 1, 'María Quispe', '2026-11-05 09:00:00', 'pendiente', NULL),
(2, 1, 'Carlos Mamani', '2026-11-06 10:30:00', 'pendiente', NULL),
(3, 2, 'Ana Flores', '2026-11-07 11:00:00', 'pendiente', NULL),
(4, 3, 'Luis Choque', '2026-11-04 08:00:00', 'devuelto', '2026-11-06 09:00:00'),
(5, 3, 'Elena Rojas', '2026-11-08 14:00:00', 'pendiente', NULL),
(6, 1, 'Ricardo Arjona', '2026-11-18 11:11:10', 'pendiente', NULL),
(7, 3, 'Belen Quispe Yanique', '2026-11-28 00:00:00', 'devuelto', '2026-11-28 00:00:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `rol` varchar(20) NOT NULL DEFAULT 'operador',
  `activo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id_usuario`, `username`, `password_hash`, `rol`, `activo`) VALUES
(1, 'admin', 'scrypt:32768:8:1$1ZAPOel6O2nxim5x$61044ba3347ad4aac1ce1ddc0db07010c81bb6ac45b75191024d04ef973cefc868b2efafb405aae24ce05e8047999d9fbe10a2fed405fada2f07446985ca8d8f', 'admin', 1),
(2, 'operador', 'scrypt:32768:8:1$JJfZtvBXzTiMmhBH$b384338148dd16f17f3a82043bef0ac5b6793d3b2260e413a8df0565e793ffdf8d47dec7255225769c06ec026abb042119f02d3959645a2fadfdbb8123af66fe', 'operador', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `libros`
--
ALTER TABLE `libros`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `prestamos`
--
ALTER TABLE `prestamos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `libro_id` (`libro_id`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `libros`
--
ALTER TABLE `libros`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `prestamos`
--
ALTER TABLE `prestamos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `prestamos`
--
ALTER TABLE `prestamos`
  ADD CONSTRAINT `prestamos_ibfk_1` FOREIGN KEY (`libro_id`) REFERENCES `libros` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
