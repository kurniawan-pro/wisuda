-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 28, 2025 at 06:21 PM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `wisuda_db`
--
CREATE DATABASE IF NOT EXISTS `wisuda_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `wisuda_db`;

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id_admin` int NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id_admin`, `username`, `password`) VALUES
(1, 'admin', '$2b$12$6sxnPmd2ckKAg2A/sIYv3.NFWSzxy6hSLwiVdi3K.O5q2h3Rwtgvi');

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id_mahasiswa` int NOT NULL,
  `nim` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `program_studi` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fakultas` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('belum daftar','sudah daftar') COLLATE utf8mb4_unicode_ci DEFAULT 'belum daftar'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`id_mahasiswa`, `nim`, `nama`, `password`, `program_studi`, `fakultas`, `status`) VALUES
(1, '1', 'Jabir', '$2y$10$QzwCHrAg6aLcLOaWMubXB.xm9Y9PflfXL6/wePDdGFyiyWPei4kyy', 'information system', 'TEKNIK', 'sudah daftar'),
(2, '23146027', 'iwata', '$2y$10$yq3jA3MJzUBtVscMj88R6.hE1DoOPTUpfwZzTGufF7hnYSskwgeg2', 'information system', 'teknik', 'sudah daftar'),
(3, '23146009', 'fatia uftiani', '$2y$10$5lk4qINPkfY6YRsJqAy5Y.wRYDhOR5N/pahOF3mH2neBu4gEuLIty', 'sistem informasi', 'teknik', 'sudah daftar');

-- --------------------------------------------------------

--
-- Table structure for table `pendaftaran_wisuda`
--

CREATE TABLE `pendaftaran_wisuda` (
  `id_pendaftaran` int NOT NULL,
  `nim` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` text COLLATE utf8mb4_unicode_ci,
  `program_studi` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fakultas` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `berkas_ijazah` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `berkas_pelunasan_spp` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `orang_tua_nama` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `orang_tua_telepon` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `orang_tua_alamat` text COLLATE utf8mb4_unicode_ci,
  `tanggal_pendaftaran` date DEFAULT NULL,
  `status_verifikasi` enum('menunggu','terkonfirmasi','ditolak') COLLATE utf8mb4_unicode_ci DEFAULT 'menunggu'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pendaftaran_wisuda`
--

INSERT INTO `pendaftaran_wisuda` (`id_pendaftaran`, `nim`, `nama`, `alamat`, `program_studi`, `fakultas`, `berkas_ijazah`, `berkas_pelunasan_spp`, `orang_tua_nama`, `orang_tua_telepon`, `orang_tua_alamat`, `tanggal_pendaftaran`, `status_verifikasi`) VALUES
(1, '1', 'Jabir', 'aaa', 'aaa', 'aaa', 'ijazah_1_1761609286.jpg', 'spp_1_1761609286.jpg', 'aaa', '000', 'aaa', '2025-10-27', 'terkonfirmasi'),
(2, '23146027', 'iwata', 'aceh,aceh selatan,kota bahagia,jambo keupok', 'sistem informasi', 'teknik', 'ijazah_23146027_1761626156.jpg', 'spp_23146027_1761626156.jpg', 'zaini dahlan', '082294877132', 'aceh,aceh selatan,kota bahagia,jambo keupok', '2025-10-28', 'terkonfirmasi'),
(3, '23146009', 'fatia uftiani', 'aceh selatan', 'sistem informasi', 'teknik', 'ijazah_23146009_1761629671.png', 'spp_23146009_1761629671.png', 'abc', '082294877132', 'aceh selatan', '2025-10-28', 'menunggu');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id_admin`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id_mahasiswa`),
  ADD UNIQUE KEY `nim` (`nim`);

--
-- Indexes for table `pendaftaran_wisuda`
--
ALTER TABLE `pendaftaran_wisuda`
  ADD PRIMARY KEY (`id_pendaftaran`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id_admin` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `id_mahasiswa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pendaftaran_wisuda`
--
ALTER TABLE `pendaftaran_wisuda`
  MODIFY `id_pendaftaran` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
