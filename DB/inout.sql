-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 07, 2025 at 01:20 PM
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
-- Database: `inout`
--

-- --------------------------------------------------------

--
-- Table structure for table `inout`
--

CREATE TABLE `inout` (
  `sl` int(11) NOT NULL,
  `cardnumber` varchar(30) NOT NULL,
  `name` varchar(50) NOT NULL,
  `gender` varchar(20) NOT NULL,
  `date` date NOT NULL,
  `entry` time NOT NULL,
  `exit` time DEFAULT '00:00:00',
  `status` varchar(10) NOT NULL,
  `loc` varchar(100) DEFAULT '',
  `cc` varchar(100) DEFAULT '',
  `branch` varchar(100) DEFAULT '',
  `sort1` varchar(30) DEFAULT '',
  `sort2` varchar(30) DEFAULT '',
  `email` varchar(120) DEFAULT '',
  `mob` varchar(20) DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `inout`
--

INSERT INTO `inout` (`sl`, `cardnumber`, `name`, `gender`, `date`, `entry`, `exit`, `status`, `loc`, `cc`, `branch`, `sort1`, `sort2`, `email`, `mob`) VALUES
(1, '1001', 'John Michael Dela Cruz', 'Male', '2025-12-04', '08:30:00', '10:46:13', 'OUT', 'MC MAIN LIBRARY', 'BSIT Student', '', '', '', '', ''),
(2, '1002', 'Maria Santos Garcia', 'Female', '2025-12-04', '09:15:00', '12:30:00', 'OUT', 'MC MAIN LIBRARY', 'Faculty', '', '', '', '', ''),
(3, '1003', 'Robert Johnson Lee', 'Male', '2025-12-04', '10:00:00', '03:36:31', 'OUT', 'MC HIGH SCHOOL LIBRARY', 'Grade 11 Student', '', '', '', '', ''),
(4, '1004', 'Anna Marie Lopez', 'Female', '2025-12-04', '13:45:00', '17:00:00', 'IN', 'MC NURSING LIBRARY', 'BSN Student', '', '', '', '', ''),
(5, '1005', 'Carlos David Reyes', 'Male', '2025-12-04', '14:20:00', '17:00:00', 'IN', 'MC GRADUATE SCHOOL LIBRARY', 'MA Student', '', '', '', '', ''),
(6, 'TEST001', 'Test User One', 'Male', '2025-12-04', '03:28:08', '00:00:00', 'IN', 'MC MAIN LIBRARY', 'Test Account', '', '', '', '', ''),
(7, '2001', 'James Wilson', 'Male', '2025-12-03', '08:45:00', '16:30:00', 'OUT', 'MC MAIN LIBRARY', 'Student', '', '', '', '', ''),
(8, '2002', 'Sarah Connor', 'Female', '2025-12-03', '10:30:00', '15:45:00', 'OUT', 'MC HIGH SCHOOL LIBRARY', 'Student', '', '', '', '', ''),
(9, '2003', 'Michael Brown', 'Male', '2025-12-02', '09:00:00', '17:00:00', 'OUT', 'MC MAIN LIBRARY', 'Faculty', '', '', '', '', ''),
(10, '2004', 'Emily Davis', 'Female', '2025-12-02', '13:15:00', '16:45:00', 'OUT', 'MC NURSING LIBRARY', 'Student', '', '', '', '', ''),
(11, '2005', 'David Wilson', 'Male', '2025-12-01', '08:30:00', '12:45:00', 'OUT', 'MC MAIN LIBRARY', 'Student', '', '', '', '', ''),
(12, '1003', 'Robert Johnson Lee', 'Male', '2025-12-04', '03:39:41', '03:39:56', 'OUT', 'MC GRADUATE SCHOOL LIBRARY', 'Grade 11 Student', '', '', '', '', ''),
(13, '1003', 'Robert Johnson Lee', 'Male', '2025-12-04', '03:40:45', '10:45:39', 'OUT', 'MC GRADUATE SCHOOL LIBRARY', 'Grade 11 Student', '', '', '', '', ''),
(14, '', 'New User ()', 'Unknown', '2025-12-04', '03:41:04', '03:41:19', 'OUT', 'MC GRADUATE SCHOOL LIBRARY', 'Student', '', '', '', '', ''),
(15, '', 'New User ()', 'Unknown', '2025-12-04', '10:46:21', '11:22:19', 'OUT', 'MC GRADUATE SCHOOL LIBRARY', 'Student', '', '', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `loc`
--

CREATE TABLE `loc` (
  `id` int(11) NOT NULL,
  `loc` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `loc`
--

INSERT INTO `loc` (`id`, `loc`) VALUES
(1, 'MC MAIN LIBRARY'),
(2, 'MC HIGH SCHOOL LIBRARY'),
(3, 'MC NURSING LIBRARY'),
(4, 'MC GRADUATE SCHOOL LIBRARY'),
(5, 'Master');

-- --------------------------------------------------------

--
-- Table structure for table `log`
--

CREATE TABLE `log` (
  `id` int(11) NOT NULL,
  `date` varchar(20) NOT NULL,
  `time` varchar(20) NOT NULL,
  `usertype` varchar(100) NOT NULL DEFAULT '',
  `userid` varchar(20) NOT NULL,
  `action` varchar(100) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` int(11) NOT NULL,
  `edate` varchar(20) NOT NULL,
  `nhead` varchar(50) NOT NULL,
  `nbody` varchar(600) NOT NULL,
  `nfoot` varchar(50) NOT NULL,
  `status` varchar(10) NOT NULL,
  `loc` varchar(100) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `rname` varchar(30) NOT NULL,
  `rdesc` varchar(100) NOT NULL,
  `acc_code` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `rname`, `rdesc`, `acc_code`) VALUES
(1, 'Master', 'Superuser', 'INDEX;S01;A02;R01;N01;R01;'),
(2, 'User', 'User Dashboard', 'U02;'),
(3, 'Admin', 'Admin', 'INDEX;R01;U02;U03;');

-- --------------------------------------------------------

--
-- Table structure for table `setup`
--

CREATE TABLE `setup` (
  `var` varchar(100) DEFAULT NULL,
  `value` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `setup`
--

INSERT INTO `setup` (`var`, `value`) VALUES
('cname', 'MABINI COLLEGE INC.'),
('libtime', '17:00:00'),
('noname', 'STUDENT NO.'),
('banner', 'false'),
('activedash', 'quote'),
('sessiontime', '7200');

-- --------------------------------------------------------

--
-- Table structure for table `tmp2`
--

CREATE TABLE `tmp2` (
  `usn` varchar(30) NOT NULL,
  `time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tmp2`
--

INSERT INTO `tmp2` (`usn`, `time`) VALUES
('', '2025-12-04 03:22:19');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(20) NOT NULL,
  `fname` varchar(30) NOT NULL,
  `pass` varchar(100) NOT NULL,
  `role` int(11) NOT NULL,
  `active` int(11) NOT NULL DEFAULT 1,
  `llogin` varchar(20) DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `fname`, `pass`, `role`, `active`, `llogin`) VALUES
(1, 'master', 'Superuser', 'cbfdac6008f9cab4083784cbd1874f76618d2a97', 1, 1, ''),
(2, 'admin', 'Administrator', 'cbfdac6008f9cab4083784cbd1874f76618d2a97', 3, 1, ''),
(3, 'user', 'Library Staff', 'cbfdac6008f9cab4083784cbd1874f76618d2a97', 2, 1, '');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `inout`
--
ALTER TABLE `inout`
  ADD PRIMARY KEY (`sl`);

--
-- Indexes for table `loc`
--
ALTER TABLE `loc`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log`
--
ALTER TABLE `log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `rname` (`rname`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `inout`
--
ALTER TABLE `inout`
  MODIFY `sl` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `loc`
--
ALTER TABLE `loc`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `log`
--
ALTER TABLE `log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
