-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 19, 2025 at 10:21 AM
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
-- Database: `payrollsystem`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `employeeID` int(50) NOT NULL,
  `date` date NOT NULL,
  `timeIn` time(6) NOT NULL,
  `timeOut` time(6) NOT NULL,
  `late` time(6) NOT NULL,
  `overtime` time(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`employeeID`, `date`, `timeIn`, `timeOut`, `late`, `overtime`) VALUES
(10, '2025-09-17', '08:00:00.317000', '17:00:00.409000', '09:07:43.688000', '18:07:43.555000'),
(10, '2025-09-17', '08:00:00.317000', '17:00:00.409000', '09:07:43.688000', '18:07:43.555000'),
(11, '2025-09-11', '09:30:00.317000', '18:30:00.409000', '09:51:13.688000', '19:00:43.551000');

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `departmentID` int(11) NOT NULL,
  `name` text NOT NULL,
  `deptHead` text NOT NULL,
  `OfficeLocation` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`departmentID`, `name`, `deptHead`, `OfficeLocation`) VALUES
(1, 'ivan', 'joel', 'jarolang'),
(2, 'ray', 'bryle', 'lapazjaro');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `EmployeeID` int(50) NOT NULL,
  `name` text NOT NULL,
  `lastname` text NOT NULL,
  `department` text NOT NULL,
  `position` text NOT NULL,
  `email` varchar(50) NOT NULL,
  `username` text NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`EmployeeID`, `name`, `lastname`, `department`, `position`, `email`, `username`, `password`) VALUES
(12, 'smith', 'bieber', 'it', 'junior', 'smith@gmail.com', 'justin', 'justine123'),
(13, 'sam', 'smith', 'it', 'senior', 'sam@gmail.com', 'saman', 'saman123');

-- --------------------------------------------------------

--
-- Table structure for table `payrolltable1`
--

CREATE TABLE `payrolltable1` (
  `payrollID` int(11) NOT NULL,
  `employeeID` int(11) NOT NULL,
  `salaryID` int(11) NOT NULL,
  `payPeriodStart` date NOT NULL,
  `payPeriodEnd` date NOT NULL,
  `netPay` int(50) NOT NULL,
  `departmentID` int(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payrolltable1`
--

INSERT INTO `payrolltable1` (`payrollID`, `employeeID`, `salaryID`, `payPeriodStart`, `payPeriodEnd`, `netPay`, `departmentID`) VALUES
(31, 12, 20, '2025-09-15', '2025-09-30', 25000, 1),
(32, 13, 21, '2025-08-15', '2025-08-30', 20000, 2);

-- --------------------------------------------------------

--
-- Table structure for table `salaries`
--

CREATE TABLE `salaries` (
  `salaryID` int(50) NOT NULL,
  `salary` int(50) NOT NULL,
  `amountIncentives` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `salaries`
--

INSERT INTO `salaries` (`salaryID`, `salary`, `amountIncentives`) VALUES
(20, 20000, '25000'),
(21, 15000, '19000');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD KEY `employeeID` (`employeeID`);

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`departmentID`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`EmployeeID`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `payrolltable1`
--
ALTER TABLE `payrolltable1`
  ADD KEY `departmentID` (`departmentID`),
  ADD KEY `employeeID` (`employeeID`),
  ADD KEY `salaryID` (`salaryID`);

--
-- Indexes for table `salaries`
--
ALTER TABLE `salaries`
  ADD PRIMARY KEY (`salaryID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `EmployeeID` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`employeeID`) REFERENCES `employees` (`EmployeeID`);

--
-- Constraints for table `payrolltable1`
--
ALTER TABLE `payrolltable1`
  ADD CONSTRAINT `payrolltable1_ibfk_1` FOREIGN KEY (`departmentID`) REFERENCES `department` (`departmentID`),
  ADD CONSTRAINT `payrolltable1_ibfk_2` FOREIGN KEY (`employeeID`) REFERENCES `employees` (`EmployeeID`),
  ADD CONSTRAINT `payrolltable1_ibfk_3` FOREIGN KEY (`salaryID`) REFERENCES `salaries` (`salaryID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
