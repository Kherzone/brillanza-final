-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 05, 2025 at 06:04 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `usuariosdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `carrito_items`
--

CREATE TABLE `carrito_items` (
  `id` int(11) NOT NULL,
  `session_id` varchar(64) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL DEFAULT 1,
  `precio_unit` decimal(10,2) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `carrito_items`
--

INSERT INTO `carrito_items` (`id`, `session_id`, `user_id`, `producto_id`, `cantidad`, `precio_unit`, `created_at`, `updated_at`) VALUES
(14, 'mqn7v5s87c97vpr2v7o4l2n07c', 1, 1, 3, 125.00, '2025-10-27 12:27:53', '2025-10-27 12:52:53'),
(15, 'mqn7v5s87c97vpr2v7o4l2n07c', 1, 3, 1, 220.00, '2025-10-27 12:28:02', '2025-10-27 12:28:02'),
(16, 'mqn7v5s87c97vpr2v7o4l2n07c', 1, 6, 1, 315.75, '2025-10-27 12:54:21', '2025-10-27 12:54:21');

-- --------------------------------------------------------

--
-- Table structure for table `inventario_movimientos`
--

CREATE TABLE `inventario_movimientos` (
  `id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `tipo` varchar(20) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `referencia` varchar(64) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventario_movimientos`
--

INSERT INTO `inventario_movimientos` (`id`, `producto_id`, `tipo`, `cantidad`, `referencia`, `created_at`) VALUES
(1, 2, 'salida', -9, 'PED-1', '2025-10-27 11:40:00'),
(2, 3, 'salida', -1, 'PED-2', '2025-10-27 11:43:33'),
(3, 3, 'salida', -1, 'PED-3', '2025-10-29 12:09:27'),
(4, 2, 'salida', -1, 'PED-4', '2025-10-29 12:31:54'),
(5, 3, 'salida', -1, 'PED-4', '2025-10-29 12:31:54'),
(6, 1, 'salida', -1, 'PED-5', '2025-11-05 12:00:23'),
(7, 2, 'salida', -1, 'PED-5', '2025-11-05 12:00:23');

-- --------------------------------------------------------

--
-- Table structure for table `pedidos`
--

CREATE TABLE `pedidos` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'creado',
  `subtotal` decimal(10,2) NOT NULL,
  `impuestos` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pedidos`
--

INSERT INTO `pedidos` (`id`, `user_id`, `estado`, `subtotal`, `impuestos`, `total`, `created_at`) VALUES
(1, 1, 'creado', 1624.50, 0.00, 1624.50, '2025-10-27 11:40:00'),
(2, 1, 'creado', 220.00, 0.00, 220.00, '2025-10-27 11:43:33'),
(3, 1, 'creado', 220.00, 0.00, 220.00, '2025-10-29 12:09:27'),
(4, 2, 'creado', 400.50, 0.00, 400.50, '2025-10-29 12:31:54'),
(5, 1, 'creado', 305.50, 0.00, 305.50, '2025-11-05 12:00:23');

-- --------------------------------------------------------

--
-- Table structure for table `pedido_items`
--

CREATE TABLE `pedido_items` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `titulo_snapshot` varchar(255) NOT NULL,
  `precio_unit` decimal(10,2) NOT NULL,
  `cantidad` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pedido_items`
--

INSERT INTO `pedido_items` (`id`, `pedido_id`, `producto_id`, `titulo_snapshot`, `precio_unit`, `cantidad`) VALUES
(1, 1, 2, 'Collar Lágrima de Luna', 180.50, 9),
(2, 2, 3, 'Aretes de Filigrana Dorada', 220.00, 1),
(3, 3, 3, 'Aretes de Filigrana Dorada', 220.00, 1),
(4, 4, 2, 'Collar Lágrima de Luna', 180.50, 1),
(5, 4, 3, 'Aretes de Filigrana Dorada', 220.00, 1),
(6, 5, 1, 'Anillo Sol de Medianoche', 125.00, 1),
(7, 5, 2, 'Collar Lágrima de Luna', 180.50, 1);

-- --------------------------------------------------------

--
-- Table structure for table `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `titulo` varchar(120) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL DEFAULT 0.00,
  `categoria` varchar(40) DEFAULT 'general',
  `imagen_url` varchar(255) DEFAULT NULL,
  `creado_en` datetime DEFAULT current_timestamp(),
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `stock` int(11) NOT NULL DEFAULT 0,
  `stock_min` int(11) NOT NULL DEFAULT 5
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `productos`
--

INSERT INTO `productos` (`id`, `titulo`, `descripcion`, `precio`, `categoria`, `imagen_url`, `creado_en`, `activo`, `stock`, `stock_min`) VALUES
(1, 'Anillo Sol de Medianoche', '', 125.00, 'anillos', 'https://pandorapa.vtexassets.com/arquivos/ids/221151/162674C01_2.png?v=638858150150500000', '2025-10-16 12:23:59', 1, 4, 5),
(2, 'Collar Lágrima de Luna', '', 180.50, 'collares', 'https://cdnx.jumpseller.com/quimera-jewelry/image/47946755/resize/1000/1000?1713976669', '2025-10-16 12:23:59', 1, 8, 5),
(3, 'Aretes de Filigrana Dorada', 'Aretes hechos a mano con la técnica de filigrana, bañados en oro de 24k. Ligeros y detallados.', 220.00, 'aretes', 'https://www.pedrajoyas.com.ec/cdn/shop/files/Aretes-filigrana-alas-dorado-3.jpg?v=1733366346&width=416', '2025-10-16 12:23:59', 1, 0, 5),
(4, 'Pulsera Río de Zafiros', 'Pulsera de plata con una hilera de zafiros azules engarzados. Cierre de seguridad.', 450.00, 'pulseras', 'https://cdn-media.glamira.com/media/product/newgeneration/view/1/sku/tressa/diamond/sapphire_AAA/alloycolour/white.jpg', '2025-10-16 12:23:59', 1, 6, 5),
(5, 'Anillo Corona Real', 'Impresionante anillo de platino con incrustaciones de pequeños diamantes y un rubí central.', 2100.00, 'anillos', 'https://napoleonejoyas.us/cdn/shop/files/photo_5010271606861312435_y.jpg?v=1755632583', '2025-10-16 12:23:59', 1, 8, 5),
(6, 'Dije Corazón Eterno', '', 315.75, 'collares', 'https://i0.wp.com/joyeriadiarjo.com/wp-content/uploads/2022/04/Corazon-con-cadena-Plata-3.jpg?fit=1200%2C900&ssl=1', '2025-10-16 12:23:59', 1, 4, 5),
(7, 'Aretes Gota de Esmeralda', '', 980.00, 'aretes', 'https://liriajewels.com.mx/cdn/shop/files/28_700x700.png?v=1724143651', '2025-10-16 12:23:59', 1, 7, 5),
(8, 'Aretes Bolita', '', 140.00, 'general', 'https://www.pedrajoyas.com.ec/cdn/shop/files/Aretes-bola-lisa-6mm.jpg?v=1695934143&width=1920', '2025-10-21 12:40:18', 0, 7, 5);

-- --------------------------------------------------------

--
-- Table structure for table `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `tema` varchar(20) DEFAULT 'claro',
  `ultimo_login` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `email`, `password`, `tema`, `ultimo_login`) VALUES
(1, 'Kevin Machado', 'machadokevin334@gmail.com', '$2y$10$PKrDqY.vAQ9O72XVJePoxemTUP0ogRHG0bvEPK2jtt9YLTRe0oV/.', 'oscuro', '2025-11-05 11:57:28'),
(2, 'Queson', 'machadokevin334@gmail.come', '$2y$10$hvt19jrsR4Fy/lBht.KIbOF4DkRQXYoZGC40ZrEw3RWAxmpWk59XS', 'claro', '2025-10-29 12:30:25');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `carrito_items`
--
ALTER TABLE `carrito_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `session_id` (`session_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `producto_id` (`producto_id`);

--
-- Indexes for table `inventario_movimientos`
--
ALTER TABLE `inventario_movimientos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `producto_id` (`producto_id`),
  ADD KEY `tipo` (`tipo`);

--
-- Indexes for table `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pedido_items`
--
ALTER TABLE `pedido_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pedido_id` (`pedido_id`),
  ADD KEY `producto_id` (`producto_id`);

--
-- Indexes for table `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `carrito_items`
--
ALTER TABLE `carrito_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `inventario_movimientos`
--
ALTER TABLE `inventario_movimientos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pedido_items`
--
ALTER TABLE `pedido_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `carrito_items`
--
ALTER TABLE `carrito_items`
  ADD CONSTRAINT `fk_carrito_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);

--
-- Constraints for table `inventario_movimientos`
--
ALTER TABLE `inventario_movimientos`
  ADD CONSTRAINT `fk_inv_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);

--
-- Constraints for table `pedido_items`
--
ALTER TABLE `pedido_items`
  ADD CONSTRAINT `fk_pi_pedido` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`),
  ADD CONSTRAINT `fk_pi_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
