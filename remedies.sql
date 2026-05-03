-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Apr 29, 2026 at 08:50 PM
-- Server version: 5.7.24
-- PHP Version: 8.3.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `remedies2`
--

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `product_id` tinyint(4) NOT NULL,
  `product_name` varchar(50) NOT NULL,
  `product_price` decimal(7,2) NOT NULL,
  `supplier_id` tinyint(4) NOT NULL,
  `units_in_stock` tinyint(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`product_id`, `product_name`, `product_price`, `supplier_id`, `units_in_stock`) VALUES
(1, 'Hardwad\'s Terminal Purge', '15.23', 3, 6),
(2, 'Placebo Diet Pills', '73.65', 4, 12),
(3, 'Skin Dessicator', '17.83', 1, 17),
(4, 'Dum Dum Potion', '13.97', 2, 11),
(5, 'Wally\'s Wrist Wacker', '49.99', 7, 5),
(6, 'Disingenua Sunscreen', '6.75', 5, 13),
(7, 'Brickdust', '9.99', 6, 41),
(8, 'Love Philter', '284.95', 3, 99),
(9, 'Keratisor Sublime', '34.69', 6, 31),
(10, 'Martin\'s Memory Murderer', '75.43', 1, 19),
(11, 'Arcadian Tongue Restorer', '32.90', 5, 7),
(12, 'Ground Rhinocerous Horn', '1345.75', 4, 2),
(13, 'Phlogiston Ointment', '111.23', 7, 8),
(14, 'Platypus Grease', '48.23', 3, 17),
(15, 'Boiled Sloth Tongue', '81.77', 6, 3),
(16, 'Haematoma Neutraliser', '61.83', 3, 12),
(17, 'Somnambulist Reviver', '45.72', 8, 3),
(18, 'Blister Bliterator', '9.95', 8, 5),
(19, 'Elbow Scourer', '25.11', 8, 3),
(20, 'Toes Titillator', '32.72', 7, 5),
(21, 'Navel De-fluffer', '12.99', 4, 10),
(22, 'Do Nothing Gel', '97.33', 2, 12),
(23, 'Bottom Reducer', '222.22', 4, 6),
(24, 'Knee Beautifier', '251.67', 3, 5),
(25, 'A Good Product', '888.99', 5, 11);

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `supplier_id` tinyint(4) NOT NULL,
  `supplier_name` varchar(50) NOT NULL,
  `supplier_phone` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `supplier`
--

INSERT INTO `supplier` (`supplier_id`, `supplier_name`, `supplier_phone`) VALUES
(1, 'Frederick Johnsons', '021 555 6789'),
(2, 'Marthambles Copeson Limited', '011 234 5678'),
(3, 'John Pickpocket and Sons', '031 444 9876'),
(4, 'Snake Oil Merchants', '011 222 3344'),
(5, 'Queer Customers and Associates', '021 674 5231'),
(6, 'Shipworm and Teredo (Pty) Ltd', '021 767 5671'),
(7, 'Robyer Blynd Inc', '031 999 8888'),
(8, 'Hardly Effectuals', '051 666 7832');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` tinyint(4) NOT NULL,
  `user_name` varchar(10) NOT NULL,
  `user_pwd` varchar(10) NOT NULL,
  `user_full_name` varchar(25) NOT NULL,
  `user_level_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `user_name`, `user_pwd`, `user_full_name`, `user_level_id`) VALUES
(1, 'god', 'qwerty', 'James Clark', 1),
(2, 'boss', 'asdfgh', 'Jane Brown', 2),
(3, 'typo', 'zxcvbn', 'Singita Mhlongo', 3),
(4, 'slave01', 'qazxsw', 'Iqbal February', 4);

-- --------------------------------------------------------

--
-- Table structure for table `user_level`
--

CREATE TABLE `user_level` (
  `user_level_id` tinyint(4) NOT NULL,
  `user_level_name` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `user_level`
--

INSERT INTO `user_level` (`user_level_id`, `user_level_name`) VALUES
(1, 'admin'),
(2, 'manager'),
(3, 'data_clerk'),
(4, 'employee');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`supplier_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `user_level`
--
ALTER TABLE `user_level`
  ADD PRIMARY KEY (`user_level_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `product_id` tinyint(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `supplier`
--
ALTER TABLE `supplier`
  MODIFY `supplier_id` tinyint(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` tinyint(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user_level`
--
ALTER TABLE `user_level`
  MODIFY `user_level_id` tinyint(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
