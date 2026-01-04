-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 05, 2026 at 12:04 AM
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
-- Database: `sistem_sewa_kostum`
--

-- --------------------------------------------------------

--
-- Table structure for table `detail_transaksi`
--

CREATE TABLE `detail_transaksi` (
  `id_detail` int(11) NOT NULL,
  `id_transaksi` int(11) NOT NULL,
  `id_kostum` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_transaksi`
--

INSERT INTO `detail_transaksi` (`id_detail`, `id_transaksi`, `id_kostum`, `jumlah`, `subtotal`) VALUES
(5, 4, 11, 1, 150000.00),
(6, 4, 10, 1, 200000.00),
(7, 4, 12, 1, 120000.00),
(8, 4, 14, 1, 80000.00),
(9, 4, 17, 1, 2000000.00),
(10, 4, 15, 1, 10000000.00),
(11, 5, 12, 1, 120000.00),
(12, 5, 15, 1, 10000000.00),
(13, 5, 9, 2, 300000.00),
(17, 8, 18, 1, 2000000.00);

-- --------------------------------------------------------

--
-- Table structure for table `kostum`
--

CREATE TABLE `kostum` (
  `id_kostum` int(11) NOT NULL,
  `nama_kostum` varchar(100) NOT NULL,
  `kategori` enum('kostum','properti') NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  `harga_sewa` decimal(10,2) NOT NULL,
  `kondisi` enum('baik','rusak ringan','rusak berat') DEFAULT 'baik',
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kostum`
--

INSERT INTO `kostum` (`id_kostum`, `nama_kostum`, `kategori`, `stok`, `harga_sewa`, `kondisi`, `foto`, `created_at`) VALUES
(9, 'Gaun Pesta', 'kostum', 5, 150000.00, 'baik', '691e4ed955e91.jpeg', '2025-11-19 23:12:25'),
(10, 'Gaun Pernikahan Perempuan', 'kostum', 10, 200000.00, 'baik', '691e4f6732595.jpg', '2025-11-19 23:14:47'),
(11, 'Gaun Pernikahan Laki-laki', 'kostum', 10, 150000.00, 'baik', '691e50498765a.jpg', '2025-11-19 23:18:33'),
(12, 'Kamera Leica', 'properti', 5, 120000.00, 'baik', '691e5166b068b.jpg', '2025-11-19 23:23:18'),
(13, 'Kamera Sony', 'properti', 5, 110000.00, 'baik', '691e517965579.jpeg', '2025-11-19 23:23:37'),
(14, 'Panel Kamera', 'properti', 5, 80000.00, 'baik', '691e518fe68bd.jpg', '2025-11-19 23:23:59'),
(15, 'Tenda Biru', 'properti', 5, 10000000.00, 'baik', '691e51ae54c39.jpg', '2025-11-19 23:24:30'),
(16, 'Tenda Putih', 'properti', 5, 12000000.00, 'baik', '691e51c3c7355.jpg', '2025-11-19 23:24:51'),
(17, 'Photographer', 'properti', 5, 2000000.00, 'baik', '691e51db2d2bc.jpeg', '2025-11-19 23:25:15'),
(18, 'Sound  System', 'properti', 6, 1000000.00, 'baik', '6946a977d750b.jpg', '2025-12-20 13:49:43');

-- --------------------------------------------------------

--
-- Table structure for table `pengembalian`
--

CREATE TABLE `pengembalian` (
  `id_pengembalian` int(11) NOT NULL,
  `id_transaksi` int(11) NOT NULL,
  `tanggal_pengembalian` date NOT NULL,
  `denda` decimal(10,2) DEFAULT 0.00,
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengembalian`
--

INSERT INTO `pengembalian` (`id_pengembalian`, `id_transaksi`, `tanggal_pengembalian`, `denda`, `keterangan`, `created_at`) VALUES
(2, 4, '2025-11-23', 0.00, 'Aman', '2025-11-19 23:28:17'),
(3, 5, '2025-11-30', 0.00, 'baik', '2025-11-26 09:22:36'),
(5, 8, '2025-12-21', 20000.00, 'baik', '2025-12-20 13:58:03');

-- --------------------------------------------------------

--
-- Table structure for table `penyewa`
--

CREATE TABLE `penyewa` (
  `id_penyewa` int(11) NOT NULL,
  `nama_penyewa` varchar(100) NOT NULL,
  `no_hp` varchar(20) NOT NULL,
  `alamat` text NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penyewa`
--

INSERT INTO `penyewa` (`id_penyewa`, `nama_penyewa`, `no_hp`, `alamat`, `email`, `created_at`) VALUES
(4, 'Heri Susanto', '08992929098', 'Jl. Serang', 'heri@gmail.com', '2025-11-19 23:25:54'),
(5, 'Susi Susanti', '08992929097', 'Jl. Cilegon', 'susi@gmail.com', '2025-11-19 23:26:23'),
(7, 'Erwin', '08', 'Cibadak', 'd@gmail.com', '2025-11-26 09:18:40'),
(9, 'Dede', '089912121212', 'Serang', 'dede@gmail.com', '2025-12-20 13:56:35');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` int(11) NOT NULL,
  `id_penyewa` int(11) NOT NULL,
  `tanggal_sewa` date NOT NULL,
  `tanggal_kembali` date NOT NULL,
  `total_bayar` decimal(10,2) NOT NULL,
  `status` enum('booking','disewa','kembali') DEFAULT 'booking',
  `id_user` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id_transaksi`, `id_penyewa`, `tanggal_sewa`, `tanggal_kembali`, `total_bayar`, `status`, `id_user`, `created_at`) VALUES
(4, 4, '2025-11-22', '2025-11-23', 12550000.00, 'kembali', 9, '2025-11-19 23:27:33'),
(5, 7, '2025-11-29', '2025-11-30', 10420000.00, 'kembali', 9, '2025-11-26 09:20:48'),
(8, 9, '2025-12-17', '2025-12-19', 2000000.00, 'kembali', 8, '2025-12-20 13:57:25');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id_user` int(11) NOT NULL,
  `nama_user` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `level` enum('admin','pegawai','owner') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id_user`, `nama_user`, `username`, `password`, `level`, `created_at`) VALUES
(8, 'admin', 'admin', '$2a$12$/rOAyAMAmq/gjCtpjSyuEOmoTXTtf7PUmY3y/rZbohvIgChlFFybK', 'admin', '2025-11-19 23:06:33'),
(9, 'Pegawai', 'pegawai', '$2a$12$.ESzquWvU.Ky.DjGV.DVwOuNyCkePzVuPzSDAaJdsDqwjzEPby9ze', 'pegawai', '2025-11-19 23:07:56'),
(10, 'Owner', 'owner', '$2y$12$hQCqnL6igru2mzv28IJKCuDY.KHU3MmZBNEF1jDQKcXPxaBMaTVr2', 'owner', '2025-11-19 23:09:04');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `id_transaksi` (`id_transaksi`),
  ADD KEY `id_kostum` (`id_kostum`);

--
-- Indexes for table `kostum`
--
ALTER TABLE `kostum`
  ADD PRIMARY KEY (`id_kostum`);

--
-- Indexes for table `pengembalian`
--
ALTER TABLE `pengembalian`
  ADD PRIMARY KEY (`id_pengembalian`),
  ADD KEY `id_transaksi` (`id_transaksi`);

--
-- Indexes for table `penyewa`
--
ALTER TABLE `penyewa`
  ADD PRIMARY KEY (`id_penyewa`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `id_penyewa` (`id_penyewa`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  MODIFY `id_detail` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `kostum`
--
ALTER TABLE `kostum`
  MODIFY `id_kostum` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `pengembalian`
--
ALTER TABLE `pengembalian`
  MODIFY `id_pengembalian` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `penyewa`
--
ALTER TABLE `penyewa`
  MODIFY `id_penyewa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  ADD CONSTRAINT `detail_transaksi_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`) ON DELETE CASCADE,
  ADD CONSTRAINT `detail_transaksi_ibfk_2` FOREIGN KEY (`id_kostum`) REFERENCES `kostum` (`id_kostum`) ON DELETE CASCADE;

--
-- Constraints for table `pengembalian`
--
ALTER TABLE `pengembalian`
  ADD CONSTRAINT `pengembalian_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`) ON DELETE CASCADE;

--
-- Constraints for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`id_penyewa`) REFERENCES `penyewa` (`id_penyewa`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaksi_ibfk_2` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
