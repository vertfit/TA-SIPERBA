-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 09, 2026 at 01:54 PM
-- Server version: 8.0.40
-- PHP Version: 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `inventaris`
--

-- --------------------------------------------------------

--
-- Table structure for table `barangs`
--

CREATE TABLE `barangs` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_barang` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipe_barang_id` bigint UNSIGNED NOT NULL,
  `jenis_barang` enum('habis_pakai','tidak_habis_pakai') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `satuan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stock_awal` int UNSIGNED NOT NULL DEFAULT '0',
  `stock_masuk` int UNSIGNED NOT NULL DEFAULT '0',
  `stock_keluar` int UNSIGNED NOT NULL DEFAULT '0',
  `stock_tersedia` int UNSIGNED NOT NULL DEFAULT '0',
  `jumlah_permintaan` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `barangs`
--

INSERT INTO `barangs` (`id`, `nama_barang`, `tipe_barang_id`, `jenis_barang`, `satuan`, `stock_awal`, `stock_masuk`, `stock_keluar`, `stock_tersedia`, `jumlah_permintaan`, `created_at`, `updated_at`) VALUES
(1, 'Pensil 2B', 1, 'habis_pakai', 'lusin', 20, 40, 25, 35, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(2, 'Kertas HVS A4', 1, 'habis_pakai', 'rim', 30, 80, 60, 50, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(3, 'Spidol Whiteboard', 1, 'habis_pakai', 'pcs', 10, 30, 18, 22, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(4, 'Stapler', 1, 'habis_pakai', 'pcs', 5, 15, 8, 12, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(5, 'Binder Clip 50mm', 1, 'habis_pakai', 'dus', 15, 50, 30, 35, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(6, 'Lampu LED 10W', 2, 'habis_pakai', 'pcs', 20, 60, 45, 35, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(7, 'Stop Kontak 5 Lubang', 2, 'habis_pakai', 'pcs', 8, 20, 12, 16, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(8, 'Kabel Listrik 2.5mm', 2, 'tidak_habis_pakai', 'rol', 5, 10, 7, 8, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(9, 'Sakelar Tunggal', 2, 'habis_pakai', 'pcs', 12, 24, 16, 20, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(10, 'Baterai AA', 2, 'habis_pakai', 'pcs', 30, 100, 85, 45, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(11, 'Kursi Kantor', 3, 'habis_pakai', 'unit', 10, 20, 15, 15, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(12, 'Meja Kerja', 3, 'tidak_habis_pakai', 'unit', 5, 10, 8, 7, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(13, 'Lemari Arsip', 3, 'tidak_habis_pakai', 'unit', 3, 5, 4, 4, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(14, 'Rak Buku', 3, 'tidak_habis_pakai', 'unit', 4, 8, 6, 6, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(15, 'Papan Tulis', 3, 'habis_pakai', 'unit', 2, 5, 3, 4, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(16, 'Sapu Ijuk', 4, 'habis_pakai', 'pcs', 8, 15, 10, 13, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(17, 'Pel Lantai', 4, 'habis_pakai', 'pcs', 5, 12, 8, 9, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(18, 'Sabun Cuci Tangan', 4, 'habis_pakai', 'botol', 20, 60, 55, 25, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(19, 'Pengharum Ruangan', 4, 'habis_pakai', 'pcs', 10, 30, 28, 12, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(20, 'Kantong Plastik Sampah', 4, 'habis_pakai', 'pak', 15, 40, 35, 20, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(21, 'Masker Medis', 5, 'habis_pakai', 'dus', 30, 100, 90, 40, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(22, 'Sarung Tangan Latex', 5, 'habis_pakai', 'dus', 20, 60, 50, 30, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(23, 'Plester Luka', 5, 'habis_pakai', 'pcs', 15, 40, 30, 25, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(24, 'Obat Antiseptik', 5, 'habis_pakai', 'botol', 10, 25, 20, 15, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(25, 'Termometer Digital', 5, 'habis_pakai', 'pcs', 5, 10, 7, 8, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(26, 'Alkohol 70%', 6, 'habis_pakai', 'liter', 10, 30, 25, 15, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(27, 'Deterjen Serbuk', 6, 'habis_pakai', 'kg', 20, 50, 40, 30, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(28, 'Cairan Pembersih Lantai', 6, 'habis_pakai', 'liter', 8, 20, 15, 13, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(29, 'Tiner', 6, 'habis_pakai', 'liter', 5, 10, 9, 6, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(30, 'Desinfektan', 6, 'habis_pakai', 'liter', 12, 35, 30, 17, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(31, 'Pipet Tetes', 7, 'habis_pakai', 'pcs', 20, 50, 35, 35, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(32, 'Gelas Beaker 250ml', 7, 'habis_pakai', 'pcs', 15, 30, 20, 25, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(33, 'Tabung Reaksi', 7, 'habis_pakai', 'pcs', 30, 60, 45, 45, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(34, 'Spatula', 7, 'habis_pakai', 'pcs', 10, 20, 12, 18, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(35, 'Corong Kaca', 7, 'habis_pakai', 'pcs', 8, 15, 10, 13, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(36, 'Mouse USB', 8, 'habis_pakai', 'pcs', 15, 30, 22, 23, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(37, 'Keyboard USB', 8, 'habis_pakai', 'pcs', 10, 20, 14, 16, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(38, 'Flashdisk 32GB', 8, 'habis_pakai', 'pcs', 20, 50, 42, 28, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(39, 'Kabel HDMI 2m', 8, 'habis_pakai', 'pcs', 5, 12, 8, 9, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(40, 'Tinta Printer Canon', 8, 'habis_pakai', 'botol', 8, 24, 20, 12, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(41, 'Telepon Kantor', 9, 'habis_pakai', 'unit', 3, 5, 4, 4, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(42, 'Walkie Talkie', 9, 'habis_pakai', 'unit', 4, 8, 5, 7, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(43, 'Headset', 9, 'habis_pakai', 'pcs', 10, 20, 16, 14, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(44, 'Kabel LAN Cat6', 9, 'tidak_habis_pakai', 'm', 100, 200, 150, 150, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(45, 'Switch Hub 8 Port', 9, 'habis_pakai', 'unit', 2, 4, 3, 3, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(46, 'CCTV Camera', 10, 'habis_pakai', 'unit', 4, 8, 6, 6, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(47, 'Kunci Gembok', 10, 'habis_pakai', 'pcs', 10, 20, 15, 15, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(48, 'Helm Keselamatan', 10, 'habis_pakai', 'pcs', 8, 15, 10, 13, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(49, 'Rompi Keselamatan', 10, 'habis_pakai', 'pcs', 6, 12, 8, 10, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(50, 'Kotak P3K', 10, 'habis_pakai', 'pcs', 5, 10, 7, 8, 0, '2026-06-28 07:27:55', '2026-06-28 07:27:55');

-- --------------------------------------------------------

--
-- Table structure for table `barang_pengadaan`
--

CREATE TABLE `barang_pengadaan` (
  `id` bigint UNSIGNED NOT NULL,
  `pengadaan_id` bigint UNSIGNED NOT NULL,
  `barang_id` bigint UNSIGNED NOT NULL,
  `harga` bigint UNSIGNED NOT NULL,
  `jumlah` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `barang_pengadaan`
--

INSERT INTO `barang_pengadaan` (`id`, `pengadaan_id`, `barang_id`, `harga`, `jumlah`, `created_at`, `updated_at`) VALUES
(1, 1, 27, 0, 5, '2026-06-28 07:34:31', '2026-06-28 07:34:31'),
(2, 2, 35, 0, 1, '2026-06-28 07:42:17', '2026-06-28 07:42:17');

-- --------------------------------------------------------

--
-- Table structure for table `barang_permintaan`
--

CREATE TABLE `barang_permintaan` (
  `id` bigint UNSIGNED NOT NULL,
  `permintaan_id` bigint UNSIGNED NOT NULL,
  `barang_id` bigint UNSIGNED NOT NULL,
  `jumlah` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `barang_permintaan`
--

INSERT INTO `barang_permintaan` (`id`, `permintaan_id`, `barang_id`, `jumlah`, `created_at`, `updated_at`) VALUES
(1, 1, 10, 1, '2026-06-28 07:32:06', '2026-06-28 07:32:06'),
(2, 1, 27, 1, '2026-06-28 07:32:06', '2026-06-28 07:32:06'),
(3, 1, 38, 1, '2026-06-28 07:32:06', '2026-06-28 07:32:06'),
(4, 1, 5, 1, '2026-06-28 07:32:06', '2026-06-28 07:32:06'),
(5, 1, 26, 1, '2026-06-28 07:32:06', '2026-06-28 07:32:06');

-- --------------------------------------------------------

--
-- Table structure for table `barang_vendor`
--

CREATE TABLE `barang_vendor` (
  `id` bigint UNSIGNED NOT NULL,
  `vendor_id` bigint UNSIGNED NOT NULL,
  `barang_id` bigint UNSIGNED NOT NULL,
  `harga` bigint UNSIGNED NOT NULL,
  `terakhir_update_harga` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('siperba-cache-61bae0b1195bae56df692d68886e872f', 'i:1;', 1782657147),
('siperba-cache-61bae0b1195bae56df692d68886e872f:timer', 'i:1782657147;', 1782657147),
('siperba-cache-6a73928836bcbe3cad28130cbac8a260', 'i:1;', 1782694895),
('siperba-cache-6a73928836bcbe3cad28130cbac8a260:timer', 'i:1782694895;', 1782694895),
('siperba-cache-c525a5357e97fef8d3db25841c86da1a', 'i:1;', 1783604397),
('siperba-cache-c525a5357e97fef8d3db25841c86da1a:timer', 'i:1783604397;', 1783604397),
('siperba-cache-spatie.permission.cache', 'a:3:{s:5:\"alias\";a:4:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";}s:11:\"permissions\";a:44:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:18:\"tipe barangs index\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:19:\"tipe barangs create\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:2;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:17:\"tipe barangs edit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:19:\"tipe barangs delete\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:4;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:9:\"dashboard\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;}}i:5;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:11:\"users index\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:6;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:12:\"users create\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:7;a:4:{s:1:\"a\";i:8;s:1:\"b\";s:10:\"users edit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:8;a:4:{s:1:\"a\";i:9;s:1:\"b\";s:12:\"users delete\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:9;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:11:\"roles index\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:10;a:4:{s:1:\"a\";i:11;s:1:\"b\";s:12:\"roles create\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:11;a:4:{s:1:\"a\";i:12;s:1:\"b\";s:10:\"roles edit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:12;a:4:{s:1:\"a\";i:13;s:1:\"b\";s:12:\"roles delete\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:13;a:4:{s:1:\"a\";i:14;s:1:\"b\";s:13:\"barangs index\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:14;a:4:{s:1:\"a\";i:15;s:1:\"b\";s:14:\"barangs create\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:15;a:4:{s:1:\"a\";i:16;s:1:\"b\";s:12:\"barangs edit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:16;a:4:{s:1:\"a\";i:17;s:1:\"b\";s:14:\"barangs delete\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:17;a:4:{s:1:\"a\";i:18;s:1:\"b\";s:13:\"vendors index\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:18;a:4:{s:1:\"a\";i:19;s:1:\"b\";s:14:\"vendors create\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:19;a:4:{s:1:\"a\";i:20;s:1:\"b\";s:12:\"vendors edit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:20;a:4:{s:1:\"a\";i:21;s:1:\"b\";s:14:\"vendors delete\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:21;a:4:{s:1:\"a\";i:22;s:1:\"b\";s:21:\"vendors barang create\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:22;a:4:{s:1:\"a\";i:23;s:1:\"b\";s:19:\"vendors barang edit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:23;a:4:{s:1:\"a\";i:24;s:1:\"b\";s:21:\"vendors barang delete\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:24;a:4:{s:1:\"a\";i:25;s:1:\"b\";s:15:\"pengadaan index\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:25;a:4:{s:1:\"a\";i:26;s:1:\"b\";s:16:\"pengadaan create\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:26;a:4:{s:1:\"a\";i:27;s:1:\"b\";s:14:\"pengadaan edit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:27;a:4:{s:1:\"a\";i:28;s:1:\"b\";s:16:\"pengadaan delete\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:28;a:4:{s:1:\"a\";i:29;s:1:\"b\";s:14:\"pengadaan show\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:29;a:4:{s:1:\"a\";i:30;s:1:\"b\";s:23:\"pengadaan change status\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:30;a:4:{s:1:\"a\";i:31;s:1:\"b\";s:23:\"pengadaan barang create\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:31;a:4:{s:1:\"a\";i:32;s:1:\"b\";s:21:\"pengadaan barang edit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:32;a:4:{s:1:\"a\";i:33;s:1:\"b\";s:23:\"pengadaan barang delete\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:33;a:4:{s:1:\"a\";i:34;s:1:\"b\";s:16:\"permintaan index\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;}}i:34;a:4:{s:1:\"a\";i:35;s:1:\"b\";s:17:\"permintaan create\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:5;}}i:35;a:4:{s:1:\"a\";i:36;s:1:\"b\";s:15:\"permintaan edit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:5;}}i:36;a:4:{s:1:\"a\";i:37;s:1:\"b\";s:17:\"permintaan delete\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:5;}}i:37;a:4:{s:1:\"a\";i:38;s:1:\"b\";s:15:\"permintaan show\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;}}i:38;a:4:{s:1:\"a\";i:39;s:1:\"b\";s:24:\"permintaan change status\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:39;a:4:{s:1:\"a\";i:40;s:1:\"b\";s:29:\"permintaan approve all normal\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:40;a:4:{s:1:\"a\";i:41;s:1:\"b\";s:33:\"permintaan buat pengadaan selisih\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:41;a:4:{s:1:\"a\";i:42;s:1:\"b\";s:24:\"permintaan barang create\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:5;}}i:42;a:4:{s:1:\"a\";i:43;s:1:\"b\";s:22:\"permintaan barang edit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:5;}}i:43;a:4:{s:1:\"a\";i:44;s:1:\"b\";s:24:\"permintaan barang delete\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:5;}}}s:5:\"roles\";a:4:{i:0;a:3:{s:1:\"a\";i:1;s:1:\"b\";s:5:\"Admin\";s:1:\"c\";s:3:\"web\";}i:1;a:3:{s:1:\"a\";i:2;s:1:\"b\";s:10:\"Tata Usaha\";s:1:\"c\";s:3:\"web\";}i:2;a:3:{s:1:\"a\";i:3;s:1:\"b\";s:13:\"Kepala Bidang\";s:1:\"c\";s:3:\"web\";}i:3;a:3:{s:1:\"a\";i:5;s:1:\"b\";s:16:\"Bidang Bendahara\";s:1:\"c\";s:3:\"web\";}}}', 1783690738);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_08_26_100418_add_two_factor_columns_to_users_table', 1),
(5, '2025_11_04_020909_create_permission_tables', 1),
(6, '2025_12_10_170000_create_vendors_table', 1),
(7, '2025_12_10_172155_create_barangs_table', 1),
(8, '2025_12_10_182536_create_pembelians_table', 1),
(9, '2025_12_10_191621_create_barang__pembelians_table', 1),
(10, '2025_12_10_195000_create_barang_vendor_table', 1),
(11, '2025_12_11_000000_create_pengajuans_table', 1),
(12, '2025_12_11_000001_create_barang_pengajuans_table', 1),
(13, '2026_06_14_130157_change_harga_jumlah_type_in_barang_pembelians_table', 1),
(14, '2026_06_16_000001_rename_pembelian_pengajuan_tables', 1),
(15, '2026_06_16_000002_update_permission_names', 1),
(16, '2026_06_23_000001_rename_fk_columns_pengadaan_permintaan', 1),
(17, '2026_06_23_000002_create_tipe_barangs_table', 1),
(18, '2026_06_23_000003_add_tipe_barang_id_and_jenis_barang_to_barangs_table', 1),
(19, '2026_06_23_000004_backfill_tipe_barangs_from_barangs', 1),
(20, '2026_06_23_000005_finalize_tipe_barang_id_drop_old_tipe_column', 1),
(21, '2026_06_23_000006_add_tipe_barang_permissions', 1),
(22, '2026_06_28_133108_change_jenis_barang_enum_on_barangs_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(3, 'App\\Models\\User', 3),
(5, 'App\\Models\\User', 9);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pengadaan`
--

CREATE TABLE `pengadaan` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `vendor_id` bigint UNSIGNED DEFAULT NULL,
  `permintaan_id` bigint UNSIGNED DEFAULT NULL,
  `total_harga` bigint UNSIGNED NOT NULL DEFAULT '0',
  `deskripsi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('pending','proses','selesai') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `dokumen` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengadaan`
--

INSERT INTO `pengadaan` (`id`, `user_id`, `vendor_id`, `permintaan_id`, `total_harga`, `deskripsi`, `status`, `dokumen`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, NULL, 0, 'asba', 'pending', NULL, '2026-06-28 07:34:31', '2026-06-28 07:42:08'),
(2, 2, NULL, NULL, 0, 'aswd', 'pending', NULL, '2026-06-28 07:42:17', '2026-06-28 07:42:17');

-- --------------------------------------------------------

--
-- Table structure for table `permintaan`
--

CREATE TABLE `permintaan` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `alasan_reject` text COLLATE utf8mb4_unicode_ci,
  `urgensi` enum('normal','mendesak') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normal',
  `status` enum('pending','proses','selesai','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permintaan`
--

INSERT INTO `permintaan` (`id`, `user_id`, `deskripsi`, `alasan_reject`, `urgensi`, `status`, `created_at`, `updated_at`) VALUES
(1, 9, 'butuh barang', NULL, 'mendesak', 'pending', '2026-06-28 07:32:06', '2026-06-28 07:32:06');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'tipe barangs index', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(2, 'tipe barangs create', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(3, 'tipe barangs edit', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(4, 'tipe barangs delete', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(5, 'dashboard', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(6, 'users index', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(7, 'users create', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(8, 'users edit', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(9, 'users delete', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(10, 'roles index', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(11, 'roles create', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(12, 'roles edit', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(13, 'roles delete', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(14, 'barangs index', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(15, 'barangs create', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(16, 'barangs edit', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(17, 'barangs delete', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(18, 'vendors index', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(19, 'vendors create', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(20, 'vendors edit', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(21, 'vendors delete', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(22, 'vendors barang create', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(23, 'vendors barang edit', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(24, 'vendors barang delete', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(25, 'pengadaan index', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(26, 'pengadaan create', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(27, 'pengadaan edit', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(28, 'pengadaan delete', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(29, 'pengadaan show', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(30, 'pengadaan change status', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(31, 'pengadaan barang create', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(32, 'pengadaan barang edit', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(33, 'pengadaan barang delete', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(34, 'permintaan index', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(35, 'permintaan create', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(36, 'permintaan edit', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(37, 'permintaan delete', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(38, 'permintaan show', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(39, 'permintaan change status', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(40, 'permintaan approve all normal', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(41, 'permintaan buat pengadaan selisih', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(42, 'permintaan barang create', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(43, 'permintaan barang edit', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(44, 'permintaan barang delete', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(2, 'Tata Usaha', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(3, 'Kepala Bidang', 'web', '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(5, 'Bidang Bendahara', 'web', '2026-06-28 07:30:31', '2026-06-28 07:30:31');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1),
(21, 1),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(38, 1),
(39, 1),
(40, 1),
(41, 1),
(42, 1),
(43, 1),
(44, 1),
(1, 2),
(2, 2),
(3, 2),
(4, 2),
(5, 2),
(14, 2),
(18, 2),
(19, 2),
(20, 2),
(21, 2),
(22, 2),
(23, 2),
(24, 2),
(25, 2),
(26, 2),
(27, 2),
(28, 2),
(29, 2),
(30, 2),
(31, 2),
(32, 2),
(33, 2),
(34, 2),
(38, 2),
(39, 2),
(40, 2),
(41, 2),
(5, 3),
(14, 3),
(25, 3),
(29, 3),
(34, 3),
(38, 3),
(39, 3),
(5, 5),
(34, 5),
(35, 5),
(36, 5),
(37, 5),
(38, 5),
(42, 5),
(43, 5),
(44, 5);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('0Yx5iqVKdJs2ow5cOXpaUig3F59aG3hnV7nHEdZg', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiOEc0R1FYM3U0am00NDBPSXJoYjdLaFhnVlEyZ3FFMDhDYWhlQVh3NSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==', 1783604386),
('eP01U8TrT8ckfvlgm5TAg7r8empTZYxnuwbvKmSe', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.125.1 Chrome/148.0.7778.97 Electron/42.2.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiYjR5MlVOYWt2dEZLcW11VDd5am1zVDY3SUlVR1lrNG4waG1HdDRjMCI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjI5OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYmFyYW5ncyI7czo1OiJyb3V0ZSI7czoxMzoiYmFyYW5ncy5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==', 1782658007),
('JEeM98PlJFJ5kGQCA7tECiufUkhJ5kW2yHtahP6F', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.126.0 Chrome/148.0.7778.97 Electron/42.2.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoib3pKenJCQWN3TjVwRmRiTVhsZUFpRE9LeFA2V2VmanFnUmtqb2hadSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjI7fQ==', 1782695006),
('veb3XgyYPfF8UyiphlWnXfksqY1u7lIdNwy5VWjW', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiSzZCSG9OOWNoOWxFVFVPRFJGR2NtQ3E3ZFB4UktGcllUZG93N28wWiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjI3OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvbG9naW4iO3M6NToicm91dGUiO3M6NToibG9naW4iO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1782657901);

-- --------------------------------------------------------

--
-- Table structure for table `tipe_barangs`
--

CREATE TABLE `tipe_barangs` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_tipe` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tipe_barangs`
--

INSERT INTO `tipe_barangs` (`id`, `nama_tipe`, `created_at`, `updated_at`) VALUES
(1, 'Alat Tulis Kantor', '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(2, 'Alat Elektronik', '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(3, 'Furnitur', '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(4, 'Alat Kebersihan', '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(5, 'Alat Kesehatan', '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(6, 'Bahan Kimia', '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(7, 'Peralatan Laboratorium', '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(8, 'Komputer & Perangkat IT', '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(9, 'Alat Komunikasi', '2026-06-28 07:27:55', '2026-06-28 07:27:55'),
(10, 'Perlengkapan Keamanan', '2026-06-28 07:27:55', '2026-06-28 07:27:55');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `two_factor_secret` text COLLATE utf8mb4_unicode_ci,
  `two_factor_recovery_codes` text COLLATE utf8mb4_unicode_ci,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@gmail.com', '2026-06-28 07:27:54', '$2y$12$n3vE7ge3w04RIo//2N4wJ.y9VuanJBkO0Lll50s2BtsmcwpDH0.cu', NULL, NULL, NULL, NULL, '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(2, 'Ricardo Meidio Arly', 'tatausaha@gmail.com', '2026-06-28 07:27:54', '$2y$12$56qoTT4kSIHxijalDOwfOOgCuwSUxlpvm07Y7rU.Pagg/aS8rMPBa', NULL, NULL, NULL, NULL, '2026-06-28 07:27:54', '2026-06-28 07:40:42'),
(3, 'Kepala Bidang', 'kepalabidang@gmail.com', '2026-06-28 07:27:54', '$2y$12$HGtfsN3XKj..P7zW5Y2Dru8FABdhYRqCIRH1mL2ZX4tQ55Mw.6WOq', NULL, NULL, NULL, NULL, '2026-06-28 07:27:54', '2026-06-28 07:27:54'),
(9, 'Ruli', 'bidangbendahara@gmail.com', NULL, '$2y$12$QRcGTX/FwtN729a1fpZHZem23Wc/krOfQ.CD3c4mTD7e1n7ev3oiu', NULL, NULL, NULL, NULL, '2026-06-28 07:29:58', '2026-06-28 07:31:15');

-- --------------------------------------------------------

--
-- Table structure for table `vendors`
--

CREATE TABLE `vendors` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_vendor` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telepon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vendors`
--

INSERT INTO `vendors` (`id`, `nama_vendor`, `alamat`, `telepon`, `email`, `created_at`, `updated_at`) VALUES
(1, 'PT. INAPROCS', 'Jl palembang', '081230139', 'm.fitraelfarizi13@gmail.com', '2026-06-28 07:44:45', '2026-07-09 06:39:39');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barangs`
--
ALTER TABLE `barangs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `barangs_tipe_barang_id_foreign` (`tipe_barang_id`);

--
-- Indexes for table `barang_pengadaan`
--
ALTER TABLE `barang_pengadaan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `barang__pembelians_barang_id_foreign` (`barang_id`),
  ADD KEY `barang_pengadaan_pengadaan_id_foreign` (`pengadaan_id`);

--
-- Indexes for table `barang_permintaan`
--
ALTER TABLE `barang_permintaan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `barang_pengajuans_barang_id_foreign` (`barang_id`),
  ADD KEY `barang_permintaan_permintaan_id_foreign` (`permintaan_id`);

--
-- Indexes for table `barang_vendor`
--
ALTER TABLE `barang_vendor`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `barang_vendor_vendor_id_barang_id_unique` (`vendor_id`,`barang_id`),
  ADD KEY `barang_vendor_barang_id_foreign` (`barang_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `pengadaan`
--
ALTER TABLE `pengadaan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pembelians_user_id_foreign` (`user_id`),
  ADD KEY `pembelians_vendor_id_foreign` (`vendor_id`);

--
-- Indexes for table `permintaan`
--
ALTER TABLE `permintaan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pengajuans_user_id_foreign` (`user_id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `tipe_barangs`
--
ALTER TABLE `tipe_barangs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tipe_barangs_nama_tipe_unique` (`nama_tipe`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `vendors`
--
ALTER TABLE `vendors`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `barangs`
--
ALTER TABLE `barangs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `barang_pengadaan`
--
ALTER TABLE `barang_pengadaan`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `barang_permintaan`
--
ALTER TABLE `barang_permintaan`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `barang_vendor`
--
ALTER TABLE `barang_vendor`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `pengadaan`
--
ALTER TABLE `pengadaan`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `permintaan`
--
ALTER TABLE `permintaan`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tipe_barangs`
--
ALTER TABLE `tipe_barangs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `vendors`
--
ALTER TABLE `vendors`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `barangs`
--
ALTER TABLE `barangs`
  ADD CONSTRAINT `barangs_tipe_barang_id_foreign` FOREIGN KEY (`tipe_barang_id`) REFERENCES `tipe_barangs` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `barang_pengadaan`
--
ALTER TABLE `barang_pengadaan`
  ADD CONSTRAINT `barang__pembelians_barang_id_foreign` FOREIGN KEY (`barang_id`) REFERENCES `barangs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `barang_pengadaan_pengadaan_id_foreign` FOREIGN KEY (`pengadaan_id`) REFERENCES `pengadaan` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `barang_permintaan`
--
ALTER TABLE `barang_permintaan`
  ADD CONSTRAINT `barang_pengajuans_barang_id_foreign` FOREIGN KEY (`barang_id`) REFERENCES `barangs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `barang_permintaan_permintaan_id_foreign` FOREIGN KEY (`permintaan_id`) REFERENCES `permintaan` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `barang_vendor`
--
ALTER TABLE `barang_vendor`
  ADD CONSTRAINT `barang_vendor_barang_id_foreign` FOREIGN KEY (`barang_id`) REFERENCES `barangs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `barang_vendor_vendor_id_foreign` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pengadaan`
--
ALTER TABLE `pengadaan`
  ADD CONSTRAINT `pembelians_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pembelians_vendor_id_foreign` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `permintaan`
--
ALTER TABLE `permintaan`
  ADD CONSTRAINT `pengajuans_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
