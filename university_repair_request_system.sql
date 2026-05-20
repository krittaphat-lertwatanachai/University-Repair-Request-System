-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 20, 2026 at 10:10 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `university repair request system`
--

-- --------------------------------------------------------

--
-- Table structure for table `personal`
--

CREATE TABLE `personal` (
  `per_id` int(5) NOT NULL COMMENT 'รหัสข้อมูลส่วนตัว',
  `user_id` int(5) NOT NULL COMMENT 'เลขรหัส user',
  `t_id` int(5) NOT NULL COMMENT 'รหัสคำนำหน้าชื่อ',
  `f_name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'ชื่อจริง',
  `l_name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'นามสกุล',
  `status_id` int(5) NOT NULL COMMENT 'รหัสสถานะ',
  `tel_num` varchar(15) NOT NULL COMMENT 'เบอร์โทรศัพท์'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `product_id` int(5) NOT NULL COMMENT 'รหัสอุปกรณ์',
  `pt_id` int(5) NOT NULL COMMENT 'รหัสไอดีจากตาราง pt',
  `product_img` varchar(100) NOT NULL COMMENT 'รูปอุปกรณ์',
  `product_qty` varchar(10) NOT NULL COMMENT 'จำนวนอุปกรณ์'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`product_id`, `pt_id`, `product_img`, `product_qty`) VALUES
(1, 1, 'pd_1.jpg', '5'),
(2, 2, 'pd_2.jpg', '5'),
(3, 3, 'pd_3.jpg', '10'),
(4, 4, 'pd_4.jpg', '8'),
(5, 5, 'pd_5.jpg', '5'),
(6, 6, 'pd_6.jpg', '5'),
(7, 7, 'pd_7.jpg', '4'),
(8, 8, 'pd_8.jpg', '1'),
(9, 9, 'pd_9.jpg', '1'),
(10, 10, 'pd_10.jpg', '10');

-- --------------------------------------------------------

--
-- Table structure for table `product_type`
--

CREATE TABLE `product_type` (
  `pt_id` int(5) NOT NULL COMMENT 'เลขรหัส pt',
  `p_name` varchar(20) NOT NULL COMMENT 'ชื่ออุปกรณ์'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_type`
--

INSERT INTO `product_type` (`pt_id`, `p_name`) VALUES
(1, 'กล้องถ่ายรูป'),
(2, 'ขาตั้งกล้อง'),
(3, 'โปรเจคเตอร์'),
(4, 'คีย์บอร์ด'),
(5, 'คอมพิวเตอร์'),
(6, 'เมาส์'),
(7, 'ลำโพง'),
(8, 'ตู้เซฟเวอร์'),
(9, '3D_Printer'),
(10, 'จอโทรทัศน์');

-- --------------------------------------------------------

--
-- Table structure for table `repair`
--

CREATE TABLE `repair` (
  `repair_id` int(5) NOT NULL COMMENT 'รหัสการแจ้งซ่อม',
  `user_id` int(5) NOT NULL COMMENT 'รหัสผู้ใช้งาน',
  `user` varchar(50) NOT NULL COMMENT 'ชื่อ user',
  `product_id` int(5) NOT NULL COMMENT 'รหัสอุปกรณ์',
  `pt_id` int(5) NOT NULL COMMENT 'รหัสไอดีจากตาราง pt',
  `repair_status_id` int(5) NOT NULL DEFAULT 1 COMMENT 'id จากตาราง status',
  `repair_detail` varchar(100) NOT NULL COMMENT 'อาการชำรุด',
  `repair_img` varchar(100) NOT NULL COMMENT 'รูปของเสีย',
  `repair_date` timestamp NOT NULL DEFAULT current_timestamp() COMMENT 'วันที่รับซ่อม',
  `review_grade` varchar(20) NOT NULL COMMENT 'คะแนนรีวิว'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `repair_status`
--

CREATE TABLE `repair_status` (
  `repair_status_id` int(5) NOT NULL,
  `repair_status` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'สถานะการซ่อม'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `repair_status`
--

INSERT INTO `repair_status` (`repair_status_id`, `repair_status`) VALUES
(1, 'กำลังดำเนินการ'),
(2, 'ส่งซ่อม'),
(3, 'ดำเนินการเสร็จสิ้น');

-- --------------------------------------------------------

--
-- Table structure for table `tb_status`
--

CREATE TABLE `tb_status` (
  `status_id` int(5) NOT NULL COMMENT 'รหัสสถานะ',
  `s_name` varchar(20) NOT NULL COMMENT 'นร หรือ อ.'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_status`
--

INSERT INTO `tb_status` (`status_id`, `s_name`) VALUES
(1, 'นักศึกษา'),
(2, 'อาจารย์');

-- --------------------------------------------------------

--
-- Table structure for table `title_name`
--

CREATE TABLE `title_name` (
  `t_id` int(5) NOT NULL COMMENT 'รหัสคำนำหน้าชื่อ',
  `t_name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'คำนำหน้าชื่อ'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `title_name`
--

INSERT INTO `title_name` (`t_id`, `t_name`) VALUES
(1, 'นาย'),
(2, 'นาง'),
(3, 'นางสาว'),
(4, 'ศาสตราจารย์'),
(5, 'รองศาสตราจารย์');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` int(5) NOT NULL COMMENT 'เลขรหัส user',
  `username` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'username',
  `password` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'password',
  `role` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT 'user' COMMENT 'สิทธิ์การใช้งาน'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `personal`
--
ALTER TABLE `personal`
  ADD PRIMARY KEY (`per_id`),
  ADD KEY `fk_user_id` (`user_id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `product_type`
--
ALTER TABLE `product_type`
  ADD PRIMARY KEY (`pt_id`);

--
-- Indexes for table `repair`
--
ALTER TABLE `repair`
  ADD PRIMARY KEY (`repair_id`);

--
-- Indexes for table `repair_status`
--
ALTER TABLE `repair_status`
  ADD PRIMARY KEY (`repair_status_id`);

--
-- Indexes for table `tb_status`
--
ALTER TABLE `tb_status`
  ADD PRIMARY KEY (`status_id`);

--
-- Indexes for table `title_name`
--
ALTER TABLE `title_name`
  ADD PRIMARY KEY (`t_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `personal`
--
ALTER TABLE `personal`
  MODIFY `per_id` int(5) NOT NULL AUTO_INCREMENT COMMENT 'รหัสข้อมูลส่วนตัว', AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `product_id` int(5) NOT NULL AUTO_INCREMENT COMMENT 'รหัสอุปกรณ์', AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `product_type`
--
ALTER TABLE `product_type`
  MODIFY `pt_id` int(5) NOT NULL AUTO_INCREMENT COMMENT 'เลขรหัส pt', AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `repair`
--
ALTER TABLE `repair`
  MODIFY `repair_id` int(5) NOT NULL AUTO_INCREMENT COMMENT 'รหัสการแจ้งซ่อม', AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `repair_status`
--
ALTER TABLE `repair_status`
  MODIFY `repair_status_id` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tb_status`
--
ALTER TABLE `tb_status`
  MODIFY `status_id` int(5) NOT NULL AUTO_INCREMENT COMMENT 'รหัสสถานะ', AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `title_name`
--
ALTER TABLE `title_name`
  MODIFY `t_id` int(5) NOT NULL AUTO_INCREMENT COMMENT 'รหัสคำนำหน้าชื่อ', AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(5) NOT NULL AUTO_INCREMENT COMMENT 'เลขรหัส user', AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `personal`
--
ALTER TABLE `personal`
  ADD CONSTRAINT `fk_user_id` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `personal_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
