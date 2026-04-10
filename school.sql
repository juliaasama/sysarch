-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 10, 2026 at 04:14 AM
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
-- Database: `school`
--

-- --------------------------------------------------------

--
-- Table structure for table `course`
--

CREATE TABLE `course` (
  `course_id` int(11) NOT NULL,
  `course_code` varchar(10) DEFAULT NULL,
  `course_desc` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `course`
--

INSERT INTO `course` (`course_id`, `course_code`, `course_desc`) VALUES
(1, 'bsit', 'bachelor of science in information technology'),
(2, 'bscs', 'bachelor of science in computer science'),
(3, 'bshm', 'bachelor of science in hospitality management'),
(4, 'bscpe', 'bachelor of science in computer engineering');

-- --------------------------------------------------------

--
-- Table structure for table `enrollment`
--

CREATE TABLE `enrollment` (
  `enroll_id` int(11) NOT NULL,
  `enroll_code` varchar(10) DEFAULT NULL,
  `enroll_date` varchar(25) DEFAULT NULL,
  `student_id` int(11) DEFAULT NULL,
  `status` varchar(15) DEFAULT NULL,
  `amt_paid` varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_details`
--

CREATE TABLE `enrollment_details` (
  `enroll_detail_id` int(11) NOT NULL,
  `enroll_id` int(11) DEFAULT NULL,
  `suboffid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `idno` varchar(10) DEFAULT NULL,
  `lastname` varchar(50) DEFAULT NULL,
  `firstname` varchar(50) DEFAULT NULL,
  `course_id` int(11) DEFAULT NULL,
  `level` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `idno`, `lastname`, `firstname`, `course_id`, `level`) VALUES
(1, '1000', 'foxtrot', 'hotel', 1, '2'),
(2, '1001', 'kilo', 'lima', 1, '3'),
(3, '1002', 'november', 'sierra', 3, '2'),
(5, '1004', 'durano', 'dennis', 3, '2'),
(6, '1009', 'hello', 'world', 3, '2');

-- --------------------------------------------------------

--
-- Table structure for table `subjectoffered`
--

CREATE TABLE `subjectoffered` (
  `suboffid` int(11) NOT NULL,
  `edpcode` varchar(10) DEFAULT NULL,
  `subjid` int(11) DEFAULT NULL,
  `start_time` varchar(15) DEFAULT NULL,
  `end_time` varchar(15) DEFAULT NULL,
  `days` varchar(5) DEFAULT NULL,
  `room` varchar(5) DEFAULT NULL,
  `teacherid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subjectoffered`
--

INSERT INTO `subjectoffered` (`suboffid`, `edpcode`, `subjid`, `start_time`, `end_time`, `days`, `room`, `teacherid`) VALUES
(1, 'ec0001', 2, '7:30', '9:00', 'fri', '526', 1),
(2, 'ec0010', 2, '5:31', '7:01', 'mon', '530', 1),
(3, 'ec1000', 5, '9:00', '10:30', 'tth', '524', 1),
(4, 'ec1200', 8, '10:30', '12:00', 'mwf', '521', 1),
(5, 'ec0012', 2, '12:00', '1:30', 'mwf', '526', 2),
(6, 'ec0123', 2, '1:30', '3:00', 'mwf', '526', 2),
(7, 'ec12312', 2, '12:00', '1:30', 'mwf', '526', 3);

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `subjid` int(11) NOT NULL,
  `subjcode` varchar(10) DEFAULT NULL,
  `subjdesc` varchar(50) DEFAULT NULL,
  `units` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`subjid`, `subjcode`, `subjdesc`, `units`) VALUES
(2, 'COMP100', 'COMPUTER PROGRAMMING 1', 3),
(4, 'IT-SYSARCH', 'SYSTEM INTEGRATION AND ARCH', 3),
(5, 'IT-SYSADMN', 'SYSTEM ADMINISTRATION', 3),
(8, 'ENG101', 'PURPOSIVE COMM', 3);

-- --------------------------------------------------------

--
-- Table structure for table `teachers`
--

CREATE TABLE `teachers` (
  `teacherid` int(11) NOT NULL,
  `teachercode` varchar(10) DEFAULT NULL,
  `rfid` varchar(20) DEFAULT NULL,
  `lastname` varchar(50) DEFAULT NULL,
  `firstname` varchar(50) DEFAULT NULL,
  `deptid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teachers`
--

INSERT INTO `teachers` (`teacherid`, `teachercode`, `rfid`, `lastname`, `firstname`, `deptid`) VALUES
(1, '1000', '122341', 'durano', 'dennis', 1),
(2, '1001', '113121', 'alpha', 'romeo', 2),
(3, '1002', '246244', 'november', 'india', 3),
(4, '1003', '636426', 'world', 'hello', 2);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`course_id`),
  ADD UNIQUE KEY `course_code` (`course_code`);

--
-- Indexes for table `enrollment`
--
ALTER TABLE `enrollment`
  ADD PRIMARY KEY (`enroll_id`),
  ADD UNIQUE KEY `enroll_code` (`enroll_code`);

--
-- Indexes for table `enrollment_details`
--
ALTER TABLE `enrollment_details`
  ADD PRIMARY KEY (`enroll_detail_id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `idno` (`idno`);

--
-- Indexes for table `subjectoffered`
--
ALTER TABLE `subjectoffered`
  ADD PRIMARY KEY (`suboffid`),
  ADD UNIQUE KEY `edpcode` (`edpcode`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`subjid`),
  ADD UNIQUE KEY `subjcode` (`subjcode`);

--
-- Indexes for table `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`teacherid`),
  ADD UNIQUE KEY `teachercode` (`teachercode`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `course`
--
ALTER TABLE `course`
  MODIFY `course_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `enrollment`
--
ALTER TABLE `enrollment`
  MODIFY `enroll_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `enrollment_details`
--
ALTER TABLE `enrollment_details`
  MODIFY `enroll_detail_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `subjectoffered`
--
ALTER TABLE `subjectoffered`
  MODIFY `suboffid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `subjid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `teachers`
--
ALTER TABLE `teachers`
  MODIFY `teacherid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
