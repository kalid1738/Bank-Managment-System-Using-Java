-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 18, 2022 at 03:19 PM
-- Server version: 10.4.22-MariaDB
-- PHP Version: 8.1.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bank`
--

-- --------------------------------------------------------

--
-- Table structure for table `tblaccount`
--

CREATE TABLE `tblaccount` (
  `acct_no` varchar(20) NOT NULL,
  `customer_name` varchar(30) NOT NULL,
  `sex` varchar(10) NOT NULL,
  `branch` varchar(50) NOT NULL,
  `initial_balance` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblaccount`
--

INSERT INTO `tblaccount` (`acct_no`, `customer_name`, `sex`, `branch`, `initial_balance`) VALUES
('1000', 'jemal', 'Male', 'Addis Ababa', 100000),
('10000', 'haile', 'Male', 'Addis Ababa', 29000),
('100002002', 'ksksks', 'Male', 'Addis Ababa', 109900),
('12345', 'minte', 'Male', 'Adama', 2200);

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `acct_no` varchar(20) NOT NULL,
  `customer_name` varchar(30) NOT NULL,
  `deposit` double NOT NULL,
  `withdraw` double NOT NULL,
  `balance` double NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`acct_no`, `customer_name`, `deposit`, `withdraw`, `balance`, `date`) VALUES
('100002002', 'ksksks', 10000, 0, 110000, '2022-06-15 21:00:00'),
('100002002', 'ksksks', 0, 100, 109900, '2022-06-15 21:00:00'),
('1000', 'jemal', 200, 0, 1200, '2022-06-15 21:00:00'),
('1000', 'jemal', 0, 200, 1000, '2022-06-15 21:00:00'),
('1000', 'jemal', 0, 0, 100000, '2022-06-16 21:00:00'),
('12345', 'minte', 200, 0, 3200, '2022-06-16 21:00:00'),
('12345', 'minte', 0, 1000, 2200, '2022-06-16 21:00:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tblaccount`
--
ALTER TABLE `tblaccount`
  ADD PRIMARY KEY (`acct_no`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
