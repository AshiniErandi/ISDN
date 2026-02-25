-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 25, 2026 at 07:14 PM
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
-- Database: `islandlink_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `cart_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `status` enum('OPEN','CHECKED_OUT') DEFAULT 'OPEN',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`cart_id`, `user_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 5, 'CHECKED_OUT', '2026-02-25 15:57:28', '2026-02-25 16:19:26'),
(2, 10, 'CHECKED_OUT', '2026-02-25 19:13:45', '2026-02-25 19:13:57');

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `cart_item_id` int(11) NOT NULL,
  `cart_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL DEFAULT 1,
  `unit_price` decimal(10,2) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`cart_item_id`, `cart_id`, `product_id`, `qty`, `unit_price`, `created_at`, `updated_at`) VALUES
(2, 1, 1, 1, 350.00, '2026-02-25 15:57:37', '2026-02-25 15:57:37'),
(3, 2, 2, 1, 150.00, '2026-02-25 19:13:45', '2026-02-25 19:13:45');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`) VALUES
(3, 'Beverages'),
(1, 'Home Cleaning'),
(2, 'Packaged Foods'),
(4, 'Personal Care');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `user_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `district` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`user_id`, `customer_id`, `username`, `email`, `profile_image`, `address`, `district`, `created_at`) VALUES
(5, 1, 'Nethmini', 'nethmini13@gmail.com', NULL, 'peradeniya, kandy', 'kandy', '2026-02-25 10:26:40'),
(10, 2, 'Semini', 'semini2003@gmail.com', 'Images/profiles/c_1772026794_1322.jpg', 'Peradeniya, Kandy', 'Kandy', '2026-02-25 13:39:54');

-- --------------------------------------------------------

--
-- Table structure for table `deliveries`
--

CREATE TABLE `deliveries` (
  `delivery_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `vehicle_id` int(11) DEFAULT NULL,
  `delivery_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Scheduled'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `deliveries`
--

INSERT INTO `deliveries` (`delivery_id`, `order_id`, `vehicle_id`, `delivery_date`, `status`) VALUES
(1, 1, 1, '2026-02-28', 'Delivered'),
(2, 2, 2, '2026-02-26', 'Out for Delivery'),
(3, 3, 3, '2026-02-27', 'Scheduled'),
(4, 1, 2, '2026-02-28', 'Delivered'),
(5, 4, 3, '2026-02-26', 'Delivered'),
(6, 1, 1, '2026-02-28', 'Scheduled'),
(7, 5, 3, '2026-02-28', 'Delivered');

-- --------------------------------------------------------

--
-- Table structure for table `invoice`
--

CREATE TABLE `invoice` (
  `invoice_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `invoice_date` datetime DEFAULT current_timestamp(),
  `total_amount` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `invoice`
--

INSERT INTO `invoice` (`invoice_id`, `order_id`, `invoice_date`, `total_amount`) VALUES
(1, 7, '2026-02-25 16:19:26', 350.00),
(2, 8, '2026-02-25 19:13:57', 150.00);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `retailer_name` varchar(100) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `order_number` varchar(50) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `total_products` int(11) NOT NULL DEFAULT 0,
  `order_status` enum('Pending','Processing','Shipped','Delivered','Cancelled','Confirmed') DEFAULT 'Pending',
  `payment_status` enum('Unpaid','Paid') DEFAULT 'Unpaid',
  `estimated_delivery` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `retailer_name`, `user_id`, `order_number`, `total_amount`, `total_products`, `order_status`, `payment_status`, `estimated_delivery`, `created_at`) VALUES
(1, 'ABC Stores', 1, 'ORD-000001', 15000.00, 0, '', 'Unpaid', NULL, '2026-02-24 14:19:51'),
(2, 'XYZ Supermarket', 1, 'ORD-000002', 0.00, 0, '', 'Unpaid', NULL, '2026-02-19 18:30:00'),
(3, 'ABC Retail', 1, 'ORD-000003', 0.00, 0, '', 'Unpaid', NULL, '2026-02-20 18:30:00'),
(4, 'Fresh Mart', 1, 'ORD-000004', 0.00, 0, '', 'Unpaid', NULL, '2026-02-21 18:30:00'),
(5, 'City Grocers', 1, 'ORD-000005', 0.00, 0, 'Processing', 'Unpaid', NULL, '2026-02-22 18:30:00'),
(7, NULL, 5, 'ORD1772016566', 350.00, 1, 'Confirmed', 'Paid', '2026-02-28', '2026-02-25 10:49:26'),
(8, NULL, 10, 'ORD1772027037', 150.00, 1, 'Confirmed', 'Paid', '2026-02-28', '2026-02-25 13:43:57');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `qty` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`order_item_id`, `order_id`, `product_id`, `product_name`, `qty`, `unit_price`, `subtotal`) VALUES
(1, 7, 1, 'Coca Cola 1L', 1, 350.00, 350.00),
(2, 8, 2, 'Maggie ', 1, 150.00, 150.00);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `product_name` varchar(150) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `stock_qty` int(11) NOT NULL DEFAULT 0,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `category_id`, `product_name`, `price`, `image_path`, `stock_qty`, `status`, `created_at`) VALUES
(1, 3, 'Coca Cola 1L', 450.00, NULL, 17, 'Active', '2026-02-23 21:04:34'),
(2, 2, 'Maggie ', 150.00, NULL, 3, 'Active', '2026-02-24 14:44:00');

-- --------------------------------------------------------

--
-- Table structure for table `rdc`
--

CREATE TABLE `rdc` (
  `rdc_id` int(11) NOT NULL,
  `rdc_name` varchar(100) NOT NULL,
  `province` varchar(80) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rdc`
--

INSERT INTO `rdc` (`rdc_id`, `rdc_name`, `province`, `address`) VALUES
(1, 'Colombo RDC', 'Western', 'Colombo, Sri Lanka'),
(2, 'Kandy RDC', 'Central', 'Kandy, Sri Lanka'),
(3, 'North RDC', 'North', 'Jaffna'),
(4, 'South RDC', 'South', 'Galle'),
(5, 'East RDC', 'East', 'Batticaloa'),
(6, 'West RDC', 'West', 'Colombo'),
(7, 'Central RDC', 'Central', 'Kandy');

-- --------------------------------------------------------

--
-- Table structure for table `returns`
--

CREATE TABLE `returns` (
  `return_id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `returns`
--

INSERT INTO `returns` (`return_id`, `product_id`, `quantity`, `status`, `created_at`) VALUES
(1, 1, 2, 'Approved', '2026-02-24 14:46:20');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`role_id`, `role_name`) VALUES
(1, 'ADMIN'),
(5, 'CUSTOMER'),
(4, 'HO_MANAGER'),
(3, 'LOGISTICS'),
(2, 'RDC_STAFF');

-- --------------------------------------------------------

--
-- Table structure for table `staff_profile`
--

CREATE TABLE `staff_profile` (
  `staff_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `rdc_id` int(11) NOT NULL,
  `staff_type` enum('RDC_STAFF','LOGISTICS','HO_MANAGER','ADMIN') NOT NULL DEFAULT 'RDC_STAFF'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stock_transfers`
--

CREATE TABLE `stock_transfers` (
  `transfer_id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `from_rdc` int(11) DEFAULT NULL,
  `to_rdc` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock_transfers`
--

INSERT INTO `stock_transfers` (`transfer_id`, `product_id`, `from_rdc`, `to_rdc`, `quantity`, `status`, `created_at`) VALUES
(2, 2, 1, 3, 12, 'Pending', '2026-02-24 14:44:23'),
(3, 2, 1, 6, 8, 'Pending', '2026-02-24 14:53:03'),
(4, 2, 1, 4, 10, 'Pending', '2026-02-24 14:54:34'),
(5, 1, 1, 2, 3, 'Pending', '2026-02-25 16:34:52');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `status` enum('Active','Disabled') NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `role_id`, `full_name`, `email`, `password_hash`, `status`, `created_at`) VALUES
(1, 1, 'System Admin', 'admin@islandlink.com', '$2y$10$aUFm5jmZ2Jl4LqmFbMNE6uO0KikrNLrVLoX1IxCS.i2j9u0Zy2aRC', 'Active', '2026-02-23 12:45:24'),
(5, 5, 'Nethmini', 'nethmini13@gmail.com', '$2y$10$tlgOeTjMrzWqzCw/2z.jMOblp2a/IAr7.n2GcLHFokeirmK.P6dm2', 'Active', '2026-02-25 10:26:40'),
(6, 2, 'Roshan Fernando', 'roshan35@islandlink.com', '$2y$10$avfDi0XQgPx4mE8C7nkio.kdwsWds5UzDKj6aNVL0863gD2iG6c4K', 'Active', '2026-02-25 11:40:33'),
(7, 2, 'john', 'john@islandlink.com', '$2y$10$pqmnoUavfpRyWN.Gm9fw0.L3OhV.XkRQaA3GzXMPGMvD.8E9jM482', 'Active', '2026-02-25 11:41:35'),
(8, 3, 'nimal', 'logistics.nimal@islandlink.com', '$2y$10$PHj/hCFOl9pC948.hMUwpeYPzYFq3Th/TyJ14lQyyOtFde6GP7ae6', 'Active', '2026-02-25 11:42:09'),
(9, 4, 'dilani', 'ho.dilani@islandlink.com', '$2y$10$/NuY7C2x13adrREokSRBserkHwGENZfMvHwYk0zUEVAECnxqpYcKW', 'Active', '2026-02-25 11:42:44'),
(10, 5, 'Semini', 'semini2003@gmail.com', '$2y$10$mqUBtANJi0TbwEH9RlAzEO60MNxZ/CQ81jwQZzdNNacgcbKWOcoLi', 'Active', '2026-02-25 13:39:54'),
(11, 2, 'Lahiru Perera', 'lahiru16@gmail.com', '$2y$10$d31COXMJPusPB0UX6ZpcMOU/JjkkL.yIrxgGm3gC7/nxriF9vx7kW', 'Active', '2026-02-25 13:58:56');

-- --------------------------------------------------------

--
-- Table structure for table `vehicles`
--

CREATE TABLE `vehicles` (
  `vehicle_id` int(11) NOT NULL,
  `vehicle_name` varchar(50) NOT NULL,
  `driver_name` varchar(100) DEFAULT NULL,
  `current_location` varchar(100) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vehicles`
--

INSERT INTO `vehicles` (`vehicle_id`, `vehicle_name`, `driver_name`, `current_location`, `status`) VALUES
(1, 'Truck 01', 'John Silva', 'Colombo', 'Available'),
(2, 'Truck 02', 'Kasun Perera', 'Kandy', 'On Route'),
(3, 'Van 01', 'Nimal Fernando', 'Galle', 'Available'),
(4, 'Van 02', 'Saman Jayasinghe', 'Negombo', 'Maintenance');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`cart_id`),
  ADD UNIQUE KEY `uq_user_open_cart` (`user_id`,`status`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`cart_item_id`),
  ADD UNIQUE KEY `uq_cart_product` (`cart_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `category_name` (`category_name`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `customers_ibfk_1` (`user_id`);

--
-- Indexes for table `deliveries`
--
ALTER TABLE `deliveries`
  ADD PRIMARY KEY (`delivery_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `vehicle_id` (`vehicle_id`);

--
-- Indexes for table `invoice`
--
ALTER TABLE `invoice`
  ADD PRIMARY KEY (`invoice_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `orders_ibfk_1` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `rdc`
--
ALTER TABLE `rdc`
  ADD PRIMARY KEY (`rdc_id`),
  ADD UNIQUE KEY `rdc_name` (`rdc_name`);

--
-- Indexes for table `returns`
--
ALTER TABLE `returns`
  ADD PRIMARY KEY (`return_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `role_name` (`role_name`);

--
-- Indexes for table `staff_profile`
--
ALTER TABLE `staff_profile`
  ADD PRIMARY KEY (`staff_id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD KEY `fk_staff_rdc` (`rdc_id`);

--
-- Indexes for table `stock_transfers`
--
ALTER TABLE `stock_transfers`
  ADD PRIMARY KEY (`transfer_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `from_rdc` (`from_rdc`),
  ADD KEY `to_rdc` (`to_rdc`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_users_role` (`role_id`);

--
-- Indexes for table `vehicles`
--
ALTER TABLE `vehicles`
  ADD PRIMARY KEY (`vehicle_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `cart_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `deliveries`
--
ALTER TABLE `deliveries`
  MODIFY `delivery_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `invoice`
--
ALTER TABLE `invoice`
  MODIFY `invoice_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `rdc`
--
ALTER TABLE `rdc`
  MODIFY `rdc_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `returns`
--
ALTER TABLE `returns`
  MODIFY `return_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `staff_profile`
--
ALTER TABLE `staff_profile`
  MODIFY `staff_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stock_transfers`
--
ALTER TABLE `stock_transfers`
  MODIFY `transfer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `vehicles`
--
ALTER TABLE `vehicles`
  MODIFY `vehicle_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`cart_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `customers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `deliveries`
--
ALTER TABLE `deliveries`
  ADD CONSTRAINT `deliveries_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `deliveries_ibfk_2` FOREIGN KEY (`vehicle_id`) REFERENCES `vehicles` (`vehicle_id`);

--
-- Constraints for table `invoice`
--
ALTER TABLE `invoice`
  ADD CONSTRAINT `invoice_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`);

--
-- Constraints for table `returns`
--
ALTER TABLE `returns`
  ADD CONSTRAINT `returns_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `staff_profile`
--
ALTER TABLE `staff_profile`
  ADD CONSTRAINT `fk_staff_rdc` FOREIGN KEY (`rdc_id`) REFERENCES `rdc` (`rdc_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_staff_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `stock_transfers`
--
ALTER TABLE `stock_transfers`
  ADD CONSTRAINT `stock_transfers_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  ADD CONSTRAINT `stock_transfers_ibfk_2` FOREIGN KEY (`from_rdc`) REFERENCES `rdc` (`rdc_id`),
  ADD CONSTRAINT `stock_transfers_ibfk_3` FOREIGN KEY (`to_rdc`) REFERENCES `rdc` (`rdc_id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
