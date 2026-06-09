-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 02-06-2026 a las 15:17:39
-- Versión del servidor: 5.7.23-23
-- Versión de PHP: 8.1.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `laptopfi_sistema`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `aviso_privacidad`
--

CREATE TABLE `aviso_privacidad` (
  `id_avisoP` int(11) NOT NULL,
  `cuerpo` longtext,
  `fecha_creacion` datetime DEFAULT CURRENT_TIMESTAMP,
  `fecha_edicion` datetime DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `aviso_privacidad`
--

INSERT INTO `aviso_privacidad` (`id_avisoP`, `cuerpo`, `fecha_creacion`, `fecha_edicion`, `estatus`) VALUES
(1, 'Aviso de privacidad ', '2024-04-04 11:52:18', NULL, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `banners`
--

CREATE TABLE `banners` (
  `id_banner` int(11) NOT NULL,
  `nombre_banner` varchar(100) DEFAULT NULL,
  `img_banner` varchar(100) DEFAULT NULL,
  `descripcion_banner` varchar(100) DEFAULT NULL,
  `orden_banner` int(11) DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `banners`
--

INSERT INTO `banners` (`id_banner`, `nombre_banner`, `img_banner`, `descripcion_banner`, `orden_banner`, `estatus`) VALUES
(1, 'registro', 'slide_20240726084202.jpg', 'slide 2', 12, 1),
(3, 'slider01', 'slide_20240726084411.jpg', 'slider01', 0, 1),
(4, 'slider02', 'slide_20240726084459.png', 'slider02', 0, 1),
(5, 'slider03', 'slide_20240726084515.png', 'slider03', 0, 1),
(6, 'slider04', 'slide_20240726084529.png', 'slider04', 0, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carrito`
--

CREATE TABLE `carrito` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_servicio` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `catalogo_servicios`
--

CREATE TABLE `catalogo_servicios` (
  `id_servicio` int(11) NOT NULL,
  `nombre_servicio` varchar(100) DEFAULT NULL,
  `descripcion_servicio` varchar(100) DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `fecha_creacion` datetime DEFAULT CURRENT_TIMESTAMP,
  `img_servicio` varchar(100) DEFAULT NULL,
  `palabras_clave` varchar(100) DEFAULT NULL,
  `id_categoria` int(11) DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `catalogo_servicios`
--

INSERT INTO `catalogo_servicios` (`id_servicio`, `nombre_servicio`, `descripcion_servicio`, `precio`, `fecha_creacion`, `img_servicio`, `palabras_clave`, `id_categoria`, `estatus`) VALUES
(1, 'Instalación de antivirus', 'Instalación de antivirus', 600.00, '2024-02-28 14:51:57', 'servicio_20240527104113.jpg', 'office, microsoft', 1, 1),
(2, 'Instalación de Office', 'Instalación de paquetería office', 500.00, '2024-03-01 10:03:33', 'servicio_20240527123240.jpg', 'pantalla, display', 1, 1),
(3, 'Reparación de display', 'Reparación de display', 3000.00, '2024-03-01 11:29:48', 'servicio_20240527104316.jpg', NULL, 2, 1),
(5, 'Recolección', 'Un recolector se en carga de ir por el equipo a un domicilio y posteriormente lo entrega a sucursal.', 500.00, '2024-03-21 14:08:07', NULL, NULL, 0, 0),
(6, 'Agendar cita a sucursal', 'El cliente agenda la cita a sucursal para llevar el equipo.', 0.00, '2024-03-21 14:08:07', NULL, NULL, 0, 0),
(7, 'Recepción', 'Los clientes vienen directamente a la sucursal ya sea por producto o servicio.', 0.00, '2024-03-21 14:08:07', NULL, NULL, 0, 0),
(8, 'Técnico domicilio', 'Un técnico realiza el servicio a domicilio.', 190.00, '2024-03-21 14:08:07', 'servicio_20240527104440.jpg', NULL, 0, 1),
(9, 'Atencion servicio', 'Atencion servicio', 190.00, '2024-03-21 14:09:58', 'servicio_20240527104440.jpg', NULL, 0, 0),
(10, 'Diagnóstico', 'Se revisará el estado del equipo', 10.00, '2024-04-09 16:48:59', 'servicio_20240527104440.jpg', NULL, 0, 1),
(11, 'Reparación de bateria', 'Reparación de la bateria', 1400.00, '2024-05-27 10:50:46', 'servicio_20240527105046.jpg', NULL, 2, 1),
(12, 'Mantenimiento', 'Mantenimiento fisico', 500.00, '2024-05-31 12:56:40', 'servicio_20240603145156.jpg', NULL, 2, 1),
(13, 'Disco duro', 'Cambio de disco duro a solido', 1500.00, '2024-05-31 12:57:05', 'servicio_20240603145430.jpg', NULL, 2, 1),
(14, 'Bisagras', 'Reparación o cambio de soportes de display', 1500.00, '2024-07-02 16:16:59', 'servicio_20240706110326.jpg', NULL, 3, 1),
(15, 'Reparación en sucursal', 'El cliente lleva a sucursal su equipo.', 1.00, '2024-08-23 14:39:09', 'servicio_20240527104440.jpg', NULL, 0, 1),
(16, 'Diagnóstico en sucursal', 'El cliente paga el diagnóstico en la sucursal', 350.00, '2024-08-23 15:49:45', 'servicio_20240527104440.jpg', NULL, 0, 1),
(17, 'Servicio', 'Servicio', 900.00, '2025-01-14 17:08:04', NULL, NULL, 4, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias_servicios`
--

CREATE TABLE `categorias_servicios` (
  `id_categoria` int(11) NOT NULL,
  `nombre_categoria` varchar(100) DEFAULT NULL,
  `descripcion_categoria` varchar(100) DEFAULT NULL,
  `img_categoria` varchar(100) DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `categorias_servicios`
--

INSERT INTO `categorias_servicios` (`id_categoria`, `nombre_categoria`, `descripcion_categoria`, `img_categoria`, `estatus`) VALUES
(1, 'Software', 'Reparacion de software', 'cat_servicio_20240529142139.jpg', 1),
(2, 'Hardware', 'Reparación de hardware', 'cat_servicio_20240529092714.jpg', 1),
(3, 'Refacciones', 'Venta de dispositivos', 'cat_servicio_20240529092723.jpg', 1),
(4, 'Atención servicio', 'Tipo de atención que se brindo al usuario al iniciar la orden', 'cat_servicio_20240529092705.jpg', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria_estatus`
--

CREATE TABLE `categoria_estatus` (
  `id_categoria_estatus` int(11) NOT NULL,
  `nombre_categoria` varchar(100) DEFAULT NULL,
  `descripcion_categoria` varchar(100) DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `categoria_estatus`
--

INSERT INTO `categoria_estatus` (`id_categoria_estatus`, `nombre_categoria`, `descripcion_categoria`, `estatus`) VALUES
(1, 'Seguimiento de orden', 'Estatus para indicar el proceso en que se encuentra la orden', 1),
(2, 'Pagos', 'Estatus del pago de la venta', 1),
(3, 'Estatus de servicio', 'Estatus del servicio de una orden para indicar en que proceso se encuentra', 1);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `colaboradores`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `colaboradores` (
`id_emp` int(11)
,`id_us` int(11)
,`porcentaje_pago` int(3)
,`id_major` int(11)
,`nombre_completo` varchar(262)
,`telefono` varchar(10)
,`correo` varchar(70)
,`imagen_url` varchar(1024)
,`token_movil` varchar(255)
,`id_suc_emp` int(11)
,`sucursal` varchar(50)
,`id_perfil` int(11)
,`id_rol` int(11)
,`estatus` tinyint(1)
);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `comentarios`
--

CREATE TABLE `comentarios` (
  `id_comentario` int(11) NOT NULL,
  `id_orden` int(11) DEFAULT NULL,
  `comentario` text COLLATE utf8_unicode_ci NOT NULL,
  `fecha` date NOT NULL,
  `hora` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `comentario_imagenes`
--

CREATE TABLE `comentario_imagenes` (
  `id_imagen` int(11) NOT NULL,
  `id_comentario` int(11) DEFAULT NULL,
  `img_url` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `img_extension` varchar(10) COLLATE utf8_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `componentes_equipo`
--

CREATE TABLE `componentes_equipo` (
  `id_componente` int(11) NOT NULL,
  `id_equipo` int(11) NOT NULL,
  `bateria` bit(1) DEFAULT NULL,
  `cargador` bit(1) DEFAULT NULL,
  `memoria` bit(1) DEFAULT NULL,
  `disco_duro` bit(1) DEFAULT NULL,
  `otros` varchar(500) DEFAULT NULL,
  `mochila` bit(1) DEFAULT NULL,
  `comentario` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `componentes_equipo`
--

INSERT INTO `componentes_equipo` (`id_componente`, `id_equipo`, `bateria`, `cargador`, `memoria`, `disco_duro`, `otros`, `mochila`, `comentario`) VALUES
(41, 36, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(42, 37, b'1', b'1', b'1', b'1', '', NULL, NULL),
(43, 38, b'1', b'0', b'1', b'1', '', NULL, NULL),
(44, 39, b'1', b'1', b'1', b'1', '', NULL, NULL),
(47, 42, b'1', b'1', b'1', b'1', 'USB de mause', NULL, NULL),
(66, 61, b'1', b'0', b'1', b'1', 'Trae su pantalla (pza nueva que se cambiara)', NULL, NULL),
(74, 69, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(79, 74, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(81, 76, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(85, 133, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(92, 604, b'0', b'0', b'0', b'1', '', NULL, NULL),
(93, 605, b'0', b'1', b'0', b'0', 'Sin especificar', NULL, NULL),
(95, 607, b'1', b'1', b'1', b'1', 'maletin para laptop', NULL, NULL),
(96, 608, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(99, 621, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(100, 624, b'1', b'0', b'1', b'1', '', NULL, NULL),
(118, 666, b'1', b'0', b'1', b'1', 'Sin especificar', NULL, NULL),
(119, 667, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(128, 677, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(135, 686, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(139, 690, b'1', b'1', b'1', b'1', 'Estuche de computadora HP Negro', NULL, NULL),
(154, 709, b'0', b'0', b'0', b'1', '', NULL, NULL),
(155, 710, b'0', b'0', b'0', b'1', '', NULL, 'si se recibio cargadoo9'),
(156, 711, b'0', b'0', b'0', b'1', '', NULL, NULL),
(157, 712, b'0', b'0', b'0', b'1', 'NA', NULL, 'El técnico entregó disco duro sólido. '),
(158, 713, b'0', b'0', b'0', b'1', 'NA', NULL, NULL),
(159, 714, b'0', b'0', b'0', b'1', 'NA', NULL, 'Se entregó con disco duro'),
(161, 716, b'1', b'1', b'1', b'1', 'Trae el puro USB del mouse', NULL, NULL),
(163, 718, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(181, 719, b'1', b'0', b'1', b'1', ' 2 pantallas', NULL, NULL),
(182, 720, b'1', b'0', b'1', b'1', 'Sin especificar', NULL, NULL),
(188, 726, b'1', b'1', b'1', b'1', '', NULL, NULL),
(189, 727, b'1', b'0', b'1', b'1', 'Sin especificar', NULL, NULL),
(190, 728, b'1', b'0', b'1', b'0', 'Sin especificar', NULL, NULL),
(193, 731, b'0', b'0', b'0', b'0', 'Sin especificar', NULL, NULL),
(194, 732, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(195, 733, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(196, 734, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(197, 735, b'1', b'1', b'1', b'1', 'Memoria USB', NULL, NULL),
(198, 736, b'1', b'0', b'1', b'0', '', b'1', NULL),
(199, 737, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(200, 738, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(201, 739, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(204, 742, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(205, 743, b'0', b'0', b'0', b'1', '', NULL, NULL),
(206, 744, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(207, 745, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(208, 746, b'0', b'0', b'0', b'1', 'Monitor, teclado, mouse y los cables de corriente ', NULL, NULL),
(211, 749, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(212, 750, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(218, 756, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(219, 757, b'1', b'0', b'1', b'1', 'Sin especificar', NULL, NULL),
(220, 758, b'1', b'0', b'1', b'1', '', NULL, NULL),
(230, 768, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(237, 775, b'1', b'1', b'1', b'1', '', NULL, NULL),
(238, 776, b'1', b'1', b'1', b'1', '', NULL, NULL),
(239, 777, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(240, 778, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(241, 779, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(242, 780, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(243, 781, b'1', b'0', b'1', b'1', 'Sin especificar', NULL, NULL),
(244, 782, b'1', b'1', b'1', b'1', 'Mochila de laptop', NULL, NULL),
(245, 783, b'1', b'1', b'1', b'1', 'Mochila de laptop', NULL, NULL),
(246, 784, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(247, 785, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(254, 792, b'1', b'0', b'1', b'1', 'Sin especificar', NULL, NULL),
(255, 793, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(256, 794, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(257, 795, b'1', b'0', b'1', b'1', 'Mouse y teclado', NULL, NULL),
(258, 796, b'1', b'0', b'1', b'1', 'Mouse y teclado', NULL, NULL),
(259, 797, b'1', b'0', b'1', b'1', 'Sin especificar', NULL, NULL),
(260, 798, b'1', b'0', b'1', b'1', 'Sin especificar', NULL, NULL),
(261, 799, b'1', b'0', b'1', b'1', 'Sin especificar', NULL, NULL),
(262, 800, b'0', b'0', b'1', b'1', 'Sin especificar', NULL, NULL),
(264, 802, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(265, 803, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(266, 804, b'0', b'0', b'0', b'1', '', NULL, NULL),
(267, 805, b'0', b'0', b'0', b'1', '', NULL, NULL),
(268, 806, b'0', b'0', b'0', b'1', '', NULL, NULL),
(269, 807, b'1', b'1', b'0', b'1', '', NULL, NULL),
(270, 808, b'1', b'1', b'0', b'1', '', NULL, NULL),
(272, 810, b'0', b'1', b'0', b'1', '', NULL, NULL),
(273, 811, b'0', b'1', b'0', b'1', '', NULL, NULL),
(274, 812, b'1', b'0', b'0', b'1', '', NULL, NULL),
(275, 813, b'1', b'0', b'0', b'1', '', NULL, NULL),
(276, 814, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(277, 815, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(278, 816, b'1', b'0', b'1', b'1', 'Sin especificar', NULL, NULL),
(279, 817, b'1', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(280, 818, b'1', b'1', b'0', b'0', 'Sin especificar', NULL, NULL),
(286, 824, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(287, 825, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(288, 826, b'0', b'0', b'0', b'0', '', b'0', NULL),
(289, 827, b'0', b'0', b'0', b'0', '', b'0', NULL),
(290, 828, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(291, 829, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(292, 830, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(293, 831, b'1', b'0', b'1', b'1', 'USB de wifi', NULL, NULL),
(294, 832, b'0', b'0', b'0', b'1', '', NULL, NULL),
(295, 833, b'0', b'0', b'0', b'1', '', NULL, NULL),
(296, 834, b'0', b'0', b'0', b'1', '', NULL, NULL),
(297, 835, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(298, 836, b'0', b'0', b'1', b'0', 'Sin especificar', NULL, NULL),
(299, 837, b'0', b'0', b'1', b'0', 'Sin especificar', NULL, NULL),
(300, 838, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(301, 839, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(302, 840, b'1', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(303, 841, b'1', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(304, 842, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(305, 843, b'1', b'1', b'1', b'1', '', NULL, NULL),
(306, 844, b'1', b'1', b'1', b'1', '', NULL, NULL),
(307, 845, b'1', b'1', b'0', b'1', 'Lenovo azul no tiene cargador. Pero la negra sí. ', NULL, NULL),
(308, 846, b'1', b'0', b'0', b'1', '', NULL, NULL),
(309, 847, b'0', b'0', b'0', b'1', '', NULL, NULL),
(310, 848, b'0', b'0', b'0', b'1', '', NULL, NULL),
(311, 849, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(312, 850, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(313, 851, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(314, 852, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(315, 853, b'0', b'1', b'0', b'0', 'mochila gris y teclado y raton dentro ', NULL, NULL),
(316, 854, b'0', b'1', b'0', b'0', 'mochila gris y teclado y raton dentro ', NULL, NULL),
(317, 855, b'1', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(318, 856, b'1', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(319, 857, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(320, 858, b'1', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(321, 859, b'1', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(322, 860, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(323, 861, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(324, 862, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(325, 863, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(326, 864, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(327, 865, b'1', b'1', b'1', b'1', 'Trae una acer también, pero le da prioridad a la toshiba. Mismo problema: lentitud. La acer no le sirve la bateria. Tienen cargador las dos.', NULL, NULL),
(328, 866, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(329, 867, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(330, 868, b'0', b'1', b'0', b'1', '', NULL, NULL),
(331, 869, b'0', b'1', b'0', b'1', 'no aplica', NULL, NULL),
(332, 870, b'0', b'0', b'0', b'1', '', NULL, NULL),
(333, 871, b'1', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(334, 872, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(335, 873, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(336, 874, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(337, 875, b'1', b'1', b'0', b'1', '', NULL, NULL),
(338, 876, b'1', b'1', b'0', b'1', '', NULL, NULL),
(339, 877, b'0', b'1', b'0', b'1', '', NULL, NULL),
(340, 878, b'0', b'1', b'0', b'1', '', NULL, NULL),
(341, 879, b'0', b'0', b'0', b'1', '', NULL, NULL),
(342, 880, b'0', b'0', b'0', b'1', '', NULL, NULL),
(343, 881, b'0', b'1', b'0', b'1', '', NULL, NULL),
(344, 882, b'0', b'0', b'0', b'1', '', NULL, NULL),
(345, 883, b'0', b'0', b'0', b'1', '', NULL, NULL),
(346, 884, b'0', b'1', b'0', b'1', '', NULL, NULL),
(347, 885, b'0', b'1', b'0', b'1', '', NULL, NULL),
(348, 886, b'0', b'0', b'0', b'1', '', NULL, NULL),
(349, 887, b'1', b'1', b'0', b'1', '', NULL, NULL),
(350, 888, b'0', b'1', b'0', b'1', '', NULL, NULL),
(351, 889, b'0', b'1', b'0', b'1', '', NULL, NULL),
(352, 890, b'0', b'1', b'0', b'1', '', NULL, NULL),
(353, 891, b'0', b'0', b'0', b'1', '', NULL, NULL),
(354, 892, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(355, 893, b'1', b'1', b'0', b'1', '', NULL, NULL),
(356, 894, b'1', b'1', b'0', b'1', '', NULL, NULL),
(357, 895, b'1', b'1', b'0', b'1', '', NULL, NULL),
(358, 896, b'0', b'0', b'0', b'1', '', NULL, NULL),
(359, 897, b'0', b'0', b'0', b'1', '', NULL, NULL),
(360, 898, b'0', b'0', b'0', b'1', '', NULL, NULL),
(361, 899, b'0', b'0', b'0', b'1', '', NULL, NULL),
(362, 900, b'1', b'1', b'0', b'1', '', NULL, NULL),
(363, 901, b'1', b'1', b'0', b'1', '', NULL, NULL),
(364, 902, b'1', b'1', b'0', b'1', '', NULL, NULL),
(365, 903, b'0', b'0', b'0', b'0', 'Cables de alimentación o', b'0', NULL),
(366, 904, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(367, 905, b'0', b'1', b'0', b'1', 'N', NULL, NULL),
(368, 906, b'0', b'1', b'0', b'1', 'NO', NULL, NULL),
(369, 907, b'1', b'1', b'0', b'1', '', NULL, NULL),
(370, 908, b'1', b'1', b'0', b'1', '', NULL, NULL),
(371, 909, b'0', b'0', b'0', b'1', '', NULL, NULL),
(372, 910, b'0', b'0', b'0', b'1', '', NULL, NULL),
(373, 911, b'0', b'1', b'0', b'1', '', NULL, NULL),
(374, 912, b'1', b'0', b'0', b'0', 'Sin especificar', NULL, NULL),
(375, 913, b'1', b'0', b'0', b'0', 'Sin especificar', NULL, NULL),
(376, 914, b'1', b'0', b'0', b'0', 'Sin especificar', NULL, NULL),
(377, 915, b'0', b'0', b'0', b'1', '', NULL, NULL),
(378, 916, b'0', b'0', b'0', b'0', 'Sin especificar', NULL, NULL),
(379, 917, b'0', b'0', b'0', b'0', 'Sin especificar', NULL, NULL),
(380, 918, b'0', b'0', b'0', b'1', '', NULL, NULL),
(381, 919, b'0', b'0', b'0', b'0', '', b'0', NULL),
(382, 920, b'1', b'0', b'0', b'0', 'Sin especificar', NULL, NULL),
(383, 921, b'1', b'0', b'0', b'0', 'Sin especificar', NULL, NULL),
(384, 922, b'0', b'1', b'0', b'0', 'Sin especificar', NULL, NULL),
(385, 923, b'0', b'1', b'0', b'0', 'Sin especificar', NULL, NULL),
(386, 924, b'0', b'1', b'0', b'0', 'Sin especificar', NULL, NULL),
(387, 925, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(388, 926, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(389, 927, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(390, 928, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(391, 929, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(392, 930, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(393, 931, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(394, 932, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(395, 933, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(396, 934, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(397, 935, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(398, 936, b'1', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(399, 937, b'1', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(400, 938, b'0', b'1', b'1', b'1', 'EMPAQUE ORIGINAL', NULL, NULL),
(401, 939, b'0', b'1', b'1', b'1', 'EMPAQUE ORIGINAL', NULL, NULL),
(402, 940, b'0', b'1', b'1', b'1', 'EMPAQUE ORIGINAL', NULL, NULL),
(403, 941, b'0', b'1', b'1', b'1', 'EMPAQUE ORIGINAL', NULL, NULL),
(404, 942, b'0', b'1', b'1', b'1', 'EMPAQUE ORIGINAL', NULL, NULL),
(405, 943, b'0', b'1', b'1', b'1', 'EMPAQUE ORIGINAL', NULL, NULL),
(406, 944, b'0', b'1', b'1', b'1', 'EMPAQUE ORIGINAL', NULL, NULL),
(407, 945, b'0', b'0', b'0', b'0', 'Sin especificar', NULL, NULL),
(408, 946, b'0', b'0', b'0', b'0', 'Sin especificar', NULL, NULL),
(409, 947, b'0', b'1', b'0', b'1', '', NULL, NULL),
(410, 948, b'0', b'1', b'0', b'1', '', NULL, NULL),
(411, 949, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(412, 950, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(413, 951, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(414, 952, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(415, 953, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(416, 954, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(417, 955, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(418, 956, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(419, 957, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(420, 958, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(421, 959, b'1', b'0', b'1', b'1', 'Sin especificar', NULL, NULL),
(422, 960, b'1', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(423, 961, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(424, 962, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(425, 963, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(426, 964, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(427, 965, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(428, 966, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(429, 967, b'1', b'0', b'1', b'0', 'Sin especificar', NULL, NULL),
(430, 968, b'1', b'0', b'1', b'0', 'Sin especificar', NULL, NULL),
(431, 969, b'1', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(432, 970, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(433, 971, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(434, 972, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(435, 973, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(436, 974, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(437, 975, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(438, 976, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(439, 977, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(440, 978, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(441, 979, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(442, 980, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(443, 981, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(444, 982, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(445, 983, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(446, 984, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(447, 985, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(448, 986, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(449, 987, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(450, 988, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(451, 989, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(452, 990, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(453, 991, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(454, 992, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(455, 993, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(456, 994, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(457, 995, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(458, 996, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(459, 997, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(460, 998, b'1', b'0', b'1', b'1', '', NULL, NULL),
(461, 999, b'1', b'0', b'1', b'1', '', NULL, NULL),
(462, 1000, b'0', b'0', b'0', b'1', '', NULL, NULL),
(463, 1001, b'1', b'0', b'1', b'1', '', NULL, NULL),
(464, 1002, b'1', b'1', b'1', b'1', '', NULL, NULL),
(465, 1003, b'1', b'1', b'1', b'1', '', NULL, NULL),
(466, 1004, b'1', b'1', b'1', b'1', '', NULL, NULL),
(467, 1005, b'1', b'1', b'1', b'1', '', NULL, NULL),
(468, 1006, b'1', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(469, 1007, b'1', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(470, 1008, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(471, 1009, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(472, 1010, b'0', b'0', b'0', b'1', '', NULL, NULL),
(473, 1011, b'0', b'1', b'0', b'1', 'Impresora hp ', NULL, NULL),
(474, 1012, b'0', b'1', b'0', b'1', 'Impresora hp ', NULL, NULL),
(475, 1013, b'0', b'1', b'0', b'1', 'Impresora hp ', NULL, NULL),
(476, 1014, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(477, 1015, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(478, 1016, b'1', b'1', b'1', b'1', '', NULL, NULL),
(479, 1017, b'1', b'1', b'1', b'1', '', NULL, NULL),
(480, 1018, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(481, 1019, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(482, 1020, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(483, 1021, b'1', b'1', b'1', b'1', '', NULL, NULL),
(484, 1022, b'1', b'1', b'1', b'1', '', NULL, NULL),
(485, 1023, b'1', b'1', b'1', b'1', '', NULL, NULL),
(486, 1024, b'0', b'0', b'0', b'1', '', NULL, NULL),
(487, 1025, b'1', b'1', b'1', b'1', '', NULL, NULL),
(488, 1026, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(489, 1027, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(490, 1028, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(491, 1029, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(492, 1030, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(493, 1031, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(494, 1032, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(495, 1033, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(496, 1034, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(497, 1035, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(498, 1036, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(499, 1037, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(500, 1038, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(501, 1039, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(502, 1040, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(503, 1041, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(504, 1042, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(505, 1043, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(506, 1044, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(507, 1045, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(508, 1046, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(509, 1047, b'0', b'1', b'0', b'1', '', NULL, NULL),
(510, 1048, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(511, 1049, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(512, 1050, b'1', b'1', b'1', b'1', '', NULL, NULL),
(513, 1051, b'1', b'1', b'1', b'1', '', NULL, NULL),
(514, 1052, b'1', b'0', b'1', b'1', 'Sin especificar', NULL, NULL),
(515, 1053, b'1', b'1', b'0', b'1', '', NULL, NULL),
(516, 1054, b'1', b'1', b'1', b'1', '', NULL, NULL),
(517, 1055, b'1', b'1', b'1', b'1', '', NULL, NULL),
(518, 1056, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(519, 1057, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(520, 1058, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(521, 1059, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(522, 1060, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(523, 1061, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(524, 1062, b'0', b'1', b'0', b'1', 'FUNDA ', NULL, NULL),
(525, 1063, b'0', b'1', b'0', b'1', 'FUNDA ', NULL, NULL),
(526, 1064, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(527, 1065, b'1', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(528, 1066, b'1', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(529, 1067, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(530, 1068, b'0', b'1', b'0', b'1', '', NULL, NULL),
(531, 1069, b'0', b'1', b'0', b'1', '', NULL, NULL),
(532, 1070, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(533, 1071, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(534, 1072, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(535, 1073, b'0', b'1', b'0', b'1', '', NULL, NULL),
(536, 1074, b'0', b'1', b'0', b'1', '', NULL, NULL),
(537, 1075, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(538, 1076, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(539, 1077, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(540, 1078, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(541, 1079, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(542, 1080, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(543, 1081, b'1', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(544, 1082, b'1', b'0', b'0', b'1', 'Cable ', NULL, NULL),
(545, 1083, b'1', b'0', b'0', b'1', 'Cable ', NULL, NULL),
(546, 1084, b'0', b'0', b'1', b'0', 'Sin especificar', NULL, NULL),
(547, 1085, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(548, 1086, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(549, 1087, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(550, 1088, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(551, 1089, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(552, 1090, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(553, 1091, b'1', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(554, 1092, b'0', b'1', b'0', b'1', 'DEJA SU COMPUTADORA ', NULL, NULL),
(555, 1093, b'0', b'1', b'0', b'1', '', NULL, NULL),
(556, 1094, b'0', b'1', b'0', b'1', 'Deja mause y mochila gris ', NULL, NULL),
(557, 1095, b'0', b'1', b'0', b'1', 'Deja mause y mochila gris ', NULL, NULL),
(558, 1096, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(559, 1097, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(560, 1098, b'0', b'1', b'0', b'1', 'Deja impresora hp blanca, deja cargador y dos cables ', NULL, NULL),
(561, 1099, b'0', b'0', b'0', b'1', 'Deja funda de piel negra', NULL, NULL),
(562, 1100, b'0', b'0', b'0', b'1', 'Deja funda de piel negra', NULL, NULL),
(563, 1101, b'0', b'0', b'0', b'1', 'Deja funda de piel negra', NULL, NULL),
(564, 1102, b'0', b'0', b'1', b'1', '', NULL, NULL),
(565, 1103, b'0', b'0', b'0', b'1', '', NULL, NULL),
(566, 1104, b'0', b'0', b'0', b'1', '', NULL, NULL),
(567, 1105, b'0', b'1', b'0', b'1', '', NULL, NULL),
(568, 1106, b'0', b'0', b'0', b'1', 'Sin especificar', NULL, NULL),
(569, 1107, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(570, 1108, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(571, 1109, b'0', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(572, 1110, b'0', b'1', b'1', b'1', 'Sin especificar', NULL, NULL),
(573, 1111, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(574, 1112, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL),
(575, 1113, b'0', b'1', b'0', b'1', 'Sin especificar', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cotizaciones`
--

CREATE TABLE `cotizaciones` (
  `id_cotizacion` int(11) NOT NULL,
  `id_orden` int(11) DEFAULT NULL,
  `id_servicio` int(11) DEFAULT NULL,
  `fecha_cotizacion` datetime DEFAULT CURRENT_TIMESTAMP,
  `costo` decimal(10,2) DEFAULT NULL,
  `cantidad` double DEFAULT NULL,
  `pagada` tinyint(1) DEFAULT '0',
  `cotizacion` tinyint(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `cotizaciones`
--

INSERT INTO `cotizaciones` (`id_cotizacion`, `id_orden`, `id_servicio`, `fecha_cotizacion`, `costo`, `cantidad`, `pagada`, `cotizacion`) VALUES
(57, 90, 2, '2024-05-07 13:00:19', 1000.00, NULL, 0, NULL),
(91, 100, 10, '2024-05-14 17:31:37', 300.00, NULL, 0, NULL),
(373, NULL, NULL, '2024-07-02 11:40:28', NULL, NULL, 1, NULL),
(374, NULL, NULL, '2024-07-02 11:40:35', NULL, NULL, 1, NULL),
(375, NULL, NULL, '2024-07-02 11:44:52', NULL, NULL, 1, NULL),
(376, NULL, NULL, '2024-07-02 11:44:59', NULL, NULL, 1, NULL),
(377, NULL, NULL, '2024-07-02 11:48:27', NULL, NULL, 1, NULL),
(378, NULL, NULL, '2024-07-02 11:48:32', NULL, NULL, 1, NULL),
(379, NULL, NULL, '2024-07-02 11:48:57', NULL, NULL, 1, NULL),
(380, NULL, NULL, '2024-07-02 11:49:02', NULL, NULL, 1, NULL),
(381, NULL, NULL, '2024-07-02 11:49:04', NULL, NULL, 1, NULL),
(382, NULL, NULL, '2024-07-02 11:51:06', NULL, NULL, 1, NULL),
(383, NULL, NULL, '2024-07-02 11:51:07', NULL, NULL, 1, NULL),
(384, NULL, NULL, '2024-07-02 11:51:11', NULL, NULL, 1, NULL),
(385, NULL, NULL, '2024-07-02 11:51:36', NULL, NULL, 1, NULL),
(386, NULL, NULL, '2024-07-02 11:52:18', NULL, NULL, 1, NULL),
(387, NULL, NULL, '2024-07-02 12:00:47', NULL, NULL, 1, NULL),
(388, NULL, NULL, '2024-07-02 12:00:47', NULL, NULL, 1, NULL),
(389, NULL, NULL, '2024-07-02 12:00:47', NULL, NULL, 1, NULL),
(390, NULL, NULL, '2024-07-02 12:06:36', NULL, NULL, 1, NULL),
(391, NULL, NULL, '2024-07-02 12:06:36', NULL, NULL, 1, NULL),
(392, NULL, NULL, '2024-07-02 12:06:36', NULL, NULL, 1, NULL),
(674, 693, 10, '2024-07-29 11:35:44', 300.00, NULL, 0, NULL),
(676, 694, 10, '2024-07-31 16:26:14', 300.00, NULL, 0, NULL),
(679, 703, 10, '2024-08-09 10:19:01', 300.00, NULL, 0, NULL),
(680, 704, 12, '2024-08-09 17:03:14', 500.00, 1, 0, NULL),
(681, 705, 1, '2024-08-09 17:11:56', 600.00, 1, 0, NULL),
(682, 706, 8, '2024-08-09 17:17:02', 800.00, NULL, 0, NULL),
(689, 708, 12, '2024-08-09 17:34:06', 5.00, NULL, 0, NULL),
(690, 708, 2, '2024-08-09 17:34:06', 5.00, NULL, 0, NULL),
(691, 707, 2, '2024-08-09 17:35:15', 1.00, NULL, 0, NULL),
(694, 709, 12, '2024-08-10 13:40:07', 10.00, NULL, 0, NULL),
(695, 710, 8, '2024-08-10 14:03:10', 800.00, NULL, 0, NULL),
(696, 711, 8, '2024-08-10 17:46:49', 800.00, NULL, 0, NULL),
(697, 712, 1, '2024-08-12 15:16:07', 600.00, 1, 0, NULL),
(698, 713, 11, '2024-08-12 15:18:59', 1400.00, 1, 0, NULL),
(699, 713, 3, '2024-08-12 15:18:59', 3000.00, 1, 0, NULL),
(700, 713, 1, '2024-08-12 15:18:59', 600.00, 1, 0, NULL),
(701, 713, 12, '2024-08-12 15:18:59', 500.00, 1, 0, NULL),
(702, 713, 2, '2024-08-12 15:18:59', 500.00, 1, 0, NULL),
(711, 721, 10, '2024-08-15 10:44:44', 300.00, NULL, 0, NULL),
(763, 761, 1, '2024-08-21 12:31:11', 600.00, 1, 0, NULL),
(764, 762, 2, '2024-08-21 12:44:40', 500.00, 1, 0, NULL),
(777, 764, 12, '2024-08-22 10:33:35', 900.00, NULL, 0, 1),
(779, 763, 3, '2024-08-22 11:09:24', 250.00, NULL, 0, 1),
(794, 783, 13, '2024-08-23 15:19:32', 2000.00, NULL, 0, NULL),
(810, 787, 15, '2024-08-26 09:55:05', 1500.00, 1, 0, NULL),
(830, 806, 15, '2024-08-29 16:35:16', 1550.00, 1, 0, NULL),
(831, 807, 15, '2024-08-29 16:35:29', 1550.00, 1, 0, NULL),
(832, 808, 15, '2024-08-29 16:35:46', 1550.00, 1, 0, NULL),
(833, 809, 15, '2024-08-29 16:35:51', 1550.00, 1, 0, NULL),
(834, 810, 15, '2024-08-29 16:36:15', 1550.00, 1, 0, NULL),
(835, 811, 15, '2024-08-29 16:37:55', 1550.00, 1, 0, NULL),
(840, 815, 15, '2024-09-02 17:45:49', 1550.00, 1, 0, NULL),
(844, 813, 2, '2024-09-03 17:00:48', 1200.00, NULL, 0, 1),
(859, 835, 2, '2024-09-17 17:13:59', 500.00, 1, 0, NULL),
(923, 833, 12, '2024-10-15 15:03:48', 500.00, NULL, 0, 1),
(944, 927, 8, '2024-11-28 10:08:23', 190.00, NULL, 0, NULL),
(945, 928, 8, '2024-11-28 10:45:38', 190.00, NULL, 0, NULL),
(950, 698, 3, '2025-01-16 10:46:49', 19650.00, NULL, 0, 1),
(951, 1007, 8, '2025-04-13 10:45:51', 190.00, NULL, 0, NULL),
(952, 1026, 8, '2025-05-09 10:51:15', 190.00, NULL, 0, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `datosFiscales`
--

CREATE TABLE `datosFiscales` (
  `idFiscales` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_direccion` int(11) NOT NULL,
  `id_regimen` int(11) DEFAULT NULL,
  `rSocial` varchar(255) NOT NULL,
  `RFC` varchar(13) NOT NULL,
  `correo` varchar(150) NOT NULL,
  `estatus` int(1) NOT NULL,
  `orden` int(1) NOT NULL DEFAULT '0',
  `id_cfdi` varchar(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `datosFiscales`
--

INSERT INTO `datosFiscales` (`idFiscales`, `id_usuario`, `id_direccion`, `id_regimen`, `rSocial`, `RFC`, `correo`, `estatus`, `orden`, `id_cfdi`) VALUES
(15, 1, 383, 612, 'DAN JONATHAN RASO RIOS', 'RARD7909214H6', 'dan@gmail.com', 1, 0, 'CP01'),
(16, 159, 389, 626, 'EXPERIENCIA DE IMPACTOS DIGITALES', 'EID150522K85', 'facturacion@impactosdigitales.com', 1, 0, 'G03'),
(17, 333, 401, 612, 'CHRISTIAN BALOSTRO SUAZO', 'BASC871027C96', 'facturacion@pcrescue.com.mx', 1, 0, 'G03');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `datos_colaborador`
--

CREATE TABLE `datos_colaborador` (
  `id_dato` int(11) NOT NULL,
  `id_empleado` int(11) NOT NULL,
  `titulo` varchar(100) DEFAULT NULL,
  `ine_url` varchar(255) DEFAULT NULL,
  `domicilio_url` varchar(255) DEFAULT NULL,
  `certificado_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `datos_colaborador`
--

INSERT INTO `datos_colaborador` (`id_dato`, `id_empleado`, `titulo`, `ine_url`, `domicilio_url`, `certificado_url`) VALUES
(1, 1, 'titulo_20240429091714.pdf', 'ine_20240429142556.pdf', NULL, NULL),
(2, 2, 'titulo_20240429142743.pdf', 'ine_20240429142556.pdf', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `datos_equipo`
--

CREATE TABLE `datos_equipo` (
  `id_equipo` int(11) NOT NULL,
  `id_orden` int(11) NOT NULL,
  `tipo_equipo` varchar(100) DEFAULT NULL,
  `marca` varchar(100) DEFAULT NULL,
  `modelo` varchar(100) DEFAULT NULL,
  `serie` varchar(100) DEFAULT NULL,
  `contrasena_equipo` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `datos_equipo`
--

INSERT INTO `datos_equipo` (`id_equipo`, `id_orden`, `tipo_equipo`, `marca`, `modelo`, `serie`, `contrasena_equipo`) VALUES
(36, 50, 'Laptop', 'HP', '15-da0072la', 'N/A', 'N/A'),
(37, 51, 'Laptop', 'ASUS', 'N/A', 'N/A', 'N/A'),
(38, 52, 'Laptop', 'ASUS 2', 'N/A', 'N/A', 'N/A'),
(39, 53, 'Laptop', 'Acer', 'N17W3', 'SF514', 'Totifo1952'),
(42, 56, 'Laptop', 'Acer', 'N20C5', 'D2081', 'Vero1234'),
(61, 90, 'Laptop', 'MAC Gris', 'A1989', 'C02YL2NRJHC8', 'N/A'),
(69, 100, 'Laptop', 'Acer', 'N20C5', 'D2081', 'Vero1234'),
(74, 105, 'Laptop', 'Lenovo roja', '80JUU', 'R90LMNV0', 'N/A'),
(76, 107, 'Laptop', 'LENOVO NEGRA', '80K4', 'MP10EHHN', 'jevaor00'),
(133, 209, 'Laptop', 'DELL GRIS', 'TTYFJ', 'CQ9MGC2', 'N/A'),
(604, 693, 'Camaras', 'N/A', 'N/A', 'N/A', 'N/A'),
(605, 694, 'computadora', 'DELL', 'DELL optiplex3050AIO series', '36103417958', 'Sin contraseña'),
(607, 698, 'Laptop', 'Dell', '15-la 000', 'xxdsa', 'non se acuerda'),
(608, 703, 'Laptop', 'LENOVO NEGRA', 'N/A', 'PF4837CO', 'N/A'),
(609, 704, 'Laptop', 'Jjajaj', 'Jajaja', NULL, 'Ubiquen'),
(610, 705, 'Laptop', 'Apple ', 'MacBookAir', NULL, '123'),
(611, 706, 'Laptop', '', '', NULL, ''),
(612, 707, 'Desktop', '', '', NULL, ''),
(613, 708, 'Laptop', 'Tu ', 'Tu', NULL, 'yuuu'),
(614, 709, 'All in One', 'Uuuu', 'Uuu', NULL, 'Soypl'),
(615, 710, 'Laptop', '', '', NULL, ''),
(616, 711, 'Desktop', '', '', NULL, ''),
(617, 712, 'Desktop', 'Dell', 'Na 69', NULL, 'Siyoyow'),
(618, 713, 'Desktop', '', '', NULL, ''),
(621, 718, 'Laptop', 'Macbook Por', 'A1286', 'W8013AF0AGW', '2676'),
(624, 721, 'Macbook', 'apple', 'A1707', 'C02VGAREHT05', 'Catalina6776'),
(664, 761, 'Desktop', 'Dell', '197kajda', NULL, '3030'),
(665, 762, 'Tablet', 'iPhone', '91883', NULL, NULL),
(666, 763, 'Monitor', 'ASUS', 'VP228H', 'J7LMTF076697', 'N/A'),
(667, 764, 'CPU', 'COOLER MASTER NEGRO', 'N/A', 'N/A', 'N/A'),
(677, 774, 'Laptop', 'Mac Book', 'N/A', 'N/A', 'N/A'),
(686, 783, 'Laptop', 'Mac Gris', 'A1286', 'W8013AF0AGW', 'N/A'),
(690, 787, 'Laptop', 'HP Gris', '14-CT2540LA', '5CG1429EJ4', '760915'),
(709, 806, 'CPU', 'TRUEBASIKS', '480W', 'N/A', 'N/A'),
(710, 807, 'CPU', 'TRUEBASIKS', '480W', 'N/A', 'N/A'),
(711, 808, 'CPU', 'TRUEBASIKS', '480W', 'N/A', 'N/A'),
(712, 809, 'CPU', 'TRUEBASIKS', '480W', 'N/A', 'N/A'),
(713, 810, 'CPU', 'TRUEBASIKS', '480W', 'N/A', 'N/A'),
(714, 811, 'CPU', 'TRUEBASIKS', '480W', 'N/A', 'N/A'),
(716, 813, 'Laptop', 'HP', '15-da0009la', 'CND84515QM', '16061978'),
(718, 815, 'Laptop', 'HP', '15-cw1012la', '5CD9457XJC', 'N/A'),
(719, 816, 'Laptop', 'lenovo', 'T480', 'N/A', 'N/A'),
(720, 817, 'Laptop', 'LENOVO GRIS', 'N/A', 'MP2KCFT0', 'N/A'),
(726, 823, 'Laptop', 'HP', '14-cd0009la', '8CG822CGL2', 'N/A'),
(727, 824, 'PC', 'OCELOT', 'N/A', 'N/A', 'N/A'),
(728, 825, 'Celular', 'Motorola', 'Moto Z Play', 'N/A', 'N/A'),
(731, 830, 'Tarjeta de video ', 'GEFORCE RTX 2080', 'N/A', 'N/A', 'N/A'),
(732, 831, 'Laptop', 'Toshiba', 'Satellite P875', '1D350395Q', 'N/A'),
(733, 832, 'laptop', 'Dell', 'Latitude 5490', '5NY5KR2', '230492'),
(734, 833, 'Laptop', 'Apple', 'Macbook Air', 'C1MPFEBYG940', '1'),
(735, 834, 'Laptop', 'IBM', 'Thinkpad', 'PF354CTP', 'Guanajuato2022'),
(736, 835, 'Dispositivo electrónico', 'iPhone', 'Xs', NULL, 'Soydan '),
(737, 838, 'Laptop', 'DELL GRIS', 'Latitude 5420', '24010415', 'Reca123'),
(738, 839, 'Laptop', 'DELL NEGRA', 'Latitude 5400', '4595017359', 'N/A'),
(739, 840, 'Laptop', 'DELL NEGRA', 'Latitude 5400', '32998834983', 'N/A'),
(742, 843, 'Laptop', 'DELL AZUL', 'Inspiron 153511', 'N/A', 'N/A'),
(743, 844, 'DISCO DURO ', 'adata', 'HD710P-2T', '1M0620694578', 'N/A'),
(744, 845, 'Laptop', 'ASUS VIVOBOOK Negra', 'K3605V', 'N/A', 'N/A'),
(745, 846, 'Laptop', 'MICROSOFT NEGRA', 'N/A', 'N/A', 'N/A'),
(746, 847, 'CPU', 'mool', 'N/A', '2003530704802655', 'N/A'),
(749, 850, 'Laptop', 'DELL GRIS', 'Inspiron P58F', 'P58F001', '2024'),
(750, 851, 'Laptop', 'HP Azul', 'RTL8188EE', 'RCPRERT12-0G47', 'N/A'),
(756, 857, 'Mini PC', 'LENOVO', 'M73', 'AM18092020', 'N/A'),
(757, 858, 'Laptop', 'MAC Gris', 'A1708', 'C02VTCKKHV22', '298817'),
(758, 859, 'Laptop', 'Hyundai', 'htv15ca01gy', 'P072315CA10RGO429', '2024'),
(768, 869, 'Laptop', 'ASUS negra', 'M3401Q', 'N2N0CX065017070', 'N/A'),
(775, 876, 'Laptop', 'ASUS', 'Vivobook K3400P', 'MAN0CX07X9944IF', 'N/A'),
(776, 877, 'Laptop', 'ASUS', 'Vivobook K3400P', 'MAN0CX07X9944IF', 'N/A'),
(777, 878, 'Laptop', 'DELL N egra', 'G5', 'P89F003', 'N/A'),
(778, 879, 'Laptop', 'DELL N egra', 'G5', 'P89F003', 'N/A'),
(779, 880, 'Laptop', 'LENOVO GRIS', 'N/A', 'MP2KR2JB', '895623'),
(780, 881, 'Laptop', 'Dell gris', 'inspirion 3505', '1X60V', '895623'),
(781, 882, 'Laptop', 'LENOVO GRIS', '81MV', 'PF1S0TXM', 'N/A'),
(782, 883, 'Laptop', 'HP Gris', '15-DW1056LA', 'CND1384Y5H', 'N/A'),
(783, 884, 'Laptop', 'HP Gris', '15-DW1056LA', 'CND1384Y5H', 'N/A'),
(784, 885, 'Laptop', 'HP Gris', '15-dw005la', 'CND91745R5', 'N/A'),
(785, 886, 'Laptop', 'HP Gris', '15-dw005la', 'CND91745R5', 'N/A'),
(792, 893, 'CPU', 'DEL Precision', '1700', 'N/A', 'N/A'),
(793, 894, 'Laptop', 'Acer', 'Aspire E 15 Start', 'CBF6600', 'N/A'),
(794, 895, 'Laptop', 'Acer', 'Aspire E 15 Start', 'CBF6600', 'N/A'),
(795, 896, 'Monitor', 'DELL', '3DZRFZ1', 'N/A', 'N/A'),
(796, 897, 'Monitor', 'DELL', '3DZRFZ1', 'N/A', 'N/A'),
(797, 898, 'PC BLANCA', 'N/A', 'N/A', 'N/A', 'JerryPC3112'),
(798, 899, 'PC BLANCA', 'N/A', 'N/A', 'N/A', 'JerryPC3112'),
(799, 900, 'Monitor', 'MAC', 'N/A', 'N/A', 'N/A'),
(800, 901, 'CPU', 'TRUEBASIX', 'N/A', 'N/A', 'N/A'),
(802, 903, 'Monitor', 'DELL NEGRA', '7450 A10', 'GC67KH2', 'N/A'),
(803, 904, 'Monitor', 'DELL NEGRA', '7450 A10', 'GC67KH2', 'N/A'),
(804, 905, 'Laptop', 'MAC blanca', '2019', 'N/A ', 'N/A'),
(805, 906, 'Laptop', 'MAC blanca', '2019', 'N/A ', 'N/A'),
(806, 907, 'Laptop', 'MAC blanca', '2019', 'N/A', 'N/A'),
(807, 908, 'Laptop', 'HP', '15-cw0071a', 'N/A', '260980'),
(808, 909, 'Laptop', 'HP', '15-cw0071a', 'N/A', '260980'),
(810, 911, 'Laptop', 'HP ', 'N/A', 'N/A', 'N/A'),
(811, 912, 'Laptop', 'HP ', 'N/A', 'N/A', 'N/A'),
(812, 913, 'Laptop', 'hawei ', 'N/A', 'N/A', 'N/A'),
(813, 914, 'Laptop', 'hawei ', 'N/A', 'N/A', 'N/A'),
(814, 915, 'Laptop', 'MAC negra', 'A3112', 'K0P6PF42VF', '1976'),
(815, 916, 'Laptop', 'MAC negra', 'A3112', 'K0P6PF42VF', '1976'),
(816, 917, 'PC', 'Blanca', 'N/A', 'N/A', 'N/A'),
(817, 918, 'CPU', 'DELL', 'D17D', 'D17S003', '1806'),
(818, 919, 'Laptop', 'hp', 'RTL8723DE', 'HP PAVILON X360', '2022'),
(824, 925, 'Laptop', 'SONY', 'VGN NR320FH', 'SSS', 'N/A'),
(825, 926, 'Laptop', 'SONY', 'VGN NR320FH', 'SSS', 'N/A'),
(826, 927, 'Smartphone', NULL, NULL, NULL, NULL),
(827, 928, 'Laptop', NULL, NULL, NULL, NULL),
(828, 929, 'Laptop', 'HP Gris', '245 G9', '5CG3521XFG', 'N/A'),
(829, 930, 'Laptop', 'HP Gris', '245 G9', '5CG3521XFG', 'N/A'),
(830, 931, 'Laptop', 'LENOVO Negra', 'Thinkpad', 'PF-2B92D8', '2066'),
(831, 932, 'CPU', 'BIOS STAR', 'N/A', 'N/A', 'N/A'),
(832, 933, 'Laptop', 'HP', '15-da1096la', 'CND02861C3', 'N/A'),
(833, 934, 'PC', 'N/A', 'N/A', 'N/A', 'N/A'),
(834, 935, 'PC', 'N/A', 'N/A', 'N/A', 'N/A'),
(835, 936, 'Laptop', 'DELL INSPIRON AZUL', '3515', 'N/A', 'Zemelman10'),
(836, 937, 'Memoria USB', 'Kingston', '64GB', 'N/A', 'N/A'),
(837, 938, 'Memoria USB', 'Kingston', '64GB', 'N/A', 'N/A'),
(838, 939, 'Laptop', 'ASUS VIVOBOOK', 'E1404G', 'S2N0CV08J47609A', 'N/A'),
(839, 940, 'Laptop', 'ASUS VIVOBOOK', 'E1404G', 'S2N0CV08J47609A', 'N/A'),
(840, 941, 'Laptop', 'HP', 'RTL8723DER', 'CNDO207ZRS', 'N/A'),
(841, 942, 'Laptop', 'HP', 'RTL8723DER', 'CNDO207ZRS', 'N/A'),
(842, 943, 'Laptop', 'Dell', 'P39F', 'N/A', 'JPA70125'),
(843, 944, 'Laptop', 'HP', 'HP ProBook 640 G2', '5CG62267Z2', '1312'),
(844, 945, 'Laptop', 'HP', 'HP ProBook 640 G2', '5CG62267Z2', '1312'),
(845, 946, 'Laptop', 'LENOVO NEGRA Y AZUL', 'N/A', 'R90LNP1B', '1109'),
(846, 950, 'Laptop', 'LENOVO LOOQ', 'LOQ16APH8', 'YFCN', 'N/A'),
(847, 951, 'Laptop', 'HP', '15-dy1002la', '5cd0454g81', 'N/A'),
(848, 952, 'Laptop', 'HP', '15-dy1002la', '5cd0454g81', 'N/A'),
(849, 953, 'Laptop', 'ASUS Negra', 'K55A', 'C9NDAD148872361', 'N/A'),
(850, 954, 'Laptop', 'ASUS Negra', 'K55A', 'C9NDAD148872361', 'N/A'),
(851, 955, 'Laptop', 'Lenovo ThinkPad', 'E14', 'PF-538RFS', '136018'),
(852, 956, 'Laptop', 'Lenovo ThinkPad', 'E14', 'PF-538RFS', '136018'),
(853, 957, 'Laptop', 'lenovo', 'N/A', 'N/A', '8560'),
(854, 958, 'Laptop', 'lenovo', 'N/A', 'N/A', '8560'),
(855, 959, 'CPU', 'LG', 'Corsair', '004824039710', 'N/A'),
(856, 960, 'CPU', 'LG', 'Corsair', '004824039710', 'N/A'),
(857, 961, 'Laptop', 'HP', '15-da1096la', 'CND0207ZRS', 'N/A'),
(858, 962, 'Laptop', 'acer', 'ZQY', 'NXMBGAL004190S9A47600', 'pako'),
(859, 963, 'Laptop', 'acer', 'ZQY', 'NXMBGAL004190S9A47600', 'pako'),
(860, 964, 'Laptop', 'Acer gris', 'ZQY', 'NXMBGAL0044190D9A47600', 'pako'),
(861, 965, 'Laptop', 'Acer gris', 'ZQY', 'NXMBGAL0044190D9A47600', 'pako'),
(862, 966, 'Laptop', 'DELL Negra', 'P72G', '4CTOGH2', 'N/A'),
(863, 967, 'Laptop', 'DELL Negra', 'P72G', '4CTOGH2', 'N/A'),
(864, 968, 'Laptop', 'MSI', 'MS-17F2', 'N/A', '2401'),
(865, 969, 'Laptop', 'Toshiba', 'Dektop-EH300L1', '9F027598P', 'strappy.'),
(866, 970, 'Laptop', 'HP Negra', '15-dv0005la', 'CND94754L7', '101099'),
(867, 971, 'Laptop', 'Lenovo', 'Gris', 'N/A', 'Madi'),
(868, 972, 'Laptop', 'Dell', 'N/A', 'N/A', 'no aplicaa'),
(869, 973, 'Laptop', 'Dell', 'N/A', 'N/A', 'no aplicaa'),
(870, 974, 'Laptop', 'LENOVO', 'IDEAPAD S340', '81N003KLM', '79631'),
(871, 975, 'Celular', 'MOTOROLA ', 'MOTOROLA NEO 40', 'N/A', 'NO TIENE '),
(872, 976, 'Laptop', 'Lenovo', 'IDEAPAD 330S-14IKB', 'H596SNS-MPE596N', 'manuel102030'),
(873, 977, 'Laptop', 'Lenovo', 'IDEAPAD 330S-14IKB', 'H596SNS-MPE596N', 'manuel102030'),
(874, 978, 'Laptop', 'Lenovo', 'IDEAPAD 330S-14IKB', 'H596SNS-MPE596N', 'manuel102030'),
(875, 979, 'Laptop', 'DELL NEGRA', 'N/A', 'N/A', '101183'),
(876, 980, 'Laptop', 'hp victus', 'N/A', 'N/A', '0303'),
(877, 981, 'Laptop', 'Apple', 'N/A', 'N/A', 'N/A'),
(878, 982, 'Laptop', 'Apple', 'N/A', 'N/A', 'N/A'),
(879, 983, 'Laptop', 'HP', 'N/A', 'N/A', 'N/A'),
(880, 984, 'Laptop', 'HP', 'N/A', 'N/A', 'N/A'),
(881, 985, 'Laptop', 'Dell', 'N/A', 'N/A', 'N/A'),
(882, 986, 'CPU', 'asus ', 'N/A', 'N/A', 'N/A'),
(883, 987, 'CPU', 'asus ', 'N/A', 'N/A', 'N/A'),
(884, 988, 'Laptop', 'lenovo morada', 'N/A', 'N/A', '1845'),
(885, 989, 'Laptop', 'lenovo morada', 'N/A', 'N/A', '1845'),
(886, 990, 'PC', 'Armada', 'Gammer', '12345', 'N/A'),
(887, 991, 'Laptop', 'LENOVO', 'L460', 'NA', 'Kumti095'),
(888, 992, 'Laptop', 'Apple', '2019', 'N/A', 'Besavio#182'),
(889, 993, 'Laptop', 'Apple', '2019', 'N/A', 'Besavio#182'),
(890, 994, 'Laptop', 'Dell', 'negra', 'N/A', 'N/A'),
(891, 995, 'Laptop rosa', 'Apple', 'N/A', 'N/A', 'locatotal123'),
(892, 996, 'Laptop', 'hp', '15-dv1002la', '0197NTY', '211276'),
(893, 997, 'Laptop', 'HP', 'N/A', 'N/A', '050518'),
(894, 998, 'Laptop', 'HP', 'N/A', 'N/A', '050518'),
(895, 999, 'Laptop', 'HP', 'N/A', 'N/A', '050518'),
(896, 1000, 'CPU', 'N/A', 'N/A', 'N/A', 'N/A'),
(897, 1001, 'Laptop', 'N/A', 'N/A', 'N/A', 'N/A'),
(898, 1002, 'Laptop', 'DELL', 'N/A', 'N/A', 'Calderon74 PIN 4556'),
(899, 1003, 'Laptop', 'HP', 'N/A', 'N/A', 'N/A'),
(900, 1004, 'Laptop', 'HP', 'N/A', 'N/A', 'N/A'),
(901, 1005, 'Laptop', 'DELL', '7720', 'N/A', '1517'),
(902, 1006, 'Laptop', 'DELL', '7720', 'N/A', '1517'),
(903, 1007, 'Videovigilancia', NULL, NULL, NULL, NULL),
(904, 1011, 'PC', 'dell', 'N/A', 'N/A', 'N/A'),
(905, 1012, 'Laptop', 'ASUS', 'GL503V', 'N/A', 'N/A'),
(906, 1013, 'Laptop', 'ASUS', 'GL503', 'N/A', 'N/A'),
(907, 1014, 'Laptop', 'thinkpad', 'N/A', 'N/A', 'N/A'),
(908, 1015, 'Laptop', 'thinkpad', 'N/A', 'N/A', 'N/A'),
(909, 1016, 'Laptop', 'LENOVO', 'N/A', 'N/A', 'N/A'),
(910, 1017, 'Laptop', 'LENOVO', 'IdeaPad 5 15ITL05', 'N/A', 'N/A'),
(911, 1018, 'Laptop', 'Acer', 'N/A', 'N/A', 'N/A'),
(912, 1019, 'Laptop', 'Apple', 'N/A', 'N/A', '00354599'),
(913, 1020, 'Laptop', 'Apple', 'N/A', 'N/A', '00354599'),
(914, 1021, 'Laptop', 'Apple', 'N/A', 'N/A', '00354599'),
(915, 1022, 'CPU', 'LENOVO NEGRA', 'N/A', 'N/A', 'N/A'),
(916, 1023, 'CPU', 'LENOVO NEGRA', 'N/A', 'N/A', 'N/A'),
(917, 1024, 'CPU', 'LENOVO NEGRA', 'N/A', 'N/A', 'N/A'),
(918, 1025, 'Laptop', 'HP', '2019', 'D2081', 'N/A'),
(919, 1026, 'Laptop', NULL, NULL, NULL, NULL),
(920, 1027, 'Celular', 'Iphone ', 'XS MAX ', 'N/A', '2404'),
(921, 1028, 'Celular', 'Iphone ', 'XS MAX ', 'N/A', '2404'),
(922, 1029, 'Laptop', 'HP', 'N/A', 'N/A', '1207'),
(923, 1030, 'Laptop', 'HP', 'N/A', 'N/A', '1207'),
(924, 1031, 'Laptop', 'Acer', 'predator', 'N/A', 'N/A'),
(925, 1032, 'Laptop', 'HP Negra', 'N/A', 'N/A', 'N/A'),
(926, 1033, 'Laptop', 'HP Negra', 'N/A', 'N/A', 'N/A'),
(927, 1034, 'Laptop', 'HP Negra', 'N/A', 'N/A', 'N/A'),
(928, 1035, 'Laptop', 'HP Negra', 'N/A', 'N/A', 'N/A'),
(929, 1036, 'Laptop', 'HP Negra', 'N/A', 'N/A', 'N/A'),
(930, 1037, 'laptop', 'HP Negra', 'omen 16', 'N/A', '1512'),
(931, 1038, 'laptop', 'HP Negra', 'omen 16', 'N/A', '1512'),
(932, 1039, 'laptop', 'LENOVO NEGRA', 'N/A', 'N/A', 'N/A'),
(933, 1040, 'laptop', 'LENOVO NEGRA', 'N/A', 'N/A', 'N/A'),
(934, 1041, 'laptop', 'HP', 'N/A', 'N/A', 'N/A'),
(935, 1042, 'laptop', 'HP', 'omen15-tc03na', 'N/A', '1088'),
(936, 1043, 'laptop', 'DELL NEGRA', 'N/A', 'N/A', 'N/A'),
(937, 1044, 'laptop', 'DELL NEGRA', 'N/A', 'N/A', 'N/A'),
(938, 1045, 'PC', 'HP', 'All-in-One 22-dd0520la', '520LA', 'N/A'),
(939, 1046, 'PC', 'HP', 'All-in-One 22-dd0520la', '520LA', 'N/A'),
(940, 1047, 'PC', 'HP', 'All-in-One 22-dd0520la', '520LA', 'N/A'),
(941, 1048, 'PC', 'HP', 'All-in-One 22-dd0520la', '520LA', 'N/A'),
(942, 1049, 'PC', 'HP', 'All-in-One 22-dd0520la', '520LA', 'N/A'),
(943, 1050, 'PC', 'HP', 'All-in-One 22-dd0520la', '520LA', 'N/A'),
(944, 1051, 'PC', 'HP', 'All-in-One 22-dd0520la', '520LA', 'N/A'),
(945, 1052, 'PC', 'HP', '24-f014la', '8CC8310SCY', 'Se formatea'),
(946, 1053, 'PC', 'HP', '24-f014la', '8CC8310SCY', 'Se formatea'),
(947, 1061, 'laptop', 'DELL', 'P6GF', 'N/A', 'N/A'),
(948, 1062, 'laptop', 'DELL', 'P6GF', 'N/A', 'N/A'),
(949, 1067, 'Laptop', 'ASUS', 'X543MA', 'GQ635T', 'N/A'),
(950, 1068, 'Laptop', 'ASUS', 'X543MA', 'GQ635T', 'N/A'),
(951, 1071, 'laptop', 'HP Negra', 'PAVILION', '584041-001', '7811221s2'),
(952, 1072, 'laptop', 'HP Negra', 'PAVILION', '584041-001', '7811221s2'),
(953, 1073, 'laptop', 'LENOVO', 'mp29ewyk', 'N/A', 'Pancha'),
(954, 1074, 'Laptop ', 'xpg', 'kc57', 'N/A', '543698'),
(955, 1075, 'Laptop ', 'xpg', 'kc57', 'N/A', '543698'),
(956, 1084, 'PC', 'gateway', 'GWNR71517-BK', 'N/A', 'N/A'),
(957, 1085, 'PC', 'gateway', 'GWNR71517-BK', 'N/A', 'N/A'),
(958, 1086, 'Laptop ', 'HP', 'N/A', 'N/A', 'N/A'),
(959, 1087, 'Laptop ', 'Apple', 'A2338', 'N/A', '2487'),
(960, 1088, 'Laptop ', 'LENOVO GRIS', 'N/A', 'N/A', 'no aplicaa'),
(961, 1089, 'Laptop ', 'DELL NEGRA', 'P06F', 'N/A', 'no aplicaa'),
(962, 1090, 'Laptop ', 'DELL NEGRA', 'P06F', 'N/A', 'no aplicaa'),
(963, 1091, 'Laptop ', 'LENOVO', 'N/A', 'N/A', '6619'),
(964, 1092, 'Laptop ', 'LENOVO', 'N/A', 'N/A', '6619'),
(965, 1093, 'Laptop ', 'HP', '15eg0505la', 'GZ8C', '270105'),
(966, 1094, 'Laptop ', 'HP', '15eg0505la', 'GZ8C', '270105'),
(967, 1095, 'PC', 'HP', 'TPC-PO70', 'N/A', 'no aplicaa'),
(968, 1096, 'PC', 'HP', 'TPC-PO70', 'N/A', 'no aplicaa'),
(969, 1097, 'CPU', 'Acer', 'X2630G', 'N/A', 'no aplicaa'),
(970, 1105, 'Laptop ', 'gateway', 'N/A', 'N/A', 'no aplicaa'),
(971, 1106, 'Laptop ', 'gateway', 'N/A', 'N/A', 'no aplicaa'),
(972, 1107, 'Laptop ', 'LENOVO', '82C2', 'N/A', 'no aplicaa'),
(973, 1108, 'Laptop ', 'DELL NEGRA', 'Inspiron 153511', '36488388206', 'no aplicaa'),
(974, 1109, 'Laptop ', 'DELL NEGRA', 'Inspiron 153511', '36488388206', 'no aplicaa'),
(975, 1110, 'CPU', 'BLUE CODE', 'N/A', 'N/A', 'no aplicaa'),
(976, 1111, 'CPU', 'BLUE CODE', 'N/A', 'N/A', 'no aplicaa'),
(977, 1112, 'CPU', 'BLUE CODE', 'N/A', 'N/A', 'no aplicaa'),
(978, 1113, 'PC', 'HP blanca ', 'N/A', 'N/A', 'no aplicaa'),
(979, 1114, 'PC', 'HP blanca ', 'N/A', 'N/A', 'no aplicaa'),
(980, 1115, 'PC', 'HP blanca ', 'N/A', 'N/A', 'no aplicaa'),
(981, 1116, 'PC', 'HP blanca ', 'N/A', 'N/A', 'no aplicaa'),
(982, 1117, 'CPU', 'ASUS negra', 'N/A', 'N/A', 'no aplicaa'),
(983, 1118, 'CPU', 'ASUS negra', 'N/A', 'N/A', 'no aplicaa'),
(984, 1119, 'CPU', 'ASUS negra', 'N/A', 'N/A', 'no aplicaa'),
(985, 1120, 'Laptop ', 'HP Omen ', 'N/A', 'N/A', 'no aplicaa'),
(986, 1121, 'Laptop ', 'HP Omen ', 'N/A', 'N/A', 'no aplicaa'),
(987, 1122, 'Laptop ', 'HP Omen ', 'N/A', 'N/A', 'no aplicaa'),
(988, 1123, 'Laptop ', 'LENOVO GRIS', 'N/A', 'N/A', 'no aplicaa'),
(989, 1124, 'Laptop ', 'LENOVO GRIS', 'N/A', 'N/A', 'no aplicaa'),
(990, 1125, 'CPU', 'BLUE CODE', 'N/A', 'N/A', 'no aplicaa'),
(991, 1126, 'CPU', 'BLUE CODE', 'N/A', 'N/A', 'no aplicaa'),
(992, 1127, 'CPU', 'BLUE CODE', 'N/A', 'N/A', 'no aplicaa'),
(993, 1128, 'CPU', 'BLUE CODE', 'N/A', 'N/A', 'no aplicaa'),
(994, 1129, 'Laptop ', 'HUAWEI AZUL ', 'MACHC-WAE9LP', 'N/A', '8335'),
(995, 1130, 'Laptop ', 'HUAWEI AZUL ', 'MACHC-WAE9LP', 'N/A', '8335'),
(996, 1131, 'Laptop ', 'HUAWEI AZUL ', 'MACHC-WAE9LP', 'N/A', '8335'),
(997, 1132, 'Laptop ', 'HUAWEI AZUL ', 'MACHC-WAE9LP', 'N/A', '8335'),
(998, 1133, 'Laptop ', 'DELL NEGRA', '3520', 'xxxx', 'no aplica'),
(999, 1134, 'Laptop ', 'DELL NEGRA', '3520', 'xxxx', 'no aplica'),
(1000, 1135, 'Laptop ', 'DELL NEGRA', 'Latitude 3520', 'xxxx', 'no aplica'),
(1001, 1136, 'Laptop ', 'LENOVO', 'V330-14IKB', 'XXXX', 'no aplica'),
(1002, 1137, 'Laptop ', 'ASUS', 'CX3402CB', 'S3NXCV12T82113F', 'no aplica'),
(1003, 1138, 'Laptop ', 'ASUS', 'CX3402CB', 'S3NXCV12T82113F', 'no aplica'),
(1004, 1139, 'Laptop ', 'ASUS', 'CX3402CB', 'S3NXCV12T82113F', 'no aplicaa'),
(1005, 1140, 'Laptop ', 'ASUS', 'CX3402CB', 'S3NXCV12T82113F', 'no aplicaa'),
(1006, 1141, 'Laptop ', 'LENOVO', 'Thinkpad', 'PF2Z12YB', 'no aplicaa'),
(1007, 1142, 'Laptop ', 'LENOVO', 'Thinkpad', 'PF2Z12YB', 'no aplicaa'),
(1008, 1143, 'Laptop ', 'ASUS ', 'street', 'N/A', '1384'),
(1009, 1144, 'Laptop ', 'ASUS ', 'street', 'N/A', '1384'),
(1010, 1145, 'Laptop ', 'Dell', '15 3000', 'xxx', '140214'),
(1011, 1146, 'Laptop ', 'LENOVO', 'N/A', 'N/A', 'no aplicaa'),
(1012, 1147, 'Laptop ', 'LENOVO', 'N/A', 'N/A', 'no aplicaa'),
(1013, 1148, 'Laptop ', 'LENOVO', 'N/A', 'N/A', 'no aplicaa'),
(1014, 1149, 'lap top ', 'Asus ', 'NA ', 'NA ', 'NINGUNA '),
(1015, 1150, 'lap top ', 'Asus ', 'NA ', 'NA ', 'NINGUNA '),
(1016, 1151, 'Laptop', 'Dell', 'Inspiron 3520', 'wxyz', 'Barajas01#'),
(1017, 1152, 'Laptop', 'Dell', 'Inspiron 3520', 'wxyz', 'Barajas01#'),
(1018, 1153, 'Laptop ', 'gateway', 'GWTN156-4PR', '1D030565', 'no aplica'),
(1019, 1154, 'Laptop ', 'gateway', 'GWTN156-4PR', '1D030565', 'no aplica'),
(1020, 1155, 'Laptop ', 'LENOVO GRIS', 'N/A', 'N/A', 'no aplicaa'),
(1021, 1156, 'Laptop ', 'Apple', 'Macbook Air', '13', 'locatotal123'),
(1022, 1157, 'Laptop ', 'Apple', 'Macbook Air', '13', 'locatotal123'),
(1023, 1158, 'Tableta', 'Apple', 'Ipad Air', 'xxxx', '111002'),
(1024, 1159, 'Laptop ', 'Acer', 'nitro', 'cdd', 'Laptopfix01'),
(1025, 1160, 'Laptop', 'Dell', 'P66F', 'DDD', 'Laptopfix01'),
(1026, 1161, 'CPU', 'DELL NEGRA', 'N/A', 'N/A', 'no aplicaa'),
(1027, 1162, 'CPU', 'DELL NEGRA', 'N/A', 'N/A', 'no aplicaa'),
(1028, 1163, 'CPU', 'DELL NEGRA', 'N/A', 'N/A', 'no aplicaa'),
(1029, 1164, 'Laptop', 'Toshiba BLANCA ', 'N/A', 'N/A', '5645'),
(1030, 1165, 'Laptop', 'Toshiba BLANCA ', 'N/A', 'N/A', '5645'),
(1031, 1166, 'Laptop', 'ASUS', 'N/A', 'N/A', '0921'),
(1032, 1167, 'Laptop', 'ASUS', 'N/A', 'N/A', '0921'),
(1033, 1168, 'Laptop', 'LENOVO negra ', 'N/A', 'N/A', '19712001'),
(1034, 1169, 'Laptop', 'LENOVO negra ', 'N/A', 'N/A', '19712001'),
(1035, 1170, 'Laptop', 'LENOVO negra ', 'N/A', 'N/A', '19712001'),
(1036, 1171, 'computador ', 'HP blanca ', 'N/A', 'N/A', 'no aplicaa'),
(1037, 1172, 'computador ', 'HP blanca ', 'N/A', 'N/A', 'no aplicaa'),
(1038, 1173, 'computador ', 'HP blanca ', 'N/A', 'N/A', 'no aplicaa'),
(1039, 1177, 'Laptop', 'ASUS', 'Zembook ', 'N/A', '205876'),
(1040, 1178, 'Laptop', 'ASUS', 'Zembook ', 'N/A', '205876'),
(1041, 1179, 'computador ', 'LENOVO', 'N/A', 'N/A', 'no aplicaa'),
(1042, 1180, 'computador ', 'LENOVO', 'N/A', 'N/A', 'no aplicaa'),
(1043, 1181, 'Laptop', 'DELL NEGRA', 'N/A', 'N/A', 'no aplicaa'),
(1044, 1182, 'Laptop', 'DELL NEGRA', 'N/A', 'N/A', 'no aplicaa'),
(1045, 1183, 'CPU', 'DELL NEGRA', 'N/A', 'N/A', 'no aplicaa'),
(1046, 1184, 'CPU', 'DELL NEGRA', 'N/A', 'N/A', 'no aplicaa'),
(1047, 1185, 'Laptop', 'ASUS', 'N/A', 'N/A', 'no aplica'),
(1048, 1186, 'Laptop', 'Dell', 'G15 5520', 'No visible ', 'Estefania01'),
(1049, 1187, 'Laptop', 'Dell', 'G15 5520', 'No visible ', 'Estefania01'),
(1050, 1188, 'Laptop', 'Dell', 'G5 5510', 'No visible ', 'Estefania01'),
(1051, 1189, 'Laptop', 'Dell', 'G5 5510', 'No visible ', 'Estefania01'),
(1052, 1190, 'Laptop', 'Apple', 'A3240', 'FDJ4476NQQ', 'no aplicaa'),
(1053, 1191, 'Laptop', 'Apple', 'A3240', 'CMY95362J2', 'no aplicaa'),
(1054, 1195, 'Laptop', 'Honor', 'Huawei', 'QWERQW123', '988723'),
(1055, 1196, 'Laptop', 'Asus', 'F515E', '781218', '8524'),
(1056, 1197, 'Laptop', 'DELL', 'Dell 15 ', 'N/A', 'no aplicaa'),
(1057, 1198, 'Laptop', 'DELL ', 'Dell 15 ', 'N/A', 'no aplicaa'),
(1058, 1199, 'Laptop', 'Acer', 'nitro 5', 'N/A', 'no aplicaa'),
(1059, 1200, 'Mac Book Pro', 'Apple', 'Mac Book Pro ', 'C02D911GML7J', 'Jonathan44'),
(1060, 1201, 'Mac Book Pro', 'Apple', 'Mac Book Pro ', 'C02D911GML7J', 'Jonathan44'),
(1061, 1202, 'Laptop', 'HP', '14-BA001LA', '8CG71929WOP', 'no aplicaa'),
(1062, 1203, 'Laptop', 'HP Negra', '15-DC0003LA', '5CD9094RTQ', 'no aplicaa'),
(1063, 1204, 'Laptop', 'HP Negra', '15-DC0003LA', '5CD9094RTQ', 'no aplicaa'),
(1064, 1205, 'LAPTOP', 'HYUNDAI', 'HT14CBI581SG', 'NINGUNO', 'NINGUNA'),
(1065, 1206, 'Laptop', 'MAC Gris', 'N/A', 'N/A', 'no aplicaa'),
(1066, 1207, 'Laptop', 'MAC Gris', 'N/A', 'N/A', 'no aplicaa'),
(1067, 1208, 'Laptop', 'LENOVO', '81w', 'MP1Y75R1', 'no aplicaa'),
(1068, 1209, 'Laptop', 'HP', 'Ninguna', 'Ninguno', 'no aplicaa'),
(1069, 1210, 'Laptop', 'HP', 'Ninguna', 'Ninguno', 'no aplicaa'),
(1070, 1211, 'Laptop', 'HP', 'N/A', 'N/A', 'no aplicaa'),
(1071, 1212, 'Laptop', 'Acer', 'N20C1', 'NHQEKAL00414812EDC3400', 'No especificada'),
(1072, 1213, 'Laptop', 'Acer', 'N20C1', 'NHQEKAL00414812EDC3400', 'No especificada'),
(1073, 1214, 'computador ', 'HP', 'N/A', '8CCB150DVB', 'no aplicaa'),
(1074, 1215, 'computador ', 'HP', 'N/A', '8CCB150DVB', 'no aplicaa'),
(1075, 1216, 'Laptop', 'DELL ', 'Inspiron', 'N/A', 'Tintin628'),
(1076, 1217, 'Laptop', 'DELL ', 'Inspiron', 'N/A', 'Tintin628'),
(1077, 1218, 'Laptop', 'aser', 'nitro ', 'v5', '33827'),
(1078, 1219, 'Laptop', 'HP', 'N/A', 'N/A', 'no aplicaa'),
(1079, 1220, 'Laptop', 'HP', 'N/A', 'N/A', 'no aplicaa'),
(1080, 1221, 'Laptop', 'Acer', 'Predator', '603400', 'no aplica'),
(1081, 1222, 'Laptop', 'Acer', 'Predator', '603400', 'no aplica'),
(1082, 1223, 'computadora pc', 'HP', 'olin one ', 'N/A', 'no aplicaa'),
(1083, 1224, 'computadora pc', 'HP', 'olin one ', 'N/A', 'no aplicaa'),
(1084, 1225, 'Memoria', 'ADATA', 'N/A', 'N/A', 'no aplicaa'),
(1085, 1226, 'Macbook', 'Apple', 'N/A', 'N/A', '3933'),
(1086, 1227, 'Laptop', 'ASUS', 'TP203N ', 'N/A', 'no aplicaa'),
(1087, 1228, 'Laptop', 'LAPTOP', 'LT1505', 'N/A', '123456'),
(1088, 1229, 'Laptop', 'LAPTOP', 'LT1505', 'N/A', '123456'),
(1089, 1230, 'Laptop', 'LAPTOP', 'LT1505', 'N/A', '1324'),
(1090, 1231, 'Laptop', 'ASUS', 'K513E', 'MCN0CV205617518', '0713'),
(1091, 1232, 'Laptop', 'ASUS', 'K513E', 'MCN0CV205617518', '0713'),
(1092, 1233, 'impresora ', 'HP', 'laser por ', 'M102W', 'no aplicaa'),
(1093, 1234, 'Laptop', 'HP', 'pavilioum ', 'N/A', 'no aplicaa'),
(1094, 1235, 'Laptop', 'DELL GRIS', 'mgfr2025', '32817090', 'no aplicaa'),
(1095, 1236, 'Laptop', 'DELL GRIS', 'mgfr2025', '32817090', 'no aplicaa'),
(1096, 1237, 'Laptop', 'LENOVO', 'N/A', 'N/A', 'no aplicaa'),
(1097, 1238, 'Laptop', 'HP gris ', 'N/A', 'N/A', 'no aplicaa'),
(1098, 1239, 'computadora', 'HP', 'HP 250 G3 AIO Business PC ', '8CC74504L1', 'no aplicaa'),
(1099, 1240, 'Laptop', 'HUAWEI', 'Nbl-WAP9R', '2019AP8010', 'no aplicaa'),
(1100, 1241, 'Laptop', 'HUAWEI', 'Nbl-WAP9R', '2019AP8010', 'no aplicaa'),
(1101, 1242, 'Laptop', 'hawei ', 'Nbl-WAP9R', '2019AP8010', 'no aplicaa'),
(1102, 1243, 'Laptop', 'Dell', '15 5584', 'xxx', 'no aplica'),
(1103, 1244, 'Laptop', 'HP Gris', '15-eg25051a', '5CD4084MP3', 'no aplicaa'),
(1104, 1245, 'Laptop', 'HP Gris', '15-eg25051a', '5CD4084MP3', 'no aplicaa'),
(1105, 1246, 'Laptop', 'LENOVO', 'Thinkpad', 'N/A', 'tim081017mt7'),
(1106, 1247, 'Ipad', 'Apple', 'N/A', 'N/A', 'no aplicaa'),
(1107, 1248, 'Laptop', 'DELL', 'Inspiron 15 3520 P112F', 'P112F007', '2025'),
(1108, 1249, 'Laptop', 'DELL', 'Inspiron 15 3520 P112F', 'P112F007', '2025'),
(1109, 1250, 'Laptop', 'HP victus', 'RTL8852BE', '1H85292NYF', '1998'),
(1110, 1251, 'Laptop', 'HP victus', 'RTL8852BE', '1H85292NYF', '1998'),
(1111, 1252, 'Laptop', 'HP', 'RTL8723BE', 'N/A', 'no aplicaa'),
(1112, 1253, 'Laptop', 'HP', 'RTL8723BE', 'N/A', 'no aplicaa'),
(1113, 1254, 'Laptop', 'LENOVO', 'N/A', 'N/A', 'no aplicaa');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_venta`
--

CREATE TABLE `detalle_venta` (
  `id_detalle` int(11) NOT NULL,
  `id_venta` int(11) NOT NULL,
  `id_orden` int(11) NOT NULL,
  `id_servicio` int(11) NOT NULL,
  `falla` varchar(100) DEFAULT NULL,
  `observaciones` varchar(100) DEFAULT NULL,
  `fecha_inicio` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_fin` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `costo` decimal(10,2) DEFAULT NULL,
  `id_estatus` int(11) DEFAULT NULL,
  `check` int(11) DEFAULT NULL,
  `pagada` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `detalle_venta`
--

INSERT INTO `detalle_venta` (`id_detalle`, `id_venta`, `id_orden`, `id_servicio`, `falla`, `observaciones`, `fecha_inicio`, `fecha_fin`, `costo`, `id_estatus`, `check`, `pagada`) VALUES
(38, 15, 50, 10, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 300.00, 11, NULL, 0),
(44, 16, 53, 10, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 300.00, 11, NULL, 0),
(64, 18, 56, 1, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 900.00, 11, NULL, 0),
(263, 46, 90, 2, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 1000.00, 11, NULL, 0),
(272, 46, 100, 10, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 300.00, 11, NULL, 0),
(277, 46, 105, 10, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 300.00, 11, NULL, 0),
(958, 68, 90, 2, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 1000.00, 11, NULL, 0),
(967, 68, 100, 10, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 300.00, 11, NULL, 0),
(972, 68, 107, 2, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 1200.00, 11, NULL, 0),
(1002, 69, 90, 2, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 1000.00, 11, NULL, 0),
(1011, 69, 100, 10, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 300.00, 11, NULL, 0),
(1017, 69, 107, 13, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 1500.00, 11, NULL, 0),
(1018, 69, 107, 12, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 500.00, 11, NULL, 0),
(1067, 162, 209, 10, NULL, NULL, '2024-06-21 09:47:29', '2024-06-21 09:47:29', 300.00, 11, NULL, 0),
(1767, 718, 704, 12, NULL, NULL, '2024-08-09 17:03:14', '2024-08-09 17:03:14', 500.00, 11, 0, 0),
(1768, 719, 704, 9, NULL, NULL, '2024-08-09 17:03:14', '2024-08-09 17:03:14', 10.00, 11, 1, 1),
(1769, 720, 705, 1, NULL, NULL, '2024-08-09 17:11:56', '2024-08-09 17:11:56', 600.00, 11, 0, 0),
(1770, 721, 705, 9, NULL, NULL, '2024-08-09 17:11:56', '2024-08-09 17:11:56', 10.00, 11, 1, 1),
(1771, 722, 706, 8, NULL, NULL, '2024-08-09 17:17:01', '2024-08-09 17:17:01', 800.00, 11, 0, 0),
(1772, 722, 706, 10, NULL, NULL, '2024-08-09 17:17:01', '2024-08-09 17:17:01', 5.00, 11, 1, 1),
(1773, 723, 707, 2, NULL, NULL, '2024-08-09 17:25:55', '2024-08-09 17:25:55', 500.00, 11, 0, 0),
(1774, 724, 707, 9, NULL, NULL, '2024-08-09 17:25:55', '2024-11-19 18:12:40', 15.00, 15, 1, 1),
(1775, 725, 708, 12, NULL, NULL, '2024-08-09 17:28:43', '2024-08-09 17:28:43', 500.00, 11, 0, 0),
(1776, 726, 708, 2, NULL, NULL, '2024-08-09 17:28:43', '2024-08-09 17:28:43', 500.00, 11, 0, 0),
(1777, 727, 708, 9, NULL, NULL, '2024-08-09 17:28:43', '2024-08-09 17:28:43', 15.00, 11, 1, 1),
(1778, 728, 709, 1, NULL, NULL, '2024-08-10 13:31:23', '2024-08-10 13:31:23', 600.00, 11, 0, 0),
(1779, 729, 709, 2, NULL, NULL, '2024-08-10 13:31:23', '2024-08-10 13:31:23', 500.00, 11, 0, 0),
(1780, 730, 709, 9, NULL, NULL, '2024-08-10 13:31:23', '2024-08-10 13:31:23', 15.00, 11, 1, 1),
(1781, 731, 710, 8, NULL, NULL, '2024-08-10 14:03:10', '2024-08-10 14:03:10', 800.00, 11, 0, 0),
(1782, 731, 710, 10, NULL, NULL, '2024-08-10 14:03:10', '2024-08-10 14:03:10', 10.00, 11, 1, 1),
(1783, 732, 711, 8, NULL, NULL, '2024-08-10 17:46:49', '2024-08-10 17:46:49', 800.00, 11, 0, 0),
(1784, 732, 711, 10, NULL, NULL, '2024-08-10 17:46:49', '2024-08-10 17:46:49', 10.00, 11, 1, 1),
(1785, 733, 712, 1, NULL, NULL, '2024-08-12 15:16:07', '2024-08-12 15:16:07', 600.00, 11, 0, 0),
(1786, 734, 712, 9, NULL, NULL, '2024-08-12 15:16:07', '2024-08-12 15:16:07', 5.00, 11, 1, 1),
(1787, 735, 713, 11, NULL, NULL, '2024-08-12 15:18:59', '2024-08-12 15:18:59', 1400.00, 11, 0, 0),
(1788, 736, 713, 3, NULL, NULL, '2024-08-12 15:18:59', '2024-08-12 15:18:59', 3000.00, 11, 0, 0),
(1789, 737, 713, 1, NULL, NULL, '2024-08-12 15:18:59', '2024-08-12 15:18:59', 600.00, 11, 0, 0),
(1790, 738, 713, 12, NULL, NULL, '2024-08-12 15:18:59', '2024-08-12 15:18:59', 500.00, 11, 0, 0),
(1791, 739, 713, 2, NULL, NULL, '2024-08-12 15:18:59', '2024-08-12 15:18:59', 500.00, 11, 0, 0),
(1792, 740, 713, 9, NULL, NULL, '2024-08-12 15:18:59', '2024-08-12 15:18:59', 5.00, 11, 1, 1),
(1793, 741, 718, 10, NULL, NULL, '2024-08-12 18:25:06', '2024-08-22 17:02:50', 300.00, 15, NULL, 1),
(1847, 796, 761, 1, NULL, NULL, '2024-08-21 12:31:11', '2024-08-21 12:31:11', 600.00, 11, 0, 0),
(1848, 797, 761, 9, NULL, NULL, '2024-08-21 12:31:11', '2024-08-21 12:31:11', 5.00, 11, 1, 1),
(1849, 798, 762, 2, NULL, NULL, '2024-08-21 12:44:40', '2024-08-21 12:44:40', 500.00, 11, 0, 0),
(1850, 799, 762, 9, NULL, NULL, '2024-08-21 12:44:40', '2024-08-21 12:44:40', 5.00, 11, 1, 1),
(1853, 802, 718, 13, NULL, NULL, '2024-08-22 17:01:56', '2024-08-22 17:02:53', 2000.00, 15, NULL, 1),
(1862, 808, 783, 15, NULL, NULL, '2024-08-23 15:17:17', '2024-08-23 15:17:17', 1500.00, 11, 0, 0),
(1863, 808, 783, 16, NULL, NULL, '2024-08-23 15:17:17', '2024-08-23 15:17:17', 500.00, 11, 1, 1),
(1870, 812, 787, 15, NULL, NULL, '2024-08-26 09:55:05', '2024-08-26 09:55:05', 1500.00, 11, 0, 0),
(1871, 812, 787, 16, NULL, NULL, '2024-08-26 09:55:05', '2024-08-26 09:55:05', 500.00, 11, 1, 1),
(1908, 839, 806, 15, NULL, NULL, '2024-08-29 16:35:16', '2024-08-29 16:35:16', 1550.00, 11, 0, 0),
(1909, 839, 806, 16, NULL, NULL, '2024-08-29 16:35:16', '2024-08-29 16:35:16', 350.00, 11, 1, 1),
(1910, 840, 807, 15, NULL, NULL, '2024-08-29 16:35:29', '2024-08-29 16:35:29', 1550.00, 11, 0, 0),
(1911, 840, 807, 16, NULL, NULL, '2024-08-29 16:35:29', '2024-08-29 16:35:29', 350.00, 11, 1, 1),
(1912, 841, 808, 15, NULL, NULL, '2024-08-29 16:35:46', '2024-08-29 16:35:46', 1550.00, 11, 0, 0),
(1913, 841, 808, 16, NULL, NULL, '2024-08-29 16:35:46', '2024-08-29 16:35:46', 350.00, 11, 1, 1),
(1914, 842, 809, 15, NULL, NULL, '2024-08-29 16:35:51', '2024-08-29 16:35:51', 1550.00, 11, 0, 0),
(1915, 842, 809, 16, NULL, NULL, '2024-08-29 16:35:51', '2024-08-29 16:35:51', 350.00, 11, 1, 1),
(1916, 843, 810, 15, NULL, NULL, '2024-08-29 16:36:15', '2024-08-29 16:36:15', 1550.00, 11, 0, 0),
(1917, 843, 810, 16, NULL, NULL, '2024-08-29 16:36:15', '2024-08-29 16:36:15', 350.00, 11, 1, 1),
(1918, 844, 811, 15, NULL, NULL, '2024-08-29 16:37:55', '2024-08-29 16:37:55', 1550.00, 11, 0, 0),
(1919, 844, 811, 16, NULL, NULL, '2024-08-29 16:37:55', '2024-08-29 16:37:55', 350.00, 11, 1, 1),
(1923, 848, 813, 15, NULL, NULL, '2024-09-02 15:21:10', '2024-09-02 15:21:10', 1550.00, 11, 0, 0),
(1924, 848, 813, 16, NULL, NULL, '2024-09-02 15:21:10', '2024-09-03 16:55:31', 350.00, 15, 1, 1),
(1927, 850, 815, 15, NULL, NULL, '2024-09-02 17:45:49', '2024-09-02 17:45:49', 1550.00, 11, 0, 0),
(1928, 850, 815, 16, NULL, NULL, '2024-09-02 17:45:49', '2024-09-02 17:45:49', 350.00, 11, 1, 1),
(1929, 851, 816, 15, NULL, NULL, '2024-09-03 15:17:26', '2024-09-03 15:17:26', 1550.00, 11, 0, 0),
(1930, 851, 816, 16, NULL, NULL, '2024-09-03 15:17:26', '2024-09-03 15:17:26', 350.00, 11, 1, 1),
(1932, 853, 817, 15, NULL, NULL, '2024-09-03 17:58:29', '2024-09-04 11:02:59', 1.00, 15, 0, 1),
(1933, 853, 817, 16, NULL, NULL, '2024-09-03 17:58:29', '2024-09-04 10:58:56', 350.00, 15, 1, 1),
(1934, 854, 817, 14, NULL, NULL, '2024-09-04 11:00:57', '2024-09-04 11:01:31', 850.00, 15, NULL, 1),
(1945, 863, 823, 16, NULL, NULL, '2024-09-04 13:30:54', '2024-09-04 13:30:54', 350.00, 8, 1, 1),
(1946, 864, 824, 16, NULL, NULL, '2024-09-04 13:33:44', '2024-09-04 13:33:44', 350.00, 8, 1, 1),
(1947, 865, 825, 16, NULL, NULL, '2024-09-04 13:36:15', '2024-09-04 13:36:15', 350.00, 8, 1, 1),
(1951, 869, 830, 16, NULL, NULL, '2024-09-05 12:50:34', '2024-09-05 12:50:34', 350.00, 8, 1, 1),
(1952, 870, 831, 16, NULL, NULL, '2024-09-12 16:31:32', '2024-09-17 09:52:18', 350.00, 15, 1, 1),
(1953, 871, 832, 16, NULL, NULL, '2024-09-14 12:29:02', '2024-09-14 12:29:02', 350.00, 8, 1, 1),
(1954, 872, 833, 16, NULL, NULL, '2024-09-14 12:59:48', '2024-09-14 12:59:48', 350.00, 8, 1, 1),
(1955, 873, 834, 16, NULL, NULL, '2024-09-14 13:26:19', '2024-09-14 13:26:19', 350.00, 8, 1, 1),
(1956, 874, 835, 2, NULL, NULL, '2024-09-17 17:13:59', '2024-09-17 17:13:59', 500.00, 11, 0, 0),
(1957, 875, 835, 9, NULL, NULL, '2024-09-17 17:13:59', '2024-09-17 17:13:59', 5.00, 11, 1, 1),
(1958, 876, 838, 16, NULL, NULL, '2024-09-18 14:05:13', '2024-09-18 14:05:13', 350.00, 8, 1, 1),
(1959, 877, 839, 16, NULL, NULL, '2024-09-18 14:08:15', '2024-09-18 14:08:15', 350.00, 8, 1, 1),
(1960, 878, 840, 16, NULL, NULL, '2024-09-18 14:09:53', '2024-09-18 14:09:53', 350.00, 8, 1, 1),
(1967, 884, 698, 10, NULL, NULL, '2024-09-18 14:50:31', '2024-09-18 14:50:31', 300.00, 11, NULL, 0),
(1968, 885, 838, 2, NULL, NULL, '2024-09-18 15:00:03', '2024-09-18 15:00:03', 550.00, 11, NULL, 1),
(1978, 895, 839, 2, NULL, NULL, '2024-09-18 15:24:24', '2024-09-18 15:24:24', 550.00, 11, NULL, 1),
(1979, 896, 843, 16, NULL, NULL, '2024-09-19 10:41:01', '2024-10-04 18:11:42', 350.00, 15, 1, 1),
(1980, 897, 844, 16, NULL, NULL, '2024-09-23 18:30:47', '2024-09-23 18:30:47', 350.00, 8, 1, 1),
(1981, 898, 845, 16, NULL, NULL, '2024-09-26 13:36:02', '2024-09-26 13:36:02', 350.00, 8, 1, 1),
(1982, 899, 846, 16, NULL, NULL, '2024-09-26 14:39:50', '2024-09-26 14:39:50', 350.00, 8, 1, 1),
(1983, 900, 847, 16, NULL, NULL, '2024-10-02 15:34:56', '2024-10-02 15:34:56', 350.00, 8, 1, 1),
(1989, 905, 850, 16, NULL, NULL, '2024-10-03 16:59:54', '2024-10-03 16:59:54', 350.00, 8, 1, 1),
(1990, 906, 851, 16, NULL, NULL, '2024-10-03 17:07:05', '2024-10-03 17:07:05', 350.00, 8, 1, 1),
(2003, 917, 857, 16, NULL, NULL, '2024-10-04 10:28:03', '2024-10-04 10:28:03', 350.00, 8, 1, 1),
(2004, 918, 858, 16, NULL, NULL, '2024-10-04 12:46:51', '2024-10-11 14:19:12', 350.00, 15, 1, 1),
(2005, 919, 859, 16, NULL, NULL, '2024-10-05 11:49:28', '2024-10-05 11:49:28', 350.00, 8, 1, 1),
(2033, 944, 774, 10, NULL, NULL, '2024-10-07 14:25:09', '2024-11-19 18:15:13', 300.00, 15, NULL, 1),
(2037, 948, 869, 16, NULL, NULL, '2024-10-07 15:22:46', '2024-10-07 15:22:46', 350.00, 8, 1, 1),
(2065, 986, 876, 16, NULL, NULL, '2024-10-12 10:11:12', '2024-10-12 10:11:12', 350.00, 8, 1, 1),
(2066, 987, 877, 16, NULL, NULL, '2024-10-12 10:11:25', '2024-10-12 10:11:25', 350.00, 8, 1, 1),
(2067, 988, 878, 16, NULL, NULL, '2024-10-21 13:27:05', '2024-10-21 13:27:05', 350.00, 8, 1, 1),
(2068, 989, 879, 16, NULL, NULL, '2024-10-21 13:27:09', '2024-10-21 13:27:09', 350.00, 8, 1, 1),
(2069, 990, 880, 16, NULL, NULL, '2024-10-22 11:46:36', '2024-10-22 11:46:36', 350.00, 8, 1, 1),
(2070, 991, 881, 16, NULL, NULL, '2024-10-22 11:50:55', '2024-11-12 12:48:28', 350.00, 15, 1, 1),
(2071, 992, 882, 16, NULL, NULL, '2024-10-22 11:53:32', '2024-10-22 11:53:32', 350.00, 8, 1, 1),
(2072, 993, 883, 16, NULL, NULL, '2024-10-23 10:31:56', '2024-10-23 10:31:56', 350.00, 8, 1, 1),
(2073, 994, 884, 16, NULL, NULL, '2024-10-23 10:32:01', '2024-10-23 10:32:01', 350.00, 8, 1, 1),
(2074, 995, 885, 16, NULL, NULL, '2024-10-28 13:44:10', '2024-10-28 13:44:10', 350.00, 8, 1, 1),
(2075, 996, 886, 16, NULL, NULL, '2024-10-28 13:44:22', '2024-10-28 13:44:22', 350.00, 8, 1, 1),
(2085, 1005, 893, 16, NULL, NULL, '2024-10-31 14:26:20', '2024-10-31 14:26:20', 350.00, 8, 1, 1),
(2086, 1006, 894, 16, NULL, NULL, '2024-11-01 12:19:12', '2024-11-01 12:19:12', 350.00, 8, 1, 1),
(2087, 1007, 895, 16, NULL, NULL, '2024-11-01 12:19:21', '2024-11-01 12:19:21', 350.00, 8, 1, 1),
(2090, 1009, 896, 16, NULL, NULL, '2024-11-07 17:24:30', '2024-11-07 17:24:30', 350.00, 8, 1, 1),
(2091, 1010, 897, 16, NULL, NULL, '2024-11-07 17:24:36', '2024-11-07 17:24:36', 350.00, 8, 1, 1),
(2092, 1011, 898, 16, NULL, NULL, '2024-11-08 09:36:56', '2024-11-08 09:36:56', 350.00, 8, 1, 1),
(2093, 1012, 899, 16, NULL, NULL, '2024-11-08 09:36:58', '2024-11-08 09:36:58', 350.00, 8, 1, 1),
(2094, 1013, 900, 16, NULL, NULL, '2024-11-11 10:59:10', '2024-11-11 10:59:10', 350.00, 8, 1, 1),
(2095, 1014, 901, 16, NULL, NULL, '2024-11-11 11:01:19', '2024-11-11 11:01:19', 350.00, 8, 1, 1),
(2096, 1015, 903, 16, NULL, NULL, '2024-11-12 17:02:12', '2024-11-12 17:02:12', 350.00, 8, 1, 1),
(2097, 1016, 904, 16, NULL, NULL, '2024-11-12 17:02:20', '2024-11-12 17:02:20', 350.00, 8, 1, 1),
(2098, 1017, 905, 16, NULL, NULL, '2024-11-12 19:02:04', '2024-11-12 19:02:04', 350.00, 8, 1, 1),
(2099, 1018, 906, 16, NULL, NULL, '2024-11-12 19:03:54', '2024-11-12 19:03:54', 350.00, 8, 1, 1),
(2100, 1019, 907, 16, NULL, NULL, '2024-11-12 19:09:40', '2024-11-12 19:09:40', 350.00, 8, 1, 1),
(2101, 1020, 908, 16, NULL, NULL, '2024-11-13 18:35:31', '2024-11-13 18:35:31', 350.00, 8, 1, 1),
(2102, 1021, 909, 16, NULL, NULL, '2024-11-13 18:35:42', '2024-11-14 13:30:50', 350.00, 15, 1, 1),
(2104, 1023, 909, 12, NULL, NULL, '2024-11-14 13:34:48', '2024-11-14 13:35:24', 1050.00, 15, NULL, 1),
(2105, 1024, 911, 16, NULL, NULL, '2024-11-14 19:01:30', '2024-11-14 19:01:30', 350.00, 8, 1, 1),
(2106, 1025, 912, 16, NULL, NULL, '2024-11-14 19:01:31', '2024-11-14 19:08:41', 350.00, 16, 1, 1),
(2107, 1026, 913, 16, NULL, NULL, '2024-11-14 19:07:09', '2024-11-14 19:07:09', 350.00, 8, 1, 1),
(2108, 1027, 914, 16, NULL, NULL, '2024-11-14 19:07:16', '2024-11-14 19:07:16', 350.00, 8, 1, 1),
(2109, 1028, 915, 16, NULL, NULL, '2024-11-19 17:34:22', '2024-11-19 17:34:22', 350.00, 8, 1, 1),
(2110, 1029, 916, 16, NULL, NULL, '2024-11-19 17:34:25', '2024-11-19 17:34:25', 350.00, 8, 1, 1),
(2111, 1030, 917, 16, NULL, NULL, '2024-11-20 09:23:17', '2024-11-20 09:23:17', 350.00, 8, 1, 1),
(2112, 1031, 918, 16, NULL, NULL, '2024-11-20 12:07:01', '2024-11-20 12:07:01', 350.00, 8, 1, 1),
(2113, 1032, 919, 16, NULL, NULL, '2024-11-21 13:22:18', '2024-11-21 13:22:18', 350.00, 8, 1, 1),
(2118, 1037, 925, 16, NULL, NULL, '2024-11-26 16:40:50', '2024-11-26 16:40:50', 350.00, 8, 1, 1),
(2119, 1038, 926, 16, NULL, NULL, '2024-11-26 16:40:56', '2024-11-26 16:40:56', 350.00, 8, 1, 1),
(2120, 1039, 927, 10, NULL, NULL, '2024-11-28 10:08:22', '2024-11-28 10:08:22', 10.00, 8, 1, 1),
(2121, 1040, 928, 10, NULL, NULL, '2024-11-28 10:45:38', '2024-11-28 10:45:38', 10.00, 8, 1, 1),
(2122, 1041, 929, 16, NULL, NULL, '2024-11-28 13:41:48', '2024-11-28 13:41:48', 350.00, 8, 1, 1),
(2123, 1042, 930, 16, NULL, NULL, '2024-11-28 13:42:08', '2024-11-28 13:42:08', 350.00, 8, 1, 1),
(2124, 1043, 931, 16, NULL, NULL, '2024-11-28 17:10:47', '2024-11-28 17:10:47', 350.00, 8, 1, 1),
(2125, 1044, 932, 16, NULL, NULL, '2024-11-29 12:21:03', '2024-12-03 10:55:11', 350.00, 15, 1, 1),
(2126, 1045, 933, 16, NULL, NULL, '2024-11-29 16:03:35', '2024-11-29 16:03:35', 350.00, 8, 1, 1),
(2127, 1046, 932, 13, NULL, NULL, '2024-12-03 10:57:08', '2024-12-03 10:57:34', 1850.00, 15, NULL, 1),
(2128, 1047, 934, 16, NULL, NULL, '2024-12-03 18:55:40', '2024-12-03 18:55:40', 350.00, 8, 1, 1),
(2129, 1048, 935, 16, NULL, NULL, '2024-12-03 18:55:47', '2024-12-03 18:55:47', 350.00, 8, 1, 1),
(2130, 1049, 936, 16, NULL, NULL, '2024-12-16 17:55:37', '2024-12-16 17:55:37', 350.00, 8, 1, 1),
(2131, 1050, 937, 16, NULL, NULL, '2024-12-17 13:17:02', '2024-12-17 13:17:02', 350.00, 8, 1, 1),
(2132, 1051, 938, 16, NULL, NULL, '2024-12-17 13:17:25', '2024-12-17 13:17:25', 350.00, 8, 1, 1),
(2133, 1052, 939, 16, NULL, NULL, '2024-12-18 15:12:59', '2024-12-18 15:12:59', 350.00, 8, 1, 1),
(2134, 1053, 940, 16, NULL, NULL, '2024-12-18 15:13:03', '2024-12-18 15:13:03', 350.00, 8, 1, 1),
(2135, 1054, 941, 16, NULL, NULL, '2024-12-21 11:39:05', '2024-12-21 11:39:05', 350.00, 8, 1, 1),
(2136, 1055, 942, 16, NULL, NULL, '2024-12-21 11:39:07', '2024-12-21 11:39:07', 350.00, 8, 1, 1),
(2137, 1056, 943, 16, NULL, NULL, '2024-12-21 12:03:38', '2024-12-21 12:03:38', 350.00, 8, 1, 1),
(2138, 1057, 944, 16, NULL, NULL, '2024-12-25 13:40:23', '2024-12-25 13:40:23', 350.00, 8, 1, 1),
(2139, 1058, 945, 16, NULL, NULL, '2024-12-25 13:41:52', '2024-12-25 13:41:52', 350.00, 8, 1, 1),
(2140, 1059, 946, 16, NULL, NULL, '2025-01-02 10:04:23', '2025-01-02 10:04:23', 350.00, 8, 1, 1),
(2141, 1060, 950, 16, NULL, NULL, '2025-01-02 12:57:03', '2025-01-02 12:57:03', 350.00, 8, 1, 1),
(2142, 1061, 951, 16, NULL, NULL, '2025-01-03 16:12:03', '2025-01-03 16:12:03', 350.00, 8, 1, 1),
(2143, 1062, 952, 16, NULL, NULL, '2025-01-03 16:12:12', '2025-01-03 16:12:12', 350.00, 8, 1, 1),
(2144, 1063, 953, 16, NULL, NULL, '2025-01-09 13:02:57', '2025-01-09 13:02:57', 350.00, 8, 1, 1),
(2145, 1064, 954, 16, NULL, NULL, '2025-01-09 13:03:01', '2025-01-14 17:18:02', 350.00, 15, 1, 1),
(2146, 1065, 955, 16, NULL, NULL, '2025-01-09 16:24:41', '2025-01-09 16:24:41', 350.00, 8, 1, 1),
(2147, 1066, 956, 16, NULL, NULL, '2025-01-09 16:24:43', '2025-01-09 16:24:43', 350.00, 8, 1, 1),
(2148, 1067, 957, 16, NULL, NULL, '2025-01-10 09:28:56', '2025-01-10 09:28:56', 350.00, 8, 1, 1),
(2149, 1068, 958, 16, NULL, NULL, '2025-01-10 09:29:13', '2025-01-10 09:29:13', 350.00, 8, 1, 1),
(2150, 1069, 959, 16, NULL, NULL, '2025-01-13 11:00:52', '2025-01-13 11:00:52', 350.00, 8, 1, 1),
(2151, 1070, 960, 16, NULL, NULL, '2025-01-13 11:01:09', '2025-01-13 11:01:09', 350.00, 8, 1, 1),
(2152, 1071, 954, 13, NULL, NULL, '2025-01-14 17:09:42', '2025-01-14 17:17:59', 1100.00, 15, NULL, 1),
(2153, 1071, 954, 17, NULL, NULL, '2025-01-14 17:09:42', '2025-01-14 17:18:04', 550.00, 15, NULL, 1),
(2154, 1072, 961, 16, NULL, NULL, '2025-01-15 12:05:45', '2025-01-15 12:05:45', 350.00, 8, 1, 1),
(2155, 1073, 962, 16, NULL, NULL, '2025-01-15 14:24:46', '2025-01-15 14:24:46', 350.00, 8, 1, 1),
(2156, 1074, 963, 16, NULL, NULL, '2025-01-15 14:24:50', '2025-01-15 14:24:50', 350.00, 8, 1, 1),
(2157, 1075, 964, 16, NULL, NULL, '2025-01-16 10:53:17', '2025-01-16 10:53:17', 350.00, 8, 1, 1),
(2158, 1076, 965, 16, NULL, NULL, '2025-01-16 10:53:28', '2025-01-16 10:53:28', 350.00, 8, 1, 1),
(2159, 1077, 966, 16, NULL, NULL, '2025-01-16 11:06:55', '2025-01-16 11:06:55', 350.00, 8, 1, 1),
(2160, 1078, 967, 16, NULL, NULL, '2025-01-16 11:06:57', '2025-01-16 11:06:57', 350.00, 8, 1, 1),
(2161, 1079, 968, 16, NULL, NULL, '2025-01-21 12:10:58', '2025-01-21 12:10:58', 350.00, 8, 1, 1),
(2162, 1080, 969, 16, NULL, NULL, '2025-01-22 13:40:47', '2025-01-22 13:40:47', 350.00, 8, 1, 1),
(2163, 1081, 970, 16, NULL, NULL, '2025-01-23 13:15:22', '2025-01-23 13:15:22', 350.00, 8, 1, 1),
(2164, 1082, 971, 16, NULL, NULL, '2025-01-25 14:23:24', '2025-01-25 14:23:24', 350.00, 8, 1, 1),
(2165, 1083, 972, 16, NULL, NULL, '2025-01-30 11:06:07', '2025-01-30 11:06:07', 350.00, 8, 1, 1),
(2166, 1084, 973, 16, NULL, NULL, '2025-01-30 11:06:23', '2025-01-30 11:06:23', 350.00, 8, 1, 1),
(2167, 1085, 974, 16, NULL, NULL, '2025-02-04 11:51:12', '2025-02-04 11:51:12', 350.00, 8, 1, 1),
(2168, 1086, 975, 16, NULL, NULL, '2025-02-04 17:24:24', '2025-02-04 17:24:24', 350.00, 8, 1, 1),
(2169, 1087, 977, 16, NULL, NULL, '2025-02-06 19:31:04', '2025-02-06 19:31:04', 350.00, 8, 1, 1),
(2170, 1088, 976, 16, NULL, NULL, '2025-02-06 19:31:04', '2025-02-06 19:31:04', 350.00, 8, 1, 1),
(2171, 1089, 978, 16, NULL, NULL, '2025-02-06 19:31:41', '2025-02-06 19:31:41', 350.00, 8, 1, 1),
(2172, 1090, 979, 16, NULL, NULL, '2025-02-07 13:06:51', '2025-02-07 13:06:51', 350.00, 8, 1, 1),
(2173, 1091, 980, 16, NULL, NULL, '2025-02-10 12:00:34', '2025-02-10 12:00:34', 350.00, 8, 1, 1),
(2174, 1092, 981, 16, NULL, NULL, '2025-02-14 15:47:24', '2025-02-14 15:47:24', 350.00, 8, 1, 1),
(2175, 1093, 982, 16, NULL, NULL, '2025-02-14 15:47:41', '2025-02-14 15:47:41', 350.00, 8, 1, 1),
(2176, 1094, 983, 16, NULL, NULL, '2025-02-14 15:57:55', '2025-02-14 15:57:55', 350.00, 8, 1, 1),
(2177, 1095, 984, 16, NULL, NULL, '2025-02-14 15:58:12', '2025-02-14 15:58:12', 350.00, 8, 1, 1),
(2178, 1096, 985, 16, NULL, NULL, '2025-02-17 14:26:51', '2025-02-17 14:26:51', 350.00, 8, 1, 1),
(2179, 1097, 986, 16, NULL, NULL, '2025-02-18 11:09:04', '2025-02-18 11:09:04', 350.00, 8, 1, 1),
(2180, 1098, 987, 16, NULL, NULL, '2025-02-18 11:09:16', '2025-02-18 11:09:16', 350.00, 8, 1, 1),
(2181, 1099, 988, 16, NULL, NULL, '2025-02-20 10:23:00', '2025-02-20 10:23:00', 350.00, 8, 1, 1),
(2182, 1100, 989, 16, NULL, NULL, '2025-02-20 10:23:09', '2025-02-20 10:23:09', 350.00, 8, 1, 1),
(2183, 1101, 990, 16, NULL, NULL, '2025-02-25 12:12:25', '2025-02-25 12:12:54', 350.00, 15, 1, 1),
(2184, 1102, 991, 16, NULL, NULL, '2025-02-25 13:36:47', '2025-02-25 13:36:47', 350.00, 8, 1, 1),
(2185, 1103, 992, 16, NULL, NULL, '2025-03-06 11:52:48', '2025-03-06 11:52:48', 350.00, 8, 1, 1),
(2186, 1104, 993, 16, NULL, NULL, '2025-03-06 11:52:56', '2025-03-06 11:52:56', 350.00, 8, 1, 1),
(2187, 1105, 994, 16, NULL, NULL, '2025-03-07 13:40:13', '2025-03-07 13:40:13', 350.00, 8, 1, 1),
(2188, 1106, 995, 16, NULL, NULL, '2025-03-07 15:52:28', '2025-03-07 15:52:28', 350.00, 8, 1, 1),
(2189, 1107, 996, 16, NULL, NULL, '2025-03-10 16:03:01', '2025-03-10 16:03:01', 350.00, 8, 1, 1),
(2190, 1108, 997, 16, NULL, NULL, '2025-03-13 11:29:51', '2025-03-13 11:29:51', 350.00, 8, 1, 1),
(2191, 1109, 998, 16, NULL, NULL, '2025-03-13 11:29:51', '2025-03-13 11:29:51', 350.00, 8, 1, 1),
(2192, 1110, 999, 16, NULL, NULL, '2025-03-13 11:29:52', '2025-03-13 11:29:52', 350.00, 8, 1, 1),
(2193, 1111, 1000, 16, NULL, NULL, '2025-03-25 13:54:28', '2025-03-25 13:54:28', 350.00, 8, 1, 1),
(2194, 1112, 1001, 16, NULL, NULL, '2025-03-26 11:58:35', '2025-03-26 11:58:35', 350.00, 8, 1, 1),
(2195, 1113, 1002, 16, NULL, NULL, '2025-03-27 12:32:55', '2025-03-27 12:32:55', 350.00, 8, 1, 1),
(2196, 1114, 1003, 16, NULL, NULL, '2025-04-08 13:30:55', '2025-04-08 13:30:55', 350.00, 8, 1, 1),
(2197, 1115, 1004, 16, NULL, NULL, '2025-04-08 13:31:14', '2025-04-08 13:31:14', 350.00, 8, 1, 1),
(2198, 1116, 1005, 16, NULL, NULL, '2025-04-11 12:05:16', '2025-04-11 12:05:16', 350.00, 8, 1, 1),
(2199, 1117, 1006, 16, NULL, NULL, '2025-04-11 12:05:27', '2025-04-11 12:05:27', 350.00, 8, 1, 1),
(2200, 1118, 1007, 10, NULL, NULL, '2025-04-13 10:45:51', '2025-04-13 10:45:51', 10.00, 8, 1, 1),
(2201, 1119, 1011, 16, NULL, NULL, '2025-04-15 16:30:34', '2025-04-15 16:30:34', 350.00, 8, 1, 1),
(2202, 1120, 1012, 16, NULL, NULL, '2025-04-21 14:10:28', '2025-04-21 14:10:28', 350.00, 8, 1, 1),
(2203, 1121, 1013, 16, NULL, NULL, '2025-04-21 14:13:19', '2025-04-21 14:13:19', 350.00, 8, 1, 1),
(2204, 1122, 1014, 16, NULL, NULL, '2025-04-23 10:07:21', '2025-04-23 10:07:21', 350.00, 8, 1, 1),
(2205, 1123, 1015, 16, NULL, NULL, '2025-04-23 10:07:25', '2025-04-23 10:07:25', 350.00, 8, 1, 1),
(2206, 1124, 1016, 16, NULL, NULL, '2025-04-25 13:10:33', '2025-04-25 13:10:33', 350.00, 8, 1, 1),
(2207, 1125, 1017, 16, NULL, NULL, '2025-04-25 13:11:49', '2025-04-25 13:11:49', 350.00, 8, 1, 1),
(2208, 1126, 1018, 16, NULL, NULL, '2025-04-28 10:21:28', '2025-04-28 10:21:28', 350.00, 8, 1, 1),
(2209, 1127, 1019, 16, NULL, NULL, '2025-05-05 14:23:02', '2025-05-05 14:23:02', 350.00, 8, 1, 1),
(2210, 1128, 1020, 16, NULL, NULL, '2025-05-05 14:23:02', '2025-05-05 14:23:02', 350.00, 8, 1, 1),
(2211, 1129, 1021, 16, NULL, NULL, '2025-05-05 14:23:03', '2025-05-05 14:23:03', 350.00, 8, 1, 1),
(2212, 1130, 1022, 16, NULL, NULL, '2025-05-07 13:11:48', '2025-05-07 13:11:48', 350.00, 8, 1, 1),
(2213, 1131, 1023, 16, NULL, NULL, '2025-05-07 13:12:17', '2025-05-07 13:12:17', 350.00, 8, 1, 1),
(2214, 1132, 1024, 16, NULL, NULL, '2025-05-07 13:17:35', '2025-05-07 13:17:35', 350.00, 8, 1, 1),
(2215, 1133, 1025, 16, NULL, NULL, '2025-05-07 15:52:16', '2025-05-07 15:52:16', 350.00, 8, 1, 1),
(2216, 1134, 1026, 10, NULL, NULL, '2025-05-09 10:51:15', '2025-05-09 10:51:15', 10.00, 8, 1, 1),
(2217, 1135, 1027, 16, NULL, NULL, '2025-05-13 10:11:40', '2025-05-13 10:11:40', 350.00, 8, 1, 1),
(2218, 1136, 1028, 16, NULL, NULL, '2025-05-13 10:12:12', '2025-05-13 10:12:12', 350.00, 8, 1, 1),
(2219, 1137, 1029, 16, NULL, NULL, '2025-05-14 15:11:48', '2025-05-14 15:11:48', 350.00, 8, 1, 1),
(2220, 1138, 1030, 16, NULL, NULL, '2025-05-14 15:11:56', '2025-05-14 15:11:56', 350.00, 8, 1, 1),
(2221, 1139, 1031, 16, NULL, NULL, '2025-05-14 15:37:18', '2025-05-14 15:37:18', 350.00, 8, 1, 1),
(2222, 1140, 1032, 16, NULL, NULL, '2025-05-20 12:56:00', '2025-05-20 12:56:00', 350.00, 8, 1, 1),
(2223, 1141, 1033, 16, NULL, NULL, '2025-05-20 12:56:00', '2025-05-20 12:56:00', 350.00, 8, 1, 1),
(2224, 1142, 1034, 16, NULL, NULL, '2025-05-20 12:56:00', '2025-05-20 12:56:00', 350.00, 8, 1, 1),
(2225, 1143, 1035, 16, NULL, NULL, '2025-05-20 12:56:00', '2025-05-20 12:56:00', 350.00, 8, 1, 1),
(2226, 1144, 1036, 16, NULL, NULL, '2025-05-20 12:56:01', '2025-05-20 12:56:01', 350.00, 8, 1, 1),
(2227, 1145, 1037, 16, NULL, NULL, '2025-05-22 16:20:13', '2025-05-22 16:20:13', 350.00, 8, 1, 1),
(2228, 1146, 1038, 16, NULL, NULL, '2025-05-22 16:20:19', '2025-05-22 16:20:19', 350.00, 8, 1, 1),
(2229, 1147, 1039, 16, NULL, NULL, '2025-05-29 11:36:03', '2025-05-29 11:36:03', 350.00, 8, 1, 1),
(2230, 1148, 1040, 16, NULL, NULL, '2025-05-29 11:36:15', '2025-05-29 11:36:15', 350.00, 8, 1, 1),
(2231, 1149, 1041, 16, NULL, NULL, '2025-05-30 14:41:50', '2025-05-30 14:41:50', 350.00, 8, 1, 1),
(2232, 1150, 1042, 16, NULL, NULL, '2025-06-02 14:32:57', '2025-06-02 14:32:57', 350.00, 8, 1, 1),
(2233, 1151, 1043, 16, NULL, NULL, '2025-06-02 17:05:29', '2025-06-02 17:05:29', 350.00, 8, 1, 1),
(2234, 1152, 1044, 16, NULL, NULL, '2025-06-02 17:05:54', '2025-06-02 17:05:54', 350.00, 8, 1, 1),
(2235, 1153, 1045, 16, NULL, NULL, '2025-06-12 12:47:23', '2025-06-12 12:47:23', 350.00, 8, 1, 1),
(2236, 1154, 1046, 16, NULL, NULL, '2025-06-12 12:47:58', '2025-06-12 12:47:58', 350.00, 8, 1, 1),
(2237, 1155, 1047, 16, NULL, NULL, '2025-06-12 12:48:27', '2025-06-12 12:48:27', 350.00, 8, 1, 1),
(2238, 1156, 1048, 16, NULL, NULL, '2025-06-12 12:48:27', '2025-06-12 12:48:27', 350.00, 8, 1, 1),
(2239, 1157, 1049, 16, NULL, NULL, '2025-06-12 12:48:32', '2025-06-12 12:48:32', 350.00, 8, 1, 1),
(2240, 1158, 1050, 16, NULL, NULL, '2025-06-12 12:49:01', '2025-06-12 12:49:01', 350.00, 8, 1, 1),
(2241, 1159, 1051, 16, NULL, NULL, '2025-06-12 12:49:31', '2025-06-12 12:49:31', 350.00, 8, 1, 1),
(2242, 1160, 1052, 16, NULL, NULL, '2025-06-13 13:00:39', '2025-06-13 13:00:39', 350.00, 8, 1, 1),
(2243, 1161, 1053, 16, NULL, NULL, '2025-06-13 13:00:54', '2025-06-13 13:00:54', 350.00, 8, 1, 1),
(2244, 1162, 1061, 16, NULL, NULL, '2025-06-17 10:56:17', '2025-06-17 10:56:17', 350.00, 8, 1, 1),
(2245, 1163, 1062, 16, NULL, NULL, '2025-06-17 10:56:33', '2025-06-17 10:56:33', 350.00, 8, 1, 1),
(2246, 1164, 1067, 16, NULL, NULL, '2025-06-19 19:00:44', '2025-06-19 19:00:44', 350.00, 8, 1, 1),
(2247, 1165, 1068, 16, NULL, NULL, '2025-06-19 19:00:57', '2025-06-19 19:00:57', 350.00, 8, 1, 1),
(2248, 1166, 1071, 16, NULL, NULL, '2025-06-24 15:24:41', '2025-06-24 15:24:41', 350.00, 8, 1, 1),
(2249, 1167, 1072, 16, NULL, NULL, '2025-06-24 15:24:55', '2025-06-24 15:24:55', 350.00, 8, 1, 1),
(2250, 1168, 1073, 16, NULL, NULL, '2025-07-02 16:45:24', '2025-07-02 16:45:24', 350.00, 8, 1, 1),
(2251, 1169, 1074, 16, NULL, NULL, '2025-07-07 16:53:04', '2025-07-07 16:53:04', 350.00, 8, 1, 1),
(2252, 1170, 1075, 16, NULL, NULL, '2025-07-07 16:53:15', '2025-07-07 16:53:15', 350.00, 8, 1, 1),
(2253, 1171, 1084, 16, NULL, NULL, '2025-07-11 15:54:32', '2025-07-11 15:54:32', 350.00, 8, 1, 1),
(2254, 1172, 1085, 16, NULL, NULL, '2025-07-11 15:54:43', '2025-07-11 15:54:43', 350.00, 8, 1, 1),
(2255, 1173, 1086, 16, NULL, NULL, '2025-07-14 11:00:18', '2025-07-14 11:00:18', 350.00, 8, 1, 1),
(2256, 1174, 1087, 16, NULL, NULL, '2025-07-14 17:28:49', '2025-07-14 17:28:49', 350.00, 8, 1, 1),
(2257, 1175, 1088, 16, NULL, NULL, '2025-07-22 11:13:36', '2025-07-22 11:13:36', 350.00, 8, 1, 1),
(2258, 1176, 1089, 16, NULL, NULL, '2025-07-24 12:45:19', '2025-07-24 12:45:19', 350.00, 8, 1, 1),
(2259, 1177, 1090, 16, NULL, NULL, '2025-07-24 12:45:22', '2025-07-24 12:45:22', 350.00, 8, 1, 1),
(2260, 1178, 1091, 16, NULL, NULL, '2025-07-28 13:02:03', '2025-07-28 13:02:03', 350.00, 8, 1, 1),
(2261, 1179, 1092, 16, NULL, NULL, '2025-07-28 13:02:04', '2025-07-28 13:02:04', 350.00, 8, 1, 1),
(2262, 1180, 1093, 16, NULL, NULL, '2025-07-29 11:53:01', '2025-07-29 11:53:01', 350.00, 8, 1, 1),
(2263, 1181, 1094, 16, NULL, NULL, '2025-07-29 11:53:13', '2025-07-29 11:53:13', 350.00, 8, 1, 1),
(2264, 1182, 1095, 16, NULL, NULL, '2025-07-29 17:19:46', '2025-07-29 17:19:46', 350.00, 8, 1, 1),
(2265, 1183, 1096, 16, NULL, NULL, '2025-07-29 17:19:51', '2025-07-29 17:19:51', 350.00, 8, 1, 1),
(2266, 1184, 1097, 16, NULL, NULL, '2025-07-29 17:21:34', '2025-07-29 17:21:34', 350.00, 8, 1, 1),
(2267, 1185, 1105, 16, NULL, NULL, '2025-07-30 13:39:20', '2025-07-30 13:39:20', 350.00, 8, 1, 1),
(2268, 1186, 1106, 16, NULL, NULL, '2025-07-30 13:40:25', '2025-07-30 13:40:25', 350.00, 8, 1, 1),
(2269, 1187, 1107, 16, NULL, NULL, '2025-08-04 16:09:40', '2025-08-04 16:09:40', 350.00, 8, 1, 1),
(2270, 1188, 1108, 16, NULL, NULL, '2025-08-05 11:30:51', '2025-08-05 11:30:51', 350.00, 8, 1, 1),
(2271, 1189, 1109, 16, NULL, NULL, '2025-08-05 11:30:52', '2025-08-05 11:30:52', 350.00, 8, 1, 1),
(2272, 1190, 1110, 16, NULL, NULL, '2025-08-06 09:10:01', '2025-08-06 09:10:01', 350.00, 8, 1, 1),
(2273, 1191, 1111, 16, NULL, NULL, '2025-08-06 09:10:18', '2025-08-06 09:10:18', 350.00, 8, 1, 1),
(2274, 1192, 1112, 16, NULL, NULL, '2025-08-06 09:10:18', '2025-08-06 09:10:18', 350.00, 8, 1, 1),
(2275, 1193, 1113, 16, NULL, NULL, '2025-08-07 13:03:40', '2025-08-07 13:03:40', 350.00, 8, 1, 1),
(2276, 1194, 1114, 16, NULL, NULL, '2025-08-07 13:03:43', '2025-08-07 13:03:43', 350.00, 8, 1, 1),
(2277, 1195, 1115, 16, NULL, NULL, '2025-08-07 13:03:44', '2025-08-07 13:03:44', 350.00, 8, 1, 1),
(2278, 1196, 1116, 16, NULL, NULL, '2025-08-07 13:08:25', '2025-08-07 13:08:25', 350.00, 8, 1, 1),
(2279, 1197, 1117, 16, NULL, NULL, '2025-08-08 13:23:12', '2025-08-08 13:23:12', 350.00, 8, 1, 1),
(2280, 1198, 1118, 16, NULL, NULL, '2025-08-08 13:23:22', '2025-08-08 13:23:22', 350.00, 8, 1, 1),
(2281, 1199, 1119, 16, NULL, NULL, '2025-08-08 13:23:22', '2025-08-08 13:23:22', 350.00, 8, 1, 1),
(2282, 1200, 1120, 16, NULL, NULL, '2025-08-13 09:50:44', '2025-08-13 09:50:44', 350.00, 8, 1, 1),
(2283, 1201, 1121, 16, NULL, NULL, '2025-08-13 09:50:46', '2025-08-13 09:50:46', 350.00, 8, 1, 1),
(2284, 1202, 1122, 16, NULL, NULL, '2025-08-13 09:50:47', '2025-08-13 09:50:47', 350.00, 8, 1, 1),
(2285, 1203, 1123, 16, NULL, NULL, '2025-08-13 10:46:08', '2025-08-13 10:46:08', 350.00, 8, 1, 1),
(2286, 1204, 1124, 16, NULL, NULL, '2025-08-13 10:46:09', '2025-08-13 10:46:09', 350.00, 8, 1, 1),
(2287, 1205, 1126, 16, NULL, NULL, '2025-08-15 11:08:40', '2025-08-15 11:08:40', 350.00, 8, 1, 1),
(2288, 1206, 1125, 16, NULL, NULL, '2025-08-15 11:08:40', '2025-08-15 11:08:40', 350.00, 8, 1, 1),
(2289, 1207, 1127, 16, NULL, NULL, '2025-08-15 11:08:41', '2025-08-15 11:08:41', 350.00, 8, 1, 1),
(2290, 1208, 1128, 16, NULL, NULL, '2025-08-15 11:08:41', '2025-08-15 11:08:41', 350.00, 8, 1, 1),
(2291, 1209, 1129, 16, NULL, NULL, '2025-08-19 16:03:47', '2025-08-19 16:03:47', 350.00, 8, 1, 1),
(2292, 1210, 1130, 16, NULL, NULL, '2025-08-19 16:03:47', '2025-08-19 16:03:47', 350.00, 8, 1, 1),
(2293, 1211, 1131, 16, NULL, NULL, '2025-08-19 16:03:48', '2025-08-19 16:03:48', 350.00, 8, 1, 1),
(2294, 1212, 1132, 16, NULL, NULL, '2025-08-19 16:03:48', '2025-08-19 16:03:48', 350.00, 8, 1, 1),
(2295, 1213, 1133, 16, NULL, NULL, '2025-08-20 13:36:00', '2025-08-20 13:36:00', 350.00, 8, 1, 1),
(2296, 1214, 1134, 16, NULL, NULL, '2025-08-20 13:36:11', '2025-08-20 13:36:11', 350.00, 8, 1, 1),
(2297, 1215, 1135, 16, NULL, NULL, '2025-08-20 13:39:24', '2025-08-20 13:39:24', 350.00, 8, 1, 1),
(2298, 1216, 1136, 16, NULL, NULL, '2025-08-20 13:43:28', '2025-08-20 13:43:28', 350.00, 8, 1, 1),
(2299, 1217, 1137, 16, NULL, NULL, '2025-09-01 16:17:51', '2025-09-01 16:17:51', 350.00, 8, 1, 1),
(2300, 1218, 1138, 16, NULL, NULL, '2025-09-01 16:17:51', '2025-09-01 16:17:51', 350.00, 8, 1, 1),
(2301, 1219, 1139, 16, NULL, NULL, '2025-09-01 16:24:35', '2025-09-01 16:24:35', 350.00, 8, 1, 1),
(2302, 1220, 1140, 16, NULL, NULL, '2025-09-01 16:24:43', '2025-09-01 16:24:43', 350.00, 8, 1, 1),
(2303, 1221, 1141, 16, NULL, NULL, '2025-09-01 16:40:24', '2025-09-01 16:40:24', 350.00, 8, 1, 1),
(2304, 1222, 1142, 16, NULL, NULL, '2025-09-01 16:40:27', '2025-09-01 16:40:27', 350.00, 8, 1, 1),
(2305, 1223, 1143, 16, NULL, NULL, '2025-09-04 10:36:26', '2025-09-04 10:36:26', 350.00, 8, 1, 1),
(2306, 1224, 1144, 16, NULL, NULL, '2025-09-04 10:36:26', '2025-09-04 10:36:26', 350.00, 8, 1, 1),
(2307, 1225, 1145, 16, NULL, NULL, '2025-09-11 17:43:15', '2025-09-11 17:43:15', 350.00, 8, 1, 1),
(2308, 1226, 1146, 16, NULL, NULL, '2025-09-12 09:41:50', '2025-09-12 09:41:50', 350.00, 8, 1, 1),
(2309, 1227, 1147, 16, NULL, NULL, '2025-09-12 09:41:58', '2025-09-12 09:41:58', 350.00, 8, 1, 1),
(2310, 1228, 1148, 16, NULL, NULL, '2025-09-12 09:41:58', '2025-09-12 09:41:58', 350.00, 8, 1, 1),
(2311, 1229, 1149, 16, NULL, NULL, '2025-09-23 12:54:23', '2025-09-23 12:54:23', 350.00, 8, 1, 1),
(2312, 1230, 1150, 16, NULL, NULL, '2025-09-23 12:54:23', '2025-09-23 12:54:23', 350.00, 8, 1, 1),
(2313, 1231, 1151, 16, NULL, NULL, '2025-09-27 08:52:16', '2025-09-27 08:52:16', 350.00, 8, 1, 1),
(2314, 1232, 1152, 16, NULL, NULL, '2025-09-27 08:52:52', '2025-09-27 08:52:52', 350.00, 8, 1, 1),
(2315, 1233, 1153, 16, NULL, NULL, '2025-09-30 19:03:15', '2025-09-30 19:03:15', 350.00, 8, 1, 1),
(2316, 1234, 1154, 16, NULL, NULL, '2025-09-30 19:03:30', '2025-09-30 19:03:30', 350.00, 8, 1, 1),
(2317, 1235, 1155, 16, NULL, NULL, '2025-10-01 12:32:24', '2025-10-01 12:32:24', 350.00, 8, 1, 1),
(2318, 1236, 1156, 16, NULL, NULL, '2025-10-01 14:46:31', '2025-10-01 14:46:31', 350.00, 8, 1, 1),
(2319, 1237, 1157, 16, NULL, NULL, '2025-10-01 14:46:40', '2025-10-01 14:46:40', 350.00, 8, 1, 1),
(2320, 1238, 1158, 16, NULL, NULL, '2025-10-01 14:49:52', '2025-10-01 14:49:52', 350.00, 8, 1, 1),
(2321, 1239, 1159, 16, NULL, NULL, '2025-10-04 09:56:49', '2025-10-04 09:56:49', 350.00, 8, 1, 1),
(2322, 1240, 1160, 16, NULL, NULL, '2025-10-04 13:48:22', '2025-10-04 13:48:22', 350.00, 8, 1, 1),
(2323, 1241, 1161, 16, NULL, NULL, '2025-10-10 09:23:58', '2025-10-10 09:23:58', 350.00, 8, 1, 1),
(2324, 1242, 1162, 16, NULL, NULL, '2025-10-10 09:23:59', '2025-10-10 09:23:59', 350.00, 8, 1, 1),
(2325, 1243, 1163, 16, NULL, NULL, '2025-10-10 09:23:59', '2025-10-10 09:23:59', 350.00, 8, 1, 1),
(2326, 1244, 1164, 16, NULL, NULL, '2025-10-17 09:19:39', '2025-10-17 09:19:39', 350.00, 8, 1, 1),
(2327, 1245, 1165, 16, NULL, NULL, '2025-10-17 09:19:39', '2025-10-17 09:19:39', 350.00, 8, 1, 1),
(2328, 1246, 1166, 16, NULL, NULL, '2025-10-17 15:25:43', '2025-10-17 15:25:43', 350.00, 8, 1, 1),
(2329, 1247, 1167, 16, NULL, NULL, '2025-10-17 15:25:49', '2025-10-17 15:25:49', 350.00, 8, 1, 1),
(2330, 1248, 1168, 16, NULL, NULL, '2025-10-20 15:16:51', '2025-10-20 15:16:51', 350.00, 8, 1, 1),
(2331, 1249, 1169, 16, NULL, NULL, '2025-10-20 15:17:03', '2025-10-20 15:17:03', 350.00, 8, 1, 1),
(2332, 1250, 1170, 16, NULL, NULL, '2025-10-20 15:17:04', '2025-10-20 15:17:04', 350.00, 8, 1, 1),
(2333, 1251, 1171, 16, NULL, NULL, '2025-10-21 09:27:06', '2025-10-21 09:27:06', 350.00, 8, 1, 1),
(2334, 1252, 1172, 16, NULL, NULL, '2025-10-21 09:27:06', '2025-10-21 09:27:06', 350.00, 8, 1, 1),
(2335, 1253, 1173, 16, NULL, NULL, '2025-10-21 09:27:07', '2025-10-21 09:27:07', 350.00, 8, 1, 1),
(2336, 1254, 1177, 16, NULL, NULL, '2025-10-24 13:29:33', '2025-10-24 13:29:33', 350.00, 8, 1, 1),
(2337, 1255, 1178, 16, NULL, NULL, '2025-10-24 13:29:33', '2025-10-24 13:29:33', 350.00, 8, 1, 1),
(2338, 1256, 1179, 16, NULL, NULL, '2025-10-24 13:35:57', '2025-10-24 13:35:57', 350.00, 8, 1, 1),
(2339, 1257, 1180, 16, NULL, NULL, '2025-10-24 13:35:57', '2025-10-24 13:35:57', 350.00, 8, 1, 1),
(2340, 1258, 1181, 16, NULL, NULL, '2025-10-28 10:32:54', '2025-10-28 10:32:54', 350.00, 8, 1, 1),
(2341, 1259, 1182, 16, NULL, NULL, '2025-10-28 10:32:55', '2025-10-28 10:32:55', 350.00, 8, 1, 1),
(2342, 1260, 1183, 16, NULL, NULL, '2025-11-06 09:33:47', '2025-11-06 09:33:47', 350.00, 8, 1, 1),
(2343, 1261, 1184, 16, NULL, NULL, '2025-11-06 09:35:07', '2025-11-06 09:35:07', 350.00, 8, 1, 1),
(2344, 1262, 1185, 16, NULL, NULL, '2025-11-06 11:02:35', '2025-11-06 11:02:35', 350.00, 8, 1, 1),
(2345, 1263, 1186, 16, NULL, NULL, '2025-11-15 17:22:31', '2025-11-15 17:22:31', 350.00, 8, 1, 1),
(2346, 1264, 1187, 16, NULL, NULL, '2025-11-15 17:22:31', '2025-11-15 17:22:31', 350.00, 8, 1, 1),
(2347, 1265, 1188, 16, NULL, NULL, '2025-11-15 17:29:59', '2025-11-15 17:29:59', 350.00, 8, 1, 1),
(2348, 1266, 1189, 16, NULL, NULL, '2025-11-15 17:30:00', '2025-11-15 17:30:00', 350.00, 8, 1, 1),
(2349, 1267, 1190, 16, NULL, NULL, '2025-11-17 14:30:36', '2025-11-17 14:30:36', 350.00, 8, 1, 1),
(2350, 1268, 1191, 16, NULL, NULL, '2025-11-17 14:32:08', '2025-11-17 14:32:08', 350.00, 8, 1, 1),
(2351, 1269, 1195, 16, NULL, NULL, '2025-11-26 12:25:51', '2025-11-26 12:25:51', 350.00, 8, 1, 1),
(2352, 1270, 1196, 16, NULL, NULL, '2025-12-08 15:30:59', '2025-12-08 15:30:59', 350.00, 8, 1, 1),
(2353, 1271, 1197, 16, NULL, NULL, '2025-12-11 12:04:24', '2025-12-11 12:04:24', 350.00, 8, 1, 1),
(2354, 1272, 1198, 16, NULL, NULL, '2025-12-11 12:05:41', '2025-12-11 12:05:41', 350.00, 8, 1, 1),
(2355, 1273, 1199, 16, NULL, NULL, '2025-12-11 12:28:17', '2025-12-11 12:28:17', 350.00, 8, 1, 1),
(2356, 1274, 1200, 16, NULL, NULL, '2025-12-12 11:16:26', '2025-12-12 11:16:26', 350.00, 8, 1, 1),
(2357, 1275, 1201, 16, NULL, NULL, '2025-12-12 11:16:46', '2025-12-12 11:16:46', 350.00, 8, 1, 1),
(2358, 1276, 1202, 16, NULL, NULL, '2026-01-05 11:57:54', '2026-01-05 11:57:54', 350.00, 8, 1, 1),
(2359, 1277, 1203, 16, NULL, NULL, '2026-01-08 10:14:10', '2026-01-08 10:14:10', 350.00, 8, 1, 1),
(2360, 1278, 1204, 16, NULL, NULL, '2026-01-08 10:14:12', '2026-01-08 10:14:12', 350.00, 8, 1, 1),
(2361, 1279, 1205, 16, NULL, NULL, '2026-01-08 13:56:41', '2026-01-08 13:56:41', 350.00, 8, 1, 1),
(2362, 1280, 1206, 16, NULL, NULL, '2026-01-09 12:28:42', '2026-01-09 12:28:42', 350.00, 8, 1, 1),
(2363, 1281, 1207, 16, NULL, NULL, '2026-01-09 12:28:44', '2026-01-09 12:28:44', 350.00, 8, 1, 1),
(2364, 1282, 1208, 16, NULL, NULL, '2026-01-09 13:15:19', '2026-01-09 13:15:19', 350.00, 8, 1, 1),
(2365, 1283, 1209, 16, NULL, NULL, '2026-01-23 11:50:15', '2026-01-23 11:50:15', 350.00, 8, 1, 1),
(2366, 1284, 1210, 16, NULL, NULL, '2026-01-23 11:50:25', '2026-01-23 11:50:25', 350.00, 8, 1, 1),
(2367, 1285, 1211, 16, NULL, NULL, '2026-02-03 09:59:31', '2026-02-03 09:59:31', 350.00, 8, 1, 1),
(2368, 1286, 1212, 16, NULL, NULL, '2026-02-10 17:37:41', '2026-02-10 17:37:41', 350.00, 8, 1, 1),
(2369, 1287, 1213, 16, NULL, NULL, '2026-02-10 17:37:43', '2026-02-10 17:37:43', 350.00, 8, 1, 1),
(2370, 1288, 1214, 16, NULL, NULL, '2026-02-11 17:11:45', '2026-02-11 17:11:45', 350.00, 8, 1, 1),
(2371, 1289, 1215, 16, NULL, NULL, '2026-02-11 17:11:52', '2026-02-11 17:11:52', 350.00, 8, 1, 1),
(2372, 1290, 1216, 16, NULL, NULL, '2026-02-13 11:46:15', '2026-02-13 11:46:15', 350.00, 8, 1, 1),
(2373, 1291, 1217, 16, NULL, NULL, '2026-02-13 11:46:29', '2026-02-13 11:46:29', 350.00, 8, 1, 1),
(2374, 1292, 1218, 16, NULL, NULL, '2026-02-18 14:12:47', '2026-02-18 14:12:47', 350.00, 8, 1, 1),
(2375, 1293, 1219, 16, NULL, NULL, '2026-02-25 12:20:23', '2026-02-25 12:20:23', 350.00, 8, 1, 1),
(2376, 1294, 1220, 16, NULL, NULL, '2026-02-25 12:20:25', '2026-02-25 12:20:25', 350.00, 8, 1, 1),
(2377, 1295, 1221, 16, NULL, NULL, '2026-03-04 19:34:56', '2026-03-04 19:34:56', 350.00, 8, 1, 1),
(2378, 1296, 1222, 16, NULL, NULL, '2026-03-04 19:35:04', '2026-03-04 19:35:04', 350.00, 8, 1, 1),
(2379, 1297, 1223, 16, NULL, NULL, '2026-03-09 10:55:36', '2026-03-09 10:55:36', 350.00, 8, 1, 1),
(2380, 1298, 1224, 16, NULL, NULL, '2026-03-09 10:55:39', '2026-03-09 10:55:39', 350.00, 8, 1, 1),
(2381, 1299, 1225, 16, NULL, NULL, '2026-03-11 18:09:22', '2026-03-11 18:09:22', 350.00, 8, 1, 1),
(2382, 1300, 1226, 16, NULL, NULL, '2026-03-18 10:21:32', '2026-03-18 10:21:32', 350.00, 8, 1, 1),
(2383, 1301, 1227, 16, NULL, NULL, '2026-03-24 13:43:19', '2026-03-24 13:43:19', 350.00, 8, 1, 1),
(2384, 1302, 1228, 16, NULL, NULL, '2026-03-27 17:13:31', '2026-03-27 17:13:31', 350.00, 8, 1, 1),
(2385, 1303, 1229, 16, NULL, NULL, '2026-03-27 17:13:38', '2026-03-27 17:13:38', 350.00, 8, 1, 1),
(2386, 1304, 1230, 16, NULL, NULL, '2026-03-27 17:17:54', '2026-03-27 17:17:54', 350.00, 8, 1, 1),
(2387, 1305, 1231, 16, NULL, NULL, '2026-04-06 15:57:45', '2026-04-06 15:57:45', 350.00, 8, 1, 1),
(2388, 1306, 1232, 16, NULL, NULL, '2026-04-06 15:57:51', '2026-04-06 15:57:51', 350.00, 8, 1, 1),
(2389, 1307, 1233, 16, NULL, NULL, '2026-04-14 12:30:31', '2026-04-14 12:30:31', 350.00, 8, 1, 1),
(2390, 1308, 1234, 16, NULL, NULL, '2026-04-15 12:21:11', '2026-04-15 12:21:11', 350.00, 8, 1, 1),
(2391, 1309, 1235, 16, NULL, NULL, '2026-04-15 13:47:25', '2026-04-15 13:47:25', 350.00, 8, 1, 1),
(2392, 1310, 1236, 16, NULL, NULL, '2026-04-15 13:47:27', '2026-04-15 13:47:27', 350.00, 8, 1, 1),
(2393, 1311, 1237, 16, NULL, NULL, '2026-04-15 14:36:42', '2026-04-15 14:36:42', 350.00, 8, 1, 1),
(2394, 1312, 1238, 16, NULL, NULL, '2026-04-21 12:58:20', '2026-04-21 12:58:20', 350.00, 8, 1, 1),
(2395, 1313, 1239, 16, NULL, NULL, '2026-04-24 10:33:16', '2026-04-24 10:33:16', 350.00, 8, 1, 1),
(2396, 1314, 1240, 16, NULL, NULL, '2026-04-24 14:11:39', '2026-04-24 14:11:39', 350.00, 8, 1, 1),
(2397, 1315, 1241, 16, NULL, NULL, '2026-04-24 14:11:41', '2026-04-24 14:11:41', 350.00, 8, 1, 1),
(2398, 1316, 1242, 16, NULL, NULL, '2026-04-24 14:16:14', '2026-04-24 14:16:14', 350.00, 8, 1, 1),
(2399, 1317, 1243, 16, NULL, NULL, '2026-04-25 13:43:48', '2026-04-25 13:43:48', 350.00, 8, 1, 1),
(2400, 1318, 1244, 16, NULL, NULL, '2026-05-14 12:36:20', '2026-05-14 12:36:20', 350.00, 8, 1, 1),
(2401, 1319, 1245, 16, NULL, NULL, '2026-05-14 12:36:22', '2026-05-14 12:36:22', 350.00, 8, 1, 1),
(2402, 1320, 1246, 16, NULL, NULL, '2026-05-14 14:12:21', '2026-05-14 14:12:21', 350.00, 8, 1, 1),
(2403, 1321, 1247, 16, NULL, NULL, '2026-05-14 14:14:19', '2026-05-14 14:14:19', 350.00, 8, 1, 1),
(2404, 1322, 1248, 16, NULL, NULL, '2026-05-22 12:49:17', '2026-05-22 12:49:17', 350.00, 8, 1, 1),
(2405, 1323, 1249, 16, NULL, NULL, '2026-05-22 12:49:17', '2026-05-22 12:49:17', 350.00, 8, 1, 1),
(2406, 1324, 1250, 16, NULL, NULL, '2026-05-22 19:07:06', '2026-05-22 19:07:06', 350.00, 8, 1, 1),
(2407, 1325, 1251, 16, NULL, NULL, '2026-05-22 19:07:08', '2026-05-22 19:07:08', 350.00, 8, 1, 1),
(2408, 1326, 1252, 16, NULL, NULL, '2026-05-26 17:36:26', '2026-05-26 17:36:26', 350.00, 8, 1, 1),
(2409, 1327, 1253, 16, NULL, NULL, '2026-05-26 17:37:12', '2026-05-26 17:37:12', 350.00, 8, 1, 1),
(2410, 1328, 1254, 16, NULL, NULL, '2026-05-29 15:52:08', '2026-05-29 15:52:08', 350.00, 8, 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diagnostico`
--

CREATE TABLE `diagnostico` (
  `id_diagnostico` int(11) NOT NULL,
  `id_orden` int(11) DEFAULT NULL,
  `diagnostico` text COLLATE utf8_unicode_ci NOT NULL,
  `condiciones` text COLLATE utf8_unicode_ci NOT NULL,
  `fecha` date NOT NULL,
  `hora` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diagnostico_imagenes`
--

CREATE TABLE `diagnostico_imagenes` (
  `id_imagen` int(11) NOT NULL,
  `id_diagnostico` int(11) DEFAULT NULL,
  `img_url` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `img_extension` varchar(10) COLLATE utf8_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `direcciones`
--

CREATE TABLE `direcciones` (
  `id_direccion` int(11) NOT NULL,
  `calle` varchar(100) DEFAULT NULL,
  `num_ext` varchar(15) DEFAULT NULL,
  `num_int` varchar(15) DEFAULT NULL,
  `colonia` varchar(50) DEFAULT NULL,
  `cp` char(5) DEFAULT NULL,
  `id_estado` int(2) DEFAULT NULL,
  `id_municipio` int(4) DEFAULT NULL,
  `latitud` decimal(18,12) DEFAULT NULL,
  `longitud` decimal(18,12) DEFAULT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1',
  `id_usuario` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `direcciones`
--

INSERT INTO `direcciones` (`id_direccion`, `calle`, `num_ext`, `num_int`, `colonia`, `cp`, `id_estado`, `id_municipio`, `latitud`, `longitud`, `descripcion`, `estatus`, `id_usuario`) VALUES
(5, 'Av. Paseo de la Constitución', '100', '3', 'Villas del Parque', '76140', 22, 138, 20.620472200000, -100.390356600000, '', 1, NULL),
(7, 'Paseo Constitución ', '100', '3', 'Villas del Parque', '76140', 22, 138, 20.651668631379, -100.383730555858, 'Servicios industriales', 1, NULL),
(44, 'Hidalgo 2tyy', '13', '67', 'Centro', '00001', 22, 138, NULL, NULL, 'casa verde', 1, 4),
(66, 'otra', 'q', 'z', 'Z', 'Z', 10, 10, NULL, NULL, 'w', 1, 27),
(93, 'Santiago del Norte', '234', '', 'Villas de Santiago', '76148', 22, 138, NULL, NULL, 'Eris', 1, 27),
(94, 'Sicomoro', '14', '', 'Santiago de Querétaro', '76140', 22, 138, NULL, NULL, '', 1, 93),
(112, 'Av san Miguel ', '6052', '71', 'Paseos de san Miguel ', '76118', 22, 138, NULL, NULL, 'Privada Santa Eva ', 1, 99),
(114, 'Avenida Paseo de la Constitución', '100', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, 'ID', 1, 99),
(137, 'Calle Portal de la Alegría', '202', '', 'Querétaro', '76148', 22, 138, NULL, NULL, '', 1, 27),
(138, 'Calle Turmalina', '205', '', 'Querétaro', '76148', 22, 138, NULL, NULL, 'Si', 1, 27),
(139, 'Calle Turmalina', '205', '', 'Querétaro', '76148', 22, 138, NULL, NULL, 'Sin refers', 1, 27),
(145, 'Calle de la Verdad', '36', '', 'Querétaro', '76148', 22, 138, NULL, NULL, 'Sin referencia', 1, 27),
(157, 'San José Iturbide', '12', '', 'Villa Corzo', '37980', 22, 138, NULL, NULL, '', 1, 113),
(163, 'Calle Felipe Ángeles', '225', 'A41', 'Los Pirules', 'a', 22, 138, NULL, NULL, 'casa blanca ', 1, 101),
(164, 'Calle 5 de Febrero', '177', '', 'Felipe Carrillo Puerto', '76138', 22, 138, NULL, NULL, '', 1, 101),
(165, 'Avenida Paseo de la Constitución No.', '100', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, '', 1, 101),
(166, 'Avenida Paseo de la Constitución', '100-A snnsnajak', '', 'Villas del Parque', '76', 22, 138, NULL, NULL, 'Casa verde ', 1, 114),
(185, 'Avenida Paseo de la Constitución', '100-A', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, '', 1, 120),
(186, 'Avenida Paseo de la Constitución', '100', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, '', 1, 121),
(194, 'Calle 5 de Febrero', '177', '', 'Felipe Carrillo Puerto', '76138', 22, 138, NULL, NULL, '', 1, 131),
(196, 'Avenida Paseo de la Constitución', '100', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, '', 1, 134),
(197, 'Avenida Paseo de la Constitución', '100', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, '', 1, 135),
(199, 'Avenida Paseo de la Constitución', '100', '3', 'Villas del Parque', '76140', 22, 138, NULL, NULL, '', 1, 137),
(200, 'Avenida Paseo de la Constitución', '100', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, '', 1, 139),
(201, 'Corregidora', '691', '', 'Santiago de Querétaro', '76169', 22, 138, NULL, NULL, '', 1, 138),
(202, 'Avenida Luis Pasteur Sur', '105', '', 'Hidalgo', '76057', 22, 138, NULL, NULL, 'Esq Constituyentes ', 1, 140),
(203, 'Avenida Luis Pasteur Sur', '105', '', 'Hidalgo', '76057', 22, 138, NULL, NULL, 'Esq Constituyentes ', 1, 140),
(204, 'Izcoalt ', '38', '', 'desarrollo san Pablo ', '76130', 22, 138, NULL, NULL, '', 1, 137),
(206, 'Calle Cangrejo', '106', '15', 'Querétaro', '76113', 22, 138, NULL, NULL, '', 1, 137),
(207, 'Privada Troje de', '100', '', 'El Pueblito', '76908', 22, 138, NULL, NULL, '', 1, 137),
(208, 'Avenida Paseo de la Constitución', '100', '', 'Querétaro', '76169', 22, 138, NULL, NULL, '', 1, 137),
(247, 'Calle Itzcóatl', '27', '', 'Querétaro', '76125', 22, 138, NULL, NULL, '', 1, 57),
(251, 'Calle Itzcóatl', '29', '', 'Querétaro', '76125', 22, 138, NULL, NULL, '', 1, 148),
(253, 'Calle Cuauhtémoc Número', '5', '', 'Querétaro', '76140', 22, 138, NULL, NULL, '', 1, 148),
(257, 'Avenida Paseo de la Constitución', '100A', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, '', 1, 141),
(266, 'SIN REFERENCIA Número 53', '101', '', 'Plutarco Elias Calles', '76134', 22, 138, NULL, NULL, '', 1, 151),
(267, 'SIN REFERENCIA Número 53', '101', '', 'Plutarco Elias Calles', '76134', 22, 138, NULL, NULL, '', 1, 151),
(268, 'Avenida Paseo de la Constitución', '100A', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, 'Casa', 1, 152),
(269, 'Avenida Paseo de la Constitución', '100A', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, 'Casa', 1, 153),
(272, 'Prolongación Bernardo Quintana', '4105', '', 'Plaza Boulevares', '76169', 22, 138, NULL, NULL, '', 1, 148),
(273, 'Avenida Paseo de la Constitución', '100', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, '', 1, 158),
(275, 'Avenida Paseo de la Constitución', '100', '3', 'Villas del Parque', '76140', 22, 138, NULL, NULL, 'arriba de la refaccionaria ', 1, 159),
(278, 'Camino a San José', '30', '', 'Santiago de Querétaro', '76150', 22, 138, NULL, NULL, '', 1, 159),
(291, '', '', '', 'Tlalnepantla', '54060', 22, 138, NULL, NULL, '', 1, 175),
(292, '', '', '', 'Tlalnepantla', '54060', 22, 138, NULL, NULL, '', 1, 175),
(294, 'Avenida Paseo de la Constitución', '100', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, 'Alado de una Refaccionaria ', 1, 176),
(295, 'Avenida Paseo de la Constitución', '100', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, 'Alado de una Refaccionaria ', 1, 176),
(302, 'Avenida Paseo de la Constitución', '100-A', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, '', 1, 179),
(304, 'Paseo constitución', '100', '3', 'Villas del parque ', '76140', 22, 138, NULL, NULL, '', 1, 186),
(305, 'Avenida Paseo de la Constitución', '100', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, 'LaptopFix ', 1, 186),
(306, 'Avenida Paseo de la Constitución', '100A', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, 'Laptop ', 1, 186),
(307, 'Avenida Paseo de la Constitución', '100A', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, 'Laptop ', 1, 186),
(311, 'Avenida Paseo de la Constitución', '105', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, '', 1, 159),
(312, '20 de Noviembre, Centro, San Juan del Río, Qro.', '0', '49 ', 'Centro', '76800', 22, 140, 20.666099105471, -101.267976863100, '', 1, NULL),
(360, 'cscaqdvhqwked', '2', '08', 'sdavjdvhwsvdhvw', '36985', 7, 7, NULL, NULL, NULL, 1, 93),
(362, 'Calle Fernández de Lizardi', '101', '', 'Querétaro', '76134', 22, 138, NULL, NULL, 'Es número 15', 1, 159),
(363, 'Cangrejo 106', '106_16', '', 'El Sol', '76113', 22, 138, NULL, NULL, 'Es número 15', 1, 159),
(364, '', '', '', '', '76908', 22, 138, NULL, NULL, '', 1, 228),
(365, 'Avenida Moralta', '21–40', '', 'Los Ángeles', '76908', 22, 138, NULL, NULL, '', 1, 228),
(366, 'Querétaro - Estación', 'Chichimequillas', '', 'San José el Alto', '76147', 22, 138, NULL, NULL, '', 1, 159),
(367, 'MEX', '110', '', 'San Luis de la Paz', '37914', 22, 138, NULL, NULL, '', 1, 159),
(368, 'MEX', '110', '', 'San Luis de la Paz', '37914', 22, 138, NULL, NULL, '', 1, 159),
(369, 'null', '78439', '', 'Soledad de Graciano Sánchez', '78439', 22, 138, NULL, NULL, '', 1, 159),
(370, 'null', '36237', '', 'Guanajuato', '36237', 22, 138, NULL, NULL, 'Arriba de listo ', 1, 159),
(371, 'null', '36243', '', 'Guanajuato', '36243', 22, 138, NULL, NULL, 'Arriba de listo ', 1, 159),
(372, 'null', '37670', '', 'León', '37670', 22, 138, NULL, NULL, 'Arriba de listo ', 1, 159),
(378, 'Calle Turmalina', '209', '', 'Querétaro', '76148', 22, 138, NULL, NULL, '', 1, 253),
(379, 'null', '37986', '', 'San José Iturbide', '37986', 22, 138, NULL, NULL, '', 1, 253),
(380, 'Calle', 'Jalisco', '', 'Dolores Hidalgo', '37806', 22, 138, NULL, NULL, '', 1, 253),
(382, 'Calle w', 'Y', '0', 'Parque ', '54224', 1, 6, NULL, NULL, NULL, 1, 4),
(383, 'Avenidaa constitución ', '100', '0', 'Colonia', '76140', 22, 138, NULL, NULL, 'null', 1, 1),
(385, 'Avenida Paseo de la Constitución', '105', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, 'Avenida', 1, 255),
(386, 'Avenida Ignacio Zaragoza', 'Imss', '', 'Querétaro', '76010', 22, 138, NULL, NULL, 'Imss', 1, 1),
(387, 'Avenida Paseo de la Constitución', '100', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, '', 1, 159),
(388, 'Avenida Paseo de la Constitución', '100', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, '', 1, 159),
(389, 'Paseo Constitución', '100', '3', 'Villas del Parque', '76140', 22, 138, NULL, NULL, NULL, 1, 159),
(390, '', '', '', 'Carlos María de Bustamante', '76127', 22, 138, NULL, NULL, '', 1, 159),
(391, '', '', '', 'Carlos María de Bustamante', '76127', 22, 138, NULL, NULL, '', 1, 159),
(392, 'Avenida Belén', '560', '', 'San Pedrito Peñuelas I', '76148', 22, 138, NULL, NULL, 'Test', 1, 259),
(393, 'Rio Aguanaval', '107', '', 'Moderno Apodaca II', '66604', 22, 138, NULL, NULL, '', 1, 159),
(394, 'Rio Aguanaval', '107', '', 'Moderno Apodaca II', '66604', 22, 138, NULL, NULL, '', 1, 159),
(395, 'Avenida Paseo de la Constitución', '100', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, '', 1, 279),
(396, 'Federico Montes', '135', '', 'Santiago de Querétaro', '76148', 22, 138, NULL, NULL, '', 1, 279),
(397, 'Avenida de Monte Sacro', '2501', '', 'Lomas de San Pedrito', '76148', 22, 138, NULL, NULL, '', 1, 295),
(398, 'Privada Capulín', '117', '', 'Querétaro', '76138', 22, 138, NULL, NULL, 'Casa hijos ', 1, 159),
(399, 'Avisiissi', '1', '', 'Lllllwl', '66799', 22, 138, NULL, NULL, '', 1, 308),
(400, 'Palermo', '100', '', 'Sin Nombre de Colonia 26', '66600', 22, 138, NULL, NULL, '', 1, 159),
(401, 'San Mateo Atenco', '101', 'C', 'Vista Alegre 1', '76090', 22, 138, NULL, NULL, NULL, 1, 333),
(402, '', '', '', '', '76269', 22, 138, NULL, NULL, '', 1, 390),
(403, 'Paseo de La Constitución', '100A', '', 'Querétaro', '76140', 22, 138, NULL, NULL, 'Id', 1, 390),
(404, 'Paseo de La Constitución', '100A', '', 'Querétaro', '76140', 22, 138, NULL, NULL, 'Id', 1, 390),
(405, 'Paseo de La Constitución', '100A', '', 'Querétaro', '76140', 22, 138, NULL, NULL, 'Id', 1, 390),
(406, 'Avenida Paseo de la Constitución', '100', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, '', 1, 392),
(407, 'Paseo de La Constitución', '100', '', 'Querétaro', '76148', 22, 138, NULL, NULL, '', 1, 392),
(408, 'Paseo de La Constitución', '56', '', 'Querétaro', '76147', 22, 138, NULL, NULL, '', 1, 392),
(409, 'Avenida Paseo de la Constitución', '100', '', 'Villas del Parque', '76140', 22, 138, NULL, NULL, '', 1, 392),
(410, 'Paseo de La Constitución', '90', '', 'Querétaro', '76148', 22, 138, NULL, NULL, '', 1, 392);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `egresos`
--

CREATE TABLE `egresos` (
  `id_egreso` int(11) NOT NULL,
  `concepto` varchar(100) DEFAULT NULL,
  `monto` decimal(10,2) DEFAULT NULL,
  `fecha` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_ingreso` int(11) DEFAULT NULL,
  `id_sucursal` int(11) DEFAULT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `comprobante_url` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados`
--

CREATE TABLE `empleados` (
  `id_empleado` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `porcentaje_pago` int(3) DEFAULT '10',
  `id_major` int(11) DEFAULT NULL,
  `token_movil` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `empleados`
--

INSERT INTO `empleados` (`id_empleado`, `id_usuario`, `porcentaje_pago`, `id_major`, `token_movil`) VALUES
(1, 4, 10, NULL, NULL),
(2, 1, 10, NULL, NULL),
(4, 28, 10, NULL, NULL),
(10, 37, 20, NULL, 'ExponentPushToken[-3f3MZLSA1iZ_VoTmitCpm]'),
(11, 38, 10, NULL, NULL),
(31, 125, 50, NULL, 'ExponentPushToken[FaBSsrJu6Eqb_Lo_vXVg4_]'),
(35, 57, 10, NULL, NULL),
(36, 132, 20, NULL, 'ExponentPushToken[0NFDOCNjGtkwo7H1Yk_tGs]'),
(37, 133, 20, NULL, 'ExponentPushToken[-3f3MZLSA1iZ_VoTmitCpm]'),
(38, 150, 10, NULL, 'ExponentPushToken[0M8MXZCJ8LB2CDXExgPDno]'),
(39, 151, 10, NULL, 'ExponentPushToken[4uKJHiChkuvXJFaGktz60o]'),
(40, 152, 10, NULL, 'ExponentPushToken[h_SwMONJGao34vCn9C68hk]'),
(41, 160, 30, NULL, 'ExponentPushToken[Djp8gzAXGlIMJN-YKhEyxp]'),
(42, 26, 0, NULL, 'ExponentPushToken[oPkYXqAgGoO_nfs4scyRHR]'),
(43, 196, 10, NULL, NULL),
(44, 197, 10, NULL, NULL),
(45, 198, 10, NULL, NULL),
(46, 199, 10, NULL, NULL),
(47, 200, 10, NULL, NULL),
(48, 201, 10, NULL, NULL),
(49, 312, 10, NULL, NULL),
(50, 324, 10, NULL, NULL),
(51, 393, 60, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados_especialidades`
--

CREATE TABLE `empleados_especialidades` (
  `id_empleado` int(11) NOT NULL,
  `id_especialidad` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `empleados_especialidades`
--

INSERT INTO `empleados_especialidades` (`id_empleado`, `id_especialidad`) VALUES
(2, 1),
(10, 1),
(11, 1),
(36, 1),
(38, 1),
(39, 1),
(51, 1),
(31, 2),
(40, 2),
(37, 4),
(36, 5),
(36, 6),
(36, 7),
(37, 7),
(41, 7);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados_sucursales`
--

CREATE TABLE `empleados_sucursales` (
  `id_sucursal` int(11) NOT NULL,
  `id_empleado` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `empleados_sucursales`
--

INSERT INTO `empleados_sucursales` (`id_sucursal`, `id_empleado`) VALUES
(1, 1),
(3, 1),
(1, 2),
(1, 4),
(1, 10),
(1, 11),
(1, 31),
(1, 36),
(3, 36),
(1, 37),
(3, 37),
(1, 38),
(1, 39),
(1, 40),
(1, 41),
(3, 41),
(1, 42),
(3, 51);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `especialidades`
--

CREATE TABLE `especialidades` (
  `id_especialidad` int(11) NOT NULL,
  `nombre_especialidad` varchar(50) DEFAULT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `especialidades`
--

INSERT INTO `especialidades` (`id_especialidad`, `nombre_especialidad`, `descripcion`, `estatus`) VALUES
(1, 'Reparación de laptops', 'Reparación de laptops', 1),
(2, 'Reparación de celulares', 'Reparación de celulares', 1),
(3, 'Reparación de  display', 'Reparación de  display', 1),
(4, 'Software y Antivirus', 'Instalación de Programas', 1),
(5, 'Hardware y Reemplazo de Componentes', 'Reparación Nivel Componente', 1),
(6, 'Sistema Operativo Windows', 'Reparación Especializada en Microsoft', 1),
(7, 'Sistema Operativo MAC', 'Reparación Especializada en Apple', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estados`
--

CREATE TABLE `estados` (
  `id_estado` int(2) NOT NULL,
  `nombre_estado` varchar(35) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `estados`
--

INSERT INTO `estados` (`id_estado`, `nombre_estado`) VALUES
(1, 'Aguascalientes'),
(2, 'Baja California'),
(3, 'Baja California Sur'),
(4, 'Campeche'),
(5, 'Chiapas'),
(6, 'Chihuahua'),
(7, 'Ciudad de México'),
(8, 'Coahuila'),
(9, 'Colima'),
(10, 'Durango'),
(11, 'Estado de México'),
(12, 'Guanajuato'),
(13, 'Guerrero'),
(14, 'Hidalgo'),
(15, 'Jalisco'),
(16, 'Michoacán'),
(17, 'Morelos'),
(18, 'Nayarit'),
(19, 'Nuevo León'),
(20, 'Oaxaca'),
(21, 'Puebla'),
(22, 'Querétaro'),
(23, 'Quintana Roo'),
(24, 'San Luis Potosí'),
(25, 'Sinaloa'),
(26, 'Sonora'),
(27, 'Tabasco'),
(28, 'Tamaulipas'),
(29, 'Tlaxcala'),
(30, 'Veracruz'),
(31, 'Yucatán'),
(32, 'Zacatecas');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estatus`
--

CREATE TABLE `estatus` (
  `id_estatus` int(11) NOT NULL,
  `nombre_estatus` varchar(100) DEFAULT NULL,
  `descripcion_estatus` varchar(100) DEFAULT NULL,
  `color_estatus` varchar(25) DEFAULT NULL,
  `id_categoria_estatus` int(11) DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `estatus`
--

INSERT INTO `estatus` (`id_estatus`, `nombre_estatus`, `descripcion_estatus`, `color_estatus`, `id_categoria_estatus`, `estatus`) VALUES
(1, 'Pendiente', 'Aún no ha comenzado el servicio', '#61ff64', 1, 1),
(2, 'Iniciado', 'El técnico ha iniciado la atención de la orden', '#5773ff', 1, 1),
(3, 'Recolección', 'Un empleado esta en camino a recoger el equipo', '#6e6bff', 1, 1),
(4, 'En proceso', 'El tecnico esta atendiendo la orden', '#52a5ff', 1, 1),
(5, 'Pausado', 'El tecnico ha pausado la orden', '#fcff61', 1, 1),
(6, 'Finalizado', 'Se ha concluido la orden', '#ff8585', 1, 1),
(7, 'Cancelado', 'El cliente ha cancelado la orden', '#ff8585', 1, 1),
(8, 'Pagado', 'Pago exitoso', NULL, 2, 1),
(9, 'Rechazado', 'Se ha rechazado el pago', NULL, 2, 1),
(10, 'Error', 'Ha ocurrido un error al realizar el pago', NULL, 2, 1),
(11, 'Servicio pendiente', 'Se ha pagado por el servicion pero aún no inicia', NULL, 3, 1),
(12, 'Servicio iniciado', 'Se ha comenzado a realizar el servicio', NULL, 3, 1),
(13, 'Servicio pausado', 'Se ha pausado temporalmente el servicio', NULL, 3, 1),
(14, 'Servicio reanudado', 'Se reanuda el servicio', NULL, 3, 1),
(15, 'Servicio terminado', 'Se ha concluido el servicio', NULL, 3, 1),
(16, 'Error', 'Ha ocurrido un imprevisto al realizar el servicio', NULL, 3, 1),
(17, 'En espera', 'El técnico asignado ha rechazado la orden y se está asignando un nuevo técnico', '#ffbd99', 1, 1),
(18, 'No reparado', 'No se pudo reparar el equipo', '#ff5c5c', 1, 1),
(19, 'Urgente', 'El cliente solicita un tecnico urgentemente', '#ff9238', 1, 1),
(20, 'Agendado', 'El cliente ha agendado una cita ya sea a sucursal o a domicilio', '#33f072', 1, 1),
(22, 'Aviso Importante', 'El técnico ha encontrado una situación que requiere de su atención.', '#5c0a0a', 1, 1),
(23, 'Intercambio', 'Intercambio de servicios', '#216e82', 2, 1),
(24, 'Cortesía', 'Cliente amigo', '#239530', 2, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `factura`
--

CREATE TABLE `factura` (
  `idFactura` int(10) NOT NULL,
  `Version` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `Serie` varchar(10) COLLATE utf8_unicode_ci DEFAULT NULL,
  `Folio` varchar(100) COLLATE utf8_unicode_ci DEFAULT NULL,
  `Fecha` datetime DEFAULT NULL,
  `FormaPago` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `NoCertificado` varchar(100) COLLATE utf8_unicode_ci DEFAULT NULL,
  `Certificado` varchar(900) COLLATE utf8_unicode_ci DEFAULT NULL,
  `CondicionesDePago` varchar(10) COLLATE utf8_unicode_ci DEFAULT NULL,
  `SubTotal` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `Moneda` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `TipoCambio` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `Total` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `TipoDeComprobante` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `Exportacion` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `MetodoPago` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `LugarExpedicion` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `Sello` varchar(900) COLLATE utf8_unicode_ci DEFAULT NULL,
  `PDF` longtext COLLATE utf8_unicode_ci,
  `XML` longtext COLLATE utf8_unicode_ci,
  `rfcReceptor` varchar(20) COLLATE utf8_unicode_ci DEFAULT NULL,
  `razonSocial` varchar(200) COLLATE utf8_unicode_ci DEFAULT NULL,
  `DomicilioFiscalReceptor` varchar(200) COLLATE utf8_unicode_ci DEFAULT NULL,
  `RegimenFiscalReceptor` varchar(200) COLLATE utf8_unicode_ci DEFAULT NULL,
  `UsoCFDI` varchar(200) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Volcado de datos para la tabla `factura`
--

INSERT INTO `factura` (`idFactura`, `Version`, `Serie`, `Folio`, `Fecha`, `FormaPago`, `NoCertificado`, `Certificado`, `CondicionesDePago`, `SubTotal`, `Moneda`, `TipoCambio`, `Total`, `TipoDeComprobante`, `Exportacion`, `MetodoPago`, `LugarExpedicion`, `Sello`, `PDF`, `XML`, `rfcReceptor`, `razonSocial`, `DomicilioFiscalReceptor`, `RegimenFiscalReceptor`, `UsoCFDI`) VALUES
(54, '4.0', 'A', 'LaptopFix Run-8112024-891', '2024-11-08 14:26:01', '03', '00001000000701282000', 'MIIGOjCCBCKgAwIBAgIUMDAwMDEwMDAwMDA3MDEyODIwMDAwDQYJKoZIhvcNAQELBQAwggGVMTUwMwYDVQQDDCxBQyBERUwgU0VSVklDSU8gREUgQURNSU5JU1RSQUNJT04gVFJJQlVUQVJJQTEuMCwGA1UECgwlU0VSVklDSU8gREUgQURNSU5JU1RSQUNJT04gVFJJQlVUQVJJQTEaMBgGA1UECwwRU0FULUlFUyBBdXRob3JpdHkxMjAwBgkqhkiG9w0BCQEWI3NlcnZpY2lvc2FsY29udHJpYnV5ZW50ZUBzYXQuZ29iLm14MSYwJAYDVQQJDB1Bdi4gSGlkYWxnbyA3NywgQ29sLiBHdWVycmVybzEOMAwGA1UEEQwFMDYzMDAxCzAJBgNVBAYTAk1YMQ0wCwYDVQQIDARDRE1YMRMwEQYDVQQHDApDVUFVSFRFTU9DMRUwEwYDVQQtEwxTQVQ5NzA3MDFOTjMxXDBaBgkqhkiG9w0BCQITTXJlc3BvbnNhYmxlOiBBRE1JTklTVFJBQ0lPTiBDRU5UUkFMIERFIFNFUlZJQ0lPUyBUUklCVVRBUklPUyBBTCBDT05UUklCVVlFTlRFMB4XDTIzMDcyNjE4MDQxNFoXDTI3MDcyNjE4MDQxNFowgfcxMzAxBgNVBAMTKkVYUEVSSUVOQ0lBIERFIElNUEFDVE9TIERJR0lUQUxFUyBTQSBERSBDVjEzMDEGA1UEKRMqRVhQRVJJRU5DSUEgREUgSU1QQUNUT1MgRElHSVRBTEVTIFNBIERFIENWMTMwMQYDVQQKEypFWFBFUklFTkNJQSBERSBJTVBBQ1RPUyBESUdJVEFMRVMgU0EgREUgQ1YxJTAjBgNVBC0THEVJRDE1MDUyMks4', 'NA', '581.03', 'MXN', '1', '674.00', 'I', '01', 'PUE', '76010', 'Xj9GQmYrrLq+0c/tNcuC9Y348qblEDjAQSQIczNEzVy72OSAyAkAjA5/FhC3a2XWlLyX2EyfjB2/AluqPC0uFXxuzaf5RwPEpoAARaPzMpILdwZcbUnuvO8kqHMygkM/s0E5Gzb59z35b4JyyeKLeGCqejDHDXXpOqXgPOe0RBU3mLvJ6MdUz4htbwm5jeYzWJMaWp2ZFpj0U7P/WlIVtPgG+cRs1FQJccHq/UM21V78VYHLq8qoP19umzITCjBrvpsGdVYlrRsCZTjxlpnQwTpkW+vA9ZwKyL3MLqRLWAaHAzIvmIbf0xOCER/+rs/mFmjOP0WTKueAPbydID9cUg==', '<?xml version=\"1.0\" encoding=\"utf-8\"?><cfdi:Comprobante xmlns:cfdi=\"http://www.sat.gob.mx/cfd/4\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" Version=\"4.0\" Serie=\"A\" Folio=\"LaptopFix Run-8112024-891\" Fecha=\"2024-11-08T14:26:01\" FormaPago=\"03\" NoCertificado=\"00001000000701282000\" Certificado=\"MIIGOjCCBCKgAwIBAgIUMDAwMDEwMDAwMDA3MDEyODIwMDAwDQYJKoZIhvcNAQELBQAwggGVMTUwMwYDVQQDDCxBQyBERUwgU0VSVklDSU8gREUgQURNSU5JU1RSQUNJT04gVFJJQlVUQVJJQTEuMCwGA1UECgwlU0VSVklDSU8gREUgQURNSU5JU1RSQUNJT04gVFJJQlVUQVJJQTEaMBgGA1UECwwRU0FULUlFUyBBdXRob3JpdHkxMjAwBgkqhkiG9w0BCQEWI3NlcnZpY2lvc2FsY29udHJpYnV5ZW50ZUBzYXQuZ29iLm14MSYwJAYDVQQJDB1Bdi4gSGlkYWxnbyA3NywgQ29sLiBHdWVycmVybzEOMAwGA1UEEQwFMDYzMDAxCzAJBgNVBAYTAk1YMQ0wCwYDVQQIDARDRE1YMRMwEQYDVQQHDApDVUFVSFRFTU9DMRUwEwYDVQQtEwxTQVQ5NzA3MDFOTjMxXDBaBgkqhkiG9w0BCQITTXJlc3BvbnNhYmxlOiBBRE1JTklTVFJBQ0lPTiBDRU5UUkFMIERFIFNFUlZJQ0lPUyBUUklCVVRBUklPUyBBTCBDT05UUklCVVlFTlRFMB4XDTIzMDcyNjE4MDQxNFoXDTI3MDcyNjE4MDQxNFowgfcxMzAxBgNVBAMTKkVYUEVSSUVOQ0lBIERFIElNUEFDVE9TIERJR0lUQUxFUyBTQSBERSBDVjEzMDEGA1UEKRMqRVhQRVJJRU5DSUEgREUgSU1QQUNUT1MgRElHSVRBTEVTIFNBIERFIENWMTMwMQYDVQQKEypFWFBFUklFTkNJQSBERSBJTVBBQ1RPUyBESUdJVEFMRVMgU0EgREUgQ1YxJTAjBgNVBC0THEVJRDE1MDUyMks4NSAvIFJBUkQ3OTA5MjE0SDYxHjAcBgNVBAUTFSAvIFJBUkQ3OTA5MjFIREZTU04xMTEPMA0GA1UECxMGVW5pZGFkMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAgSH94Q5N3i+MMroE/VZSG6koOv4sfLDJYazWU8VLjR+xnbrGrfPnT8MW36/HWVR7zLnxbO5pT+m/4qzSJN4H+BvE3WK5I4a6Dv8yxwT6upXQxqR0T/8Y5c6eCZNVikCRXnUSBvkzDrYXT4UNjH98qcF55Mn1Hk8X0hXgxoaN+jl9pmbb5LBPTrvwrLmiNN9krJ9zXokweCv6m67hWSFHcGxdy3/kOyInh0X4gS2QpqUWT4EjS6VdpSUB6qNmCk0sq6AUOdbFWWwY3CHWFC1rt9PQU7FLBbQZzMRRx4vfZ7RaWC2Ds8Re5PcSUN5fjjc7WByJdNbCESb0HFzVfKesMwIDAQABox0wGzAMBgNVHRMBAf8EAjAAMAsGA1UdDwQEAwIGwDANBgkqhkiG9w0BAQsFAAOCAgEAaA09Ld4OgoXrISnl1GhTDEz2rnJTxTBRQlScvF8vYIKv54ll9YZZNzToaIDBSaHk9oWgHgQ1WsfRxIbnY7jfRDUo9tec0VGmn5UtkR5JTWIxl8jpmhRw22x57aWGKH48UwKkUVC5l/EX8erLnEs5GKTUfaroJe6jWcXByuMv6xZscqx/F8JnIZs4ol++RKH2+tmxD85GZCSIZlfMxRnMC+vnnRwPU7jNlz1jBomvtzcMQ3LRxAKxL3/oVz3gwXALMp/sSP/wft0arkzPFB2LoobboaI5B8u0L4Nbatl23O0EOTT5V6im5wpGDPZuCTVbSwnJXNrQBSEA/ddLA/dL+xIOXDwpNu5ESrasokdxFV36QbpPpnGAnPQ7fMrFkTf7f0JHwBuWwPUZ7AEuDVLRbWzwebFV/3Y52VKKT4O/NFScBfmEywSQ5A3wBlLexgAAU+bGWJs5QWXO3vp11zh34qeTs+hFd/cXtt7CN68mJahQeIaccEYpfieajZtTBIUWmnDf03hyJVljrUteViFH8qPGOB7pqqG5k3YfFg+X6k9X1kNl0A6IA2FSuQBCztraJDOQimOhrahB7rxl6I1dTvHAy+ahxlISuazZOUQjaU+Kxp16pVH3wsdAlDhEIeb4u8etrRENGXIoWZvUaBfXQJwb/CF+L0HtLx0azAEenMM=\" CondicionesDePago=\"NA\" SubTotal=\"581.03\" Moneda=\"MXN\" TipoCambio=\"1\" Total=\"674.00\" TipoDeComprobante=\"I\" Exportacion=\"01\" MetodoPago=\"PUE\" LugarExpedicion=\"76010\" xsi:schemaLocation=\"http://www.sat.gob.mx/cfd/4 http://www.sat.gob.mx/sitio_internet/cfd/4/cfdv40.xsd\" Sello=\"Xj9GQmYrrLq+0c/tNcuC9Y348qblEDjAQSQIczNEzVy72OSAyAkAjA5/FhC3a2XWlLyX2EyfjB2/AluqPC0uFXxuzaf5RwPEpoAARaPzMpILdwZcbUnuvO8kqHMygkM/s0E5Gzb59z35b4JyyeKLeGCqejDHDXXpOqXgPOe0RBU3mLvJ6MdUz4htbwm5jeYzWJMaWp2ZFpj0U7P/WlIVtPgG+cRs1FQJccHq/UM21V78VYHLq8qoP19umzITCjBrvpsGdVYlrRsCZTjxlpnQwTpkW+vA9ZwKyL3MLqRLWAaHAzIvmIbf0xOCER/+rs/mFmjOP0WTKueAPbydID9cUg==\"><cfdi:Emisor Rfc=\"EID150522K85\" Nombre=\"EXPERIENCIA DE IMPACTOS DIGITALES\" RegimenFiscal=\"626\" /><cfdi:Receptor Rfc=\"RARD7909214H6\" Nombre=\"DAN JONATHAN RASO RIOS\" DomicilioFiscalReceptor=\"76140\" RegimenFiscalReceptor=\"612\" UsoCFDI=\"CP01\" /><cfdi:Conceptos><cfdi:Concepto ClaveProdServ=\"76111500\" NoIdentificacion=\"8\" Cantidad=\"1\" ClaveUnidad=\"E48\" Unidad=\"Servicio\" Descripcion=\"atencion servicio\" ValorUnitario=\"150.00\" Importe=\"150.00\" ObjetoImp=\"02\"><cfdi:Impuestos><cfdi:Traslados><cfdi:Traslado Base=\"150.00\" Impuesto=\"002\" TipoFactor=\"Tasa\" TasaOCuota=\"0.160000\" Importe=\"24.00\" /></cfdi:Traslados></cfdi:Impuestos></cfdi:Concepto><cfdi:Concepto ClaveProdServ=\"76111500\" NoIdentificacion=\"8\" Cantidad=\"1\" ClaveUnidad=\"E48\" Unidad=\"Servicio\" Descripcion=\"Instalación de Office,Reparación de display\" ValorUnitario=\"258.62\" Importe=\"258.62\" ObjetoImp=\"02\"><cfdi:Impuestos><cfdi:Traslados><cfdi:Traslado Base=\"258.62\" Impuesto=\"002\" TipoFactor=\"Tasa\" TasaOCuota=\"0.160000\" Importe=\"41.38\" /></cfdi:Traslados></cfdi:Impuestos></cfdi:Concepto><cfdi:Concepto ClaveProdServ=\"76111500\" NoIdentificacion=\"8\" Cantidad=\"1\" ClaveUnidad=\"E48\" Unidad=\"Servicio\" Descripcion=\"Disco duro\" ValorUnitario=\"172.41\" Importe=\"172.41\" ObjetoImp=\"02\"><cfdi:Impuestos><cfdi:Traslados><cfdi:Traslado Base=\"172.41\" Impuesto=\"002\" TipoFactor=\"Tasa\" TasaOCuota=\"0.160000\" Importe=\"27.59\" /></cfdi:Traslados></cfdi:Impuestos></cfdi:Concepto></cfdi:Conceptos><cfdi:Impuestos TotalImpuestosTrasladados=\"92.97\"><cfdi:Traslados><cfdi:Traslado Base=\"581.03\" Impuesto=\"002\" TipoFactor=\"Tasa\" TasaOCuota=\"0.160000\" Importe=\"92.97\" /></cfdi:Traslados></cfdi:Impuestos><cfdi:Complemento><tfd:TimbreFiscalDigital xsi:schemaLocation=\"http://www.sat.gob.mx/TimbreFiscalDigital http://www.sat.gob.mx/sitio_internet/cfd/TimbreFiscalDigital/TimbreFiscalDigitalv11.xsd\" Version=\"1.1\" UUID=\"8c3a9c3b-2455-4737-a939-d930f8f9fda3\" FechaTimbrado=\"2024-11-08T14:26:03\" RfcProvCertif=\"LSO1306189R5\" SelloCFD=\"Xj9GQmYrrLq+0c/tNcuC9Y348qblEDjAQSQIczNEzVy72OSAyAkAjA5/FhC3a2XWlLyX2EyfjB2/AluqPC0uFXxuzaf5RwPEpoAARaPzMpILdwZcbUnuvO8kqHMygkM/s0E5Gzb59z35b4JyyeKLeGCqejDHDXXpOqXgPOe0RBU3mLvJ6MdUz4htbwm5jeYzWJMaWp2ZFpj0U7P/WlIVtPgG+cRs1FQJccHq/UM21V78VYHLq8qoP19umzITCjBrvpsGdVYlrRsCZTjxlpnQwTpkW+vA9ZwKyL3MLqRLWAaHAzIvmIbf0xOCER/+rs/mFmjOP0WTKueAPbydID9cUg==\" NoCertificadoSAT=\"00001000000509846663\" SelloSAT=\"JinjhuJioS/jD1dAdgELAMo2IBMIwifvFG0dEdGUT13zkYh8UDrh9gC3m+JHpuFWJNP1kRBAp0GLsrhFxpKI/AkkOqC4oS1tOe2bjDRKBzPmCt6pRPkZjAskRzNBYm2ImDGVhbJe4hi0pqtCeNNV7DAJG4tHWn2OH/ztciXa6hgC3GZg8VoHrfzYC0DGi6FiwjqMDmeU6/mMCrvLTytv/n8PNH2+rpIK/V+c1fzmUnqpbEtUfp9EVtrA3wQaO4YAW1QTgt2FWAGHinJNkt8E+ZKS8NsPinPzGv5cxGR8rTNUGmcyY+tQHPKlR+gEY42hyHqEeyQsAK7MsiulKuvL0w==\" xmlns:tfd=\"http://www.sat.gob.mx/TimbreFiscalDigital\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" /></cfdi:Complemento></cfdi:Comprobante>', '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b2NTZXQgWy9QREYgL1RleHQgL0ltYWdlQiAvSW1hZ2VDIC9JbWFnZUldL0ZvbnQ8PC9GMSAyIDAgUi9GMiA1IDAgUj4+L1hPYmplY3Q8PC9pbWczIDcgMCBSL2ltZzIgNiAwIFIvaW1nMSA0IDAgUi9pbWcwIDMgMCBSPj4+Pi9QYXJlbnQgOSAwIFIvTWVkaWFCb3hbMCAwIDYxMiA3OTJdPj4KZW5kb2JqCjEwIDAgb2JqClsxIDAgUi9YWVogMCA4MDIgMF0KZW5kb2JqCjIgMCBvYmoKPDwvU3VidHlwZS9UeXBlMS9UeXBlL0ZvbnQvQmFzZUZvbnQvSGVsdmV0aWNhL0VuY29kaW5nL1dpbkFuc2lFbmNvZGluZz4+CmVuZG9iago1IDAgb2JqCjw8L1N1YnR5cGUvVHlwZTEvVHlwZS9Gb250L0Jhc2VGb250L0hlbHZldGljYS1Cb2xkL0VuY29kaW5nL1dpbkFuc2lFbmNvZGluZz4+CmVuZG9iago5IDAgb2JqCjw8L0tpZHNbMSAwIFJdL1R5cGUvUGFnZXMvQ291bnQgMS9JVFhUKDIuMS43KT4+CmVuZG9iagoxMSAwIG9iago8PC9OYW1lc1soSlJfUEFHRV9BTkNIT1JfMF8xKSAxMCAwIFJdPj4KZW5kb2JqCjEyIDAgb2JqCjw8L0Rlc3RzIDExIDAgUj4+CmVuZG9iagoxMyAwIG9iago8PC9OYW1lcyAxMiAwIFIvVHlwZS9DYXRhbG9nL1BhZ2VzIDkgMCBSL1ZpZXdlclByZWZlcmVuY2VzPDwvUHJpbnRTY2FsaW5nL0FwcERlZmF1bHQ+Pj4+CmVuZG9iagoxNCAwIG9iago8PC9Nb2REYXRlKEQ6MjAyNDExMDgxNDI2MDctMDYnMDAnKS9DcmVhdG9yKEphc3BlclJlcG9ydHMgTGlicmFyeSB2ZXJzaW9uIG51bGwpL0NyZWF0aW9uRGF0ZShEOjIwMjQxMTA4MTQyNjA3LTA2JzAwJykvUHJvZHVjZXIoaVRleHQgMi4xLjcgYnkgMVQzWFQpPj4KZW5kb2JqCnhyZWYKMCAxNQowMDAwMDAwMDAwIDY1NTM1IGYgCjAwMDAwNDM5NjYgMDAwMDAgbiAKMDAwMDA0NDMwOCAwMDAwMCBuIAowMDAwMDAwMDE1IDAwMDAwIG4gCjAwMDAwMDc2MDIgMDAwMDAgbiAKMDAwMDA0NDM5NiAwMDAwMCBuIAowMDAwMDM2ODY3IDAwMDAwIG4gCjAwMDAwMzcwOTIgMDAwMDAgbiAKMDAwMDA0MDE4MSAwMDAwMCBuIAowMDAwMDQ0NDg5IDAwMDAwIG4gCjAwMDAwNDQyNzIgMDAwMDAgbiAKMDAwMDA0NDU1MiAwMDAwMCBuIAowMDAwMDQ0NjA4IDAwMDAwIG4gCjAwMDAwNDQ2NDIgMDAwMDAgbiAKMDAwMDA0NDc0NyAwMDAwMCBuIAp0cmFpbGVyCjw8L0luZm8gMTQgMCBSL0lEIFs8OTU3NDc5NjAyZTdmOWQxNzQwMWIxZWJiMThiZThhMjE+PDk4OTE3MDY4ZDU1OWI5NzAwMDVlZjczNWZhMDNlOGYxPl0vUm9vdCAxMyAwIFIvU2l6ZSAxNT4+CnN0YXJ0eHJlZgo0NDkxNAolJUVPRgo=\n', 'RARD7909214H6', 'DAN JONATHAN RASO RIOS', '76140', '612', 'CP01');
INSERT INTO `factura` (`idFactura`, `Version`, `Serie`, `Folio`, `Fecha`, `FormaPago`, `NoCertificado`, `Certificado`, `CondicionesDePago`, `SubTotal`, `Moneda`, `TipoCambio`, `Total`, `TipoDeComprobante`, `Exportacion`, `MetodoPago`, `LugarExpedicion`, `Sello`, `PDF`, `XML`, `rfcReceptor`, `razonSocial`, `DomicilioFiscalReceptor`, `RegimenFiscalReceptor`, `UsoCFDI`) VALUES
(55, '4.0', 'A', 'LaptopFix Run-21112024-736', '2024-11-21 13:14:27', '03', '00001000000701282000', 'MIIGOjCCBCKgAwIBAgIUMDAwMDEwMDAwMDA3MDEyODIwMDAwDQYJKoZIhvcNAQELBQAwggGVMTUwMwYDVQQDDCxBQyBERUwgU0VSVklDSU8gREUgQURNSU5JU1RSQUNJT04gVFJJQlVUQVJJQTEuMCwGA1UECgwlU0VSVklDSU8gREUgQURNSU5JU1RSQUNJT04gVFJJQlVUQVJJQTEaMBgGA1UECwwRU0FULUlFUyBBdXRob3JpdHkxMjAwBgkqhkiG9w0BCQEWI3NlcnZpY2lvc2FsY29udHJpYnV5ZW50ZUBzYXQuZ29iLm14MSYwJAYDVQQJDB1Bdi4gSGlkYWxnbyA3NywgQ29sLiBHdWVycmVybzEOMAwGA1UEEQwFMDYzMDAxCzAJBgNVBAYTAk1YMQ0wCwYDVQQIDARDRE1YMRMwEQYDVQQHDApDVUFVSFRFTU9DMRUwEwYDVQQtEwxTQVQ5NzA3MDFOTjMxXDBaBgkqhkiG9w0BCQITTXJlc3BvbnNhYmxlOiBBRE1JTklTVFJBQ0lPTiBDRU5UUkFMIERFIFNFUlZJQ0lPUyBUUklCVVRBUklPUyBBTCBDT05UUklCVVlFTlRFMB4XDTIzMDcyNjE4MDQxNFoXDTI3MDcyNjE4MDQxNFowgfcxMzAxBgNVBAMTKkVYUEVSSUVOQ0lBIERFIElNUEFDVE9TIERJR0lUQUxFUyBTQSBERSBDVjEzMDEGA1UEKRMqRVhQRVJJRU5DSUEgREUgSU1QQUNUT1MgRElHSVRBTEVTIFNBIERFIENWMTMwMQYDVQQKEypFWFBFUklFTkNJQSBERSBJTVBBQ1RPUyBESUdJVEFMRVMgU0EgREUgQ1YxJTAjBgNVBC0THEVJRDE1MDUyMks4', 'NA', '129.31', 'MXN', '1', '150.00', 'I', '01', 'PUE', '76010', 'Mn0hhsM0zI5PgJK1xa3dRMLampisAoZuyG91pPXjXzJlub4XhNhKZ56+e4hqKNwCQoGxYhTK4TddRpk4ySvqipQkMFPL6b5gs3iyy8lDq6xNJ22Km++jrJqbZGX+m9msBjUQSVb9DkaNv1fk7vn6E0wGCKaqxWoZavklWr2YofpheVpktv/qZ/x+WHyQtNgV9o1uG+86I+ZR/5BzVoOLo/q5l+ITADfDjGNYMMhL9QLpcobAS/fAVHobSd23cEOO+SGHZeYWUVEJfm8CHKvWz4ySgaAIhXDng7LgqHuy5wOlmsCnli5e+NLquvIQ0Inpf86gFR6nNIUfxg8lRvVlDw==', '<?xml version=\"1.0\" encoding=\"utf-8\"?><cfdi:Comprobante xmlns:cfdi=\"http://www.sat.gob.mx/cfd/4\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" Version=\"4.0\" Serie=\"A\" Folio=\"LaptopFix Run-21112024-736\" Fecha=\"2024-11-21T13:14:27\" FormaPago=\"03\" NoCertificado=\"00001000000701282000\" Certificado=\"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\" CondicionesDePago=\"NA\" SubTotal=\"129.31\" Moneda=\"MXN\" TipoCambio=\"1\" Total=\"150.00\" TipoDeComprobante=\"I\" Exportacion=\"01\" MetodoPago=\"PUE\" LugarExpedicion=\"76010\" xsi:schemaLocation=\"http://www.sat.gob.mx/cfd/4 http://www.sat.gob.mx/sitio_internet/cfd/4/cfdv40.xsd\" Sello=\"Mn0hhsM0zI5PgJK1xa3dRMLampisAoZuyG91pPXjXzJlub4XhNhKZ56+e4hqKNwCQoGxYhTK4TddRpk4ySvqipQkMFPL6b5gs3iyy8lDq6xNJ22Km++jrJqbZGX+m9msBjUQSVb9DkaNv1fk7vn6E0wGCKaqxWoZavklWr2YofpheVpktv/qZ/x+WHyQtNgV9o1uG+86I+ZR/5BzVoOLo/q5l+ITADfDjGNYMMhL9QLpcobAS/fAVHobSd23cEOO+SGHZeYWUVEJfm8CHKvWz4ySgaAIhXDng7LgqHuy5wOlmsCnli5e+NLquvIQ0Inpf86gFR6nNIUfxg8lRvVlDw==\"><cfdi:Emisor Rfc=\"EID150522K85\" Nombre=\"EXPERIENCIA DE IMPACTOS DIGITALES\" RegimenFiscal=\"626\" /><cfdi:Receptor Rfc=\"RARD7909214H6\" Nombre=\"DAN JONATHAN RASO RIOS\" DomicilioFiscalReceptor=\"76140\" RegimenFiscalReceptor=\"612\" UsoCFDI=\"CP01\" /><cfdi:Conceptos><cfdi:Concepto ClaveProdServ=\"76111500\" NoIdentificacion=\"8\" Cantidad=\"1\" ClaveUnidad=\"E48\" Unidad=\"Servicio\" Descripcion=\"Diagnóstico\" ValorUnitario=\"129.31\" Importe=\"129.31\" ObjetoImp=\"02\"><cfdi:Impuestos><cfdi:Traslados><cfdi:Traslado Base=\"129.31\" Impuesto=\"002\" TipoFactor=\"Tasa\" TasaOCuota=\"0.160000\" Importe=\"20.69\" /></cfdi:Traslados></cfdi:Impuestos></cfdi:Concepto></cfdi:Conceptos><cfdi:Impuestos TotalImpuestosTrasladados=\"20.69\"><cfdi:Traslados><cfdi:Traslado Base=\"129.31\" Impuesto=\"002\" TipoFactor=\"Tasa\" TasaOCuota=\"0.160000\" Importe=\"20.69\" /></cfdi:Traslados></cfdi:Impuestos><cfdi:Complemento><tfd:TimbreFiscalDigital xsi:schemaLocation=\"http://www.sat.gob.mx/TimbreFiscalDigital http://www.sat.gob.mx/sitio_internet/cfd/TimbreFiscalDigital/TimbreFiscalDigitalv11.xsd\" Version=\"1.1\" UUID=\"0f7b9484-66dc-46b3-9348-ecaf33aa1bd3\" FechaTimbrado=\"2024-11-21T13:14:30\" RfcProvCertif=\"LSO1306189R5\" SelloCFD=\"Mn0hhsM0zI5PgJK1xa3dRMLampisAoZuyG91pPXjXzJlub4XhNhKZ56+e4hqKNwCQoGxYhTK4TddRpk4ySvqipQkMFPL6b5gs3iyy8lDq6xNJ22Km++jrJqbZGX+m9msBjUQSVb9DkaNv1fk7vn6E0wGCKaqxWoZavklWr2YofpheVpktv/qZ/x+WHyQtNgV9o1uG+86I+ZR/5BzVoOLo/q5l+ITADfDjGNYMMhL9QLpcobAS/fAVHobSd23cEOO+SGHZeYWUVEJfm8CHKvWz4ySgaAIhXDng7LgqHuy5wOlmsCnli5e+NLquvIQ0Inpf86gFR6nNIUfxg8lRvVlDw==\" NoCertificadoSAT=\"00001000000509846663\" SelloSAT=\"mhGD24oecXazwxNo7AI00GcU9I0dSwzE6jrBlPo/oKeYILQwpYkisFRDCA6gND1ubkyrhDN1rd/tFTEEP0ey4/ziP+bbLRnYtXLb+7ngHyY+7NzuoDBMPeQfjliTk1p53GkqKSFU33wxVPF5i/sdC74GpdE9D2VMgCQkpIZYGqGTx3HbwN+3YTbWLXzlalLU4T+hAbdBszj5i6uq8EdVMgWErNK4reoPU/+rNEG4SwJI7zmsFESXUanVOd/ab6tecvx+cNDFjth19U1d9Z/1BrDGoDSFuOC6Av5FQFoTZtYVfXim2ZZzCx2qRlj3B0JASUlGhvAWiwGW2I9JYvay7w==\" xmlns:tfd=\"http://www.sat.gob.mx/TimbreFiscalDigital\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" /></cfdi:Complemento></cfdi:Comprobante>', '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ZGluZz4+CmVuZG9iago1IDAgb2JqCjw8L1N1YnR5cGUvVHlwZTEvVHlwZS9Gb250L0Jhc2VGb250L0hlbHZldGljYS1Cb2xkL0VuY29kaW5nL1dpbkFuc2lFbmNvZGluZz4+CmVuZG9iago5IDAgb2JqCjw8L0tpZHNbMSAwIFJdL1R5cGUvUGFnZXMvQ291bnQgMS9JVFhUKDIuMS43KT4+CmVuZG9iagoxMSAwIG9iago8PC9OYW1lc1soSlJfUEFHRV9BTkNIT1JfMF8xKSAxMCAwIFJdPj4KZW5kb2JqCjEyIDAgb2JqCjw8L0Rlc3RzIDExIDAgUj4+CmVuZG9iagoxMyAwIG9iago8PC9OYW1lcyAxMiAwIFIvVHlwZS9DYXRhbG9nL1BhZ2VzIDkgMCBSL1ZpZXdlclByZWZlcmVuY2VzPDwvUHJpbnRTY2FsaW5nL0FwcERlZmF1bHQ+Pj4+CmVuZG9iagoxNCAwIG9iago8PC9Nb2REYXRlKEQ6MjAyNDExMjExMzE0MzQtMDYnMDAnKS9DcmVhdG9yKEphc3BlclJlcG9ydHMgTGlicmFyeSB2ZXJzaW9uIG51bGwpL0NyZWF0aW9uRGF0ZShEOjIwMjQxMTIxMTMxNDM0LTA2JzAwJykvUHJvZHVjZXIoaVRleHQgMi4xLjcgYnkgMVQzWFQpPj4KZW5kb2JqCnhyZWYKMCAxNQowMDAwMDAwMDAwIDY1NTM1IGYgCjAwMDAwNDM2ODQgMDAwMDAgbiAKMDAwMDA0NDAyNiAwMDAwMCBuIAowMDAwMDAwMDE1IDAwMDAwIG4gCjAwMDAwMDc2MDIgMDAwMDAgbiAKMDAwMDA0NDExNCAwMDAwMCBuIAowMDAwMDM2ODY3IDAwMDAwIG4gCjAwMDAwMzcwOTIgMDAwMDAgbiAKMDAwMDA0MDE4NiAwMDAwMCBuIAowMDAwMDQ0MjA3IDAwMDAwIG4gCjAwMDAwNDM5OTAgMDAwMDAgbiAKMDAwMDA0NDI3MCAwMDAwMCBuIAowMDAwMDQ0MzI2IDAwMDAwIG4gCjAwMDAwNDQzNjAgMDAwMDAgbiAKMDAwMDA0NDQ2NSAwMDAwMCBuIAp0cmFpbGVyCjw8L0luZm8gMTQgMCBSL0lEIFs8MDkwNTUzMWVmYzVhMTA4NDQ2NmZkODUxODUzODdiN2Q+PDQ1NThkMjY5NDEzZjViMjYyNGQwMWQzYmQ1Y2M5OTFiPl0vUm9vdCAxMyAwIFIvU2l6ZSAxNT4+CnN0YXJ0eHJlZgo0NDYzMgolJUVPRgo=\n', 'RARD7909214H6', 'DAN JONATHAN RASO RIOS', '76140', '612', 'CP01');
INSERT INTO `factura` (`idFactura`, `Version`, `Serie`, `Folio`, `Fecha`, `FormaPago`, `NoCertificado`, `Certificado`, `CondicionesDePago`, `SubTotal`, `Moneda`, `TipoCambio`, `Total`, `TipoDeComprobante`, `Exportacion`, `MetodoPago`, `LugarExpedicion`, `Sello`, `PDF`, `XML`, `rfcReceptor`, `razonSocial`, `DomicilioFiscalReceptor`, `RegimenFiscalReceptor`, `UsoCFDI`) VALUES
(56, '4.0', 'A', 'LaptopFix Run-26112024-924', '2024-11-26 12:38:48', '03', '00001000000701282000', 'MIIGOjCCBCKgAwIBAgIUMDAwMDEwMDAwMDA3MDEyODIwMDAwDQYJKoZIhvcNAQELBQAwggGVMTUwMwYDVQQDDCxBQyBERUwgU0VSVklDSU8gREUgQURNSU5JU1RSQUNJT04gVFJJQlVUQVJJQTEuMCwGA1UECgwlU0VSVklDSU8gREUgQURNSU5JU1RSQUNJT04gVFJJQlVUQVJJQTEaMBgGA1UECwwRU0FULUlFUyBBdXRob3JpdHkxMjAwBgkqhkiG9w0BCQEWI3NlcnZpY2lvc2FsY29udHJpYnV5ZW50ZUBzYXQuZ29iLm14MSYwJAYDVQQJDB1Bdi4gSGlkYWxnbyA3NywgQ29sLiBHdWVycmVybzEOMAwGA1UEEQwFMDYzMDAxCzAJBgNVBAYTAk1YMQ0wCwYDVQQIDARDRE1YMRMwEQYDVQQHDApDVUFVSFRFTU9DMRUwEwYDVQQtEwxTQVQ5NzA3MDFOTjMxXDBaBgkqhkiG9w0BCQITTXJlc3BvbnNhYmxlOiBBRE1JTklTVFJBQ0lPTiBDRU5UUkFMIERFIFNFUlZJQ0lPUyBUUklCVVRBUklPUyBBTCBDT05UUklCVVlFTlRFMB4XDTIzMDcyNjE4MDQxNFoXDTI3MDcyNjE4MDQxNFowgfcxMzAxBgNVBAMTKkVYUEVSSUVOQ0lBIERFIElNUEFDVE9TIERJR0lUQUxFUyBTQSBERSBDVjEzMDEGA1UEKRMqRVhQRVJJRU5DSUEgREUgSU1QQUNUT1MgRElHSVRBTEVTIFNBIERFIENWMTMwMQYDVQQKEypFWFBFUklFTkNJQSBERSBJTVBBQ1RPUyBESUdJVEFMRVMgU0EgREUgQ1YxJTAjBgNVBC0THEVJRDE1MDUyMks4', 'NA', '22.41', 'MXN', '1', '26.00', 'I', '01', 'PUE', '76010', 'cvoU819RVu2plxiKHRqT6+SPdvUhJ6emOMYIxMSrZGI1y3SznHdN3gbtaP6GEb1CV3jaT04eeXhcvVBp8j8OF9q990Qtr9BnvTdhBhpJfYXV0l1zleMyXE8258dcdPUdG4oyFgxUjY+rDNEm6PivfHJciSOECNj8YHtDoz7Ry8v+e8sx9Mjn7z2Imlyyv+sZPKQJhNrIYNRtyscYKJlAw32vQjLyYcuVq7LtMW852fORvEtc6HkGRHB5YMmK2BEK/+6cEEHfr9gtjHzumY2V9cztZybUGR0tHjaBuK8pprbwoEGLjRrI4XmcXouKaYAdpCLXk7OtuljOAEJaKwi2gg==', '<?xml version=\"1.0\" encoding=\"utf-8\"?><cfdi:Comprobante xmlns:cfdi=\"http://www.sat.gob.mx/cfd/4\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" Version=\"4.0\" Serie=\"A\" Folio=\"LaptopFix Run-26112024-924\" Fecha=\"2024-11-26T12:38:48\" FormaPago=\"03\" NoCertificado=\"00001000000701282000\" Certificado=\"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\" CondicionesDePago=\"NA\" SubTotal=\"22.41\" Moneda=\"MXN\" TipoCambio=\"1\" Total=\"26.00\" TipoDeComprobante=\"I\" Exportacion=\"01\" MetodoPago=\"PUE\" LugarExpedicion=\"76010\" xsi:schemaLocation=\"http://www.sat.gob.mx/cfd/4 http://www.sat.gob.mx/sitio_internet/cfd/4/cfdv40.xsd\" Sello=\"cvoU819RVu2plxiKHRqT6+SPdvUhJ6emOMYIxMSrZGI1y3SznHdN3gbtaP6GEb1CV3jaT04eeXhcvVBp8j8OF9q990Qtr9BnvTdhBhpJfYXV0l1zleMyXE8258dcdPUdG4oyFgxUjY+rDNEm6PivfHJciSOECNj8YHtDoz7Ry8v+e8sx9Mjn7z2Imlyyv+sZPKQJhNrIYNRtyscYKJlAw32vQjLyYcuVq7LtMW852fORvEtc6HkGRHB5YMmK2BEK/+6cEEHfr9gtjHzumY2V9cztZybUGR0tHjaBuK8pprbwoEGLjRrI4XmcXouKaYAdpCLXk7OtuljOAEJaKwi2gg==\"><cfdi:Emisor Rfc=\"EID150522K85\" Nombre=\"EXPERIENCIA DE IMPACTOS DIGITALES\" RegimenFiscal=\"626\" /><cfdi:Receptor Rfc=\"EID150522K85\" Nombre=\"EXPERIENCIA DE IMPACTOS DIGITALES\" DomicilioFiscalReceptor=\"76140\" RegimenFiscalReceptor=\"626\" UsoCFDI=\"G03\" /><cfdi:Conceptos><cfdi:Concepto ClaveProdServ=\"76111500\" NoIdentificacion=\"8\" Cantidad=\"1\" ClaveUnidad=\"E48\" Unidad=\"Servicio\" Descripcion=\"Diagnóstico\" ValorUnitario=\"8.62\" Importe=\"8.62\" ObjetoImp=\"02\"><cfdi:Impuestos><cfdi:Traslados><cfdi:Traslado Base=\"8.62\" Impuesto=\"002\" TipoFactor=\"Tasa\" TasaOCuota=\"0.160000\" Importe=\"1.38\" /></cfdi:Traslados></cfdi:Impuestos></cfdi:Concepto><cfdi:Concepto ClaveProdServ=\"76111500\" NoIdentificacion=\"8\" Cantidad=\"1\" ClaveUnidad=\"E48\" Unidad=\"Servicio\" Descripcion=\"Técnico domicilio\" ValorUnitario=\"13.79\" Importe=\"13.79\" ObjetoImp=\"02\"><cfdi:Impuestos><cfdi:Traslados><cfdi:Traslado Base=\"13.79\" Impuesto=\"002\" TipoFactor=\"Tasa\" TasaOCuota=\"0.160000\" Importe=\"2.21\" /></cfdi:Traslados></cfdi:Impuestos></cfdi:Concepto></cfdi:Conceptos><cfdi:Impuestos TotalImpuestosTrasladados=\"3.59\"><cfdi:Traslados><cfdi:Traslado Base=\"22.41\" Impuesto=\"002\" TipoFactor=\"Tasa\" TasaOCuota=\"0.160000\" Importe=\"3.59\" /></cfdi:Traslados></cfdi:Impuestos><cfdi:Complemento><tfd:TimbreFiscalDigital xsi:schemaLocation=\"http://www.sat.gob.mx/TimbreFiscalDigital http://www.sat.gob.mx/sitio_internet/cfd/TimbreFiscalDigital/TimbreFiscalDigitalv11.xsd\" Version=\"1.1\" UUID=\"fa49ccc6-088a-4ce3-b943-1964519603d1\" FechaTimbrado=\"2024-11-26T12:38:50\" RfcProvCertif=\"LSO1306189R5\" SelloCFD=\"cvoU819RVu2plxiKHRqT6+SPdvUhJ6emOMYIxMSrZGI1y3SznHdN3gbtaP6GEb1CV3jaT04eeXhcvVBp8j8OF9q990Qtr9BnvTdhBhpJfYXV0l1zleMyXE8258dcdPUdG4oyFgxUjY+rDNEm6PivfHJciSOECNj8YHtDoz7Ry8v+e8sx9Mjn7z2Imlyyv+sZPKQJhNrIYNRtyscYKJlAw32vQjLyYcuVq7LtMW852fORvEtc6HkGRHB5YMmK2BEK/+6cEEHfr9gtjHzumY2V9cztZybUGR0tHjaBuK8pprbwoEGLjRrI4XmcXouKaYAdpCLXk7OtuljOAEJaKwi2gg==\" NoCertificadoSAT=\"00001000000509846663\" SelloSAT=\"P1lb5A2WIvGYIRuyloE21dFfziuvNuADTJ4y5XYn5/GsMA0xOA5d1nsUoF+Ot+xVbnCmp2i21U0pv8jInwamkvF+r0+94qZvlb2o1XxZ3QZ7U/mXeNY5+j9MXKPvpVA9+FVyStgyJCNHYDGpcn+0AYuAeAOdf4SaW4zc7F4PABYNlHxSs9EcPkS7t3h4g8knM3RYVsuV50kA3e5jPrx3I8cMHfZ9xMjWWgGO+KEMMqaUYhswHzxi9pef3I2JQq40W0DoBXpTMH7naUQzyuycwwk7zFCx0WopE8yO5jhAFIngz32x3gNV616iflFSn/FAppxU+wHLoCbStPAbRooLFA==\" xmlns:tfd=\"http://www.sat.gob.mx/TimbreFiscalDigital\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" /></cfdi:Complemento></cfdi:Comprobante>', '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V2luQW5zaUVuY29kaW5nPj4KZW5kb2JqCjUgMCBvYmoKPDwvU3VidHlwZS9UeXBlMS9UeXBlL0ZvbnQvQmFzZUZvbnQvSGVsdmV0aWNhLUJvbGQvRW5jb2RpbmcvV2luQW5zaUVuY29kaW5nPj4KZW5kb2JqCjkgMCBvYmoKPDwvS2lkc1sxIDAgUl0vVHlwZS9QYWdlcy9Db3VudCAxL0lUWFQoMi4xLjcpPj4KZW5kb2JqCjExIDAgb2JqCjw8L05hbWVzWyhKUl9QQUdFX0FOQ0hPUl8wXzEpIDEwIDAgUl0+PgplbmRvYmoKMTIgMCBvYmoKPDwvRGVzdHMgMTEgMCBSPj4KZW5kb2JqCjEzIDAgb2JqCjw8L05hbWVzIDEyIDAgUi9UeXBlL0NhdGFsb2cvUGFnZXMgOSAwIFIvVmlld2VyUHJlZmVyZW5jZXM8PC9QcmludFNjYWxpbmcvQXBwRGVmYXVsdD4+Pj4KZW5kb2JqCjE0IDAgb2JqCjw8L01vZERhdGUoRDoyMDI0MTEyNjEyMzg1My0wNicwMCcpL0NyZWF0b3IoSmFzcGVyUmVwb3J0cyBMaWJyYXJ5IHZlcnNpb24gbnVsbCkvQ3JlYXRpb25EYXRlKEQ6MjAyNDExMjYxMjM4NTMtMDYnMDAnKS9Qcm9kdWNlcihpVGV4dCAyLjEuNyBieSAxVDNYVCk+PgplbmRvYmoKeHJlZgowIDE1CjAwMDAwMDAwMDAgNjU1MzUgZiAKMDAwMDA0MzY5NSAwMDAwMCBuIAowMDAwMDQ0MDM3IDAwMDAwIG4gCjAwMDAwMDAwMTUgMDAwMDAgbiAKMDAwMDAwNzYwMiAwMDAwMCBuIAowMDAwMDQ0MTI1IDAwMDAwIG4gCjAwMDAwMzY4NjcgMDAwMDAgbiAKMDAwMDAzNzA5MiAwMDAwMCBuIAowMDAwMDQwMTI5IDAwMDAwIG4gCjAwMDAwNDQyMTggMDAwMDAgbiAKMDAwMDA0NDAwMSAwMDAwMCBuIAowMDAwMDQ0MjgxIDAwMDAwIG4gCjAwMDAwNDQzMzcgMDAwMDAgbiAKMDAwMDA0NDM3MSAwMDAwMCBuIAowMDAwMDQ0NDc2IDAwMDAwIG4gCnRyYWlsZXIKPDwvSW5mbyAxNCAwIFIvSUQgWzxjNWU4OTdlODk1NDBhZmEwNzU4ZTJkZWIxNjZlNjlhZD48NDJmNzNhMjMzNDA4MjUzZDlmMTcwN2Y5NTBkZmVjYjg+XS9Sb290IDEzIDAgUi9TaXplIDE1Pj4Kc3RhcnR4cmVmCjQ0NjQzCiUlRU9GCg==\n', 'EID150522K85', 'EXPERIENCIA DE IMPACTOS DIGITALES', '76140', '626', 'G03');
INSERT INTO `factura` (`idFactura`, `Version`, `Serie`, `Folio`, `Fecha`, `FormaPago`, `NoCertificado`, `Certificado`, `CondicionesDePago`, `SubTotal`, `Moneda`, `TipoCambio`, `Total`, `TipoDeComprobante`, `Exportacion`, `MetodoPago`, `LugarExpedicion`, `Sello`, `PDF`, `XML`, `rfcReceptor`, `razonSocial`, `DomicilioFiscalReceptor`, `RegimenFiscalReceptor`, `UsoCFDI`) VALUES
(57, '4.0', 'A', 'LaptopFix Run-3122024-928', '2024-12-03 09:00:06', '03', '00001000000701282000', 'MIIGOjCCBCKgAwIBAgIUMDAwMDEwMDAwMDA3MDEyODIwMDAwDQYJKoZIhvcNAQELBQAwggGVMTUwMwYDVQQDDCxBQyBERUwgU0VSVklDSU8gREUgQURNSU5JU1RSQUNJT04gVFJJQlVUQVJJQTEuMCwGA1UECgwlU0VSVklDSU8gREUgQURNSU5JU1RSQUNJT04gVFJJQlVUQVJJQTEaMBgGA1UECwwRU0FULUlFUyBBdXRob3JpdHkxMjAwBgkqhkiG9w0BCQEWI3NlcnZpY2lvc2FsY29udHJpYnV5ZW50ZUBzYXQuZ29iLm14MSYwJAYDVQQJDB1Bdi4gSGlkYWxnbyA3NywgQ29sLiBHdWVycmVybzEOMAwGA1UEEQwFMDYzMDAxCzAJBgNVBAYTAk1YMQ0wCwYDVQQIDARDRE1YMRMwEQYDVQQHDApDVUFVSFRFTU9DMRUwEwYDVQQtEwxTQVQ5NzA3MDFOTjMxXDBaBgkqhkiG9w0BCQITTXJlc3BvbnNhYmxlOiBBRE1JTklTVFJBQ0lPTiBDRU5UUkFMIERFIFNFUlZJQ0lPUyBUUklCVVRBUklPUyBBTCBDT05UUklCVVlFTlRFMB4XDTIzMDcyNjE4MDQxNFoXDTI3MDcyNjE4MDQxNFowgfcxMzAxBgNVBAMTKkVYUEVSSUVOQ0lBIERFIElNUEFDVE9TIERJR0lUQUxFUyBTQSBERSBDVjEzMDEGA1UEKRMqRVhQRVJJRU5DSUEgREUgSU1QQUNUT1MgRElHSVRBTEVTIFNBIERFIENWMTMwMQYDVQQKEypFWFBFUklFTkNJQSBERSBJTVBBQ1RPUyBESUdJVEFMRVMgU0EgREUgQ1YxJTAjBgNVBC0THEVJRDE1MDUyMks4', 'NA', '8.62', 'MXN', '1', '10.00', 'I', '01', 'PUE', '76010', 'BTmTxb8ON+fxauIBOznJa0AKN08JsLFyt58XhTs5hREh6o/tD9G35lENUkS6VGHweMx46dpY07rDjQaRurVtScq7v90bwnZ207uPs3wARaEs6aO3AmJ1nFtTeD76VAp7M5QXt4AOX7LyvT2nRUe9qkm9JfCGD6yGMUdKGFm/l6Ti1n9whm5Ycb2npsB4oOvq18qpDzFCPldXme6KMTGHAXt5al4XbAETGFSHn32F4I1+3Jr13nOK2FhEjMDRpx+ZYrsER6t3sT0p1oJ+CvgS8B4IE9MjmXH0FWbBhBkJ+8TTPUdKvRIGAtL3DBFstnT1ay03Ive3aBUqFb1ZQXYkUg==', '<?xml version=\"1.0\" encoding=\"utf-8\"?><cfdi:Comprobante xmlns:cfdi=\"http://www.sat.gob.mx/cfd/4\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" Version=\"4.0\" Serie=\"A\" Folio=\"LaptopFix Run-3122024-928\" Fecha=\"2024-12-03T09:00:06\" FormaPago=\"03\" NoCertificado=\"00001000000701282000\" Certificado=\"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\" CondicionesDePago=\"NA\" SubTotal=\"8.62\" Moneda=\"MXN\" TipoCambio=\"1\" Total=\"10.00\" TipoDeComprobante=\"I\" Exportacion=\"01\" MetodoPago=\"PUE\" LugarExpedicion=\"76010\" xsi:schemaLocation=\"http://www.sat.gob.mx/cfd/4 http://www.sat.gob.mx/sitio_internet/cfd/4/cfdv40.xsd\" Sello=\"BTmTxb8ON+fxauIBOznJa0AKN08JsLFyt58XhTs5hREh6o/tD9G35lENUkS6VGHweMx46dpY07rDjQaRurVtScq7v90bwnZ207uPs3wARaEs6aO3AmJ1nFtTeD76VAp7M5QXt4AOX7LyvT2nRUe9qkm9JfCGD6yGMUdKGFm/l6Ti1n9whm5Ycb2npsB4oOvq18qpDzFCPldXme6KMTGHAXt5al4XbAETGFSHn32F4I1+3Jr13nOK2FhEjMDRpx+ZYrsER6t3sT0p1oJ+CvgS8B4IE9MjmXH0FWbBhBkJ+8TTPUdKvRIGAtL3DBFstnT1ay03Ive3aBUqFb1ZQXYkUg==\"><cfdi:Emisor Rfc=\"EID150522K85\" Nombre=\"EXPERIENCIA DE IMPACTOS DIGITALES\" RegimenFiscal=\"626\" /><cfdi:Receptor Rfc=\"EID150522K85\" Nombre=\"EXPERIENCIA DE IMPACTOS DIGITALES\" DomicilioFiscalReceptor=\"76140\" RegimenFiscalReceptor=\"626\" UsoCFDI=\"G03\" /><cfdi:Conceptos><cfdi:Concepto ClaveProdServ=\"76111500\" NoIdentificacion=\"8\" Cantidad=\"1\" ClaveUnidad=\"E48\" Unidad=\"Servicio\" Descripcion=\"Diagnóstico\" ValorUnitario=\"8.62\" Importe=\"8.62\" ObjetoImp=\"02\"><cfdi:Impuestos><cfdi:Traslados><cfdi:Traslado Base=\"8.62\" Impuesto=\"002\" TipoFactor=\"Tasa\" TasaOCuota=\"0.160000\" Importe=\"1.38\" /></cfdi:Traslados></cfdi:Impuestos></cfdi:Concepto></cfdi:Conceptos><cfdi:Impuestos TotalImpuestosTrasladados=\"1.38\"><cfdi:Traslados><cfdi:Traslado Base=\"8.62\" Impuesto=\"002\" TipoFactor=\"Tasa\" TasaOCuota=\"0.160000\" Importe=\"1.38\" /></cfdi:Traslados></cfdi:Impuestos><cfdi:Complemento><tfd:TimbreFiscalDigital xsi:schemaLocation=\"http://www.sat.gob.mx/TimbreFiscalDigital http://www.sat.gob.mx/sitio_internet/cfd/TimbreFiscalDigital/TimbreFiscalDigitalv11.xsd\" Version=\"1.1\" UUID=\"0954b7a2-f661-44a6-9efd-f9a5cddf02d2\" FechaTimbrado=\"2024-12-03T09:00:09\" RfcProvCertif=\"LSO1306189R5\" SelloCFD=\"BTmTxb8ON+fxauIBOznJa0AKN08JsLFyt58XhTs5hREh6o/tD9G35lENUkS6VGHweMx46dpY07rDjQaRurVtScq7v90bwnZ207uPs3wARaEs6aO3AmJ1nFtTeD76VAp7M5QXt4AOX7LyvT2nRUe9qkm9JfCGD6yGMUdKGFm/l6Ti1n9whm5Ycb2npsB4oOvq18qpDzFCPldXme6KMTGHAXt5al4XbAETGFSHn32F4I1+3Jr13nOK2FhEjMDRpx+ZYrsER6t3sT0p1oJ+CvgS8B4IE9MjmXH0FWbBhBkJ+8TTPUdKvRIGAtL3DBFstnT1ay03Ive3aBUqFb1ZQXYkUg==\" NoCertificadoSAT=\"00001000000509846663\" SelloSAT=\"FncjAhWQq8L20d3Y/DnPtkuU2kpfnMJwbawcxOyc8V+2broNfuvjYkL1zozCCXHXMXmxWTBBfzDdwEG1e/d3cvXCM+lYV+4GTqy2Jw/k28/SnImMheviabc6LpHedlbZQ1lns+LNEYcG8GcC5qFimBnlF+iMmHfsJLjPLmZsM+AaexcOSMl0U/03zpjG5uq+tTE1Klm7wYT/w6jvcaRgWPhQMFU29fvtLALTbqJIbKD50CiwY9lOrNJKf+wkTHKSCPOaWMEGrZqAcf1f+dXEhjExz2RH3+8W+OmDiaPfvgmThNxUdYaPHFLd7OmxDmTOJk+F36ijVQbDSgFMWzjIjA==\" xmlns:tfd=\"http://www.sat.gob.mx/TimbreFiscalDigital\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" /></cfdi:Complemento></cfdi:Comprobante>', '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ZS9Gb250L0Jhc2VGb250L0hlbHZldGljYS1Cb2xkL0VuY29kaW5nL1dpbkFuc2lFbmNvZGluZz4+CmVuZG9iago5IDAgb2JqCjw8L0tpZHNbMSAwIFJdL1R5cGUvUGFnZXMvQ291bnQgMS9JVFhUKDIuMS43KT4+CmVuZG9iagoxMSAwIG9iago8PC9OYW1lc1soSlJfUEFHRV9BTkNIT1JfMF8xKSAxMCAwIFJdPj4KZW5kb2JqCjEyIDAgb2JqCjw8L0Rlc3RzIDExIDAgUj4+CmVuZG9iagoxMyAwIG9iago8PC9OYW1lcyAxMiAwIFIvVHlwZS9DYXRhbG9nL1BhZ2VzIDkgMCBSL1ZpZXdlclByZWZlcmVuY2VzPDwvUHJpbnRTY2FsaW5nL0FwcERlZmF1bHQ+Pj4+CmVuZG9iagoxNCAwIG9iago8PC9Nb2REYXRlKEQ6MjAyNDEyMDMwOTAwMTMtMDYnMDAnKS9DcmVhdG9yKEphc3BlclJlcG9ydHMgTGlicmFyeSB2ZXJzaW9uIG51bGwpL0NyZWF0aW9uRGF0ZShEOjIwMjQxMjAzMDkwMDEzLTA2JzAwJykvUHJvZHVjZXIoaVRleHQgMi4xLjcgYnkgMVQzWFQpPj4KZW5kb2JqCnhyZWYKMCAxNQowMDAwMDAwMDAwIDY1NTM1IGYgCjAwMDAwNDM2NDIgMDAwMDAgbiAKMDAwMDA0Mzk4NCAwMDAwMCBuIAowMDAwMDAwMDE1IDAwMDAwIG4gCjAwMDAwMDc2MDIgMDAwMDAgbiAKMDAwMDA0NDA3MiAwMDAwMCBuIAowMDAwMDM2ODY3IDAwMDAwIG4gCjAwMDAwMzcwOTIgMDAwMDAgbiAKMDAwMDA0MDIyOCAwMDAwMCBuIAowMDAwMDQ0MTY1IDAwMDAwIG4gCjAwMDAwNDM5NDggMDAwMDAgbiAKMDAwMDA0NDIyOCAwMDAwMCBuIAowMDAwMDQ0Mjg0IDAwMDAwIG4gCjAwMDAwNDQzMTggMDAwMDAgbiAKMDAwMDA0NDQyMyAwMDAwMCBuIAp0cmFpbGVyCjw8L0luZm8gMTQgMCBSL0lEIFs8NDQ0ODdjOGNlNmQ1OTg0MDJhN2NkMjZmZWYyNWQ4ODc+PGZjMjEwMTdkMjNhYTgyYzI2ZDc3ZjYxMDY1YmY0MDQ0Pl0vUm9vdCAxMyAwIFIvU2l6ZSAxNT4+CnN0YXJ0eHJlZgo0NDU5MAolJUVPRgo=\n', 'EID150522K85', 'EXPERIENCIA DE IMPACTOS DIGITALES', '76140', '626', 'G03');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `faqs`
--

CREATE TABLE `faqs` (
  `id` int(11) NOT NULL,
  `question` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `answer` text COLLATE utf8_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Volcado de datos para la tabla `faqs`
--

INSERT INTO `faqs` (`id`, `question`, `answer`) VALUES
(4, '¿Qué es Laptop FIX Run?', 'Laptop FIX Run es una aplicación móvil que te permite solicitar soporte técnico para tu computadora a domicilio, con la opción de asistencia a través de inteligencia artificial (IA) o la visita de un técnico profesional directamente a tu puerta.'),
(5, '¿Es seguro pagar en su app?', 'Sí, nuestra app usa tecnología de encriptación avanzada a través de Stripe para proteger tus datos y cumple con las normas de seguridad más estrictas, para que tus pagos sean totalmente seguros. '),
(6, '¿Qué tipos de problemas pueden resolver?', 'Ofrecemos soporte para una amplia gama de problemas, incluyendo reparación de hardware, problemas de software, eliminación de virus, optimización del rendimiento, instalación de programas, y más.'),
(7, '¿La aplicación ofrece soporte en línea?', 'Sí, además del soporte a domicilio, puedes optar por asistencia en línea con la ayuda de nuestra IA avanzada.'),
(8, '¿Cómo agendo una cita para soporte técnico?', 'Simplemente selecciona el tipo de problema, ingresa tus detalles y elige una fecha y hora conveniente. Recibirás una confirmación una vez que el técnico esté asignado.'),
(9, '¿Qué métodos de pago aceptan?', 'Aceptamos pagos mediante tarjetas de crédito, débito y transferencias bancarias. El técnico no le pedirá ningun pago , todo se maneja desde la app.'),
(10, '¿Cuánto tiempo tarda en llegar el técnico?', 'El tiempo de llegada depende de tu ubicación y la disponibilidad de técnicos en tu área. Normalmente, podemos programar una visita en un plazo de 24 a 48 horas.'),
(11, '¿Ofrecen garantía por los servicios prestados?', 'Sí, todos nuestros servicios incluyen una garantía. Si el problema persiste después del servicio, volveremos a revisarlo sin costo adicional.'),
(12, '¿Cómo contacto al servicio al cliente?', 'Puedes contactar a nuestro equipo de soporte a través del  correo  electrónico o llamando a nuestra línea de atención al cliente.'),
(13, '¿Cómo garantizan la seguridad de mis datos?', 'Priorizamos la seguridad de tus datos, utilizando cifrado de extremo a extremo y cumpliendo con todas las regulaciones de privacidad vigentes.'),
(14, '¿Los técnicos están certificados?', 'Sí, todos nuestros técnicos están certificados y tienen amplia experiencia en soporte técnico de computadoras.'),
(15, '¿Puedo confiar en que los técnicos que envían son seguros?', 'Realizamos una rigurosa verificación de antecedentes y formación para todos nuestros técnicos, asegurando un servicio confiable y profesional.'),
(16, '¿Cómo funciona la solicitud de servicio a domicilio?', 'Puedes seleccionar el tipo de problema que tiene tu computadora, elegir la fecha y hora preferida para la visita, y un técnico certificado se dirigirá a tu domicilio para resolver el problema.');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `favoritos_empleado`
--

CREATE TABLE `favoritos_empleado` (
  `id_usuario` int(11) NOT NULL,
  `id_empleado` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `favoritos_servicio`
--

CREATE TABLE `favoritos_servicio` (
  `id_favorito` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_servicio` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Volcado de datos para la tabla `favoritos_servicio`
--

INSERT INTO `favoritos_servicio` (`id_favorito`, `id_usuario`, `id_servicio`) VALUES
(347, 114, 14),
(348, 101, 1),
(567, 120, 12),
(570, 121, 14),
(573, 1, 3),
(574, 1, 11),
(575, 1, 12),
(577, 137, 11),
(578, 139, 1),
(579, 139, 12),
(580, 137, 12),
(582, 137, 1),
(617, 139, 2),
(618, 139, 3),
(628, 4, 14),
(645, 4, 1),
(647, 93, 2),
(649, 93, 1),
(651, 159, 1),
(652, 259, 12),
(664, 390, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `favoritos_tecnico`
--

CREATE TABLE `favoritos_tecnico` (
  `id_favorito` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_tecnico` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Volcado de datos para la tabla `favoritos_tecnico`
--

INSERT INTO `favoritos_tecnico` (`id_favorito`, `id_usuario`, `id_tecnico`) VALUES
(434, 120, 37),
(443, 139, 132),
(463, 159, 152),
(464, 37, 26),
(465, 176, 37),
(476, 4, 37),
(477, 4, 125),
(480, 93, 37),
(481, 93, 26),
(482, 253, 132),
(483, 259, 37),
(484, 259, 125),
(485, 159, 37),
(491, 93, 125);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ingresos`
--

CREATE TABLE `ingresos` (
  `id_ingreso` int(11) NOT NULL,
  `concepto` varchar(100) DEFAULT NULL,
  `monto` decimal(10,2) DEFAULT NULL,
  `fecha` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `comprobante_url` varchar(100) DEFAULT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `id_sucursal` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `logestatus`
--

CREATE TABLE `logestatus` (
  `id_log` int(11) NOT NULL,
  `id_orden` int(11) NOT NULL,
  `id_estatus` int(11) DEFAULT NULL,
  `fecha` datetime DEFAULT CURRENT_TIMESTAMP,
  `descripcion` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `logestatus`
--

INSERT INTO `logestatus` (`id_log`, `id_orden`, `id_estatus`, `fecha`, `descripcion`) VALUES
(61, 50, 1, '2024-04-09 16:35:49', 'Se ha registrado la orden'),
(65, 51, 1, '2024-04-11 15:47:53', 'Se ha registrado la orden'),
(66, 52, 1, '2024-04-11 15:49:00', 'Se ha registrado la orden'),
(67, 53, 1, '2024-04-12 11:10:00', 'Se ha registrado la orden'),
(68, 53, 1, '2024-04-12 11:38:57', 'El técnico (No. 1) Gera tomo la orden'),
(80, 56, 1, '2024-04-18 10:04:13', 'Se ha registrado la orden'),
(91, 53, 6, '2024-04-24 14:48:21', 'Técnico va por el equipo: .'),
(117, 90, 1, '2024-05-07 12:48:53', 'Se ha registrado la orden'),
(143, 100, 1, '2024-05-14 17:31:37', 'Se ha registrado la orden'),
(150, 105, 1, '2024-05-20 10:17:31', 'Se ha registrado la orden'),
(152, 107, 1, '2024-05-30 11:24:49', 'Se ha registrado la orden'),
(153, 107, 2, '2024-05-31 13:02:41', 'Técnico va por el equipo: Cambio de disco duro a solido'),
(154, 107, 4, '2024-06-04 14:53:15', 'Técnico va por el equipo: .'),
(155, 107, 6, '2024-06-04 14:54:20', 'Técnico va por el equipo: Ya se entregó'),
(221, 209, 1, '2024-06-21 09:45:07', 'Se ha registrado la orden'),
(452, 693, 1, '2024-07-29 11:35:44', 'Se ha registrado la orden'),
(460, 694, 1, '2024-07-31 16:26:14', 'Se ha registrado la orden'),
(479, 694, 1, '2024-08-07 14:13:32', 'El major asignó la orden a la sucursal 1 con el empleado (No. 2) Dan Jonathan Raso Ríos Rios'),
(480, 698, 1, '2024-08-07 14:17:20', 'Se ha registrado la orden'),
(481, 693, 1, '2024-08-07 17:09:03', 'El major asignó la orden a la sucursal 3 con el empleado (No. 6) Emilio Sánchez Juarez '),
(517, 703, 1, '2024-08-09 10:19:01', 'Se ha registrado la orden'),
(518, 704, 1, '2024-08-09 17:06:44', 'El técnico (No. 31) Ilie Raso tomo la orden'),
(520, 704, 2, '2024-08-09 17:07:28', 'El técnico inició la orden'),
(521, 704, 3, '2024-08-09 17:07:57', 'El técnico asignó al empleado (No. 31) Ilie Raso para recoger el equipo'),
(522, 704, 2, '2024-08-09 17:08:20', 'El técnico inició la orden'),
(523, 704, 6, '2024-08-09 17:08:55', 'El técnico finalizó la orden'),
(524, 705, 1, '2024-08-09 17:12:19', 'El técnico (No. 31) Ilie Raso tomo la orden'),
(525, 705, 2, '2024-08-09 17:12:29', 'El técnico inició la orden'),
(526, 705, 3, '2024-08-09 17:13:07', 'El técnico asignó al empleado (No. 31) Ilie Raso para recoger el equipo'),
(527, 705, 2, '2024-08-09 17:14:00', 'El técnico inició la orden'),
(528, 705, 6, '2024-08-09 17:14:10', 'El técnico finalizó la orden'),
(529, 706, 1, '2024-08-09 17:17:23', 'El técnico (No. 31) Ilie Raso tomo la orden'),
(530, 706, 2, '2024-08-09 17:17:55', 'El técnico inició la orden'),
(531, 706, 3, '2024-08-09 17:18:05', 'El técnico asignó al empleado (No. 31) Ilie Raso para recoger el equipo'),
(532, 706, 6, '2024-08-09 17:24:28', 'El técnico finalizó la orden'),
(533, 707, 1, '2024-08-09 17:26:13', 'El técnico (No. 31) Ilie Raso tomo la orden'),
(534, 707, 2, '2024-08-09 17:26:26', 'El técnico inició la orden'),
(535, 708, 1, '2024-08-09 17:29:59', 'El técnico (No. 31) Ilie Raso tomo la orden'),
(536, 708, 2, '2024-08-09 17:30:31', 'El técnico inició la orden'),
(537, 708, 3, '2024-08-09 17:30:37', 'El técnico asignó al empleado (No. 31) Ilie Raso para recoger el equipo'),
(544, 708, 2, '2024-08-09 17:33:39', 'El técnico inició la orden'),
(545, 708, 6, '2024-08-09 17:34:47', 'El técnico finalizó la orden'),
(546, 709, 1, '2024-08-10 13:39:00', 'El técnico (No. 30) Karla Raso tomo la orden'),
(547, 709, 2, '2024-08-10 13:39:18', 'El técnico inició la orden'),
(548, 709, 3, '2024-08-10 13:40:37', 'El técnico asignó al empleado (No. 30) Karla Raso para recoger el equipo'),
(549, 709, 6, '2024-08-10 13:41:06', 'El técnico finalizó la orden'),
(550, 710, 1, '2024-08-10 14:08:31', 'El técnico (No. 6) Emilio Sánchez Juarez  tomo la orden'),
(555, 718, 1, '2024-08-12 18:23:58', 'Se ha registrado la orden'),
(560, 721, 1, '2024-08-15 10:44:44', 'Se ha registrado la orden'),
(561, 721, 2, '2024-08-15 10:48:41', 'El técnico inició la orden'),
(579, 698, 2, '2024-08-19 14:49:40', 'El técnico inició la orden'),
(648, 721, 3, '2024-08-21 11:46:48', 'El técnico asignó al empleado (No. 30) Karla Raso para recoger el equipo'),
(649, 721, 5, '2024-08-21 11:46:54', 'El técnico se tomó un descanso, se le avisará cuando continúe'),
(650, 710, 2, '2024-08-21 11:47:22', 'El técnico inició la orden'),
(652, 710, 3, '2024-08-21 11:47:39', 'El técnico asignó al empleado (No. 6) Emilio Sánchez Juarez  para recoger el equipo'),
(654, 721, 6, '2024-08-21 11:48:03', 'El técnico finalizó la orden'),
(656, 710, 2, '2024-08-21 11:49:05', 'El técnico inició la orden'),
(657, 710, 5, '2024-08-21 11:49:59', 'El técnico se tomó un descanso, se le avisará cuando continúe'),
(658, 710, 4, '2024-08-21 11:50:21', 'El técnico está en proceso de reparación'),
(659, 710, 6, '2024-08-21 11:50:34', 'El técnico finalizó la orden'),
(672, 693, 17, '2024-08-21 12:12:12', 'El técnico (No. 6) Emilio Sánchez Juarez rechazo la orden: '),
(676, 761, 1, '2024-08-21 12:31:58', 'El técnico (No. 40) Karla Raso Arreola tomo la orden'),
(677, 761, 2, '2024-08-21 12:32:36', 'El técnico inició la orden'),
(678, 761, 5, '2024-08-21 12:33:10', 'El técnico se tomó un descanso, se le avisará cuando continúe'),
(679, 761, 4, '2024-08-21 12:33:35', 'El técnico está en proceso de reparación'),
(680, 761, 6, '2024-08-21 12:33:43', 'El técnico finalizó la orden'),
(681, 693, 1, '2024-08-21 12:35:01', 'El técnico (No. 39) Emilio Sanchez tomo la orden'),
(687, 762, 1, '2024-08-21 12:49:07', 'El técnico (No. 40) Señorita  Raso tomo la orden'),
(688, 713, 1, '2024-08-21 12:50:11', 'El técnico (No. 39) Emilio Sanchez tomo la orden'),
(689, 713, 2, '2024-08-21 12:50:19', 'El técnico inició la orden'),
(693, 712, 1, '2024-08-21 12:51:04', 'El técnico (No. 39) Emilio Sanchez tomo la orden'),
(694, 711, 1, '2024-08-21 12:51:10', 'El técnico (No. 39) Emilio Sanchez tomo la orden'),
(756, 763, 1, '2024-08-21 14:42:30', 'Se ha registrado la orden'),
(757, 764, 1, '2024-08-21 15:07:51', 'Se ha registrado la orden'),
(767, 764, 2, '2024-08-22 10:30:05', 'El técnico inició la orden'),
(768, 764, 3, '2024-08-22 10:30:31', 'El técnico asignó al empleado (No. 40) Señorita  Raso para recoger el equipo'),
(769, 764, 6, '2024-08-22 10:36:18', 'El técnico finalizó la orden'),
(770, 762, 17, '2024-08-22 10:58:01', 'El técnico (No. 40) Señorita  Raso rechazo la orden: '),
(771, 763, 2, '2024-08-22 10:58:08', 'El técnico inició la orden'),
(783, 713, 3, '2024-08-22 12:23:04', 'El técnico asignó al empleado (No. 39) Emilio Sanchez para recoger el equipo'),
(787, 712, 2, '2024-08-22 12:23:25', 'El técnico inició la orden'),
(790, 713, 2, '2024-08-22 12:23:35', 'El técnico inició la orden'),
(794, 712, 3, '2024-08-22 12:23:50', 'El técnico asignó al empleado (No. 39) Emilio Sanchez para recoger el equipo'),
(797, 763, 6, '2024-08-22 12:24:05', 'El técnico finalizó la orden'),
(800, 712, 6, '2024-08-22 12:24:21', 'El técnico finalizó la orden'),
(802, 713, 6, '2024-08-22 12:24:29', 'El técnico finalizó la orden'),
(804, 711, 2, '2024-08-22 12:24:40', 'El técnico inició la orden'),
(807, 711, 3, '2024-08-22 12:24:51', 'El técnico asignó al empleado (No. 39) Emilio Sanchez para recoger el equipo'),
(840, 693, 2, '2024-08-22 12:27:01', 'El técnico inició la orden'),
(844, 711, 6, '2024-08-22 12:27:25', 'El técnico finalizó la orden'),
(846, 693, 6, '2024-08-22 12:27:31', 'El técnico finalizó la orden'),
(852, 762, 1, '2024-08-22 12:27:48', 'El técnico (No. 40) Señorita  Raso tomo la orden'),
(859, 762, 2, '2024-08-22 12:28:08', 'El técnico inició la orden'),
(862, 774, 1, '2024-08-22 12:28:14', 'Se ha registrado la orden'),
(863, 762, 6, '2024-08-22 12:28:15', 'El técnico finalizó la orden'),
(1023, 783, 1, '2024-08-23 15:17:17', 'Se ha registrado la orden'),
(1027, 718, 6, '2024-08-23 15:31:45', 'Entregado, verifico el cliente todo en orden'),
(1033, 774, 2, '2024-08-24 23:00:10', 'El técnico inició la orden'),
(1036, 787, 1, '2024-08-26 09:55:05', 'Se ha registrado la orden'),
(1056, 806, 1, '2024-08-29 16:35:16', 'Se ha registrado la orden'),
(1057, 807, 1, '2024-08-29 16:35:29', 'Se ha registrado la orden'),
(1058, 808, 1, '2024-08-29 16:35:46', 'Se ha registrado la orden'),
(1059, 809, 1, '2024-08-29 16:35:51', 'Se ha registrado la orden'),
(1060, 810, 1, '2024-08-29 16:36:15', 'Se ha registrado la orden'),
(1061, 811, 1, '2024-08-29 16:37:55', 'Se ha registrado la orden'),
(1074, 811, 1, '2024-08-30 14:07:15', 'El técnico (No. 10) Dan Cristopher Raso Bal tomo la orden'),
(1075, 811, 2, '2024-08-30 14:07:53', 'El técnico inició la orden'),
(1076, 813, 1, '2024-09-02 15:21:10', 'Se ha registrado la orden'),
(1079, 815, 1, '2024-09-02 17:45:49', 'Se ha registrado la orden'),
(1081, 810, 1, '2024-09-03 08:32:27', 'El técnico (No. 40) Karla  Raso tomo la orden'),
(1082, 810, 2, '2024-09-03 08:32:34', 'El técnico inició la orden'),
(1083, 809, 1, '2024-09-03 13:50:10', 'El técnico (No. 10) Dan Cristopher Raso Bal tomo la orden'),
(1086, 816, 1, '2024-09-03 15:17:26', 'Se ha registrado la orden'),
(1087, 813, 6, '2024-09-03 16:47:16', 'Entregado, verifico Dan fue intercambio'),
(1088, 817, 1, '2024-09-03 17:58:29', 'Se ha registrado la orden'),
(1090, 817, 1, '2024-09-04 10:58:28', 'El técnico (No. 4) Paola Cadena tomo la orden'),
(1099, 823, 1, '2024-09-04 13:30:54', 'Se ha registrado la orden'),
(1100, 824, 1, '2024-09-04 13:33:44', 'Se ha registrado la orden'),
(1101, 825, 1, '2024-09-04 13:36:15', 'Se ha registrado la orden'),
(1106, 830, 1, '2024-09-05 12:50:34', 'Se ha registrado la orden'),
(1109, 825, 1, '2024-09-05 12:59:26', 'El técnico (No. 42) Arturo Lopez Sanchez tomo la orden'),
(1110, 831, 1, '2024-09-12 16:31:32', 'Se ha registrado la orden'),
(1111, 806, 1, '2024-09-13 15:08:08', 'El técnico (No. 42) Arturo Lopez Sanchez tomo la orden'),
(1114, 832, 1, '2024-09-14 12:29:02', 'Se ha registrado la orden'),
(1115, 833, 1, '2024-09-14 12:59:48', 'Se ha registrado la orden'),
(1116, 834, 1, '2024-09-14 13:26:19', 'Se ha registrado la orden'),
(1117, 834, 6, '2024-09-16 19:12:50', 'No se logró recuperar información'),
(1118, 831, 18, '2024-09-17 09:52:37', 'No se logró recuperar información'),
(1119, 838, 1, '2024-09-18 14:05:13', 'Se ha registrado la orden'),
(1120, 839, 1, '2024-09-18 14:08:15', 'Se ha registrado la orden'),
(1121, 840, 1, '2024-09-18 14:09:53', 'Se ha registrado la orden'),
(1126, 843, 1, '2024-09-19 10:41:01', 'Se ha registrado la orden'),
(1129, 844, 1, '2024-09-23 18:30:47', 'Se ha registrado la orden'),
(1130, 845, 1, '2024-09-26 13:36:02', 'Se ha registrado la orden'),
(1131, 846, 1, '2024-09-26 14:39:50', 'Se ha registrado la orden'),
(1135, 847, 1, '2024-10-02 15:34:56', 'Se ha registrado la orden'),
(1142, 850, 1, '2024-10-03 16:59:54', 'Se ha registrado la orden'),
(1143, 851, 1, '2024-10-03 17:07:05', 'Se ha registrado la orden'),
(1146, 857, 1, '2024-10-04 10:28:03', 'Se ha registrado la orden'),
(1147, 858, 1, '2024-10-04 12:46:51', 'Se ha registrado la orden'),
(1148, 843, 18, '2024-10-04 18:12:12', 'No se podía reparar, se daño la tarjeta madre'),
(1149, 859, 1, '2024-10-05 11:49:28', 'Se ha registrado la orden'),
(1160, 869, 1, '2024-10-07 15:22:46', 'Se ha registrado la orden'),
(1164, 876, 1, '2024-10-12 10:11:12', 'Se ha registrado la orden'),
(1165, 877, 1, '2024-10-12 10:11:25', 'Se ha registrado la orden'),
(1167, 833, 2, '2024-10-15 15:02:39', 'El técnico inició la orden'),
(1168, 833, 3, '2024-10-15 15:03:00', 'El técnico asignó al empleado (No. 41) Elias Rios Raso para recoger el equipo'),
(1169, 833, 6, '2024-10-15 15:04:15', 'El técnico finalizó la orden'),
(1170, 878, 1, '2024-10-21 13:27:05', 'Se ha registrado la orden'),
(1171, 879, 1, '2024-10-21 13:27:09', 'Se ha registrado la orden'),
(1172, 880, 1, '2024-10-22 11:46:36', 'Se ha registrado la orden'),
(1173, 881, 1, '2024-10-22 11:50:55', 'Se ha registrado la orden'),
(1174, 882, 1, '2024-10-22 11:53:32', 'Se ha registrado la orden'),
(1175, 883, 1, '2024-10-23 10:31:56', 'Se ha registrado la orden'),
(1176, 884, 1, '2024-10-23 10:32:01', 'Se ha registrado la orden'),
(1177, 885, 1, '2024-10-28 13:44:10', 'Se ha registrado la orden'),
(1178, 886, 1, '2024-10-28 13:44:22', 'Se ha registrado la orden'),
(1183, 893, 1, '2024-10-31 14:26:20', 'Se ha registrado la orden'),
(1184, 894, 1, '2024-11-01 12:19:12', 'Se ha registrado la orden'),
(1185, 895, 1, '2024-11-01 12:19:21', 'Se ha registrado la orden'),
(1187, 896, 1, '2024-11-07 17:24:30', 'Se ha registrado la orden'),
(1188, 897, 1, '2024-11-07 17:24:36', 'Se ha registrado la orden'),
(1189, 898, 1, '2024-11-08 09:36:56', 'Se ha registrado la orden'),
(1190, 899, 1, '2024-11-08 09:36:58', 'Se ha registrado la orden'),
(1191, 900, 1, '2024-11-11 10:59:10', 'Se ha registrado la orden'),
(1192, 901, 1, '2024-11-11 11:01:19', 'Se ha registrado la orden'),
(1195, 881, 6, '2024-11-12 12:51:31', 'Entregada el 12/11/24, no tuvo reparación el problema fue con la tarjeta madre'),
(1196, 903, 1, '2024-11-12 17:02:12', 'Se ha registrado la orden'),
(1197, 904, 1, '2024-11-12 17:02:20', 'Se ha registrado la orden'),
(1198, 905, 1, '2024-11-12 19:02:04', 'Se ha registrado la orden'),
(1199, 906, 1, '2024-11-12 19:03:54', 'Se ha registrado la orden'),
(1200, 907, 1, '2024-11-12 19:09:40', 'Se ha registrado la orden'),
(1201, 908, 1, '2024-11-13 18:35:31', 'Se ha registrado la orden'),
(1202, 909, 1, '2024-11-13 18:35:42', 'Se ha registrado la orden'),
(1204, 909, 6, '2024-11-14 13:35:41', 'Entregada'),
(1207, 911, 1, '2024-11-14 19:01:30', 'Se ha registrado la orden'),
(1208, 912, 1, '2024-11-14 19:01:31', 'Se ha registrado la orden'),
(1209, 913, 1, '2024-11-14 19:07:09', 'Se ha registrado la orden'),
(1210, 914, 1, '2024-11-14 19:07:16', 'Se ha registrado la orden'),
(1211, 912, 10, '2024-11-14 19:09:05', 'error'),
(1213, 915, 1, '2024-11-19 17:34:22', 'Se ha registrado la orden'),
(1214, 916, 1, '2024-11-19 17:34:25', 'Se ha registrado la orden'),
(1215, 707, 6, '2024-11-19 18:12:58', 'orden de prueba '),
(1216, 774, 6, '2024-11-19 18:15:25', 'orden de prueba '),
(1217, 917, 1, '2024-11-20 09:23:17', 'Se ha registrado la orden'),
(1218, 918, 1, '2024-11-20 12:07:01', 'Se ha registrado la orden'),
(1221, 919, 1, '2024-11-21 13:22:18', 'Se ha registrado la orden'),
(1225, 925, 1, '2024-11-26 16:40:50', 'Se ha registrado la orden'),
(1226, 926, 1, '2024-11-26 16:40:56', 'Se ha registrado la orden'),
(1227, 929, 1, '2024-11-28 13:41:48', 'Se ha registrado la orden'),
(1228, 930, 1, '2024-11-28 13:42:08', 'Se ha registrado la orden'),
(1229, 931, 1, '2024-11-28 17:10:47', 'Se ha registrado la orden'),
(1230, 932, 1, '2024-11-29 12:21:03', 'Se ha registrado la orden'),
(1231, 933, 1, '2024-11-29 16:03:35', 'Se ha registrado la orden'),
(1232, 835, 1, '2024-12-01 00:06:09', 'El técnico (No. 10) Dan Cristopher Raso Bald tomo la orden'),
(1234, 928, 1, '2024-12-03 08:58:53', 'El técnico (No. 1) Erii Nemesio tomo la orden'),
(1235, 928, 6, '2024-12-03 08:59:21', 'terminado'),
(1236, 774, 17, '2024-12-03 11:18:32', 'El técnico (No. 10) Dan Cristopher Raso Bald rechazo la orden: '),
(1237, 811, 5, '2024-12-03 12:57:31', 'El técnico se tomó un descanso, se le avisará cuando continúe'),
(1238, 934, 1, '2024-12-03 18:55:40', 'Se ha registrado la orden'),
(1239, 935, 1, '2024-12-03 18:55:47', 'Se ha registrado la orden'),
(1240, 932, 6, '2024-12-04 18:05:32', 'Entregada, reparada Pago el restante en tarjeta $1mil'),
(1241, 936, 1, '2024-12-16 17:55:37', 'Se ha registrado la orden'),
(1242, 937, 1, '2024-12-17 13:17:02', 'Se ha registrado la orden'),
(1243, 938, 1, '2024-12-17 13:17:25', 'Se ha registrado la orden'),
(1244, 938, 2, '2024-12-17 13:21:58', 'El técnico inició la orden'),
(1245, 939, 1, '2024-12-18 15:12:59', 'Se ha registrado la orden'),
(1246, 940, 1, '2024-12-18 15:13:03', 'Se ha registrado la orden'),
(1247, 941, 1, '2024-12-21 11:39:05', 'Se ha registrado la orden'),
(1248, 942, 1, '2024-12-21 11:39:07', 'Se ha registrado la orden'),
(1249, 943, 1, '2024-12-21 12:03:38', 'Se ha registrado la orden'),
(1250, 944, 1, '2024-12-25 13:40:23', 'Se ha registrado la orden'),
(1251, 945, 1, '2024-12-25 13:41:52', 'Se ha registrado la orden'),
(1252, 946, 1, '2025-01-02 10:04:23', 'Se ha registrado la orden'),
(1253, 950, 1, '2025-01-02 12:57:03', 'Se ha registrado la orden'),
(1254, 951, 1, '2025-01-03 16:12:03', 'Se ha registrado la orden'),
(1255, 952, 1, '2025-01-03 16:12:12', 'Se ha registrado la orden'),
(1256, 941, 6, '2025-01-06 18:48:24', 'Entregada'),
(1257, 953, 1, '2025-01-09 13:02:57', 'Se ha registrado la orden'),
(1258, 954, 1, '2025-01-09 13:03:01', 'Se ha registrado la orden'),
(1259, 955, 1, '2025-01-09 16:24:41', 'Se ha registrado la orden'),
(1260, 956, 1, '2025-01-09 16:24:43', 'Se ha registrado la orden'),
(1261, 957, 1, '2025-01-10 09:28:56', 'Se ha registrado la orden'),
(1262, 958, 1, '2025-01-10 09:29:13', 'Se ha registrado la orden'),
(1263, 956, 6, '2025-01-10 13:13:16', 'Entregada'),
(1264, 959, 1, '2025-01-13 11:00:52', 'Se ha registrado la orden'),
(1265, 960, 1, '2025-01-13 11:01:09', 'Se ha registrado la orden'),
(1266, 954, 6, '2025-01-14 17:18:22', 'Entregado, verifico el cliente todo en orden'),
(1267, 961, 1, '2025-01-15 12:05:45', 'Se ha registrado la orden'),
(1268, 962, 1, '2025-01-15 14:24:46', 'Se ha registrado la orden'),
(1269, 963, 1, '2025-01-15 14:24:50', 'Se ha registrado la orden'),
(1270, 698, 6, '2025-01-16 10:47:03', 'orden de prueba '),
(1271, 964, 1, '2025-01-16 10:53:17', 'Se ha registrado la orden'),
(1272, 965, 1, '2025-01-16 10:53:28', 'Se ha registrado la orden'),
(1273, 966, 1, '2025-01-16 11:06:55', 'Se ha registrado la orden'),
(1274, 967, 1, '2025-01-16 11:06:57', 'Se ha registrado la orden'),
(1275, 968, 1, '2025-01-21 12:10:58', 'Se ha registrado la orden'),
(1276, 969, 1, '2025-01-22 13:40:47', 'Se ha registrado la orden'),
(1277, 970, 1, '2025-01-23 13:15:22', 'Se ha registrado la orden'),
(1278, 971, 1, '2025-01-25 14:23:24', 'Se ha registrado la orden'),
(1279, 972, 1, '2025-01-30 11:06:07', 'Se ha registrado la orden'),
(1280, 973, 1, '2025-01-30 11:06:23', 'Se ha registrado la orden'),
(1281, 974, 1, '2025-02-04 11:51:12', 'Se ha registrado la orden'),
(1282, 975, 1, '2025-02-04 17:24:24', 'Se ha registrado la orden'),
(1283, 977, 1, '2025-02-06 19:31:04', 'Se ha registrado la orden'),
(1284, 976, 1, '2025-02-06 19:31:04', 'Se ha registrado la orden'),
(1285, 978, 1, '2025-02-06 19:31:41', 'Se ha registrado la orden'),
(1286, 979, 1, '2025-02-07 13:06:51', 'Se ha registrado la orden'),
(1287, 980, 1, '2025-02-10 12:00:34', 'Se ha registrado la orden'),
(1288, 981, 1, '2025-02-14 15:47:24', 'Se ha registrado la orden'),
(1289, 982, 1, '2025-02-14 15:47:41', 'Se ha registrado la orden'),
(1290, 983, 1, '2025-02-14 15:57:55', 'Se ha registrado la orden'),
(1291, 984, 1, '2025-02-14 15:58:12', 'Se ha registrado la orden'),
(1292, 985, 1, '2025-02-17 14:26:51', 'Se ha registrado la orden'),
(1293, 986, 1, '2025-02-18 11:09:04', 'Se ha registrado la orden'),
(1294, 987, 1, '2025-02-18 11:09:16', 'Se ha registrado la orden'),
(1295, 988, 1, '2025-02-20 10:23:00', 'Se ha registrado la orden'),
(1296, 989, 1, '2025-02-20 10:23:09', 'Se ha registrado la orden'),
(1297, 990, 1, '2025-02-25 12:12:25', 'Se ha registrado la orden'),
(1298, 991, 1, '2025-02-25 13:36:47', 'Se ha registrado la orden'),
(1299, 992, 1, '2025-03-06 11:52:47', 'Se ha registrado la orden'),
(1300, 993, 1, '2025-03-06 11:52:56', 'Se ha registrado la orden'),
(1301, 994, 1, '2025-03-07 13:40:13', 'Se ha registrado la orden'),
(1302, 995, 1, '2025-03-07 15:52:28', 'Se ha registrado la orden'),
(1303, 996, 1, '2025-03-10 16:03:00', 'Se ha registrado la orden'),
(1304, 997, 1, '2025-03-13 11:29:51', 'Se ha registrado la orden'),
(1305, 998, 1, '2025-03-13 11:29:51', 'Se ha registrado la orden'),
(1306, 999, 1, '2025-03-13 11:29:52', 'Se ha registrado la orden'),
(1307, 1000, 1, '2025-03-25 13:54:28', 'Se ha registrado la orden'),
(1308, 1001, 1, '2025-03-26 11:58:35', 'Se ha registrado la orden'),
(1309, 1002, 1, '2025-03-27 12:32:55', 'Se ha registrado la orden'),
(1310, 1003, 1, '2025-04-08 13:30:55', 'Se ha registrado la orden'),
(1311, 1004, 1, '2025-04-08 13:31:14', 'Se ha registrado la orden'),
(1312, 1005, 1, '2025-04-11 12:05:16', 'Se ha registrado la orden'),
(1313, 1006, 1, '2025-04-11 12:05:27', 'Se ha registrado la orden'),
(1314, 1011, 1, '2025-04-15 16:30:34', 'Se ha registrado la orden'),
(1315, 1012, 1, '2025-04-21 14:10:28', 'Se ha registrado la orden'),
(1316, 1013, 1, '2025-04-21 14:13:19', 'Se ha registrado la orden'),
(1317, 1014, 1, '2025-04-23 10:07:21', 'Se ha registrado la orden'),
(1318, 1015, 1, '2025-04-23 10:07:25', 'Se ha registrado la orden'),
(1319, 1016, 1, '2025-04-25 13:10:33', 'Se ha registrado la orden'),
(1320, 1017, 1, '2025-04-25 13:11:49', 'Se ha registrado la orden'),
(1321, 1018, 1, '2025-04-28 10:21:28', 'Se ha registrado la orden'),
(1322, 1019, 1, '2025-05-05 14:23:02', 'Se ha registrado la orden'),
(1323, 1020, 1, '2025-05-05 14:23:02', 'Se ha registrado la orden'),
(1324, 1021, 1, '2025-05-05 14:23:03', 'Se ha registrado la orden'),
(1325, 1022, 1, '2025-05-07 13:11:48', 'Se ha registrado la orden'),
(1326, 1023, 1, '2025-05-07 13:12:17', 'Se ha registrado la orden'),
(1327, 1024, 1, '2025-05-07 13:17:35', 'Se ha registrado la orden'),
(1328, 1025, 1, '2025-05-07 15:52:16', 'Se ha registrado la orden'),
(1329, 1019, 9, '2025-05-07 15:55:02', 'duplicada'),
(1330, 1020, 9, '2025-05-07 15:56:32', 'duplicada'),
(1331, 1022, 9, '2025-05-07 15:58:19', 'duplicada'),
(1332, 1023, 9, '2025-05-07 15:58:40', 'duplicada'),
(1333, 1025, 9, '2025-05-07 15:59:26', 'orden de prueba '),
(1334, 1027, 1, '2025-05-13 10:11:40', 'Se ha registrado la orden'),
(1335, 1028, 1, '2025-05-13 10:12:12', 'Se ha registrado la orden'),
(1336, 1029, 1, '2025-05-14 15:11:48', 'Se ha registrado la orden'),
(1337, 1030, 1, '2025-05-14 15:11:56', 'Se ha registrado la orden'),
(1338, 1031, 1, '2025-05-14 15:37:18', 'Se ha registrado la orden'),
(1339, 1032, 1, '2025-05-20 12:56:00', 'Se ha registrado la orden'),
(1340, 1033, 1, '2025-05-20 12:56:00', 'Se ha registrado la orden'),
(1341, 1034, 1, '2025-05-20 12:56:00', 'Se ha registrado la orden'),
(1342, 1035, 1, '2025-05-20 12:56:00', 'Se ha registrado la orden'),
(1343, 1036, 1, '2025-05-20 12:56:01', 'Se ha registrado la orden'),
(1344, 1037, 1, '2025-05-22 16:20:13', 'Se ha registrado la orden'),
(1345, 1038, 1, '2025-05-22 16:20:19', 'Se ha registrado la orden'),
(1346, 787, 6, '2025-05-28 10:31:28', 'Entregada'),
(1347, 1039, 1, '2025-05-29 11:36:03', 'Se ha registrado la orden'),
(1348, 1040, 1, '2025-05-29 11:36:15', 'Se ha registrado la orden'),
(1349, 1041, 1, '2025-05-30 14:41:50', 'Se ha registrado la orden'),
(1350, 1042, 1, '2025-06-02 14:32:57', 'Se ha registrado la orden'),
(1351, 1043, 1, '2025-06-02 17:05:29', 'Se ha registrado la orden'),
(1352, 1044, 1, '2025-06-02 17:05:54', 'Se ha registrado la orden'),
(1353, 1045, 1, '2025-06-12 12:47:23', 'Se ha registrado la orden'),
(1354, 1046, 1, '2025-06-12 12:47:58', 'Se ha registrado la orden'),
(1355, 1047, 1, '2025-06-12 12:48:27', 'Se ha registrado la orden'),
(1356, 1048, 1, '2025-06-12 12:48:27', 'Se ha registrado la orden'),
(1357, 1049, 1, '2025-06-12 12:48:32', 'Se ha registrado la orden'),
(1358, 1050, 1, '2025-06-12 12:49:01', 'Se ha registrado la orden'),
(1359, 1051, 1, '2025-06-12 12:49:31', 'Se ha registrado la orden'),
(1360, 1052, 1, '2025-06-13 13:00:39', 'Se ha registrado la orden'),
(1361, 1053, 1, '2025-06-13 13:00:54', 'Se ha registrado la orden'),
(1362, 1061, 1, '2025-06-17 10:56:17', 'Se ha registrado la orden'),
(1363, 1062, 1, '2025-06-17 10:56:33', 'Se ha registrado la orden'),
(1364, 1067, 1, '2025-06-19 19:00:44', 'Se ha registrado la orden'),
(1365, 1068, 1, '2025-06-19 19:00:57', 'Se ha registrado la orden'),
(1366, 1071, 1, '2025-06-24 15:24:41', 'Se ha registrado la orden'),
(1367, 1072, 1, '2025-06-24 15:24:55', 'Se ha registrado la orden'),
(1368, 1073, 1, '2025-07-02 16:45:24', 'Se ha registrado la orden'),
(1369, 1074, 1, '2025-07-07 16:53:04', 'Se ha registrado la orden'),
(1370, 1075, 1, '2025-07-07 16:53:15', 'Se ha registrado la orden'),
(1371, 1084, 1, '2025-07-11 15:54:32', 'Se ha registrado la orden'),
(1372, 1085, 1, '2025-07-11 15:54:43', 'Se ha registrado la orden'),
(1373, 1086, 1, '2025-07-14 11:00:18', 'Se ha registrado la orden'),
(1374, 1087, 1, '2025-07-14 17:28:49', 'Se ha registrado la orden'),
(1375, 1088, 1, '2025-07-22 11:13:36', 'Se ha registrado la orden'),
(1376, 1089, 1, '2025-07-24 12:45:19', 'Se ha registrado la orden'),
(1377, 1090, 1, '2025-07-24 12:45:22', 'Se ha registrado la orden'),
(1378, 1091, 1, '2025-07-28 13:02:02', 'Se ha registrado la orden'),
(1379, 1092, 1, '2025-07-28 13:02:04', 'Se ha registrado la orden'),
(1380, 1093, 1, '2025-07-29 11:53:01', 'Se ha registrado la orden'),
(1381, 1094, 1, '2025-07-29 11:53:13', 'Se ha registrado la orden'),
(1382, 1095, 1, '2025-07-29 17:19:46', 'Se ha registrado la orden'),
(1383, 1096, 1, '2025-07-29 17:19:51', 'Se ha registrado la orden'),
(1384, 1097, 1, '2025-07-29 17:21:34', 'Se ha registrado la orden'),
(1385, 1105, 1, '2025-07-30 13:39:20', 'Se ha registrado la orden'),
(1386, 1106, 1, '2025-07-30 13:40:25', 'Se ha registrado la orden'),
(1387, 1107, 1, '2025-08-04 16:09:40', 'Se ha registrado la orden'),
(1388, 1108, 1, '2025-08-05 11:30:51', 'Se ha registrado la orden'),
(1389, 1109, 1, '2025-08-05 11:30:52', 'Se ha registrado la orden'),
(1390, 1110, 1, '2025-08-06 09:10:01', 'Se ha registrado la orden'),
(1391, 1111, 1, '2025-08-06 09:10:18', 'Se ha registrado la orden'),
(1392, 1112, 1, '2025-08-06 09:10:18', 'Se ha registrado la orden'),
(1393, 1113, 1, '2025-08-07 13:03:40', 'Se ha registrado la orden'),
(1394, 1114, 1, '2025-08-07 13:03:43', 'Se ha registrado la orden'),
(1395, 1115, 1, '2025-08-07 13:03:44', 'Se ha registrado la orden'),
(1396, 1116, 1, '2025-08-07 13:08:25', 'Se ha registrado la orden'),
(1397, 1117, 1, '2025-08-08 13:23:12', 'Se ha registrado la orden'),
(1398, 1118, 1, '2025-08-08 13:23:22', 'Se ha registrado la orden'),
(1399, 1119, 1, '2025-08-08 13:23:22', 'Se ha registrado la orden'),
(1400, 1120, 1, '2025-08-13 09:50:44', 'Se ha registrado la orden'),
(1401, 1121, 1, '2025-08-13 09:50:46', 'Se ha registrado la orden'),
(1402, 1122, 1, '2025-08-13 09:50:47', 'Se ha registrado la orden'),
(1403, 1123, 1, '2025-08-13 10:46:08', 'Se ha registrado la orden'),
(1404, 1124, 1, '2025-08-13 10:46:09', 'Se ha registrado la orden'),
(1405, 1125, 1, '2025-08-15 11:08:40', 'Se ha registrado la orden'),
(1406, 1126, 1, '2025-08-15 11:08:40', 'Se ha registrado la orden'),
(1407, 1127, 1, '2025-08-15 11:08:41', 'Se ha registrado la orden'),
(1408, 1128, 1, '2025-08-15 11:08:41', 'Se ha registrado la orden'),
(1409, 1129, 1, '2025-08-19 16:03:47', 'Se ha registrado la orden'),
(1410, 1130, 1, '2025-08-19 16:03:47', 'Se ha registrado la orden'),
(1411, 1131, 1, '2025-08-19 16:03:48', 'Se ha registrado la orden'),
(1412, 1132, 1, '2025-08-19 16:03:48', 'Se ha registrado la orden'),
(1413, 1133, 1, '2025-08-20 13:36:00', 'Se ha registrado la orden'),
(1414, 1134, 1, '2025-08-20 13:36:11', 'Se ha registrado la orden'),
(1415, 1135, 1, '2025-08-20 13:39:24', 'Se ha registrado la orden'),
(1416, 1136, 1, '2025-08-20 13:43:28', 'Se ha registrado la orden'),
(1417, 1137, 1, '2025-09-01 16:17:51', 'Se ha registrado la orden'),
(1418, 1138, 1, '2025-09-01 16:17:51', 'Se ha registrado la orden'),
(1419, 1139, 1, '2025-09-01 16:24:35', 'Se ha registrado la orden'),
(1420, 1140, 1, '2025-09-01 16:24:43', 'Se ha registrado la orden'),
(1421, 1141, 1, '2025-09-01 16:40:24', 'Se ha registrado la orden'),
(1422, 1142, 1, '2025-09-01 16:40:27', 'Se ha registrado la orden'),
(1423, 1143, 1, '2025-09-04 10:36:26', 'Se ha registrado la orden'),
(1424, 1144, 1, '2025-09-04 10:36:26', 'Se ha registrado la orden'),
(1425, 1145, 1, '2025-09-11 17:43:15', 'Se ha registrado la orden'),
(1426, 1146, 1, '2025-09-12 09:41:50', 'Se ha registrado la orden'),
(1427, 1147, 1, '2025-09-12 09:41:58', 'Se ha registrado la orden'),
(1428, 1148, 1, '2025-09-12 09:41:58', 'Se ha registrado la orden'),
(1429, 1149, 1, '2025-09-23 12:54:23', 'Se ha registrado la orden'),
(1430, 1150, 1, '2025-09-23 12:54:23', 'Se ha registrado la orden'),
(1431, 1151, 1, '2025-09-27 08:52:16', 'Se ha registrado la orden'),
(1432, 1152, 1, '2025-09-27 08:52:52', 'Se ha registrado la orden'),
(1433, 1153, 1, '2025-09-30 19:03:15', 'Se ha registrado la orden'),
(1434, 1154, 1, '2025-09-30 19:03:30', 'Se ha registrado la orden'),
(1435, 1155, 1, '2025-10-01 12:32:24', 'Se ha registrado la orden'),
(1436, 1156, 1, '2025-10-01 14:46:31', 'Se ha registrado la orden'),
(1437, 1157, 1, '2025-10-01 14:46:40', 'Se ha registrado la orden'),
(1438, 1158, 1, '2025-10-01 14:49:52', 'Se ha registrado la orden'),
(1439, 1159, 1, '2025-10-04 09:56:49', 'Se ha registrado la orden'),
(1440, 1160, 1, '2025-10-04 13:48:22', 'Se ha registrado la orden'),
(1441, 1161, 1, '2025-10-10 09:23:58', 'Se ha registrado la orden'),
(1442, 1162, 1, '2025-10-10 09:23:59', 'Se ha registrado la orden'),
(1443, 1163, 1, '2025-10-10 09:23:59', 'Se ha registrado la orden'),
(1444, 1159, 8, '2025-10-13 17:24:58', 'Paga diferencia de 550'),
(1445, 1164, 1, '2025-10-17 09:19:39', 'Se ha registrado la orden'),
(1446, 1165, 1, '2025-10-17 09:19:39', 'Se ha registrado la orden'),
(1447, 1166, 1, '2025-10-17 15:25:43', 'Se ha registrado la orden'),
(1448, 1167, 1, '2025-10-17 15:25:49', 'Se ha registrado la orden'),
(1449, 1168, 1, '2025-10-20 15:16:51', 'Se ha registrado la orden'),
(1450, 1169, 1, '2025-10-20 15:17:03', 'Se ha registrado la orden'),
(1451, 1170, 1, '2025-10-20 15:17:04', 'Se ha registrado la orden'),
(1452, 1171, 1, '2025-10-21 09:27:06', 'Se ha registrado la orden'),
(1453, 1172, 1, '2025-10-21 09:27:06', 'Se ha registrado la orden'),
(1454, 1173, 1, '2025-10-21 09:27:07', 'Se ha registrado la orden'),
(1455, 1177, 1, '2025-10-24 13:29:33', 'Se ha registrado la orden'),
(1456, 1178, 1, '2025-10-24 13:29:33', 'Se ha registrado la orden'),
(1457, 1179, 1, '2025-10-24 13:35:57', 'Se ha registrado la orden'),
(1458, 1180, 1, '2025-10-24 13:35:57', 'Se ha registrado la orden'),
(1459, 1164, 1, '2025-10-24 15:21:26', 'El técnico (No. 4) BRENDA ARVIZU RODRIGUEZ tomo la orden'),
(1460, 1165, 1, '2025-10-24 15:22:50', 'El técnico (No. 4) BRENDA ARVIZU RODRIGUEZ tomo la orden'),
(1461, 1181, 1, '2025-10-28 10:32:54', 'Se ha registrado la orden'),
(1462, 1182, 1, '2025-10-28 10:32:55', 'Se ha registrado la orden'),
(1463, 1183, 1, '2025-11-06 09:33:47', 'Se ha registrado la orden'),
(1464, 1184, 1, '2025-11-06 09:35:07', 'Se ha registrado la orden'),
(1465, 1185, 1, '2025-11-06 11:02:35', 'Se ha registrado la orden'),
(1466, 1186, 1, '2025-11-15 17:22:31', 'Se ha registrado la orden'),
(1467, 1187, 1, '2025-11-15 17:22:31', 'Se ha registrado la orden'),
(1468, 1188, 1, '2025-11-15 17:29:59', 'Se ha registrado la orden'),
(1469, 1189, 1, '2025-11-15 17:30:00', 'Se ha registrado la orden'),
(1470, 1190, 1, '2025-11-17 14:30:36', 'Se ha registrado la orden'),
(1471, 1191, 1, '2025-11-17 14:32:08', 'Se ha registrado la orden'),
(1472, 1195, 1, '2025-11-26 12:25:51', 'Se ha registrado la orden'),
(1473, 1196, 1, '2025-12-08 15:30:59', 'Se ha registrado la orden'),
(1474, 1197, 1, '2025-12-11 12:04:24', 'Se ha registrado la orden'),
(1475, 1198, 1, '2025-12-11 12:05:41', 'Se ha registrado la orden'),
(1476, 1199, 1, '2025-12-11 12:28:17', 'Se ha registrado la orden'),
(1477, 1200, 1, '2025-12-12 11:16:26', 'Se ha registrado la orden'),
(1478, 1201, 1, '2025-12-12 11:16:46', 'Se ha registrado la orden'),
(1479, 1202, 1, '2026-01-05 11:57:54', 'Se ha registrado la orden'),
(1480, 1203, 1, '2026-01-08 10:14:10', 'Se ha registrado la orden'),
(1481, 1204, 1, '2026-01-08 10:14:12', 'Se ha registrado la orden'),
(1482, 1205, 1, '2026-01-08 13:56:41', 'Se ha registrado la orden'),
(1483, 1206, 1, '2026-01-09 12:28:42', 'Se ha registrado la orden'),
(1484, 1207, 1, '2026-01-09 12:28:44', 'Se ha registrado la orden'),
(1485, 1208, 1, '2026-01-09 13:15:19', 'Se ha registrado la orden'),
(1486, 1209, 1, '2026-01-23 11:50:15', 'Se ha registrado la orden'),
(1487, 1210, 1, '2026-01-23 11:50:25', 'Se ha registrado la orden'),
(1488, 1211, 1, '2026-02-03 09:59:31', 'Se ha registrado la orden'),
(1489, 1212, 1, '2026-02-10 17:37:41', 'Se ha registrado la orden'),
(1490, 1213, 1, '2026-02-10 17:37:43', 'Se ha registrado la orden'),
(1491, 1214, 1, '2026-02-11 17:11:45', 'Se ha registrado la orden'),
(1492, 1215, 1, '2026-02-11 17:11:52', 'Se ha registrado la orden'),
(1493, 1216, 1, '2026-02-13 11:46:15', 'Se ha registrado la orden'),
(1494, 1217, 1, '2026-02-13 11:46:29', 'Se ha registrado la orden'),
(1495, 1013, 6, '2026-02-14 09:49:43', 'quiere respaldar otros datos, nos traerá el disco duro'),
(1496, 1218, 1, '2026-02-18 14:12:47', 'Se ha registrado la orden'),
(1497, 1219, 1, '2026-02-25 12:20:23', 'Se ha registrado la orden'),
(1498, 1220, 1, '2026-02-25 12:20:25', 'Se ha registrado la orden'),
(1499, 1221, 1, '2026-03-04 19:34:56', 'Se ha registrado la orden'),
(1500, 1222, 1, '2026-03-04 19:35:04', 'Se ha registrado la orden'),
(1501, 1223, 1, '2026-03-09 10:55:36', 'Se ha registrado la orden'),
(1502, 1224, 1, '2026-03-09 10:55:39', 'Se ha registrado la orden'),
(1503, 1225, 1, '2026-03-11 18:09:22', 'Se ha registrado la orden'),
(1504, 1226, 1, '2026-03-18 10:21:32', 'Se ha registrado la orden'),
(1505, 1227, 1, '2026-03-24 13:43:19', 'Se ha registrado la orden'),
(1506, 1228, 1, '2026-03-27 17:13:31', 'Se ha registrado la orden'),
(1507, 1229, 1, '2026-03-27 17:13:38', 'Se ha registrado la orden'),
(1508, 1230, 1, '2026-03-27 17:17:54', 'Se ha registrado la orden'),
(1509, 1231, 1, '2026-04-06 15:57:45', 'Se ha registrado la orden'),
(1510, 1232, 1, '2026-04-06 15:57:51', 'Se ha registrado la orden'),
(1511, 1233, 1, '2026-04-14 12:30:31', 'Se ha registrado la orden'),
(1512, 1234, 1, '2026-04-15 12:21:11', 'Se ha registrado la orden'),
(1513, 1235, 1, '2026-04-15 13:47:25', 'Se ha registrado la orden'),
(1514, 1236, 1, '2026-04-15 13:47:27', 'Se ha registrado la orden'),
(1515, 1237, 1, '2026-04-15 14:36:42', 'Se ha registrado la orden'),
(1516, 1238, 1, '2026-04-21 12:58:20', 'Se ha registrado la orden'),
(1517, 1239, 1, '2026-04-24 10:33:16', 'Se ha registrado la orden'),
(1518, 1240, 1, '2026-04-24 14:11:39', 'Se ha registrado la orden'),
(1519, 1241, 1, '2026-04-24 14:11:41', 'Se ha registrado la orden'),
(1520, 1242, 1, '2026-04-24 14:16:14', 'Se ha registrado la orden'),
(1521, 1243, 1, '2026-04-25 13:43:48', 'Se ha registrado la orden'),
(1522, 1244, 1, '2026-05-14 12:36:20', 'Se ha registrado la orden'),
(1523, 1245, 1, '2026-05-14 12:36:22', 'Se ha registrado la orden'),
(1524, 1246, 1, '2026-05-14 14:12:21', 'Se ha registrado la orden'),
(1525, 1247, 1, '2026-05-14 14:14:19', 'Se ha registrado la orden'),
(1526, 1248, 1, '2026-05-22 12:49:17', 'Se ha registrado la orden'),
(1527, 1249, 1, '2026-05-22 12:49:17', 'Se ha registrado la orden'),
(1528, 1250, 1, '2026-05-22 19:07:06', 'Se ha registrado la orden'),
(1529, 1251, 1, '2026-05-22 19:07:08', 'Se ha registrado la orden'),
(1530, 1252, 1, '2026-05-26 17:36:26', 'Se ha registrado la orden'),
(1531, 1253, 1, '2026-05-26 17:37:12', 'Se ha registrado la orden'),
(1532, 1254, 1, '2026-05-29 15:52:08', 'Se ha registrado la orden');

--
-- Disparadores `logestatus`
--
DELIMITER $$
CREATE TRIGGER `log_estatus_orden` AFTER INSERT ON `logestatus` FOR EACH ROW BEGIN    
    UPDATE ordenes SET id_estatus_seguimiento = new.id_estatus where id_orden = new.id_orden;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `log_admin`
--

CREATE TABLE `log_admin` (
  `id_log_admin` int(11) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `nombre_tabla` varchar(50) DEFAULT NULL,
  `id_registro` int(11) DEFAULT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  `fecha_operacion` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `log_admin`
--

INSERT INTO `log_admin` (`id_log_admin`, `id_usuario`, `nombre_tabla`, `id_registro`, `descripcion`, `fecha_operacion`) VALUES
(1, 4, 'tiempo_orden', 1, 'Se cambio el tiempo a 0 minutos', '2024-04-04 12:27:15'),
(2, 4, 'tiempo_orden', 1, 'Se cambio el tiempo a 5 minutos', '2024-04-04 12:27:45'),
(3, 4, 'tiempo_orden', 1, 'Se cambio el tiempo a 10 minutos', '2024-04-04 12:28:35'),
(4, 4, 'tiempo_orden', 1, 'Se cambio el tiempo a 6 minutos', '2024-05-10 09:09:22'),
(5, 4, 'tiempo_orden', 1, 'Se cambio el tiempo a 5 minutos', '2024-05-23 13:46:10');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `log_puntos`
--

CREATE TABLE `log_puntos` (
  `id_log_puntos` int(11) NOT NULL,
  `fecha_operacion` datetime DEFAULT CURRENT_TIMESTAMP,
  `cantidad` int(5) DEFAULT NULL,
  `tipo` tinyint(1) DEFAULT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `id_venta` int(11) DEFAULT NULL,
  `id_programa` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `log_puntos`
--

INSERT INTO `log_puntos` (`id_log_puntos`, `fecha_operacion`, `cantidad`, `tipo`, `id_usuario`, `id_venta`, `id_programa`) VALUES
(22, '2024-06-04 14:25:48', 120, 0, 71, 68, 1),
(23, '2024-06-04 14:49:28', 200, 0, 71, 69, 1),
(27, '2024-06-21 09:47:29', 30, 0, 73, 162, 1),
(49, '2024-08-12 18:25:06', 30, 0, 143, 741, 1),
(50, '2024-08-22 17:01:56', 200, 0, 143, 802, 1),
(52, '2024-09-04 11:00:57', 85, 0, 168, 854, 1),
(53, '2024-09-04 12:47:28', 60, 0, 4, 856, 1),
(54, '2024-09-04 12:59:24', 200, 0, 4, 858, 1),
(55, '2024-09-04 13:20:43', 100, 0, 4, 862, 1),
(56, '2024-09-04 15:13:38', 150, 0, 4, 867, 1),
(57, '2024-09-18 14:38:16', 300, 0, 4, 879, 1),
(59, '2024-09-18 14:42:55', 150, 0, 4, 881, 1),
(60, '2024-09-18 14:46:06', 150, 0, 4, 883, 1),
(61, '2024-09-18 14:50:31', 30, 0, 99, 884, 1),
(62, '2024-09-18 15:00:03', 55, 0, 177, 885, 1),
(69, '2024-09-18 15:20:06', 50, 0, 4, 893, 1),
(71, '2024-09-18 15:24:24', 55, 0, 177, 895, 1),
(72, '2024-10-03 16:26:33', 50, 1, 4, 902, 1),
(73, '2024-10-03 16:26:34', 185, 0, 4, 902, 1),
(74, '2024-10-03 18:27:20', 290, 0, 4, 914, 1),
(76, '2024-10-03 18:33:59', 30, 0, 1, 916, 1),
(95, '2024-10-07 14:25:09', 5, 1, 158, 944, 1),
(96, '2024-10-07 14:25:09', 30, 0, 158, 944, 1),
(151, '2024-11-14 13:34:48', 105, 0, 234, 1023, 1),
(152, '2024-11-26 12:24:33', 4, 1, 159, 1036, 1),
(153, '2024-11-26 12:24:33', 2, 0, 159, 1036, 1),
(154, '2024-12-03 10:57:08', 185, 0, 260, 1046, 1);

--
-- Disparadores `log_puntos`
--
DELIMITER $$
CREATE TRIGGER `actualiza_puntos_usuario` AFTER INSERT ON `log_puntos` FOR EACH ROW BEGIN
	declare puntos_old INT;
  SELECT puntos INTO puntos_old FROM usuarios WHERE id_usuario = NEW.id_usuario;
  
  IF NEW.tipo = 0 THEN
    UPDATE usuarios SET puntos = (puntos_old + New.cantidad) WHERE (id_usuario = NEW.id_usuario);
  ELSEIF NEW.tipo = 1 THEN
    UPDATE usuarios SET puntos = (puntos_old - New.cantidad) WHERE (id_usuario = NEW.id_usuario);
  END IF;

END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `menu_asociados`
--

CREATE TABLE `menu_asociados` (
  `id_perfil` int(11) DEFAULT NULL,
  `id_rol` int(11) DEFAULT NULL,
  `id_seccion` int(11) DEFAULT NULL,
  `id_modulo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `menu_asociados`
--

INSERT INTO `menu_asociados` (`id_perfil`, `id_rol`, `id_seccion`, `id_modulo`) VALUES
(NULL, NULL, NULL, 2),
(NULL, NULL, NULL, 1),
(NULL, 3, 11, 5),
(NULL, 2, NULL, 7),
(4, 3, 5, 5),
(4, 3, 8, 6),
(4, 3, 9, 6),
(4, 3, 21, 9),
(4, 3, 22, 9),
(5, 3, 5, 5),
(3, 2, 3, 4),
(3, 2, 4, 4),
(3, 2, 5, 5),
(3, 2, 6, 6),
(3, 2, 8, 6),
(3, 2, 9, 6),
(3, 2, 11, 5),
(3, 2, 14, 8),
(3, 2, 15, 8),
(3, 2, 16, 8),
(3, 2, 17, 8),
(3, 2, 18, 8),
(2, 2, 1, 3),
(2, 2, 2, 3),
(2, 2, 3, 4),
(2, 2, 4, 4),
(2, 2, 5, 5),
(2, 2, 6, 6),
(2, 2, 7, 6),
(2, 2, 8, 6),
(2, 2, 9, 6),
(2, 2, 11, 5),
(2, 2, 12, 8),
(2, 2, 13, 8),
(2, 2, 14, 8),
(2, 2, 15, 8),
(2, 2, 16, 8),
(2, 2, 17, 8),
(2, 2, 18, 8),
(2, 2, 19, 8),
(2, 2, 20, 9),
(2, 2, 21, 9),
(2, 2, 22, 9),
(4, 3, NULL, 7),
(7, 3, 3, 4),
(7, 3, 11, 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `modulos`
--

CREATE TABLE `modulos` (
  `id_modulo` int(11) NOT NULL,
  `nombre_mod` varchar(70) DEFAULT NULL,
  `ico_mod` varchar(100) DEFAULT NULL,
  `des_modulo` varchar(150) DEFAULT NULL,
  `orden` int(4) DEFAULT NULL,
  `url_mod` varchar(250) DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `modulos`
--

INSERT INTO `modulos` (`id_modulo`, `nombre_mod`, `ico_mod`, `des_modulo`, `orden`, `url_mod`, `estatus`) VALUES
(1, 'Inicio', 'fas fa-home', 'Modulo de inicio', 1, 'web', 1),
(2, 'Perfil', 'fas fa-user', 'Perfil usuario', 2, 'private/web/perfil/Profile', 1),
(3, 'Menu', 'fas fa-bars', 'Modulo de crud del menu', 999, NULL, 1),
(4, 'Catálogo de S.', 'fas fa-toolbox', 'Modulo de crud de Catálogo de servicio', 3, NULL, 1),
(5, 'Ventas', 'fas fa-bag-shopping', 'Modulo de ventas', 5, NULL, 1),
(6, 'Usuarios', 'fas fa-user', 'Modulo de Usuarios', 6, NULL, 1),
(7, 'Sucursales', 'fas fa-building', 'Modulo de Sucursales', 7, 'private/web/sucursales/Sucursales', 1),
(8, 'Administración', 'fa fa-cog', 'Modulo de Administración', 8, NULL, 1),
(9, 'Finanzas', 'fa fa-dollar', 'Modulo de finanzas', 6, NULL, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `municipios`
--

CREATE TABLE `municipios` (
  `id_estado` int(11) NOT NULL,
  `id_municipio` int(11) NOT NULL,
  `nombre_municipio` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `municipios`
--

INSERT INTO `municipios` (`id_estado`, `id_municipio`, `nombre_municipio`) VALUES
(1, 1, 'Aguascalientes'),
(1, 2, 'Asientos'),
(1, 3, 'Calvillo'),
(1, 4, 'Cosío'),
(1, 5, 'Jesús María'),
(1, 6, 'Pabellón De Arteaga'),
(1, 7, 'Rincón De Romos'),
(1, 8, 'San José De Gracia'),
(1, 9, 'Tepezalá'),
(1, 10, 'El Llano'),
(1, 11, 'San Francisco De Los Romo'),
(2, 1, 'Ensenada'),
(2, 2, 'Mexicali'),
(2, 3, 'Tecate'),
(2, 4, 'Tijuana'),
(2, 5, 'Playas De Rosarito'),
(3, 1, 'Comondú'),
(3, 2, 'Mulegé'),
(3, 3, 'La Paz'),
(3, 4, 'Los Cabos'),
(3, 5, 'Loreto'),
(4, 1, 'Calkiní'),
(4, 2, 'Campeche'),
(4, 3, 'Carmen'),
(4, 4, 'Champotón'),
(4, 5, 'Hecelchakán'),
(4, 6, 'Hopelchén'),
(4, 7, 'Palizada'),
(4, 8, 'Tenabo'),
(4, 9, 'Escárcega'),
(4, 10, 'Calakmul'),
(4, 11, 'Candelaria'),
(5, 1, 'Acacoyagua'),
(5, 2, 'Acala'),
(5, 3, 'Acapetahua'),
(5, 4, 'Altamirano'),
(5, 5, 'Amatán'),
(5, 6, 'Amatenango De La Frontera'),
(5, 7, 'Amatenango Del Valle'),
(5, 8, 'Angel Albino Corzo'),
(5, 9, 'Arriaga'),
(5, 10, 'Bejucal De Ocampo'),
(5, 11, 'Bella Vista'),
(5, 12, 'Berriozábal'),
(5, 13, 'Bochil'),
(5, 14, 'El Bosque'),
(5, 15, 'Cacahoatán'),
(5, 16, 'Catazajá'),
(5, 17, 'Cintalapa'),
(5, 18, 'Coapilla'),
(5, 19, 'Comitán De Domínguez'),
(5, 20, 'La Concordia'),
(5, 21, 'Copainalá'),
(5, 22, 'Chalchihuitán'),
(5, 23, 'Chamula'),
(5, 24, 'Chanal'),
(5, 25, 'Chapultenango'),
(5, 26, 'Chenalhó'),
(5, 27, 'Chiapa De Corzo'),
(5, 28, 'Chiapilla'),
(5, 29, 'Chicoasén'),
(5, 30, 'Chicomuselo'),
(5, 31, 'Chilón'),
(5, 32, 'Escuintla'),
(5, 33, 'Francisco León'),
(5, 34, 'Frontera Comalapa'),
(5, 35, 'Frontera Hidalgo'),
(5, 36, 'La Grandeza'),
(5, 37, 'Huehuetán'),
(5, 38, 'Huixtán'),
(5, 39, 'Huitiupán'),
(5, 40, 'Huixtla'),
(5, 41, 'La Independencia'),
(5, 42, 'Ixhuatán'),
(5, 43, 'Ixtacomitán'),
(5, 44, 'Ixtapa'),
(5, 45, 'Ixtapangajoya'),
(5, 46, 'Jiquipilas'),
(5, 47, 'Jitotol'),
(5, 48, 'Juárez'),
(5, 49, 'Larráinzar'),
(5, 50, 'La Libertad'),
(5, 51, 'Mapastepec'),
(5, 52, 'Las Margaritas'),
(5, 53, 'Mazapa De Madero'),
(5, 54, 'Mazatán'),
(5, 55, 'Metapa'),
(5, 56, 'Mitontic'),
(5, 57, 'Motozintla'),
(5, 58, 'Nicolás Ruíz'),
(5, 59, 'Ocosingo'),
(5, 60, 'Ocotepec'),
(5, 61, 'Ocozocoautla De Espinosa'),
(5, 62, 'Ostuacán'),
(5, 63, 'Osumacinta'),
(5, 64, 'Oxchuc'),
(5, 65, 'Palenque'),
(5, 66, 'Pantelhó'),
(5, 67, 'Pantepec'),
(5, 68, 'Pichucalco'),
(5, 69, 'Pijijiapan'),
(5, 70, 'El Porvenir'),
(5, 71, 'Villa Comaltitlán'),
(5, 72, 'Pueblo Nuevo Solistahuacán'),
(5, 73, 'Rayón'),
(5, 74, 'Reforma'),
(5, 75, 'Las Rosas'),
(5, 76, 'Sabanilla'),
(5, 77, 'Salto De Agua'),
(5, 78, 'San Cristóbal De Las Casas'),
(5, 79, 'San Fernando'),
(5, 80, 'Siltepec'),
(5, 81, 'Simojovel'),
(5, 82, 'Sitalá'),
(5, 83, 'Socoltenango'),
(5, 84, 'Solosuchiapa'),
(5, 85, 'Soyaló'),
(5, 86, 'Suchiapa'),
(5, 87, 'Suchiate'),
(5, 88, 'Sunuapa'),
(5, 89, 'Tapachula'),
(5, 90, 'Tapalapa'),
(5, 91, 'Tapilula'),
(5, 92, 'Tecpatán'),
(5, 93, 'Tenejapa'),
(5, 94, 'Teopisca'),
(5, 95, 'Tila'),
(5, 96, 'Tonalá'),
(5, 97, 'Totolapa'),
(5, 98, 'La Trinitaria'),
(5, 99, 'Tumbalá'),
(5, 100, 'Tuxtla Gutiérrez'),
(5, 101, 'Tuxtla Chico'),
(5, 102, 'Tuzantán'),
(5, 103, 'Tzimol'),
(5, 104, 'Unión Juárez'),
(5, 105, 'Venustiano Carranza'),
(5, 106, 'Villa Corzo'),
(5, 107, 'Villaflores'),
(5, 108, 'Yajalón'),
(5, 109, 'San Lucas'),
(5, 110, 'Zinacantán'),
(5, 111, 'San Juan Cancuc'),
(5, 112, 'Aldama'),
(5, 113, 'Benemérito De Las Américas'),
(5, 114, 'Maravilla Tenejapa'),
(5, 115, 'Marqués De Comillas'),
(5, 116, 'Montecristo De Guerrero'),
(5, 117, 'San Andrés Duraznal'),
(5, 118, 'Santiago El Pinar'),
(6, 1, 'Ahumada'),
(6, 2, 'Aldama'),
(6, 3, 'Allende'),
(6, 4, 'Aquiles Serdán'),
(6, 5, 'Ascensión'),
(6, 6, 'Bachíniva'),
(6, 7, 'Balleza'),
(6, 8, 'Batopilas'),
(6, 9, 'Bocoyna'),
(6, 10, 'Buenaventura'),
(6, 11, 'Camargo'),
(6, 12, 'Carichí'),
(6, 13, 'Casas Grandes'),
(6, 14, 'Coronado'),
(6, 15, 'Coyame Del Sotol'),
(6, 16, 'La Cruz'),
(6, 17, 'Cuauhtémoc'),
(6, 18, 'Cusihuiriachi'),
(6, 19, 'Chihuahua'),
(6, 20, 'Chínipas'),
(6, 21, 'Delicias'),
(6, 22, 'Dr. Belisario Domínguez'),
(6, 23, 'Galeana'),
(6, 24, 'Santa Isabel'),
(6, 25, 'Gómez Farías'),
(6, 26, 'Gran Morelos'),
(6, 27, 'Guachochi'),
(6, 28, 'Guadalupe'),
(6, 29, 'Guadalupe Y Calvo'),
(6, 30, 'Guazapares'),
(6, 31, 'Guerrero'),
(6, 32, 'Hidalgo Del Parral'),
(6, 33, 'Huejotitán'),
(6, 34, 'Ignacio Zaragoza'),
(6, 35, 'Janos'),
(6, 36, 'Jiménez'),
(6, 37, 'Juárez'),
(6, 38, 'Julimes'),
(6, 39, 'López'),
(6, 40, 'Madera'),
(6, 41, 'Maguarichi'),
(6, 42, 'Manuel Benavides'),
(6, 43, 'Matachí'),
(6, 44, 'Matamoros'),
(6, 45, 'Meoqui'),
(6, 46, 'Morelos'),
(6, 47, 'Moris'),
(6, 48, 'Namiquipa'),
(6, 49, 'Nonoava'),
(6, 50, 'Nuevo Casas Grandes'),
(6, 51, 'Ocampo'),
(6, 52, 'Ojinaga'),
(6, 53, 'Praxedis G. Guerrero'),
(6, 54, 'Riva Palacio'),
(6, 55, 'Rosales'),
(6, 56, 'Rosario'),
(6, 57, 'San Francisco De Borja'),
(6, 58, 'San Francisco De Conchos'),
(6, 59, 'San Francisco Del Oro'),
(6, 60, 'Santa Bárbara'),
(6, 61, 'Satevó'),
(6, 62, 'Saucillo'),
(6, 63, 'Temósachic'),
(6, 64, 'El Tule'),
(6, 65, 'Urique'),
(6, 66, 'Uruachi'),
(6, 67, 'Valle De Zaragoza'),
(7, 1, 'Azcapotzalco'),
(7, 2, 'Coyoacán'),
(7, 3, 'Cuajimalpa De Morelos'),
(7, 4, 'Gustavo A. Madero'),
(7, 5, 'Iztacalco'),
(7, 6, 'Iztapalapa'),
(7, 7, 'La Magdalena Contreras'),
(7, 8, 'Milpa Alta'),
(7, 9, 'Álvaro Obregón'),
(7, 10, 'Tláhuac'),
(7, 11, 'Tlalpan'),
(7, 12, 'Xochimilco'),
(7, 13, 'Benito Juárez'),
(7, 14, 'Cuauhtémoc'),
(7, 15, 'Miguel Hidalgo'),
(7, 16, 'Venustiano Carranza'),
(8, 1, 'Abasolo'),
(8, 2, 'Acuña'),
(8, 3, 'Allende'),
(8, 4, 'Arteaga'),
(8, 5, 'Candela'),
(8, 6, 'Castaños'),
(8, 7, 'Cuatro Ciénegas'),
(8, 8, 'Escobedo'),
(8, 9, 'Francisco I. Madero'),
(8, 10, 'Frontera'),
(8, 11, 'General Cepeda'),
(8, 12, 'Guerrero'),
(8, 13, 'Hidalgo'),
(8, 14, 'Jiménez'),
(8, 15, 'Juárez'),
(8, 16, 'Lamadrid'),
(8, 17, 'Matamoros'),
(8, 18, 'Monclova'),
(8, 19, 'Morelos'),
(8, 20, 'Múzquiz'),
(8, 21, 'Nadadores'),
(8, 22, 'Nava'),
(8, 23, 'Ocampo'),
(8, 24, 'Parras'),
(8, 25, 'Piedras Negras'),
(8, 26, 'Progreso'),
(8, 27, 'Ramos Arizpe'),
(8, 28, 'Sabinas'),
(8, 29, 'Sacramento'),
(8, 30, 'Saltillo'),
(8, 31, 'San Buenaventura'),
(8, 32, 'San Juan De Sabinas'),
(8, 33, 'San Pedro'),
(8, 34, 'Sierra Mojada'),
(8, 35, 'Torreón'),
(8, 36, 'Viesca'),
(8, 37, 'Villa Unión'),
(8, 38, 'Zaragoza'),
(9, 1, 'Armería'),
(9, 2, 'Colima'),
(9, 3, 'Comala'),
(9, 4, 'Coquimatlán'),
(9, 5, 'Cuauhtémoc'),
(9, 6, 'Ixtlahuacán'),
(9, 7, 'Manzanillo'),
(9, 8, 'Minatitlán'),
(9, 9, 'Tecomán'),
(9, 10, 'Villa De Álvarez'),
(10, 1, 'Canatlán'),
(10, 2, 'Canelas'),
(10, 3, 'Coneto De Comonfort'),
(10, 4, 'Cuencamé'),
(10, 5, 'Durango'),
(10, 6, 'General Simón Bolívar'),
(10, 7, 'Gómez Palacio'),
(10, 8, 'Guadalupe Victoria'),
(10, 9, 'Guanaceví'),
(10, 10, 'Hidalgo'),
(10, 11, 'Indé'),
(10, 12, 'Lerdo'),
(10, 13, 'Mapimí'),
(10, 14, 'Mezquital'),
(10, 15, 'Nazas'),
(10, 16, 'Nombre De Dios'),
(10, 17, 'Ocampo'),
(10, 18, 'El Oro'),
(10, 19, 'Otáez'),
(10, 20, 'Pánuco De Coronado'),
(10, 21, 'Peñón Blanco'),
(10, 22, 'Poanas'),
(10, 23, 'Pueblo Nuevo'),
(10, 24, 'Rodeo'),
(10, 25, 'San Bernardo'),
(10, 26, 'San Dimas'),
(10, 27, 'San Juan De Guadalupe'),
(10, 28, 'San Juan Del Río'),
(10, 29, 'San Luis Del Cordero'),
(10, 30, 'San Pedro Del Gallo'),
(10, 31, 'Santa Clara'),
(10, 32, 'Santiago Papasquiaro'),
(10, 33, 'Súchil'),
(10, 34, 'Tamazula'),
(10, 35, 'Tepehuanes'),
(10, 36, 'Tlahualilo'),
(10, 37, 'Topia'),
(10, 38, 'Vicente Guerrero'),
(10, 39, 'Nuevo Ideal'),
(11, 1, 'Abasolo'),
(11, 2, 'Acámbaro'),
(11, 3, 'San Miguel De Allende'),
(11, 4, 'Apaseo El Alto'),
(11, 5, 'Apaseo El Grande'),
(11, 6, 'Atarjea'),
(11, 7, 'Celaya'),
(11, 8, 'Manuel Doblado'),
(11, 9, 'Comonfort'),
(11, 10, 'Coroneo'),
(11, 11, 'Cortazar'),
(11, 12, 'Cuerámaro'),
(11, 13, 'Doctor Mora'),
(11, 14, 'Dolores Hidalgo Cuna De La Independencia Nacional'),
(11, 15, 'Guanajuato'),
(11, 16, 'Huanímaro'),
(11, 17, 'Irapuato'),
(11, 18, 'Jaral Del Progreso'),
(11, 19, 'Jerécuaro'),
(11, 20, 'León'),
(11, 21, 'Moroleón'),
(11, 22, 'Ocampo'),
(11, 23, 'Pénjamo'),
(11, 24, 'Pueblo Nuevo'),
(11, 25, 'Purísima Del Rincón'),
(11, 26, 'Romita'),
(11, 27, 'Salamanca'),
(11, 28, 'Salvatierra'),
(11, 29, 'San Diego De La Unión'),
(11, 30, 'San Felipe'),
(11, 31, 'San Francisco Del Rincón'),
(11, 32, 'San José Iturbide'),
(11, 33, 'San Luis De La Paz'),
(11, 34, 'Santa Catarina'),
(11, 35, 'Santa Cruz De Juventino Rosas'),
(11, 36, 'Santiago Maravatío'),
(11, 37, 'Silao De La Victoria'),
(11, 38, 'Tarandacuao'),
(11, 39, 'Tarimoro'),
(11, 40, 'Tierra Blanca'),
(11, 41, 'Uriangato'),
(11, 42, 'Valle De Santiago'),
(11, 43, 'Victoria'),
(11, 44, 'Villagrán'),
(11, 45, 'Xichú'),
(11, 46, 'Yuriria'),
(12, 1, 'Acapulco De Juárez'),
(12, 2, 'Ahuacuotzingo'),
(12, 3, 'Ajuchitlán Del Progreso'),
(12, 4, 'Alcozauca De Guerrero'),
(12, 5, 'Alpoyeca'),
(12, 6, 'Apaxtla'),
(12, 7, 'Arcelia'),
(12, 8, 'Atenango Del Río'),
(12, 9, 'Atlamajalcingo Del Monte'),
(12, 10, 'Atlixtac'),
(12, 11, 'Atoyac De Álvarez'),
(12, 12, 'Ayutla De Los Libres'),
(12, 13, 'Azoyú'),
(12, 14, 'Benito Juárez'),
(12, 15, 'Buenavista De Cuéllar'),
(12, 16, 'Coahuayutla De José María Izazaga'),
(12, 17, 'Cocula'),
(12, 18, 'Copala'),
(12, 19, 'Copalillo'),
(12, 20, 'Copanatoyac'),
(12, 21, 'Coyuca De Benítez'),
(12, 22, 'Coyuca De Catalán'),
(12, 23, 'Cuajinicuilapa'),
(12, 24, 'Cualác'),
(12, 25, 'Cuautepec'),
(12, 26, 'Cuetzala Del Progreso'),
(12, 27, 'Cutzamala De Pinzón'),
(12, 28, 'Chilapa De Álvarez'),
(12, 29, 'Chilpancingo De Los Bravo'),
(12, 30, 'Florencio Villarreal'),
(12, 31, 'General Canuto A. Neri'),
(12, 32, 'General Heliodoro Castillo'),
(12, 33, 'Huamuxtitlán'),
(12, 34, 'Huitzuco De Los Figueroa'),
(12, 35, 'Iguala De La Independencia'),
(12, 36, 'Igualapa'),
(12, 37, 'Ixcateopan De Cuauhtémoc'),
(12, 38, 'Zihuatanejo De Azueta'),
(12, 39, 'Juan R. Escudero'),
(12, 40, 'Leonardo Bravo'),
(12, 41, 'Malinaltepec'),
(12, 42, 'Mártir De Cuilapan'),
(12, 43, 'Metlatónoc'),
(12, 44, 'Mochitlán'),
(12, 45, 'Olinalá'),
(12, 46, 'Ometepec'),
(12, 47, 'Pedro Ascencio Alquisiras'),
(12, 48, 'Petatlán'),
(12, 49, 'Pilcaya'),
(12, 50, 'Pungarabato'),
(12, 51, 'Quechultenango'),
(12, 52, 'San Luis Acatlán'),
(12, 53, 'San Marcos'),
(12, 54, 'San Miguel Totolapan'),
(12, 55, 'Taxco De Alarcón'),
(12, 56, 'Tecoanapa'),
(12, 57, 'Técpan De Galeana'),
(12, 58, 'Teloloapan'),
(12, 59, 'Tepecoacuilco De Trujano'),
(12, 60, 'Tetipac'),
(12, 61, 'Tixtla De Guerrero'),
(12, 62, 'Tlacoachistlahuaca'),
(12, 63, 'Tlacoapa'),
(12, 64, 'Tlalchapa'),
(12, 65, 'Tlalixtaquilla De Maldonado'),
(12, 66, 'Tlapa De Comonfort'),
(12, 67, 'Tlapehuala'),
(12, 68, 'La Unión De Isidoro Montes De Oca'),
(12, 69, 'Xalpatláhuac'),
(12, 70, 'Xochihuehuetlán'),
(12, 71, 'Xochistlahuaca'),
(12, 72, 'Zapotitlán Tablas'),
(12, 73, 'Zirándaro'),
(12, 74, 'Zitlala'),
(12, 75, 'Eduardo Neri'),
(12, 76, 'Acatepec'),
(12, 77, 'Marquelia'),
(12, 78, 'Cochoapa El Grande'),
(12, 79, 'José Joaquín De Herrera'),
(12, 80, 'Juchitán'),
(12, 81, 'Iliatenco'),
(13, 1, 'Acatlán'),
(13, 2, 'Acaxochitlán'),
(13, 3, 'Actopan'),
(13, 4, 'Agua Blanca De Iturbide'),
(13, 5, 'Ajacuba'),
(13, 6, 'Alfajayucan'),
(13, 7, 'Almoloya'),
(13, 8, 'Apan'),
(13, 9, 'El Arenal'),
(13, 10, 'Atitalaquia'),
(13, 11, 'Atlapexco'),
(13, 12, 'Atotonilco El Grande'),
(13, 13, 'Atotonilco De Tula'),
(13, 14, 'Calnali'),
(13, 15, 'Cardonal'),
(13, 16, 'Cuautepec De Hinojosa'),
(13, 17, 'Chapantongo'),
(13, 18, 'Chapulhuacán'),
(13, 19, 'Chilcuautla'),
(13, 20, 'Eloxochitlán'),
(13, 21, 'Emiliano Zapata'),
(13, 22, 'Epazoyucan'),
(13, 23, 'Francisco I. Madero'),
(13, 24, 'Huasca De Ocampo'),
(13, 25, 'Huautla'),
(13, 26, 'Huazalingo'),
(13, 27, 'Huehuetla'),
(13, 28, 'Huejutla De Reyes'),
(13, 29, 'Huichapan'),
(13, 30, 'Ixmiquilpan'),
(13, 31, 'Jacala De Ledezma'),
(13, 32, 'Jaltocán'),
(13, 33, 'Juárez Hidalgo'),
(13, 34, 'Lolotla'),
(13, 35, 'Metepec'),
(13, 36, 'San Agustín Metzquititlán'),
(13, 37, 'Metztitlán'),
(13, 38, 'Mineral Del Chico'),
(13, 39, 'Mineral Del Monte'),
(13, 40, 'La Misión'),
(13, 41, 'Mixquiahuala De Juárez'),
(13, 42, 'Molango De Escamilla'),
(13, 43, 'Nicolás Flores'),
(13, 44, 'Nopala De Villagrán'),
(13, 45, 'Omitlán De Juárez'),
(13, 46, 'San Felipe Orizatlán'),
(13, 47, 'Pacula'),
(13, 48, 'Pachuca De Soto'),
(13, 49, 'Pisaflores'),
(13, 50, 'Progreso De Obregón'),
(13, 51, 'Mineral De La Reforma'),
(13, 52, 'San Agustín Tlaxiaca'),
(13, 53, 'San Bartolo Tutotepec'),
(13, 54, 'San Salvador'),
(13, 55, 'Santiago De Anaya'),
(13, 56, 'Santiago Tulantepec De Lugo Guerrero'),
(13, 57, 'Singuilucan'),
(13, 58, 'Tasquillo'),
(13, 59, 'Tecozautla'),
(13, 60, 'Tenango De Doria'),
(13, 61, 'Tepeapulco'),
(13, 62, 'Tepehuacán De Guerrero'),
(13, 63, 'Tepeji Del Río De Ocampo'),
(13, 64, 'Tepetitlán'),
(13, 65, 'Tetepango'),
(13, 66, 'Villa De Tezontepec'),
(13, 67, 'Tezontepec De Aldama'),
(13, 68, 'Tianguistengo'),
(13, 69, 'Tizayuca'),
(13, 70, 'Tlahuelilpan'),
(13, 71, 'Tlahuiltepa'),
(13, 72, 'Tlanalapa'),
(13, 73, 'Tlanchinol'),
(13, 74, 'Tlaxcoapan'),
(13, 75, 'Tolcayuca'),
(13, 76, 'Tula De Allende'),
(13, 77, 'Tulancingo De Bravo'),
(13, 78, 'Xochiatipan'),
(13, 79, 'Xochicoatlán'),
(13, 80, 'Yahualica'),
(13, 81, 'Zacualtipán De Ángeles'),
(13, 82, 'Zapotlán De Juárez'),
(13, 83, 'Zempoala'),
(13, 84, 'Zimapán'),
(14, 1, 'Acatic'),
(14, 2, 'Acatlán De Juárez'),
(14, 3, 'Ahualulco De Mercado'),
(14, 4, 'Amacueca'),
(14, 5, 'Amatitán'),
(14, 6, 'Ameca'),
(14, 7, 'San Juanito De Escobedo'),
(14, 8, 'Arandas'),
(14, 9, 'El Arenal'),
(14, 10, 'Atemajac De Brizuela'),
(14, 11, 'Atengo'),
(14, 12, 'Atenguillo'),
(14, 13, 'Atotonilco El Alto'),
(14, 14, 'Atoyac'),
(14, 15, 'Autlán De Navarro'),
(14, 16, 'Ayotlán'),
(14, 17, 'Ayutla'),
(14, 18, 'La Barca'),
(14, 19, 'Bolaños'),
(14, 20, 'Cabo Corrientes'),
(14, 21, 'Casimiro Castillo'),
(14, 22, 'Cihuatlán'),
(14, 23, 'Zapotlán El Grande'),
(14, 24, 'Cocula'),
(14, 25, 'Colotlán'),
(14, 26, 'Concepción De Buenos Aires'),
(14, 27, 'Cuautitlán De García Barragán'),
(14, 28, 'Cuautla'),
(14, 29, 'Cuquío'),
(14, 30, 'Chapala'),
(14, 31, 'Chimaltitán'),
(14, 32, 'Chiquilistlán'),
(14, 33, 'Degollado'),
(14, 34, 'Ejutla'),
(14, 35, 'Encarnación De Díaz'),
(14, 36, 'Etzatlán'),
(14, 37, 'El Grullo'),
(14, 38, 'Guachinango'),
(14, 39, 'Guadalajara'),
(14, 40, 'Hostotipaquillo'),
(14, 41, 'Huejúcar'),
(14, 42, 'Huejuquilla El Alto'),
(14, 43, 'La Huerta'),
(14, 44, 'Ixtlahuacán De Los Membrillos'),
(14, 45, 'Ixtlahuacán Del Río'),
(14, 46, 'Jalostotitlán'),
(14, 47, 'Jamay'),
(14, 48, 'Jesús María'),
(14, 49, 'Jilotlán De Los Dolores'),
(14, 50, 'Jocotepec'),
(14, 51, 'Juanacatlán'),
(14, 52, 'Juchitlán'),
(14, 53, 'Lagos De Moreno'),
(14, 54, 'El Limón'),
(14, 55, 'Magdalena'),
(14, 56, 'Santa María Del Oro'),
(14, 57, 'La Manzanilla De La Paz'),
(14, 58, 'Mascota'),
(14, 59, 'Mazamitla'),
(14, 60, 'Mexticacán'),
(14, 61, 'Mezquitic'),
(14, 62, 'Mixtlán'),
(14, 63, 'Ocotlán'),
(14, 64, 'Ojuelos De Jalisco'),
(14, 65, 'Pihuamo'),
(14, 66, 'Poncitlán'),
(14, 67, 'Puerto Vallarta'),
(14, 68, 'Villa Purificación'),
(14, 69, 'Quitupan'),
(14, 70, 'El Salto'),
(14, 71, 'San Cristóbal De La Barranca'),
(14, 72, 'San Diego De Alejandría'),
(14, 73, 'San Juan De Los Lagos'),
(14, 74, 'San Julián'),
(14, 75, 'San Marcos'),
(14, 76, 'San Martín De Bolaños'),
(14, 77, 'San Martín Hidalgo'),
(14, 78, 'San Miguel El Alto'),
(14, 79, 'Gómez Farías'),
(14, 80, 'San Sebastián Del Oeste'),
(14, 81, 'Santa María De Los Ángeles'),
(14, 82, 'Sayula'),
(14, 83, 'Tala'),
(14, 84, 'Talpa De Allende'),
(14, 85, 'Tamazula De Gordiano'),
(14, 86, 'Tapalpa'),
(14, 87, 'Tecalitlán'),
(14, 88, 'Tecolotlán'),
(14, 89, 'Techaluta De Montenegro'),
(14, 90, 'Tenamaxtlán'),
(14, 91, 'Teocaltiche'),
(14, 92, 'Teocuitatlán De Corona'),
(14, 93, 'Tepatitlán De Morelos'),
(14, 94, 'Tequila'),
(14, 95, 'Teuchitlán'),
(14, 96, 'Tizapán El Alto'),
(14, 97, 'Tlajomulco De Zúñiga'),
(14, 98, 'San Pedro Tlaquepaque'),
(14, 99, 'Tolimán'),
(14, 100, 'Tomatlán'),
(14, 101, 'Tonalá'),
(14, 102, 'Tonaya'),
(14, 103, 'Tonila'),
(14, 104, 'Totatiche'),
(14, 105, 'Tototlán'),
(14, 106, 'Tuxcacuesco'),
(14, 107, 'Tuxcueca'),
(14, 108, 'Tuxpan'),
(14, 109, 'Unión De San Antonio'),
(14, 110, 'Unión De Tula'),
(14, 111, 'Valle De Guadalupe'),
(14, 112, 'Valle De Juárez'),
(14, 113, 'San Gabriel'),
(14, 114, 'Villa Corona'),
(14, 115, 'Villa Guerrero'),
(14, 116, 'Villa Hidalgo'),
(14, 117, 'Cañadas De Obregón'),
(14, 118, 'Yahualica De González Gallo'),
(14, 119, 'Zacoalco De Torres'),
(14, 120, 'Zapopan'),
(14, 121, 'Zapotiltic'),
(14, 122, 'Zapotitlán De Vadillo'),
(14, 123, 'Zapotlán Del Rey'),
(14, 124, 'Zapotlanejo'),
(14, 125, 'San Ignacio Cerro Gordo'),
(15, 1, 'Acambay De Ruíz Castañeda'),
(15, 2, 'Acolman'),
(15, 3, 'Aculco'),
(15, 4, 'Almoloya De Alquisiras'),
(15, 5, 'Almoloya De Juárez'),
(15, 6, 'Almoloya Del Río'),
(15, 7, 'Amanalco'),
(15, 8, 'Amatepec'),
(15, 9, 'Amecameca'),
(15, 10, 'Apaxco'),
(15, 11, 'Atenco'),
(15, 12, 'Atizapán'),
(15, 13, 'Atizapán De Zaragoza'),
(15, 14, 'Atlacomulco'),
(15, 15, 'Atlautla'),
(15, 16, 'Axapusco'),
(15, 17, 'Ayapango'),
(15, 18, 'Calimaya'),
(15, 19, 'Capulhuac'),
(15, 20, 'Coacalco De Berriozábal'),
(15, 21, 'Coatepec Harinas'),
(15, 22, 'Cocotitlán'),
(15, 23, 'Coyotepec'),
(15, 24, 'Cuautitlán'),
(15, 25, 'Chalco'),
(15, 26, 'Chapa De Mota'),
(15, 27, 'Chapultepec'),
(15, 28, 'Chiautla'),
(15, 29, 'Chicoloapan'),
(15, 30, 'Chiconcuac'),
(15, 31, 'Chimalhuacán'),
(15, 32, 'Donato Guerra'),
(15, 33, 'Ecatepec De Morelos'),
(15, 34, 'Ecatzingo'),
(15, 35, 'Huehuetoca'),
(15, 36, 'Hueypoxtla'),
(15, 37, 'Huixquilucan'),
(15, 38, 'Isidro Fabela'),
(15, 39, 'Ixtapaluca'),
(15, 40, 'Ixtapan De La Sal'),
(15, 41, 'Ixtapan Del Oro'),
(15, 42, 'Ixtlahuaca'),
(15, 43, 'Xalatlaco'),
(15, 44, 'Jaltenco'),
(15, 45, 'Jilotepec'),
(15, 46, 'Jilotzingo'),
(15, 47, 'Jiquipilco'),
(15, 48, 'Jocotitlán'),
(15, 49, 'Joquicingo'),
(15, 50, 'Juchitepec'),
(15, 51, 'Lerma'),
(15, 52, 'Malinalco'),
(15, 53, 'Melchor Ocampo'),
(15, 54, 'Metepec'),
(15, 55, 'Mexicaltzingo'),
(15, 56, 'Morelos'),
(15, 57, 'Naucalpan De Juárez'),
(15, 58, 'Nezahualcóyotl'),
(15, 59, 'Nextlalpan'),
(15, 60, 'Nicolás Romero'),
(15, 61, 'Nopaltepec'),
(15, 62, 'Ocoyoacac'),
(15, 63, 'Ocuilan'),
(15, 64, 'El Oro'),
(15, 65, 'Otumba'),
(15, 66, 'Otzoloapan'),
(15, 67, 'Otzolotepec'),
(15, 68, 'Ozumba'),
(15, 69, 'Papalotla'),
(15, 70, 'La Paz'),
(15, 71, 'Polotitlán'),
(15, 72, 'Rayón'),
(15, 73, 'San Antonio La Isla'),
(15, 74, 'San Felipe Del Progreso'),
(15, 75, 'San Martín De Las Pirámides'),
(15, 76, 'San Mateo Atenco'),
(15, 77, 'San Simón De Guerrero'),
(15, 78, 'Santo Tomás'),
(15, 79, 'Soyaniquilpan De Juárez'),
(15, 80, 'Sultepec'),
(15, 81, 'Tecámac'),
(15, 82, 'Tejupilco'),
(15, 83, 'Temamatla'),
(15, 84, 'Temascalapa'),
(15, 85, 'Temascalcingo'),
(15, 86, 'Temascaltepec'),
(15, 87, 'Temoaya'),
(15, 88, 'Tenancingo'),
(15, 89, 'Tenango Del Aire'),
(15, 90, 'Tenango Del Valle'),
(15, 91, 'Teoloyucan'),
(15, 92, 'Teotihuacán'),
(15, 93, 'Tepetlaoxtoc'),
(15, 94, 'Tepetlixpa'),
(15, 95, 'Tepotzotlán'),
(15, 96, 'Tequixquiac'),
(15, 97, 'Texcaltitlán'),
(15, 98, 'Texcalyacac'),
(15, 99, 'Texcoco'),
(15, 100, 'Tezoyuca'),
(15, 101, 'Tianguistenco'),
(15, 102, 'Timilpan'),
(15, 103, 'Tlalmanalco'),
(15, 104, 'Tlalnepantla De Baz'),
(15, 105, 'Tlatlaya'),
(15, 106, 'Toluca'),
(15, 107, 'Tonatico'),
(15, 108, 'Tultepec'),
(15, 109, 'Tultitlán'),
(15, 110, 'Valle De Bravo'),
(15, 111, 'Villa De Allende'),
(15, 112, 'Villa Del Carbón'),
(15, 113, 'Villa Guerrero'),
(15, 114, 'Villa Victoria'),
(15, 115, 'Xonacatlán'),
(15, 116, 'Zacazonapan'),
(15, 117, 'Zacualpan'),
(15, 118, 'Zinacantepec'),
(15, 119, 'Zumpahuacán'),
(15, 120, 'Zumpango'),
(15, 121, 'Cuautitlán Izcalli'),
(15, 122, 'Valle De Chalco Solidaridad'),
(15, 123, 'Luvianos'),
(15, 124, 'San José Del Rincón'),
(15, 125, 'Tonanitla'),
(16, 1, 'Acuitzio'),
(16, 2, 'Aguililla'),
(16, 3, 'Álvaro Obregón'),
(16, 4, 'Angamacutiro'),
(16, 5, 'Angangueo'),
(16, 6, 'Apatzingán'),
(16, 7, 'Aporo'),
(16, 8, 'Aquila'),
(16, 9, 'Ario'),
(16, 10, 'Arteaga'),
(16, 11, 'Briseñas'),
(16, 12, 'Buenavista'),
(16, 13, 'Carácuaro'),
(16, 14, 'Coahuayana'),
(16, 15, 'Coalcomán De Vázquez Pallares'),
(16, 16, 'Coeneo'),
(16, 17, 'Contepec'),
(16, 18, 'Copándaro'),
(16, 19, 'Cotija'),
(16, 20, 'Cuitzeo'),
(16, 21, 'Charapan'),
(16, 22, 'Charo'),
(16, 23, 'Chavinda'),
(16, 24, 'Cherán'),
(16, 25, 'Chilchota'),
(16, 26, 'Chinicuila'),
(16, 27, 'Chucándiro'),
(16, 28, 'Churintzio'),
(16, 29, 'Churumuco'),
(16, 30, 'Ecuandureo'),
(16, 31, 'Epitacio Huerta'),
(16, 32, 'Erongarícuaro'),
(16, 33, 'Gabriel Zamora'),
(16, 34, 'Hidalgo'),
(16, 35, 'La Huacana'),
(16, 36, 'Huandacareo'),
(16, 37, 'Huaniqueo'),
(16, 38, 'Huetamo'),
(16, 39, 'Huiramba'),
(16, 40, 'Indaparapeo'),
(16, 41, 'Irimbo'),
(16, 42, 'Ixtlán'),
(16, 43, 'Jacona'),
(16, 44, 'Jiménez'),
(16, 45, 'Jiquilpan'),
(16, 46, 'Juárez'),
(16, 47, 'Jungapeo'),
(16, 48, 'Lagunillas'),
(16, 49, 'Madero'),
(16, 50, 'Maravatío'),
(16, 51, 'Marcos Castellanos'),
(16, 52, 'Lázaro Cárdenas'),
(16, 53, 'Morelia'),
(16, 54, 'Morelos'),
(16, 55, 'Múgica'),
(16, 56, 'Nahuatzen'),
(16, 57, 'Nocupétaro'),
(16, 58, 'Nuevo Parangaricutiro'),
(16, 59, 'Nuevo Urecho'),
(16, 60, 'Numarán'),
(16, 61, 'Ocampo'),
(16, 62, 'Pajacuarán'),
(16, 63, 'Panindícuaro'),
(16, 64, 'Parácuaro'),
(16, 65, 'Paracho'),
(16, 66, 'Pátzcuaro'),
(16, 67, 'Penjamillo'),
(16, 68, 'Peribán'),
(16, 69, 'La Piedad'),
(16, 70, 'Purépero'),
(16, 71, 'Puruándiro'),
(16, 72, 'Querétaro'),
(16, 73, 'Quiroga'),
(16, 74, 'Cojumatlán De Régules'),
(16, 75, 'Los Reyes'),
(16, 76, 'Sahuayo'),
(16, 77, 'San Lucas'),
(16, 78, 'Santa Ana Maya'),
(16, 79, 'Salvador Escalante'),
(16, 80, 'Senguio'),
(16, 81, 'Susupuato'),
(16, 82, 'Tacámbaro'),
(16, 83, 'Tancítaro'),
(16, 84, 'Tangamandapio'),
(16, 85, 'Tangancícuaro'),
(16, 86, 'Tanhuato'),
(16, 87, 'Taretan'),
(16, 88, 'Tarímbaro'),
(16, 89, 'Tepalcatepec'),
(16, 90, 'Tingambato'),
(16, 91, 'Tingüindín'),
(16, 92, 'Tiquicheo De Nicolás Romero'),
(16, 93, 'Tlalpujahua'),
(16, 94, 'Tlazazalca'),
(16, 95, 'Tocumbo'),
(16, 96, 'Tumbiscatío'),
(16, 97, 'Turicato'),
(16, 98, 'Tuxpan'),
(16, 99, 'Tuzantla'),
(16, 100, 'Tzintzuntzan'),
(16, 101, 'Tzitzio'),
(16, 102, 'Uruapan'),
(16, 103, 'Venustiano Carranza'),
(16, 104, 'Villamar'),
(16, 105, 'Vista Hermosa'),
(16, 106, 'Yurécuaro'),
(16, 107, 'Zacapu'),
(16, 108, 'Zamora'),
(16, 109, 'Zináparo'),
(16, 110, 'Zinapécuaro'),
(16, 111, 'Ziracuaretiro'),
(16, 112, 'Zitácuaro'),
(16, 113, 'José Sixto Verduzco'),
(17, 1, 'Amacuzac'),
(17, 2, 'Atlatlahucan'),
(17, 3, 'Axochiapan'),
(17, 4, 'Ayala'),
(17, 5, 'Coatlán Del Río'),
(17, 6, 'Cuautla'),
(17, 7, 'Cuernavaca'),
(17, 8, 'Emiliano Zapata'),
(17, 9, 'Huitzilac'),
(17, 10, 'Jantetelco'),
(17, 11, 'Jiutepec'),
(17, 12, 'Jojutla'),
(17, 13, 'Jonacatepec De Leandro Valle'),
(17, 14, 'Mazatepec'),
(17, 15, 'Miacatlán'),
(17, 16, 'Ocuituco'),
(17, 17, 'Puente De Ixtla'),
(17, 18, 'Temixco'),
(17, 19, 'Tepalcingo'),
(17, 20, 'Tepoztlán'),
(17, 21, 'Tetecala'),
(17, 22, 'Tetela Del Volcán'),
(17, 23, 'Tlalnepantla'),
(17, 24, 'Tlaltizapán De Zapata'),
(17, 25, 'Tlaquiltenango'),
(17, 26, 'Tlayacapan'),
(17, 27, 'Totolapan'),
(17, 28, 'Xochitepec'),
(17, 29, 'Yautepec'),
(17, 30, 'Yecapixtla'),
(17, 31, 'Zacatepec'),
(17, 32, 'Zacualpan De Amilpas'),
(17, 33, 'Temoac'),
(18, 1, 'Acaponeta'),
(18, 2, 'Ahuacatlán'),
(18, 3, 'Amatlán De Cañas'),
(18, 4, 'Compostela'),
(18, 5, 'Huajicori'),
(18, 6, 'Ixtlán Del Río'),
(18, 7, 'Jala'),
(18, 8, 'Xalisco'),
(18, 9, 'Del Nayar'),
(18, 10, 'Rosamorada'),
(18, 11, 'Ruíz'),
(18, 12, 'San Blas'),
(18, 13, 'San Pedro Lagunillas'),
(18, 14, 'Santa María Del Oro'),
(18, 15, 'Santiago Ixcuintla'),
(18, 16, 'Tecuala'),
(18, 17, 'Tepic'),
(18, 18, 'Tuxpan'),
(18, 19, 'La Yesca'),
(18, 20, 'Bahía De Banderas'),
(19, 1, 'Abasolo'),
(19, 2, 'Agualeguas'),
(19, 3, 'Los Aldamas'),
(19, 4, 'Allende'),
(19, 5, 'Anáhuac'),
(19, 6, 'Apodaca'),
(19, 7, 'Aramberri'),
(19, 8, 'Bustamante'),
(19, 9, 'Cadereyta Jiménez'),
(19, 10, 'El Carmen'),
(19, 11, 'Cerralvo'),
(19, 12, 'Ciénega De Flores'),
(19, 13, 'China'),
(19, 14, 'Doctor Arroyo'),
(19, 15, 'Doctor Coss'),
(19, 16, 'Doctor González'),
(19, 17, 'Galeana'),
(19, 18, 'García'),
(19, 19, 'San Pedro Garza García'),
(19, 20, 'General Bravo'),
(19, 21, 'General Escobedo'),
(19, 22, 'General Terán'),
(19, 23, 'General Treviño'),
(19, 24, 'General Zaragoza'),
(19, 25, 'General Zuazua'),
(19, 26, 'Guadalupe'),
(19, 27, 'Los Herreras'),
(19, 28, 'Higueras'),
(19, 29, 'Hualahuises'),
(19, 30, 'Iturbide'),
(19, 31, 'Juárez'),
(19, 32, 'Lampazos De Naranjo'),
(19, 33, 'Linares'),
(19, 34, 'Marín'),
(19, 35, 'Melchor Ocampo'),
(19, 36, 'Mier Y Noriega'),
(19, 37, 'Mina'),
(19, 38, 'Montemorelos'),
(19, 39, 'Monterrey'),
(19, 40, 'Parás'),
(19, 41, 'Pesquería'),
(19, 42, 'Los Ramones'),
(19, 43, 'Rayones'),
(19, 44, 'Sabinas Hidalgo'),
(19, 45, 'Salinas Victoria'),
(19, 46, 'San Nicolás De Los Garza'),
(19, 47, 'Hidalgo'),
(19, 48, 'Santa Catarina'),
(19, 49, 'Santiago'),
(19, 50, 'Vallecillo'),
(19, 51, 'Villaldama'),
(20, 1, 'Abejones'),
(20, 2, 'Acatlán De Pérez Figueroa'),
(20, 3, 'Asunción Cacalotepec'),
(20, 4, 'Asunción Cuyotepeji'),
(20, 5, 'Asunción Ixtaltepec'),
(20, 6, 'Asunción Nochixtlán'),
(20, 7, 'Asunción Ocotlán'),
(20, 8, 'Asunción Tlacolulita'),
(20, 9, 'Ayotzintepec'),
(20, 10, 'El Barrio De La Soledad'),
(20, 11, 'Calihualá'),
(20, 12, 'Candelaria Loxicha'),
(20, 13, 'Ciénega De Zimatlán'),
(20, 14, 'Ciudad Ixtepec'),
(20, 15, 'Coatecas Altas'),
(20, 16, 'Coicoyán De Las Flores'),
(20, 17, 'La Compañía'),
(20, 18, 'Concepción Buenavista'),
(20, 19, 'Concepción Pápalo'),
(20, 20, 'Constancia Del Rosario'),
(20, 21, 'Cosolapa'),
(20, 22, 'Cosoltepec'),
(20, 23, 'Cuilápam De Guerrero'),
(20, 24, 'Cuyamecalco Villa De Zaragoza'),
(20, 25, 'Chahuites'),
(20, 26, 'Chalcatongo De Hidalgo'),
(20, 27, 'Chiquihuitlán De Benito Juárez'),
(20, 28, 'Heroica Ciudad De Ejutla De Crespo'),
(20, 29, 'Eloxochitlán De Flores Magón'),
(20, 30, 'El Espinal'),
(20, 31, 'Tamazulápam Del Espíritu Santo'),
(20, 32, 'Fresnillo De Trujano'),
(20, 33, 'Guadalupe Etla'),
(20, 34, 'Guadalupe De Ramírez'),
(20, 35, 'Guelatao De Juárez'),
(20, 36, 'Guevea De Humboldt'),
(20, 37, 'Mesones Hidalgo'),
(20, 38, 'Villa Hidalgo'),
(20, 39, 'Heroica Ciudad De Huajuapan De León'),
(20, 40, 'Huautepec'),
(20, 41, 'Huautla De Jiménez'),
(20, 42, 'Ixtlán De Juárez'),
(20, 43, 'Heroica Ciudad De Juchitán De Zaragoza'),
(20, 44, 'Loma Bonita'),
(20, 45, 'Magdalena Apasco'),
(20, 46, 'Magdalena Jaltepec'),
(20, 47, 'Santa Magdalena Jicotlán'),
(20, 48, 'Magdalena Mixtepec'),
(20, 49, 'Magdalena Ocotlán'),
(20, 50, 'Magdalena Peñasco'),
(20, 51, 'Magdalena Teitipac'),
(20, 52, 'Magdalena Tequisistlán'),
(20, 53, 'Magdalena Tlacotepec'),
(20, 54, 'Magdalena Zahuatlán'),
(20, 55, 'Mariscala De Juárez'),
(20, 56, 'Mártires De Tacubaya'),
(20, 57, 'Matías Romero Avendaño'),
(20, 58, 'Mazatlán Villa De Flores'),
(20, 59, 'Miahuatlán De Porfirio Díaz'),
(20, 60, 'Mixistlán De La Reforma'),
(20, 61, 'Monjas'),
(20, 62, 'Natividad'),
(20, 63, 'Nazareno Etla'),
(20, 64, 'Nejapa De Madero'),
(20, 65, 'Ixpantepec Nieves'),
(20, 66, 'Santiago Niltepec'),
(20, 67, 'Oaxaca De Juárez'),
(20, 68, 'Ocotlán De Morelos'),
(20, 69, 'La Pe'),
(20, 70, 'Pinotepa De Don Luis'),
(20, 71, 'Pluma Hidalgo'),
(20, 72, 'San José Del Progreso'),
(20, 73, 'Putla Villa De Guerrero'),
(20, 74, 'Santa Catarina Quioquitani'),
(20, 75, 'Reforma De Pineda'),
(20, 76, 'La Reforma'),
(20, 77, 'Reyes Etla'),
(20, 78, 'Rojas De Cuauhtémoc'),
(20, 79, 'Salina Cruz'),
(20, 80, 'San Agustín Amatengo'),
(20, 81, 'San Agustín Atenango'),
(20, 82, 'San Agustín Chayuco'),
(20, 83, 'San Agustín De Las Juntas'),
(20, 84, 'San Agustín Etla'),
(20, 85, 'San Agustín Loxicha'),
(20, 86, 'San Agustín Tlacotepec'),
(20, 87, 'San Agustín Yatareni'),
(20, 88, 'San Andrés Cabecera Nueva'),
(20, 89, 'San Andrés Dinicuiti'),
(20, 90, 'San Andrés Huaxpaltepec'),
(20, 91, 'San Andrés Huayápam'),
(20, 92, 'San Andrés Ixtlahuaca'),
(20, 93, 'San Andrés Lagunas'),
(20, 94, 'San Andrés Nuxiño'),
(20, 95, 'San Andrés Paxtlán'),
(20, 96, 'San Andrés Sinaxtla'),
(20, 97, 'San Andrés Solaga'),
(20, 98, 'San Andrés Teotilálpam'),
(20, 99, 'San Andrés Tepetlapa'),
(20, 100, 'San Andrés Yaá'),
(20, 101, 'San Andrés Zabache'),
(20, 102, 'San Andrés Zautla'),
(20, 103, 'San Antonino Castillo Velasco'),
(20, 104, 'San Antonino El Alto'),
(20, 105, 'San Antonino Monte Verde'),
(20, 106, 'San Antonio Acutla'),
(20, 107, 'San Antonio De La Cal'),
(20, 108, 'San Antonio Huitepec'),
(20, 109, 'San Antonio Nanahuatípam'),
(20, 110, 'San Antonio Sinicahua'),
(20, 111, 'San Antonio Tepetlapa'),
(20, 112, 'San Baltazar Chichicápam'),
(20, 113, 'San Baltazar Loxicha'),
(20, 114, 'San Baltazar Yatzachi El Bajo'),
(20, 115, 'San Bartolo Coyotepec'),
(20, 116, 'San Bartolomé Ayautla'),
(20, 117, 'San Bartolomé Loxicha'),
(20, 118, 'San Bartolomé Quialana'),
(20, 119, 'San Bartolomé Yucuañe'),
(20, 120, 'San Bartolomé Zoogocho'),
(20, 121, 'San Bartolo Soyaltepec'),
(20, 122, 'San Bartolo Yautepec'),
(20, 123, 'San Bernardo Mixtepec'),
(20, 124, 'San Blas Atempa'),
(20, 125, 'San Carlos Yautepec'),
(20, 126, 'San Cristóbal Amatlán'),
(20, 127, 'San Cristóbal Amoltepec'),
(20, 128, 'San Cristóbal Lachirioag'),
(20, 129, 'San Cristóbal Suchixtlahuaca'),
(20, 130, 'San Dionisio Del Mar'),
(20, 131, 'San Dionisio Ocotepec'),
(20, 132, 'San Dionisio Ocotlán'),
(20, 133, 'San Esteban Atatlahuca'),
(20, 134, 'San Felipe Jalapa De Díaz'),
(20, 135, 'San Felipe Tejalápam'),
(20, 136, 'San Felipe Usila'),
(20, 137, 'San Francisco Cahuacuá'),
(20, 139, 'San Francisco Chapulapa'),
(20, 140, 'San Francisco Chindúa'),
(20, 141, 'San Francisco Del Mar'),
(20, 142, 'San Francisco Huehuetlán'),
(20, 143, 'San Francisco Ixhuatán'),
(20, 144, 'San Francisco Jaltepetongo'),
(20, 145, 'San Francisco Lachigoló'),
(20, 146, 'San Francisco Logueche'),
(20, 147, 'San Francisco Nuxaño'),
(20, 148, 'San Francisco Ozolotepec'),
(20, 149, 'San Francisco Sola'),
(20, 150, 'San Francisco Telixtlahuaca'),
(20, 151, 'San Francisco Teopan'),
(20, 152, 'San Francisco Tlapancingo'),
(20, 153, 'San Gabriel Mixtepec'),
(20, 154, 'San Ildefonso Amatlán'),
(20, 155, 'San Ildefonso Sola'),
(20, 156, 'San Ildefonso Villa Alta'),
(20, 157, 'San Jacinto Amilpas'),
(20, 158, 'San Jacinto Tlacotepec'),
(20, 159, 'San Jerónimo Coatlán'),
(20, 160, 'San Jerónimo Silacayoapilla'),
(20, 161, 'San Jerónimo Sosola'),
(20, 162, 'San Jerónimo Taviche'),
(20, 163, 'San Jerónimo Tecóatl'),
(20, 164, 'San Jorge Nuchita'),
(20, 165, 'San José Ayuquila'),
(20, 166, 'San José Chiltepec'),
(20, 167, 'San José Del Peñasco'),
(20, 168, 'San José Estancia Grande'),
(20, 169, 'San José Independencia'),
(20, 170, 'San José Lachiguiri'),
(20, 171, 'San José Tenango'),
(20, 172, 'San Juan Achiutla'),
(20, 173, 'San Juan Atepec'),
(20, 174, 'Ánimas Trujano'),
(20, 175, 'San Juan Bautista Atatlahuca'),
(20, 176, 'San Juan Bautista Coixtlahuaca'),
(20, 177, 'San Juan Bautista Cuicatlán'),
(20, 178, 'San Juan Bautista Guelache'),
(20, 179, 'San Juan Bautista Jayacatlán'),
(20, 180, 'San Juan Bautista Lo De Soto'),
(20, 181, 'San Juan Bautista Suchitepec'),
(20, 182, 'San Juan Bautista Tlacoatzintepec'),
(20, 183, 'San Juan Bautista Tlachichilco'),
(20, 184, 'San Juan Bautista Tuxtepec'),
(20, 185, 'San Juan Cacahuatepec'),
(20, 186, 'San Juan Cieneguilla'),
(20, 187, 'San Juan Coatzóspam'),
(20, 188, 'San Juan Colorado'),
(20, 189, 'San Juan Comaltepec'),
(20, 190, 'San Juan Cotzocón'),
(20, 191, 'San Juan Chicomezúchil'),
(20, 192, 'San Juan Chilateca'),
(20, 193, 'San Juan Del Estado'),
(20, 194, 'San Juan Del Río'),
(20, 195, 'San Juan Diuxi'),
(20, 196, 'San Juan Evangelista Analco'),
(20, 197, 'San Juan Guelavía'),
(20, 198, 'San Juan Guichicovi'),
(20, 199, 'San Juan Ihualtepec'),
(20, 200, 'San Juan Juquila Mixes'),
(20, 201, 'San Juan Juquila Vijanos'),
(20, 202, 'San Juan Lachao'),
(20, 203, 'San Juan Lachigalla'),
(20, 204, 'San Juan Lajarcia'),
(20, 205, 'San Juan Lalana'),
(20, 206, 'San Juan De Los Cués'),
(20, 207, 'San Juan Mazatlán'),
(20, 208, 'San Juan Mixtepec'),
(20, 209, 'San Juan Mixtepec'),
(20, 210, 'San Juan Ñumí'),
(20, 211, 'San Juan Ozolotepec'),
(20, 212, 'San Juan Petlapa'),
(20, 213, 'San Juan Quiahije'),
(20, 214, 'San Juan Quiotepec'),
(20, 215, 'San Juan Sayultepec'),
(20, 216, 'San Juan Tabaá'),
(20, 217, 'San Juan Tamazola'),
(20, 218, 'San Juan Teita'),
(20, 219, 'San Juan Teitipac'),
(20, 220, 'San Juan Tepeuxila'),
(20, 221, 'San Juan Teposcolula'),
(20, 222, 'San Juan Yaeé'),
(20, 223, 'San Juan Yatzona'),
(20, 224, 'San Juan Yucuita'),
(20, 225, 'San Lorenzo'),
(20, 226, 'San Lorenzo Albarradas'),
(20, 227, 'San Lorenzo Cacaotepec'),
(20, 228, 'San Lorenzo Cuaunecuiltitla'),
(20, 229, 'San Lorenzo Texmelúcan'),
(20, 230, 'San Lorenzo Victoria'),
(20, 231, 'San Lucas Camotlán'),
(20, 232, 'San Lucas Ojitlán'),
(20, 233, 'San Lucas Quiaviní'),
(20, 234, 'San Lucas Zoquiápam'),
(20, 235, 'San Luis Amatlán'),
(20, 236, 'San Marcial Ozolotepec'),
(20, 237, 'San Marcos Arteaga'),
(20, 238, 'San Martín De Los Cansecos'),
(20, 239, 'San Martín Huamelúlpam'),
(20, 240, 'San Martín Itunyoso'),
(20, 241, 'San Martín Lachilá'),
(20, 242, 'San Martín Peras'),
(20, 243, 'San Martín Tilcajete'),
(20, 244, 'San Martín Toxpalan'),
(20, 245, 'San Martín Zacatepec'),
(20, 246, 'San Mateo Cajonos'),
(20, 247, 'Capulálpam De Méndez'),
(20, 248, 'San Mateo Del Mar'),
(20, 249, 'San Mateo Yoloxochitlán'),
(20, 250, 'San Mateo Etlatongo'),
(20, 251, 'San Mateo Nejápam'),
(20, 252, 'San Mateo Peñasco'),
(20, 253, 'San Mateo Piñas'),
(20, 254, 'San Mateo Río Hondo'),
(20, 255, 'San Mateo Sindihui'),
(20, 256, 'San Mateo Tlapiltepec'),
(20, 257, 'San Melchor Betaza'),
(20, 258, 'San Miguel Achiutla'),
(20, 259, 'San Miguel Ahuehuetitlán'),
(20, 260, 'San Miguel Aloápam'),
(20, 261, 'San Miguel Amatitlán'),
(20, 262, 'San Miguel Amatlán'),
(20, 263, 'San Miguel Coatlán'),
(20, 264, 'San Miguel Chicahua'),
(20, 265, 'San Miguel Chimalapa'),
(20, 266, 'San Miguel Del Puerto'),
(20, 267, 'San Miguel Del Río'),
(20, 268, 'San Miguel Ejutla'),
(20, 269, 'San Miguel El Grande'),
(20, 270, 'San Miguel Huautla'),
(20, 271, 'San Miguel Mixtepec'),
(20, 272, 'San Miguel Panixtlahuaca'),
(20, 273, 'San Miguel Peras'),
(20, 274, 'San Miguel Piedras'),
(20, 275, 'San Miguel Quetzaltepec'),
(20, 276, 'San Miguel Santa Flor'),
(20, 277, 'Villa Sola De Vega'),
(20, 278, 'San Miguel Soyaltepec'),
(20, 279, 'San Miguel Suchixtepec'),
(20, 280, 'Villa Talea De Castro'),
(20, 281, 'San Miguel Tecomatlán'),
(20, 282, 'San Miguel Tenango'),
(20, 283, 'San Miguel Tequixtepec'),
(20, 284, 'San Miguel Tilquiápam'),
(20, 285, 'San Miguel Tlacamama'),
(20, 286, 'San Miguel Tlacotepec'),
(20, 287, 'San Miguel Tulancingo'),
(20, 288, 'San Miguel Yotao'),
(20, 289, 'San Nicolás'),
(20, 290, 'San Nicolás Hidalgo'),
(20, 291, 'San Pablo Coatlán'),
(20, 292, 'San Pablo Cuatro Venados'),
(20, 293, 'San Pablo Etla'),
(20, 294, 'San Pablo Huitzo'),
(20, 295, 'San Pablo Huixtepec'),
(20, 296, 'San Pablo Macuiltianguis'),
(20, 297, 'San Pablo Tijaltepec'),
(20, 298, 'San Pablo Villa De Mitla'),
(20, 299, 'San Pablo Yaganiza'),
(20, 300, 'San Pedro Amuzgos'),
(20, 301, 'San Pedro Apóstol'),
(20, 302, 'San Pedro Atoyac'),
(20, 303, 'San Pedro Cajonos'),
(20, 304, 'San Pedro Coxcaltepec Cántaros'),
(20, 305, 'San Pedro Comitancillo'),
(20, 306, 'San Pedro El Alto'),
(20, 307, 'San Pedro Huamelula'),
(20, 308, 'San Pedro Huilotepec'),
(20, 309, 'San Pedro Ixcatlán'),
(20, 310, 'San Pedro Ixtlahuaca'),
(20, 311, 'San Pedro Jaltepetongo'),
(20, 312, 'San Pedro Jicayán'),
(20, 313, 'San Pedro Jocotipac'),
(20, 314, 'San Pedro Juchatengo'),
(20, 315, 'San Pedro Mártir'),
(20, 316, 'San Pedro Mártir Quiechapa'),
(20, 317, 'San Pedro Mártir Yucuxaco'),
(20, 318, 'San Pedro Mixtepec'),
(20, 319, 'San Pedro Mixtepec'),
(20, 320, 'San Pedro Molinos'),
(20, 321, 'San Pedro Nopala'),
(20, 322, 'San Pedro Ocopetatillo'),
(20, 323, 'San Pedro Ocotepec'),
(20, 324, 'San Pedro Pochutla'),
(20, 325, 'San Pedro Quiatoni'),
(20, 326, 'San Pedro Sochiápam'),
(20, 327, 'San Pedro Tapanatepec'),
(20, 328, 'San Pedro Taviche'),
(20, 329, 'San Pedro Teozacoalco'),
(20, 330, 'San Pedro Teutila'),
(20, 331, 'San Pedro Tidaá'),
(20, 332, 'San Pedro Topiltepec'),
(20, 333, 'San Pedro Totolápam'),
(20, 334, 'Villa De Tututepec'),
(20, 335, 'San Pedro Yaneri'),
(20, 336, 'San Pedro Yólox'),
(20, 337, 'San Pedro Y San Pablo Ayutla'),
(20, 338, 'Villa De Etla'),
(20, 339, 'San Pedro Y San Pablo Teposcolula'),
(20, 340, 'San Pedro Y San Pablo Tequixtepec'),
(20, 341, 'San Pedro Yucunama'),
(20, 342, 'San Raymundo Jalpan'),
(20, 343, 'San Sebastián Abasolo'),
(20, 344, 'San Sebastián Coatlán'),
(20, 345, 'San Sebastián Ixcapa'),
(20, 346, 'San Sebastián Nicananduta'),
(20, 347, 'San Sebastián Río Hondo'),
(20, 348, 'San Sebastián Tecomaxtlahuaca'),
(20, 349, 'San Sebastián Teitipac'),
(20, 350, 'San Sebastián Tutla'),
(20, 351, 'San Simón Almolongas'),
(20, 352, 'San Simón Zahuatlán'),
(20, 353, 'Santa Ana'),
(20, 354, 'Santa Ana Ateixtlahuaca'),
(20, 355, 'Santa Ana Cuauhtémoc'),
(20, 356, 'Santa Ana Del Valle'),
(20, 357, 'Santa Ana Tavela'),
(20, 358, 'Santa Ana Tlapacoyan'),
(20, 359, 'Santa Ana Yareni'),
(20, 360, 'Santa Ana Zegache'),
(20, 361, 'Santa Catalina Quierí'),
(20, 362, 'Santa Catarina Cuixtla'),
(20, 363, 'Santa Catarina Ixtepeji'),
(20, 364, 'Santa Catarina Juquila'),
(20, 365, 'Santa Catarina Lachatao'),
(20, 366, 'Santa Catarina Loxicha'),
(20, 367, 'Santa Catarina Mechoacán'),
(20, 368, 'Santa Catarina Minas'),
(20, 369, 'Santa Catarina Quiané'),
(20, 370, 'Santa Catarina Tayata'),
(20, 371, 'Santa Catarina Ticuá'),
(20, 372, 'Santa Catarina Yosonotú'),
(20, 373, 'Santa Catarina Zapoquila'),
(20, 374, 'Santa Cruz Acatepec'),
(20, 375, 'Santa Cruz Amilpas'),
(20, 376, 'Santa Cruz De Bravo'),
(20, 377, 'Santa Cruz Itundujia'),
(20, 378, 'Santa Cruz Mixtepec'),
(20, 379, 'Santa Cruz Nundaco'),
(20, 380, 'Santa Cruz Papalutla'),
(20, 381, 'Santa Cruz Tacache De Mina'),
(20, 382, 'Santa Cruz Tacahua'),
(20, 383, 'Santa Cruz Tayata'),
(20, 384, 'Santa Cruz Xitla'),
(20, 385, 'Santa Cruz Xoxocotlán'),
(20, 386, 'Santa Cruz Zenzontepec'),
(20, 387, 'Santa Gertrudis'),
(20, 388, 'Santa Inés Del Monte'),
(20, 389, 'Santa Inés Yatzeche'),
(20, 390, 'Santa Lucía Del Camino'),
(20, 391, 'Santa Lucía Miahuatlán'),
(20, 392, 'Santa Lucía Monteverde'),
(20, 393, 'Santa Lucía Ocotlán'),
(20, 394, 'Santa María Alotepec'),
(20, 395, 'Santa María Apazco'),
(20, 396, 'Santa María La Asunción'),
(20, 397, 'Heroica Ciudad De Tlaxiaco'),
(20, 398, 'Ayoquezco De Aldama'),
(20, 399, 'Santa María Atzompa'),
(20, 400, 'Santa María Camotlán'),
(20, 401, 'Santa María Colotepec'),
(20, 402, 'Santa María Cortijo'),
(20, 403, 'Santa María Coyotepec'),
(20, 404, 'Santa María Chachoápam'),
(20, 405, 'Villa De Chilapa De Díaz'),
(20, 406, 'Santa María Chilchotla'),
(20, 407, 'Santa María Chimalapa'),
(20, 408, 'Santa María Del Rosario'),
(20, 409, 'Santa María Del Tule'),
(20, 410, 'Santa María Ecatepec'),
(20, 411, 'Santa María Guelacé'),
(20, 412, 'Santa María Guienagati'),
(20, 413, 'Santa María Huatulco'),
(20, 414, 'Santa María Huazolotitlán'),
(20, 415, 'Santa María Ipalapa'),
(20, 416, 'Santa María Ixcatlán'),
(20, 417, 'Santa María Jacatepec'),
(20, 418, 'Santa María Jalapa Del Marqués'),
(20, 419, 'Santa María Jaltianguis'),
(20, 420, 'Santa María Lachixío'),
(20, 421, 'Santa María Mixtequilla'),
(20, 422, 'Santa María Nativitas'),
(20, 423, 'Santa María Nduayaco'),
(20, 424, 'Santa María Ozolotepec'),
(20, 425, 'Santa María Pápalo'),
(20, 426, 'Santa María Peñoles'),
(20, 427, 'Santa María Petapa'),
(20, 428, 'Santa María Quiegolani'),
(20, 429, 'Santa María Sola'),
(20, 430, 'Santa María Tataltepec'),
(20, 431, 'Santa María Tecomavaca'),
(20, 432, 'Santa María Temaxcalapa'),
(20, 433, 'Santa María Temaxcaltepec'),
(20, 434, 'Santa María Teopoxco'),
(20, 435, 'Santa María Tepantlali'),
(20, 436, 'Santa María Texcatitlán'),
(20, 437, 'Santa María Tlahuitoltepec'),
(20, 438, 'Santa María Tlalixtac'),
(20, 439, 'Santa María Tonameca'),
(20, 440, 'Santa María Totolapilla'),
(20, 441, 'Santa María Xadani'),
(20, 442, 'Santa María Yalina'),
(20, 443, 'Santa María Yavesía'),
(20, 444, 'Santa María Yolotepec'),
(20, 445, 'Santa María Yosoyúa'),
(20, 446, 'Santa María Yucuhiti'),
(20, 447, 'Santa María Zacatepec'),
(20, 448, 'Santa María Zaniza'),
(20, 449, 'Santa María Zoquitlán'),
(20, 450, 'Santiago Amoltepec'),
(20, 451, 'Santiago Apoala'),
(20, 452, 'Santiago Apóstol'),
(20, 453, 'Santiago Astata'),
(20, 454, 'Santiago Atitlán'),
(20, 455, 'Santiago Ayuquililla'),
(20, 456, 'Santiago Cacaloxtepec'),
(20, 457, 'Santiago Camotlán'),
(20, 458, 'Santiago Comaltepec'),
(20, 459, 'Santiago Chazumba'),
(20, 460, 'Santiago Choápam'),
(20, 461, 'Santiago Del Río'),
(20, 462, 'Santiago Huajolotitlán'),
(20, 463, 'Santiago Huauclilla'),
(20, 464, 'Santiago Ihuitlán Plumas'),
(20, 465, 'Santiago Ixcuintepec'),
(20, 466, 'Santiago Ixtayutla'),
(20, 467, 'Santiago Jamiltepec'),
(20, 468, 'Santiago Jocotepec'),
(20, 469, 'Santiago Juxtlahuaca'),
(20, 470, 'Santiago Lachiguiri'),
(20, 471, 'Santiago Lalopa'),
(20, 472, 'Santiago Laollaga'),
(20, 473, 'Santiago Laxopa'),
(20, 474, 'Santiago Llano Grande'),
(20, 475, 'Santiago Matatlán'),
(20, 476, 'Santiago Miltepec'),
(20, 477, 'Santiago Minas'),
(20, 478, 'Santiago Nacaltepec'),
(20, 479, 'Santiago Nejapilla'),
(20, 480, 'Santiago Nundiche'),
(20, 481, 'Santiago Nuyoó'),
(20, 482, 'Santiago Pinotepa Nacional'),
(20, 483, 'Santiago Suchilquitongo'),
(20, 484, 'Santiago Tamazola'),
(20, 485, 'Santiago Tapextla'),
(20, 486, 'Villa Tejúpam De La Unión'),
(20, 487, 'Santiago Tenango'),
(20, 488, 'Santiago Tepetlapa'),
(20, 489, 'Santiago Tetepec'),
(20, 490, 'Santiago Texcalcingo'),
(20, 491, 'Santiago Textitlán'),
(20, 492, 'Santiago Tilantongo'),
(20, 493, 'Santiago Tillo'),
(20, 494, 'Santiago Tlazoyaltepec'),
(20, 495, 'Santiago Xanica'),
(20, 496, 'Santiago Xiacuí'),
(20, 497, 'Santiago Yaitepec'),
(20, 498, 'Santiago Yaveo'),
(20, 499, 'Santiago Yolomécatl'),
(20, 500, 'Santiago Yosondúa'),
(20, 501, 'Santiago Yucuyachi'),
(20, 502, 'Santiago Zacatepec'),
(20, 503, 'Santiago Zoochila'),
(20, 504, 'Nuevo Zoquiápam'),
(20, 505, 'Santo Domingo Ingenio'),
(20, 506, 'Santo Domingo Albarradas'),
(20, 507, 'Santo Domingo Armenta'),
(20, 508, 'Santo Domingo Chihuitán'),
(20, 509, 'Santo Domingo De Morelos'),
(20, 510, 'Santo Domingo Ixcatlán'),
(20, 511, 'Santo Domingo Nuxaá'),
(20, 512, 'Santo Domingo Ozolotepec'),
(20, 513, 'Santo Domingo Petapa'),
(20, 514, 'Santo Domingo Roayaga'),
(20, 515, 'Santo Domingo Tehuantepec'),
(20, 516, 'Santo Domingo Teojomulco'),
(20, 517, 'Santo Domingo Tepuxtepec'),
(20, 518, 'Santo Domingo Tlatayápam'),
(20, 519, 'Santo Domingo Tomaltepec'),
(20, 520, 'Santo Domingo Tonalá'),
(20, 521, 'Santo Domingo Tonaltepec'),
(20, 522, 'Santo Domingo Xagacía'),
(20, 523, 'Santo Domingo Yanhuitlán'),
(20, 524, 'Santo Domingo Yodohino'),
(20, 525, 'Santo Domingo Zanatepec'),
(20, 526, 'Santos Reyes Nopala'),
(20, 527, 'Santos Reyes Pápalo'),
(20, 528, 'Santos Reyes Tepejillo'),
(20, 529, 'Santos Reyes Yucuná'),
(20, 530, 'Santo Tomás Jalieza'),
(20, 531, 'Santo Tomás Mazaltepec'),
(20, 532, 'Santo Tomás Ocotepec'),
(20, 533, 'Santo Tomás Tamazulapan'),
(20, 534, 'San Vicente Coatlán'),
(20, 535, 'San Vicente Lachixío'),
(20, 536, 'San Vicente Nuñú'),
(20, 537, 'Silacayoápam'),
(20, 538, 'Sitio De Xitlapehua'),
(20, 539, 'Soledad Etla'),
(20, 540, 'Villa De Tamazulápam Del Progreso'),
(20, 541, 'Tanetze De Zaragoza'),
(20, 542, 'Taniche'),
(20, 543, 'Tataltepec De Valdés'),
(20, 544, 'Teococuilco De Marcos Pérez'),
(20, 545, 'Teotitlán De Flores Magón'),
(20, 546, 'Teotitlán Del Valle'),
(20, 547, 'Teotongo'),
(20, 548, 'Tepelmeme Villa De Morelos'),
(20, 549, 'Heroica Villa Tezoatlán De Segura Y Luna, Cuna De La Independencia De Oaxaca'),
(20, 550, 'San Jerónimo Tlacochahuaya'),
(20, 551, 'Tlacolula De Matamoros'),
(20, 552, 'Tlacotepec Plumas'),
(20, 553, 'Tlalixtac De Cabrera'),
(20, 554, 'Totontepec Villa De Morelos'),
(20, 555, 'Trinidad Zaachila'),
(20, 556, 'La Trinidad Vista Hermosa'),
(20, 557, 'Unión Hidalgo'),
(20, 558, 'Valerio Trujano'),
(20, 559, 'San Juan Bautista Valle Nacional'),
(20, 560, 'Villa Díaz Ordaz'),
(20, 561, 'Yaxe'),
(20, 562, 'Magdalena Yodocono De Porfirio Díaz'),
(20, 563, 'Yogana'),
(20, 564, 'Yutanduchi De Guerrero'),
(20, 565, 'Villa De Zaachila'),
(20, 566, 'San Mateo Yucutindoo'),
(20, 567, 'Zapotitlán Lagunas'),
(20, 568, 'Zapotitlán Palmas'),
(20, 569, 'Santa Inés De Zaragoza'),
(20, 570, 'Zimatlán De Álvarez'),
(21, 1, 'Acajete'),
(21, 2, 'Acateno'),
(21, 3, 'Acatlán'),
(21, 4, 'Acatzingo'),
(21, 5, 'Acteopan'),
(21, 6, 'Ahuacatlán'),
(21, 7, 'Ahuatlán'),
(21, 8, 'Ahuazotepec'),
(21, 9, 'Ahuehuetitla'),
(21, 10, 'Ajalpan'),
(21, 11, 'Albino Zertuche'),
(21, 12, 'Aljojuca'),
(21, 13, 'Altepexi'),
(21, 14, 'Amixtlán'),
(21, 15, 'Amozoc'),
(21, 16, 'Aquixtla'),
(21, 17, 'Atempan'),
(21, 18, 'Atexcal'),
(21, 19, 'Atlixco'),
(21, 20, 'Atoyatempan'),
(21, 21, 'Atzala'),
(21, 22, 'Atzitzihuacán'),
(21, 23, 'Atzitzintla'),
(21, 24, 'Axutla'),
(21, 25, 'Ayotoxco De Guerrero'),
(21, 26, 'Calpan'),
(21, 27, 'Caltepec'),
(21, 28, 'Camocuautla'),
(21, 29, 'Caxhuacan'),
(21, 30, 'Coatepec'),
(21, 31, 'Coatzingo'),
(21, 32, 'Cohetzala'),
(21, 33, 'Cohuecan'),
(21, 34, 'Coronango'),
(21, 35, 'Coxcatlán'),
(21, 36, 'Coyomeapan'),
(21, 37, 'Coyotepec'),
(21, 38, 'Cuapiaxtla De Madero'),
(21, 39, 'Cuautempan'),
(21, 40, 'Cuautinchán'),
(21, 41, 'Cuautlancingo'),
(21, 42, 'Cuayuca De Andrade'),
(21, 43, 'Cuetzalan Del Progreso'),
(21, 44, 'Cuyoaco'),
(21, 45, 'Chalchicomula De Sesma'),
(21, 46, 'Chapulco'),
(21, 47, 'Chiautla'),
(21, 48, 'Chiautzingo'),
(21, 49, 'Chiconcuautla'),
(21, 50, 'Chichiquila'),
(21, 51, 'Chietla'),
(21, 52, 'Chigmecatitlán'),
(21, 53, 'Chignahuapan'),
(21, 54, 'Chignautla'),
(21, 55, 'Chila'),
(21, 56, 'Chila De La Sal'),
(21, 57, 'Honey'),
(21, 58, 'Chilchotla'),
(21, 59, 'Chinantla'),
(21, 60, 'Domingo Arenas'),
(21, 61, 'Eloxochitlán'),
(21, 62, 'Epatlán'),
(21, 63, 'Esperanza'),
(21, 64, 'Francisco Z. Mena'),
(21, 65, 'General Felipe Ángeles'),
(21, 66, 'Guadalupe'),
(21, 67, 'Guadalupe Victoria'),
(21, 68, 'Hermenegildo Galeana'),
(21, 69, 'Huaquechula'),
(21, 70, 'Huatlatlauca'),
(21, 71, 'Huauchinango'),
(21, 72, 'Huehuetla'),
(21, 73, 'Huehuetlán El Chico'),
(21, 74, 'Huejotzingo'),
(21, 75, 'Hueyapan'),
(21, 76, 'Hueytamalco'),
(21, 77, 'Hueytlalpan'),
(21, 78, 'Huitzilan De Serdán'),
(21, 79, 'Huitziltepec'),
(21, 80, 'Atlequizayan'),
(21, 81, 'Ixcamilpa De Guerrero'),
(21, 82, 'Ixcaquixtla'),
(21, 83, 'Ixtacamaxtitlán'),
(21, 84, 'Ixtepec'),
(21, 85, 'Izúcar De Matamoros'),
(21, 86, 'Jalpan'),
(21, 87, 'Jolalpan'),
(21, 88, 'Jonotla'),
(21, 89, 'Jopala'),
(21, 90, 'Juan C. Bonilla'),
(21, 91, 'Juan Galindo'),
(21, 92, 'Juan N. Méndez'),
(21, 93, 'Lafragua'),
(21, 94, 'Libres'),
(21, 95, 'La Magdalena Tlatlauquitepec'),
(21, 96, 'Mazapiltepec De Juárez'),
(21, 97, 'Mixtla'),
(21, 98, 'Molcaxac'),
(21, 99, 'Cañada Morelos'),
(21, 100, 'Naupan'),
(21, 101, 'Nauzontla'),
(21, 102, 'Nealtican'),
(21, 103, 'Nicolás Bravo'),
(21, 104, 'Nopalucan'),
(21, 105, 'Ocotepec'),
(21, 106, 'Ocoyucan'),
(21, 107, 'Olintla'),
(21, 108, 'Oriental'),
(21, 109, 'Pahuatlán'),
(21, 110, 'Palmar De Bravo'),
(21, 111, 'Pantepec'),
(21, 112, 'Petlalcingo'),
(21, 113, 'Piaxtla'),
(21, 114, 'Puebla'),
(21, 115, 'Quecholac'),
(21, 116, 'Quimixtlán'),
(21, 117, 'Rafael Lara Grajales'),
(21, 118, 'Los Reyes De Juárez'),
(21, 119, 'San Andrés Cholula'),
(21, 120, 'San Antonio Cañada'),
(21, 121, 'San Diego La Mesa Tochimiltzingo'),
(21, 122, 'San Felipe Teotlalcingo'),
(21, 123, 'San Felipe Tepatlán'),
(21, 124, 'San Gabriel Chilac'),
(21, 125, 'San Gregorio Atzompa'),
(21, 126, 'San Jerónimo Tecuanipan'),
(21, 127, 'San Jerónimo Xayacatlán'),
(21, 128, 'San José Chiapa'),
(21, 129, 'San José Miahuatlán'),
(21, 130, 'San Juan Atenco'),
(21, 131, 'San Juan Atzompa'),
(21, 132, 'San Martín Texmelucan'),
(21, 133, 'San Martín Totoltepec'),
(21, 134, 'San Matías Tlalancaleca'),
(21, 135, 'San Miguel Ixitlán'),
(21, 136, 'San Miguel Xoxtla'),
(21, 137, 'San Nicolás Buenos Aires'),
(21, 139, 'San Pablo Anicano'),
(21, 140, 'San Pedro Cholula'),
(21, 141, 'San Pedro Yeloixtlahuaca'),
(21, 142, 'San Salvador El Seco'),
(21, 143, 'San Salvador El Verde'),
(21, 144, 'San Salvador Huixcolotla'),
(21, 145, 'San Sebastián Tlacotepec'),
(21, 146, 'Santa Catarina Tlaltempan'),
(21, 147, 'Santa Inés Ahuatempan'),
(21, 148, 'Santa Isabel Cholula'),
(21, 149, 'Santiago Miahuatlán'),
(21, 150, 'Huehuetlán El Grande'),
(21, 151, 'Santo Tomás Hueyotlipan'),
(21, 152, 'Soltepec'),
(21, 153, 'Tecali De Herrera'),
(21, 154, 'Tecamachalco'),
(21, 155, 'Tecomatlán'),
(21, 156, 'Tehuacán'),
(21, 157, 'Tehuitzingo'),
(21, 158, 'Tenampulco'),
(21, 159, 'Teopantlán'),
(21, 160, 'Teotlalco'),
(21, 161, 'Tepanco De López'),
(21, 162, 'Tepango De Rodríguez'),
(21, 163, 'Tepatlaxco De Hidalgo'),
(21, 164, 'Tepeaca'),
(21, 165, 'Tepemaxalco'),
(21, 166, 'Tepeojuma'),
(21, 167, 'Tepetzintla'),
(21, 168, 'Tepexco'),
(21, 169, 'Tepexi De Rodríguez'),
(21, 170, 'Tepeyahualco'),
(21, 171, 'Tepeyahualco De Cuauhtémoc'),
(21, 172, 'Tetela De Ocampo'),
(21, 173, 'Teteles De Avila Castillo'),
(21, 174, 'Teziutlán'),
(21, 175, 'Tianguismanalco'),
(21, 176, 'Tilapa'),
(21, 177, 'Tlacotepec De Benito Juárez'),
(21, 178, 'Tlacuilotepec'),
(21, 179, 'Tlachichuca'),
(21, 180, 'Tlahuapan'),
(21, 181, 'Tlaltenango'),
(21, 182, 'Tlanepantla'),
(21, 183, 'Tlaola'),
(21, 184, 'Tlapacoya'),
(21, 185, 'Tlapanalá'),
(21, 186, 'Tlatlauquitepec'),
(21, 187, 'Tlaxco'),
(21, 188, 'Tochimilco'),
(21, 189, 'Tochtepec'),
(21, 190, 'Totoltepec De Guerrero'),
(21, 191, 'Tulcingo'),
(21, 192, 'Tuzamapan De Galeana'),
(21, 193, 'Tzicatlacoyan'),
(21, 194, 'Venustiano Carranza'),
(21, 195, 'Vicente Guerrero'),
(21, 196, 'Xayacatlán De Bravo'),
(21, 197, 'Xicotepec'),
(21, 198, 'Xicotlán'),
(21, 199, 'Xiutetelco'),
(21, 200, 'Xochiapulco'),
(21, 201, 'Xochiltepec'),
(21, 202, 'Xochitlán De Vicente Suárez'),
(21, 203, 'Xochitlán Todos Santos'),
(21, 204, 'Yaonáhuac'),
(21, 205, 'Yehualtepec'),
(21, 206, 'Zacapala'),
(21, 207, 'Zacapoaxtla'),
(21, 208, 'Zacatlán'),
(21, 209, 'Zapotitlán'),
(21, 210, 'Zapotitlán De Méndez'),
(21, 211, 'Zaragoza'),
(21, 212, 'Zautla'),
(21, 213, 'Zihuateutla'),
(21, 214, 'Zinacatepec'),
(21, 215, 'Zongozotla'),
(21, 216, 'Zoquiapan'),
(21, 217, 'Zoquitlán'),
(22, 125, 'Amealco de Bonfil'),
(22, 126, 'Pinal de Amoles'),
(22, 127, 'Arroyo Seco'),
(22, 128, 'Cadereyta de Montes'),
(22, 129, 'Colon'),
(22, 130, 'Corregidora'),
(22, 131, 'Ezequiel Montes'),
(22, 132, 'Huimilpan'),
(22, 133, 'Jalpan de Serra'),
(22, 134, 'Landa de Matamoros'),
(22, 135, 'El Marqués'),
(22, 136, 'Pedro Escobedo'),
(22, 137, 'Peñamiller'),
(22, 138, 'Querétaro'),
(22, 139, 'San Joaquín'),
(22, 140, 'San Juan del Río'),
(22, 141, 'Tequisquiapan'),
(22, 142, 'Tolimán'),
(23, 1, 'Cozumel'),
(23, 2, 'Felipe Carrillo Puerto'),
(23, 3, 'Isla Mujeres'),
(23, 4, 'Othón P. Blanco'),
(23, 5, 'Benito Juárez'),
(23, 6, 'José María Morelos'),
(23, 7, 'Lázaro Cárdenas'),
(23, 8, 'Solidaridad'),
(23, 9, 'Tulum'),
(23, 10, 'Bacalar'),
(23, 11, 'Puerto Morelos'),
(24, 1, 'Ahualulco'),
(24, 2, 'Alaquines'),
(24, 3, 'Aquismón'),
(24, 4, 'Armadillo De Los Infante'),
(24, 5, 'Cárdenas'),
(24, 6, 'Catorce'),
(24, 7, 'Cedral'),
(24, 8, 'Cerritos'),
(24, 9, 'Cerro De San Pedro'),
(24, 10, 'Ciudad Del Maíz'),
(24, 11, 'Ciudad Fernández'),
(24, 12, 'Tancanhuitz'),
(24, 13, 'Ciudad Valles'),
(24, 14, 'Coxcatlán'),
(24, 15, 'Charcas'),
(24, 16, 'Ebano'),
(24, 17, 'Guadalcázar'),
(24, 18, 'Huehuetlán'),
(24, 19, 'Lagunillas'),
(24, 20, 'Matehuala'),
(24, 21, 'Mexquitic De Carmona'),
(24, 22, 'Moctezuma'),
(24, 23, 'Rayón'),
(24, 24, 'Rioverde'),
(24, 25, 'Salinas'),
(24, 26, 'San Antonio'),
(24, 27, 'San Ciro De Acosta'),
(24, 28, 'San Luis Potosí'),
(24, 29, 'San Martín Chalchicuautla'),
(24, 30, 'San Nicolás Tolentino'),
(24, 31, 'Santa Catarina'),
(24, 32, 'Santa María Del Río'),
(24, 33, 'Santo Domingo'),
(24, 34, 'San Vicente Tancuayalab'),
(24, 35, 'Soledad De Graciano Sánchez'),
(24, 36, 'Tamasopo'),
(24, 37, 'Tamazunchale'),
(24, 38, 'Tampacán'),
(24, 39, 'Tampamolón Corona'),
(24, 40, 'Tamuín'),
(24, 41, 'Tanlajás'),
(24, 42, 'Tanquián De Escobedo'),
(24, 43, 'Tierra Nueva'),
(24, 44, 'Vanegas'),
(24, 45, 'Venado'),
(24, 46, 'Villa De Arriaga'),
(24, 47, 'Villa De Guadalupe'),
(24, 48, 'Villa De La Paz'),
(24, 49, 'Villa De Ramos'),
(24, 50, 'Villa De Reyes'),
(24, 51, 'Villa Hidalgo'),
(24, 52, 'Villa Juárez'),
(24, 53, 'Axtla De Terrazas'),
(24, 54, 'Xilitla'),
(24, 55, 'Zaragoza'),
(24, 56, 'Villa De Arista'),
(24, 57, 'Matlapa'),
(24, 58, 'El Naranjo'),
(25, 1, 'Ahome'),
(25, 2, 'Angostura'),
(25, 3, 'Badiraguato'),
(25, 4, 'Concordia'),
(25, 5, 'Cosalá'),
(25, 6, 'Culiacán'),
(25, 7, 'Choix'),
(25, 8, 'Elota'),
(25, 9, 'Escuinapa'),
(25, 10, 'El Fuerte'),
(25, 11, 'Guasave'),
(25, 12, 'Mazatlán'),
(25, 13, 'Mocorito'),
(25, 14, 'Rosario'),
(25, 15, 'Salvador Alvarado'),
(25, 16, 'San Ignacio'),
(25, 17, 'Sinaloa'),
(25, 18, 'Navolato'),
(26, 1, 'Aconchi'),
(26, 2, 'Agua Prieta'),
(26, 3, 'Alamos'),
(26, 4, 'Altar'),
(26, 5, 'Arivechi'),
(26, 6, 'Arizpe'),
(26, 7, 'Atil'),
(26, 8, 'Bacadéhuachi'),
(26, 9, 'Bacanora'),
(26, 10, 'Bacerac');
INSERT INTO `municipios` (`id_estado`, `id_municipio`, `nombre_municipio`) VALUES
(26, 11, 'Bacoachi'),
(26, 12, 'Bácum'),
(26, 13, 'Banámichi'),
(26, 14, 'Baviácora'),
(26, 15, 'Bavispe'),
(26, 16, 'Benjamín Hill'),
(26, 17, 'Caborca'),
(26, 18, 'Cajeme'),
(26, 19, 'Cananea'),
(26, 20, 'Carbó'),
(26, 21, 'La Colorada'),
(26, 22, 'Cucurpe'),
(26, 23, 'Cumpas'),
(26, 24, 'Divisaderos'),
(26, 25, 'Empalme'),
(26, 26, 'Etchojoa'),
(26, 27, 'Fronteras'),
(26, 28, 'Granados'),
(26, 29, 'Guaymas'),
(26, 30, 'Hermosillo'),
(26, 31, 'Huachinera'),
(26, 32, 'Huásabas'),
(26, 33, 'Huatabampo'),
(26, 34, 'Huépac'),
(26, 35, 'Imuris'),
(26, 36, 'Magdalena'),
(26, 37, 'Mazatán'),
(26, 38, 'Moctezuma'),
(26, 39, 'Naco'),
(26, 40, 'Nácori Chico'),
(26, 41, 'Nacozari De García'),
(26, 42, 'Navojoa'),
(26, 43, 'Nogales'),
(26, 44, 'Onavas'),
(26, 45, 'Opodepe'),
(26, 46, 'Oquitoa'),
(26, 47, 'Pitiquito'),
(26, 48, 'Puerto Peñasco'),
(26, 49, 'Quiriego'),
(26, 50, 'Rayón'),
(26, 51, 'Rosario'),
(26, 52, 'Sahuaripa'),
(26, 53, 'San Felipe De Jesús'),
(26, 54, 'San Javier'),
(26, 55, 'San Luis Río Colorado'),
(26, 56, 'San Miguel De Horcasitas'),
(26, 57, 'San Pedro De La Cueva'),
(26, 58, 'Santa Ana'),
(26, 59, 'Santa Cruz'),
(26, 60, 'Sáric'),
(26, 61, 'Soyopa'),
(26, 62, 'Suaqui Grande'),
(26, 63, 'Tepache'),
(26, 64, 'Trincheras'),
(26, 65, 'Tubutama'),
(26, 66, 'Ures'),
(26, 67, 'Villa Hidalgo'),
(26, 68, 'Villa Pesqueira'),
(26, 69, 'Yécora'),
(26, 70, 'General Plutarco Elías Calles'),
(26, 71, 'Benito Juárez'),
(26, 72, 'San Ignacio Río Muerto'),
(27, 1, 'Balancán'),
(27, 2, 'Cárdenas'),
(27, 3, 'Centla'),
(27, 4, 'Centro'),
(27, 5, 'Comalcalco'),
(27, 6, 'Cunduacán'),
(27, 7, 'Emiliano Zapata'),
(27, 8, 'Huimanguillo'),
(27, 9, 'Jalapa'),
(27, 10, 'Jalpa De Méndez'),
(27, 11, 'Jonuta'),
(27, 12, 'Macuspana'),
(27, 13, 'Nacajuca'),
(27, 14, 'Paraíso'),
(27, 15, 'Tacotalpa'),
(27, 16, 'Teapa'),
(27, 17, 'Tenosique'),
(28, 1, 'Abasolo'),
(28, 2, 'Aldama'),
(28, 3, 'Altamira'),
(28, 4, 'Antiguo Morelos'),
(28, 5, 'Burgos'),
(28, 6, 'Bustamante'),
(28, 7, 'Camargo'),
(28, 8, 'Casas'),
(28, 9, 'Ciudad Madero'),
(28, 10, 'Cruillas'),
(28, 11, 'Gómez Farías'),
(28, 12, 'González'),
(28, 13, 'Güémez'),
(28, 14, 'Guerrero'),
(28, 15, 'Gustavo Díaz Ordaz'),
(28, 16, 'Hidalgo'),
(28, 17, 'Jaumave'),
(28, 18, 'Jiménez'),
(28, 19, 'Llera'),
(28, 20, 'Mainero'),
(28, 21, 'El Mante'),
(28, 22, 'Matamoros'),
(28, 23, 'Méndez'),
(28, 24, 'Mier'),
(28, 25, 'Miguel Alemán'),
(28, 26, 'Miquihuana'),
(28, 27, 'Nuevo Laredo'),
(28, 28, 'Nuevo Morelos'),
(28, 29, 'Ocampo'),
(28, 30, 'Padilla'),
(28, 31, 'Palmillas'),
(28, 32, 'Reynosa'),
(28, 33, 'Río Bravo'),
(28, 34, 'San Carlos'),
(28, 35, 'San Fernando'),
(28, 36, 'San Nicolás'),
(28, 37, 'Soto La Marina'),
(28, 38, 'Tampico'),
(28, 39, 'Tula'),
(28, 40, 'Valle Hermoso'),
(28, 41, 'Victoria'),
(28, 42, 'Villagrán'),
(28, 43, 'Xicoténcatl'),
(29, 1, 'Amaxac De Guerrero'),
(29, 2, 'Apetatitlán De Antonio Carvajal'),
(29, 3, 'Atlangatepec'),
(29, 4, 'Atltzayanca'),
(29, 5, 'Apizaco'),
(29, 6, 'Calpulalpan'),
(29, 7, 'El Carmen Tequexquitla'),
(29, 8, 'Cuapiaxtla'),
(29, 9, 'Cuaxomulco'),
(29, 10, 'Chiautempan'),
(29, 11, 'Muñoz De Domingo Arenas'),
(29, 12, 'Españita'),
(29, 13, 'Huamantla'),
(29, 14, 'Hueyotlipan'),
(29, 15, 'Ixtacuixtla De Mariano Matamoros'),
(29, 16, 'Ixtenco'),
(29, 17, 'Mazatecochco De José María Morelos'),
(29, 18, 'Contla De Juan Cuamatzi'),
(29, 19, 'Tepetitla De Lardizábal'),
(29, 20, 'Sanctórum De Lázaro Cárdenas'),
(29, 21, 'Nanacamilpa De Mariano Arista'),
(29, 22, 'Acuamanala De Miguel Hidalgo'),
(29, 23, 'Natívitas'),
(29, 24, 'Panotla'),
(29, 25, 'San Pablo Del Monte'),
(29, 26, 'Santa Cruz Tlaxcala'),
(29, 27, 'Tenancingo'),
(29, 28, 'Teolocholco'),
(29, 29, 'Tepeyanco'),
(29, 30, 'Terrenate'),
(29, 31, 'Tetla De La Solidaridad'),
(29, 32, 'Tetlatlahuca'),
(29, 33, 'Tlaxcala'),
(29, 34, 'Tlaxco'),
(29, 35, 'Tocatlán'),
(29, 36, 'Totolac'),
(29, 37, 'Ziltlaltépec De Trinidad Sánchez Santos'),
(29, 38, 'Tzompantepec'),
(29, 39, 'Xaloztoc'),
(29, 40, 'Xaltocan'),
(29, 41, 'Papalotla De Xicohténcatl'),
(29, 42, 'Xicohtzinco'),
(29, 43, 'Yauhquemehcan'),
(29, 44, 'Zacatelco'),
(29, 45, 'Benito Juárez'),
(29, 46, 'Emiliano Zapata'),
(29, 47, 'Lázaro Cárdenas'),
(29, 48, 'La Magdalena Tlaltelulco'),
(29, 49, 'San Damián Texóloc'),
(29, 50, 'San Francisco Tetlanohcan'),
(29, 51, 'San Jerónimo Zacualpan'),
(29, 52, 'San José Teacalco'),
(29, 53, 'San Juan Huactzinco'),
(29, 54, 'San Lorenzo Axocomanitla'),
(29, 55, 'San Lucas Tecopilco'),
(29, 56, 'Santa Ana Nopalucan'),
(29, 57, 'Santa Apolonia Teacalco'),
(29, 58, 'Santa Catarina Ayometla'),
(29, 59, 'Santa Cruz Quilehtla'),
(29, 60, 'Santa Isabel Xiloxoxtla'),
(30, 1, 'Acajete'),
(30, 2, 'Acatlán'),
(30, 3, 'Acayucan'),
(30, 4, 'Actopan'),
(30, 5, 'Acula'),
(30, 6, 'Acultzingo'),
(30, 7, 'Camarón De Tejeda'),
(30, 8, 'Alpatláhuac'),
(30, 9, 'Alto Lucero De Gutiérrez Barrios'),
(30, 10, 'Altotonga'),
(30, 11, 'Alvarado'),
(30, 12, 'Amatitlán'),
(30, 13, 'Naranjos Amatlán'),
(30, 14, 'Amatlán De Los Reyes'),
(30, 15, 'Angel R. Cabada'),
(30, 16, 'La Antigua'),
(30, 17, 'Apazapan'),
(30, 18, 'Aquila'),
(30, 19, 'Astacinga'),
(30, 20, 'Atlahuilco'),
(30, 21, 'Atoyac'),
(30, 22, 'Atzacan'),
(30, 23, 'Atzalan'),
(30, 24, 'Tlaltetela'),
(30, 25, 'Ayahualulco'),
(30, 26, 'Banderilla'),
(30, 27, 'Benito Juárez'),
(30, 28, 'Boca Del Río'),
(30, 29, 'Calcahualco'),
(30, 30, 'Camerino Z. Mendoza'),
(30, 31, 'Carrillo Puerto'),
(30, 32, 'Catemaco'),
(30, 33, 'Cazones De Herrera'),
(30, 34, 'Cerro Azul'),
(30, 35, 'Citlaltépetl'),
(30, 36, 'Coacoatzintla'),
(30, 37, 'Coahuitlán'),
(30, 38, 'Coatepec'),
(30, 39, 'Coatzacoalcos'),
(30, 40, 'Coatzintla'),
(30, 41, 'Coetzala'),
(30, 42, 'Colipa'),
(30, 43, 'Comapa'),
(30, 44, 'Córdoba'),
(30, 45, 'Cosamaloapan De Carpio'),
(30, 46, 'Cosautlán De Carvajal'),
(30, 47, 'Coscomatepec'),
(30, 48, 'Cosoleacaque'),
(30, 49, 'Cotaxtla'),
(30, 50, 'Coxquihui'),
(30, 51, 'Coyutla'),
(30, 52, 'Cuichapa'),
(30, 53, 'Cuitláhuac'),
(30, 54, 'Chacaltianguis'),
(30, 55, 'Chalma'),
(30, 56, 'Chiconamel'),
(30, 57, 'Chiconquiaco'),
(30, 58, 'Chicontepec'),
(30, 59, 'Chinameca'),
(30, 60, 'Chinampa De Gorostiza'),
(30, 61, 'Las Choapas'),
(30, 62, 'Chocamán'),
(30, 63, 'Chontla'),
(30, 64, 'Chumatlán'),
(30, 65, 'Emiliano Zapata'),
(30, 66, 'Espinal'),
(30, 67, 'Filomeno Mata'),
(30, 68, 'Fortín'),
(30, 69, 'Gutiérrez Zamora'),
(30, 70, 'Hidalgotitlán'),
(30, 71, 'Huatusco'),
(30, 72, 'Huayacocotla'),
(30, 73, 'Hueyapan De Ocampo'),
(30, 74, 'Huiloapan De Cuauhtémoc'),
(30, 75, 'Ignacio De La Llave'),
(30, 76, 'Ilamatlán'),
(30, 77, 'Isla'),
(30, 78, 'Ixcatepec'),
(30, 79, 'Ixhuacán De Los Reyes'),
(30, 80, 'Ixhuatlán Del Café'),
(30, 81, 'Ixhuatlancillo'),
(30, 82, 'Ixhuatlán Del Sureste'),
(30, 83, 'Ixhuatlán De Madero'),
(30, 84, 'Ixmatlahuacan'),
(30, 85, 'Ixtaczoquitlán'),
(30, 86, 'Jalacingo'),
(30, 87, 'Xalapa'),
(30, 88, 'Jalcomulco'),
(30, 89, 'Jáltipan'),
(30, 90, 'Jamapa'),
(30, 91, 'Jesús Carranza'),
(30, 92, 'Xico'),
(30, 93, 'Jilotepec'),
(30, 94, 'Juan Rodríguez Clara'),
(30, 95, 'Juchique De Ferrer'),
(30, 96, 'Landero Y Coss'),
(30, 97, 'Lerdo De Tejada'),
(30, 98, 'Magdalena'),
(30, 99, 'Maltrata'),
(30, 100, 'Manlio Fabio Altamirano'),
(30, 101, 'Mariano Escobedo'),
(30, 102, 'Martínez De La Torre'),
(30, 103, 'Mecatlán'),
(30, 104, 'Mecayapan'),
(30, 105, 'Medellín De Bravo'),
(30, 106, 'Miahuatlán'),
(30, 107, 'Las Minas'),
(30, 108, 'Minatitlán'),
(30, 109, 'Misantla'),
(30, 110, 'Mixtla De Altamirano'),
(30, 111, 'Moloacán'),
(30, 112, 'Naolinco'),
(30, 113, 'Naranjal'),
(30, 114, 'Nautla'),
(30, 115, 'Nogales'),
(30, 116, 'Oluta'),
(30, 117, 'Omealca'),
(30, 118, 'Orizaba'),
(30, 119, 'Otatitlán'),
(30, 120, 'Oteapan'),
(30, 121, 'Ozuluama De Mascareñas'),
(30, 122, 'Pajapan'),
(30, 123, 'Pánuco'),
(30, 124, 'Papantla'),
(30, 125, 'Paso Del Macho'),
(30, 126, 'Paso De Ovejas'),
(30, 127, 'La Perla'),
(30, 128, 'Perote'),
(30, 129, 'Platón Sánchez'),
(30, 130, 'Playa Vicente'),
(30, 131, 'Poza Rica De Hidalgo'),
(30, 132, 'Las Vigas De Ramírez'),
(30, 133, 'Pueblo Viejo'),
(30, 134, 'Puente Nacional'),
(30, 135, 'Rafael Delgado'),
(30, 136, 'Rafael Lucio'),
(30, 137, 'Los Reyes'),
(30, 139, 'Saltabarranca'),
(30, 140, 'San Andrés Tenejapan'),
(30, 141, 'San Andrés Tuxtla'),
(30, 142, 'San Juan Evangelista'),
(30, 143, 'Santiago Tuxtla'),
(30, 144, 'Sayula De Alemán'),
(30, 145, 'Soconusco'),
(30, 146, 'Sochiapa'),
(30, 147, 'Soledad Atzompa'),
(30, 148, 'Soledad De Doblado'),
(30, 149, 'Soteapan'),
(30, 150, 'Tamalín'),
(30, 151, 'Tamiahua'),
(30, 152, 'Tampico Alto'),
(30, 153, 'Tancoco'),
(30, 154, 'Tantima'),
(30, 155, 'Tantoyuca'),
(30, 156, 'Tatatila'),
(30, 157, 'Castillo De Teayo'),
(30, 158, 'Tecolutla'),
(30, 159, 'Tehuipango'),
(30, 160, 'Álamo Temapache'),
(30, 161, 'Tempoal'),
(30, 162, 'Tenampa'),
(30, 163, 'Tenochtitlán'),
(30, 164, 'Teocelo'),
(30, 165, 'Tepatlaxco'),
(30, 166, 'Tepetlán'),
(30, 167, 'Tepetzintla'),
(30, 168, 'Tequila'),
(30, 169, 'José Azueta'),
(30, 170, 'Texcatepec'),
(30, 171, 'Texhuacán'),
(30, 172, 'Texistepec'),
(30, 173, 'Tezonapa'),
(30, 174, 'Tierra Blanca'),
(30, 175, 'Tihuatlán'),
(30, 176, 'Tlacojalpan'),
(30, 177, 'Tlacolulan'),
(30, 178, 'Tlacotalpan'),
(30, 179, 'Tlacotepec De Mejía'),
(30, 180, 'Tlachichilco'),
(30, 181, 'Tlalixcoyan'),
(30, 182, 'Tlalnelhuayocan'),
(30, 183, 'Tlapacoyan'),
(30, 184, 'Tlaquilpa'),
(30, 185, 'Tlilapan'),
(30, 186, 'Tomatlán'),
(30, 187, 'Tonayán'),
(30, 188, 'Totutla'),
(30, 189, 'Tuxpan'),
(30, 190, 'Tuxtilla'),
(30, 191, 'Ursulo Galván'),
(30, 192, 'Vega De Alatorre'),
(30, 193, 'Veracruz'),
(30, 194, 'Villa Aldama'),
(30, 195, 'Xoxocotla'),
(30, 196, 'Yanga'),
(30, 197, 'Yecuatla'),
(30, 198, 'Zacualpan'),
(30, 199, 'Zaragoza'),
(30, 200, 'Zentla'),
(30, 201, 'Zongolica'),
(30, 202, 'Zontecomatlán De López Y Fuentes'),
(30, 203, 'Zozocolco De Hidalgo'),
(30, 204, 'Agua Dulce'),
(30, 205, 'El Higo'),
(30, 206, 'Nanchital De Lázaro Cárdenas Del Río'),
(30, 207, 'Tres Valles'),
(30, 208, 'Carlos A. Carrillo'),
(30, 209, 'Tatahuicapan De Juárez'),
(30, 210, 'Uxpanapa'),
(30, 211, 'San Rafael'),
(30, 212, 'Santiago Sochiapan'),
(31, 1, 'Abalá'),
(31, 2, 'Acanceh'),
(31, 3, 'Akil'),
(31, 4, 'Baca'),
(31, 5, 'Bokobá'),
(31, 6, 'Buctzotz'),
(31, 7, 'Cacalchén'),
(31, 8, 'Calotmul'),
(31, 9, 'Cansahcab'),
(31, 10, 'Cantamayec'),
(31, 11, 'Celestún'),
(31, 12, 'Cenotillo'),
(31, 13, 'Conkal'),
(31, 14, 'Cuncunul'),
(31, 15, 'Cuzamá'),
(31, 16, 'Chacsinkín'),
(31, 17, 'Chankom'),
(31, 18, 'Chapab'),
(31, 19, 'Chemax'),
(31, 20, 'Chicxulub Pueblo'),
(31, 21, 'Chichimilá'),
(31, 22, 'Chikindzonot'),
(31, 23, 'Chocholá'),
(31, 24, 'Chumayel'),
(31, 25, 'Dzán'),
(31, 26, 'Dzemul'),
(31, 27, 'Dzidzantún'),
(31, 28, 'Dzilam De Bravo'),
(31, 29, 'Dzilam González'),
(31, 30, 'Dzitás'),
(31, 31, 'Dzoncauich'),
(31, 32, 'Espita'),
(31, 33, 'Halachó'),
(31, 34, 'Hocabá'),
(31, 35, 'Hoctún'),
(31, 36, 'Homún'),
(31, 37, 'Huhí'),
(31, 38, 'Hunucmá'),
(31, 39, 'Ixil'),
(31, 40, 'Izamal'),
(31, 41, 'Kanasín'),
(31, 42, 'Kantunil'),
(31, 43, 'Kaua'),
(31, 44, 'Kinchil'),
(31, 45, 'Kopomá'),
(31, 46, 'Mama'),
(31, 47, 'Maní'),
(31, 48, 'Maxcanú'),
(31, 49, 'Mayapán'),
(31, 50, 'Mérida'),
(31, 51, 'Mocochá'),
(31, 52, 'Motul'),
(31, 53, 'Muna'),
(31, 54, 'Muxupip'),
(31, 55, 'Opichén'),
(31, 56, 'Oxkutzcab'),
(31, 57, 'Panabá'),
(31, 58, 'Peto'),
(31, 59, 'Progreso'),
(31, 60, 'Quintana Roo'),
(31, 61, 'Río Lagartos'),
(31, 62, 'Sacalum'),
(31, 63, 'Samahil'),
(31, 64, 'Sanahcat'),
(31, 65, 'San Felipe'),
(31, 66, 'Santa Elena'),
(31, 67, 'Seyé'),
(31, 68, 'Sinanché'),
(31, 69, 'Sotuta'),
(31, 70, 'Sucilá'),
(31, 71, 'Sudzal'),
(31, 72, 'Suma'),
(31, 73, 'Tahdziú'),
(31, 74, 'Tahmek'),
(31, 75, 'Teabo'),
(31, 76, 'Tecoh'),
(31, 77, 'Tekal De Venegas'),
(31, 78, 'Tekantó'),
(31, 79, 'Tekax'),
(31, 80, 'Tekit'),
(31, 81, 'Tekom'),
(31, 82, 'Telchac Pueblo'),
(31, 83, 'Telchac Puerto'),
(31, 84, 'Temax'),
(31, 85, 'Temozón'),
(31, 86, 'Tepakán'),
(31, 87, 'Tetiz'),
(31, 88, 'Teya'),
(31, 89, 'Ticul'),
(31, 90, 'Timucuy'),
(31, 91, 'Tinum'),
(31, 92, 'Tixcacalcupul'),
(31, 93, 'Tixkokob'),
(31, 94, 'Tixmehuac'),
(31, 95, 'Tixpéhual'),
(31, 96, 'Tizimín'),
(31, 97, 'Tunkás'),
(31, 98, 'Tzucacab'),
(31, 99, 'Uayma'),
(31, 100, 'Ucú'),
(31, 101, 'Umán'),
(31, 102, 'Valladolid'),
(31, 103, 'Xocchel'),
(31, 104, 'Yaxcabá'),
(31, 105, 'Yaxkukul'),
(31, 106, 'Yobaín'),
(32, 1, 'Apozol'),
(32, 2, 'Apulco'),
(32, 3, 'Atolinga'),
(32, 4, 'Benito Juárez'),
(32, 5, 'Calera'),
(32, 6, 'Cañitas De Felipe Pescador'),
(32, 7, 'Concepción Del Oro'),
(32, 8, 'Cuauhtémoc'),
(32, 9, 'Chalchihuites'),
(32, 10, 'Fresnillo'),
(32, 11, 'Trinidad García De La Cadena'),
(32, 12, 'Genaro Codina'),
(32, 13, 'General Enrique Estrada'),
(32, 14, 'General Francisco R. Murguía'),
(32, 15, 'El Plateado De Joaquín Amaro'),
(32, 16, 'General Pánfilo Natera'),
(32, 17, 'Guadalupe'),
(32, 18, 'Huanusco'),
(32, 19, 'Jalpa'),
(32, 20, 'Jerez'),
(32, 21, 'Jiménez Del Teul'),
(32, 22, 'Juan Aldama'),
(32, 23, 'Juchipila'),
(32, 24, 'Loreto'),
(32, 25, 'Luis Moya'),
(32, 26, 'Mazapil'),
(32, 27, 'Melchor Ocampo'),
(32, 28, 'Mezquital Del Oro'),
(32, 29, 'Miguel Auza'),
(32, 30, 'Momax'),
(32, 31, 'Monte Escobedo'),
(32, 32, 'Morelos'),
(32, 33, 'Moyahua De Estrada'),
(32, 34, 'Nochistlán De Mejía'),
(32, 35, 'Noria De Ángeles'),
(32, 36, 'Ojocaliente'),
(32, 37, 'Pánuco'),
(32, 38, 'Pinos'),
(32, 39, 'Río Grande'),
(32, 40, 'Sain Alto'),
(32, 41, 'El Salvador'),
(32, 42, 'Sombrerete'),
(32, 43, 'Susticacán'),
(32, 44, 'Tabasco'),
(32, 45, 'Tepechitlán'),
(32, 46, 'Tepetongo'),
(32, 47, 'Teúl De González Ortega'),
(32, 48, 'Tlaltenango De Sánchez Román'),
(32, 49, 'Valparaíso'),
(32, 50, 'Vetagrande'),
(32, 51, 'Villa De Cos'),
(32, 52, 'Villa García'),
(32, 53, 'Villa González Ortega'),
(32, 54, 'Villa Hidalgo'),
(32, 55, 'Villanueva'),
(32, 56, 'Zacatecas'),
(32, 57, 'Trancoso'),
(32, 58, 'Santa María De La Paz');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ordenes`
--

CREATE TABLE `ordenes` (
  `id_orden` int(11) NOT NULL,
  `descripcion` varchar(500) DEFAULT NULL,
  `indicaciones` varchar(500) DEFAULT NULL,
  `fecha_inicio` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_cita` datetime DEFAULT NULL,
  `fecha_fin` datetime DEFAULT NULL,
  `id_cliente` int(11) NOT NULL,
  `id_direccion` int(11) DEFAULT NULL,
  `id_empleado` int(11) DEFAULT NULL,
  `id_sucursal` int(11) DEFAULT NULL,
  `id_tipo_orden` int(11) DEFAULT NULL,
  `id_estatus_seguimiento` int(11) DEFAULT NULL,
  `major_ayuda` bit(1) DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1',
  `tipo_pedido` tinyint(1) NOT NULL DEFAULT '1',
  `id_garantia` int(11) DEFAULT NULL,
  `factura` tinyint(1) DEFAULT '0',
  `tokenOrden` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `ordenes`
--

INSERT INTO `ordenes` (`id_orden`, `descripcion`, `indicaciones`, `fecha_inicio`, `fecha_cita`, `fecha_fin`, `id_cliente`, `id_direccion`, `id_empleado`, `id_sucursal`, `id_tipo_orden`, `id_estatus_seguimiento`, `major_ayuda`, `estatus`, `tipo_pedido`, `id_garantia`, `factura`, `tokenOrden`) VALUES
(50, 'Expira la licencia de Microsoft', NULL, '2024-04-09 16:42:23', NULL, '2024-04-09 16:45:54', 29, NULL, NULL, 1, 2, 2, NULL, 1, 1, NULL, 0, NULL),
(51, 'Adobe Suite\r\nActivación de office', NULL, '0000-00-00 00:00:00', NULL, '2024-04-11 15:47:53', 30, NULL, NULL, 1, 3, 2, NULL, 1, 1, NULL, 0, NULL),
(52, 'Adobe Suite\r\nActivación de office', NULL, '0000-00-00 00:00:00', NULL, '2024-04-11 15:49:00', 30, NULL, NULL, 1, 3, 3, NULL, 1, 1, NULL, 0, NULL),
(53, 'Tiene virus, esta muy lenta', NULL, '0000-00-00 00:00:00', NULL, '2024-04-24 14:48:21', 31, NULL, NULL, 1, 3, 6, NULL, 1, 1, NULL, 0, NULL),
(56, 'Instalación de office', NULL, '2024-04-18 10:04:13', NULL, NULL, 34, NULL, NULL, 1, 2, 6, NULL, 1, 1, NULL, 0, NULL),
(90, 'Cambio de Pantallla', NULL, '2024-05-07 12:48:53', NULL, '2024-05-07 12:48:53', 48, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, NULL),
(100, 'Instalación de office', NULL, '2024-05-14 17:31:37', NULL, NULL, 34, NULL, NULL, 1, 2, 1, NULL, 1, 4, 56, 0, NULL),
(105, 'Esta muy lenta', NULL, '2024-05-20 10:17:31', NULL, NULL, 54, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(107, 'Intalar Photoshop, Autocad y Office, pidio formatearla', NULL, '2024-05-30 11:24:49', NULL, NULL, 71, NULL, NULL, 1, 2, 6, NULL, 1, 1, NULL, 0, NULL),
(209, 'No localiza el arranque de windows', NULL, '2024-06-21 09:45:07', NULL, NULL, 73, NULL, NULL, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(693, 'Revición y servicio \r\nNos llevamos la camara  y NBR para diagnostico', NULL, '2024-07-29 11:35:44', NULL, NULL, 100, NULL, 39, 3, 1, 6, NULL, 1, 1, NULL, 0, NULL),
(694, 'esta lenta, no tiene informacion delicada', NULL, '2024-07-31 16:26:14', NULL, NULL, 104, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(698, 'Revisar caragador', NULL, '2024-08-07 14:17:20', NULL, NULL, 99, NULL, NULL, 1, 3, 6, NULL, 1, 1, NULL, 0, NULL),
(703, 'De momento se apago, no enviende ni con el cargador conectado', NULL, '2024-08-09 10:19:01', NULL, NULL, 130, NULL, NULL, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(704, NULL, NULL, '2024-08-09 17:03:14', NULL, NULL, 139, 200, NULL, 1, 1, 6, NULL, 1, 3, NULL, 0, NULL),
(705, NULL, NULL, '2024-08-09 17:11:56', NULL, NULL, 135, 197, NULL, 3, 1, 6, NULL, 1, 3, NULL, 0, NULL),
(706, 'No ', '', '2024-08-09 17:17:01', NULL, NULL, 137, 199, NULL, 1, 1, 6, NULL, 1, 3, NULL, 0, NULL),
(707, NULL, NULL, '2024-08-09 17:25:55', NULL, NULL, 137, 199, NULL, 1, 1, 6, NULL, 1, 3, NULL, 0, NULL),
(708, NULL, NULL, '2024-08-09 17:28:43', NULL, NULL, 139, 200, NULL, 3, 1, 6, NULL, 1, 3, NULL, 0, NULL),
(709, NULL, NULL, '2024-08-10 13:31:23', NULL, NULL, 139, 200, NULL, 1, 1, 6, NULL, 1, 3, NULL, 0, NULL),
(710, 'No tengo mi contraseña ', '????', '2024-08-10 14:03:10', '2024-09-11 14:59:00', NULL, 139, 200, NULL, 1, 1, 6, NULL, 1, 2, NULL, 0, NULL),
(711, 'Se cayó ', '', '2024-08-10 17:46:49', NULL, NULL, 137, 204, 39, 1, 1, 6, NULL, 1, 3, NULL, 0, NULL),
(712, NULL, NULL, '2024-08-12 15:16:07', NULL, NULL, 139, 200, 39, 1, 1, 6, NULL, 1, 3, NULL, 0, NULL),
(713, NULL, NULL, '2024-08-12 15:18:59', NULL, NULL, 137, 208, 39, 1, 1, 6, NULL, 1, 3, NULL, 0, NULL),
(718, 'No enciende, el cargador no funciona\r\nSe hizo cambio de disco, 6 meses de garantia.', NULL, '2024-08-12 18:23:58', NULL, NULL, 143, NULL, NULL, 1, 1, 6, NULL, 1, 1, NULL, 0, NULL),
(721, 'No carga la bateria', NULL, '2024-08-15 10:44:44', NULL, NULL, 146, NULL, NULL, 1, 3, 6, NULL, 1, 1, NULL, 0, NULL),
(761, NULL, NULL, '2024-08-21 12:31:11', '2024-08-29 22:28:00', NULL, 153, 269, 40, 3, 1, 6, NULL, 1, 2, NULL, 0, NULL),
(762, NULL, NULL, '2024-08-21 12:44:40', '2024-09-17 09:43:00', NULL, 153, 269, 40, 3, 1, 6, NULL, 1, 2, NULL, 0, NULL),
(763, 'No enciende, no da señal', NULL, '2024-08-21 14:42:30', NULL, NULL, 155, NULL, NULL, 1, 3, 6, NULL, 1, 1, NULL, 0, NULL),
(764, 'Prendia y apagaba al minuto, sufrio recientemente una caida', NULL, '2024-08-21 15:07:51', NULL, NULL, 156, NULL, NULL, 1, 1, 6, NULL, 1, 1, NULL, 0, NULL),
(774, 'No enviende', NULL, '2024-08-22 12:28:14', NULL, NULL, 158, NULL, NULL, 1, 2, 17, NULL, 1, 2, NULL, 0, NULL),
(783, 'No enciende, hace tiempo que no se utiliza, el cargador tampoco funciona.\r\nSe hizo cambio de disco duro, tiene 6 meses de garantia\r\n', NULL, '2024-08-23 15:17:17', NULL, NULL, 143, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, NULL),
(787, 'Derepente se apago, no sufrio ningun golpe.', NULL, '2024-08-26 09:55:05', NULL, NULL, 162, NULL, 40, 1, 3, 6, NULL, 1, 1, NULL, 0, NULL),
(806, 'CPU fue comprado aqui y hay un problema con los programas, estan lentos ', NULL, '2024-08-29 16:35:16', NULL, NULL, 163, NULL, 42, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(807, 'CPU fue comprado aqui y hay un problema con los programas, estan lentos ', NULL, '2024-08-29 16:35:29', NULL, NULL, 163, NULL, NULL, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(808, 'CPU fue comprado aqui y hay un problema con los programas, estan lentos ', NULL, '2024-08-29 16:35:46', NULL, NULL, 163, NULL, NULL, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(809, 'CPU fue comprado aqui y hay un problema con los programas, estan lentos ', NULL, '2024-08-29 16:35:51', NULL, NULL, 163, NULL, 10, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(810, 'CPU fue comprado aqui y hay un problema con los programas, estan lentos ', NULL, '2024-08-29 16:36:15', NULL, NULL, 163, NULL, 40, 1, 3, 2, NULL, 1, 1, NULL, 0, NULL),
(811, 'CPU fue comprado aqui y hay un problema con los programas, estan lentos ', NULL, '2024-08-29 16:37:55', NULL, NULL, 163, NULL, 10, 1, 3, 5, NULL, 1, 1, NULL, 0, NULL),
(813, 'Hacerle servicio esta muy lenta e instalar paqueteria de Office\r\n\r\n- Intercambio', 'N/A', '2024-09-02 15:21:10', NULL, NULL, 164, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(815, 'Arranca pero no da pantalla', 'Le pedia cambio de bateria, el hizo el cambio pero no funciono. Trae la bacteria nueva.', '2024-09-02 17:45:49', NULL, NULL, 165, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, NULL),
(816, 'Se le hizo cambio de display y no dio pantalla.', 'Trae la pantalla nueva y la anterior (trae un golpesito marcado) sueltas ninguna esta instalada. ', '2024-09-03 15:17:26', NULL, NULL, 166, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, NULL),
(817, 'Trae problemas con la bisagra \r\n\r\nPago diagnostico con tarjeta crédito, pago el restante con tarjeta de crédito\r\nReparación de base para bisagras', '', '2024-09-03 17:58:29', NULL, NULL, 168, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, NULL),
(823, 'Laptop se le cambio el centrro de carga y no enciende.', 'El cargador no tiene pin, se rompio y por eso se quizo hacer el cambio del centro de carga.\r\nReparar el cargador o cotizar uno nuevo', '2024-09-04 13:30:54', NULL, NULL, 169, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(824, 'No da señal de video', 'Se desarmo para limpiarla', '2024-09-04 13:33:44', NULL, NULL, 169, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(825, 'No funciona la bocina y el microfono', '', '2024-09-04 13:36:15', NULL, NULL, 169, NULL, 42, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(830, 'Tiene un corto en los conectores del ventilador\r\n\r\nPago en efectivo el diagnostico', 'Es una tarjeta de video.  Pago en efectivo', '2024-09-05 12:50:34', NULL, NULL, 170, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(831, 'Al prenderla aparece pantalla negra con un error y no pasa de ahí.(Mnado la captura del error por whatsapp)', '', '2024-09-12 16:31:32', NULL, NULL, 171, NULL, 31, 1, 2, 18, NULL, 1, 1, NULL, 0, NULL),
(832, 'no inicia el OS, aparece pantalla azul y se tiene que reiniciar', 'instalar windows 11 en inglés de preferencia, sino windows 10', '2024-09-14 12:29:02', NULL, NULL, 172, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(833, 'No inicia el OS, la apagó y la puso a cargar hasta el led verde, no hizo nada raro.', '', '2024-09-14 12:59:48', NULL, NULL, 173, NULL, 41, 1, 1, 6, NULL, 1, 1, NULL, 0, NULL),
(834, 'la memoria no muestra las carpetas debidamente, les cambió la extensión y se necesita recuperar con urgencia 1TLFAI/2023 Y 2024 592022', 'Se cortó y pegó información sin embargo ya no se encuentra ni el equipo portatil ni en la memoria.', '2024-09-14 13:26:19', NULL, NULL, 174, NULL, 41, 1, 3, 6, NULL, 1, 1, NULL, 0, NULL),
(835, NULL, '', '2024-09-17 17:13:59', NULL, NULL, 176, 295, 10, 3, 1, 1, NULL, 1, 3, NULL, 0, NULL),
(838, 'Instalación de Oficce y antivirus\r\n\r\nPago en efectivo ', '', '2024-09-18 14:05:13', NULL, NULL, 177, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(839, 'Instalación de Oficce y antivirus\r\n\r\nPago en efectivo', '', '2024-09-18 14:08:15', NULL, NULL, 177, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(840, 'Instalación de Oficce y antivirus', '', '2024-09-18 14:09:53', NULL, NULL, 177, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(843, 'No enciende\r\nPago diagnostico con tarjeta de crédito\r\n', 'Intentaron para repar la bisagra y no encendio el equipo despues de eso. Una bisagra esta floja esa no quiere que se repare solo que envienda.', '2024-09-19 10:41:01', NULL, NULL, 178, NULL, 31, 1, 3, 18, NULL, 1, 1, NULL, 0, NULL),
(844, 'tiene un falso contacto \r\npagaron en efectivo y faltaron 50 del diagnostico ', '', '2024-09-23 18:30:47', NULL, NULL, 180, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(845, 'Suspendio el equipo y al quererlo encender de nuevo ya no encendio, no da arranque. Al conectar el cargador prende el foquito pero sigue sin encender. Pago diagnostico con tarjeta', '', '2024-09-26 13:36:02', NULL, NULL, 181, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(846, 'El equipo se queda con la pantalla de apagando despues de actualizarse y no se apaga ni da otra pantalla\r\nPago en efectivo', '', '2024-09-26 14:39:50', NULL, NULL, 182, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(847, 'Cargar sistema operativo. No dejo diagnostico es intercambio', '', '2024-10-02 15:34:56', NULL, NULL, 183, NULL, 41, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(850, 'Problemas con la bocina', '', '2024-10-03 16:59:54', NULL, NULL, 184, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, NULL),
(851, 'Formateo y limpieza', '', '2024-10-03 17:07:05', NULL, NULL, 184, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(857, 'Formatear, mantenimiento', '', '2024-10-04 10:28:03', NULL, NULL, 185, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(858, 'Actualización, NO DEJO DIAGNOSTICO', '', '2024-10-04 12:46:51', NULL, NULL, 48, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(859, 'no enciende el equipo, se destapo en taller y se detecta corto en componentes, Reparacion a nivel componente', 'Reparacion a nivel componente', '2024-10-05 11:49:28', NULL, NULL, 186, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, NULL),
(869, 'No carga la computadora. No enciende el equipo por falta de bateria. Pago diagnostico en efectivo', '', '2024-10-07 15:22:46', NULL, NULL, 188, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(876, 'Se golpeó el equipo y ya no prendió', 'no tiene contraseña', '2024-10-12 10:11:12', NULL, NULL, 192, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, NULL),
(877, 'Se golpeó el equipo y ya no prendió', 'no tiene contraseña', '2024-10-12 10:11:25', NULL, NULL, 192, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, NULL),
(878, 'Instalación de programa Autocad', 'No se cobro diagnostico', '2024-10-21 13:27:05', NULL, NULL, 193, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(879, 'Instalación de programa Autocad', 'No se cobro diagnostico', '2024-10-21 13:27:09', NULL, NULL, 193, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(880, 'No agarra la señal del wifi', 'No trae bacteria la laptop. Pago diagnostico efectivo', '2024-10-22 11:46:36', NULL, NULL, 194, NULL, 41, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(881, 'No se carga el equipo pero el cargador si funciona', 'No trae bateria, Pago diagnostico en efectivo', '2024-10-22 11:50:55', NULL, NULL, 194, NULL, 31, 1, 3, 6, NULL, 1, 1, NULL, 0, NULL),
(882, 'Bloquearon la computadora y no pueden acceder', 'No trae bateria. Pago diagnostico en efectivo', '2024-10-22 11:53:32', NULL, NULL, 194, NULL, 41, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(883, 'Esta rota del pargen de la pantalla', '', '2024-10-23 10:31:56', NULL, NULL, 195, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(884, 'Esta rota del pargen de la pantalla. Pago diagnostico en efectivo', '', '2024-10-23 10:32:01', NULL, NULL, 195, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(885, 'Se barrio la bisagra derecha y la pila no retiene carga, esta inflada.', 'Tiene 1 mes aprox. sin que se use/apagada, cuando se apago estaba actualizandose. Igual es importante que no se elimine nada de datos del equipo. Pago diagnostico con tarjeta.', '2024-10-28 13:44:10', NULL, NULL, 225, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(886, 'Se barrio la bisagra derecha y la pila no retiene carga, esta inflada.', 'Tiene 1 mes aprox. sin que se use/apagada, cuando se apago estaba actualizandose. Igual es importante que no se elimine nada de datos del equipo. Pago diagnostico con tarjeta.', '2024-10-28 13:44:22', NULL, NULL, 225, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(893, 'Instalación de programa', '', '2024-10-31 14:26:20', NULL, NULL, 226, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(894, 'El equipo está muy lento, si prende, la bateria dura poco.', 'respaldar información que indica el cliente, reinstalar el OS y cotizar bateria', '2024-11-01 12:19:12', NULL, NULL, 227, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(895, 'El equipo está muy lento, si prende, la bateria dura poco.', 'respaldar información que indica el cliente, reinstalar el OS y cotizar bateria', '2024-11-01 12:19:21', NULL, NULL, 227, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(896, 'Instalar Office y 4 navegadores ( Safari, Chrome, Edge)', '', '2024-11-07 17:24:30', NULL, NULL, 229, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(897, 'Instalar Office y 4 navegadores ( Safari, Chrome, Edge)', 'Cortesía', '2024-11-07 17:24:36', NULL, NULL, 229, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(898, 'En la pantalla se refleja el logo de la tarjeta madre y ya no avanza. ', 'No permite entrar a la bios. Pago con tarjeta ', '2024-11-08 09:36:56', NULL, NULL, 230, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(899, '*En la pantalla se refleja el logo de la tarjeta madre y ya no avanza. \r\n*Hacele servicio de limpieza ', 'No permite entrar a la bios. Pago con tarjeta \r\nEs importante que no se pierda información', '2024-11-08 09:36:58', NULL, NULL, 230, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(900, 'No encienden.', 'Pago con tarjeta', '2024-11-11 10:59:10', NULL, NULL, 231, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(901, 'No enciende', 'Pago diagnostico con tarjeta', '2024-11-11 11:01:19', NULL, NULL, 231, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(903, 'Da pantalla negra, aparentemente el equipo arranca pero no se ve nada.', 'Pago con efectivo el diagnostico', '2024-11-12 17:02:12', NULL, NULL, 232, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(904, 'Da pantalla negra, aparentemente el equipo arranca pero no se ve nada.', 'Pago con efectivo el diagnostico', '2024-11-12 17:02:20', NULL, NULL, 232, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, NULL),
(905, 'dejo de prender \r\nconseguir teclao ', 'solo dejo de prender ', '2024-11-12 19:02:04', NULL, NULL, 233, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(906, 'dejo de prender ', 'solo dejo de prender ', '2024-11-12 19:03:54', NULL, NULL, 233, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(907, 'dejo de prender ', 'solo dejo de prender \r\n pagaron en efectivo y dejo 200 del diagnostico solamente ', '2024-11-12 19:09:40', NULL, NULL, 233, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(908, 'quiere limpiarla para que sea mas rapida ', 'quiere limpiarla para que sea mas rapida', '2024-11-13 18:35:31', NULL, NULL, 234, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, NULL),
(909, 'Quiere limpiarla para que sea mas rapida ', 'Pago $200 en efectivo del diagnostico, no traía el efectivo completo.\r\nPago $1200 en efectivo, ya se entrego el equipo 14/11/2024', '2024-11-13 18:35:42', NULL, NULL, 234, NULL, 31, 1, 2, 6, NULL, 1, 1, NULL, 0, NULL),
(911, ' no prende si no esta conectada y no sirve el teclado ', ' no prende si no esta conectada y no sirve el teclado \r\nel diagnostico esta pendiente ', '2024-11-14 19:01:30', NULL, NULL, 245, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '147cdfe96cd8af0560b9b825e2a5d910'),
(912, ' no prende si no esta conectada y no sirve el teclado ', ' no prende si no esta conectada y no sirve el teclado \r\nel diagnostico esta pendiente ', '2024-11-14 19:01:31', NULL, NULL, 245, NULL, 31, 1, 2, 10, NULL, 1, 1, NULL, 0, '2b3be4d391457a170eca85fca4ee2cac'),
(913, 'los colores de la pantalla ya no son muy intensos y se apaga momentaneamente \r\nel diagnostico lo paga cuendo recoja el equipo ', 'los colores de la pantalla ya no son muy intensos y se apaga momentaneamente \r\n', '2024-11-14 19:07:09', NULL, NULL, 245, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '8a9ccb6bc41aa17e55cc7b21489e90fc'),
(914, 'los colores de la pantalla ya no son muy intensos y se apaga momentaneamente \r\nel diagnostico lo paga cuendo recoja el equipo ', 'los colores de la pantalla ya no son muy intensos y se apaga momentaneamente \r\n', '2024-11-14 19:07:16', NULL, NULL, 245, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '2ea6ac9eb8a584ba9503961bfe661d6a'),
(915, 'Instalación de AutoCad y configurar correo', 'No dejo diagnostico', '2024-11-19 17:34:22', NULL, NULL, 251, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, '5e3170cfd88e7a851bbcbe96c62779ce'),
(916, 'Instalación de AutoCad y configurar correo', 'No dejo diagnostico', '2024-11-19 17:34:25', NULL, NULL, 251, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, '77bc8094735a3f144ebf3eba18ad6adf'),
(917, 'Hacer rearmado. Dejarla funcionando', 'Anteriormente ya la habían traido, no dejo diagnostico. OS 899', '2024-11-20 09:23:17', NULL, NULL, 230, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, '4ed64fba0a08f7c8d60fc8af0d9e69ce'),
(918, 'No deja conectar a su servidor.', 'No dejo diagnostico, equipo de SUAJES Y EMPAQUES', '2024-11-20 12:07:01', NULL, NULL, 252, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, 'befc5a033f33d58d01fd3acf13d48d18'),
(919, 'no funciona la beteria ', 'no', '2024-11-21 13:22:18', NULL, NULL, 254, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '3f7826acece2a012819d79d118072096'),
(925, 'Actualizar a SSD 120gb y 4 ram', 'Instalacion de windows despúes de instalar SSD y RAM', '2024-11-26 16:40:50', NULL, NULL, 256, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '5165d99ffa95f52e01fe2a6ecc929df8'),
(926, 'Actualizar a SSD 120gb y 4 ram', 'Instalacion de windows despúes de instalar SSD y RAM', '2024-11-26 16:40:56', NULL, NULL, 256, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '090e4c5d0094d60724e893f77eb660eb'),
(927, 'No enciende ', '', '2024-11-28 10:08:22', NULL, NULL, 159, 390, NULL, 1, 1, 19, NULL, 1, 3, NULL, 0, '15154b6cd8ed1121fab717f729dd0d69'),
(928, 'Se cayó ', '', '2024-11-28 10:45:38', NULL, NULL, 159, 391, NULL, 1, 1, 1, NULL, 1, 3, NULL, 1, 'b663a05d793088835ccc72f7898e8560'),
(929, 'Configuración de equipo desde cero, instalar Office', 'Totalmente nueva, quitar cuenta Microsoft, que quede con cuenta local, PAGO CON EFECTIVO', '2024-11-28 13:41:48', NULL, NULL, 257, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '242252cb2ca0b76a667c718d861779ae'),
(930, 'Configuración de equipo desde cero, instalar Office', 'Totalmente nueva, quitar cuenta Microsoft, que quede con cuenta local, PAGO CON EFECTIVO', '2024-11-28 13:42:08', NULL, NULL, 257, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '57ce810371dc4f25f54fd045bfb5c5a7'),
(931, 'Aparecio pantalla azul de actualización y se puso en modo repación y de ahi ya no paso. ', 'Pantalla azul derepente, Pago con tarjeta', '2024-11-28 17:10:47', NULL, NULL, 258, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 1, '383c80e1d58b6ce25037caed617b95a0'),
(932, 'Cambio de disco duro a SSD', 'Dejo anticipo con tarjeta  $1,200.00', '2024-11-29 12:21:03', NULL, NULL, 260, NULL, 31, 1, 1, 6, NULL, 1, 1, NULL, 0, '8f1f88ba13f68f386712dd5107778ea1'),
(933, 'Revisar disco duro y memoria', 'No pago diagnostico', '2024-11-29 16:03:35', NULL, NULL, 254, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, '4fb524708c93a99df457741ee3697e36'),
(934, 'prende por un dia pero vuelve a prander despues de dias todo por un apagon ', 'prende un dia si y despues de dias vuelve a prender ', '2024-12-03 18:55:40', NULL, NULL, 261, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, '8a3796e59e1a148900aacc0e49c7cffb'),
(935, 'prende por un dia pero vuelve a prander despues de dias todo por un apagon ', 'prende un dia si y despues de dias vuelve a prender ', '2024-12-03 18:55:47', NULL, NULL, 261, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, '566629a4b406311a87e1db3f11a52757'),
(936, 'Arroja un codigo QR que indica que no hay disco duro.', 'Enciende el equipo al abrir, pago diagnostico con tarjeta', '2024-12-16 17:55:37', NULL, NULL, 264, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, '940bff0a369c5300c6ca3b3a8200f9ba'),
(937, 'Información perdida en una memoria USB.', 'Administrar la información y propiedades de la memoria para la recuperación de la misma.', '2024-12-17 13:17:02', NULL, NULL, 54, NULL, 40, 1, 3, 1, NULL, 1, 1, NULL, 0, 'e19ea2f788295e676b1720ed5d20472b'),
(938, 'Información perdida en una memoria USB.', 'Administrar la información y propiedades de la memoria para la recuperación de la misma.', '2024-12-17 13:17:25', NULL, NULL, 54, NULL, 40, 1, 3, 2, NULL, 1, 1, NULL, 0, '70e788bb21cb4284ce3554e6c695c8f9'),
(939, 'Tiene problemas con el conector de la bateria', 'No enciende, Pago con efectivo el diagnostico', '2024-12-18 15:12:59', NULL, NULL, 265, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, '9f043c7c1c7e3ac628c9261f37055266'),
(940, 'Tiene problemas con el conector de la bateria', 'No enciende, Pago con efectivo el diagnostico', '2024-12-18 15:13:03', NULL, NULL, 265, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, 'a8f9184fc0af61581fd2348f270717cb'),
(941, 'Cayó alcohol en el teclado y la parte inferior de la laptop. Prende bien, sin embargo tiene problemas con algunas teclas al momento de escribir. ', 'Abrir la laptop, limpiarla y probarla para ver si necesita un nuevo teclado, o simplemente hay sarro.', '2024-12-21 11:39:05', NULL, NULL, 266, NULL, 40, 1, 1, 6, NULL, 1, 1, NULL, 1, '5cedb3b0cfae2ebfa4e89ad0dd278cad'),
(942, 'Cayó alcohol en el teclado y la parte inferior de la laptop. Prende bien, sin embargo tiene problemas con algunas teclas al momento de escribir. ', 'Abrir la laptop, limpiarla y probarla para ver si necesita un nuevo teclado, o simplemente hay sarro.', '2024-12-21 11:39:07', NULL, NULL, 266, NULL, 40, 1, 1, 1, NULL, 1, 1, NULL, 0, '1d115b976edaf2c6f604e48e5cbe75a4'),
(943, 'Tanto como Software y Hardware, no detecta las redes de Wifi a su alrededor. \r\nY tiene \"rota\" y/o despegado una esquina inferior de la laptop.', 'Analizar el software, y reparar el plástico. ', '2024-12-21 12:03:38', NULL, NULL, 267, NULL, 40, 1, 2, 1, NULL, 1, 1, NULL, 0, '88ab07936b1cad125198517a9b3b9453'),
(944, 'Mensaje sobre error del ventilador.', 'conectar el ventilador a uno de los puertos USB para que mande voltaje, validar que este funcionando con el reset del bios que se realizo', '2024-12-25 13:40:23', NULL, NULL, 268, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '94c5175dc1e3f5b027cc9ed746548fb2'),
(945, 'Mensaje sobre error del ventilador.', 'conectar el ventilador a uno de los puertos USB para que mande voltaje, validar que este funcionando con el reset del bios que se realizo', '2024-12-25 13:41:52', NULL, NULL, 268, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'e0fed3917ec0c880a6ddc1ab2edf2622'),
(946, 'El mause de la laptop no sirve. \r\nSe desea pasar la información de una laptop a otra.', 'Pasar la información completa y pasar un programa a otro.\r\nAbrir la laptop y revisar porque no sirve el mause.', '2025-01-02 10:04:23', NULL, NULL, 269, NULL, 40, 1, 1, 1, NULL, 1, 1, NULL, 0, 'dfc91af4bd4263b8bda24835ce7a7ada'),
(950, 'no enciende el sistema operativo', '', '2025-01-02 12:57:03', NULL, NULL, 270, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, 'fe51a904da446d33651becdcab770627'),
(951, 'no funcionan las teclas de abajo', '', '2025-01-03 16:12:03', NULL, NULL, 114, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '321b7ec6aa9ee134b19bdbb2cffac5ac'),
(952, 'no funcionan las teclas de abajo', '', '2025-01-03 16:12:12', NULL, NULL, 114, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '9c91654ccb1e37881c6a8830270a439c'),
(953, 'El equipo d pantalla azul sale mensaje \" Trabajando en las actualizaciones\" y de ahí no avanza ', 'No necesita resaldo. Pago diagnostico con tarjeta', '2025-01-09 13:02:57', NULL, NULL, 271, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, 'bd6cad352aae4f59bdcbcfd42892f866'),
(954, 'El equipo d pantalla azul sale mensaje \" Trabajando en las actualizaciones\" y de ahí no avanza ', 'No necesita resaldo. Pago diagnostico con tarjeta de crédito', '2025-01-09 13:03:01', NULL, NULL, 271, NULL, 31, 1, 3, 6, NULL, 1, 1, NULL, 1, '55491cc2410cd21446c401830141b602'),
(955, 'Instalar Auto Cad y Nitro', 'Pago diagnostico con tarjeta', '2025-01-09 16:24:41', NULL, NULL, 71, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '1429c785a0b27132eb42f3b7c77a41c2'),
(956, 'Instalar Auto Cad y Nitro', 'Pago diagnostico con tarjeta', '2025-01-09 16:24:43', NULL, NULL, 71, NULL, 31, 1, 2, 6, NULL, 1, 1, NULL, 0, 'bbf6e03cca2deda975680bee0619a6cc'),
(957, 'ya se pago microsoft pero para instalarlo da error ', '', '2025-01-10 09:28:56', NULL, NULL, 227, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '22a1a6db20bf60cfe57ca8ec525a5f2d'),
(958, 'ya se pago microsoft pero para instalarlo da error ', 'N/A', '2025-01-10 09:29:13', NULL, NULL, 227, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, 'f5ccb32b5645c54b98d600de0e5f7881'),
(959, 'No funciona la unidad del CD', 'Pago diagnostico en efectivo', '2025-01-13 11:00:52', NULL, NULL, 272, NULL, 40, 1, 3, 1, NULL, 1, 1, NULL, 0, '7c7aea6f032fc2d322769e74b1c709ad'),
(960, 'No funciona la unidad del CD', 'Pago diagnostico en efectivo', '2025-01-13 11:01:09', NULL, NULL, 272, NULL, 40, 1, 3, 1, NULL, 1, 1, NULL, 0, 'a873ad052cd26a7971c674835073c3bd'),
(961, 'La batería tiene muy poco tiempo de vida. Se solicita un cambio de ésta.', 'Cambiar batería', '2025-01-15 12:05:45', NULL, NULL, 266, NULL, 40, 1, 1, 1, NULL, 1, 1, NULL, 0, '04c28b9ea32ae300c03c35926efcb3a1'),
(962, 'Requiere instalar el AutoCad', 'Instalar AutoCad 2017 e instalar el nuevo', '2025-01-15 14:24:46', NULL, NULL, 273, NULL, 40, 1, 2, 1, NULL, 1, 1, NULL, 0, '04392b3d03ede6946fcc5c81cd26b477'),
(963, 'Requiere instalar el AutoCad', 'Instalar AutoCad 2017 e instalar el nuevo', '2025-01-15 14:24:50', NULL, NULL, 273, NULL, 40, 1, 2, 1, NULL, 1, 1, NULL, 0, 'a6638e45b0f9d856006a2aafdaa0fdda'),
(964, 'Quiere intalar autocad 2024, windows 10 con respaldo', 'No pago diagnostico. Formatea su disco, instala Windows, office y AutoCad. Respalda su información.', '2025-01-16 10:53:17', NULL, NULL, 273, NULL, 40, 1, 3, 1, NULL, 1, 1, NULL, 0, 'dc01be9343e3f74bbfa9aaaf25f537b3'),
(965, 'Quiere intalar autocad 2024, windows 10 con respaldo', 'No pago diagnostico. Formatea su disco, instala Windows, office y AutoCad. Respalda su información.', '2025-01-16 10:53:28', NULL, NULL, 273, NULL, 40, 1, 3, 1, NULL, 1, 1, NULL, 0, 'b714771332df0b8d2a5c62f1a5255e1f'),
(966, 'El equipo esta lento, se sugirio cambio de memoria RAM 16GB. Darle una pequeña limpidada', 'Requiere factura, vine de Sueajes y Empaques el pago se hace al final. El equipo debe estar conectado, cotizar bateria.', '2025-01-16 11:06:55', NULL, NULL, 274, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, '0d13d714c53e5097f31a8dfa4110f6b3'),
(967, 'El equipo esta lento, se sugirio cambio de memoria RAM 16GB. Darle una pequeña limpidada', 'Requiere factura, vine de Sueajes y Empaques el pago se hace al final. El equipo debe estar conectado, cotizar bateria.', '2025-01-16 11:06:57', NULL, NULL, 274, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, 'e939dda46615554af162ff5e0733a8f3'),
(968, 'La base de la visagra viene rota.', 'Destapa la laptop y revisa las piezas.\r\nSi enciende', '2025-01-21 12:10:58', NULL, NULL, 275, NULL, 40, 1, 1, 1, NULL, 1, 1, NULL, 0, '593798b7bdb6f1a3b12e8fd99a98b558'),
(969, 'Lentitud y actualizarla, posible formateo, no respaldo.', 'Cambiar piezas, formatear, diagnosticar. ', '2025-01-22 13:40:47', NULL, NULL, 276, NULL, 40, 1, 2, 1, NULL, 1, 1, NULL, 0, '2dbec98dacab000f0845c4aa2b8dcbe5'),
(970, 'Se mojo el equipo, Requiere limpieza', 'Se pago diagnostico con tarjeta $350\r\nCompro pila $50', '2025-01-23 13:15:22', NULL, NULL, 277, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, '30024c684b59748a92c3fe44e63166a7'),
(971, 'No enciende', 'Revisarla', '2025-01-25 14:23:24', NULL, NULL, 278, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '6f7bc2956cf50400ee310b2d9585eb09'),
(972, 'se rompio la base de la computadora, todo funciona correctamente, se daño el display ', 'no aplica ', '2025-01-30 11:06:07', NULL, NULL, 280, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'c6ac59ab5d65d5af5683af8ee2520fb3'),
(973, 'se rompio la base de la computadora, todo funciona correctamente, se daño el display ', 'no aplica ', '2025-01-30 11:06:23', NULL, NULL, 280, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'c2c6696188b9685ff930750c1df44b55'),
(974, 'NO PRENDE ', 'SE LLEVA LA LAP Y LA TRAE EN UNOS DIAS ', '2025-02-04 11:51:12', NULL, NULL, 281, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, '255869ec4154c1fd83fe84aa955745d4'),
(975, 'SE DAÑO LA PANTALLA AL CAER ', 'COMENTA QUE SE DAÑO EL DISPLAY SE ENTREGA SIN CHIP ', '2025-02-04 17:24:24', NULL, NULL, 282, NULL, 41, 1, 3, 1, NULL, 1, 1, NULL, 0, '24ed7ece67701a88a2540cd9acf8524b'),
(976, 'No carga.', 'Revisar el centro de carga y diagnosticar porque no está cargando.', '2025-02-06 19:31:04', NULL, NULL, 283, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '3ff718902eb86655796c870651a7947c'),
(977, 'No carga.', 'Revisar el centro de carga y diagnosticar porque no está cargando.', '2025-02-06 19:31:04', NULL, NULL, 283, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '3ff718902eb86655796c870651a7947c'),
(978, 'No carga.', 'Revisar el centro de carga y diagnosticar porque no está cargando.', '2025-02-06 19:31:41', NULL, NULL, 283, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '425e933bbc3772bd2eb156349914467f'),
(979, 'OFFICE Y CONFIGURACION DE CORREO ', 'OFFICE Y CONFIGURACION DE CORREO ', '2025-02-07 13:06:51', NULL, NULL, 284, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '2a1c416a05cebe5388d98da1e8e2e0b6'),
(980, 'SOBRECARGA DE 3 DIAS SEGUIDOS Y PRENDE PERO SE APAGA ', 'no recuerda la contraseña pero al parecer es 0303 si es de 6 digitos es 030303', '2025-02-10 12:00:34', NULL, NULL, 285, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, '0eec6c3ebc77dad08c154a778bbc97f2'),
(981, 'No tiene instalado IOS', '', '2025-02-14 15:47:24', NULL, NULL, 286, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, '1831ec9c998ca523eabadf2f460f6db8'),
(982, 'No tiene instalado IOS', 'No tiene instalado IOS', '2025-02-14 15:47:41', NULL, NULL, 286, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, '57cc6fef58d8d539e53554772629e871'),
(983, 'actualizacion de laptop', '', '2025-02-14 15:57:55', NULL, NULL, 286, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, 'cd1a7916630db00f5108cd345a4d3379'),
(984, 'actualizacion de laptop', 'actualizacion de laptop', '2025-02-14 15:58:12', NULL, NULL, 286, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '421693c6d504d2bae8516b1a31d2c3c5'),
(985, 'cambio de SSD', 'INSTALACION DE PAQUETERIA', '2025-02-17 14:26:51', NULL, NULL, 287, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, '8eb1043f24e36ce40d177313c46d5887'),
(986, 'lenta ', 'actualizacion de software', '2025-02-18 11:09:04', NULL, NULL, 288, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, '20d132a6f1855c22ff6dd170fc9acea7'),
(987, 'lenta ', 'actualizacion de software', '2025-02-18 11:09:16', NULL, NULL, 288, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, 'd0e23041a803771a3792228c74b5a1cb'),
(988, 'colapso el OS ', 'instalar OS', '2025-02-20 10:23:00', NULL, NULL, 291, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '710ab3387960372453cf39b761e8a27c'),
(989, 'colapso el OS ', 'instalar OS', '2025-02-20 10:23:09', NULL, NULL, 291, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, 'f59058d07b1c97906684ec3faae1dacd'),
(990, 'no identificaban la salida de video', 'pagan diagnostico, queda pendiente servicio', '2025-02-25 12:12:25', NULL, NULL, 292, NULL, 10, 1, 1, 1, NULL, 1, 1, NULL, 0, 'c9b8fd5941ecf9d10edc07caf2ee069b'),
(991, 'Tecla de espacio pegada ', 'Tecla de espacio pegada ', '2025-02-25 13:36:47', NULL, NULL, 293, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, 'd79298209b16e28c8881263b8636eeca'),
(992, 'IOS', 'IOS', '2025-03-06 11:52:47', NULL, NULL, 294, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, 'e3fe42458f499d48c5c1c02a8e40e4b2'),
(993, 'IOS', 'IOS', '2025-03-06 11:52:56', NULL, NULL, 294, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '6b3e443245ceebd7f5fe2be5438c5762'),
(994, 'No reconoce Disco Duro ', 'No reconoce Disco Duro ', '2025-03-07 13:40:13', NULL, NULL, 232, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '0f8610e08705ccf54a379ed9764a50b6'),
(995, 'Centro de carga, no carga pero si prende ', 'Centro de carga, no carga pero si prende , comenta que si funciona el cargador , deja cargador ', '2025-03-07 15:52:28', NULL, NULL, 297, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '5005f52b17f0ed451aebcb9b226fbee9'),
(996, 'Display roto', 'Obtener numero de parte y reemplazar', '2025-03-10 16:03:00', NULL, NULL, 298, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'a1232be2986da0ee4beb03d445f8bbd2'),
(997, 'Se levanta la parte de atras al cerrar la Lap ', '', '2025-03-13 11:29:51', NULL, NULL, 114, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, 'd851b7d01ccb2c77674e4130b8a81584'),
(998, 'Se levanta la parte de atras al cerrar la Lap ', '', '2025-03-13 11:29:51', NULL, NULL, 114, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, 'd851b7d01ccb2c77674e4130b8a81584'),
(999, 'Se levanta la parte de atras al cerrar la Lap ', '', '2025-03-13 11:29:52', NULL, NULL, 114, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, 'f30561ad5515cfd2551625215e54db4a'),
(1000, 'abre excel y no le permite manipular', 'abre excel y no le permite manipular', '2025-03-25 13:54:28', NULL, NULL, 299, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '2bc997f16182fa295a8c626b6398539d'),
(1001, 'No funcionaba puerto USB para dispositivos periféricos', 'actualizar drivers en administrador de dispositivos', '2025-03-26 11:58:35', NULL, NULL, 300, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, 'c9586cc5f2246017bc60d3c4677002e6'),
(1002, 'recuperacion de archivos', 'recuperacion de archivos, CONTRASEÑA Calderon74 PIN 4556', '2025-03-27 12:32:55', NULL, NULL, 301, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, 'c3acd55c56dd758473a11981ce7e301e'),
(1003, 'la pone a cargar todo el dia y no prende, piensa que quizas es la bateria ', 'la pone a cargar todo el dia y no prende, piensa que quizas es la bateria , compro la laptop y le comentaron que le cambiaron disco duro, quiere revisar si es correcto que se la cambiaron, no sabe si tiene contraseña por que no prende, se la dieron sin funcionar ', '2025-04-08 13:30:55', NULL, NULL, 302, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'f8075af2b618d34b1b3d172918f82b05'),
(1004, 'la pone a cargar todo el dia y no prende, piensa que quizas es la bateria ', 'la pone a cargar todo el dia y no prende, piensa que quizas es la bateria , compro la laptop y le comentaron que le cambiaron disco duro, quiere revisar si es correcto que se la cambiaron, no sabe si tiene contraseña por que no prende, se la dieron sin funcionar ', '2025-04-08 13:31:14', NULL, NULL, 302, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '3b1c891856d4634d8b2fb464114c2db6'),
(1005, 'instalar office y dejar antivirus corriendo y protecciones del fireware, archivo de excel desbloquear contraseña para poder abrirlo ', 'office 2019, tuvo problema con archivo de excel y descargo completamente el office, pero no tiene acceso como andministrador del equipo, desactivo antivirus y fireware, adicional quiere cotizar en cuanto sale la instalacion de inventor y autocad, YA PAGO LOS $350 DE DIAGNOSTICO ', '2025-04-11 12:05:16', NULL, NULL, 303, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, '5eba41fdf6139e7cb58ab17cde20e0f8'),
(1006, 'instalar office y dejar antivirus corriendo y protecciones del fireware, archivo de excel desbloquear contraseña para poder abrirlo ', 'office 2019, tuvo problema con archivo de excel y descargo completamente el office, pero no tiene acceso como andministrador del equipo, desactivo antivirus y fireware, adicional quiere cotizar en cuanto sale la instalacion de inventor y autocad, YA PAGO LOS $350 DE DIAGNOSTICO ', '2025-04-11 12:05:27', NULL, NULL, 303, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, 'b3c2971c413e6c06acc70ce829382656'),
(1007, 'No enfría ', '', '2025-04-13 10:45:51', '2025-04-13 16:41:00', NULL, 159, 363, NULL, 3, 1, 20, NULL, 1, 2, NULL, 0, 'd9377ffce6847dd68d8287227c6c6422'),
(1011, 'tiene fallo en el jak aux, reinicio de fabrica, mantrenimiento ', '', '2025-04-15 16:30:34', NULL, NULL, 304, NULL, 39, 1, 1, 1, NULL, 1, 1, NULL, 0, 'b57e280cf4f1281aee65b90f33aba3ae'),
(1012, 'BATERIA', 'CHEQUEO DE BATERIA', '2025-04-21 14:10:28', NULL, NULL, 305, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, 'bfe7bdf747571a1733af714d534456d5'),
(1013, 'BATERIA', '', '2025-04-21 14:13:19', NULL, NULL, 305, NULL, 31, 1, 3, 6, NULL, 1, 1, NULL, 0, 'a06de9a39b28a7ffbd00b5dbc57cd41b'),
(1014, 'al encender marca error de la pila interna y no entra a windows', '', '2025-04-23 10:07:21', NULL, NULL, 306, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, 'e8e9b92aa076fabcf65dd2d15f53dc0e'),
(1015, 'al encender marca error de la pila interna y no entra a windows', '', '2025-04-23 10:07:25', NULL, NULL, 306, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '1ca491a6d48b7d2e90fba91b2b0d176a'),
(1016, 'carcasa dañada ', 'carcasa dañada ', '2025-04-25 13:10:33', NULL, NULL, 307, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '5fd7aca1fdd0694a5aa6fefc6a89239e'),
(1017, 'carcasa dañada ', 'carcasa dañada ', '2025-04-25 13:11:49', NULL, NULL, 307, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '9dcd355f64102e502dac6db5c3b8e0d5'),
(1018, 'mantenimineto general, la pantalla se queda en negro al grabar o en algun audio', 'mantenimineto general, la pantalla se queda en negro al grabar o en algun audio', '2025-04-28 10:21:28', NULL, NULL, 309, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, 'bdf569df9d63043bd0fb169912e17131'),
(1019, 'AL PARECER TIENE VIRUS', '', '2025-05-05 14:23:02', NULL, NULL, 311, NULL, 39, 1, 2, 9, NULL, 1, 1, NULL, 0, '4c1e589c7903a129d4e32c32ad52ce47'),
(1020, 'AL PARECER TIENE VIRUS', '', '2025-05-05 14:23:02', NULL, NULL, 311, NULL, 39, 1, 2, 9, NULL, 1, 1, NULL, 0, '4c1e589c7903a129d4e32c32ad52ce47'),
(1021, 'AL PARECER TIENE VIRUS', '', '2025-05-05 14:23:03', NULL, NULL, 311, NULL, 39, 1, 2, 1, NULL, 1, 1, NULL, 0, '757dcee56c2df969818f67f9c847f5ed'),
(1022, 'instalacion de oficce ', 'instalar oficce ', '2025-05-07 13:11:48', NULL, NULL, 313, NULL, 39, 1, 2, 9, NULL, 1, 1, NULL, 0, '70777a9d8e87afbf683595d2206c95c9'),
(1023, 'instalacion de oficce ', 'instalar oficce ', '2025-05-07 13:12:17', NULL, NULL, 313, NULL, 39, 1, 2, 9, NULL, 1, 1, NULL, 0, '494be7fae13bffd9e3655679bcadd0df'),
(1024, 'instalacion de oficce ', 'instalar oficce ', '2025-05-07 13:17:35', NULL, NULL, 313, NULL, 39, 1, 2, 1, NULL, 1, 1, NULL, 0, '9f5d41bc65bb84a4ec715bfd0d12ef69'),
(1025, 'no enciende', '', '2025-05-07 15:52:16', NULL, NULL, 1, NULL, 10, 1, 1, 9, NULL, 1, 1, NULL, 0, '2e8241d3b19c3a3700cde261ba206fe5'),
(1026, 'Mi laptop está lenta ', 'Avisar al guardia', '2025-05-09 10:51:15', '2025-05-12 12:00:00', NULL, 159, 362, NULL, 3, 1, 20, NULL, 1, 2, NULL, 0, '638a3635dad8a8f5f2bd8e49086bb5f4'),
(1027, 'Problema en la pantalla lineas, por golpe en el celular ', 'cambio de pantalla ', '2025-05-13 10:11:40', NULL, NULL, 314, NULL, 10, 1, 1, 1, NULL, 1, 1, NULL, 0, 'e840fd22391e9bd6b1d9c90d6de1b151'),
(1028, 'Problema en la pantalla lineas, por golpe en el celular ', 'cambio de pantalla ', '2025-05-13 10:12:12', NULL, NULL, 314, NULL, 10, 1, 1, 1, NULL, 1, 1, NULL, 0, 'f5d1b009b193ff919d4443b19b656de4'),
(1029, 'no se puede ingresar a la computadora porque no aparece el perfil ', '', '2025-05-14 15:11:48', NULL, NULL, 315, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, '079cdf59ad05eb31882b3e412ffda217'),
(1030, 'no se puede ingresar a la computadora porque no aparece el perfil ', '', '2025-05-14 15:11:56', NULL, NULL, 315, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, '283752df2640f2584819768851845054'),
(1031, 'cambio de disco duro', '', '2025-05-14 15:37:18', NULL, NULL, 316, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'ebc159c2dec81ad470af89416182b366'),
(1032, 'La maquina esta lenta y se traba mucho ', 'checar sotware ', '2025-05-20 12:56:00', NULL, NULL, 319, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, 'f0f8689f43a47e3e4868d8823ce10d00'),
(1033, 'La maquina esta lenta y se traba mucho ', 'checar sotware ', '2025-05-20 12:56:00', NULL, NULL, 319, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, 'f0f8689f43a47e3e4868d8823ce10d00'),
(1034, 'La maquina esta lenta y se traba mucho ', 'checar sotware ', '2025-05-20 12:56:00', NULL, NULL, 319, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, 'f0f8689f43a47e3e4868d8823ce10d00'),
(1035, 'La maquina esta lenta y se traba mucho ', 'checar sotware ', '2025-05-20 12:56:00', NULL, NULL, 319, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, 'f0f8689f43a47e3e4868d8823ce10d00'),
(1036, 'La maquina esta lenta y se traba mucho ', 'checar sotware ', '2025-05-20 12:56:01', NULL, NULL, 319, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '8b182f220763c78ead92e258cd4e7942'),
(1037, 'Prende y se apaga sola \r\nya le cambiaron una ves la bateria \r\n', 'checar por que ya no prendi desde la ultima ves que se apgo ', '2025-05-22 16:20:13', NULL, NULL, 320, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '1a0d6c0c0c5a3c119253612486913aa1'),
(1038, 'Prende y se apaga sola \r\nya le cambiaron una ves la bateria \r\n', 'checar por que ya no prendi desde la ultima ves que se apgo ', '2025-05-22 16:20:19', NULL, NULL, 320, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, 'ccaa33965f8fc5ecf37210e756f454de'),
(1039, 'Ya la habia traido una ves, - su computadora era touch y dejo de funcionar despues de que se la repararon \r\n-volvio a fallar de la bateria \r\n-Se apaga ', 'checar por que se apaga, por que dejo de ser touch? \r\n', '2025-05-29 11:36:03', NULL, NULL, 306, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'd7e1dd0c84a821a12e24fb275e8fc46c'),
(1040, 'Ya la habia traido una ves, - su computadora era touch y dejo de funcionar despues de que se la repararon \r\n-volvio a fallar de la bateria \r\n-Se apaga ', 'checar por que se apaga, por que dejo de ser touch? \r\n', '2025-05-29 11:36:15', NULL, NULL, 306, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'fd11ba1c5c7009092ec7e525f4ee1fb4'),
(1041, 'no prende el equipo ', 'formatear ', '2025-05-30 14:41:50', NULL, NULL, 301, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '60227bba56998b49b37df3a7845e2d49'),
(1042, 'la pantalla se queda negra ', 'checar por que ya no se ve nada en la pantalla ', '2025-06-02 14:32:57', NULL, NULL, 322, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, '486201879baf51bf18691aa4730c3e8b'),
(1043, 'Reconfiguracion de correo ', 'Reconfigoracion de correo ', '2025-06-02 17:05:29', NULL, NULL, 252, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, '0b8d816664de0622130347ab03a9421d'),
(1044, 'Reconfiguracion de correo ', 'Reconfigoracion de correo ', '2025-06-02 17:05:54', NULL, NULL, 252, NULL, 10, 1, 2, 1, NULL, 1, 1, NULL, 0, 'd27b6de53431183795571bd577cb60c2'),
(1045, 'Equipo muy lento, el equipo es nuevo', '', '2025-06-12 12:47:23', NULL, NULL, 156, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, '9e850e393403bd77e427ddacd7206bef'),
(1046, 'Equipo muy lento, el equipo es nuevo', '', '2025-06-12 12:47:58', NULL, NULL, 156, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, '3fc07a579d3b36a10154615ae4522353'),
(1047, 'Equipo muy lento, el equipo es nuevo', '', '2025-06-12 12:48:27', NULL, NULL, 156, NULL, 10, 1, 2, 1, NULL, 1, 1, NULL, 0, '5d3b9b5fe04b15243768753dd18ccd3a'),
(1048, 'Equipo muy lento, ', 'el equipo es nuevo', '2025-06-12 12:48:27', NULL, NULL, 156, NULL, 10, 1, 2, 1, NULL, 1, 1, NULL, 0, '5d3b9b5fe04b15243768753dd18ccd3a'),
(1049, 'Equipo muy lento, el equipo es nuevo', '', '2025-06-12 12:48:32', NULL, NULL, 156, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, 'fb107f408a10f5ba38bfe4f19f56c426'),
(1050, 'Equipo muy lento, el equipo es nuevo', '', '2025-06-12 12:49:01', NULL, NULL, 156, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, '632915c1143e5885a16ccbf6a7365181'),
(1051, 'Equipo muy lento, el equipo es nuevo', '', '2025-06-12 12:49:31', NULL, NULL, 156, NULL, 10, 1, 2, 1, NULL, 1, 1, NULL, 0, '9cfdb040711f073a3f0d23c0f9b5ea7d'),
(1052, 'Instalar software', 'Instalar software', '2025-06-13 13:00:39', NULL, NULL, 156, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '2abf024025ae99764bf9d1a765f4fa30'),
(1053, 'Instalar software', 'Instalar software', '2025-06-13 13:00:54', NULL, NULL, 156, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '7a89910470fe9f47b5b895d2074f7b46'),
(1061, 'no carga, no prende, la pila se inflo', '', '2025-06-17 10:56:17', NULL, NULL, 326, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '47449aa5964280fafa26451d726b6a82'),
(1062, 'no carga, no prende, la pila se inflo', 'CHECAR', '2025-06-17 10:56:33', NULL, NULL, 326, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'be1b0033ddb4134ca2a98fd2b21be568'),
(1067, 'Diagnosticar', '', '2025-06-19 19:00:44', NULL, NULL, 180, NULL, 10, 1, 1, 1, NULL, 1, 1, NULL, 0, '967e48ce179e509be54a548a68f501f3'),
(1068, 'Diagnosticar', '', '2025-06-19 19:00:57', NULL, NULL, 180, NULL, 10, 1, 1, 1, NULL, 1, 1, NULL, 0, 'ada77e8b4055e2c7adf354f80c5932f4'),
(1071, 'Sele cambiara el ventilador ', 'cambio de ventilador  dejo anticipo de 600', '2025-06-24 15:24:41', NULL, NULL, 327, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '9113d76411fa9aea1b3c4c85cdae56d4'),
(1072, 'Sele cambiara el ventilador ', 'cambio de ventilador  dejo anticipo de 600', '2025-06-24 15:24:55', NULL, NULL, 327, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '4abed7bd39ce5efe98e23ca8b99a4a3d'),
(1073, 'Al momento de prender el equipo le manda un mensaje de fallo en el sistema ', '', '2025-07-02 16:45:24', NULL, NULL, 328, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, '8a3e2697f73eedbe25dc0f5052606d84'),
(1074, 'El centro de carga no funciona,ni el teclado ', 'El teclado casi no agarra', '2025-07-07 16:53:04', NULL, NULL, 329, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'a9983014e6df4b18a101f6de9ad26a9d'),
(1075, 'El centro de carga no funciona,ni el teclado ', 'El teclado casi no agarra', '2025-07-07 16:53:15', NULL, NULL, 329, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '76141ccf9d769db533adc7ee6e348000'),
(1084, 'La bateria no dura', 'Abre el equiupo  y ver los componentes', '2025-07-11 15:54:32', NULL, NULL, 330, NULL, 40, 1, 1, 1, NULL, 1, 1, NULL, 0, 'f7fefef17eca841e882c6ce100c8989a'),
(1085, 'La bateria no dura', 'Abre el equiupo  y ver los componentes', '2025-07-11 15:54:43', NULL, NULL, 330, NULL, 40, 1, 1, 1, NULL, 1, 1, NULL, 0, '806e865d2c6bd46ea184af962042fcbd'),
(1086, 'CHECAR ', 'checar ', '2025-07-14 11:00:18', NULL, NULL, 331, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, '38e6bbcdfe0ae832465a96a99c8995e7'),
(1087, 'Se mojo', '', '2025-07-14 17:28:49', NULL, NULL, 286, NULL, 40, 1, 3, 1, NULL, 1, 1, NULL, 0, '0ac83d91661a9fa1c137833f8b55f94e'),
(1088, 'Intalacion ', 'Instalacion ', '2025-07-22 11:13:36', NULL, NULL, 332, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, 'b789225c16bea3e2c7b6f5e42dde11e1'),
(1089, 'NO ARRANCA EL SISTEMA OPERATIVO', 'Realizar diagnostico', '2025-07-24 12:45:19', NULL, NULL, 286, NULL, 40, 1, 3, 1, NULL, 1, 1, NULL, 0, '3c2fea0fbb22050f215597f30857d058'),
(1090, 'NO ARRANCA EL SISTEMA OPERATIVO', 'Realizar diagnostico', '2025-07-24 12:45:22', NULL, NULL, 286, NULL, 40, 1, 3, 1, NULL, 1, 1, NULL, 0, 'f14414d638c9b2b310272e3e893e960e'),
(1091, 'No agarra red ', '', '2025-07-28 13:02:02', NULL, NULL, 334, NULL, 40, 1, 3, 1, NULL, 1, 1, NULL, 0, '8e758656c1a2de776081797db970ad70'),
(1092, 'No agarra red ', '', '2025-07-28 13:02:04', NULL, NULL, 334, NULL, 40, 1, 3, 1, NULL, 1, 1, NULL, 0, 'a8666e52883fa6d7cc137fdf5bc1486a'),
(1093, 'reducir el calentamiento ', 'mantenimiento ', '2025-07-29 11:53:01', NULL, NULL, 335, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, 'ad9884b05c603ef4dd33f4baff9db674'),
(1094, 'reducir el calentamiento ', 'mantenimiento ', '2025-07-29 11:53:13', NULL, NULL, 335, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '7be6a253286938caf8fe2ef087d67cd9'),
(1095, 'Agregar mas memoria', '', '2025-07-29 17:19:46', NULL, NULL, 326, NULL, 40, 1, 1, 1, NULL, 1, 1, NULL, 0, '0e210dd51cace17927bdc5fdd2b9c759'),
(1096, 'Agregar mas memoria', '', '2025-07-29 17:19:51', NULL, NULL, 326, NULL, 40, 1, 1, 1, NULL, 1, 1, NULL, 0, 'b5f4aa56954bbca30879cab190126e43'),
(1097, 'Agregar memoria', '', '2025-07-29 17:21:34', NULL, NULL, 326, NULL, 40, 1, 3, 1, NULL, 1, 1, NULL, 0, '237efd1f64c4c7b4f1285266834b525f'),
(1105, 'por favor checa las caracteristicas correspondientes del dispositivo e investiga la psibilidad de actualizarla ', 'por favor checa las caracteristicas correspondientes del dispositivo e investiga la psibilidad de actualizarla', '2025-07-30 13:39:20', NULL, NULL, 336, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, '6fa6f9b14161b20e9a4e15fc151618ec'),
(1106, 'por favor checa las caracteristicas correspondientes del dispositivo e investiga la psibilidad de actualizarla ', 'por favor checa las caracteristicas correspondientes del dispositivo e investiga la psibilidad de actualizarla', '2025-07-30 13:40:25', NULL, NULL, 336, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, 'a55de488a144e7efcc052127fb56144d'),
(1107, 'Memoria ram ', 'no detecta la memoria ram ', '2025-08-04 16:09:40', NULL, NULL, 337, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '1c3f619ce805e3f7c465a5c2de3d3453'),
(1108, 'la bateria deja de funcionar si no esta conectada se apaga ', 'Chequeo general y de bateria ', '2025-08-05 11:30:51', NULL, NULL, 338, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '7caf34b06ae184a269a0a2a72052847a'),
(1109, 'la bateria deja de funcionar si no esta conectada se apaga ', 'Chequeo general y de bateria ', '2025-08-05 11:30:52', NULL, NULL, 338, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '07440e62476d535fc4bf76c9b7abbe76');
INSERT INTO `ordenes` (`id_orden`, `descripcion`, `indicaciones`, `fecha_inicio`, `fecha_cita`, `fecha_fin`, `id_cliente`, `id_direccion`, `id_empleado`, `id_sucursal`, `id_tipo_orden`, `id_estatus_seguimiento`, `major_ayuda`, `estatus`, `tipo_pedido`, `id_garantia`, `factura`, `tokenOrden`) VALUES
(1110, 'cambio de cajon ', 'Cambio de cajon ', '2025-08-06 09:10:01', NULL, NULL, 299, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'ca6c69d4f9cc55b05822b3a63ebb3bee'),
(1111, 'cambio de cajon ', 'Cambio de cajon ', '2025-08-06 09:10:18', NULL, NULL, 299, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'd6f67c7f214bb7da5b8957cd6c6d3272'),
(1112, 'cambio de cajon ', 'Cambio de cajon ', '2025-08-06 09:10:18', NULL, NULL, 299, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'd6f67c7f214bb7da5b8957cd6c6d3272'),
(1113, 'ampliación de ram y/o disco duro', 'ampliación de ram y/o disco duro', '2025-08-07 13:03:40', NULL, NULL, 326, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, 'cd6cb05bb293784208b9f49ea910d77b'),
(1114, 'ampliación de ram y/o disco duro', 'ampliación de ram y/o disco duro', '2025-08-07 13:03:43', NULL, NULL, 326, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, '99adf9806bb74cd4774710ac7e4ea4c6'),
(1115, 'ampliación de ram y/o disco duro', 'ampliación de ram y/o disco duro', '2025-08-07 13:03:44', NULL, NULL, 326, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, 'de9a661637700134509cf3defb102973'),
(1116, 'ampliación de ram y/o disco duro', 'ampliación de ram y/o disco duro', '2025-08-07 13:08:25', NULL, NULL, 326, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '7177fd593f186b74c8ba2a7af5e06abc'),
(1117, 'Actualización de SSD', 'Actualización de SSD', '2025-08-08 13:23:12', NULL, NULL, 340, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '884c4e368a1750fc205353721bd627e3'),
(1118, 'Actualización de SSD', 'Actualización de SSD', '2025-08-08 13:23:22', NULL, NULL, 340, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '5956980a8c21ab4ca887d93323aeee59'),
(1119, 'Actualización de SSD', 'Actualización de SSD', '2025-08-08 13:23:22', NULL, NULL, 340, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '5956980a8c21ab4ca887d93323aeee59'),
(1120, 'chequeo del disco duro ', 'cheque del disco duro ', '2025-08-13 09:50:44', NULL, NULL, 48, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '5627c9cae269b3d26084ec97027b6d71'),
(1121, 'chequeo del disco duro ', 'cheque del disco duro ', '2025-08-13 09:50:46', NULL, NULL, 48, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '551b015090d5a18bebf946e49f8defa7'),
(1122, 'chequeo del disco duro ', 'cheque del disco duro ', '2025-08-13 09:50:47', NULL, NULL, 48, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'eed5935f87ef032314bf3444fb0945dc'),
(1123, 'Actualizacion de disco a estado solido ', 'Actualizacion de disco a estado solido ', '2025-08-13 10:46:08', NULL, NULL, 340, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '80401b38321faa2757dd92673ba45a2f'),
(1124, 'Actualizacion de disco a estado solido ', 'Actualizacion de disco a estado solido ', '2025-08-13 10:46:09', NULL, NULL, 340, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '3e5a7a50dd76344471d62077c13e53ff'),
(1125, 'Revisión de arranque y/o cambio de gabinete (2 equipos)', 'Revisión de arranque y/o cambio de gabinete (2 equipos) ', '2025-08-15 11:08:40', NULL, NULL, 299, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '3045ed46032902ad7453a39bf4a6a7af'),
(1126, 'Revisión de arranque y/o cambio de gabinete (2 equipos)', 'Revisión de arranque y/o cambio de gabinete (2 equipos) ', '2025-08-15 11:08:40', NULL, NULL, 299, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '3045ed46032902ad7453a39bf4a6a7af'),
(1127, 'Revisión de arranque y/o cambio de gabinete (2 equipos)', 'Revisión de arranque y/o cambio de gabinete (2 equipos) ', '2025-08-15 11:08:41', NULL, NULL, 299, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'e8aa9e7f45ff61bed4f9f30d3491924f'),
(1128, 'Revisión de arranque y/o cambio de gabinete (2 equipos)', 'Revisión de arranque y/o cambio de gabinete (2 equipos) ', '2025-08-15 11:08:41', NULL, NULL, 299, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'e8aa9e7f45ff61bed4f9f30d3491924f'),
(1129, 'El equipo presenta una pantalla azul o negra con codigos ', 'revisar sistema operativo ', '2025-08-19 16:03:47', NULL, NULL, 341, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '1678412f5f8752d5fa73a271800cbc8f'),
(1130, 'El equipo presenta una pantalla azul o negra con codigos ', 'revisar sistema operativo ', '2025-08-19 16:03:47', NULL, NULL, 341, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '1678412f5f8752d5fa73a271800cbc8f'),
(1131, 'El equipo presenta una pantalla azul o negra con codigos ', 'revisar sistema operativo ', '2025-08-19 16:03:48', NULL, NULL, 341, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, 'd5567bd44be4e372b2c6e454e0de389f'),
(1132, 'El equipo presenta una pantalla azul o negra con codigos ', 'revisar sistema operativo ', '2025-08-19 16:03:48', NULL, NULL, 341, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, 'd5567bd44be4e372b2c6e454e0de389f'),
(1133, 'Base de carcasa rota', 'Reemplazo de carcasa', '2025-08-20 13:36:00', NULL, NULL, 342, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '45ca87f18667ff453fdbd8eeded256c0'),
(1134, 'Base de carcasa rota', 'Reemplazo de carcasa', '2025-08-20 13:36:11', NULL, NULL, 342, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '80085d8dc61e6ea34176e0c88fc3f118'),
(1135, 'Carcasa dañada,', 'revisar carcasa', '2025-08-20 13:39:24', NULL, NULL, 342, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '6ccd1bec9b7a81a98b3beb936abe7429'),
(1136, 'top case keyboard roto de la base de bisagras\r\n', 'Remmplazo de Top Case, cotizar la refaccion', '2025-08-20 13:43:28', NULL, NULL, 342, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '41d0c2e6cd936ce2d979e98c1599b1ea'),
(1137, 'El conector de la bateria se levanto y al parecer esta desoldado ', 'checar el conector de la bateria ', '2025-09-01 16:17:51', NULL, NULL, 343, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, '1a1ff17d2e395f3a51f64512c9815c0d'),
(1138, 'El conector de la bateria se levanto y al parecer esta desoldado ', 'checar el conector de la bateria ', '2025-09-01 16:17:51', NULL, NULL, 343, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, '1a1ff17d2e395f3a51f64512c9815c0d'),
(1139, 'El conector de bateria esta desoldado ', 'Revisar el conector de bateria ', '2025-09-01 16:24:35', NULL, NULL, 343, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, 'c2bc63865ed3ae7874cfef49f911b78a'),
(1140, 'El conector de bateria esta desoldado ', 'Revisar el conector de bateria (OCUPA FACTURA EL CLIENTE)', '2025-09-01 16:24:43', NULL, NULL, 343, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, '37567f1cde77413e21d25eb9750a483d'),
(1141, 'Se derramo cafe en su laptop, no ha fallado hasta el moemnto pero necesita que la revisen ', 'revisar que el sistema de la computadora funcione correctamente, asi como el teclado, etc', '2025-09-01 16:40:24', NULL, NULL, 344, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, 'd3b48bec9614f0e4903c5e2f17519cbf'),
(1142, 'Se derramo cafe en su laptop, no ha fallado hasta el moemnto pero necesita que la revisen ', 'revisar que el sistema de la computadora funcione correctamente, asi como el teclado, etc', '2025-09-01 16:40:27', NULL, NULL, 344, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, '7e0e9e310512f512408a2c4154ee8d4c'),
(1143, 'le cayo cafe hace un periodo de tres meses y dejo de prender ', 'checar el centro de carga y cargador y diagnosticar el equipo ', '2025-09-04 10:36:26', NULL, NULL, 345, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '0b58ad50e28e1cf1ae1bb7e022aeebf5'),
(1144, 'le cayo cafe hace un periodo de tres meses y dejo de prender ', 'checar el centro de carga y cargador y diagnosticar el equipo ', '2025-09-04 10:36:26', NULL, NULL, 345, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '0b58ad50e28e1cf1ae1bb7e022aeebf5'),
(1145, 'Display se corrio la tinta', 'Reemplazo de display', '2025-09-11 17:43:15', NULL, NULL, 346, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '6d7929a9d82982c08400cf81ffad122d'),
(1146, 'laptop esta rota y no prende \r\nimpresora marca error', 'laptop esta rota y no prende \r\nImpresora marca error', '2025-09-12 09:41:50', NULL, NULL, 286, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, '6ebea072cccd35d4f23d379a83ac752d'),
(1147, 'laptop esta rota y no prende \r\nimpresora marca error', 'laptop esta rota y no prende \r\nImpresora marca error', '2025-09-12 09:41:58', NULL, NULL, 286, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '1315d28ea1650d7416e49d336a3dc206'),
(1148, 'laptop esta rota y no prende \r\nimpresora marca error', 'laptop esta rota y no prende \r\nImpresora marca error', '2025-09-12 09:41:58', NULL, NULL, 286, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '1315d28ea1650d7416e49d336a3dc206'),
(1149, 'No agarra el wi-fi', 'No agarra el wi-fi', '2025-09-23 12:54:23', NULL, NULL, 347, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, 'cd7e716521da0c7b074d669de5027ad4'),
(1150, 'No agarra el wi-fi', 'No agarra el wi-fi', '2025-09-23 12:54:23', NULL, NULL, 347, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, 'cd7e716521da0c7b074d669de5027ad4'),
(1151, 'Disco con poco espacio, reemplazar', 'Actualizacion de disco a nvme de 1tb, clonacion de sistema y informacion', '2025-09-27 08:52:16', NULL, NULL, 348, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'fbbf3614670516508c667db2fbb495c5'),
(1152, 'Disco con poco espacio, reemplazar', 'Actualizacion de disco a nvme de 1tb, clonacion de sistema y informacion', '2025-09-27 08:52:52', NULL, NULL, 348, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '476b1f2ff770594ffdc5f6c55f5f8ae2'),
(1153, 'El equipo batalla en ocasiones para encender, se reinicia posteriormente y ya no arranca el OS', 'no tiene tapa de la memoria', '2025-09-30 19:03:15', NULL, NULL, 349, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, '2c1c805ea7082668dd04cf0d8290409b'),
(1154, 'El equipo batalla en ocasiones para encender, se reinicia posteriormente y ya no arranca el OS', 'no tiene tapa de la memoria', '2025-09-30 19:03:30', NULL, NULL, 349, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, '8fdf16036f037dd2a92ef3b84d0a103c'),
(1155, 'Chequeo general ', 'Chequeo general ', '2025-10-01 12:32:24', NULL, NULL, 340, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '88cf782abc5415f5ca1ad9a8e7710ad5'),
(1156, 'Posible malware e intrusión en equipos', 'Confirmar que no existan virus en los equipos', '2025-10-01 14:46:31', NULL, NULL, 297, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, '5dc773b5439fb0a5733ee73ea1e882e3'),
(1157, 'Posible malware e intrusión en equipos', 'Confirmar que no existan virus en los equipos', '2025-10-01 14:46:40', NULL, NULL, 297, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, 'f1ba27fb85559e1e56b4a2f1935a66ab'),
(1158, 'Posible malware', 'confirmar no haya intrusos o virus', '2025-10-01 14:49:52', NULL, NULL, 297, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, '78267629fedd95d33e63aecf0873e2d6'),
(1159, 'No encienda', 'Revisar teclado, ahi viene boton de encendido', '2025-10-04 09:56:49', NULL, NULL, 350, NULL, 31, 1, 1, 8, NULL, 1, 1, NULL, 0, '12346a30ece8c5c7d56f0fc48ecbf4fa'),
(1160, 'Se mojo el teclado', 'Limpiar resudios y cambiar teclado', '2025-10-04 13:48:22', NULL, NULL, 326, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '342fe90e03bc9e41cdd7deed1fadaadb'),
(1161, 'Detectar VIRUS ', 'Detectar VIRUS ', '2025-10-10 09:23:58', NULL, NULL, 351, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '67ff8c07b6722bfaf54e2363c1e10a6a'),
(1162, 'Detectar VIRUS ', 'Detectar VIRUS ', '2025-10-10 09:23:59', NULL, NULL, 351, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '063f47b666aec2925cf5cb02215e5769'),
(1163, 'Detectar VIRUS ', 'Detectar VIRUS ', '2025-10-10 09:23:59', NULL, NULL, 351, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '063f47b666aec2925cf5cb02215e5769'),
(1164, 'El equipo no enciende ', 'Checar por que no enciende ', '2025-10-17 09:19:39', NULL, NULL, 352, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, 'f126b8a736ec84c63a99c094ee56e1b1'),
(1165, 'El equipo no enciende ', 'Checar por que no enciende ', '2025-10-17 09:19:39', NULL, NULL, 352, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, 'f126b8a736ec84c63a99c094ee56e1b1'),
(1166, 'Al conectar a interned despues de un tiempo se desconecta, comenta que hace un año aproximadamente se le derramo liquido ', '', '2025-10-17 15:25:43', NULL, NULL, 353, NULL, 39, 1, 3, 1, NULL, 1, 1, NULL, 0, 'cb00fd51e92fcfd79b016b6275f22d0d'),
(1167, 'Al conectar a interned despues de un tiempo se desconecta, comenta que hace un año aproximadamente se le derramo liquido ', '', '2025-10-17 15:25:49', NULL, NULL, 353, NULL, 39, 1, 3, 1, NULL, 1, 1, NULL, 0, '9c1ca061802087cabd6c7140ce51d6e6'),
(1168, 'estan fallando teclas del teclado ', 'reinstalar el sistema y chequeo del teclado ', '2025-10-20 15:16:51', NULL, NULL, 354, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, '99d500235c1b5d35f2e11cb16064f940'),
(1169, 'estan fallando teclas del teclado ', 'reinstalar el sistema y chequeo del teclado ', '2025-10-20 15:17:03', NULL, NULL, 354, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, '398a9ae3e42f353129771f59df6d8f13'),
(1170, 'estan fallando teclas del teclado ', 'reinstalar el sistema y chequeo del teclado ', '2025-10-20 15:17:04', NULL, NULL, 354, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, 'f216cd13e22cef23063dd74807781cb7'),
(1171, 'Optimizacion de sistema ', 'Optimizacion de sistema ', '2025-10-21 09:27:06', NULL, NULL, 355, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, '8a729cb31c52e8dc858e72f119b81487'),
(1172, 'Optimizacion de sistema ', 'Optimizacion de sistema ', '2025-10-21 09:27:06', NULL, NULL, 355, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, '8a729cb31c52e8dc858e72f119b81487'),
(1173, 'Optimizacion de sistema ', 'Optimizacion de sistema ', '2025-10-21 09:27:07', NULL, NULL, 355, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, '1d9725034a0bb3299668533aab1ea02f'),
(1177, 'servicio de limpieza, ', 'servicio de limpieza, ', '2025-10-24 13:29:33', NULL, NULL, 356, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '264e4af47699575305e5899efc9566b2'),
(1178, 'servicio de limpieza, ', 'servicio de limpieza, ', '2025-10-24 13:29:33', NULL, NULL, 356, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '264e4af47699575305e5899efc9566b2'),
(1179, 'Colocar memoria ', 'Colocar memoria ', '2025-10-24 13:35:57', NULL, NULL, 326, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, '6ddd7f4c71f08c02707df1b54050919a'),
(1180, 'Colocar memoria ', 'Colocar memoria ', '2025-10-24 13:35:57', NULL, NULL, 326, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, '6ddd7f4c71f08c02707df1b54050919a'),
(1181, 'Se desconecta del internet ', '', '2025-10-28 10:32:54', NULL, NULL, 357, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, '4cfa295671c7b74e1754de2eb4a5bff8'),
(1182, 'Se desconecta del internet ', '', '2025-10-28 10:32:55', NULL, NULL, 357, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, 'e32c3afdec3181b6e0a43aa4f2382af4'),
(1183, 'Instrucciones por whatsapp ', 'Instrucciones por whatsapp ', '2025-11-06 09:33:47', NULL, NULL, 351, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'f0c06b18623f851484493354250955df'),
(1184, 'instrucciones por whatsapp', 'instrucciones por whatsapp', '2025-11-06 09:35:07', NULL, NULL, 351, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, 'd864b1aefc79cebf5fcb21cfcd96b5e1'),
(1185, 'Restauracion total ', 'Restauracion total ', '2025-11-06 11:02:35', NULL, NULL, 347, NULL, 10, 1, 2, 1, NULL, 1, 1, NULL, 0, '6c89379943ba31efdb73b9134ccc573a'),
(1186, 'Respaldo de archivos, dejar limpio equipo sin datos ni programas anteriores ', 'Actualizar usuarios y realizar backup', '2025-11-15 17:22:31', NULL, NULL, 358, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '4f620154352a007212c10a469fa4fab8'),
(1187, 'Respaldo de archivos, dejar limpio equipo sin datos ni programas anteriores ', 'Actualizar usuarios y realizar backup', '2025-11-15 17:22:31', NULL, NULL, 358, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '4f620154352a007212c10a469fa4fab8'),
(1188, 'Restaurar sistema y respaldo de información, laptop se pasma después de unos minutos ', 'Revisar porque se pasma, instalación de portamos ', '2025-11-15 17:29:59', NULL, NULL, 358, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '4c3188495ad7f4476b6f79fabfefeffc'),
(1189, 'Restaurar sistema y respaldo de información, laptop se pasma después de unos minutos ', 'Revisar porque se pasma, instalación de portamos ', '2025-11-15 17:30:00', NULL, NULL, 358, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'a922251f2f6ba7653d350d2d08d453b9'),
(1190, 'Instalacion de office ', '', '2025-11-17 14:30:36', NULL, NULL, 359, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, 'f850807091e8c54c033589a4b7b05397'),
(1191, 'Instalacion de office', '', '2025-11-17 14:32:08', NULL, NULL, 359, NULL, 31, 1, 3, 1, NULL, 1, 1, NULL, 0, '377233e1a097f01903f0f5b2b95c4fc5'),
(1195, 'Se congela la imagen. perdio luminosidad y se pasma', 'Revisar display y disco duro', '2025-11-26 12:25:51', NULL, NULL, 360, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '69fac19a44d0c250cd90119e829e10da'),
(1196, 'Ya no hay espacio en disco duro', 'No borrar el disco hasta no identificar mis documentos', '2025-12-08 15:30:59', NULL, NULL, 361, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, '5222e69b6555f550092194e77b669fb4'),
(1197, 'Instalacion de office ', 'Instalacion de office ', '2025-12-11 12:04:24', NULL, NULL, 351, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, '164d7380c1255fdbd59610da8e7067cf'),
(1198, 'Instalacion de office ', 'Instalacion de office ', '2025-12-11 12:05:41', NULL, NULL, 351, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, 'e8368b1276cfaf9207bcef79298a3e84'),
(1199, 'chequeo de ventilador por que se calienta el equipo ', 'chequeo de ventilador por que se calienta el equipo ', '2025-12-11 12:28:17', NULL, NULL, 363, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, '7c035d7fefa583a4e9fd38620b88f0f2'),
(1200, 'No prende loa computadora', '', '2025-12-12 11:16:26', NULL, NULL, 364, NULL, NULL, 1, 3, 1, NULL, 1, 1, NULL, 0, 'e4101c79fad7b22e137e59e20d70bcd7'),
(1201, 'No prende loa computadora', '', '2025-12-12 11:16:46', NULL, NULL, 364, NULL, 10, 1, 3, 1, NULL, 1, 1, NULL, 0, 'ae54b9a566854a63138617cc5fa3e74c'),
(1202, 'Instalar windows ', 'Instalar windows ', '2026-01-05 11:57:54', NULL, NULL, 366, NULL, 40, 1, 2, 1, NULL, 1, 1, NULL, 0, 'bbf61b4aa55d7398ae2b4e09d77e7eb5'),
(1203, 'Derramo jugo en el equipo ', 'Revision del aquipo ', '2026-01-08 10:14:10', NULL, NULL, 48, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, '96cf3637bc9d17f1a75caa6374935346'),
(1204, 'Derramo jugo en el equipo ', 'Revision del aquipo ', '2026-01-08 10:14:12', NULL, NULL, 48, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, '606c72d55c76797a0df483f5cbd77599'),
(1205, 'Bateria no sirve', 'Abrela y revisa la bateria su modelo', '2026-01-08 13:56:41', NULL, NULL, 367, NULL, 40, 1, 1, 1, NULL, 1, 1, NULL, 0, 'b464e2c2362c088bbf07eecde9ced5de'),
(1206, 'Formato \r\nRespaldo\r\noficce \r\nFallas en el teclado ', 'Formato \r\nRespaldo\r\noficce \r\nFallas en el teclado ', '2026-01-09 12:28:42', NULL, NULL, 321, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, 'fa96fdc1f530ed3321fc0dddff67291b'),
(1207, 'Formato \r\nRespaldo\r\noficce \r\nFallas en el teclado ', 'Formato \r\nRespaldo\r\noficce \r\nFallas en el teclado ', '2026-01-09 12:28:44', NULL, NULL, 321, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, '46bc6072c6952cf380efd8498a1b34fe'),
(1208, 'El equipo esta lento ', 'Formatear ', '2026-01-09 13:15:19', NULL, NULL, 368, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, 'afdc39122abee76e9702a06a7bd4b845'),
(1209, 'No enciende es la tarjeta madre ', 'Revisala', '2026-01-23 11:50:15', NULL, NULL, 165, NULL, 40, 1, 1, 1, NULL, 1, 1, NULL, 0, 'fa7d6ff01e2e46f88b710e973373a4f9'),
(1210, 'No enciende es la tarjeta madre ', 'Revisala', '2026-01-23 11:50:25', NULL, NULL, 165, NULL, 40, 1, 1, 1, NULL, 1, 1, NULL, 0, '02f133c247977f9397d3f287f28a06c7'),
(1211, 'Instalacion de windows ', 'Instalacion de windows ', '2026-02-03 09:59:31', NULL, NULL, 370, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '5c7018307233066673fe38b4a78f1337'),
(1212, 'Está muy lenta y se traba.', '-Limpieza general.\r\n-Actualizaciones necesarias.', '2026-02-10 17:37:41', NULL, NULL, 156, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '76158fef8cc0643a035c90c37635301e'),
(1213, 'Está muy lenta y se traba.', '-Limpieza general.\r\n-Actualizaciones necesarias.', '2026-02-10 17:37:43', NULL, NULL, 156, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '18ca2ceb8a3f63d0e9f09bd10e36decb'),
(1214, 'CPU no enciende y no recuerdan la contraseña para ingresar a la computradora ', '', '2026-02-11 17:11:45', NULL, NULL, 371, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, 'a52f8749cd7b1f6877b7ba1fd3cbfea5'),
(1215, 'CPU no enciende y no recuerdan la contraseña para ingresar a la computradora ', '', '2026-02-11 17:11:52', NULL, NULL, 371, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '6215617a26363a1255243756bf347963'),
(1216, 'La batería ya no funciona correctamente', 'Se sugiere confirmar al cambio', '2026-02-13 11:46:15', NULL, NULL, 372, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '704d52c34578c4172f26816aa10a65a2'),
(1217, 'La batería ya no funciona correctamente', 'Se sugiere confirmar al cambio', '2026-02-13 11:46:29', NULL, NULL, 372, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '0cf96387a540f41bb89a7f6f19a771b3'),
(1218, 'Se pago el equipo, al principio solo funcionaba el teclado y la pantalla no daba respuesta ', 'Diagnostico', '2026-02-18 14:12:47', NULL, NULL, 373, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, '01bce805b05cbd5163fc8ebe06af040a'),
(1219, 'Solo funciona cuando esta conectada con el cargador, en cuanto la desconecta solo dura segundos prendida ', 'Diagnostico ', '2026-02-25 12:20:23', NULL, NULL, 374, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, 'ded2f2d9a1da97a88a3955f78307ed89'),
(1220, 'Solo funciona cuando esta conectada con el cargador, en cuanto la desconecta solo dura segundos prendida ', 'Diagnostico ', '2026-02-25 12:20:25', NULL, NULL, 374, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, '21fca2da65e2a4e6888cf482d2c433f1'),
(1221, 'No enciende, la semana pasada estuvo en programas de alta demanda similar a Revit', 'le cambió el disco duro el año pasado, por estado solido', '2026-03-04 19:34:56', NULL, NULL, 316, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, '611f8ec366f2e116408ee5692aef4e15'),
(1222, 'No enciende, la semana pasada estuvo en programas de alta demanda similar a Revit', 'le cambió el disco duro el año pasado, por estado solido', '2026-03-04 19:35:04', NULL, NULL, 316, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, '76fbfb097e43044430e50d9deeee8cd1'),
(1223, 'Esta lenta ', 'Diagnostico y que no le quiten el office ', '2026-03-09 10:55:36', NULL, NULL, 375, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, 'db5622e2d049d3c28c256ce85f9733e7'),
(1224, 'Esta lenta ', 'Diagnostico y que no le quiten el office ', '2026-03-09 10:55:39', NULL, NULL, 375, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, 'dc19ad430f9e18779a71bee76e2b702f'),
(1225, 'Memoria dañada.', 'Desarmar la memoria', '2026-03-11 18:09:22', NULL, NULL, 376, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '7fa34fd17a45dac5728895d7f40bf4fc'),
(1226, 'No enciende la computadora. Se dio cuenta que no cargo. Revisar puerto de carga', 'Revisa, destapa y ve si puede tener algo que interrumpa su carga', '2026-03-18 10:21:32', NULL, NULL, 377, NULL, 40, 1, 1, 1, NULL, 1, 1, NULL, 0, 'dad1d09c67ad643f565d8a696e9300e4'),
(1227, 'Se calienta cuando esta cargando y ya no prendio \r\nCosto del servicio de remplazo de la tarjeta madre: $1,200', 'Diagnostico ', '2026-03-24 13:43:19', NULL, NULL, 378, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, '354fbcd85614ecaedcc04fa84b0bd183'),
(1228, 'Ya explicado en whatsapp', 'Ya explicado en whatsapp', '2026-03-27 17:13:31', NULL, NULL, 379, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, 'caa9ff153e58e78e1c64223c5a7153d1'),
(1229, 'Ya explicado en whatsapp', 'Ya explicado en whatsapp', '2026-03-27 17:13:38', NULL, NULL, 379, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, 'ac69fe4fa610996a446ed558c2e00916'),
(1230, 'Explicado por whatsapp', 'Explicado por whatsapp', '2026-03-27 17:17:54', NULL, NULL, 379, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'c188bde204a279663f7a63b2014025f5'),
(1231, 'La bateria ya no sirve', 'Destapa y busca la bateria que se adapte para cambiarla', '2026-04-06 15:57:45', NULL, NULL, 380, NULL, 40, 1, 1, 1, NULL, 1, 1, NULL, 0, '79466cc91aed7ddaadf718c278427888'),
(1232, 'La bateria ya no sirve', 'Destapa y busca la bateria que se adapte para cambiarla', '2026-04-06 15:57:51', NULL, NULL, 380, NULL, 40, 1, 1, 1, NULL, 1, 1, NULL, 0, '71fc069e9edbfd07b6c121bef03ab125'),
(1233, 'La impresora ya no recibe los datos para imprimir no responde ', 'La impresora ya no recibe los datos para imprimir no responde ', '2026-04-14 12:30:31', NULL, NULL, 104, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, '45adf507024f27faecc4aabc7fc00221'),
(1234, 'La computadora se apaga si no esta conectada al cargador ', 'La computadora se apaga si no esta conectada al cargador ', '2026-04-15 12:21:11', NULL, NULL, 277, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '786f8debe8a7e99f10deaae19e3b4a8a'),
(1235, 'Falla desbloqueo de lap con respaldo', 'Falla desbloqueo de lap con respaldo', '2026-04-15 13:47:25', NULL, NULL, 184, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, '376a445fa2e49d2afd80b7441768f6cb'),
(1236, 'Falla desbloqueo de lap con respaldo', 'Falla desbloqueo de lap con respaldo', '2026-04-15 13:47:27', NULL, NULL, 184, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, '4d51b98c4a6d499f9293b8f9dcd02f0e'),
(1237, 'El equipo arroja pantallas azules y no sigue trabajando y no se mantiene con carga ', 'El equipo arroja pantallas azules y no sigue trabajando y no se mantiene con carga ', '2026-04-15 14:36:42', NULL, NULL, 381, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, 'ed59a990b6b9579af4b6e7158c34fe04'),
(1238, 'Derramo licuado en el equipo', 'Revision del equipo ', '2026-04-21 12:58:20', NULL, NULL, 382, NULL, NULL, 1, 2, 1, NULL, 1, 1, NULL, 0, '1ddd75841d44c036d00f99f88b620b1d'),
(1239, 'La computadora es lenta y lo recibe los datos la impresora ', 'La computadora es lenta y lo recibe los datos la impresora ', '2026-04-24 10:33:16', NULL, NULL, 104, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '25146420a56dd06d306ee49db3aec0f8'),
(1240, 'La computadora dejo de encender, solo prende el foco de la bateria pero la pantalla esta en negro', 'La computadora dejo de encender, solo prende el foco de la bateria pero la pantalla esta en negro', '2026-04-24 14:11:39', NULL, NULL, 383, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '445cde6c82a73e31275c1d107144cb9a'),
(1241, 'La computadora dejo de encender, solo prende el foco de la bateria pero la pantalla esta en negro', 'La computadora dejo de encender, solo prende el foco de la bateria pero la pantalla esta en negro', '2026-04-24 14:11:41', NULL, NULL, 383, NULL, 31, 1, 2, 1, NULL, 1, 1, NULL, 0, '0da39d22120cc1fd77b3836019dbfb70'),
(1242, 'La computadora dejo de encender, solo prende el foco de la bateria pero la pantalla esta en negro', 'La computadora dejo de encender, solo prende el foco de la bateria pero la pantalla esta en negro', '2026-04-24 14:16:14', NULL, NULL, 383, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '58f8239a6a7613807f5518cd301b6e87'),
(1243, 'Reemplazar carcasa top cover y bisagras\r\nPagado tranferencia $1,700', 'Pagado tranferencia $1,700', '2026-04-25 13:43:48', NULL, NULL, 384, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '07eddd45ed33e80314608289e89cf48a'),
(1244, 'Derramo cafe en el equipo ', 'Limpieza y revicion ', '2026-05-14 12:36:20', NULL, NULL, 385, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'a4541b27bd115a67f0db0f0c3c259618'),
(1245, 'Derramo cafe en el equipo ', 'Limpieza y revicion ', '2026-05-14 12:36:22', NULL, NULL, 385, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'dca3ca7c60164af645fb2a747a888da6'),
(1246, 'El teclado no funciona ', 'Diagnostico', '2026-05-14 14:12:21', NULL, NULL, 386, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'cd4f13f407870bbcc84bd3e5f5624458'),
(1247, 'Recibio un golpe y no volvio a prender ', 'Recibio un golpe y no volvio a prender ', '2026-05-14 14:14:19', NULL, NULL, 386, NULL, 41, 1, 1, 1, NULL, 1, 1, NULL, 0, 'f4f0d0782ed2c3055ff60ab5f2502761'),
(1248, 'Restablecer contraseña de bitlocker', 'Restablecer contraseña de bitlocker', '2026-05-22 12:49:17', NULL, NULL, 184, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, 'd04dd743121aef54a2e23f01b08efd22'),
(1249, 'Restablecer contraseña de bitlocker', 'Restablecer contraseña de bitlocker', '2026-05-22 12:49:17', NULL, NULL, 184, NULL, 41, 1, 2, 1, NULL, 1, 1, NULL, 0, 'd04dd743121aef54a2e23f01b08efd22'),
(1250, 'No detecta la tarjeta grafica ', 'El cable tiene un poco de corto ', '2026-05-22 19:07:05', NULL, NULL, 387, NULL, 41, 1, 3, 1, NULL, 1, 1, NULL, 0, 'cfed9687d3e78882a78843e02242b4de'),
(1251, 'No detecta la tarjeta grafica ', 'El cable tiene un poco de corto ', '2026-05-22 19:07:08', NULL, NULL, 387, NULL, 41, 1, 3, 1, NULL, 1, 1, NULL, 0, '1fe09b1bba97a8815666a82b695bcd7e'),
(1252, 'Carcasa rota', '', '2026-05-26 17:36:26', NULL, NULL, 388, NULL, NULL, 1, 1, 1, NULL, 1, 1, NULL, 0, '9158be0d416cba558f088d3eed040367'),
(1253, 'Carcasa rota', 'Reparar el pribloema fisico de la carcasa para el sabado ', '2026-05-26 17:37:12', NULL, NULL, 388, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, '177eb951f07ffc2e84c0caf375bd00b3'),
(1254, 'Diagnostico del teclado ', 'Diagnostico del teclado ', '2026-05-29 15:52:08', NULL, NULL, 340, NULL, 31, 1, 1, 1, NULL, 1, 1, NULL, 0, 'e537fcfe8803a4694c15685efeb461fa');

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `orden_detalles`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `orden_detalles` (
`id_orden` int(11)
,`id_garantia` int(11)
,`factura` tinyint(1)
,`descripcion` varchar(500)
,`indicaciones` varchar(500)
,`id_tipo_orden` int(11)
,`tipo_orden` varchar(100)
,`pedido` varchar(8)
,`id_cliente` int(11)
,`cliente` varchar(262)
,`correo` varchar(70)
,`telefono` varchar(10)
,`id_direccion` int(11)
,`calle` varchar(100)
,`num_ext` varchar(15)
,`num_int` varchar(15)
,`colonia` varchar(50)
,`cp` char(5)
,`id_estado` int(2)
,`id_municipio` int(4)
,`estado` varchar(35)
,`municipio` varchar(80)
,`latitud` decimal(18,12)
,`longitud` decimal(18,12)
,`id_equipo` int(11)
,`tipo_equipo` varchar(100)
,`marca` varchar(100)
,`modelo` varchar(100)
,`serie` varchar(100)
,`contrasena_equipo` varchar(100)
,`id_componente` int(11)
,`bateria` bit(1)
,`cargador` bit(1)
,`memoria` bit(1)
,`disco_duro` bit(1)
,`mochila` bit(1)
,`otros` varchar(500)
,`comentario` varchar(500)
,`id_empleado` int(11)
,`empleado` varchar(262)
,`id_sucursal` int(11)
,`sucursal` varchar(50)
,`id_estatus_seguimiento` int(11)
,`nombre_estatus` varchar(100)
,`fecha_inicio` datetime
,`fecha_cita` datetime
,`fecha_fin` datetime
,`major_ayuda` bit(1)
,`estatus` tinyint(1)
);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orden_empleado`
--

CREATE TABLE `orden_empleado` (
  `id_orden_empleado` int(11) NOT NULL,
  `id_orden` int(11) NOT NULL,
  `id_empleado` int(11) NOT NULL,
  `descripcion` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `orden_empleado`
--

INSERT INTO `orden_empleado` (`id_orden_empleado`, `id_orden`, `id_empleado`, `descripcion`) VALUES
(65, 53, 1, 'Técnico'),
(119, 90, 11, 'Técnico asignado a la orden'),
(134, 100, 11, 'Técnico asignado a la orden'),
(137, 105, 11, 'Técnico asignado a la orden'),
(138, 107, 11, 'Técnico asignado a la orden'),
(193, 209, 11, 'Técnico asignado a la orden'),
(327, 694, 2, 'Técnico'),
(328, 698, 10, 'Técnico asignado a la orden'),
(339, 703, 31, 'Técnico asignado a la orden'),
(340, 704, 31, 'Técnico'),
(341, 691, 31, 'Técnico'),
(342, 704, 31, 'Recolector'),
(343, 705, 31, 'Técnico'),
(344, 705, 31, 'Recolector'),
(345, 706, 31, 'Técnico'),
(346, 706, 31, 'Recolector'),
(347, 707, 31, 'Técnico'),
(348, 708, 31, 'Técnico'),
(349, 708, 31, 'Recolector'),
(359, 718, 31, 'Técnico asignado a la orden'),
(364, 727, 10, 'Técnico'),
(365, 728, 10, 'Técnico'),
(366, 729, 10, 'Técnico'),
(367, 724, 10, 'Técnico'),
(369, 726, 10, 'Técnico'),
(370, 729, 10, 'Recolector'),
(373, 734, 10, 'Técnico'),
(374, 734, 10, 'Recolector'),
(375, 735, 10, 'Técnico'),
(376, 730, 10, 'Técnico'),
(377, 735, 10, 'Recolector'),
(378, 736, 10, 'Técnico'),
(379, 736, 10, 'Recolector'),
(380, 737, 10, 'Técnico'),
(381, 737, 10, 'Recolector'),
(382, 738, 10, 'Técnico'),
(383, 738, 10, 'Recolector'),
(384, 739, 10, 'Técnico'),
(385, 739, 10, 'Recolector'),
(386, 741, 10, 'Técnico'),
(387, 740, 10, 'Técnico'),
(388, 723, 10, 'Técnico'),
(389, 742, 10, 'Técnico'),
(390, 743, 10, 'Técnico'),
(413, 761, 40, 'Técnico'),
(414, 693, 39, 'Técnico'),
(415, 725, 38, 'Técnico'),
(419, 713, 39, 'Técnico'),
(420, 722, 39, 'Técnico'),
(421, 712, 39, 'Técnico'),
(422, 711, 39, 'Técnico'),
(484, 763, 40, 'Técnico asignado a la orden'),
(485, 764, 40, 'Técnico asignado a la orden'),
(487, 764, 40, 'Recolector'),
(493, 713, 39, 'Recolector'),
(498, 712, 39, 'Recolector'),
(502, 711, 39, 'Recolector'),
(521, 762, 40, 'Técnico'),
(524, 775, 40, 'Técnico'),
(527, 776, 39, 'Técnico'),
(530, 777, 40, 'Técnico'),
(531, 782, 10, 'Técnico'),
(532, 783, 31, 'Técnico asignado a la orden'),
(533, 784, 10, 'Técnico'),
(535, 786, 10, 'Técnico asignado a la orden'),
(536, 787, 40, 'Técnico asignado a la orden'),
(537, 801, 10, 'Técnico'),
(538, 801, 10, 'Recolector'),
(539, 794, 10, 'Técnico'),
(540, 797, 10, 'Técnico'),
(541, 811, 10, 'Técnico'),
(542, 813, 31, 'Técnico asignado a la orden'),
(543, 814, 10, 'Técnico'),
(544, 815, 31, 'Técnico asignado a la orden'),
(545, 810, 40, 'Técnico'),
(546, 809, 10, 'Técnico'),
(547, 795, 10, 'Técnico'),
(548, 816, 31, 'Técnico asignado a la orden'),
(549, 817, 4, 'Técnico'),
(550, 818, 10, 'Técnico'),
(551, 819, 10, 'Técnico'),
(553, 823, 31, 'Técnico asignado a la orden'),
(554, 824, 31, 'Técnico asignado a la orden'),
(555, 826, 36, 'Técnico'),
(556, 827, 36, 'Técnico'),
(557, 830, 31, 'Técnico asignado a la orden'),
(558, 785, 42, 'Técnico'),
(559, 812, 42, 'Técnico'),
(560, 825, 42, 'Técnico'),
(561, 831, 31, 'Técnico asignado a la orden'),
(562, 806, 42, 'Técnico'),
(563, 796, 42, 'Técnico'),
(564, 832, 41, 'Técnico asignado a la orden'),
(565, 833, 41, 'Técnico asignado a la orden'),
(566, 834, 41, 'Técnico asignado a la orden'),
(567, 838, 31, 'Técnico asignado a la orden'),
(568, 839, 31, 'Técnico asignado a la orden'),
(569, 840, 31, 'Técnico asignado a la orden'),
(570, 841, 1, 'Técnico'),
(571, 842, 1, 'Técnico'),
(572, 843, 31, 'Técnico asignado a la orden'),
(573, 844, 31, 'Técnico asignado a la orden'),
(574, 845, 31, 'Técnico asignado a la orden'),
(575, 846, 31, 'Técnico asignado a la orden'),
(576, 847, 41, 'Técnico asignado a la orden'),
(577, 798, 10, 'Técnico'),
(578, 848, 10, 'Técnico'),
(579, 850, 31, 'Técnico asignado a la orden'),
(580, 851, 31, 'Técnico asignado a la orden'),
(581, 856, 1, 'Técnico'),
(582, 857, 31, 'Técnico asignado a la orden'),
(583, 858, 31, 'Técnico asignado a la orden'),
(584, 859, 31, 'Técnico asignado a la orden'),
(585, 860, 1, 'Técnico'),
(586, 799, 1, 'Técnico'),
(587, 861, 1, 'Técnico'),
(588, 862, 1, 'Técnico'),
(589, 863, 1, 'Técnico'),
(590, 864, 1, 'Técnico'),
(591, 865, 1, 'Técnico'),
(592, 866, 1, 'Técnico'),
(593, 867, 1, 'Técnico'),
(594, 868, 1, 'Técnico'),
(595, 869, 31, 'Técnico asignado a la orden'),
(596, 871, 1, 'Técnico'),
(597, 872, 1, 'Técnico'),
(598, 873, 1, 'Técnico'),
(599, 876, 41, 'Técnico asignado a la orden'),
(600, 877, 41, 'Técnico asignado a la orden'),
(601, 833, 41, 'Recolector'),
(602, 878, 31, 'Técnico asignado a la orden'),
(603, 879, 31, 'Técnico asignado a la orden'),
(604, 880, 41, 'Técnico asignado a la orden'),
(605, 881, 31, 'Técnico asignado a la orden'),
(606, 882, 41, 'Técnico asignado a la orden'),
(607, 883, 31, 'Técnico asignado a la orden'),
(608, 884, 31, 'Técnico asignado a la orden'),
(609, 885, 31, 'Técnico asignado a la orden'),
(610, 886, 31, 'Técnico asignado a la orden'),
(612, 891, 1, 'Técnico'),
(613, 893, 31, 'Técnico asignado a la orden'),
(614, 894, 41, 'Técnico asignado a la orden'),
(615, 895, 41, 'Técnico asignado a la orden'),
(616, 892, 1, 'Técnico'),
(617, 896, 31, 'Técnico asignado a la orden'),
(618, 897, 31, 'Técnico asignado a la orden'),
(619, 898, 31, 'Técnico asignado a la orden'),
(620, 899, 31, 'Técnico asignado a la orden'),
(621, 900, 31, 'Técnico asignado a la orden'),
(622, 901, 31, 'Técnico asignado a la orden'),
(623, 902, 1, 'Técnico'),
(624, 903, 31, 'Técnico asignado a la orden'),
(625, 904, 31, 'Técnico asignado a la orden'),
(626, 905, 31, 'Técnico asignado a la orden'),
(627, 906, 31, 'Técnico asignado a la orden'),
(628, 907, 31, 'Técnico asignado a la orden'),
(629, 908, 31, 'Técnico asignado a la orden'),
(630, 909, 31, 'Técnico asignado a la orden'),
(631, 911, 31, 'Técnico asignado a la orden'),
(632, 912, 31, 'Técnico asignado a la orden'),
(633, 913, 31, 'Técnico asignado a la orden'),
(634, 914, 31, 'Técnico asignado a la orden'),
(635, 915, 31, 'Técnico asignado a la orden'),
(636, 916, 31, 'Técnico asignado a la orden'),
(637, 917, 31, 'Técnico asignado a la orden'),
(638, 918, 31, 'Técnico asignado a la orden'),
(639, 919, 31, 'Técnico asignado a la orden'),
(640, 924, 10, 'Técnico'),
(641, 925, 31, 'Técnico asignado a la orden'),
(642, 926, 31, 'Técnico asignado a la orden'),
(643, 929, 31, 'Técnico asignado a la orden'),
(644, 930, 31, 'Técnico asignado a la orden'),
(645, 931, 31, 'Técnico asignado a la orden'),
(646, 932, 31, 'Técnico asignado a la orden'),
(647, 933, 31, 'Técnico asignado a la orden'),
(648, 835, 10, 'Técnico'),
(649, 928, 1, 'Técnico'),
(650, 934, 31, 'Técnico asignado a la orden'),
(651, 935, 31, 'Técnico asignado a la orden'),
(652, 936, 31, 'Técnico asignado a la orden'),
(653, 937, 40, 'Técnico asignado a la orden'),
(654, 938, 40, 'Técnico asignado a la orden'),
(655, 939, 31, 'Técnico asignado a la orden'),
(656, 940, 31, 'Técnico asignado a la orden'),
(657, 941, 40, 'Técnico asignado a la orden'),
(658, 942, 40, 'Técnico asignado a la orden'),
(659, 943, 40, 'Técnico asignado a la orden'),
(660, 944, 31, 'Técnico asignado a la orden'),
(661, 945, 31, 'Técnico asignado a la orden'),
(662, 946, 40, 'Técnico asignado a la orden'),
(663, 950, 31, 'Técnico asignado a la orden'),
(664, 951, 31, 'Técnico asignado a la orden'),
(665, 952, 31, 'Técnico asignado a la orden'),
(666, 953, 31, 'Técnico asignado a la orden'),
(667, 954, 31, 'Técnico asignado a la orden'),
(668, 955, 31, 'Técnico asignado a la orden'),
(669, 956, 31, 'Técnico asignado a la orden'),
(670, 957, 31, 'Técnico asignado a la orden'),
(671, 958, 31, 'Técnico asignado a la orden'),
(672, 959, 40, 'Técnico asignado a la orden'),
(673, 960, 40, 'Técnico asignado a la orden'),
(674, 961, 40, 'Técnico asignado a la orden'),
(675, 962, 40, 'Técnico asignado a la orden'),
(676, 963, 40, 'Técnico asignado a la orden'),
(677, 964, 40, 'Técnico asignado a la orden'),
(678, 965, 40, 'Técnico asignado a la orden'),
(679, 966, 31, 'Técnico asignado a la orden'),
(680, 967, 31, 'Técnico asignado a la orden'),
(681, 968, 40, 'Técnico asignado a la orden'),
(682, 969, 40, 'Técnico asignado a la orden'),
(683, 970, 31, 'Técnico asignado a la orden'),
(684, 971, 31, 'Técnico asignado a la orden'),
(685, 972, 31, 'Técnico asignado a la orden'),
(686, 973, 31, 'Técnico asignado a la orden'),
(687, 974, 41, 'Técnico asignado a la orden'),
(688, 975, 41, 'Técnico asignado a la orden'),
(689, 976, 31, 'Técnico asignado a la orden'),
(690, 977, 31, 'Técnico asignado a la orden'),
(691, 978, 31, 'Técnico asignado a la orden'),
(692, 979, 31, 'Técnico asignado a la orden'),
(693, 980, 41, 'Técnico asignado a la orden'),
(694, 981, 41, 'Técnico asignado a la orden'),
(695, 982, 41, 'Técnico asignado a la orden'),
(696, 983, 31, 'Técnico asignado a la orden'),
(697, 984, 31, 'Técnico asignado a la orden'),
(698, 985, 41, 'Técnico asignado a la orden'),
(699, 986, 41, 'Técnico asignado a la orden'),
(700, 987, 41, 'Técnico asignado a la orden'),
(701, 988, 31, 'Técnico asignado a la orden'),
(702, 989, 31, 'Técnico asignado a la orden'),
(703, 990, 10, 'Técnico asignado a la orden'),
(704, 991, 41, 'Técnico asignado a la orden'),
(705, 992, 31, 'Técnico asignado a la orden'),
(706, 993, 31, 'Técnico asignado a la orden'),
(707, 994, 31, 'Técnico asignado a la orden'),
(708, 995, 31, 'Técnico asignado a la orden'),
(709, 996, 31, 'Técnico asignado a la orden'),
(710, 997, 41, 'Técnico asignado a la orden'),
(711, 998, 41, 'Técnico asignado a la orden'),
(712, 999, 41, 'Técnico asignado a la orden'),
(713, 1000, 31, 'Técnico asignado a la orden'),
(714, 1001, 41, 'Técnico asignado a la orden'),
(715, 1002, 41, 'Técnico asignado a la orden'),
(716, 1003, 31, 'Técnico asignado a la orden'),
(717, 1004, 31, 'Técnico asignado a la orden'),
(718, 1005, 41, 'Técnico asignado a la orden'),
(719, 1006, 41, 'Técnico asignado a la orden'),
(720, 1011, 39, 'Técnico asignado a la orden'),
(721, 1012, 31, 'Técnico asignado a la orden'),
(722, 1013, 31, 'Técnico asignado a la orden'),
(723, 1014, 31, 'Técnico asignado a la orden'),
(724, 1015, 31, 'Técnico asignado a la orden'),
(725, 1016, 31, 'Técnico asignado a la orden'),
(726, 1017, 31, 'Técnico asignado a la orden'),
(727, 1018, 41, 'Técnico asignado a la orden'),
(728, 1019, 39, 'Técnico asignado a la orden'),
(729, 1020, 39, 'Técnico asignado a la orden'),
(730, 1021, 39, 'Técnico asignado a la orden'),
(731, 1022, 39, 'Técnico asignado a la orden'),
(732, 1023, 39, 'Técnico asignado a la orden'),
(733, 1024, 39, 'Técnico asignado a la orden'),
(734, 1025, 10, 'Técnico asignado a la orden'),
(735, 1027, 10, 'Técnico asignado a la orden'),
(736, 1028, 10, 'Técnico asignado a la orden'),
(737, 1029, 41, 'Técnico asignado a la orden'),
(738, 1030, 41, 'Técnico asignado a la orden'),
(739, 1031, 31, 'Técnico asignado a la orden'),
(740, 1032, 31, 'Técnico asignado a la orden'),
(741, 1033, 31, 'Técnico asignado a la orden'),
(742, 1034, 31, 'Técnico asignado a la orden'),
(743, 1035, 31, 'Técnico asignado a la orden'),
(744, 1036, 31, 'Técnico asignado a la orden'),
(745, 1037, 31, 'Técnico asignado a la orden'),
(746, 1038, 31, 'Técnico asignado a la orden'),
(747, 1039, 31, 'Técnico asignado a la orden'),
(748, 1040, 31, 'Técnico asignado a la orden'),
(749, 1041, 31, 'Técnico asignado a la orden'),
(750, 1044, 10, 'Técnico asignado a la orden'),
(751, 1047, 10, 'Técnico asignado a la orden'),
(752, 1048, 10, 'Técnico asignado a la orden'),
(753, 1051, 10, 'Técnico asignado a la orden'),
(754, 1052, 31, 'Técnico asignado a la orden'),
(755, 1053, 31, 'Técnico asignado a la orden'),
(756, 1061, 31, 'Técnico asignado a la orden'),
(757, 1062, 31, 'Técnico asignado a la orden'),
(758, 1067, 10, 'Técnico asignado a la orden'),
(759, 1068, 10, 'Técnico asignado a la orden'),
(760, 1071, 31, 'Técnico asignado a la orden'),
(761, 1072, 31, 'Técnico asignado a la orden'),
(762, 1073, 31, 'Técnico asignado a la orden'),
(763, 1074, 31, 'Técnico asignado a la orden'),
(764, 1075, 31, 'Técnico asignado a la orden'),
(765, 1084, 40, 'Técnico asignado a la orden'),
(766, 1085, 40, 'Técnico asignado a la orden'),
(767, 1086, 31, 'Técnico asignado a la orden'),
(768, 1087, 40, 'Técnico asignado a la orden'),
(769, 1089, 40, 'Técnico asignado a la orden'),
(770, 1090, 40, 'Técnico asignado a la orden'),
(771, 1091, 40, 'Técnico asignado a la orden'),
(772, 1092, 40, 'Técnico asignado a la orden'),
(773, 1094, 31, 'Técnico asignado a la orden'),
(774, 1095, 40, 'Técnico asignado a la orden'),
(775, 1096, 40, 'Técnico asignado a la orden'),
(776, 1097, 40, 'Técnico asignado a la orden'),
(777, 1105, 41, 'Técnico asignado a la orden'),
(778, 1106, 41, 'Técnico asignado a la orden'),
(779, 1107, 31, 'Técnico asignado a la orden'),
(780, 1108, 31, 'Técnico asignado a la orden'),
(781, 1109, 31, 'Técnico asignado a la orden'),
(782, 1110, 31, 'Técnico asignado a la orden'),
(783, 1111, 31, 'Técnico asignado a la orden'),
(784, 1112, 31, 'Técnico asignado a la orden'),
(785, 1116, 31, 'Técnico asignado a la orden'),
(786, 1117, 31, 'Técnico asignado a la orden'),
(787, 1118, 31, 'Técnico asignado a la orden'),
(788, 1119, 31, 'Técnico asignado a la orden'),
(789, 1120, 31, 'Técnico asignado a la orden'),
(790, 1121, 31, 'Técnico asignado a la orden'),
(791, 1122, 31, 'Técnico asignado a la orden'),
(792, 1123, 31, 'Técnico asignado a la orden'),
(793, 1124, 31, 'Técnico asignado a la orden'),
(794, 1125, 31, 'Técnico asignado a la orden'),
(795, 1126, 31, 'Técnico asignado a la orden'),
(796, 1127, 31, 'Técnico asignado a la orden'),
(797, 1128, 31, 'Técnico asignado a la orden'),
(798, 1129, 31, 'Técnico asignado a la orden'),
(799, 1130, 31, 'Técnico asignado a la orden'),
(800, 1131, 31, 'Técnico asignado a la orden'),
(801, 1132, 31, 'Técnico asignado a la orden'),
(802, 1133, 31, 'Técnico asignado a la orden'),
(803, 1134, 31, 'Técnico asignado a la orden'),
(804, 1135, 31, 'Técnico asignado a la orden'),
(805, 1136, 31, 'Técnico asignado a la orden'),
(806, 1137, 41, 'Técnico asignado a la orden'),
(807, 1138, 41, 'Técnico asignado a la orden'),
(808, 1139, 41, 'Técnico asignado a la orden'),
(809, 1140, 41, 'Técnico asignado a la orden'),
(810, 1141, 41, 'Técnico asignado a la orden'),
(811, 1142, 41, 'Técnico asignado a la orden'),
(812, 1143, 31, 'Técnico asignado a la orden'),
(813, 1144, 31, 'Técnico asignado a la orden'),
(814, 1145, 31, 'Técnico asignado a la orden'),
(815, 1147, 31, 'Técnico asignado a la orden'),
(816, 1148, 31, 'Técnico asignado a la orden'),
(817, 1149, 31, 'Técnico asignado a la orden'),
(818, 1150, 31, 'Técnico asignado a la orden'),
(819, 1151, 31, 'Técnico asignado a la orden'),
(820, 1152, 31, 'Técnico asignado a la orden'),
(821, 1153, 41, 'Técnico asignado a la orden'),
(822, 1154, 41, 'Técnico asignado a la orden'),
(823, 1155, 31, 'Técnico asignado a la orden'),
(824, 1156, 41, 'Técnico asignado a la orden'),
(825, 1157, 41, 'Técnico asignado a la orden'),
(826, 1158, 41, 'Técnico asignado a la orden'),
(827, 1159, 31, 'Técnico asignado a la orden'),
(828, 1160, 31, 'Técnico asignado a la orden'),
(829, 1161, 31, 'Técnico asignado a la orden'),
(830, 1162, 31, 'Técnico asignado a la orden'),
(831, 1163, 31, 'Técnico asignado a la orden'),
(832, 1166, 39, 'Técnico asignado a la orden'),
(833, 1167, 39, 'Técnico asignado a la orden'),
(834, 1177, 31, 'Técnico asignado a la orden'),
(835, 1178, 31, 'Técnico asignado a la orden'),
(836, 1164, 4, 'Técnico'),
(837, 1165, 4, 'Técnico'),
(838, 1183, 31, 'Técnico asignado a la orden'),
(839, 1185, 10, 'Técnico asignado a la orden'),
(840, 1186, 31, 'Técnico asignado a la orden'),
(841, 1187, 31, 'Técnico asignado a la orden'),
(842, 1188, 31, 'Técnico asignado a la orden'),
(843, 1189, 31, 'Técnico asignado a la orden'),
(844, 1190, 31, 'Técnico asignado a la orden'),
(845, 1191, 31, 'Técnico asignado a la orden'),
(846, 1195, 31, 'Técnico asignado a la orden'),
(847, 1196, 41, 'Técnico asignado a la orden'),
(848, 1198, 41, 'Técnico asignado a la orden'),
(849, 1201, 10, 'Técnico asignado a la orden'),
(850, 1202, 40, 'Técnico asignado a la orden'),
(851, 1205, 40, 'Técnico asignado a la orden'),
(852, 1209, 40, 'Técnico asignado a la orden'),
(853, 1210, 40, 'Técnico asignado a la orden'),
(854, 1211, 31, 'Técnico asignado a la orden'),
(855, 1212, 31, 'Técnico asignado a la orden'),
(856, 1213, 31, 'Técnico asignado a la orden'),
(857, 1214, 31, 'Técnico asignado a la orden'),
(858, 1215, 31, 'Técnico asignado a la orden'),
(859, 1216, 31, 'Técnico asignado a la orden'),
(860, 1217, 31, 'Técnico asignado a la orden'),
(861, 1218, 41, 'Técnico asignado a la orden'),
(862, 1219, 41, 'Técnico asignado a la orden'),
(863, 1220, 41, 'Técnico asignado a la orden'),
(864, 1221, 41, 'Técnico asignado a la orden'),
(865, 1222, 41, 'Técnico asignado a la orden'),
(866, 1223, 41, 'Técnico asignado a la orden'),
(867, 1224, 41, 'Técnico asignado a la orden'),
(868, 1225, 31, 'Técnico asignado a la orden'),
(869, 1226, 40, 'Técnico asignado a la orden'),
(870, 1227, 41, 'Técnico asignado a la orden'),
(871, 1230, 31, 'Técnico asignado a la orden'),
(872, 1231, 40, 'Técnico asignado a la orden'),
(873, 1232, 40, 'Técnico asignado a la orden'),
(874, 1234, 31, 'Técnico asignado a la orden'),
(875, 1235, 41, 'Técnico asignado a la orden'),
(876, 1236, 41, 'Técnico asignado a la orden'),
(877, 1237, 41, 'Técnico asignado a la orden'),
(878, 1239, 31, 'Técnico asignado a la orden'),
(879, 1240, 31, 'Técnico asignado a la orden'),
(880, 1241, 31, 'Técnico asignado a la orden'),
(881, 1242, 31, 'Técnico asignado a la orden'),
(882, 1243, 31, 'Técnico asignado a la orden'),
(883, 1244, 31, 'Técnico asignado a la orden'),
(884, 1245, 31, 'Técnico asignado a la orden'),
(885, 1246, 31, 'Técnico asignado a la orden'),
(886, 1247, 41, 'Técnico asignado a la orden'),
(887, 1248, 41, 'Técnico asignado a la orden'),
(888, 1249, 41, 'Técnico asignado a la orden'),
(889, 1250, 41, 'Técnico asignado a la orden'),
(890, 1251, 41, 'Técnico asignado a la orden'),
(891, 1253, 31, 'Técnico asignado a la orden'),
(892, 1254, 31, 'Técnico asignado a la orden');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `perfiles`
--

CREATE TABLE `perfiles` (
  `id_perfil` int(11) NOT NULL,
  `id_rol` int(11) DEFAULT NULL,
  `nombre_perfil` varchar(50) DEFAULT NULL,
  `des_perfil` varchar(150) DEFAULT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `estatus` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `perfiles`
--

INSERT INTO `perfiles` (`id_perfil`, `id_rol`, `nombre_perfil`, `des_perfil`, `fecha_creacion`, `estatus`) VALUES
(1, 1, 'Desarrollador web', 'Usuario encargado de la web', '2024-03-08 15:11:49', 1),
(2, 2, 'Super Administrador', 'Usuario administrador con la mayoria de permisos', '2024-03-08 15:13:48', 1),
(3, 2, 'Ayudante administrador', 'Usuario encargado de ayudar al administrador', '2024-03-08 15:16:41', 1),
(4, 3, 'Major', 'Usuario encargado de la sucursal', '2024-03-08 15:16:41', 1),
(5, 3, 'Recepcionista', 'Usuario encargado de la recepción', '2024-03-08 15:16:41', 1),
(6, 3, 'Técnico', 'Usuario encargado de las ordenes', '2024-03-11 17:28:31', 1),
(7, 3, 'Recolector', 'Usuario encargado de la recolección del equipo', '2024-03-12 14:51:46', 1),
(8, 4, 'Cliente', 'Cliente de la empresa', '2024-03-27 15:19:19', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `programas_lealtad`
--

CREATE TABLE `programas_lealtad` (
  `id_programa` int(11) NOT NULL,
  `nombre_programa` varchar(50) DEFAULT NULL,
  `valor` decimal(3,2) DEFAULT NULL,
  `porcentaje` int(2) DEFAULT NULL,
  `fecha_inicio` datetime DEFAULT NULL,
  `fecha_fin` datetime DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `programas_lealtad`
--

INSERT INTO `programas_lealtad` (`id_programa`, `nombre_programa`, `valor`, `porcentaje`, `fecha_inicio`, `fecha_fin`, `estatus`) VALUES
(1, 'General', 1.00, 10, '2024-01-01 00:00:00', '2024-12-31 23:59:00', 1),
(2, 'Promoción MAYO', 1.00, 10, '2024-05-24 11:00:00', '2024-05-31 09:00:00', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rango_distancia`
--

CREATE TABLE `rango_distancia` (
  `id` int(11) NOT NULL,
  `distancia_maxima` int(11) NOT NULL,
  `fecha_actualizacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Volcado de datos para la tabla `rango_distancia`
--

INSERT INTO `rango_distancia` (`id`, `distancia_maxima`, `fecha_actualizacion`) VALUES
(1, 100, '2024-11-19 15:15:47');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `recuperarContrasena`
--

CREATE TABLE `recuperarContrasena` (
  `idRC` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `tokenRecuperacion` varchar(10) COLLATE utf8_unicode_ci NOT NULL,
  `fechaRecuperacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Volcado de datos para la tabla `recuperarContrasena`
--

INSERT INTO `recuperarContrasena` (`idRC`, `id_usuario`, `tokenRecuperacion`, `fechaRecuperacion`, `status`) VALUES
(204, 37, '10576', '2024-12-01 06:09:21', 1),
(205, 93, '56246', '2025-01-08 00:37:12', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `regimen_fiscal`
--

CREATE TABLE `regimen_fiscal` (
  `id_regimen` int(11) NOT NULL,
  `nombre_regimen` varchar(100) DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1',
  `fisica` tinyint(1) DEFAULT NULL,
  `moral` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `regimen_fiscal`
--

INSERT INTO `regimen_fiscal` (`id_regimen`, `nombre_regimen`, `estatus`, `fisica`, `moral`) VALUES
(601, 'Ley Genral de Personas Morales', 1, 0, 1),
(603, 'Personas Morales con Fines no Lucrativos', 1, 0, 1),
(605, 'Sueldos y Salarios e Ingresos Asimilados a Salarios', 1, 1, 0),
(606, 'Arrendamiento', 1, 1, 0),
(607, 'Régimen de Enajenación o Adquisición de Bienes', 1, 1, 0),
(608, 'Demás ingresos', 1, 1, 0),
(610, 'Residentes en el Extranjero sin Establecimiento Permanente en México', 1, 1, 1),
(611, 'Ingresos por Dividendos (socios y accionistas', 1, 1, 0),
(612, 'Personas Físicas con Actividades Empresariales y Profesionales', 1, 1, 0),
(614, 'Ingresos por intereses', 1, 1, 0),
(615, 'Régimen de los ingresos por obtención de premios', 1, 1, 0),
(616, 'Sin obligaciones fiscales', 1, 1, 0),
(620, 'Sociedades Cooperativas de Producción que optan por diferir sus ingresos', 1, 0, 1),
(621, 'Incorporación Fiscal', 1, 1, 0),
(622, 'Actividades Agrícolas, Ganaderas, Silvícolas y Pesqueras', 1, 0, 1),
(623, 'Opcional para Grupos de Sociedades', 1, 0, 1),
(624, 'Coordinados', 1, 0, 1),
(625, 'Régimen de las Actividades Empresariales con ingresos a través de Plataformas Tecnológicas', 1, 1, 0),
(626, 'Régimen Simplificado de Confianza', 1, 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `secciones`
--

CREATE TABLE `secciones` (
  `id_seccion` int(11) NOT NULL,
  `id_modulo` int(11) DEFAULT NULL,
  `nombre_seccion` varchar(70) DEFAULT NULL,
  `des_seccion` varchar(150) DEFAULT NULL,
  `icono_seccion` varchar(100) DEFAULT NULL,
  `url_seccion` varchar(250) DEFAULT NULL,
  `orden` int(4) DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `secciones`
--

INSERT INTO `secciones` (`id_seccion`, `id_modulo`, `nombre_seccion`, `des_seccion`, `icono_seccion`, `url_seccion`, `orden`, `estatus`) VALUES
(1, 3, 'Modulos', 'Sección administrativa para las secciones del menú ', 'fas fa-gear', 'private/web/menu/Modulos', 1, 1),
(2, 3, 'Secciones', '', 'fas fa-gear', 'private/web/menu/Secciones', 2, 1),
(3, 4, 'Servicios', 'CRUD de servicios ', 'fas fa-laptop', 'private/web/catalogoServicios/Servicios', 1, 1),
(4, 4, 'Categorías S.', 'CRUD de categorías', 'fas fa-laptop-medical', 'private/web/catalogoServicios/Categorias', 2, 1),
(5, 5, 'Levantar orden', 'Ordenes', 'fas fa-laptop', 'private/web/ventas/LevantarOrden', 1, 1),
(6, 6, 'Administradores', 'CRUD de usuarios', 'fas fa-user', 'private/web/usuarios/Administrador', 1, 1),
(7, 6, 'Majors', 'CRUD de usuarios	', 'fas fa-user', '.', 2, 0),
(8, 6, 'Colaboradores', 'CRUD de usuarios', 'fas fa-user', 'private/web/usuarios/Colaborador', 3, 1),
(9, 6, 'Clientes', 'CRUD de usuarios', 'fas fa-user', 'private/web/usuarios/Clientes', 4, 1),
(10, 4, 'Servicios', 'CRUD de servicios ', 'fas fa-laptoop', 'private/web/catalogoServicios/Servicios', 1, 3),
(11, 5, 'Ordenes', 'Ordenes de servicio', 'fas fa-table', 'private/web/ventas/Ordenes', 2, 1),
(12, 8, 'Estatus', 'Estatus de servicio', '', 'private/web/administracion/Estatus', 0, 1),
(13, 8, 'Atención Servicio', 'Atención servicio', '', 'private/web/administracion/AtencionServicio', 0, 1),
(14, 8, 'Slides', 'Slides para la app móvil', 'fas fa-file', 'private/web/administracion/Slides', 4, 1),
(15, 8, 'Especialidades', 'Especialidades del técnico ', 'fas fa-list', 'private/web/administracion/Especialidades', 5, 1),
(16, 8, 'Perfiles', 'Perfiles de los colaboradores', 'fas fa-user', 'private/web/administracion/PerfilColaborador', 3, 1),
(17, 8, 'Otros', 'Tiempo de espera y aviso de privacidad', 'fas fa-sliders', 'private/web/administracion/Otros', 7, 1),
(18, 8, 'Programas de lealtad', 'Programas de lealtad', 'fas fa-calendar', 'private/web/administracion/PuntosLealtad', 2, 1),
(19, 8, 'Permisos', 'Sección para gestionar los módulos y secciones que puede ingresar con un perfil', 'fas fa-sliders', 'private/web/administracion/Permisos', 10, 1),
(20, 9, 'Inversiones', 'Ingresos', 'fa fa-dollar', 'private/web/finanzas/Ingresos', 1, 1),
(21, 9, 'Egresos', 'Egresos', 'fa fa-dollar', 'private/web/finanzas/Egresos', 2, 1),
(22, 9, 'Corte de caja', 'Corte de caja', 'fa fa-filter', 'private/web/finanzas/Finanzas', 3, 1),
(23, 8, 'Tipos de equipo', 'Tipos de equipo para reparación', 'fas fa-list-alt', 'private/web/administracion/TiposEquipo', 7, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sl_roles`
--

CREATE TABLE `sl_roles` (
  `id_rol` int(11) NOT NULL,
  `nombre_rol` varchar(50) DEFAULT NULL,
  `des_rol` varchar(250) DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `sl_roles`
--

INSERT INTO `sl_roles` (`id_rol`, `nombre_rol`, `des_rol`, `estatus`) VALUES
(1, 'Desarrollador', 'Usuario con todos los permisos', 1),
(2, 'Administrador', NULL, 1),
(3, 'Colaborador', NULL, 1),
(4, 'Cliente', NULL, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sucursales`
--

CREATE TABLE `sucursales` (
  `id_sucursal` int(11) NOT NULL,
  `nombre_sucursal` varchar(50) DEFAULT NULL,
  `telefono` varchar(10) DEFAULT NULL,
  `id_direccion` int(11) DEFAULT NULL,
  `logo_url` varchar(255) DEFAULT NULL,
  `id_major` int(11) NOT NULL,
  `estatus` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `sucursales`
--

INSERT INTO `sucursales` (`id_sucursal`, `nombre_sucursal`, `telefono`, `id_direccion`, `logo_url`, `id_major`, `estatus`) VALUES
(1, 'Matriz', '4422956843', 5, 'sucursal_20240319144237.jpg', 2, 1),
(3, 'ID Industrial', '4425986318', 7, NULL, 2, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tiempo_orden`
--

CREATE TABLE `tiempo_orden` (
  `id_tiempo` int(11) NOT NULL,
  `tiempo` int(11) DEFAULT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  `fecha_edicion` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `tiempo_orden`
--

INSERT INTO `tiempo_orden` (`id_tiempo`, `tiempo`, `descripcion`, `fecha_edicion`) VALUES
(1, 5, 'Tiempo de espera', NULL);

--
-- Disparadores `tiempo_orden`
--
DELIMITER $$
CREATE TRIGGER `log_cambios_tiempo` AFTER UPDATE ON `tiempo_orden` FOR EACH ROW BEGIN
    -- Acceder al nombre de la tabla afectada
    DECLARE nom_tabla VARCHAR(255);
    SET nom_tabla = 'tiempo_orden';

    INSERT INTO log_admin(id_usuario, nombre_tabla, id_registro, descripcion) VALUE 
    (@idusuario, nom_tabla, NEW.id_tiempo, CONCAT("Se cambio el tiempo a ", NEW.tiempo, " minutos"));
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_equipo`
--

CREATE TABLE `tipo_equipo` (
  `id_equipo` int(11) NOT NULL,
  `tipo_equipo` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Volcado de datos para la tabla `tipo_equipo`
--

INSERT INTO `tipo_equipo` (`id_equipo`, `tipo_equipo`, `descripcion`, `estatus`) VALUES
(1, 'Laptop', 'Computadora portátil que se puede usar en cualquier lugar.', 1),
(2, 'Desktop', 'Computadora de escritorio, ideal para trabajos en oficina.', 1),
(3, 'Smartphone', 'Dispositivo móvil que combina un teléfono y funciones de computadora.', 1),
(4, 'Videovigilancia', 'Sistema de cámaras y equipos para la vigilancia y seguridad.', 1),
(5, 'Dispositivo electrónico', 'Cualquier tipo de dispositivo que utiliza tecnología electrónica.', 1),
(6, 'Asesorías IA', 'Asesoría de IA ', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_fuente`
--

CREATE TABLE `tipo_fuente` (
  `id_fuente` int(11) NOT NULL,
  `tipo_fuente` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `otros` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Volcado de datos para la tabla `tipo_fuente`
--

INSERT INTO `tipo_fuente` (`id_fuente`, `tipo_fuente`, `descripcion`, `otros`, `estatus`) VALUES
(1, 'Internet', 'Internet', NULL, 1),
(2, 'Buscadores', 'Buscadores', NULL, 1),
(3, 'Recomendación de un amigo', 'Recomendación de un amigo', NULL, 1),
(4, 'Redes sociales ', 'Redes sociales ', NULL, 1),
(5, 'Expos, Networking ', 'Expos, Networking ', NULL, 1),
(6, 'Soy cliente', 'Por algun otro medio', NULL, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_ordenServico`
--

CREATE TABLE `tipo_ordenServico` (
  `id_tipo_orden` int(11) NOT NULL,
  `nombre_tipo_orden` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `estatus` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Volcado de datos para la tabla `tipo_ordenServico`
--

INSERT INTO `tipo_ordenServico` (`id_tipo_orden`, `nombre_tipo_orden`, `estatus`) VALUES
(1, 'Hardware', 1),
(2, 'Software ', 1),
(3, 'No determinado', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `uso_cfdi`
--

CREATE TABLE `uso_cfdi` (
  `id_cfdi` varchar(6) NOT NULL,
  `nombre_cfdi` varchar(100) DEFAULT NULL,
  `estatus` tinyint(1) DEFAULT '1',
  `regimenFiscalReceptor` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `uso_cfdi`
--

INSERT INTO `uso_cfdi` (`id_cfdi`, `nombre_cfdi`, `estatus`, `regimenFiscalReceptor`) VALUES
('CN01', 'Nómina', 1, '605'),
('CP01', 'Pagos', 1, '601, 603, 605, 606, 608, 610, 611, 612, 614, 616, 620, 621, 622, 623, 624, 607, 615, 625, 626'),
('D01', 'Honorarios médicos, dentales y gastos hospitalarios.', 1, '605, 606, 608, 611, 612, 614, 607, 615, 625'),
('D02', 'Gastos médicos por incapacidad o discapacidad.', 1, '605, 606, 608, 611, 612, 614, 607, 615, 625'),
('D03', 'Gastos funerales.', 1, '605, 606, 608, 611, 612, 614, 607, 615, 625'),
('D04', 'Donativos.', 1, '605, 606, 608, 611, 612, 614, 607, 615, 625'),
('D05', 'Intereses reales efectivamente pagados por créditos hipotecarios (casa habitación).', 1, '605, 606, 608, 611, 612, 614, 607, 615, 625'),
('D06', 'Aportaciones voluntarias al SAR.', 1, '605, 606, 608, 611, 612, 614, 607, 615, 625'),
('D07', 'Primas por seguros de gastos médicos.', 1, '605, 606, 608, 611, 612, 614, 607, 615, 625'),
('D08', 'Gastos de transportación escolar obligatoria.', 1, '605, 606, 608, 611, 612, 614, 607, 615, 625'),
('D09', 'Depósitos en cuentas para el ahorro, primas que tengan como base planes de pensiones.', 1, '605, 606, 608, 611, 612, 614, 607, 615, 625'),
('D10', 'Pagos por servicios educativos (colegiaturas).', 1, '605, 606, 608, 611, 612, 614, 607, 615, 625'),
('G01', 'Adquisición de mercancías.', 1, '601, 603, 606, 612, 620, 621, 622, 623, 624, 625,626'),
('G02', 'Devoluciones, descuentos o bonificaciones.', 1, '601, 603, 606, 612, 616, 620, 621, 622, 623, 624, 625,626'),
('G03', 'Gastos en general.', 1, '601, 603, 606, 612, 620, 621, 622, 623, 624, 625, 626'),
('I01', 'Construcciones.', 1, '601, 603, 606, 612, 620, 621, 622, 623, 624, 625, 626'),
('I02', 'Mobiliario y equipo de oficina por inversiones.', 1, '601, 603, 606, 612, 620, 621, 622, 623, 624, 625, 626'),
('I03', 'Equipo de transporte.', 1, '601, 603, 606, 612, 620, 621, 622, 623, 624, 625, 626'),
('I04', 'Equipo de computo y accesorios.', 1, '601, 603, 606, 612, 620, 621, 622, 623, 624, 625, 626'),
('I05', 'Dados, troqueles, moldes, matrices y herramental.', 1, '601, 603, 606, 612, 620, 621, 622, 623, 624, 625, 626'),
('I06', 'Comunicaciones telefónicas.', 1, '601, 603, 606, 612, 620, 621, 622, 623, 624, 625, 626'),
('I07', 'Comunicaciones satelitales.', 1, '601, 603, 606, 612, 620, 621, 622, 623, 624, 625, 626'),
('I08', 'Otra maquinaria y equipo.', 1, '601, 603, 606, 612, 620, 621, 622, 623, 624, 625, 626'),
('S01', 'Sin efectos fiscales.', 1, '601, 603, 605, 606, 608, 610, 611, 612, 614, 616, 620, 621, 622, 623, 624, 607, 615, 625, 626');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nombre_usuario` varchar(70) DEFAULT NULL,
  `ap_paterno` varchar(120) DEFAULT NULL,
  `ap_materno` varchar(70) DEFAULT NULL,
  `telefono` varchar(10) DEFAULT NULL,
  `contrasena` varchar(255) DEFAULT NULL,
  `correo` varchar(70) DEFAULT NULL,
  `imagen_url` varchar(1024) DEFAULT 'profile_pic.png',
  `token` varchar(32) DEFAULT NULL,
  `token_movil` varchar(255) DEFAULT NULL,
  `puntos` int(10) DEFAULT '0',
  `id_sucursal` int(11) DEFAULT NULL,
  `id_perfil` int(11) DEFAULT NULL,
  `fecha_registro` datetime DEFAULT CURRENT_TIMESTAMP,
  `estatus` tinyint(1) DEFAULT '1',
  `ubicacion` varchar(255) DEFAULT NULL,
  `stripe_id` varchar(40) DEFAULT NULL,
  `id_fuente` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre_usuario`, `ap_paterno`, `ap_materno`, `telefono`, `contrasena`, `correo`, `imagen_url`, `token`, `token_movil`, `puntos`, `id_sucursal`, `id_perfil`, `fecha_registro`, `estatus`, `ubicacion`, `stripe_id`, `id_fuente`) VALUES
(1, 'Dan Jonathan', 'Raso', NULL, '4422956844', '24136239e2930b6ed171ba8dcac9a0d2', 'dan@impactosdigitales.com', 'profile_pic_20240809_132037964.jpg', 'ca7fb9865d620696f02a0371dd338b12', 'ExponentPushToken[F-5SbjPlQMAh8fToB43HFl]', 481, 1, 4, NULL, 1, NULL, NULL, NULL),
(4, 'Erii', 'Nemesio', NULL, '4426061166', 'afaf35e1e8084cf7a2505b9d512dcaff', 'eri@gmail.com', 'profile_pic_20240902_164729444.jpg', 'a3e25f4a4343f3720741df8a3cc88ded', 'ExponentPushToken[F-5SbjPlQMAh8fToB43HFl]', 291, 1, 1, '2024-02-28 13:38:03', 1, NULL, 'cus_QdHwzcV2vJ2kfR', NULL),
(24, 'Pedro', 'recolector', 'Prex', '1234567890', '827ccb0eea8a706c4c34a16891f84e7b', 'pedro@test.test', 'profile_pic.png', NULL, NULL, 0, 1, 7, '2024-03-12 13:09:52', 3, NULL, NULL, NULL),
(26, 'Arturo', 'Lopez', 'Sanchez', '4442852699', 'ea3101b98aacefb5dd5f8f1961a5d9e7', 'arturo@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 6, '2024-03-27 13:05:37', 1, NULL, NULL, NULL),
(27, 'Raulote', 'Zavaleta', 'Zea', '4425524043', '827ccb0eea8a706c4c34a16891f84e7b', 'zava@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[2Xcvh0ELzGvOR979i6JWYG]', 100, NULL, 8, '2024-03-27 13:24:18', 1, NULL, 'cus_QPKNCcN9PgzBwu', NULL),
(28, 'BRENDA', 'ARVIZU', 'RODRIGUEZ', '4422956843', '24136239e2930b6ed171ba8dcac9a0d2', 'administracion@impactosdigitales.com', 'profile_pic.png', '75758644aa8f471882ba9fa6006e5ef7', NULL, 0, 1, 2, '2024-04-08 15:08:10', 1, NULL, NULL, NULL),
(29, 'Santiago', 'Arce', 'N/A', '4422267268', '382b0f5185773fa0f67a8ed8056c7759', 'N/A', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-04-09 16:33:48', 1, NULL, NULL, NULL),
(30, 'Jose ', 'Berumen', NULL, '4422058385', '382b0f5185773fa0f67a8ed8056c7759', 'info@are.mx', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-04-11 15:19:38', 1, NULL, NULL, NULL),
(31, 'Luis Roberto', 'Galvan', 'Galvan', '4423313273', '382b0f5185773fa0f67a8ed8056c7759', 'rogalvan@prodigy.net.mx', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-04-12 11:07:06', 1, NULL, NULL, NULL),
(34, 'Veronica', 'Mendoza', NULL, '4421603920', '86f712d7011afd88aeebe9789eead99b', 'banquetesmaja@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-04-18 10:01:27', 1, NULL, NULL, NULL),
(37, 'Dan Cristopher', 'Raso', 'Bald', '4423515150', 'afaf35e1e8084cf7a2505b9d512dcaff', 'car.wsh17@gmail.com', 'profile2_pic_movil_20240904_085756560.jpeg', '20ba6c7290d63cb01c922fb3e7ae175e', 'ExponentPushToken[X6vnZtHQKzMG1rCi3igOLW]', 0, 1, 6, '2024-04-24 15:10:20', 1, NULL, NULL, NULL),
(38, 'Elias', 'Raso', NULL, '4423941310', '2ac32b801ac346feb97d69396a74e291', 'elias@laptopfix.com.mx', 'profile_pic.png', 'ad812986efd97477aacfeefbf9a8bbad', 'ExponentPushToken[JS6lnHNYOrcejqud8g7mkN]', 0, 1, 2, '2024-04-24 15:13:51', 1, NULL, NULL, NULL),
(48, 'Juan Jose', 'Angeles', NULL, '4427526158', '382b0f5185773fa0f67a8ed8056c7759', 'juan.angeles17@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-05-07 12:45:29', 1, NULL, NULL, NULL),
(54, 'Miguel', 'Guevara ', 'Villanueva', '4421442260', '382b0f5185773fa0f67a8ed8056c7759', 'mguevara34@yahoo.com.mx', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-05-20 10:11:06', 1, NULL, NULL, NULL),
(57, 'Jonathan', 'Raso', 'Rios', '4424865389', '24136239e2930b6ed171ba8dcac9a0d2', 'tecnologia@idindustrial.com.mx', 'profile_pic_20240809_132544884.jpg', '244b4484dc164c76da8b0e4be9cba80d', 'ExponentPushToken[B1SvMnC0kQlPQfj_OC4ib7]', 0, 1, 2, '2024-05-24 16:48:44', 1, NULL, NULL, NULL),
(71, 'Antonio', 'Borrego', NULL, '6141190964', NULL, 'boma.mx@gmail.com', 'profile_pic.png', NULL, NULL, 320, 1, 8, '2024-05-30 11:22:26', 1, NULL, NULL, NULL),
(73, 'Gerardo', 'Gama', NULL, '4421388662', '827ccb0eea8a706c4c34a16891f84e7b', 'juanantonio.gamalois01@gmail.com', 'profile_pic.png', NULL, NULL, 30, 1, 8, '2024-06-21 09:42:24', 1, NULL, NULL, NULL),
(88, 'Dan Christopher', 'Raso', 'Balderas', '4423515156', '297de0c8d640a58e59685543463239ac', '2023337181@uteq.edu.mx', 'profile_pic.png', NULL, 'ExponentPushToken[Xn0kP8HI0z_F-nlAv8x4O0]', 0, NULL, 8, '2024-07-06 11:44:23', 1, NULL, NULL, NULL),
(89, 'Aaron', 'Flores', 'Rivera', '4424003965', '80b295e83093e2d76b6925de2a7082c0', 'tapiaaron66@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[5PVMiRELKrRWVIlzyUj4i7]', 0, NULL, 8, '2024-07-06 11:46:50', 1, NULL, NULL, NULL),
(93, 'Lilian', 'Lucaz Tapia', NULL, '4458394399', '326c4b47081cc4ef96c212f59462eb7d', 'lilian.tapia@gmail.com', 'profile2_pic_movil_20240804_011259762.png', NULL, 'ExponentPushToken[8ocJvDIYcThSbfEul0gXqA]', 34, NULL, 8, '2024-07-09 18:54:36', 1, NULL, 'cus_QRhG6dAt2fVWHs', NULL),
(99, 'Elias', 'Raso', NULL, '4421232735', '7d8db137ed2a4d63b82fa464a824dd33', 'eliasraso3@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[VEmGaXCreku6uU_iqkmB4z]', 30, NULL, 8, '2024-07-12 16:41:48', 1, NULL, 'cus_QSmnbKAVtZykTo', NULL),
(100, 'Joaquin', 'Morales', 'Martinez', '4424947989', NULL, 'joaquinmmtz1970@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-07-29 11:33:42', 1, NULL, NULL, NULL),
(101, 'Lizet', 'Olvera González', NULL, '4425851526', '897a79173f7f18e2ec8e8ad80607b67c', 'lizetolvera962004@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[uo58EYC7CdeWsz4BSPUsDk]', 0, NULL, 8, '2024-07-29 21:37:47', 1, NULL, NULL, NULL),
(104, 'Ernesto', 'Altamirano', NULL, '4423396945', NULL, 'ernesto@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-07-31 16:20:08', 1, NULL, NULL, NULL),
(113, 'Yad', 'Campos', NULL, '4191009773', '827ccb0eea8a706c4c34a16891f84e7b', 'campos@gmail.com', 'profile_pic.png', '44e2024cc2af0c7fa770d7592ce0e5de', 'ExponentPushToken[jTeo0yMAvY8XqXwlNMD5OW]', 0, NULL, 2, '2024-08-01 12:49:30', 1, NULL, 'cus_QaDZzrAv0RYb0o', NULL),
(114, 'Zaira', 'Silva', NULL, '4428368738', '827ccb0eea8a706c4c34a16891f84e7b', 'zagarsil.10@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[mY47hWKkbQb-SxGMpy4if9]', 0, NULL, 8, '2024-08-01 14:48:35', 1, NULL, 'cus_QaFUrL8aJuORa5', NULL),
(120, 'Elías', 'Raso', NULL, '4421232736', 'ccd98584f0fba67fbbe59336be51360b', 'eliasraso@hotmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[JS6lnHNYOrcejqud8g7mkN]', 0, NULL, 8, '2024-08-07 15:38:37', 3, NULL, 'cus_QcVed5y8fxadQ9', NULL),
(121, 'Layas', 'Ríos', NULL, '4421232737', '5764459f9c0bb64a30691e3da2f0475e', 'ellasrsso@hotmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[JS6lnHNYOrcejqud8g7mkN]', 0, NULL, 8, '2024-08-07 16:09:42', 1, NULL, 'cus_QcW931JbzQyXW7', NULL),
(125, 'Elias', 'Raso', NULL, '4434883466', '41e86d9148f537b51f4daf6351ef6f51', 'ilieraso21@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 6, '2024-08-07 17:13:14', 1, NULL, NULL, NULL),
(130, 'Pablo', 'Rojo', 'Calzada', '5513293638', '382b0f5185773fa0f67a8ed8056c7759', 'pablo_rojo@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-08-09 10:15:45', 1, NULL, NULL, NULL),
(131, 'Zaira', 'Silva', NULL, '4421417580', '273f0921ff86cb9f7e021ecfcc4cf4e0', 'zaigarasil.10@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[mY47hWKkbQb-SxGMpy4if9]', 0, NULL, 8, '2024-08-09 12:36:54', 1, NULL, 'cus_QdDA6Llh4STnU5', NULL),
(132, 'Jonathan', 'Raso', 'Rios', '4425986318', '827ccb0eea8a706c4c34a16891f84e7b', 'danraso@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 6, '2024-08-09 13:55:34', 1, NULL, NULL, NULL),
(133, 'Ian Alejandro', 'Raso', 'Balderas', '4422044182', '43d195dac7ec83898a3b0f357331cc64', 'balalejandro95@gmail.com', 'profile_pic.png', 'bef4984677d3ccda007a6f484cd86925', 'ExponentPushToken[QTzI8KGElSRvYm70oHwdZw]', 0, 3, 6, '2024-08-09 16:21:28', 1, NULL, NULL, NULL),
(134, 'Dan', 'Balderas', NULL, '4421541106', '9344abce66faadbeee0f8782013d7354', 'danraso@cecyteq.edu.mx', 'profile_pic.png', NULL, 'ExponentPushToken[88dMoUB-8g-T4XTauu9GvC]', 0, NULL, 8, '2024-08-09 17:32:32', 1, NULL, 'cus_QdHwzcV2vJ2kfR', NULL),
(135, 'Alejandro', 'Raso', NULL, '4423810010', '0b002f19825be058d39731c964c09293', 'alejandrorasobalderas@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[r7_jvhOio-3GtRMVmsUs1s]', 1, NULL, 8, '2024-08-09 17:33:01', 1, NULL, 'cus_QdHwbBdQBdnbgC', NULL),
(137, 'Hugo', 'Sánchez Raso', NULL, '4567891230', '0b002f19825be058d39731c964c09293', 'hola@impactosdigitales.com', 'profile_pic.png', NULL, 'ExponentPushToken[B1SvMnC0kQlPQfj_OC4ib7]', 0, NULL, 8, '2024-08-09 17:51:45', 1, NULL, 'cus_QdIF89zfLd1HRx', NULL),
(138, 'jorge', 'cortez', NULL, '4432273392', '931c977bd27b26062ac2749e723e4f46', 'hola62605@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[lumNzvG_TVW-V4P49v34Mq]', 0, NULL, 8, '2024-08-09 17:53:54', 1, NULL, 'cus_QdIHOxQw4BmOch', NULL),
(139, 'Mauricio', 'Medellin', NULL, '4425820159', '61da093708fa0930d4605b7520f823b9', 'maumedellin9@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[88dMoUB-8g-T4XTauu9GvC]', 4, NULL, 8, '2024-08-09 17:55:25', 1, NULL, 'cus_QdIJQs45QrUKMu', NULL),
(140, 'Andrés', 'Raso', NULL, '4422198567', 'f32b7cba1c46757e854c440dcf1099af', 'andy@impactosdigitales.com', 'profile_pic.png', NULL, 'ExponentPushToken[9BDcrCPuHhFoDehgm7DWuI]', 0, NULL, 8, '2024-08-10 11:29:56', 1, NULL, 'cus_QdZJlqfIhxWsv5', NULL),
(141, 'Janetzy', 'Garcia Alcantara', NULL, '4421083970', 'db52b107d7fc8257cff8fca22931f1aa', 'janerosas3105@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[MbCQNUPT8Fip_PAVRV5MTX]', 0, NULL, 8, '2024-08-10 21:16:22', 1, NULL, 'cus_QdimDkDmTKIRnm', NULL),
(143, 'Gustavo', 'Gomez', 'Aranda', '4424587205', '382b0f5185773fa0f67a8ed8056c7759', 'gustavo9515@msn.com', 'profile_pic.png', NULL, NULL, 230, 1, 8, '2024-08-12 18:19:48', 1, NULL, NULL, NULL),
(146, 'Catalina', 'Sanchez', NULL, '6181165645', '4d448def84985f27b06ce9b3b066f805', 'almacatalina76@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-08-15 10:42:17', 1, NULL, NULL, NULL),
(148, 'Dan', 'Raso', NULL, '4422222222', '7d8db137ed2a4d63b82fa464a824dd33', 'facturacion@impactosdigitales.com', 'profile_pic.png', NULL, 'ExponentPushToken[B1SvMnC0kQlPQfj_OC4ib7]', 0, NULL, 8, '2024-08-20 18:58:44', 1, NULL, 'cus_QhQoKYZRlggBsR', NULL),
(150, 'Axel', 'Aguilar', 'Aboytes', '4425859997', '7d8db137ed2a4d63b82fa464a824dd33', 'axaboytes11@gmail.com', 'profile2_pic_movil_20240822_133635106.png', NULL, 'ExponentPushToken[2ZNKQ0Me6PAJqi0rRDfHd1]', 0, 1, 6, '2024-08-21 12:11:13', 1, NULL, NULL, NULL),
(151, 'Emilio', 'Sanchez', NULL, '4421452933', '7d8db137ed2a4d63b82fa464a824dd33', 'emiliosj300@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[INNiVtHISIiwEniWp5YEPT]', 0, 1, 6, '2024-08-21 12:16:12', 1, NULL, NULL, NULL),
(152, 'Karla ', 'Raso', NULL, '4438572951', '7d8db137ed2a4d63b82fa464a824dd33', 'karlafelicia9@gmail.com', 'profile2_pic_movil_20250104_000712909.jpg', '6c68af46d8b5508adcd42f390d350b9d', 'ExponentPushToken[PBs0gPDfFD7fJhy3eFqY3e]', 0, 1, 6, '2024-08-21 12:18:45', 1, NULL, NULL, NULL),
(153, 'Raso', 'Arreola', NULL, '4433057518', '7d8db137ed2a4d63b82fa464a824dd33', 'KarlaGracielaCD12RA@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[PBs0gPDfFD7fJhy3eFqY3e]', 0, NULL, 8, '2024-08-21 13:27:57', 1, NULL, 'cus_QhihzazxqYgy7i', NULL),
(155, 'Deva', 'N/A', NULL, '4424471776', NULL, 'devamxqro@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-08-21 14:37:30', 1, NULL, NULL, NULL),
(156, 'Dunia', 'Castro', NULL, '7298421012', NULL, 'dunia@reclutamientoporredes.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-08-21 15:05:34', 1, NULL, NULL, NULL),
(157, 'Rubí', 'Muñoz', NULL, '0989138780', 'ac9b1029320b91073905f5ca91b74d8b', 'munozrubi246@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[b4nohwPlSSYlp7a5QVrMhD]', 0, NULL, 8, '2024-08-22 10:46:07', 1, NULL, 'cus_Qi3JPsETCYqNEL', NULL),
(158, 'Dan', 'R', 'Rios', '4427378001', '24136239e2930b6ed171ba8dcac9a0d2', 'erika.nemesio2002@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[F-5SbjPlQMAh8fToB43HFl]', 30, 1, 8, '2024-08-22 12:26:58', 1, NULL, NULL, NULL),
(159, 'Dan', 'Raso', NULL, '1234567891', '24136239e2930b6ed171ba8dcac9a0d2', 'hola@alphaedecanes.com', 'profile_pic.png', NULL, 'ExponentPushToken[B1SvMnC0kQlPQfj_OC4ib7]', 6, NULL, 8, '2024-08-23 11:39:13', 1, NULL, 'cus_QiROLXLcM9HxXx', NULL),
(160, 'Elias', 'Rios', 'Raso', '4421232732', '7d8db137ed2a4d63b82fa464a824dd33', 'eliasraso@gmail.com', 'profile_pic.png', 'fc3e0fbac370abe00ad6492dea513770', 'ExponentPushToken[JS6lnHNYOrcejqud8g7mkN]', 0, 1, 6, '2024-08-23 10:40:12', 1, NULL, NULL, NULL),
(161, 'Mariana', 'Puga', NULL, '4425551247', '1200ce2b56c2bd4258dacf36591a1126', 'maryydicpr@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[JaNNFlCWpky3icH28EvPjG]', 0, NULL, 8, '2024-08-24 21:01:05', 1, NULL, 'cus_QixgXM7fOYVkNY', NULL),
(162, 'Hector', 'Romero', ' Sanchez', '4427211353', '382b0f5185773fa0f67a8ed8056c7759', 'hgromeros@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-08-26 09:52:31', 1, NULL, NULL, NULL),
(163, 'Cesar Alejandro', 'Ovando', 'Rodriguez', '4422716396', '382b0f5185773fa0f67a8ed8056c7759', 'cesarovando_r@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-08-29 16:32:08', 1, NULL, NULL, NULL),
(164, 'Rene', 'Carrillo', 'Cruz', '4424661492', '382b0f5185773fa0f67a8ed8056c7759', 'cruzitorene@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-09-02 15:15:47', 1, NULL, NULL, NULL),
(165, 'Juan David', 'Estrada', 'Gomez', '9932873030', '382b0f5185773fa0f67a8ed8056c7759', 'juandavidestradagomez@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-09-02 17:41:55', 1, NULL, NULL, NULL),
(166, 'Marco Antonio', 'Cruz', 'Tovar', '4425023323', '382b0f5185773fa0f67a8ed8056c7759', 'marcocruz69@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-09-03 15:13:08', 1, NULL, NULL, NULL),
(167, 'yad', 'Campos', NULL, '4191009774', '827ccb0eea8a706c4c34a16891f84e7b', 'cam68d@gmail.com', 'profile_pic.png', NULL, 'undefined', 0, NULL, 8, '2024-09-03 16:49:13', 1, NULL, 'cus_Qmdsu5QBOIThhc', NULL),
(168, 'Rocio', 'Lagunas', NULL, '9611320814', '382b0f5185773fa0f67a8ed8056c7759', 'lagunasrocio29@gmail.com', 'profile_pic.png', NULL, NULL, 85, 1, 8, '2024-09-03 17:55:27', 1, NULL, NULL, NULL),
(169, 'Jorge Horacio', 'Olalde', 'Bravo', '7202910482', '382b0f5185773fa0f67a8ed8056c7759', 'jorge.olalde69@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-09-04 13:24:29', 1, NULL, NULL, NULL),
(170, 'Moises', 'Aguas', 'Aldana', '3314485567', '382b0f5185773fa0f67a8ed8056c7759', 'moises.aguas.aldana@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-09-05 12:46:00', 1, NULL, NULL, NULL),
(171, 'Marcos', 'Cerón', 'Castro', '4423218202', '382b0f5185773fa0f67a8ed8056c7759', 'marcosceroncastro@gmail.com ', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-09-12 16:30:00', 1, NULL, NULL, NULL),
(172, 'Ignasi', 'Puigdollers', 'Llovet', '5545697326', 'ec3ddcc18ba64f363fa8c925ad303fcd', 'ipllovet@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-09-14 12:26:26', 1, NULL, NULL, NULL),
(173, 'Yoshimi', 'Angulo', 'Katsuda', '6624642817', 'c4ca4238a0b923820dcc509a6f75849b', 'yoshimiakat@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-09-14 12:55:20', 1, NULL, NULL, NULL),
(174, 'Nohemi ', 'Garcia', NULL, '4731130875', NULL, 'nogr90@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-09-14 13:21:25', 1, NULL, NULL, NULL),
(175, 'Daniel', 'Joaquin', NULL, '4423228883', 'd3990dbc20196409e5f02f5a146276a3', 'dannvj@gmail.com', 'profile_pic.png', NULL, 'undefined', 0, NULL, 8, '2024-09-16 20:34:54', 1, NULL, 'cus_QrZSjq5VRpLNtL', NULL),
(176, 'Josue', 'Medellin', NULL, '4428156116', '9a4c3d03627876fb486754fbea290eda', 'medellinjosue29@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[88dMoUB-8g-T4XTauu9GvC]', 0, NULL, 8, '2024-09-17 18:10:49', 1, NULL, 'cus_QruM3KVoYAFfSj', NULL),
(177, 'Denisse Estefania', 'Rodriguez', 'Escobar', '4427789818', NULL, 'denisserodriguezescobar@outlook.es', 'profile_pic.png', NULL, NULL, 165, 1, 8, '2024-09-18 14:02:07', 1, NULL, NULL, NULL),
(178, 'Ivan Rafael', 'Espinola', NULL, '4151563048', '382b0f5185773fa0f67a8ed8056c7759', 'irespinola@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-09-19 10:37:03', 1, NULL, NULL, NULL),
(179, 'Jose', 'Gonzalez', NULL, '4427514223', 'cdd5fb7e860a095beaaa417a39f9b9e0', 'jose1083@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[1dLj2iGPBZ6Dq-TJYkfdrA]', 0, NULL, 8, '2024-09-22 11:32:28', 1, NULL, 'cus_Qtg4FoTrLKb7Su', NULL),
(180, 'Roman ', 'Navarro ', NULL, '4423442675', NULL, 'rnav007@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-09-23 18:23:36', 1, NULL, NULL, NULL),
(181, 'Oscar Gabriel ', 'Benitez', 'Ambriz', '5585518323', '382b0f5185773fa0f67a8ed8056c7759', 'oscarbenam.234@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-09-26 13:32:28', 1, NULL, NULL, NULL),
(182, 'Linda', 'Estrella', NULL, '4495438487', '382b0f5185773fa0f67a8ed8056c7759', 'lindaestrellazc@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-09-26 14:36:01', 1, NULL, NULL, NULL),
(183, 'Adan ', 'Martinez', NULL, '4427512528', '382b0f5185773fa0f67a8ed8056c7759', 'queretarocompresores@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-10-02 15:30:34', 1, NULL, NULL, NULL),
(184, 'Pitsa', 'Industriales', NULL, '4424440599', '382b0f5185773fa0f67a8ed8056c7759', 'janet.resendiz@pitsamex.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-10-03 16:36:48', 1, NULL, NULL, NULL),
(185, 'Marco', 'Castillo', NULL, '4421851793', '382b0f5185773fa0f67a8ed8056c7759', 'macgestoria@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-10-04 10:20:13', 1, NULL, NULL, NULL),
(186, 'Juan Francisco', 'Escobedo Flores', NULL, '4421060025', '4b6ee5a19249a026979f24d04214326f', 'jfescobedo@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[8lgF6xGCbZzW6IfKUjTFjq]', 0, NULL, 8, '2024-10-05 11:33:34', 1, NULL, 'cus_QyY1b0m1xhWThq', NULL),
(188, 'Jesus', 'Garcia', 'Montes', '4423590353', '382b0f5185773fa0f67a8ed8056c7759', 'jesgarmon@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-10-07 15:19:02', 1, NULL, NULL, NULL),
(190, 'Alfonso Ivan', 'Morales', 'Romero', '4271094024', '382b0f5185773fa0f67a8ed8056c7759', 'alfonsomoba@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-10-09 13:01:20', 1, NULL, NULL, NULL),
(191, 'Eduardo', 'Eduardo Jaimes', NULL, '3595464995', '827ccb0eea8a706c4c34a16891f84e7b', 'eduardo@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[AP9pkXFn7R3o8UN55wkwN2]', 0, NULL, 8, '2024-10-10 12:30:35', 1, NULL, 'cus_R0R42RrH0xW6Gz', NULL),
(192, 'Luis', 'Lopez', 'Suarez', '4461422190', '827ccb0eea8a706c4c34a16891f84e7b', 'luis.ls2208z@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-10-12 10:03:12', 1, NULL, NULL, NULL),
(193, 'Osvaldo', 'Ugalde', NULL, '4424222392', '382b0f5185773fa0f67a8ed8056c7759', 'oswagcruz@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-10-21 13:21:59', 1, NULL, NULL, NULL),
(194, 'Diego', 'Trejo', NULL, '4481279253', '382b0f5185773fa0f67a8ed8056c7759', 'diegodx_96@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-10-22 11:42:11', 1, NULL, NULL, NULL),
(195, 'Maria', 'Medrano', NULL, '4422583760', '382b0f5185773fa0f67a8ed8056c7759', 'gmedranomar@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-10-23 10:28:05', 1, NULL, NULL, NULL),
(196, 'Erick', 'Lopez', 'Moreno', '4432344356', '12bb89a751743959a4c69fcc292a3efe', 'erick@gmail.com', 'profile_pic.png', '6bc393c9eb08d4a1faab0ad09f87786b', NULL, 0, NULL, 2, '2024-10-23 13:11:42', 1, NULL, NULL, NULL),
(197, 'Luna', 'Aguilar', 'Sanchez', '4437289100', 'e2fb30683ccecdcac77c95380c0e541b', 'luna@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 3, '2024-10-23 13:13:32', 1, NULL, NULL, NULL),
(198, 'Alicia', 'Ocampo', 'Figueroa', '5363728909', 'a87cbe23cfd71c778e464008e7d4c4cf', 'alicia@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 4, '2024-10-23 13:15:23', 1, NULL, NULL, NULL),
(199, 'Denise', 'Trinidad', 'Sanchez', '3348974658', '491d437b14193fb6010493da1dc89b41', 'denise@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 5, '2024-10-23 13:16:28', 1, NULL, NULL, NULL),
(200, 'Ismael', 'Mendoza', 'Perez', '4532456789', '178eb8f95977070e432befa02a65b235', 'ismael@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 6, '2024-10-23 13:17:51', 1, NULL, NULL, NULL),
(201, 'Fernando', 'Zaragoza', 'Lopez', '6675434567', '16ab304edd0d3b18e204c01f7c356d5a', 'fer@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 7, '2024-10-23 13:18:46', 1, NULL, NULL, NULL),
(202, 'Edit', 'Gregorio', 'Sanchez', '7876589098', '024ff6c81944a19d43cf6652794c5565', 'edit@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-10-23 13:19:33', 1, NULL, NULL, 2),
(225, 'Eduardo', 'Guzman', NULL, '9611560377', '827ccb0eea8a706c4c34a16891f84e7b', 'laloguzmanjin21@outlook.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-10-28 13:38:59', 1, NULL, NULL, 3),
(226, 'Juan Jose', 'Vega', NULL, '4421222137', '827ccb0eea8a706c4c34a16891f84e7b', 'johnar100@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-10-31 14:24:00', 1, NULL, NULL, 1),
(227, 'Norma', 'Valdez', 'Perez', '6391170569', '24136239e2930b6ed171ba8dcac9a0d2', 'opomontes@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-11-01 12:05:27', 1, NULL, NULL, 1),
(228, 'Jhony', 'Cervantes', NULL, '4424767422', '5b4cad2a5fbd117142da5d4aad9b86fa', 'juan@freightryt.com', 'profile_pic.png', NULL, 'undefined', 0, NULL, 8, '2024-11-06 11:30:20', 1, NULL, 'cus_RAY916PI01Cut6', NULL),
(229, 'Roberto', 'Palancares', NULL, '4422260321', '827ccb0eea8a706c4c34a16891f84e7b', 'rpalancares@compotel.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-11-07 17:18:10', 1, NULL, NULL, 6),
(230, 'Gerardo', 'Saucedo', NULL, '8447628618', '827ccb0eea8a706c4c34a16891f84e7b', 'gerasaucedo.main@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-11-08 09:28:35', 1, NULL, NULL, 1),
(231, 'Gabriel ', 'Perez', NULL, '4422558253', '827ccb0eea8a706c4c34a16891f84e7b', 'g_arquitectos@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-11-11 10:57:15', 1, NULL, NULL, 6),
(232, 'Alejandro', 'Alcantara', NULL, '4421604030', '827ccb0eea8a706c4c34a16891f84e7b', 'alejandro@piedramuda.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-11-12 16:57:23', 1, NULL, NULL, 6),
(233, 'Eduardo Daniel ', 'Resendiz', 'Megia', '4427505093', '827ccb0eea8a706c4c34a16891f84e7b', 'danresendiz7@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2024-11-12 18:56:18', 1, NULL, NULL, 3),
(234, 'Jorge ', 'Alcocer', NULL, '4421578874', '827ccb0eea8a706c4c34a16891f84e7b', 'jhas_80@gmail.com', 'profile_pic.png', NULL, NULL, 105, 1, 8, '2024-11-13 18:28:40', 1, NULL, NULL, 3),
(245, 'Vianey', 'Ramos ', NULL, '5518591397', '827ccb0eea8a706c4c34a16891f84e7b', 'rrhh@desacaf.com.mx', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-11-14 18:47:35', 1, NULL, NULL, 2),
(251, 'Mauricio', 'Alvarez', NULL, '4422076140', '827ccb0eea8a706c4c34a16891f84e7b', 'mauricio@mg-arquitectos.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-11-19 17:31:48', 1, NULL, NULL, 6),
(252, 'Gabriel ', 'Espinoza', NULL, '4421489889', '827ccb0eea8a706c4c34a16891f84e7b', 'gabriel.espinoza@suajesyempaques.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-11-20 12:02:22', 1, NULL, NULL, 6),
(253, 'Luka', 'Méndez', NULL, '4423695823', '827ccb0eea8a706c4c34a16891f84e7b', 'luka@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[f0hYYePoPevBjdhB0ceqUh]', 0, NULL, 8, '2024-11-21 09:05:47', 1, NULL, 'cus_RG8DIYDTuXMezl', 6),
(254, 'Angel ', 'Rubin ', 'de la fuente', '4423325320', 'cb179972bc89efc57e086e52401a5df4', 'rubinangel1972@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-11-21 13:20:12', 1, NULL, NULL, 1),
(255, 'Erika', 'Nemesio', NULL, '7224172248', 'afaf35e1e8084cf7a2505b9d512dcaff', 'erika2@gmail.com', 'profile2_pic_movil_20241125_131706941.jpg', NULL, 'ExponentPushToken[kE87JMBEFq7ewJkFLLTVK8]', 0, NULL, 8, '2024-11-25 13:16:43', 1, NULL, 'cus_RHhAJ6yJkUCAex', 1),
(256, 'Isaura Genoveva', 'Gonzalez', 'Rincon', '4421707717', '5bb81e4d5e9622e29d035b00eb040985', 'isagonzalez6515@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-11-26 16:38:16', 1, NULL, NULL, 3),
(257, 'Gabriela', 'Jauregi', NULL, '4426122750', '827ccb0eea8a706c4c34a16891f84e7b', 'rgabyjr17@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-11-28 13:38:17', 1, NULL, NULL, 1),
(258, 'Felipe ', 'Hernadez', 'Ramirez', '4427761401', '827ccb0eea8a706c4c34a16891f84e7b', 'felipehdz260568.fh@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-11-28 17:03:05', 1, NULL, NULL, 1),
(259, 'Pepe', 'Papos', NULL, '4423336666', '533986c30d9bd9b9fafa491999576dd5', 'pepe@papos.com', 'profile2_pic_movil_20241128_204655101.jpeg', NULL, 'ExponentPushToken[mXcs_gPQUtczEzJRzxqHDJ]', 0, NULL, 8, '2024-11-28 20:40:22', 1, NULL, 'cus_RIw0TP95QYY4vJ', 3),
(260, 'Alfonso ', 'Lopez', NULL, '4421412119', '827ccb0eea8a706c4c34a16891f84e7b', 'alfonsolopez.asesorinbursa@gmail.com', 'profile_pic.png', NULL, NULL, 185, 1, 8, '2024-11-29 12:16:59', 1, NULL, NULL, 6),
(261, 'Jose Buenaventura', 'Negrete ', 'Briano', '4443990644', '827ccb0eea8a706c4c34a16891f84e7b', 'venturabriano@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-12-03 18:52:00', 1, NULL, NULL, 6),
(262, 'Juan', 'Lopez', NULL, '4423123456', '827ccb0eea8a706c4c34a16891f84e7b', 'uno@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[Sj_j4DLumruoCTrBEx8-YF]', 0, NULL, 8, '2024-12-10 08:11:27', 1, NULL, 'cus_RNEdg9rFy3viwH', 3),
(263, 'Gonzalo', 'Alvarez Zerecero', NULL, '4422010822', '4c0bb1c0d51980c57fa5c6b2b3f9493a', 'gonzoaz1@aol.com', 'profile_pic.png', NULL, 'ExponentPushToken[bvHA-pKYsKiavhn1avefee]', 0, NULL, 8, '2024-12-11 13:44:28', 1, NULL, 'cus_RNhEyZPeSHDFsU', 6),
(264, 'Monica', 'San Agustin', NULL, '4425754075', '827ccb0eea8a706c4c34a16891f84e7b', 'sanagustinmonica@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-12-16 17:49:39', 1, NULL, NULL, 6),
(265, 'Oscar', 'Hernandez', 'Ugalde', '4428664174', '827ccb0eea8a706c4c34a16891f84e7b', 'ohernandez3105@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-12-18 15:09:25', 1, NULL, NULL, 1),
(266, 'Emilio', 'Salgado', 'Gonzalez', '6673733723', 'a254fa6be099053a25a2dfd95d89b834', 'esago001@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-12-21 11:30:30', 1, NULL, NULL, 1),
(267, 'Gloria Guadalupe', 'Garcia', 'Segundo', '4423207565', '9c6d4762ca89111375552db0cd267d05', 'ggg2do@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-12-21 11:55:37', 1, NULL, NULL, 6),
(268, 'Fernando', 'Nuñez', 'Urquiza', '4423151756', 'e10adc3949ba59abbe56e057f20f883e', 'FNUNEZ@ITESM.COM', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2024-12-25 12:24:25', 1, NULL, NULL, 1),
(269, 'Mauricio', 'Lopez', 'Sosa', '4422056214', 'a254fa6be099053a25a2dfd95d89b834', 'chiquimls45@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-01-02 09:56:09', 1, NULL, NULL, 6),
(270, 'Abraham', 'Ramirez', 'Casillas', '7713960004', '827ccb0eea8a706c4c34a16891f84e7b', 'abrahamcasillas999@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-01-02 12:53:06', 1, NULL, NULL, 1),
(271, 'Jose Luis', 'Hernandez', NULL, '4422301907', '827ccb0eea8a706c4c34a16891f84e7b', 'control@cp-consultoria.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-01-09 12:59:36', 1, NULL, NULL, 1),
(272, 'Juan Gabriel', 'Ramirez', 'Alvarez', '4421200307', '827ccb0eea8a706c4c34a16891f84e7b', 'eypqro@yahoo.com.mx', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-01-13 10:56:59', 1, NULL, NULL, 1),
(273, 'Francisco', 'Reyes', 'Mendoza', '4422376832', '61bd355a59953fa02a837b5e6accfdb0', 'pako_reyes@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-01-15 14:18:36', 1, NULL, NULL, 6),
(274, 'Raimundo', 'Dominguez', 'Mondragon', '4611882371', '827ccb0eea8a706c4c34a16891f84e7b', 'ray.rayam1962@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-01-16 11:00:16', 1, NULL, NULL, 6),
(275, 'Govanna', 'Estrada', 'Perez', '4425610160', 'a254fa6be099053a25a2dfd95d89b834', 'Jeniffer.estrada@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-01-21 12:05:02', 1, NULL, NULL, 6),
(276, 'Diana', 'Sanchez', NULL, '4422362454', 'a254fa6be099053a25a2dfd95d89b834', 'sanchez.aurora99@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-01-22 13:24:11', 1, NULL, NULL, 6),
(277, 'Alejandro', 'De Alba', NULL, '3951020391', '827ccb0eea8a706c4c34a16891f84e7b', 'alejandrodealba2@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-01-23 13:13:02', 1, NULL, NULL, 1),
(278, 'Diego', 'Quezada', 'A', '2283066569', 'a254fa6be099053a25a2dfd95d89b834', 'quezadacoloradodiego@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-01-25 14:21:19', 1, NULL, NULL, 1),
(279, 'Lalo', 'Lao', NULL, '6439799797', '827ccb0eea8a706c4c34a16891f84e7b', 'lalo@example.com', 'profile_pic.png', NULL, 'ExponentPushToken[F-5SbjPlQMAh8fToB43HFl]', 0, NULL, 8, '2025-01-27 13:06:35', 1, NULL, 'cus_RfIEVux7hfa5r0', 1),
(280, 'victor angel ', 'Garcia ', 'Lopez', '4461392147', 'bef5a41b85be3494fb737f27347b55e9', 'victor.garcia@lcv.mx', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-01-30 11:02:45', 1, NULL, NULL, 1),
(281, 'SERGIO', 'MORTERA ', 'SANCHEZ ', '4427556181', '827ccb0eea8a706c4c34a16891f84e7b', 'sergio.mortera02@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-02-04 11:47:30', 1, NULL, NULL, 3),
(282, 'JESUS ', 'VEGA ', 'SANCHEZ ', '4423275502', '827ccb0eea8a706c4c34a16891f84e7b', 'jvsvega@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-02-04 17:11:42', 1, NULL, NULL, 1),
(283, 'Francisco ', 'Juárez', NULL, '5539791581', '22e739024463422dc5626482e8e1c9c9', 'fcoalbertojs.22@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-02-06 19:17:53', 1, NULL, NULL, 3),
(284, 'BRENDA ', 'CARBAJAL', 'DELGADO', '5548802968', '827ccb0eea8a706c4c34a16891f84e7b', 'byaproma.bc@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-02-07 13:03:19', 1, NULL, NULL, 3),
(285, 'VALENTIN ', ' BERMUDEZ ', 'GARCIA', '9581305891', '827ccb0eea8a706c4c34a16891f84e7b', 'valentinbermudez2004@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-02-10 11:58:13', 1, NULL, NULL, 1),
(286, 'Salvador', 'Rodriguez', 'Rodriguez', '4423942582', '827ccb0eea8a706c4c34a16891f84e7b', 'csrodriguezj2@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-02-14 15:34:05', 1, NULL, NULL, 3),
(287, 'Ricardo ', 'Notario', 'Garcia', '4422393808', '827ccb0eea8a706c4c34a16891f84e7b', 'ricardo.notario.garcia@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-02-17 14:25:32', 1, NULL, NULL, 1),
(288, 'Jesus ', 'Ramirez', 'RA', '4481204232', '827ccb0eea8a706c4c34a16891f84e7b', 'jramirez314159@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-02-18 11:06:44', 1, NULL, NULL, 1),
(289, 'Rodrigo', 'Fájer', NULL, '4426080024', 'de8ff1756c20b9c1f43dcaca4350803c', 'rfajerg@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[Pdd98BF4Bw-1XrHoJ90zxE]', 0, NULL, 8, '2025-02-18 12:27:32', 1, NULL, 'cus_RnWZb8KKcbRMyv', NULL),
(290, 'Yunuen', 'Álvarez', NULL, '4426570031', '8ec7d04f26717b2d31ec855be562bfb3', 'aferyun@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[F6tgZQBex56AM7RKNETuuu]', 0, NULL, 8, '2025-02-18 13:59:48', 1, NULL, 'cus_RnY3RYYAOoNnBY', 4),
(291, 'Raymundo ', 'Olvera', 'Olvera', '7333372374', '827ccb0eea8a706c4c34a16891f84e7b', 'gros9795@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-02-20 10:18:12', 1, NULL, NULL, 3),
(292, 'Edith', 'Uvaldo', NULL, '4461012903', '827ccb0eea8a706c4c34a16891f84e7b', 'uvaldoguerreroedith@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-02-25 12:10:37', 1, NULL, NULL, 1),
(293, 'Adrian', 'Tirado', NULL, '5624738652', '827ccb0eea8a706c4c34a16891f84e7b', 'adrian.tirado.ortega@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-02-25 13:34:34', 1, NULL, NULL, 1),
(294, 'Alejandra', 'Terrazas', NULL, '4423961263', '827ccb0eea8a706c4c34a16891f84e7b', 'estudio.aterrazas@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-03-06 11:42:24', 1, NULL, NULL, 6),
(295, 'Puto', 'Puto', NULL, '1234567819', '661ea02683f3335cfeb16ffdc28bc3f1', 'puto@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[IYkgdvB0v-hs0jfJ5wbkW9]', 0, NULL, 8, '2025-03-06 20:52:55', 1, NULL, 'cus_RteKjbh3qEIpdn', 1),
(296, 'Jorge Luis', 'Martinez', NULL, '4423912572', '827ccb0eea8a706c4c34a16891f84e7b', 'jorge.martinez@maqma-cnc.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-03-07 14:10:11', 1, NULL, NULL, 6),
(297, 'Abril ', 'Nuñez', NULL, '6181714341', '827ccb0eea8a706c4c34a16891f84e7b', 'abrilnuha14@outlook.es', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-03-07 15:50:19', 1, NULL, NULL, 3),
(298, 'Sebastian ', 'Rivera', NULL, '2293238732', 'db7c9bee593ecf9a640b0408022fb64d', 'sebasriver2006@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-03-10 16:00:31', 1, NULL, NULL, 1),
(299, 'Daniel', 'Arteaga', NULL, '4421762388', '827ccb0eea8a706c4c34a16891f84e7b', 'maqmoldprecisiom@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-03-25 13:52:55', 1, NULL, NULL, 6),
(300, 'Angel ', 'Mellado', NULL, '8325896277', '827ccb0eea8a706c4c34a16891f84e7b', 'amellados@yahoo.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-03-26 11:56:54', 1, NULL, NULL, 6),
(301, 'Javier', 'Calderon', NULL, '4424380318', '827ccb0eea8a706c4c34a16891f84e7b', 'javiercalderon4556@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-03-27 12:31:15', 1, NULL, NULL, 3),
(302, 'Hilarios ', 'Salazar', 'Martinez', '4424733243', '827ccb0eea8a706c4c34a16891f84e7b', 'hilariosalazarmtz_2103@hotmai.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-04-08 13:27:24', 1, NULL, NULL, 4),
(303, 'Emanuel ', 'Reyes ', 'Reynoso ', '4422260571', '827ccb0eea8a706c4c34a16891f84e7b', 'hud528@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-04-11 11:53:37', 1, NULL, NULL, 4),
(304, 'Tania ', 'Crespo', 'Damian', '4424385526', '827ccb0eea8a706c4c34a16891f84e7b', 'abriendoespaciosqro@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-04-15 16:21:07', 1, NULL, NULL, 6),
(305, 'Jorge', 'Piña', 'Garcia', '4428183639', 'a254fa6be099053a25a2dfd95d89b834', 'jorge.pinagrc@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-04-21 14:02:28', 1, NULL, NULL, 3),
(306, 'SUSANA ', 'AGUILAR', 'BOCANEGRA', '4421684721', '827ccb0eea8a706c4c34a16891f84e7b', 'susana.aguilar.1483@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-04-23 10:04:11', 1, NULL, NULL, 3),
(307, 'Thomas', 'Thomas', NULL, '8590205929', '827ccb0eea8a706c4c34a16891f84e7b', 'thomascariah@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-04-25 13:02:31', 1, NULL, NULL, 4),
(308, 'Uno', 'Dos', NULL, '4427243742', 'e10adc3949ba59abbe56e057f20f883e', 'ubaldoaviles1@gmail.com', 'profile_pic.png', NULL, 'undefined', 0, NULL, 8, '2025-04-26 14:51:15', 1, NULL, 'cus_SCe2tPsJzAqWTL', 2),
(309, 'Aron ', 'Gomez', 'Silva', '4428490564', '827ccb0eea8a706c4c34a16891f84e7b', 'ralegomezsilva@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-04-28 10:19:59', 1, NULL, NULL, 6),
(310, 'Derek alexis', 'Martinez Vicencio', NULL, '4422556221', 'a291a130a0010bc9d491ef15b068f2ac', 'soplanucas20000@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[V5N4bAPu_8gTyIPQDhzLfl]', 0, NULL, 8, '2025-04-30 06:05:47', 1, NULL, 'cus_SE0TFb6aXPlrFF', 1),
(311, 'Isabela', 'Urquiza', NULL, '6197059807', '827ccb0eea8a706c4c34a16891f84e7b', 'isaurquiza7@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-05-05 13:44:13', 1, NULL, NULL, 6),
(312, 'MARIA GORETTI', 'MORALES ', 'OLMOS', '4426068330', 'd784f35125c6ee090ad0437f64480c88', 'gorettimorales1005@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 3, '2025-05-06 17:13:42', 1, NULL, NULL, 3),
(313, 'ADDISON ', 'CASTILLO ', 'RAMIREZ', '4421233655', 'e10adc3949ba59abbe56e057f20f883e', 'geladdiqueretaroo@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-05-07 13:08:15', 1, NULL, NULL, 6),
(314, 'Alejandra ', 'Acosta ', 'Alvarez ', '4421687833', '827ccb0eea8a706c4c34a16891f84e7b', 'alea3140@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-05-13 10:08:10', 1, NULL, NULL, 3),
(315, 'Edwin', 'Lopez', 'Salinas', '4427103457', '827ccb0eea8a706c4c34a16891f84e7b', 'edls.pibil@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-05-14 15:09:21', 1, NULL, NULL, 6),
(316, 'divid', 'cervantes', 'amaya', '4448294457', '827ccb0eea8a706c4c34a16891f84e7b', 'reefdv@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-05-14 15:34:49', 1, NULL, NULL, 1),
(317, 'Bruno', 'Lopez de la Cruz', NULL, '4461421308', 'a1343efe1eb65a94ec51a1d247ac04d0', 'brunixld@outlook.com', 'profile_pic.png', NULL, 'undefined', 0, NULL, 8, '2025-05-20 09:46:30', 1, NULL, 'cus_SLYYwHmOiVXreN', 6),
(318, 'Monse', 'Olguín', NULL, '4425513553', '45ac0ce246ab4c47c8aa3a8b546aaa23', 'natsukitheracoon@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[2WnbItKU_QGBGXhuknzS_y]', 0, NULL, 8, '2025-05-20 11:09:34', 1, NULL, 'cus_SLZt3BP5m6xTzs', 1),
(319, 'Vivi ', 'Hoyos ', 'Hoyos ', '4421286639', '827ccb0eea8a706c4c34a16891f84e7b', 'vivihoyos23@hotgmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-05-20 12:53:41', 1, NULL, NULL, 2),
(320, 'Hector ', 'lopez ', 'Rosares ', '2221770840', '827ccb0eea8a706c4c34a16891f84e7b', 'herctorrolo@live.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-05-22 16:16:31', 1, NULL, NULL, 1),
(321, 'Teseq ', 'David ', 'Barrios ', '4421067763', '827ccb0eea8a706c4c34a16891f84e7b', 'recepcion@teseq.com.mx', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-05-28 13:11:21', 1, NULL, NULL, 1),
(322, 'Jorge ', 'Gomez ', 'Gomez ', '2241402915', '827ccb0eea8a706c4c34a16891f84e7b', 'jorge88on@me.com', 'profile_pic.png', NULL, 'ExponentPushToken[5buupMCzYqeG4FnGnlsK3U]', 0, 3, 8, '2025-06-02 14:30:58', 1, NULL, NULL, 1),
(323, 'Javier', 'Sánchez Mendoza', NULL, '5517907155', 'dcda91109f60f6109154d237aaa37a2a', 'javibatman2@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[e1d3YVK6sv1z-NRRx2SgCr]', 0, NULL, 8, '2025-06-04 17:53:55', 1, NULL, 'cus_SRInMf6SqjtmRB', 1),
(324, 'Valeria ', 'Rodriguez', 'Sanchez', '4461176401', '46929bde003ef40b71aed948a26224a2', 'lleya.rodriguez.s@gmail.com', 'profile_pic.png', '3ba9407a4c511fe698600cd6d98b794a', NULL, 0, 1, 5, '2025-06-11 18:11:53', 1, NULL, NULL, 3),
(325, 'PROMOCIONES', 'INMOBILIARIAS', ' PASIEGAS', '4424121776', 'e10adc3949ba59abbe56e057f20f883e', 'facturaspasiegas@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-06-12 10:14:40', 1, NULL, NULL, 6),
(326, 'JUAN ', 'PABLO ', 'VALTIERRA ', '4424797458', 'a254fa6be099053a25a2dfd95d89b834', 'j.valtierra@grupoidearte.com.mx', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-06-17 10:51:34', 1, NULL, NULL, 1),
(327, 'Monserrath ', 'Perez ', 'Perez', '4422812584', 'a254fa6be099053a25a2dfd95d89b834', 'cedemonc@hotmeil.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-06-24 15:21:36', 1, NULL, NULL, 6),
(328, 'Juan Manuel ', 'Alarcon', NULL, '7445086075', '827ccb0eea8a706c4c34a16891f84e7b', 'juma911@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-07-02 16:43:45', 1, NULL, NULL, 3),
(329, 'francisco paul', 'Rios', NULL, '6699290524', '827ccb0eea8a706c4c34a16891f84e7b', 'paul_0503@hotmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[fScqitEFOYH9RrWNIAPeTq]', 0, 3, 8, '2025-07-07 16:49:12', 1, NULL, NULL, 6),
(330, 'Jesus ', 'Juarez', NULL, '7755934550', '827ccb0eea8a706c4c34a16891f84e7b', 'moderno77@live.com.mx', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-07-11 15:51:48', 1, NULL, NULL, 3),
(331, 'IRENE ', 'SANCHEZ ', 'SANCHES ', '4421608272', 'a254fa6be099053a25a2dfd95d89b834', 'calderonz_asociados@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-07-14 10:58:25', 1, NULL, NULL, 3),
(332, 'Antonio ', 'Sausedo ', 'Sausedo ', '4425495656', '827ccb0eea8a706c4c34a16891f84e7b', 'jasaucedo158@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-07-22 11:11:54', 1, NULL, NULL, 6),
(333, 'PC Rescue', 'Computacion', NULL, '4423454906', 'b7d5f153148d530064bb4b179b947349', 'facturacion@pcrescue.com.mx', 'profile_pic.png', NULL, NULL, 0, NULL, 8, '2025-07-23 01:10:58', 1, NULL, 'cus_SjOgMp6dBl2za3', 2),
(334, 'Carlos', 'Augosto', NULL, '4422049067', '827ccb0eea8a706c4c34a16891f84e7b', 'augosto19956619@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-07-28 12:58:30', 3, NULL, NULL, 6),
(335, 'Leonardo ', 'Maquina ', 'Maquina ', '4424465624', 'a254fa6be099053a25a2dfd95d89b834', 'leo_marq@yahu.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-07-29 11:50:41', 1, NULL, NULL, 4),
(336, 'Ignacio ', 'Saucedo ', 'Saucedo ', '6635433913', 'a254fa6be099053a25a2dfd95d89b834', 'ikb¿tbsaucedo@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-07-30 13:32:38', 1, NULL, NULL, 3),
(337, 'JOAQUIN ', 'SEVERIANO ', 'SEVERIANO ', '2292259329', '827ccb0eea8a706c4c34a16891f84e7b', 'joaquin@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-08-04 16:04:26', 1, NULL, NULL, 6),
(338, 'Donaciano ', 'Trejo ', 'Trejo ', '4421794807', 'a254fa6be099053a25a2dfd95d89b834', 'donaciano@gmai.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-08-05 11:22:43', 1, NULL, NULL, 4),
(339, 'Santiago', 'Chaparro', NULL, '4426231597', 'ffa24ba19f21f2eca31fe3c580b17a0e', 'santiago.chr880@gmail.com', 'profile_pic.png', NULL, 'ExponentPushToken[cHLuX0MBP-3YKr3a5cU1pr]', 0, NULL, 8, '2025-08-07 11:20:10', 1, NULL, 'cus_SpAt1CEVUehDC8', 1),
(340, 'PANELES ', 'SOLARES ', NULL, '4422049057', 'a254fa6be099053a25a2dfd95d89b834', 'contratosolar.jr@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-08-08 12:15:31', 1, NULL, NULL, 6),
(341, 'SINFOROSA ', 'CAFE ', NULL, '4423381914', 'a254fa6be099053a25a2dfd95d89b834', 'compras@sinforosacafe.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-08-19 15:59:54', 1, NULL, NULL, 6),
(342, 'Carlos ', 'Cruz', NULL, '4461394998', '827ccb0eea8a706c4c34a16891f84e7b', 'carlos.cruz@tryadd.mx', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-08-20 13:33:14', 1, NULL, NULL, 1),
(343, 'Fernando', 'Cortes', 'Aceves', '4427479430', 'a254fa6be099053a25a2dfd95d89b834', '1996.fernandocortes@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-09-01 16:13:43', 1, NULL, NULL, 1),
(344, 'Jair ', 'Sanchez', 'De lao', '5510023460', 'a254fa6be099053a25a2dfd95d89b834', 'sanchez.delao10@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-09-01 16:36:28', 1, NULL, NULL, 1),
(345, 'Luis ', 'Angel ', 'Magallon ', '4521967717', 'a254fa6be099053a25a2dfd95d89b834', 'luisangel1384@aulook.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-09-04 10:34:20', 1, NULL, NULL, 4),
(346, 'Jazmin', 'Monrroy ', 'Sanchez', '4423835934', '44a0aa088e063712e0c087fb523f0130', 'jazmin.monroys97@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-09-11 17:41:14', 1, NULL, NULL, 1),
(347, 'Sandra ', 'Sinforosa ', 'Cafe ', '4423814940', '25f9e794323b453885f5181f1b624d0b', 'dan.raso@idindustrial.com.mx', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-09-23 12:50:15', 1, NULL, NULL, 6),
(348, 'Javier', 'Barajas', 'Favela', '8714533601', '2ac32b801ac346feb97d69396a74e291', 'jbarajas@etel.org.mx', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-09-27 08:45:38', 1, NULL, NULL, 3),
(349, 'Jesus', 'Contreras', 'Hidalgo', '4462588929', '24136239e2930b6ed171ba8dcac9a0d2', 'jesusch.saga@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-09-30 18:58:11', 1, NULL, NULL, 3),
(350, 'Jorge Abraham', 'Castro', 'Varona', '2282120836', '7d8db137ed2a4d63b82fa464a824dd33', 'jacv32012@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-10-04 09:55:33', 1, NULL, NULL, 1),
(351, 'SUAJES ', 'Y ', 'EMPAQUES ', '4731346802', 'a254fa6be099053a25a2dfd95d89b834', 'SUAJESYEM@12GMAIL.COM', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-10-10 09:20:17', 1, NULL, NULL, 6),
(352, 'Rodolfo ', 'Bernal ', 'Banda ', '7151397900', '4d448def84985f27b06ce9b3b066f805', 'rod88bb@gmail.com ', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-10-17 09:16:55', 1, NULL, NULL, 6),
(353, 'Hideki', 'KATESUDAN', NULL, '6677511340', '827ccb0eea8a706c4c34a16891f84e7b', 'katsudahideki@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-10-17 15:21:34', 1, NULL, NULL, 6),
(354, 'Isrrael ', 'Gordoa ', 'Gordoa ', '5515991831', 'a254fa6be099053a25a2dfd95d89b834', 'liras123@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-10-20 15:14:25', 1, NULL, NULL, 3),
(355, 'Procoro ', 'Real ', 'Mansilla ', '4426893559', 'a254fa6be099053a25a2dfd95d89b834', 'procroro@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-10-21 09:25:31', 1, NULL, NULL, 6),
(356, 'Adrian', 'MONTERRUBIO ', 'MONTERRUBIO ', '5548224085', 'a254fa6be099053a25a2dfd95d89b834', 'monterubir@gmail.com ', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-10-24 13:26:51', 1, NULL, NULL, 6),
(357, 'Pamela ', 'Vallejo ', 'Vallejo ', '4422197882', 'a254fa6be099053a25a2dfd95d89b834', 'vallejo@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-10-28 10:31:22', 1, NULL, NULL, 4),
(358, 'Estefanía ', 'Ramirez', 'Salas', '4421800032', 'c6588f27c96a0568c655ac6a1ff978d4', 'direcciongeneral@artehestia.com.mx', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-11-15 17:17:21', 1, NULL, NULL, 1),
(359, 'Sergio Antonio ', 'Ferro', 'Sotomayor', '4426792932', '827ccb0eea8a706c4c34a16891f84e7b', 'contacto.marag@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-11-17 14:28:37', 1, NULL, NULL, 6),
(360, 'Jonathan', 'Garcia', NULL, '4424523001', 'b7e3ce73501ed8ffd9a4651d06fdfcdf', 'onagargar2006@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-11-26 12:22:37', 1, NULL, NULL, 1),
(361, 'Julio Cesar ', 'Aguillón', NULL, '4426545606', '827ccb0eea8a706c4c34a16891f84e7b', 'jaguillon262@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-12-08 15:28:24', 1, NULL, NULL, 3),
(362, 'Valeria', 'Salinas', 'Garcia', '7731200373', 'b72da47ca4ebd92f08555a1ee34df640', 'valeriasalinas979@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-12-08 16:20:07', 1, NULL, NULL, 6),
(363, 'ANA ', 'CAMILA ', 'URIBE ', '4427498038', '827ccb0eea8a706c4c34a16891f84e7b', 'ANA@URI.COM.,MX', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-12-11 12:26:09', 1, NULL, NULL, 1),
(364, 'Joonathan Dan', 'Vainstein', 'Sescovich', '4422641387', '00a09ecef3ca7bfe2defc90e31c814e0', 'Jdvainstein@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2025-12-12 11:10:06', 1, NULL, NULL, 6),
(365, 'Mauricio Javier', 'Lopez', 'Alvarez', '4422651585', 'a254fa6be099053a25a2dfd95d89b834', 'maulopez@montacargasls.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2025-12-27 12:30:57', 1, NULL, NULL, 6),
(366, 'Jorge ', 'Maldonado ', 'Maldonado', '5525050366', 'a254fa6be099053a25a2dfd95d89b834', 'jamb16_83@yaju.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-01-05 11:55:52', 1, NULL, NULL, 6),
(367, 'Santiago', 'Peralta', 'Huerta', '4428677273', 'dcf9f6910d07d116d15ddaf337a9bb49', 'santipehuerta@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2026-01-08 13:54:56', 1, NULL, NULL, 6),
(368, 'Paola ', 'Banda ', 'Banda ', '4421818813', 'a254fa6be099053a25a2dfd95d89b834', 'bandapao77@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-01-09 13:13:41', 1, NULL, NULL, 6),
(369, 'Claudia', 'Carrete', NULL, '4422264098', 'dcf9f6910d07d116d15ddaf337a9bb49', 'carrete@prodigy.net.mx', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-01-17 13:58:40', 1, NULL, NULL, 3),
(370, 'Alejandro', 'Alvarez', 'A', '4191296263', 'a254fa6be099053a25a2dfd95d89b834', 'alvares@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-02-03 09:57:14', 1, NULL, NULL, 4),
(371, 'Omar', 'Peña', 'Garcia', '4423278452', 'a254fa6be099053a25a2dfd95d89b834', 'contabilidad@dirmex.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-02-11 17:02:34', 1, NULL, NULL, 6),
(372, 'Maria', 'Acosta ', NULL, '4424133607', '8328ecc4afc7f9c44f689e3badabfec6', 'acostalugomary55@gmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2026-02-13 11:43:37', 1, NULL, NULL, 2),
(373, 'Benyose', 'Aparicio ', 'Espinosa ', '4421605889', '827ccb0eea8a706c4c34a16891f84e7b', 'epinosa@gmial .com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-02-18 14:09:44', 1, NULL, NULL, 1),
(374, 'Nurit ', 'Chaves ', 'Chaves ', '7713069136', 'a254fa6be099053a25a2dfd95d89b834', 'chaves@gmail.com ', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-02-25 12:18:07', 1, NULL, NULL, 1),
(375, 'Monica ', 'Meza ', 'Meza', '4424120591', '827ccb0eea8a706c4c34a16891f84e7b', 'meza.@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-03-09 10:53:00', 1, NULL, NULL, 1),
(376, 'Saul', 'Resendiz', 'Chavez', '4141042489', 'a254fa6be099053a25a2dfd95d89b834', 'saulrecha57007@outlook.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-03-11 18:07:56', 1, NULL, NULL, 1),
(377, 'Antonio', 'Balderas', 'Noaplica', '4422049383', 'faaa214e417b1c1182f25acada556ca9', 'tonyjavo@hotmail.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2026-03-18 10:19:11', 1, NULL, NULL, 6),
(378, 'Violeta ', 'Mejia ', 'Mejia ', '4421220159', '827ccb0eea8a706c4c34a16891f84e7b', 'mja@gamil.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-03-24 13:41:25', 1, NULL, NULL, 4),
(379, 'Leonardo ', 'Andrade', 'Romo', '4421244206', 'a254fa6be099053a25a2dfd95d89b834', 'leo.lecuisine@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-03-27 17:10:53', 1, NULL, NULL, 1),
(380, 'Daysi', 'Garcia', 'Lara', '4421462746', 'a254fa6be099053a25a2dfd95d89b834', 'administracion@ciec.mx', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2026-04-06 15:55:02', 1, NULL, NULL, 6),
(381, 'Clima', 'Tec', 'de Mexico', '4461169655', '827ccb0eea8a706c4c34a16891f84e7b', 'almar@btgamericas.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-04-15 14:35:08', 1, NULL, NULL, 1),
(382, 'Carlos ', 'Navarro ', '1', '8333269875', '827ccb0eea8a706c4c34a16891f84e7b', 'navonaoad@hotmela.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-04-21 12:55:56', 1, NULL, NULL, 1),
(383, 'Juan ', 'Carlos ', 'Perez', '4421977730', '827ccb0eea8a706c4c34a16891f84e7b', 'Sixtos', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-04-24 14:04:21', 3, NULL, NULL, 6),
(384, 'Maria Guadalupe', 'Nieto', NULL, '4428485002', '2ac32b801ac346feb97d69396a74e291', 'lupitanieto04@icloud.com', 'profile_pic.png', NULL, NULL, 0, 1, 8, '2026-04-25 13:41:50', 1, NULL, NULL, 1),
(385, 'Adriana ', 'Urquieta ', '1', '3921056525', '827ccb0eea8a706c4c34a16891f84e7b', 'urq123@jmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-05-14 12:29:32', 1, NULL, NULL, 1);
INSERT INTO `usuarios` (`id_usuario`, `nombre_usuario`, `ap_paterno`, `ap_materno`, `telefono`, `contrasena`, `correo`, `imagen_url`, `token`, `token_movil`, `puntos`, `id_sucursal`, `id_perfil`, `fecha_registro`, `estatus`, `ubicacion`, `stripe_id`, `id_fuente`) VALUES
(386, 'Kitzia ', 'Sanches ', '1', '4428481460', '827ccb0eea8a706c4c34a16891f84e7b', 'Kanches@tendenciaim.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-05-14 14:10:19', 1, NULL, NULL, 1),
(387, 'Jose Maximiliano', 'Ramirez', 'Cruz', '4439390317', '827ccb0eea8a706c4c34a16891f84e7b', 'JOSECRUZEXRAMIREZ@GMAIL.COM', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-05-22 19:03:23', 1, NULL, NULL, 1),
(388, 'Daniela', 'Cruz', 'Robles', '4422000636', 'a254fa6be099053a25a2dfd95d89b834', 'dan.cr412@gmail.com', 'profile_pic.png', NULL, NULL, 0, 3, 8, '2026-05-26 17:31:59', 1, NULL, NULL, 1),
(389, NULL, NULL, NULL, NULL, 'd41d8cd98f00b204e9800998ecf8427e', NULL, 'profile_pic.png', NULL, NULL, 0, NULL, 8, '2026-05-28 13:08:50', 1, NULL, NULL, NULL),
(390, 'Yiyd', 'Yuf', NULL, '4425807412', '827ccb0eea8a706c4c34a16891f84e7b', 'yid@gmail.com', 'profile_pic.png', NULL, NULL, 0, NULL, 8, '2026-05-28 13:57:51', 1, NULL, NULL, NULL),
(391, 'Ghjy', 'Beje', NULL, '4586908230', 'e10adc3949ba59abbe56e057f20f883e', 'huhi@gmail.com', 'cliente_391_1780012404.jpg', NULL, NULL, 0, NULL, 8, '2026-05-28 18:31:14', 1, NULL, NULL, NULL),
(392, 'Jesus Saul', 'Caltzontzi Arredondo', NULL, '4461215318', '86230dac2c9e563eb80fe7c2a9650870', 'saula8972@gmail.com', 'profile_pic.png', NULL, NULL, 0, NULL, 8, '2026-06-01 08:25:04', 1, NULL, NULL, NULL),
(393, 'Luis Angel', 'Silva ', 'Pacheco', '4426207860', '24136239e2930b6ed171ba8dcac9a0d2', '2024310029@uteq.edu.mx', 'profile_pic.png', 'a4884538c5f89a17d472b35825938200', NULL, 0, 3, 6, '2026-06-01 09:55:15', 1, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `valoracion_orden`
--

CREATE TABLE `valoracion_orden` (
  `id_valoracion` int(11) NOT NULL,
  `id_orden` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `valoracion` int(11) DEFAULT NULL,
  `comentario` varchar(100) DEFAULT NULL,
  `fecha_valoracion` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `valoracion_orden`
--

INSERT INTO `valoracion_orden` (`id_valoracion`, `id_orden`, `id_cliente`, `valoracion`, `comentario`, `fecha_valoracion`) VALUES
(37, 708, 139, 5, 'Bueno', '2024-08-09 17:35:52'),
(53, 761, 153, 5, 'Muy rápido. Gracias', '2024-08-21 12:34:26'),
(54, 784, 56, 5, 'Super bien ', '2024-08-23 16:13:36'),
(55, 714, 1, 5, 'Excelente!!', '2024-09-03 11:39:18'),
(56, 814, 1, 5, 'Excelente servicio:)', '2024-11-21 11:36:52');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas`
--

CREATE TABLE `ventas` (
  `id_venta` int(11) NOT NULL,
  `id_orden` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL DEFAULT '0.00',
  `descuento` decimal(10,2) NOT NULL DEFAULT '0.00',
  `comentario` varchar(100) DEFAULT NULL,
  `fecha_venta` datetime DEFAULT CURRENT_TIMESTAMP,
  `id_estatus` int(11) DEFAULT NULL,
  `id_empleado` int(11) DEFAULT NULL,
  `tokenVenta` varchar(205) DEFAULT NULL,
  `Total` decimal(10,2) DEFAULT NULL,
  `UrlFactura` varchar(255) DEFAULT NULL,
  `fechaFactura` datetime NOT NULL,
  `factura` varchar(255) NOT NULL,
  `idFiscales` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `ventas`
--

INSERT INTO `ventas` (`id_venta`, `id_orden`, `subtotal`, `descuento`, `comentario`, `fecha_venta`, `id_estatus`, `id_empleado`, `tokenVenta`, `Total`, `UrlFactura`, `fechaFactura`, `factura`, `idFiscales`) VALUES
(15, 50, 300.00, 0.00, 'Pago en sucursal', '2024-04-09 17:50:25', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(16, 53, 300.00, 0.00, 'Pago en sucursal', '2024-04-12 11:40:55', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(18, 56, 900.00, 0.00, 'Pago en sucursal', '2024-04-18 10:34:45', 8, 4, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(46, 105, 300.00, 0.00, 'Pago en sucursal', '2024-05-20 10:21:39', 8, 4, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(68, 107, 1200.00, 0.00, 'Pago en sucursal', '2024-06-04 14:25:48', 8, 4, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(69, 107, 2000.00, 0.00, 'Pago en sucursal', '2024-06-04 14:49:28', 8, 4, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(162, 209, 300.00, 0.00, 'Pago en sucursal', '2024-06-21 09:47:29', 8, 4, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(716, 691, 500.00, 0.00, 'Solicitud de técnico', '2024-07-26 14:01:40', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(717, 692, 343.00, 0.00, 'Solicitud de técnico', '2024-07-26 14:02:37', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(718, 704, 10.00, 0.00, 'Paypal', '2024-08-09 17:03:14', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(719, 704, 10.00, 0.00, 'Paypal', '2024-08-09 17:03:14', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(720, 705, 10.00, 0.00, 'Paypal', '2024-08-09 17:11:56', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(721, 705, 10.00, 0.00, 'Paypal', '2024-08-09 17:11:56', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(722, 706, 5.00, 0.00, 'Solicitud de técnico', '2024-08-09 17:17:01', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(723, 707, 15.00, 0.00, 'Paypal', '2024-08-09 17:25:55', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(724, 707, 15.00, 0.00, 'Paypal', '2024-08-09 17:25:55', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(725, 708, 15.00, 0.00, 'Paypal', '2024-08-09 17:28:43', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(726, 708, 15.00, 0.00, 'Paypal', '2024-08-09 17:28:43', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(727, 708, 15.00, 0.00, 'Paypal', '2024-08-09 17:28:43', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(728, 709, 15.00, 0.00, 'Paypal', '2024-08-10 13:31:23', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(729, 709, 15.00, 0.00, 'Paypal', '2024-08-10 13:31:23', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(730, 709, 15.00, 0.00, 'Paypal', '2024-08-10 13:31:23', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(731, 710, 10.00, 0.00, 'Solicitud de técnico', '2024-08-10 14:03:10', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(732, 711, 9.00, 0.00, 'Solicitud de técnico', '2024-08-10 17:46:49', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(733, 712, 5.00, 0.00, 'Paypal', '2024-08-12 15:16:07', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(734, 712, 5.00, 0.00, 'Paypal', '2024-08-12 15:16:07', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(735, 713, 5.00, 0.00, 'Paypal', '2024-08-12 15:18:59', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(736, 713, 5.00, 0.00, 'Paypal', '2024-08-12 15:18:59', 11, 1, NULL, 100.00, NULL, '0000-00-00 00:00:00', '', NULL),
(737, 713, 5.00, 0.00, 'Paypal', '2024-08-12 15:18:59', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(738, 713, 5.00, 0.00, 'Paypal', '2024-08-12 15:18:59', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(739, 713, 5.00, 0.00, 'Paypal', '2024-08-12 15:18:59', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(740, 713, 5.00, 0.00, 'Paypal', '2024-08-12 15:18:59', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(741, 718, 300.00, 0.00, 'Pago en sucursal', '2024-08-12 18:25:06', 8, 4, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(747, 722, 5.00, 0.00, 'Paypal', '2024-08-15 12:46:36', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(748, 722, 5.00, 0.00, 'Paypal', '2024-08-15 12:46:36', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(749, 723, 5.00, 0.00, 'Paypal', '2024-08-15 13:40:28', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(750, 723, 5.00, 0.00, 'Paypal', '2024-08-15 13:40:28', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(751, 724, 5.00, 0.00, 'Paypal', '2024-08-15 13:46:50', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(752, 724, 5.00, 0.00, 'Paypal', '2024-08-15 13:46:50', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(753, 725, 5.00, 0.00, 'Paypal', '2024-08-15 15:46:24', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(754, 725, 5.00, 0.00, 'Paypal', '2024-08-15 15:46:24', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(755, 726, 5.00, 0.00, 'Paypal', '2024-08-15 15:53:06', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(756, 726, 5.00, 0.00, 'Paypal', '2024-08-15 15:53:06', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(757, 726, 5.00, 0.00, 'Paypal', '2024-08-15 15:53:06', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(758, 726, 5.00, 0.00, 'Paypal', '2024-08-15 15:53:06', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(761, 742, 5.00, 0.00, 'Paypal', '2024-08-19 18:58:23', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(762, 742, 5.00, 0.00, 'Paypal', '2024-08-19 18:58:23', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(763, 743, 5.00, 0.00, 'Paypal', '2024-08-19 19:01:50', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(764, 743, 5.00, 0.00, 'Paypal', '2024-08-19 19:01:50', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(796, 761, 5.00, 0.00, 'Paypal', '2024-08-21 12:31:11', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(797, 761, 5.00, 0.00, 'Paypal', '2024-08-21 12:31:11', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(798, 762, 5.00, 0.00, 'Paypal', '2024-08-21 12:44:40', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(799, 762, 5.00, 0.00, 'Paypal', '2024-08-21 12:44:40', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(802, 718, 2000.00, 0.00, 'Pago en sucursal', '2024-08-22 17:01:56', 8, 4, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(803, 775, 5.00, 0.00, 'Paypal', '2024-08-23 10:41:28', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(804, 775, 5.00, 0.00, 'Paypal', '2024-08-23 10:41:28', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(805, 776, 10.00, 0.00, 'Solicitud de técnico', '2024-08-23 10:58:33', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(806, 781, 0.00, 0.00, 'Solicitud desde sucursal', '2024-08-23 15:03:40', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(807, 782, 0.00, 0.00, 'Solicitud desde sucursal', '2024-08-23 15:04:08', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(808, 783, 0.00, 0.00, 'Solicitud desde sucursal', '2024-08-23 15:17:17', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(809, 784, 500.00, 0.00, 'Solicitud desde sucursal', '2024-08-23 15:21:37', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(810, 785, 500.00, 0.00, 'Solicitud desde sucursal', '2024-08-23 15:46:58', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(811, 786, 500.00, 0.00, 'Solicitud desde sucursal', '2024-08-23 15:51:48', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(812, 787, 500.00, 0.00, 'Solicitud desde sucursal', '2024-08-26 09:55:05', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(813, 788, 0.00, 0.00, 'Solicitud desde sucursal', '2024-08-26 12:41:15', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(814, 789, 0.00, 0.00, 'Solicitud desde sucursal', '2024-08-26 12:41:24', 11, NULL, NULL, 100.00, NULL, '0000-00-00 00:00:00', '', NULL),
(815, 790, 400.00, 0.00, 'Solicitud desde sucursal', '2024-08-26 12:45:07', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(816, 791, 400.00, 0.00, 'Solicitud desde sucursal', '2024-08-26 13:19:05', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(817, 792, 400.00, 0.00, 'Solicitud desde sucursal', '2024-08-26 13:19:12', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(818, 793, 400.00, 0.00, 'Solicitud desde sucursal', '2024-08-26 13:26:58', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(819, 794, 400.00, 0.00, 'Solicitud desde sucursal', '2024-08-26 13:27:27', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(820, 795, 400.00, 0.00, 'Solicitud desde sucursal', '2024-08-26 13:27:28', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(821, 796, 400.00, 0.00, 'Solicitud desde sucursal', '2024-08-26 13:27:29', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(822, 797, 400.00, 0.00, 'Solicitud desde sucursal', '2024-08-26 13:30:31', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(823, 798, 5.00, 0.00, 'Paypal', '2024-08-26 14:49:01', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(824, 798, 5.00, 0.00, 'Paypal', '2024-08-26 14:49:01', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(825, 799, 5.00, 0.00, 'Paypal', '2024-08-26 14:55:41', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(826, 799, 5.00, 0.00, 'Paypal', '2024-08-26 14:55:41', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(827, 800, 5.00, 0.00, 'Paypal', '2024-08-26 15:15:14', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(828, 800, 5.00, 0.00, 'Paypal', '2024-08-26 15:15:14', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(829, 801, 5.00, 0.00, 'Paypal', '2024-08-26 15:19:37', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(830, 801, 5.00, 0.00, 'Paypal', '2024-08-26 15:19:37', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(831, 802, 5.00, 0.00, 'Paypal', '2024-08-27 14:44:56', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(832, 802, 5.00, 0.00, 'Paypal', '2024-08-27 14:44:56', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(833, 803, 5.00, 0.00, 'Paypal', '2024-08-27 14:54:06', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(834, 803, 5.00, 0.00, 'Paypal', '2024-08-27 14:54:06', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(835, 804, 5.00, 0.00, 'Paypal', '2024-08-27 15:04:38', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(836, 804, 5.00, 0.00, 'Paypal', '2024-08-27 15:04:38', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(837, 805, 5.00, 0.00, 'Paypal', '2024-08-27 15:31:58', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(838, 805, 5.00, 0.00, 'Paypal', '2024-08-27 15:31:58', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(839, 806, 350.00, 0.00, 'Solicitud desde sucursal', '2024-08-29 16:35:16', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(840, 807, 350.00, 0.00, 'Solicitud desde sucursal', '2024-08-29 16:35:29', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(841, 808, 350.00, 0.00, 'Solicitud desde sucursal', '2024-08-29 16:35:46', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(842, 809, 350.00, 0.00, 'Solicitud desde sucursal', '2024-08-29 16:35:51', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(843, 810, 350.00, 0.00, 'Solicitud desde sucursal', '2024-08-29 16:36:15', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(844, 811, 350.00, 0.00, 'Solicitud desde sucursal', '2024-08-29 16:37:55', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(845, 812, 5.00, 0.00, 'Paypal', '2024-10-30 09:56:20', 11, 1, '49ade9bb52ccd7422d296afab9653920', 20.00, NULL, '0000-00-00 00:00:00', '', NULL),
(846, 812, 5.00, 0.00, 'Paypal', '2024-10-30 09:56:20', 11, 1, '49ade9bb52ccd7422d296afab9653920', 5.00, NULL, '0000-00-00 00:00:00', '', NULL),
(847, 812, 5.00, 0.00, 'Paypal', '2024-10-30 09:56:20', 11, 1, '49ade9bb52ccd7422d296afab9653920', 5.00, NULL, '0000-00-00 00:00:00', '', NULL),
(848, 813, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-02 15:21:10', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(849, 814, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-02 15:58:33', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(850, 815, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-02 17:45:49', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(851, 816, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-03 15:17:26', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(852, 796, 1550.00, 0.00, 'Pago en sucursal', '2024-09-03 16:32:50', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(853, 817, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-03 17:58:29', 11, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(854, 817, 850.00, 0.00, 'Pago en sucursal', '2024-09-04 11:00:57', 8, 4, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(855, 818, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-04 12:45:29', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(856, 818, 600.00, 0.00, 'Pago en sucursal', '2024-09-04 12:47:28', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(857, 819, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-04 12:58:06', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(858, 819, 2000.00, 0.00, 'Pago en sucursal', '2024-09-04 12:59:24', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(859, 820, 0.00, 0.00, 'Solicitud desde sucursal', '2024-09-04 13:11:52', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(860, 821, 0.00, 0.00, 'Solicitud desde sucursal', '2024-09-04 13:12:02', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(861, 822, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-04 13:18:20', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(862, 822, 1000.00, 0.00, 'Pago en sucursal', '2024-09-04 13:20:43', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(863, 823, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-04 13:30:54', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(864, 824, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-04 13:33:44', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(865, 825, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-04 13:36:15', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(866, 826, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-04 14:44:13', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(867, 826, 1500.00, 0.00, 'Pago en sucursal', '2024-09-04 15:13:38', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(868, 827, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-04 15:18:40', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(869, 830, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-05 12:50:34', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(870, 831, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-12 16:31:32', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(871, 832, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-14 12:29:02', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(872, 833, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-14 12:59:48', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(873, 834, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-14 13:26:19', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(874, 835, 5.00, 0.00, 'Paypal', '2024-09-17 17:13:59', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(875, 835, 5.00, 0.00, 'Paypal', '2024-09-17 17:13:59', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(876, 838, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-18 14:05:13', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(877, 839, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-18 14:08:15', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(878, 840, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-18 14:09:53', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(879, 827, 3000.00, 0.00, 'Pago en sucursal', '2024-09-18 14:38:16', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(880, 777, 3300.00, 0.00, 'Pago en sucursal', '2024-09-18 14:40:39', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(881, 822, 1500.00, 0.00, 'Pago en sucursal', '2024-09-18 14:42:55', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(882, 841, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-18 14:45:00', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(883, 841, 1500.00, 0.00, 'Pago en sucursal', '2024-09-18 14:46:06', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(884, 698, 300.00, 0.00, 'Pago en sucursal', '2024-09-18 14:50:31', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(885, 838, 550.00, 0.00, 'Pago en sucursal', '2024-09-18 15:00:03', 8, 4, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(886, 793, 1550.00, 0.00, 'Pago en sucursal', '2024-09-18 15:05:00', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(887, 781, 1500.00, 0.00, 'Pago en sucursal', '2024-09-18 15:07:33', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(888, 792, 1550.00, 0.00, 'Pago en sucursal', '2024-09-18 15:13:41', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(889, 792, 1550.00, 0.00, 'Pago en sucursal', '2024-09-18 15:13:44', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(890, 805, 500.00, 0.00, 'Pago en sucursal', '2024-09-18 15:15:28', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(891, 805, 500.00, 0.00, 'Pago en sucursal', '2024-09-18 15:17:40', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(892, 842, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-18 15:18:58', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(893, 842, 500.00, 0.00, 'Pago en sucursal', '2024-09-18 15:20:06', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(895, 839, 550.00, 0.00, 'Pago en sucursal', '2024-09-18 15:24:24', 8, 4, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(896, 843, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-19 10:41:01', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(897, 844, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-23 18:30:47', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(898, 845, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-26 13:36:02', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(899, 846, 350.00, 0.00, 'Solicitud desde sucursal', '2024-09-26 14:39:50', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(900, 847, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-02 15:34:56', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(901, 848, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-03 15:43:10', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(902, 848, 1900.00, 50.00, 'Pago en sucursal', '2024-10-03 16:26:33', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(903, 849, 5.00, 0.00, 'Paypal', '2024-10-03 16:42:29', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(904, 849, 5.00, 0.00, 'Paypal', '2024-10-03 16:42:29', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(905, 850, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-03 16:59:54', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(906, 851, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-03 17:07:05', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(907, 852, 15.00, 0.00, 'Paypal', '2024-10-03 17:21:17', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(908, 852, 15.00, 0.00, 'Paypal', '2024-10-03 17:21:17', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(909, 852, 15.00, 0.00, 'Paypal', '2024-10-03 17:21:17', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(910, 853, 15.00, 0.00, 'Paypal', '2024-10-03 17:44:57', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(911, 854, 15.00, 0.00, 'Paypal', '2024-10-03 17:53:42', 11, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(912, 855, 14.00, 0.00, 'Paypal', '2024-10-03 18:03:25', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(913, 856, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-03 18:15:48', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(914, 856, 2900.00, 0.00, 'Pago en sucursal', '2024-10-03 18:27:20', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(915, 812, 1100.00, 0.00, 'Pago en sucursal', '2024-10-30 18:32:49', 8, 1, '49ade9bb52ccd7422d296afab9653920', 300.00, NULL, '0000-00-00 00:00:00', '', NULL),
(916, 736, 300.00, 0.00, 'Pago en sucursal', '2024-10-03 18:33:59', 8, 1, NULL, 150.00, 'https://laptopfixrun.com/laptopFix/private/movil/cliente/LinkFactura/satRepresentacion/1/736/befc5a033f33d58d01fd3acf13d48d18', '2024-11-21 13:14:27', 'LaptopFix Run-21112024-736', 'RARD7909214H6'),
(917, 857, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-04 10:28:03', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(918, 858, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-04 12:46:51', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(919, 859, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-05 11:49:28', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(920, 797, 500.00, 0.00, 'Pago en la app', '2024-10-07 11:12:27', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(921, 797, 500.00, 0.00, 'Pago en la app', '2024-10-07 11:12:33', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(922, 797, 500.00, 0.00, 'Pago en la app', '2024-10-07 11:12:56', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(923, 797, 500.00, 0.00, 'Pago en la app', '2024-10-07 11:13:12', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(924, 797, 500.00, 0.00, 'Pago en la app', '2024-10-07 11:16:07', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(925, 797, 500.00, 0.00, 'Pago en la app', '2024-10-07 11:16:13', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(926, 797, 500.00, 0.00, 'Pago en la app', '2024-10-07 11:19:05', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(927, 797, 500.00, 0.00, 'Pago en la app', '2024-10-07 11:48:56', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(928, 860, 15.00, 0.00, 'Paypal', '2024-10-07 11:50:31', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(929, 860, 1500.00, 0.00, 'Pago en la app', '2024-10-07 11:52:56', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(930, 861, 15.00, 0.00, 'Paypal', '2024-10-07 12:09:20', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(931, 861, 3500.00, 284.00, 'Pago en la app', '2024-10-07 12:13:40', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(932, 862, 10.00, 0.00, 'Paypal', '2024-10-07 13:12:44', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(933, 862, 700.00, 1.00, 'Pago en la app', '2024-10-07 13:15:16', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(934, 863, 15.00, 0.00, 'Paypal', '2024-10-07 13:23:07', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(935, 863, 550.00, 70.00, 'Pago en la app', '2024-10-07 13:26:27', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(936, 864, 11.00, 0.00, 'Paypal', '2024-10-07 13:36:46', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(937, 864, 3499.00, 1.00, 'Pago en la app', '2024-10-07 13:37:50', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(938, 865, 10.00, 0.00, 'Paypal', '2024-10-07 13:43:35', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(939, 865, 1099.00, 1.00, 'Pago en la app', '2024-10-07 13:46:15', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(940, 866, 15.00, 0.00, 'Paypal', '2024-10-07 14:03:17', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(941, 866, 500.00, 110.00, 'Pago en la app', '2024-10-07 14:04:19', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(942, 867, 10.00, 0.00, 'Paypal', '2024-10-07 14:13:32', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(943, 867, 2999.00, 1.00, 'Pago en la app', '2024-10-07 14:14:46', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(944, 774, 300.00, 5.00, 'Pago en sucursal', '2024-10-07 14:25:09', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(945, 868, 10.00, 0.00, 'Paypal', '2024-10-07 14:42:07', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(946, 868, 1500.00, 1.00, 'Pago en la app', '2024-10-07 14:43:01', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(947, 801, 600.00, 100.00, 'Pago en sucursal', '2024-10-07 14:47:01', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(948, 869, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-07 15:22:46', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(949, 870, 3.00, 0.00, 'Solicitud de técnico', '2024-10-07 15:24:53', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(950, 871, 10.00, 0.00, 'Solicitud de técnico', '2024-10-07 15:35:46', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(951, 871, 1.00, 0.00, 'Pago en la app', '2024-10-07 15:38:23', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(952, 871, 1.00, 0.00, 'Pago en la app', '2024-10-07 15:38:41', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(953, 871, 1.00, 0.00, 'Pago en la app', '2024-10-07 15:39:57', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(954, 871, 1.00, 0.00, 'Pago en la app', '2024-10-07 15:41:00', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(955, 871, 0.00, 0.00, 'Pago en la app', '2024-10-07 15:42:41', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(956, 871, 0.00, 0.00, 'Pago en la app', '2024-10-07 15:43:35', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(957, 868, 0.00, 0.00, 'Pago en la app', '2024-10-07 15:49:27', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(958, 871, 5.00, 0.00, 'Pago en la app', '2024-10-07 16:43:41', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(959, 871, 5.00, 0.00, 'Pago en la app', '2024-10-07 16:45:36', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(960, 871, 820.00, 5.00, 'Pago en la app', '2024-10-07 16:46:09', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(961, 868, 500.00, 0.00, 'Pago en la app', '2024-10-07 16:46:51', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(962, 872, 7.00, 0.00, 'Solicitud de técnico', '2024-10-07 16:50:05', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(963, 872, 19.00, 0.00, 'Pago en la app', '2024-10-07 16:51:28', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(964, 872, 19.00, 0.00, 'Pago en la app', '2024-10-07 16:52:03', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(965, 872, 820.00, 0.00, 'Pago en la app', '2024-10-07 16:59:08', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(966, 872, 3000.00, 86.00, 'Pago en la app', '2024-10-07 17:00:36', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(967, 872, 1500.00, 50.00, 'Pago en la app', '2024-10-07 17:03:43', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(968, 872, 1500.00, 20.00, 'Pago en la app', '2024-10-07 17:05:52', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(969, 871, 1500.00, 10.00, 'Pago en la app', '2024-10-07 17:08:59', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(970, 871, 1400.00, 20.00, 'Pago en la app', '2024-10-07 17:13:11', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(971, 871, 1400.00, 20.00, 'Pago en la app', '2024-10-07 17:14:38', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(972, 865, 500.00, 20.00, 'Pago en la app', '2024-10-07 17:17:47', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(973, 873, 11.00, 0.00, 'Paypal', '2024-10-07 17:22:59', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(974, 873, 600.00, 1.00, 'Pago en la app', '2024-10-07 17:23:49', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(975, 873, 1500.00, 60.00, 'Pago en la app', '2024-10-07 17:27:44', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(976, 873, 1500.00, 20.00, 'Pago en la app', '2024-10-07 17:34:17', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(977, 873, 500.00, 4.00, 'Pago en la app', '2024-10-07 17:37:37', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(978, 873, 500.00, 20.00, 'Pago en la app', '2024-10-07 17:41:43', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(979, 873, 500.00, 20.00, 'Pago en la app', '2024-10-07 17:44:46', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(980, 873, 3000.00, 48.00, 'Pago en la app', '2024-10-07 17:54:41', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(981, 873, 500.00, 0.00, 'Pago en la app', '2024-10-07 17:56:46', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(982, 874, 6.00, 0.00, 'Solicitud de técnico', '2024-10-07 17:59:07', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(983, 875, 5.00, 0.00, 'Paypal', '2024-10-07 18:00:16', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(984, 873, 1500.00, 0.00, 'Pago en la app', '2024-10-08 14:34:37', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(985, 873, 500.00, 0.00, 'Pago en la app', '2024-10-08 14:36:05', 8, 1, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(986, 876, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-12 10:11:12', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(987, 877, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-12 10:11:25', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(988, 878, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-21 13:27:05', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(989, 879, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-21 13:27:09', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(990, 880, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-22 11:46:36', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(991, 881, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-22 11:50:55', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(992, 882, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-22 11:53:32', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(993, 883, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-23 10:31:56', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(994, 884, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-23 10:32:01', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(995, 885, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-28 13:44:10', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(996, 886, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-28 13:44:22', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(997, 887, 190.00, 0.00, 'Paypal', '2024-10-30 12:29:06', 8, 1, '6bd172a33cecb6541fae4efc5c07a176', NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(998, 888, 10.00, 0.00, 'Solicitud de técnico', '2024-10-30 12:40:04', 8, NULL, '49ade9bb52ccd7422d296afab9653920', 10.00, NULL, '0000-00-00 00:00:00', '', NULL),
(999, 736, 10.00, 0.00, 'Solicitud de técnico', '2024-10-30 16:11:27', 8, NULL, 'ba16b6a06d3e8a92724a5e841fc09d72', 150.00, 'https://laptopfixrun.com/laptopFix/private/movil/cliente/LinkFactura/satRepresentacion/1/736/befc5a033f33d58d01fd3acf13d48d18', '2024-11-21 13:14:27', 'LaptopFix Run-21112024-736', 'RARD7909214H6'),
(1000, 890, 160.00, 0.00, 'Paypal', '2024-10-30 16:13:55', 8, 1, '561ef1336531e1be24d2c8c01db39d6a', 160.00, NULL, '0000-00-00 00:00:00', '', NULL),
(1001, 891, 174.00, 0.00, 'Paypal', '2024-10-31 10:10:21', 8, 1, NULL, 174.00, 'https://laptopfixrun.com/laptopFix/private/movil/cliente/LinkFactura/satRepresentacion/56/891/3ca72e8127c6c0b70c941d8d4d0b84a5', '2024-11-08 14:26:01', 'LaptopFix Run-8112024-891', 'RARD7909214H6'),
(1002, 892, 10.00, 0.00, 'Solicitud de técnico', '2024-10-31 10:12:14', 8, NULL, 'b7b9b7da080da97e479a78f5d4189802', 10.00, 'https://laptopfixrun.com/laptopFix/private/movil/cliente/LinkFactura/satRepresentacion/56/892/b7b9b7da080da97e479a78f5d4189802', '2024-11-08 13:53:40', 'LaptopFix Run-8112024-892', 'RARD7909214H6'),
(1003, 891, 3500.00, 18.00, 'Pago en sucursal', '2024-10-31 12:34:06', 8, 1, NULL, 300.00, 'https://laptopfixrun.com/laptopFix/private/movil/cliente/LinkFactura/satRepresentacion/56/891/3ca72e8127c6c0b70c941d8d4d0b84a5', '2024-11-08 14:26:01', 'LaptopFix Run-8112024-891', 'RARD7909214H6'),
(1004, 891, 1500.00, 20.00, 'Pago en sucursal', '2024-10-31 13:31:51', 8, 1, NULL, 200.00, 'https://laptopfixrun.com/laptopFix/private/movil/cliente/LinkFactura/satRepresentacion/56/891/3ca72e8127c6c0b70c941d8d4d0b84a5', '2024-11-08 14:26:01', 'LaptopFix Run-8112024-891', 'RARD7909214H6'),
(1005, 893, 350.00, 0.00, 'Solicitud desde sucursal', '2024-10-31 14:26:20', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1006, 894, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-01 12:19:12', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1007, 895, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-01 12:19:21', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1008, 892, 220.00, 30.00, 'Pago en sucursal', '2024-11-04 15:22:41', 8, 1, '49ade9bb52ccd7422d296afab9653920', 190.00, 'https://laptopfixrun.com/laptopFix/private/movil/cliente/LinkFactura/satRepresentacion/56/892/b7b9b7da080da97e479a78f5d4189802', '2024-11-08 13:53:40', 'LaptopFix Run-8112024-892', 'RARD7909214H6'),
(1009, 896, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-07 17:24:30', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1010, 897, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-07 17:24:36', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1011, 898, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-08 09:36:56', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1012, 899, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-08 09:36:58', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1013, 900, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-11 10:59:10', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1014, 901, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-11 11:01:19', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1015, 903, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-12 17:02:12', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1016, 904, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-12 17:02:20', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1017, 905, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-12 19:02:04', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1018, 906, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-12 19:03:54', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1019, 907, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-12 19:09:40', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1020, 908, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-13 18:35:31', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1021, 909, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-13 18:35:42', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1022, 910, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-14 10:53:26', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1023, 909, 1050.00, 0.00, 'Pago en sucursal', '2024-11-14 13:34:48', 8, 4, NULL, 1050.00, NULL, '0000-00-00 00:00:00', '', NULL),
(1024, 911, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-14 19:01:30', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1025, 912, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-14 19:01:31', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1026, 913, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-14 19:07:09', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1027, 914, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-14 19:07:16', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1028, 915, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-19 17:34:22', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1029, 916, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-19 17:34:25', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1030, 917, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-20 09:23:17', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1031, 918, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-20 12:07:01', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1032, 919, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-21 13:22:18', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1033, 922, 10.00, 0.00, 'Paypal', '2024-11-25 14:47:11', 8, 1, NULL, 10.00, NULL, '0000-00-00 00:00:00', '', NULL),
(1034, 923, 10.00, 0.00, 'Solicitud de técnico', '2024-11-25 15:05:15', 8, NULL, NULL, 10.00, NULL, '0000-00-00 00:00:00', '', NULL),
(1035, 924, 10.00, 0.00, 'Solicitud de técnico', '2024-11-25 15:06:39', 8, NULL, NULL, 10.00, 'https://laptopfixrun.com/laptopFix/private/movil/cliente/LinkFactura/satRepresentacion/159/924/f1a64697449f1aa6907f0bbf2fff8c61', '2024-11-26 12:38:48', 'LaptopFix Run-26112024-924', 'EID150522K85'),
(1036, 924, 20.00, 4.00, 'Pago en la app', '2024-11-26 12:24:33', 8, 1, NULL, 16.00, 'https://laptopfixrun.com/laptopFix/private/movil/cliente/LinkFactura/satRepresentacion/159/924/f1a64697449f1aa6907f0bbf2fff8c61', '2024-11-26 12:38:48', 'LaptopFix Run-26112024-924', 'EID150522K85'),
(1037, 925, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-26 16:40:50', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1038, 926, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-26 16:40:56', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1039, 927, 10.00, 0.00, 'Solicitud de técnico', '2024-11-28 10:08:22', 8, NULL, NULL, 10.00, NULL, '0000-00-00 00:00:00', '', NULL),
(1040, 928, 10.00, 0.00, 'Solicitud de técnico', '2024-11-28 10:45:38', 8, NULL, NULL, 10.00, 'https://laptopfixrun.com/laptopFix/private/movil/cliente/LinkFactura/satRepresentacion/159/928/b663a05d793088835ccc72f7898e8560', '2024-12-03 09:00:06', 'LaptopFix Run-3122024-928', 'EID150522K85'),
(1041, 929, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-28 13:41:48', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1042, 930, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-28 13:42:08', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1043, 931, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-28 17:10:47', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1044, 932, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-29 12:21:03', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1045, 933, 350.00, 0.00, 'Solicitud desde sucursal', '2024-11-29 16:03:35', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1046, 932, 1850.00, 0.00, 'Pago en sucursal', '2024-12-03 10:57:08', 8, 4, NULL, 1850.00, NULL, '0000-00-00 00:00:00', '', NULL),
(1047, 934, 350.00, 0.00, 'Solicitud desde sucursal', '2024-12-03 18:55:40', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1048, 935, 350.00, 0.00, 'Solicitud desde sucursal', '2024-12-03 18:55:47', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1049, 936, 350.00, 0.00, 'Solicitud desde sucursal', '2024-12-16 17:55:37', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1050, 937, 350.00, 0.00, 'Solicitud desde sucursal', '2024-12-17 13:17:02', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1051, 938, 350.00, 0.00, 'Solicitud desde sucursal', '2024-12-17 13:17:25', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1052, 939, 350.00, 0.00, 'Solicitud desde sucursal', '2024-12-18 15:12:59', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1053, 940, 350.00, 0.00, 'Solicitud desde sucursal', '2024-12-18 15:13:03', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1054, 941, 350.00, 0.00, 'Solicitud desde sucursal', '2024-12-21 11:39:05', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1055, 942, 350.00, 0.00, 'Solicitud desde sucursal', '2024-12-21 11:39:07', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1056, 943, 350.00, 0.00, 'Solicitud desde sucursal', '2024-12-21 12:03:38', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1057, 944, 350.00, 0.00, 'Solicitud desde sucursal', '2024-12-25 13:40:23', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1058, 945, 350.00, 0.00, 'Solicitud desde sucursal', '2024-12-25 13:41:52', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1059, 946, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-02 10:04:23', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1060, 950, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-02 12:57:03', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1061, 951, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-03 16:12:03', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1062, 952, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-03 16:12:12', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1063, 953, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-09 13:02:57', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1064, 954, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-09 13:03:01', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1065, 955, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-09 16:24:41', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1066, 956, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-09 16:24:43', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1067, 957, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-10 09:28:56', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1068, 958, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-10 09:29:13', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1069, 959, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-13 11:00:52', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1070, 960, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-13 11:01:09', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1071, 954, 1650.00, 0.00, 'Pago en sucursal', '2025-01-14 17:09:42', 8, 4, NULL, 1650.00, NULL, '0000-00-00 00:00:00', '', NULL),
(1072, 961, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-15 12:05:45', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1073, 962, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-15 14:24:46', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1074, 963, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-15 14:24:50', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1075, 964, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-16 10:53:17', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1076, 965, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-16 10:53:28', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1077, 966, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-16 11:06:55', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1078, 967, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-16 11:06:57', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1079, 968, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-21 12:10:58', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1080, 969, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-22 13:40:47', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1081, 970, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-23 13:15:22', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1082, 971, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-25 14:23:24', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1083, 972, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-30 11:06:07', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1084, 973, 350.00, 0.00, 'Solicitud desde sucursal', '2025-01-30 11:06:23', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1085, 974, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-04 11:51:12', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1086, 975, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-04 17:24:24', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1087, 977, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-06 19:31:04', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1088, 976, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-06 19:31:04', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1089, 978, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-06 19:31:41', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1090, 979, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-07 13:06:51', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1091, 980, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-10 12:00:34', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1092, 981, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-14 15:47:24', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1093, 982, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-14 15:47:41', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1094, 983, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-14 15:57:55', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1095, 984, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-14 15:58:12', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1096, 985, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-17 14:26:51', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1097, 986, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-18 11:09:04', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1098, 987, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-18 11:09:16', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1099, 988, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-20 10:23:00', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1100, 989, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-20 10:23:09', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1101, 990, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-25 12:12:25', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1102, 991, 350.00, 0.00, 'Solicitud desde sucursal', '2025-02-25 13:36:47', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1103, 992, 350.00, 0.00, 'Solicitud desde sucursal', '2025-03-06 11:52:47', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1104, 993, 350.00, 0.00, 'Solicitud desde sucursal', '2025-03-06 11:52:56', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1105, 994, 350.00, 0.00, 'Solicitud desde sucursal', '2025-03-07 13:40:13', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1106, 995, 350.00, 0.00, 'Solicitud desde sucursal', '2025-03-07 15:52:28', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1107, 996, 350.00, 0.00, 'Solicitud desde sucursal', '2025-03-10 16:03:01', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1108, 997, 350.00, 0.00, 'Solicitud desde sucursal', '2025-03-13 11:29:51', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1109, 998, 350.00, 0.00, 'Solicitud desde sucursal', '2025-03-13 11:29:51', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1110, 999, 350.00, 0.00, 'Solicitud desde sucursal', '2025-03-13 11:29:52', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1111, 1000, 350.00, 0.00, 'Solicitud desde sucursal', '2025-03-25 13:54:28', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1112, 1001, 350.00, 0.00, 'Solicitud desde sucursal', '2025-03-26 11:58:35', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1113, 1002, 350.00, 0.00, 'Solicitud desde sucursal', '2025-03-27 12:32:55', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1114, 1003, 350.00, 0.00, 'Solicitud desde sucursal', '2025-04-08 13:30:55', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1115, 1004, 350.00, 0.00, 'Solicitud desde sucursal', '2025-04-08 13:31:14', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1116, 1005, 350.00, 0.00, 'Solicitud desde sucursal', '2025-04-11 12:05:16', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1117, 1006, 350.00, 0.00, 'Solicitud desde sucursal', '2025-04-11 12:05:27', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1118, 1007, 10.00, 0.00, 'Solicitud de técnico', '2025-04-13 10:45:51', 8, NULL, NULL, 10.00, NULL, '0000-00-00 00:00:00', '', NULL),
(1119, 1011, 350.00, 0.00, 'Solicitud desde sucursal', '2025-04-15 16:30:34', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1120, 1012, 350.00, 0.00, 'Solicitud desde sucursal', '2025-04-21 14:10:28', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1121, 1013, 350.00, 0.00, 'Solicitud desde sucursal', '2025-04-21 14:13:19', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1122, 1014, 350.00, 0.00, 'Solicitud desde sucursal', '2025-04-23 10:07:21', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1123, 1015, 350.00, 0.00, 'Solicitud desde sucursal', '2025-04-23 10:07:25', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1124, 1016, 350.00, 0.00, 'Solicitud desde sucursal', '2025-04-25 13:10:33', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL);
INSERT INTO `ventas` (`id_venta`, `id_orden`, `subtotal`, `descuento`, `comentario`, `fecha_venta`, `id_estatus`, `id_empleado`, `tokenVenta`, `Total`, `UrlFactura`, `fechaFactura`, `factura`, `idFiscales`) VALUES
(1125, 1017, 350.00, 0.00, 'Solicitud desde sucursal', '2025-04-25 13:11:49', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1126, 1018, 350.00, 0.00, 'Solicitud desde sucursal', '2025-04-28 10:21:28', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1127, 1019, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-05 14:23:02', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1128, 1020, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-05 14:23:02', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1129, 1021, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-05 14:23:03', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1130, 1022, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-07 13:11:48', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1131, 1023, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-07 13:12:17', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1132, 1024, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-07 13:17:35', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1133, 1025, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-07 15:52:16', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1134, 1026, 10.00, 0.00, 'Solicitud de técnico', '2025-05-09 10:51:15', 8, NULL, NULL, 10.00, NULL, '0000-00-00 00:00:00', '', NULL),
(1135, 1027, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-13 10:11:40', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1136, 1028, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-13 10:12:12', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1137, 1029, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-14 15:11:48', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1138, 1030, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-14 15:11:56', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1139, 1031, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-14 15:37:18', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1140, 1032, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-20 12:56:00', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1141, 1033, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-20 12:56:00', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1142, 1034, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-20 12:56:00', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1143, 1035, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-20 12:56:00', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1144, 1036, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-20 12:56:01', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1145, 1037, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-22 16:20:13', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1146, 1038, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-22 16:20:19', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1147, 1039, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-29 11:36:03', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1148, 1040, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-29 11:36:15', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1149, 1041, 350.00, 0.00, 'Solicitud desde sucursal', '2025-05-30 14:41:50', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1150, 1042, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-02 14:32:57', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1151, 1043, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-02 17:05:29', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1152, 1044, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-02 17:05:54', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1153, 1045, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-12 12:47:23', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1154, 1046, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-12 12:47:58', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1155, 1047, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-12 12:48:27', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1156, 1048, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-12 12:48:27', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1157, 1049, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-12 12:48:32', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1158, 1050, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-12 12:49:01', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1159, 1051, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-12 12:49:31', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1160, 1052, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-13 13:00:39', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1161, 1053, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-13 13:00:54', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1162, 1061, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-17 10:56:17', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1163, 1062, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-17 10:56:33', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1164, 1067, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-19 19:00:44', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1165, 1068, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-19 19:00:57', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1166, 1071, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-24 15:24:41', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1167, 1072, 350.00, 0.00, 'Solicitud desde sucursal', '2025-06-24 15:24:55', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1168, 1073, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-02 16:45:24', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1169, 1074, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-07 16:53:04', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1170, 1075, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-07 16:53:15', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1171, 1084, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-11 15:54:32', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1172, 1085, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-11 15:54:43', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1173, 1086, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-14 11:00:18', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1174, 1087, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-14 17:28:49', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1175, 1088, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-22 11:13:36', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1176, 1089, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-24 12:45:19', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1177, 1090, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-24 12:45:22', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1178, 1091, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-28 13:02:03', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1179, 1092, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-28 13:02:04', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1180, 1093, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-29 11:53:01', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1181, 1094, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-29 11:53:13', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1182, 1095, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-29 17:19:46', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1183, 1096, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-29 17:19:51', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1184, 1097, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-29 17:21:34', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1185, 1105, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-30 13:39:20', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1186, 1106, 350.00, 0.00, 'Solicitud desde sucursal', '2025-07-30 13:40:25', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1187, 1107, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-04 16:09:40', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1188, 1108, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-05 11:30:51', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1189, 1109, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-05 11:30:52', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1190, 1110, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-06 09:10:01', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1191, 1111, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-06 09:10:18', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1192, 1112, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-06 09:10:18', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1193, 1113, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-07 13:03:40', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1194, 1114, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-07 13:03:43', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1195, 1115, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-07 13:03:44', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1196, 1116, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-07 13:08:25', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1197, 1117, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-08 13:23:12', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1198, 1118, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-08 13:23:22', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1199, 1119, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-08 13:23:22', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1200, 1120, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-13 09:50:44', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1201, 1121, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-13 09:50:46', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1202, 1122, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-13 09:50:47', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1203, 1123, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-13 10:46:08', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1204, 1124, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-13 10:46:09', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1205, 1126, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-15 11:08:40', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1206, 1125, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-15 11:08:40', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1207, 1127, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-15 11:08:41', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1208, 1128, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-15 11:08:41', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1209, 1129, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-19 16:03:47', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1210, 1130, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-19 16:03:47', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1211, 1131, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-19 16:03:48', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1212, 1132, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-19 16:03:48', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1213, 1133, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-20 13:36:00', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1214, 1134, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-20 13:36:11', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1215, 1135, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-20 13:39:24', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1216, 1136, 350.00, 0.00, 'Solicitud desde sucursal', '2025-08-20 13:43:28', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1217, 1137, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-01 16:17:51', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1218, 1138, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-01 16:17:51', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1219, 1139, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-01 16:24:35', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1220, 1140, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-01 16:24:43', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1221, 1141, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-01 16:40:24', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1222, 1142, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-01 16:40:27', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1223, 1143, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-04 10:36:26', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1224, 1144, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-04 10:36:26', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1225, 1145, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-11 17:43:15', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1226, 1146, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-12 09:41:50', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1227, 1147, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-12 09:41:58', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1228, 1148, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-12 09:41:58', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1229, 1149, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-23 12:54:23', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1230, 1150, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-23 12:54:23', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1231, 1151, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-27 08:52:16', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1232, 1152, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-27 08:52:52', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1233, 1153, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-30 19:03:15', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1234, 1154, 350.00, 0.00, 'Solicitud desde sucursal', '2025-09-30 19:03:30', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1235, 1155, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-01 12:32:24', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1236, 1156, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-01 14:46:31', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1237, 1157, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-01 14:46:40', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1238, 1158, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-01 14:49:52', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1239, 1159, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-04 09:56:49', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1240, 1160, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-04 13:48:22', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1241, 1161, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-10 09:23:58', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1242, 1162, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-10 09:23:59', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1243, 1163, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-10 09:23:59', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1244, 1164, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-17 09:19:39', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1245, 1165, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-17 09:19:39', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1246, 1166, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-17 15:25:43', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1247, 1167, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-17 15:25:49', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1248, 1168, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-20 15:16:51', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1249, 1169, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-20 15:17:03', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1250, 1170, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-20 15:17:04', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1251, 1171, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-21 09:27:06', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1252, 1172, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-21 09:27:06', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1253, 1173, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-21 09:27:07', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1254, 1177, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-24 13:29:33', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1255, 1178, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-24 13:29:33', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1256, 1179, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-24 13:35:57', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1257, 1180, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-24 13:35:57', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1258, 1181, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-28 10:32:54', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1259, 1182, 350.00, 0.00, 'Solicitud desde sucursal', '2025-10-28 10:32:55', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1260, 1183, 350.00, 0.00, 'Solicitud desde sucursal', '2025-11-06 09:33:47', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1261, 1184, 350.00, 0.00, 'Solicitud desde sucursal', '2025-11-06 09:35:07', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1262, 1185, 350.00, 0.00, 'Solicitud desde sucursal', '2025-11-06 11:02:35', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1263, 1186, 350.00, 0.00, 'Solicitud desde sucursal', '2025-11-15 17:22:31', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1264, 1187, 350.00, 0.00, 'Solicitud desde sucursal', '2025-11-15 17:22:31', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1265, 1188, 350.00, 0.00, 'Solicitud desde sucursal', '2025-11-15 17:29:59', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1266, 1189, 350.00, 0.00, 'Solicitud desde sucursal', '2025-11-15 17:30:00', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1267, 1190, 350.00, 0.00, 'Solicitud desde sucursal', '2025-11-17 14:30:36', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1268, 1191, 350.00, 0.00, 'Solicitud desde sucursal', '2025-11-17 14:32:08', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1269, 1195, 350.00, 0.00, 'Solicitud desde sucursal', '2025-11-26 12:25:51', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1270, 1196, 350.00, 0.00, 'Solicitud desde sucursal', '2025-12-08 15:30:59', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1271, 1197, 350.00, 0.00, 'Solicitud desde sucursal', '2025-12-11 12:04:24', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1272, 1198, 350.00, 0.00, 'Solicitud desde sucursal', '2025-12-11 12:05:41', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1273, 1199, 350.00, 0.00, 'Solicitud desde sucursal', '2025-12-11 12:28:17', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1274, 1200, 350.00, 0.00, 'Solicitud desde sucursal', '2025-12-12 11:16:26', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1275, 1201, 350.00, 0.00, 'Solicitud desde sucursal', '2025-12-12 11:16:46', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1276, 1202, 350.00, 0.00, 'Solicitud desde sucursal', '2026-01-05 11:57:54', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1277, 1203, 350.00, 0.00, 'Solicitud desde sucursal', '2026-01-08 10:14:10', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1278, 1204, 350.00, 0.00, 'Solicitud desde sucursal', '2026-01-08 10:14:12', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1279, 1205, 350.00, 0.00, 'Solicitud desde sucursal', '2026-01-08 13:56:41', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1280, 1206, 350.00, 0.00, 'Solicitud desde sucursal', '2026-01-09 12:28:42', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1281, 1207, 350.00, 0.00, 'Solicitud desde sucursal', '2026-01-09 12:28:44', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1282, 1208, 350.00, 0.00, 'Solicitud desde sucursal', '2026-01-09 13:15:19', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1283, 1209, 350.00, 0.00, 'Solicitud desde sucursal', '2026-01-23 11:50:15', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1284, 1210, 350.00, 0.00, 'Solicitud desde sucursal', '2026-01-23 11:50:25', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1285, 1211, 350.00, 0.00, 'Solicitud desde sucursal', '2026-02-03 09:59:31', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1286, 1212, 350.00, 0.00, 'Solicitud desde sucursal', '2026-02-10 17:37:41', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1287, 1213, 350.00, 0.00, 'Solicitud desde sucursal', '2026-02-10 17:37:43', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1288, 1214, 350.00, 0.00, 'Solicitud desde sucursal', '2026-02-11 17:11:45', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1289, 1215, 350.00, 0.00, 'Solicitud desde sucursal', '2026-02-11 17:11:52', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1290, 1216, 350.00, 0.00, 'Solicitud desde sucursal', '2026-02-13 11:46:15', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1291, 1217, 350.00, 0.00, 'Solicitud desde sucursal', '2026-02-13 11:46:29', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1292, 1218, 350.00, 0.00, 'Solicitud desde sucursal', '2026-02-18 14:12:47', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1293, 1219, 350.00, 0.00, 'Solicitud desde sucursal', '2026-02-25 12:20:23', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1294, 1220, 350.00, 0.00, 'Solicitud desde sucursal', '2026-02-25 12:20:25', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1295, 1221, 350.00, 0.00, 'Solicitud desde sucursal', '2026-03-04 19:34:56', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1296, 1222, 350.00, 0.00, 'Solicitud desde sucursal', '2026-03-04 19:35:04', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1297, 1223, 350.00, 0.00, 'Solicitud desde sucursal', '2026-03-09 10:55:36', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1298, 1224, 350.00, 0.00, 'Solicitud desde sucursal', '2026-03-09 10:55:39', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1299, 1225, 350.00, 0.00, 'Solicitud desde sucursal', '2026-03-11 18:09:22', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1300, 1226, 350.00, 0.00, 'Solicitud desde sucursal', '2026-03-18 10:21:32', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1301, 1227, 350.00, 0.00, 'Solicitud desde sucursal', '2026-03-24 13:43:19', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1302, 1228, 350.00, 0.00, 'Solicitud desde sucursal', '2026-03-27 17:13:31', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1303, 1229, 350.00, 0.00, 'Solicitud desde sucursal', '2026-03-27 17:13:38', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1304, 1230, 350.00, 0.00, 'Solicitud desde sucursal', '2026-03-27 17:17:54', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1305, 1231, 350.00, 0.00, 'Solicitud desde sucursal', '2026-04-06 15:57:45', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1306, 1232, 350.00, 0.00, 'Solicitud desde sucursal', '2026-04-06 15:57:51', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1307, 1233, 350.00, 0.00, 'Solicitud desde sucursal', '2026-04-14 12:30:31', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1308, 1234, 350.00, 0.00, 'Solicitud desde sucursal', '2026-04-15 12:21:11', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1309, 1235, 350.00, 0.00, 'Solicitud desde sucursal', '2026-04-15 13:47:25', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1310, 1236, 350.00, 0.00, 'Solicitud desde sucursal', '2026-04-15 13:47:27', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1311, 1237, 350.00, 0.00, 'Solicitud desde sucursal', '2026-04-15 14:36:42', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1312, 1238, 350.00, 0.00, 'Solicitud desde sucursal', '2026-04-21 12:58:20', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1313, 1239, 350.00, 0.00, 'Solicitud desde sucursal', '2026-04-24 10:33:16', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1314, 1240, 350.00, 0.00, 'Solicitud desde sucursal', '2026-04-24 14:11:39', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1315, 1241, 350.00, 0.00, 'Solicitud desde sucursal', '2026-04-24 14:11:41', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1316, 1242, 350.00, 0.00, 'Solicitud desde sucursal', '2026-04-24 14:16:14', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1317, 1243, 350.00, 0.00, 'Solicitud desde sucursal', '2026-04-25 13:43:48', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1318, 1244, 350.00, 0.00, 'Solicitud desde sucursal', '2026-05-14 12:36:20', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1319, 1245, 350.00, 0.00, 'Solicitud desde sucursal', '2026-05-14 12:36:22', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1320, 1246, 350.00, 0.00, 'Solicitud desde sucursal', '2026-05-14 14:12:21', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1321, 1247, 350.00, 0.00, 'Solicitud desde sucursal', '2026-05-14 14:14:19', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1322, 1248, 350.00, 0.00, 'Solicitud desde sucursal', '2026-05-22 12:49:17', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1323, 1249, 350.00, 0.00, 'Solicitud desde sucursal', '2026-05-22 12:49:17', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1324, 1250, 350.00, 0.00, 'Solicitud desde sucursal', '2026-05-22 19:07:06', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1325, 1251, 350.00, 0.00, 'Solicitud desde sucursal', '2026-05-22 19:07:08', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1326, 1252, 350.00, 0.00, 'Solicitud desde sucursal', '2026-05-26 17:36:26', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1327, 1253, 350.00, 0.00, 'Solicitud desde sucursal', '2026-05-26 17:37:12', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL),
(1328, 1254, 350.00, 0.00, 'Solicitud desde sucursal', '2026-05-29 15:52:08', 8, NULL, NULL, NULL, NULL, '0000-00-00 00:00:00', '', NULL);

-- --------------------------------------------------------

--
-- Estructura para la vista `colaboradores`
--
DROP TABLE IF EXISTS `colaboradores`;

CREATE ALGORITHM=UNDEFINED DEFINER=`laptopfixcomx`@`localhost` SQL SECURITY INVOKER VIEW `colaboradores`  AS SELECT `emp`.`id_empleado` AS `id_emp`, `emp`.`id_usuario` AS `id_us`, `emp`.`porcentaje_pago` AS `porcentaje_pago`, `emp`.`id_major` AS `id_major`, concat(`us`.`nombre_usuario`,if((`us`.`ap_paterno` is not null),concat(' ',`us`.`ap_paterno`),''),if((`us`.`ap_materno` is not null),concat(' ',`us`.`ap_materno`),'')) AS `nombre_completo`, `us`.`telefono` AS `telefono`, `us`.`correo` AS `correo`, `us`.`imagen_url` AS `imagen_url`, `emp`.`token_movil` AS `token_movil`, `us`.`id_sucursal` AS `id_suc_emp`, `suc`.`nombre_sucursal` AS `sucursal`, `us`.`id_perfil` AS `id_perfil`, `per`.`id_rol` AS `id_rol`, `us`.`estatus` AS `estatus` FROM (((`empleados` `emp` join `usuarios` `us` on((`emp`.`id_usuario` = `us`.`id_usuario`))) join `perfiles` `per` on((`per`.`id_perfil` = `us`.`id_perfil`))) left join `sucursales` `suc` on((`us`.`id_sucursal` = `suc`.`id_sucursal`))) WHERE (`us`.`estatus` <> 3) ;

-- --------------------------------------------------------

--
-- Estructura para la vista `orden_detalles`
--
DROP TABLE IF EXISTS `orden_detalles`;

CREATE ALGORITHM=UNDEFINED DEFINER=`laptopfixcomx`@`localhost` SQL SECURITY INVOKER VIEW `orden_detalles`  AS SELECT `ord`.`id_orden` AS `id_orden`, `ord`.`id_garantia` AS `id_garantia`, `ord`.`factura` AS `factura`, `ord`.`descripcion` AS `descripcion`, `ord`.`indicaciones` AS `indicaciones`, `ord`.`id_tipo_orden` AS `id_tipo_orden`, `tos`.`nombre_tipo_orden` AS `tipo_orden`, (case when (`ord`.`tipo_pedido` = 2) then 'Agendado' when (`ord`.`tipo_pedido` = 3) then 'Urgente' when (`ord`.`tipo_pedido` = 4) then 'Garantia' else 'Normal' end) AS `pedido`, `ord`.`id_cliente` AS `id_cliente`, concat(`us`.`nombre_usuario`,if((`us`.`ap_paterno` is not null),concat(' ',`us`.`ap_paterno`),''),if((`us`.`ap_materno` is not null),concat(' ',`us`.`ap_materno`),'')) AS `cliente`, `us`.`correo` AS `correo`, `us`.`telefono` AS `telefono`, `ord`.`id_direccion` AS `id_direccion`, `dir`.`calle` AS `calle`, `dir`.`num_ext` AS `num_ext`, `dir`.`num_int` AS `num_int`, `dir`.`colonia` AS `colonia`, `dir`.`cp` AS `cp`, `dir`.`id_estado` AS `id_estado`, `dir`.`id_municipio` AS `id_municipio`, `estados`.`nombre_estado` AS `estado`, `municipios`.`nombre_municipio` AS `municipio`, `dir`.`latitud` AS `latitud`, `dir`.`longitud` AS `longitud`, `dat`.`id_equipo` AS `id_equipo`, `dat`.`tipo_equipo` AS `tipo_equipo`, `dat`.`marca` AS `marca`, `dat`.`modelo` AS `modelo`, `dat`.`serie` AS `serie`, `dat`.`contrasena_equipo` AS `contrasena_equipo`, `comp`.`id_componente` AS `id_componente`, `comp`.`bateria` AS `bateria`, `comp`.`cargador` AS `cargador`, `comp`.`memoria` AS `memoria`, `comp`.`disco_duro` AS `disco_duro`, `comp`.`mochila` AS `mochila`, `comp`.`otros` AS `otros`, `comp`.`comentario` AS `comentario`, `ord`.`id_empleado` AS `id_empleado`, `emp`.`nombre_completo` AS `empleado`, `ord`.`id_sucursal` AS `id_sucursal`, `suc`.`nombre_sucursal` AS `sucursal`, `ord`.`id_estatus_seguimiento` AS `id_estatus_seguimiento`, `est`.`nombre_estatus` AS `nombre_estatus`, `ord`.`fecha_inicio` AS `fecha_inicio`, `ord`.`fecha_cita` AS `fecha_cita`, `ord`.`fecha_fin` AS `fecha_fin`, `ord`.`major_ayuda` AS `major_ayuda`, `ord`.`estatus` AS `estatus` FROM ((((((((((`ordenes` `ord` join `usuarios` `us` on((`ord`.`id_cliente` = `us`.`id_usuario`))) left join `direcciones` `dir` on((`ord`.`id_direccion` = `dir`.`id_direccion`))) left join `municipios` on(((`dir`.`id_municipio` = `municipios`.`id_municipio`) and (`dir`.`id_estado` = `municipios`.`id_estado`)))) left join `estados` on((`municipios`.`id_estado` = `estados`.`id_estado`))) left join `colaboradores` `emp` on((`ord`.`id_empleado` = `emp`.`id_emp`))) left join `sucursales` `suc` on((`ord`.`id_sucursal` = `suc`.`id_sucursal`))) left join `datos_equipo` `dat` on((`ord`.`id_orden` = `dat`.`id_orden`))) left join `componentes_equipo` `comp` on((`dat`.`id_equipo` = `comp`.`id_equipo`))) left join `estatus` `est` on((`ord`.`id_estatus_seguimiento` = `est`.`id_estatus`))) left join `tipo_ordenServico` `tos` on((`ord`.`id_tipo_orden` = `tos`.`id_tipo_orden`))) WHERE (`us`.`estatus` <> 3) ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `aviso_privacidad`
--
ALTER TABLE `aviso_privacidad`
  ADD PRIMARY KEY (`id_avisoP`);

--
-- Indices de la tabla `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id_banner`);

--
-- Indices de la tabla `carrito`
--
ALTER TABLE `carrito`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_servicio` (`id_servicio`);

--
-- Indices de la tabla `catalogo_servicios`
--
ALTER TABLE `catalogo_servicios`
  ADD PRIMARY KEY (`id_servicio`),
  ADD KEY `id_categoria` (`id_categoria`);

--
-- Indices de la tabla `categorias_servicios`
--
ALTER TABLE `categorias_servicios`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `categoria_estatus`
--
ALTER TABLE `categoria_estatus`
  ADD PRIMARY KEY (`id_categoria_estatus`);

--
-- Indices de la tabla `comentarios`
--
ALTER TABLE `comentarios`
  ADD PRIMARY KEY (`id_comentario`),
  ADD KEY `id_orden` (`id_orden`);

--
-- Indices de la tabla `comentario_imagenes`
--
ALTER TABLE `comentario_imagenes`
  ADD PRIMARY KEY (`id_imagen`),
  ADD KEY `id_comentario` (`id_comentario`);

--
-- Indices de la tabla `componentes_equipo`
--
ALTER TABLE `componentes_equipo`
  ADD PRIMARY KEY (`id_componente`),
  ADD KEY `id_equipo` (`id_equipo`);

--
-- Indices de la tabla `cotizaciones`
--
ALTER TABLE `cotizaciones`
  ADD PRIMARY KEY (`id_cotizacion`),
  ADD KEY `id_orden` (`id_orden`),
  ADD KEY `id_servicio` (`id_servicio`);

--
-- Indices de la tabla `datosFiscales`
--
ALTER TABLE `datosFiscales`
  ADD PRIMARY KEY (`idFiscales`),
  ADD KEY `datosFiscales_ibfk_1` (`id_usuario`),
  ADD KEY `datosFiscales_ibfk_2` (`id_direccion`),
  ADD KEY `datosFiscales_ibfk_3` (`id_regimen`),
  ADD KEY `datosFiscales_ibfk_4` (`id_cfdi`);

--
-- Indices de la tabla `datos_colaborador`
--
ALTER TABLE `datos_colaborador`
  ADD PRIMARY KEY (`id_dato`),
  ADD KEY `fk_empleado_datos` (`id_empleado`);

--
-- Indices de la tabla `datos_equipo`
--
ALTER TABLE `datos_equipo`
  ADD PRIMARY KEY (`id_equipo`),
  ADD KEY `id_orden` (`id_orden`);

--
-- Indices de la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `id_venta` (`id_venta`),
  ADD KEY `id_servicio` (`id_servicio`),
  ADD KEY `id_orden` (`id_orden`),
  ADD KEY `id_estatus` (`id_estatus`);

--
-- Indices de la tabla `diagnostico`
--
ALTER TABLE `diagnostico`
  ADD PRIMARY KEY (`id_diagnostico`),
  ADD KEY `id_orden` (`id_orden`);

--
-- Indices de la tabla `diagnostico_imagenes`
--
ALTER TABLE `diagnostico_imagenes`
  ADD PRIMARY KEY (`id_imagen`),
  ADD KEY `id_diagnostico` (`id_diagnostico`);

--
-- Indices de la tabla `direcciones`
--
ALTER TABLE `direcciones`
  ADD PRIMARY KEY (`id_direccion`),
  ADD KEY `fk_direccion_usuario` (`id_usuario`),
  ADD KEY `fk_estado_municipio` (`id_estado`,`id_municipio`);

--
-- Indices de la tabla `egresos`
--
ALTER TABLE `egresos`
  ADD PRIMARY KEY (`id_egreso`),
  ADD KEY `id_ingreso` (`id_ingreso`),
  ADD KEY `id_sucursal` (`id_sucursal`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD PRIMARY KEY (`id_empleado`),
  ADD KEY `fk_empleado_usuario` (`id_usuario`),
  ADD KEY `fk_empleado_major` (`id_major`);

--
-- Indices de la tabla `empleados_especialidades`
--
ALTER TABLE `empleados_especialidades`
  ADD PRIMARY KEY (`id_empleado`,`id_especialidad`),
  ADD KEY `fk_especialidad_empl` (`id_especialidad`);

--
-- Indices de la tabla `empleados_sucursales`
--
ALTER TABLE `empleados_sucursales`
  ADD PRIMARY KEY (`id_sucursal`,`id_empleado`),
  ADD KEY `fk_empleado_sucursal` (`id_empleado`);

--
-- Indices de la tabla `especialidades`
--
ALTER TABLE `especialidades`
  ADD PRIMARY KEY (`id_especialidad`);

--
-- Indices de la tabla `estados`
--
ALTER TABLE `estados`
  ADD PRIMARY KEY (`id_estado`);

--
-- Indices de la tabla `estatus`
--
ALTER TABLE `estatus`
  ADD PRIMARY KEY (`id_estatus`),
  ADD KEY `id_categoria_estatus` (`id_categoria_estatus`);

--
-- Indices de la tabla `factura`
--
ALTER TABLE `factura`
  ADD PRIMARY KEY (`idFactura`);

--
-- Indices de la tabla `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `favoritos_empleado`
--
ALTER TABLE `favoritos_empleado`
  ADD PRIMARY KEY (`id_usuario`,`id_empleado`),
  ADD KEY `fk_favorito_empleado_usuario` (`id_empleado`);

--
-- Indices de la tabla `favoritos_servicio`
--
ALTER TABLE `favoritos_servicio`
  ADD PRIMARY KEY (`id_favorito`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_servicio` (`id_servicio`);

--
-- Indices de la tabla `favoritos_tecnico`
--
ALTER TABLE `favoritos_tecnico`
  ADD PRIMARY KEY (`id_favorito`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_tecnico` (`id_tecnico`);

--
-- Indices de la tabla `ingresos`
--
ALTER TABLE `ingresos`
  ADD PRIMARY KEY (`id_ingreso`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_sucursal` (`id_sucursal`);

--
-- Indices de la tabla `logestatus`
--
ALTER TABLE `logestatus`
  ADD PRIMARY KEY (`id_log`),
  ADD KEY `id_orden` (`id_orden`),
  ADD KEY `id_estatus` (`id_estatus`);

--
-- Indices de la tabla `log_admin`
--
ALTER TABLE `log_admin`
  ADD PRIMARY KEY (`id_log_admin`),
  ADD KEY `FK_log_usuario` (`id_usuario`);

--
-- Indices de la tabla `log_puntos`
--
ALTER TABLE `log_puntos`
  ADD PRIMARY KEY (`id_log_puntos`),
  ADD KEY `fk_puntos_usuario` (`id_usuario`),
  ADD KEY `fk_puntos_venta` (`id_venta`),
  ADD KEY `fk_puntos_programa` (`id_programa`);

--
-- Indices de la tabla `menu_asociados`
--
ALTER TABLE `menu_asociados`
  ADD KEY `fk_permiso_perfil` (`id_perfil`),
  ADD KEY `fk_permiso_rol` (`id_rol`),
  ADD KEY `fk_permiso_seccion` (`id_seccion`),
  ADD KEY `fk_permiso_modulo` (`id_modulo`);

--
-- Indices de la tabla `modulos`
--
ALTER TABLE `modulos`
  ADD PRIMARY KEY (`id_modulo`);

--
-- Indices de la tabla `municipios`
--
ALTER TABLE `municipios`
  ADD PRIMARY KEY (`id_estado`,`id_municipio`);

--
-- Indices de la tabla `ordenes`
--
ALTER TABLE `ordenes`
  ADD PRIMARY KEY (`id_orden`),
  ADD KEY `id_cliente` (`id_cliente`),
  ADD KEY `id_direccion` (`id_direccion`),
  ADD KEY `id_estatus_seguimiento` (`id_estatus_seguimiento`),
  ADD KEY `id_empleado` (`id_empleado`),
  ADD KEY `id_sucursal` (`id_sucursal`),
  ADD KEY `id_tipo_orden` (`id_tipo_orden`);

--
-- Indices de la tabla `orden_empleado`
--
ALTER TABLE `orden_empleado`
  ADD PRIMARY KEY (`id_orden_empleado`),
  ADD KEY `fk_orden_emp` (`id_orden`),
  ADD KEY `fk_empleado_ord` (`id_empleado`);

--
-- Indices de la tabla `perfiles`
--
ALTER TABLE `perfiles`
  ADD PRIMARY KEY (`id_perfil`),
  ADD KEY `fk_perfil_rol` (`id_rol`);

--
-- Indices de la tabla `programas_lealtad`
--
ALTER TABLE `programas_lealtad`
  ADD PRIMARY KEY (`id_programa`);

--
-- Indices de la tabla `rango_distancia`
--
ALTER TABLE `rango_distancia`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `recuperarContrasena`
--
ALTER TABLE `recuperarContrasena`
  ADD PRIMARY KEY (`idRC`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `regimen_fiscal`
--
ALTER TABLE `regimen_fiscal`
  ADD PRIMARY KEY (`id_regimen`);

--
-- Indices de la tabla `secciones`
--
ALTER TABLE `secciones`
  ADD PRIMARY KEY (`id_seccion`);

--
-- Indices de la tabla `sl_roles`
--
ALTER TABLE `sl_roles`
  ADD PRIMARY KEY (`id_rol`);

--
-- Indices de la tabla `sucursales`
--
ALTER TABLE `sucursales`
  ADD PRIMARY KEY (`id_sucursal`),
  ADD KEY `fk_sucursal_direccion` (`id_direccion`),
  ADD KEY `fk_sucursal_major` (`id_major`);

--
-- Indices de la tabla `tiempo_orden`
--
ALTER TABLE `tiempo_orden`
  ADD PRIMARY KEY (`id_tiempo`);

--
-- Indices de la tabla `tipo_equipo`
--
ALTER TABLE `tipo_equipo`
  ADD PRIMARY KEY (`id_equipo`);

--
-- Indices de la tabla `tipo_fuente`
--
ALTER TABLE `tipo_fuente`
  ADD PRIMARY KEY (`id_fuente`);

--
-- Indices de la tabla `tipo_ordenServico`
--
ALTER TABLE `tipo_ordenServico`
  ADD PRIMARY KEY (`id_tipo_orden`);

--
-- Indices de la tabla `uso_cfdi`
--
ALTER TABLE `uso_cfdi`
  ADD PRIMARY KEY (`id_cfdi`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD KEY `fk_usuario_sucursal` (`id_sucursal`),
  ADD KEY `id_fuente` (`id_fuente`);

--
-- Indices de la tabla `valoracion_orden`
--
ALTER TABLE `valoracion_orden`
  ADD PRIMARY KEY (`id_valoracion`),
  ADD KEY `id_orden` (`id_orden`),
  ADD KEY `id_cliente` (`id_cliente`);

--
-- Indices de la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`id_venta`),
  ADD KEY `id_orden` (`id_orden`),
  ADD KEY `id_estatus` (`id_estatus`),
  ADD KEY `id_empleado` (`id_empleado`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `banners`
--
ALTER TABLE `banners`
  MODIFY `id_banner` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `carrito`
--
ALTER TABLE `carrito`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `catalogo_servicios`
--
ALTER TABLE `catalogo_servicios`
  MODIFY `id_servicio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de la tabla `categorias_servicios`
--
ALTER TABLE `categorias_servicios`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `categoria_estatus`
--
ALTER TABLE `categoria_estatus`
  MODIFY `id_categoria_estatus` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `comentarios`
--
ALTER TABLE `comentarios`
  MODIFY `id_comentario` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `comentario_imagenes`
--
ALTER TABLE `comentario_imagenes`
  MODIFY `id_imagen` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `componentes_equipo`
--
ALTER TABLE `componentes_equipo`
  MODIFY `id_componente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=576;

--
-- AUTO_INCREMENT de la tabla `cotizaciones`
--
ALTER TABLE `cotizaciones`
  MODIFY `id_cotizacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=953;

--
-- AUTO_INCREMENT de la tabla `datosFiscales`
--
ALTER TABLE `datosFiscales`
  MODIFY `idFiscales` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de la tabla `datos_colaborador`
--
ALTER TABLE `datos_colaborador`
  MODIFY `id_dato` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `datos_equipo`
--
ALTER TABLE `datos_equipo`
  MODIFY `id_equipo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1114;

--
-- AUTO_INCREMENT de la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  MODIFY `id_detalle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2411;

--
-- AUTO_INCREMENT de la tabla `diagnostico`
--
ALTER TABLE `diagnostico`
  MODIFY `id_diagnostico` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `diagnostico_imagenes`
--
ALTER TABLE `diagnostico_imagenes`
  MODIFY `id_imagen` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `direcciones`
--
ALTER TABLE `direcciones`
  MODIFY `id_direccion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=411;

--
-- AUTO_INCREMENT de la tabla `egresos`
--
ALTER TABLE `egresos`
  MODIFY `id_egreso` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `empleados`
--
ALTER TABLE `empleados`
  MODIFY `id_empleado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT de la tabla `especialidades`
--
ALTER TABLE `especialidades`
  MODIFY `id_especialidad` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `estatus`
--
ALTER TABLE `estatus`
  MODIFY `id_estatus` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de la tabla `factura`
--
ALTER TABLE `factura`
  MODIFY `idFactura` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT de la tabla `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `favoritos_servicio`
--
ALTER TABLE `favoritos_servicio`
  MODIFY `id_favorito` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=665;

--
-- AUTO_INCREMENT de la tabla `favoritos_tecnico`
--
ALTER TABLE `favoritos_tecnico`
  MODIFY `id_favorito` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=492;

--
-- AUTO_INCREMENT de la tabla `ingresos`
--
ALTER TABLE `ingresos`
  MODIFY `id_ingreso` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `logestatus`
--
ALTER TABLE `logestatus`
  MODIFY `id_log` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1533;

--
-- AUTO_INCREMENT de la tabla `log_admin`
--
ALTER TABLE `log_admin`
  MODIFY `id_log_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `log_puntos`
--
ALTER TABLE `log_puntos`
  MODIFY `id_log_puntos` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=155;

--
-- AUTO_INCREMENT de la tabla `modulos`
--
ALTER TABLE `modulos`
  MODIFY `id_modulo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `ordenes`
--
ALTER TABLE `ordenes`
  MODIFY `id_orden` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1255;

--
-- AUTO_INCREMENT de la tabla `orden_empleado`
--
ALTER TABLE `orden_empleado`
  MODIFY `id_orden_empleado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=893;

--
-- AUTO_INCREMENT de la tabla `perfiles`
--
ALTER TABLE `perfiles`
  MODIFY `id_perfil` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `programas_lealtad`
--
ALTER TABLE `programas_lealtad`
  MODIFY `id_programa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `rango_distancia`
--
ALTER TABLE `rango_distancia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `recuperarContrasena`
--
ALTER TABLE `recuperarContrasena`
  MODIFY `idRC` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=206;

--
-- AUTO_INCREMENT de la tabla `regimen_fiscal`
--
ALTER TABLE `regimen_fiscal`
  MODIFY `id_regimen` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=627;

--
-- AUTO_INCREMENT de la tabla `secciones`
--
ALTER TABLE `secciones`
  MODIFY `id_seccion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de la tabla `sl_roles`
--
ALTER TABLE `sl_roles`
  MODIFY `id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `sucursales`
--
ALTER TABLE `sucursales`
  MODIFY `id_sucursal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `tiempo_orden`
--
ALTER TABLE `tiempo_orden`
  MODIFY `id_tiempo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `tipo_equipo`
--
ALTER TABLE `tipo_equipo`
  MODIFY `id_equipo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `tipo_fuente`
--
ALTER TABLE `tipo_fuente`
  MODIFY `id_fuente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `tipo_ordenServico`
--
ALTER TABLE `tipo_ordenServico`
  MODIFY `id_tipo_orden` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=394;

--
-- AUTO_INCREMENT de la tabla `valoracion_orden`
--
ALTER TABLE `valoracion_orden`
  MODIFY `id_valoracion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT de la tabla `ventas`
--
ALTER TABLE `ventas`
  MODIFY `id_venta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1329;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `carrito`
--
ALTER TABLE `carrito`
  ADD CONSTRAINT `carrito_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `carrito_ibfk_2` FOREIGN KEY (`id_servicio`) REFERENCES `catalogo_servicios` (`id_servicio`);

--
-- Filtros para la tabla `comentarios`
--
ALTER TABLE `comentarios`
  ADD CONSTRAINT `comentarios_ibfk_1` FOREIGN KEY (`id_orden`) REFERENCES `ordenes` (`id_orden`);

--
-- Filtros para la tabla `comentario_imagenes`
--
ALTER TABLE `comentario_imagenes`
  ADD CONSTRAINT `comentario_imagenes_ibfk_1` FOREIGN KEY (`id_comentario`) REFERENCES `comentarios` (`id_comentario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `componentes_equipo`
--
ALTER TABLE `componentes_equipo`
  ADD CONSTRAINT `componentes_equipo_ibfk_1` FOREIGN KEY (`id_equipo`) REFERENCES `datos_equipo` (`id_equipo`);

--
-- Filtros para la tabla `cotizaciones`
--
ALTER TABLE `cotizaciones`
  ADD CONSTRAINT `cotizaciones_ibfk_1` FOREIGN KEY (`id_orden`) REFERENCES `ordenes` (`id_orden`),
  ADD CONSTRAINT `cotizaciones_ibfk_2` FOREIGN KEY (`id_servicio`) REFERENCES `catalogo_servicios` (`id_servicio`);

--
-- Filtros para la tabla `datosFiscales`
--
ALTER TABLE `datosFiscales`
  ADD CONSTRAINT `datosFiscales_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `datosFiscales_ibfk_2` FOREIGN KEY (`id_direccion`) REFERENCES `direcciones` (`id_direccion`),
  ADD CONSTRAINT `datosFiscales_ibfk_3` FOREIGN KEY (`id_regimen`) REFERENCES `regimen_fiscal` (`id_regimen`),
  ADD CONSTRAINT `datosFiscales_ibfk_4` FOREIGN KEY (`id_cfdi`) REFERENCES `uso_cfdi` (`id_cfdi`);

--
-- Filtros para la tabla `datos_colaborador`
--
ALTER TABLE `datos_colaborador`
  ADD CONSTRAINT `fk_empleado_datos` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `datos_equipo`
--
ALTER TABLE `datos_equipo`
  ADD CONSTRAINT `datos_equipo_ibfk_1` FOREIGN KEY (`id_orden`) REFERENCES `ordenes` (`id_orden`);

--
-- Filtros para la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  ADD CONSTRAINT `detalle_venta_ibfk_1` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id_venta`),
  ADD CONSTRAINT `detalle_venta_ibfk_2` FOREIGN KEY (`id_servicio`) REFERENCES `catalogo_servicios` (`id_servicio`),
  ADD CONSTRAINT `detalle_venta_ibfk_3` FOREIGN KEY (`id_orden`) REFERENCES `ordenes` (`id_orden`),
  ADD CONSTRAINT `detalle_venta_ibfk_4` FOREIGN KEY (`id_estatus`) REFERENCES `estatus` (`id_estatus`);

--
-- Filtros para la tabla `diagnostico`
--
ALTER TABLE `diagnostico`
  ADD CONSTRAINT `diagnostico_ibfk_1` FOREIGN KEY (`id_orden`) REFERENCES `ordenes` (`id_orden`);

--
-- Filtros para la tabla `diagnostico_imagenes`
--
ALTER TABLE `diagnostico_imagenes`
  ADD CONSTRAINT `diagnostico_imagenes_ibfk_1` FOREIGN KEY (`id_diagnostico`) REFERENCES `diagnostico` (`id_diagnostico`) ON DELETE CASCADE;

--
-- Filtros para la tabla `direcciones`
--
ALTER TABLE `direcciones`
  ADD CONSTRAINT `fk_direccion_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_estado_municipio` FOREIGN KEY (`id_estado`,`id_municipio`) REFERENCES `municipios` (`id_estado`, `id_municipio`);

--
-- Filtros para la tabla `egresos`
--
ALTER TABLE `egresos`
  ADD CONSTRAINT `egresos_ibfk_1` FOREIGN KEY (`id_ingreso`) REFERENCES `ingresos` (`id_ingreso`),
  ADD CONSTRAINT `egresos_ibfk_2` FOREIGN KEY (`id_sucursal`) REFERENCES `sucursales` (`id_sucursal`) ON UPDATE CASCADE,
  ADD CONSTRAINT `egresos_ibfk_3` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD CONSTRAINT `fk_empleado_major` FOREIGN KEY (`id_major`) REFERENCES `empleados` (`id_empleado`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_empleado_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `empleados_especialidades`
--
ALTER TABLE `empleados_especialidades`
  ADD CONSTRAINT `fk_empleado_esp` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_especialidad_empl` FOREIGN KEY (`id_especialidad`) REFERENCES `especialidades` (`id_especialidad`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `empleados_sucursales`
--
ALTER TABLE `empleados_sucursales`
  ADD CONSTRAINT `fk_empleado_sucursal` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_sucursal_empleado` FOREIGN KEY (`id_sucursal`) REFERENCES `sucursales` (`id_sucursal`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `estatus`
--
ALTER TABLE `estatus`
  ADD CONSTRAINT `estatus_ibfk_1` FOREIGN KEY (`id_categoria_estatus`) REFERENCES `categoria_estatus` (`id_categoria_estatus`);

--
-- Filtros para la tabla `favoritos_empleado`
--
ALTER TABLE `favoritos_empleado`
  ADD CONSTRAINT `fk_favorito_empleado_usuario` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_favorito_usuario_emp` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `favoritos_servicio`
--
ALTER TABLE `favoritos_servicio`
  ADD CONSTRAINT `favoritos_servicio_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `favoritos_servicio_ibfk_2` FOREIGN KEY (`id_servicio`) REFERENCES `catalogo_servicios` (`id_servicio`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `favoritos_tecnico`
--
ALTER TABLE `favoritos_tecnico`
  ADD CONSTRAINT `favoritos_tecnico_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `favoritos_tecnico_ibfk_2` FOREIGN KEY (`id_tecnico`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `ingresos`
--
ALTER TABLE `ingresos`
  ADD CONSTRAINT `ingresos_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `ingresos_ibfk_2` FOREIGN KEY (`id_sucursal`) REFERENCES `sucursales` (`id_sucursal`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `logestatus`
--
ALTER TABLE `logestatus`
  ADD CONSTRAINT `logestatus_ibfk_1` FOREIGN KEY (`id_orden`) REFERENCES `ordenes` (`id_orden`),
  ADD CONSTRAINT `logestatus_ibfk_2` FOREIGN KEY (`id_estatus`) REFERENCES `estatus` (`id_estatus`);

--
-- Filtros para la tabla `log_admin`
--
ALTER TABLE `log_admin`
  ADD CONSTRAINT `FK_log_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `log_puntos`
--
ALTER TABLE `log_puntos`
  ADD CONSTRAINT `fk_puntos_programa` FOREIGN KEY (`id_programa`) REFERENCES `programas_lealtad` (`id_programa`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_puntos_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_puntos_venta` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id_venta`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `menu_asociados`
--
ALTER TABLE `menu_asociados`
  ADD CONSTRAINT `fk_permiso_modulo` FOREIGN KEY (`id_modulo`) REFERENCES `modulos` (`id_modulo`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_permiso_perfil` FOREIGN KEY (`id_perfil`) REFERENCES `perfiles` (`id_perfil`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_permiso_rol` FOREIGN KEY (`id_rol`) REFERENCES `sl_roles` (`id_rol`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_permiso_seccion` FOREIGN KEY (`id_seccion`) REFERENCES `secciones` (`id_seccion`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `municipios`
--
ALTER TABLE `municipios`
  ADD CONSTRAINT `municipios_ibfk_1` FOREIGN KEY (`id_estado`) REFERENCES `estados` (`id_estado`);

--
-- Filtros para la tabla `ordenes`
--
ALTER TABLE `ordenes`
  ADD CONSTRAINT `ordenes_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `ordenes_ibfk_2` FOREIGN KEY (`id_direccion`) REFERENCES `direcciones` (`id_direccion`),
  ADD CONSTRAINT `ordenes_ibfk_3` FOREIGN KEY (`id_estatus_seguimiento`) REFERENCES `estatus` (`id_estatus`),
  ADD CONSTRAINT `ordenes_ibfk_4` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`),
  ADD CONSTRAINT `ordenes_ibfk_5` FOREIGN KEY (`id_sucursal`) REFERENCES `sucursales` (`id_sucursal`),
  ADD CONSTRAINT `ordenes_ibfk_6` FOREIGN KEY (`id_tipo_orden`) REFERENCES `tipo_ordenServico` (`id_tipo_orden`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
