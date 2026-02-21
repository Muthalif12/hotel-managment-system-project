-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 19, 2026 at 07:38 AM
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
-- Database: `hotel_managment_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `billing_tb`
--

CREATE TABLE `billing_tb` (
  `b_id` int(11) NOT NULL,
  `o_id` int(11) NOT NULL,
  `t_amount` int(11) NOT NULL,
  `date` varchar(50) NOT NULL,
  `status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `billing_tb`
--

INSERT INTO `billing_tb` (`b_id`, `o_id`, `t_amount`, `date`, `status`) VALUES
(1, 64, 567, '2026-02-12 ', 'pending'),
(2, 64, 567, '2026-02-12 ', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `complaint_tb`
--

CREATE TABLE `complaint_tb` (
  `c_id` int(11) NOT NULL,
  `r_id` int(11) NOT NULL,
  `complaint` varchar(100) NOT NULL,
  `replay` varchar(100) NOT NULL,
  `date` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `complaint_tb`
--

INSERT INTO `complaint_tb` (`c_id`, `r_id`, `complaint`, `replay`, `date`) VALUES
(5, 4, 'staff  working slow', 'y', '2026-02-06'),
(6, 3, 'order is taken more time', 'i will fix this time', '2026-02-07'),
(7, 4, 'hy', '0', '2026-02-19');

-- --------------------------------------------------------

--
-- Table structure for table `login_tb`
--

CREATE TABLE `login_tb` (
  `l_id` int(11) NOT NULL,
  `r_id` int(11) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login_tb`
--

INSERT INTO `login_tb` (`l_id`, `r_id`, `email`, `password`, `type`) VALUES
(1, 1, 'muthalif@gmail.com', '0987', 'admin'),
(2, 2, 'muthalif@gmail.com', '0987', 'admin'),
(3, 3, 'arun@gmail.com', '9876', 'staff'),
(4, 4, 'arunkk@gmail.com', '0987', 'cook'),
(5, 5, 'arunkk@gmail.com', '890', 'staff');

-- --------------------------------------------------------

--
-- Table structure for table `menu_tb`
--

CREATE TABLE `menu_tb` (
  `i_id` int(11) NOT NULL,
  `i_name` varchar(50) NOT NULL,
  `i_price` varchar(50) NOT NULL,
  `i_quantity` varchar(50) NOT NULL,
  `i_image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_tb`
--

INSERT INTO `menu_tb` (`i_id`, `i_name`, `i_price`, `i_quantity`, `i_image`) VALUES
(5, 'rumali', '25', '1', '1801900874.jpeg'),
(6, 'rotti', '20', '1', '233462608.jpeg'),
(7, 'chapathi', '10', '1', '617101552.jpeg'),
(8, 'porotta', '12', '1', '1432268462.jpeg'),
(9, 'alfham', '130', '1', '1957724630.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `notification_tb`
--

CREATE TABLE `notification_tb` (
  `n_id` int(11) NOT NULL,
  `notification` varchar(100) NOT NULL,
  `date` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notification_tb`
--

INSERT INTO `notification_tb` (`n_id`, `notification`, `date`) VALUES
(12, 'order is ready', '2026-02-06'),
(13, 'ready', '2026-02-19');

-- --------------------------------------------------------

--
-- Table structure for table `order_item_tb`
--

CREATE TABLE `order_item_tb` (
  `oi_id` int(11) NOT NULL,
  `o_id` int(11) NOT NULL,
  `i_id` int(11) NOT NULL,
  `quantity` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_item_tb`
--

INSERT INTO `order_item_tb` (`oi_id`, `o_id`, `i_id`, `quantity`) VALUES
(18, 63, 5, '7'),
(19, 63, 6, '11'),
(20, 63, 7, '17'),
(21, 64, 5, '9'),
(22, 64, 7, '15'),
(23, 64, 8, '16');

-- --------------------------------------------------------

--
-- Table structure for table `order_tb`
--

CREATE TABLE `order_tb` (
  `o_id` int(11) NOT NULL,
  `r_id` int(11) NOT NULL,
  `o_name` varchar(50) NOT NULL,
  `date` varchar(50) NOT NULL,
  `status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_tb`
--

INSERT INTO `order_tb` (`o_id`, `r_id`, `o_name`, `date`, `status`) VALUES
(63, 1, 'arunima', '2026-02-12 ', 'completed'),
(64, 1, 'arun', '2026-02-12 ', 'completed'),
(65, 4, 'arunima', '2026-02-19 ', 'processing');

-- --------------------------------------------------------

--
-- Table structure for table `registration_tb`
--

CREATE TABLE `registration_tb` (
  `r_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `gender` varchar(50) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `registration_tb`
--

INSERT INTO `registration_tb` (`r_id`, `name`, `gender`, `phone`, `status`) VALUES
(1, 'muthalif', 'male', '9890769696', 1),
(2, 'muthalif', 'male', '9890769696', 1),
(3, 'arun', 'male', '908756474', 1),
(4, 'arun kumar', 'male', '999688696', 1),
(5, 'alan', 'male', '0987654321', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `billing_tb`
--
ALTER TABLE `billing_tb`
  ADD PRIMARY KEY (`b_id`);

--
-- Indexes for table `complaint_tb`
--
ALTER TABLE `complaint_tb`
  ADD PRIMARY KEY (`c_id`);

--
-- Indexes for table `login_tb`
--
ALTER TABLE `login_tb`
  ADD PRIMARY KEY (`l_id`);

--
-- Indexes for table `menu_tb`
--
ALTER TABLE `menu_tb`
  ADD PRIMARY KEY (`i_id`);

--
-- Indexes for table `notification_tb`
--
ALTER TABLE `notification_tb`
  ADD PRIMARY KEY (`n_id`);

--
-- Indexes for table `order_item_tb`
--
ALTER TABLE `order_item_tb`
  ADD PRIMARY KEY (`oi_id`);

--
-- Indexes for table `order_tb`
--
ALTER TABLE `order_tb`
  ADD PRIMARY KEY (`o_id`);

--
-- Indexes for table `registration_tb`
--
ALTER TABLE `registration_tb`
  ADD PRIMARY KEY (`r_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `billing_tb`
--
ALTER TABLE `billing_tb`
  MODIFY `b_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `complaint_tb`
--
ALTER TABLE `complaint_tb`
  MODIFY `c_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `login_tb`
--
ALTER TABLE `login_tb`
  MODIFY `l_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `menu_tb`
--
ALTER TABLE `menu_tb`
  MODIFY `i_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `notification_tb`
--
ALTER TABLE `notification_tb`
  MODIFY `n_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `order_item_tb`
--
ALTER TABLE `order_item_tb`
  MODIFY `oi_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `order_tb`
--
ALTER TABLE `order_tb`
  MODIFY `o_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `registration_tb`
--
ALTER TABLE `registration_tb`
  MODIFY `r_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
