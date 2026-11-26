-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 26, 2026 at 03:49 PM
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
-- Database: `konservasi_energi`
--

-- --------------------------------------------------------

--
-- Table structure for table `checklist`
--

CREATE TABLE `checklist` (
  `id_checklist` int(11) NOT NULL,
  `nis` int(10) DEFAULT NULL,
  `id_user` int(11) DEFAULT NULL,
  `tanggal` date NOT NULL,
  `jam` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `checklist`
--

INSERT INTO `checklist` (`id_checklist`, `nis`, `id_user`, `tanggal`, `jam`) VALUES
(1, 12348, NULL, '2026-11-15', '21:03:00'),
(2, 12345, NULL, '2026-11-15', '21:06:00');

-- --------------------------------------------------------

--
-- Table structure for table `detail_checklist`
--

CREATE TABLE `detail_checklist` (
  `id_detail` int(11) NOT NULL,
  `id_checklist` int(11) NOT NULL,
  `id_perangkat` int(11) NOT NULL,
  `tahapan` enum('SEBELUM','SELAMA','SESUDAH','5R') NOT NULL,
  `kondisi` varchar(100) NOT NULL,
  `status` enum('Ya','Tidak') NOT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_checklist`
--

INSERT INTO `detail_checklist` (`id_detail`, `id_checklist`, `id_perangkat`, `tahapan`, `kondisi`, `status`, `keterangan`) VALUES
(1, 1, 26, '5R', 'mati', 'Ya', 'sudah saya matikan'),
(2, 2, 25, '5R', 'menyala', 'Tidak', '');

-- --------------------------------------------------------

--
-- Table structure for table `perangkat`
--

CREATE TABLE `perangkat` (
  `id_perangkat` int(11) NOT NULL,
  `nama_perangkat` varchar(100) NOT NULL,
  `jenis` varchar(50) NOT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `perangkat`
--

INSERT INTO `perangkat` (`id_perangkat`, `nama_perangkat`, `jenis`, `keterangan`) VALUES
(1, 'Lab 1 - Komputer 01', 'Komputer', 'Lab Komputer 1'),
(2, 'Lab 1 - Komputer 02', 'Komputer', 'Lab Komputer 1'),
(3, 'Lab 1 - Komputer 03', 'Komputer', 'Lab Komputer 1'),
(4, 'Lab 1 - Komputer 04', 'Komputer', 'Lab Komputer 1'),
(5, 'Lab 1 - Komputer 05', 'Komputer', 'Lab Komputer 1'),
(6, 'Lab 1 - Komputer 06', 'Komputer', 'Lab Komputer 1'),
(7, 'Lab 1 - Komputer 07', 'Komputer', 'Lab Komputer 1'),
(8, 'Lab 1 - Komputer 08', 'Komputer', 'Lab Komputer 1'),
(9, 'Lab 1 - Komputer 09', 'Komputer', 'Lab Komputer 1'),
(10, 'Lab 1 - Komputer 10', 'Komputer', 'Lab Komputer 1'),
(11, 'Lab 1 - Komputer 11', 'Komputer', 'Lab Komputer 1'),
(12, 'Lab 1 - Komputer 12', 'Komputer', 'Lab Komputer 1'),
(13, 'Lab 1 - Komputer 13', 'Komputer', 'Lab Komputer 1'),
(14, 'Lab 1 - Komputer 14', 'Komputer', 'Lab Komputer 1'),
(15, 'Lab 1 - Komputer 15', 'Komputer', 'Lab Komputer 1'),
(16, 'Lab 1 - Komputer 16', 'Komputer', 'Lab Komputer 1'),
(17, 'Lab 1 - Komputer 17', 'Komputer', 'Lab Komputer 1'),
(18, 'Lab 1 - Komputer 18', 'Komputer', 'Lab Komputer 1'),
(19, 'Lab 1 - Komputer 19', 'Komputer', 'Lab Komputer 1'),
(20, 'Lab 1 - Komputer 20', 'Komputer', 'Lab Komputer 1'),
(21, 'Lab 1 - Lampu 1', 'Lampu', 'Lab Komputer 1'),
(22, 'Lab 1 - Lampu 2', 'Lampu', 'Lab Komputer 1'),
(23, 'Lab 1 - Lampu 3', 'Lampu', 'Lab Komputer 1'),
(24, 'Lab 1 - Lampu 4', 'Lampu', 'Lab Komputer 1'),
(25, 'Lab 1 - AC 1', 'Pendingin', 'Lab Komputer 1'),
(26, 'Lab 1 - Proyektor', 'Proyektor', 'Lab Komputer 1');

-- --------------------------------------------------------

--
-- Table structure for table `siswa`
--

CREATE TABLE `siswa` (
  `nis` int(10) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `kelas` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `siswa`
--

INSERT INTO `siswa` (`nis`, `nama`, `kelas`) VALUES
(12345, 'Turi', 'XI RPL2'),
(12346, 'Hemi', 'XI RPL2'),
(12347, 'Frank', 'XI RPL1'),
(12348, 'Rayhan', 'XI RPL2'),
(12349, 'Cen', 'XI RPL2'),
(12350, 'Deni', 'XI RPL2');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `level` enum('Admin','Guru','Siswa') NOT NULL,
  `nis` int(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username`, `password`, `nama`, `level`, `nis`) VALUES
(1, 'admin', 'admin123', 'Administrator', 'Admin', NULL),
(2, 'guru', 'guru123', 'Guru', 'Guru', NULL),
(3, 'siswa', 'siswa123', 'Rangga', 'Siswa', 12348),
(4, '12345', '12345', 'Turi', 'Siswa', 12345),
(5, '12346', '12346', 'Hemi', 'Siswa', 12346),
(6, '12347', '12347', 'Frank', 'Siswa', 12347),
(7, '12348', '12348', 'Rangga', 'Siswa', 12348),
(8, '12349', '12349', 'Cen', 'Siswa', 12349),
(9, '12350', '12350', 'Deni', 'Siswa', 12350);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `checklist`
--
ALTER TABLE `checklist`
  ADD PRIMARY KEY (`id_checklist`),
  ADD KEY `idx_nis` (`nis`),
  ADD KEY `idx_checklist_user` (`id_user`);

--
-- Indexes for table `detail_checklist`
--
ALTER TABLE `detail_checklist`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `idx_checklist` (`id_checklist`),
  ADD KEY `idx_perangkat` (`id_perangkat`);

--
-- Indexes for table `perangkat`
--
ALTER TABLE `perangkat`
  ADD PRIMARY KEY (`id_perangkat`);

--
-- Indexes for table `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`nis`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `uk_username` (`username`),
  ADD KEY `idx_users_nis` (`nis`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `checklist`
--
ALTER TABLE `checklist`
  MODIFY `id_checklist` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `detail_checklist`
--
ALTER TABLE `detail_checklist`
  MODIFY `id_detail` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `perangkat`
--
ALTER TABLE `perangkat`
  MODIFY `id_perangkat` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `checklist`
--
ALTER TABLE `checklist`
  ADD CONSTRAINT `fk_checklist_siswa` FOREIGN KEY (`nis`) REFERENCES `siswa` (`nis`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_checklist_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `detail_checklist`
--
ALTER TABLE `detail_checklist`
  ADD CONSTRAINT `fk_detail_checklist` FOREIGN KEY (`id_checklist`) REFERENCES `checklist` (`id_checklist`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_perangkat` FOREIGN KEY (`id_perangkat`) REFERENCES `perangkat` (`id_perangkat`) ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_siswa` FOREIGN KEY (`nis`) REFERENCES `siswa` (`nis`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
