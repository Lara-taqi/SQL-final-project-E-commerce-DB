-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 20, 2025 at 10:58 PM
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
-- Database: `ecommerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `name`, `description`) VALUES
(1, 'Clothing', NULL),
(2, 'Electronics', NULL),
(3, 'Furniture', NULL),
(4, 'Beauty', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `orderitems`
--

CREATE TABLE `orderitems` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orderitems`
--

INSERT INTO `orderitems` (`order_item_id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, 1, 2, 50),
(2, 1, 5, 1, 1025),
(3, 2, 1, 5, 50),
(4, 2, 9, 1, 25),
(5, 2, 10, 4, 5),
(6, 2, 2, 1, 15),
(7, 2, 7, 1, 10),
(8, 3, 6, 1, 999),
(9, 3, 9, 1, 87),
(10, 4, 5, 1, 1025),
(11, 5, 1, 2, 50),
(12, 5, 4, 1, 875),
(13, 5, 9, 2, 87),
(14, 5, 3, 4, 18),
(15, 5, 6, 1, 999);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `order_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(255) DEFAULT NULL
) ;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `user_id`, `order_date`, `status`) VALUES
(1, 1, '2025-09-20 13:28:10', 'Shipped'),
(2, 6, '2025-09-20 13:28:10', 'Pending'),
(3, 4, '2025-09-20 13:28:10', 'Pending'),
(4, 3, '2025-09-20 13:28:10', 'Pending'),
(5, 2, '2025-09-20 13:28:10', 'Pending');

-- --------------------------------------------------------

--
-- Stand-in structure for view `ordersdetails`
-- (See below for the actual view)
--
CREATE TABLE `ordersdetails` (
`order_id` int(11)
,`user_name` varchar(255)
,`product_name` varchar(255)
,`total_price` bigint(21)
);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `name`, `description`, `price`, `stock`, `category_id`, `created_at`) VALUES
(1, 't-shirt', ' black cotton t-shirt', 50, 233, 1, '2025-09-20 13:19:58'),
(2, 'skirt', 'long jeans skirt', 15, 97, 1, '2025-09-20 13:19:58'),
(3, 'pants', 'cargo pants', 18, 50, 1, '2025-09-20 13:19:58'),
(4, 'laptop', 'victus hp laptop', 875, 20, 2, '2025-09-20 13:19:58'),
(5, 'phone', 'iphone 17', 1025, 349, 2, '2025-09-20 13:19:58'),
(6, 'TV', 'g-gard tv 60 inch ', 999, 148, 2, '2025-09-20 13:19:58'),
(7, 'table', 'study table', 10, 27, 3, '2025-09-20 13:19:58'),
(8, 'bookcases', 'A sturdy wooden bookcase with 5 adjustable shelves', 87, 46, 3, '2025-09-20 13:19:58'),
(9, 'Liquid Foundation – Matte Finish', 'A lightweight liquid foundation that provides full coverage with a smooth matte finish', 25, 52, 4, '2025-09-20 13:19:58'),
(10, 'Purifying Clay Mask – Deep Clean', 'A detoxifying clay mask formulated with natural kaolin and bentonite clay to draw out impurities', 5, 76, 4, '2025-09-20 13:19:58');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `name`, `email`, `password`, `created_at`) VALUES
(1, 'lara', 'lara@gmail.com', '123', '2025-09-20 11:19:11'),
(2, 'jhon', 'john@gmail.com', '456', '2025-09-20 11:19:11'),
(3, 'sam', 'sam@gmail.com', '159', '2025-09-20 11:19:11'),
(4, 'bark', 'bark@gmail.com', '753', '2025-09-20 11:19:11'),
(5, 'off', 'off@gmail.com', '258', '2025-09-20 11:19:11'),
(6, 'alex', 'alex@gmail.com', '951', '2025-09-20 11:19:11');

-- --------------------------------------------------------

--
-- Structure for view `ordersdetails`
--
DROP TABLE IF EXISTS `ordersdetails`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `ordersdetails`  AS SELECT `orders`.`order_id` AS `order_id`, `users`.`name` AS `user_name`, `products`.`name` AS `product_name`, `orderitems`.`quantity`* `orderitems`.`price` AS `total_price` FROM (((`orders` join `orderitems` on(`orders`.`order_id` = `orderitems`.`order_id`)) join `users` on(`orders`.`user_id` = `users`.`user_id`)) join `products` on(`orderitems`.`product_id` = `products`.`product_id`)) ORDER BY `orders`.`order_id` ASC ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `orderitems`
--
ALTER TABLE `orderitems`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `orderitems`
--
ALTER TABLE `orderitems`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orderitems`
--
ALTER TABLE `orderitems`
  ADD CONSTRAINT `orderitems_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `orderitems_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
