<<<<<<< HEAD
-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 06 Agu 2025 pada 08.57
-- Versi server: 8.0.30
-- Versi PHP: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `logistik`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `barang_masuk`
--

CREATE TABLE `barang_masuk` (
  `id` int NOT NULL,
  `id_order` int NOT NULL,
  `jumlah` int NOT NULL,
  `tanggal_masuk` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `daftar_hitam_barang`
--

CREATE TABLE `daftar_hitam_barang` (
  `id` int NOT NULL,
  `id_barang` int NOT NULL,
  `alasan` varchar(255) DEFAULT NULL,
  `tanggal` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `data_barang`
--

CREATE TABLE `data_barang` (
  `id` int NOT NULL,
  `nama_barang` varchar(255) NOT NULL,
  `stok` int DEFAULT '0',
  `harga` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `data_barang`
--

INSERT INTO `data_barang` (`id`, `nama_barang`, `stok`, `harga`, `created_at`) VALUES
(1, 'Kursi', 100, 500000.00, '2025-01-20 18:24:18'),
(3, 'Papan Tulis', 10, 750000.00, '2025-01-20 18:33:25'),
(12, 'Meja', 500, 575000.00, '2025-01-20 19:01:52'),
(13, 'Lemari', 10, 1250000.00, '2025-01-24 00:42:13'),
(14, 'PC', 1, 1.00, '2025-01-30 06:24:52'),
(15, 'Pintu', 3, 3.00, '2025-01-29 23:26:28'),
(16, 'Meja', 1, 1.00, '2025-01-30 00:57:00'),
(17, 'Papan', 50, 10000.00, '2025-02-10 20:22:18'),
(18, 'Jendela', 10, 75000.00, '2025-02-10 20:28:40'),
(19, 'Galon', 5, 15.00, '2025-02-10 23:54:59');

-- --------------------------------------------------------

--
-- Struktur dari tabel `db_menu`
--

CREATE TABLE `db_menu` (
  `id` int NOT NULL,
=======
/*
 Navicat Premium Data Transfer

 Source Server         : Laragon
 Source Server Type    : MySQL
 Source Server Version : 80030 (8.0.30)
 Source Host           : localhost:3306
 Source Schema         : logistik

 Target Server Type    : MySQL
 Target Server Version : 80030 (8.0.30)
 File Encoding         : 65001

 Date: 02/12/2025 20:17:04
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for db_menu
-- ----------------------------
DROP TABLE IF EXISTS `db_menu`;
CREATE TABLE `db_menu`  (
  `id` int NOT NULL AUTO_INCREMENT,
>>>>>>> e2e0e69 (Simpan perubahan lokal sebelum pull)
  `sub_id` int NOT NULL,
  `nama_menu` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `link_page` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `modul` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `faicon` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `urutan` int NOT NULL,
  `status` int NOT NULL,
  `hapus` int NOT NULL,
  `tgl_insert` datetime NOT NULL,
<<<<<<< HEAD
  `tgl_update` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COMMENT='Tabel Data Menu' ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `db_menu`
--

INSERT INTO `db_menu` (`id`, `sub_id`, `nama_menu`, `link_page`, `modul`, `faicon`, `urutan`, `status`, `hapus`, `tgl_insert`, `tgl_update`, `user_update`) VALUES
(1, 0, 'Dashboard', 'home', 'home', 'fa-home', 1, 1, 0, '0000-00-00 00:00:00', '2018-08-04 12:29:56', ''),
(2, 0, 'User', '', '', 'fa-user', 2, 1, 0, '0000-00-00 00:00:00', '2025-02-12 08:42:59', ''),
(3, 2, 'Data User', 'data-user', 'user_data', '', 1, 1, 0, '0000-00-00 00:00:00', '2025-02-12 08:42:29', ''),
(4, 2, 'User Level', 'user-level', 'user_level', '', 2, 1, 0, '0000-00-00 00:00:00', '2025-02-12 08:43:01', ''),
(5, 0, 'Gudang Logistik', '', '', 'fa-database', 3, 1, 0, '0000-00-00 00:00:00', '2025-02-12 09:06:10', ''),
(6, 5, 'Jenis Barang', 'gl-jenis-barang', 'gl_jenis_barang', 'fa-list-alt', 2, 1, 0, '0000-00-00 00:00:00', '2025-02-12 08:47:55', ''),
(7, 5, 'Data Barang', 'gl-data-barang', 'gl_data_barang', 'fa-archive', 1, 1, 0, '0000-00-00 00:00:00', '2025-02-12 08:47:54', ''),
(8, 5, 'Satuan Barang', 'gl-satuan-barang', 'gl_satuan_barang', 'fa-balance-scale', 3, 1, 0, '0000-00-00 00:00:00', '2025-02-12 08:47:56', ''),
(9, 5, 'Order', 'gl-order', 'gl_order', 'fa-shopping-cart', 5, 1, 0, '0000-00-00 00:00:00', '2025-02-17 09:12:34', ''),
(10, 5, 'Data Supplier', 'gl-data-supplier', 'gl_data_supplier', 'fa-truck', 4, 1, 0, '2025-02-15 04:28:27', '2025-02-17 09:12:37', ''),
(11, 5, 'Order Barang', 'gl-1order-barang\n', 'gl_1order_barang', '', 6, 1, 0, '2025-02-20 07:37:50', '2025-02-20 08:00:30', ''),
(12, 5, 'Barang Keluar', 'gl-barang-keluar', 'gl_barang_keluar', 'fas fa-share-square', 7, 1, 0, '2025-05-15 16:26:12', '2025-05-15 09:26:12', '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `db_setting`
--

CREATE TABLE `db_setting` (
=======
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 14 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci COMMENT = 'Tabel Data Menu' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of db_menu
-- ----------------------------
INSERT INTO `db_menu` VALUES (1, 0, 'Dashboard', 'home', 'home', 'fa-home', 1, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:00:59', '');
INSERT INTO `db_menu` VALUES (2, 0, 'User', '', '', 'fa-user', 2, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:00:59', '');
INSERT INTO `db_menu` VALUES (3, 2, 'Data User', 'data-user', 'user_data', '', 1, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:00:59', '');
INSERT INTO `db_menu` VALUES (4, 2, 'User Level', 'user-level', 'user_level', '', 2, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:00:59', '');
INSERT INTO `db_menu` VALUES (5, 0, 'Gudang Logistik', '', '', 'fa-database', 3, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:00:59', '');
INSERT INTO `db_menu` VALUES (6, 5, 'Jenis Barang', 'gl-jenis-barang', 'gl_jenis_barang', 'fa-list-alt', 2, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:00:59', '');
INSERT INTO `db_menu` VALUES (7, 5, 'Data Barang', 'gl-data-barang', 'gl_data_barang', 'fa-archive', 1, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:00:59', '');
INSERT INTO `db_menu` VALUES (8, 5, 'Satuan Barang', 'gl-satuan-barang', 'gl_satuan_barang', 'fa-balance-scale', 3, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:00:59', '');
INSERT INTO `db_menu` VALUES (9, 5, 'Order', 'gl-order', 'gl_order', 'fa-shopping-cart', 5, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:00:59', '');
INSERT INTO `db_menu` VALUES (10, 5, 'Data Supplier', 'gl-data-supplier', 'gl_data_supplier', 'fa-truck', 4, 1, 0, '2025-02-15 04:28:27', '2025-02-17 16:12:37', '');
INSERT INTO `db_menu` VALUES (11, 5, 'Order Barang', 'gl-order-barang\n', 'gl_order_barang', '', 6, 1, 0, '2025-02-20 07:37:50', '2025-09-09 19:16:48', '');
INSERT INTO `db_menu` VALUES (12, 5, 'Barang Keluar', 'gl-barang-keluar', 'gl_barang_keluar', 'fas fa-share-square', 7, 1, 0, '2025-05-15 16:26:12', '2025-05-15 16:26:12', '');
INSERT INTO `db_menu` VALUES (13, 5, 'Laporan', 'gl-laporan', 'gl_laporan', 'fa fa-file', 8, 1, 0, '2025-09-30 10:01:26', '2025-09-30 17:06:21', '');

-- ----------------------------
-- Table structure for db_setting
-- ----------------------------
DROP TABLE IF EXISTS `db_setting`;
CREATE TABLE `db_setting`  (
>>>>>>> e2e0e69 (Simpan perubahan lokal sebelum pull)
  `id` int NOT NULL,
  `fvar` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `fket` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `fjenis` int NOT NULL COMMENT '1:instalasi, 2:bpjs, 3:pcare, 4:antrian',
<<<<<<< HEAD
  `tgl_insert` datetime NOT NULL,
  `tgl_update` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COMMENT='Tabel Data Seting' ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `db_setting`
--

INSERT INTO `db_setting` (`id`, `fvar`, `fket`, `fjenis`, `tgl_insert`, `tgl_update`, `user_update`) VALUES
(1, 'vnama', 'RSU Universitas Muhammadiyah Malang', 1, '0000-00-00 00:00:00', '2019-10-20 13:46:28', ''),
(2, 'vnamasub', 'Universitas Muhammadiyah Malang', 1, '0000-00-00 00:00:00', '2019-10-20 13:46:28', ''),
(3, 'valamat', 'Jl. Raya Tlogomas No. 45 Malang', 1, '0000-00-00 00:00:00', '2019-10-20 13:46:28', ''),
(4, 'vemail', 'hospital@umm.ac.id', 1, '0000-00-00 00:00:00', '2019-10-20 13:46:28', ''),
(5, 'vpemail', '1212121', 1, '0000-00-00 00:00:00', '2019-10-20 13:46:29', ''),
(6, 'vtelp', '09871937', 1, '0000-00-00 00:00:00', '2019-10-20 13:46:29', ''),
(7, 'vlogo1', '', 1, '0000-00-00 00:00:00', '2019-10-20 13:20:26', ''),
(8, 'vlogo2', '', 1, '0000-00-00 00:00:00', '2019-10-20 13:20:29', ''),
(9, 'vket_reservasi', '', 4, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(10, 'vbpjs_kode', '', 2, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(11, 'vbpjs_vclaim_id', '', 2, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(12, 'vbpjs_vclaim_key', '', 2, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(13, 'vbpjs_pcare_user', '', 3, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(14, 'vbpjs_pcare_pwd', '', 3, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(15, 'vbpjs_pcare_kins', '', 3, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(16, 'vbpjs_pcare_kapp', '', 3, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(17, 'vbpjs_pcare_id', '', 3, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(18, 'vbpjs_pcare_key', '', 3, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(19, 'vket_antrian_res', '', 4, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(20, 'vket_antrian_mesin', '', 4, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(21, 'vket_antrian_poli', '', 4, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(22, 'vh_reservasi', '', 4, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(23, 'vexp_bpjs', '', 4, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(24, 'vopen_res', '', 4, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(25, 'vket_antrian_res_font', '', 4, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(26, 'vket_antrian_mesin_font', '', 4, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(27, 'vket_antrian_poli_font', '', 4, '0000-00-00 00:00:00', '2025-02-12 09:00:57', ''),
(28, 'vh_reservasi_akhir', '', 4, '0000-00-00 00:00:00', '2025-02-12 09:00:57', '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `db_user`
--

CREATE TABLE `db_user` (
  `id` int NOT NULL,
  `username` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `no_telp` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `password` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `keyuser` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `nama_user` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `id_pegawai` int NOT NULL,
  `level_user` int NOT NULL,
  `status` int NOT NULL DEFAULT '1' COMMENT '1:aktif, 2:tidak_aktif',
  `hapus` int NOT NULL DEFAULT '0' COMMENT '0:ada, 1:hapus',
  `tgl_insert` datetime NOT NULL,
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COMMENT='Tabel Data User' ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `db_user`
--

INSERT INTO `db_user` (`id`, `username`, `no_telp`, `password`, `keyuser`, `nama_user`, `id_pegawai`, `level_user`, `status`, `hapus`, `tgl_insert`, `tgl_update`, `user_update`) VALUES
(1, 'admin', '', '*46599E8E892CCE09DDA47A126E3E403EDD09920D', '$2y$12$8pEKE1NGp7oqaJzQAoQ6iOa81glp0R6jUFje7ACmrEw8O0yG0SK6K', 'Administrator', 0, 1, 1, 0, '0000-00-00 00:00:00', '2025-01-15 04:17:57', ''),
(2, 'kemal', '', '*38FF22B44390F5BA9D9A8E2DF2DD7A04C5303A4C', '$2y$12$1kzNkHaJEoZO28V7R1D5P.PjA3c/QRFAdL5.cCruWASKJrRkDQbI2', 'Kemal', 0, 1, 1, 0, '2018-08-17 11:00:11', '2025-02-12 08:44:00', '1,1');

-- --------------------------------------------------------

--
-- Struktur dari tabel `db_user_akses`
--

CREATE TABLE `db_user_akses` (
=======
  `tgl_insert` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci COMMENT = 'Tabel Data Seting' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of db_setting
-- ----------------------------
INSERT INTO `db_setting` VALUES (1, 'vnama', 'RSU Universitas Muhammadiyah Malang', 1, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (2, 'vnamasub', 'Universitas Muhammadiyah Malang', 1, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (3, 'valamat', 'Jl. Raya Tlogomas No. 45 Malang', 1, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (4, 'vemail', 'hospital@umm.ac.id', 1, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (5, 'vpemail', '1212121', 1, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (6, 'vtelp', '09871937', 1, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (7, 'vlogo1', '', 1, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (8, 'vlogo2', '', 1, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (9, 'vket_reservasi', '', 4, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (10, 'vbpjs_kode', '', 2, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (11, 'vbpjs_vclaim_id', '', 2, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (12, 'vbpjs_vclaim_key', '', 2, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (13, 'vbpjs_pcare_user', '', 3, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (14, 'vbpjs_pcare_pwd', '', 3, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (15, 'vbpjs_pcare_kins', '', 3, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (16, 'vbpjs_pcare_kapp', '', 3, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (17, 'vbpjs_pcare_id', '', 3, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (18, 'vbpjs_pcare_key', '', 3, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (19, 'vket_antrian_res', '', 4, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (20, 'vket_antrian_mesin', '', 4, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (21, 'vket_antrian_poli', '', 4, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (22, 'vh_reservasi', '', 4, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (23, 'vexp_bpjs', '', 4, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (24, 'vopen_res', '', 4, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (25, 'vket_antrian_res_font', '', 4, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (26, 'vket_antrian_mesin_font', '', 4, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (27, 'vket_antrian_poli_font', '', 4, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');
INSERT INTO `db_setting` VALUES (28, 'vh_reservasi_akhir', '', 4, '2018-08-04 19:29:56', '2025-09-30 17:07:23', '');

-- ----------------------------
-- Table structure for db_user
-- ----------------------------
DROP TABLE IF EXISTS `db_user`;
CREATE TABLE `db_user`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `no_telp` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `password` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `keyuser` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `nama_user` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `id_pegawai` int NULL DEFAULT NULL,
  `level_user` int NOT NULL,
  `status` int NOT NULL DEFAULT 1 COMMENT '1:aktif, 2:tidak_aktif',
  `hapus` int NOT NULL DEFAULT 0 COMMENT '0:ada, 1:hapus',
  `tgl_insert` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 182 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci COMMENT = 'Tabel Data User' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of db_user
-- ----------------------------
INSERT INTO `db_user` VALUES (1, 'admin', '', '$2y$10$Ev.EXwiCOVUUvQoqu93KOeKjC8o9JKkh1BmNj9bEu8vY/VuCA20QK', '21232f297a57a5a743894a0e4a801fc3', 'Administrator', 0, 1, 1, 0, '2025-09-30 15:05:59', '2025-09-30 15:05:59', '');
INSERT INTO `db_user` VALUES (2, 'kemal', '', '$2y$10$fjzHPpHrS44UurgyxSV.OOLgww1TYoYEqkuBnICz7v6Pyl8B94nW2', 'c5190fa28bc6485f7f570205bbe8ce4f', 'Kemal', 0, 1, 1, 0, '2025-09-30 15:06:38', '2025-09-30 15:06:38', '1,1');
INSERT INTO `db_user` VALUES (3, 'sandy', 'sandy@gmail.com', '$2y$10$7Bzx07fff5LWcO5dYGOlqeyCjBL4LcOG8Y7DZOKfjuq98ZSZ7Yuj6', '7ffb67edd17f7df15a50c1b6586a5249', 'sandy', 0, 1, 1, 0, '2025-09-29 20:37:37', '2025-09-29 20:37:37', NULL);
INSERT INTO `db_user` VALUES (4, 'admin1', 'admin1@gmail.com', '$2y$10$N2SjZtjY0Z3s8lkk8h7NteTV/VhBqXisf.oJGUszmayS/Yi7cR2iG', '471217487f935fcf0306b91f3b917a0b', 'admin1', 0, 1, 1, 0, '2025-09-30 15:00:16', '2025-09-30 15:00:16', NULL);
INSERT INTO `db_user` VALUES (5, 'agam', 'agam@gmail.com', '$2y$10$6xWb5IP6CYXsoLYyWxyok.c.DAfFA2zqB0x3TZLBOP1TbEkYQC5La', 'd78217d42341c1036171f53cdcafdbb9', 'agam', 0, 1, 1, 0, '2025-09-30 15:20:50', '2025-09-30 15:20:50', NULL);
INSERT INTO `db_user` VALUES (174, 'existing_user_example', 'unique_for_username@mail.com', '$2y$10$Em.2E4wDoizbypmQZ9cnNumxgbaY2bu/618j08uZz0BjI4mPNASBO', '88e0a5335e52451769c99fbed7a54514', 'Kemal', 0, 1, 1, 0, '2025-12-01 00:44:34', '2025-12-01 00:44:34', NULL);
INSERT INTO `db_user` VALUES (175, 'unique_user_for_email', 'existing_email_example@mail.com', '$2y$10$enjFvXzJBYLW4RWb9bMDpuO7ZJ29pOlxzW3mjbG1IKF0Hijuk/d96', 'c2d071bf7dda2366da593d14759107b2', 'Kemal', 0, 1, 1, 0, '2025-12-01 00:44:41', '2025-12-01 00:44:41', NULL);
INSERT INTO `db_user` VALUES (176, 'kemal_ok_20251201004444', 'kemal_success_20251201004444@example.com', '$2y$10$BjYv0/LqA6TDoTfMiRXaueZIOVyvsY0jjBVhsoOo2.X7VEJDin.He', 'b6932ef5c4e943495844348c32386875', 'Kemal Test', 0, 1, 1, 0, '2025-12-01 00:44:48', '2025-12-01 00:44:48', NULL);
INSERT INTO `db_user` VALUES (177, 'kemal004703', 'kemal004703@mail.com', '$2y$10$QsArVv5yLYd570NAKAumROb2tbn1m6iog.lEK3/WS028aprW0TqF6', '3457607ef80c72a00c3e1f2afd7043ec', 'Kemal', 0, 1, 1, 0, '2025-12-01 00:47:04', '2025-12-01 00:47:04', NULL);
INSERT INTO `db_user` VALUES (178, 'kemal005305', 'kemal005305@mail.com', '$2y$10$o9QWzI42kMkaX8dq1tqV5.rnDVv5yj7Y1ntbQ/SY.aX3tT3o22M2q', '7799f33c5c1e49838d108c65fe986766', 'Kemal', 0, 1, 1, 0, '2025-12-01 00:53:06', '2025-12-01 00:53:06', NULL);
INSERT INTO `db_user` VALUES (179, 'kemal005530', 'kemal005530@mail.com', '$2y$10$CVQ8js/HFwyQL/A9M1Y/OOqWM4O6w/x7eohcZRueNu7YK4EUQhvVG', '3e8ebf365a73886f5db12a28bc3ec3dc', 'Kemal', 0, 1, 1, 0, '2025-12-01 00:55:32', '2025-12-01 00:55:32', NULL);
INSERT INTO `db_user` VALUES (180, 'kemal210357', 'kemal210357@mail.com', '$2y$10$pJtULpIG8v0RxUHxchFnAO0l8vEXw3zzTUy9SckTd.DGhgVBv0uvO', 'e6710ee902d244ba671a515505452b5c', 'Kemal', 0, 1, 1, 0, '2025-12-01 21:03:59', '2025-12-01 21:03:59', NULL);
INSERT INTO `db_user` VALUES (181, 'kemal110205', 'kemal110205@mail.com', '$2y$10$BHGQwLhbiAozRHeNTtIcoOYQ3GZAUDkuDxdDnz15OTJZYPgGTrkXG', 'fbe4f150734d94e9ae7c6fa090f1666f', 'Kemal', 0, 1, 1, 0, '2025-12-02 11:02:08', '2025-12-02 11:02:08', NULL);

-- ----------------------------
-- Table structure for db_user_akses
-- ----------------------------
DROP TABLE IF EXISTS `db_user_akses`;
CREATE TABLE `db_user_akses`  (
>>>>>>> e2e0e69 (Simpan perubahan lokal sebelum pull)
  `id` int NOT NULL,
  `id_level` int NOT NULL,
  `id_menu` int NOT NULL,
  `hk_add` int NOT NULL,
  `hk_edit` int NOT NULL,
  `hk_delete` int NOT NULL,
  `status` int NOT NULL,
  `hapus` int NOT NULL,
  `tgl_insert` datetime NOT NULL,
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
<<<<<<< HEAD
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COMMENT='Tabel Hak Akses User' ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `db_user_akses`
--

INSERT INTO `db_user_akses` (`id`, `id_level`, `id_menu`, `hk_add`, `hk_edit`, `hk_delete`, `status`, `hapus`, `tgl_insert`, `tgl_update`, `user_update`) VALUES
(1, 1, 1, 1, 1, 1, 1, 0, '0000-00-00 00:00:00', '2018-08-16 17:43:29', ''),
(2, 1, 2, 1, 1, 1, 1, 0, '0000-00-00 00:00:00', '2018-08-01 06:27:25', ''),
(3, 1, 3, 1, 1, 1, 1, 0, '0000-00-00 00:00:00', '2018-08-01 06:27:25', ''),
(4, 1, 4, 1, 1, 1, 1, 0, '0000-00-00 00:00:00', '2018-08-01 06:27:25', ''),
(5, 1, 5, 1, 1, 1, 1, 0, '0000-00-00 00:00:00', '2018-08-01 06:27:25', ''),
(6, 1, 6, 1, 1, 1, 1, 0, '0000-00-00 00:00:00', '2018-08-01 06:27:25', ''),
(7, 1, 7, 1, 1, 1, 1, 0, '0000-00-00 00:00:00', '2018-08-01 06:27:25', ''),
(8, 1, 8, 1, 1, 1, 1, 0, '0000-00-00 00:00:00', '2018-08-01 06:27:25', ''),
(9, 1, 9, 1, 1, 1, 1, 0, '2000-01-01 00:00:00', '2025-02-15 04:00:10', ''),
(10, 1, 10, 1, 1, 1, 1, 0, '2025-02-15 04:31:00', '2025-02-15 04:31:19', ''),
(11, 1, 11, 1, 1, 1, 0, 0, '2025-02-20 07:39:31', '2025-02-20 08:02:02', ''),
(12, 1, 12, 1, 1, 1, 1, 0, '2025-05-15 16:29:51', '2025-05-15 09:30:09', '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `db_user_level`
--

CREATE TABLE `db_user_level` (
  `id` int NOT NULL,
  `nama_level` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `status` int NOT NULL DEFAULT '1' COMMENT '1:aktif, tidak aktif',
  `hapus` int NOT NULL DEFAULT '0' COMMENT '0:ada, 1:hapus',
  `tgl_insert` datetime NOT NULL,
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COMMENT='Tabel Level User' ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `db_user_level`
--

INSERT INTO `db_user_level` (`id`, `nama_level`, `status`, `hapus`, `tgl_insert`, `tgl_update`, `user_update`) VALUES
(1, 'Superadmin', 1, 0, '0000-00-00 00:00:00', '2018-04-09 16:17:01', ''),
(2, 'Administrator', 1, 0, '0000-00-00 00:00:00', '2021-08-29 15:12:01', '415,415,1,1,635,1,1,1,');

-- --------------------------------------------------------

--
-- Struktur dari tabel `distribusi_barang`
--

CREATE TABLE `distribusi_barang` (
  `id` int NOT NULL,
  `id_permintaan` int NOT NULL,
  `jumlah` int NOT NULL,
  `tanggal_distribusi` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `gl_barang_keluar`
--

CREATE TABLE `gl_barang_keluar` (
  `id_barang_keluar` int NOT NULL,
  `no_transaksi` varchar(30) NOT NULL,
  `nama_unit` varchar(100) NOT NULL,
  `nama_pengambil` varchar(100) NOT NULL,
  `tanggal_transaksi` datetime NOT NULL,
  `keterangan` text,
  `hapus` tinyint(1) NOT NULL DEFAULT '0',
  `simpan` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0=draft, 1=final',
  `tgl_insert` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `gl_barang_keluar`
--

INSERT INTO `gl_barang_keluar` (`id_barang_keluar`, `no_transaksi`, `nama_unit`, `nama_pengambil`, `tanggal_transaksi`, `keterangan`, `hapus`, `simpan`, `tgl_insert`, `tgl_update`, `user_update`) VALUES
(1, 'REQ-13456', 'ICCU', 'SOPO', '2025-05-16 17:05:00', 'adsasda', 0, 0, '2025-05-16 17:05:14', '2025-05-16 10:05:14', 'admin'),
(2, 'REQ-13457', 'IGD', 'YTTA', '2025-05-27 15:29:00', 'REQ MINUM', 0, 0, '2025-05-27 15:29:47', '2025-07-21 07:07:57', 'admin'),
(3, 'REQ-134554', 'RM', 'JKJ', '2025-07-21 13:53:00', 'JHJHJ', 0, 1, '2025-07-21 13:53:55', '2025-07-21 07:07:48', 'admin'),
(4, 'REQ-13457455', 'IT', 'KEMAL', '2025-07-21 13:57:00', 'MINTA KOPI', 0, 1, '2025-07-21 13:57:40', '2025-07-21 06:58:52', 'admin');

-- --------------------------------------------------------

--
-- Struktur dari tabel `gl_barang_keluar_detail`
--

CREATE TABLE `gl_barang_keluar_detail` (
=======
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci COMMENT = 'Tabel Hak Akses User' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of db_user_akses
-- ----------------------------
INSERT INTO `db_user_akses` VALUES (1, 1, 1, 1, 1, 1, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:03:57', '');
INSERT INTO `db_user_akses` VALUES (2, 1, 2, 1, 1, 1, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:03:57', '');
INSERT INTO `db_user_akses` VALUES (3, 1, 3, 1, 1, 1, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:03:57', '');
INSERT INTO `db_user_akses` VALUES (4, 1, 4, 1, 1, 1, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:03:57', '');
INSERT INTO `db_user_akses` VALUES (5, 1, 5, 1, 1, 1, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:03:57', '');
INSERT INTO `db_user_akses` VALUES (6, 1, 6, 1, 1, 1, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:03:57', '');
INSERT INTO `db_user_akses` VALUES (7, 1, 7, 1, 1, 1, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:03:57', '');
INSERT INTO `db_user_akses` VALUES (8, 1, 8, 1, 1, 1, 1, 0, '2018-08-04 19:29:56', '2025-09-30 17:03:57', '');
INSERT INTO `db_user_akses` VALUES (9, 1, 9, 1, 1, 1, 1, 0, '2000-01-01 00:00:00', '2025-02-15 11:00:10', '');
INSERT INTO `db_user_akses` VALUES (10, 1, 10, 1, 1, 1, 1, 0, '2025-02-15 04:31:00', '2025-02-15 11:31:19', '');
INSERT INTO `db_user_akses` VALUES (11, 1, 11, 1, 1, 1, 0, 0, '2025-02-20 07:39:31', '2025-02-20 15:02:02', '');
INSERT INTO `db_user_akses` VALUES (12, 1, 12, 1, 1, 1, 1, 0, '2025-05-15 16:29:51', '2025-05-15 16:30:09', '');
INSERT INTO `db_user_akses` VALUES (13, 1, 13, 1, 1, 1, 1, 0, '2025-09-30 10:04:05', '2025-09-30 17:04:30', '');

-- ----------------------------
-- Table structure for db_user_level
-- ----------------------------
DROP TABLE IF EXISTS `db_user_level`;
CREATE TABLE `db_user_level`  (
  `id` int NOT NULL,
  `nama_level` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `status` int NOT NULL DEFAULT 1 COMMENT '1:aktif, tidak aktif',
  `hapus` int NOT NULL DEFAULT 0 COMMENT '0:ada, 1:hapus',
  `tgl_update` datetime NOT NULL,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `id_level` int NOT NULL AUTO_INCREMENT,
  `tgl_insert` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_level`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 4 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci COMMENT = 'Tabel Level User' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of db_user_level
-- ----------------------------
INSERT INTO `db_user_level` VALUES (1, 'Superadmin', 1, 0, '2018-04-09 23:17:01', '415,415,1,1,635,1,1,1,', 1, '2025-09-29 21:03:10');
INSERT INTO `db_user_level` VALUES (2, 'Administrator', 1, 0, '2021-08-29 22:12:01', '415,415,1,1,635,1,1,1,', 2, '2021-08-29 22:12:01');
INSERT INTO `db_user_level` VALUES (3, 'User', 1, 1, '2025-09-29 14:05:22', '4,4,4,', 3, '2025-09-29 21:05:22');

-- ----------------------------
-- Table structure for gl_barang_keluar
-- ----------------------------
DROP TABLE IF EXISTS `gl_barang_keluar`;
CREATE TABLE `gl_barang_keluar`  (
  `id_barang_keluar` int NOT NULL,
  `no_transaksi` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `nama_unit` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `nama_pengambil` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `tanggal_transaksi` datetime NOT NULL,
  `keterangan` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `hapus` tinyint(1) NOT NULL DEFAULT 0,
  `simpan` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0=draft, 1=final',
  `tgl_insert` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`id_barang_keluar`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gl_barang_keluar
-- ----------------------------
INSERT INTO `gl_barang_keluar` VALUES (1, 'REQ-13456', 'ICCU', 'SOPO', '2025-05-16 17:05:00', 'adsasda', 0, 0, '2025-05-16 17:05:14', '2025-05-16 17:05:14', 'admin');
INSERT INTO `gl_barang_keluar` VALUES (2, 'REQ-13457', 'IGD', 'YTTA', '2025-05-27 15:29:00', 'REQ MINUM', 0, 0, '2025-05-27 15:29:47', '2025-07-21 14:07:57', 'admin');
INSERT INTO `gl_barang_keluar` VALUES (3, 'REQ-134554', 'RM', 'JKJ', '2025-07-21 13:53:00', 'JHJHJ', 0, 1, '2025-07-21 13:53:55', '2025-07-21 14:07:48', 'admin');
INSERT INTO `gl_barang_keluar` VALUES (4, 'REQ-13457455', 'IT', 'KEMAL', '2025-07-21 13:57:00', 'MINTA KOPI', 0, 1, '2025-07-21 13:57:40', '2025-07-21 13:58:52', 'admin');

-- ----------------------------
-- Table structure for gl_barang_keluar_detail
-- ----------------------------
DROP TABLE IF EXISTS `gl_barang_keluar_detail`;
CREATE TABLE `gl_barang_keluar_detail`  (
>>>>>>> e2e0e69 (Simpan perubahan lokal sebelum pull)
  `id_detail_barang_keluar` int NOT NULL,
  `id_barang_keluar` int NOT NULL,
  `id_barang` int NOT NULL,
  `jumlah_keluar` int NOT NULL,
<<<<<<< HEAD
  `hapus` tinyint(1) NOT NULL DEFAULT '0',
  `tgl_insert` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `gl_barang_keluar_detail`
--

INSERT INTO `gl_barang_keluar_detail` (`id_detail_barang_keluar`, `id_barang_keluar`, `id_barang`, `jumlah_keluar`, `hapus`, `tgl_insert`, `tgl_update`, `user_update`) VALUES
(1, 2, 1, 10, 1, '2025-06-16 19:37:26', '2025-06-18 10:51:24', 'admin'),
(6, 2, 1, 10, 0, '2025-06-20 15:44:32', '2025-06-20 09:13:53', 'admin'),
(7, 2, 3, 5, 1, '2025-06-20 15:44:43', '2025-06-20 08:45:02', 'admin'),
(8, 2, 4, 100, 0, '2025-07-21 13:52:34', '2025-07-21 06:52:34', 'admin'),
(9, 4, 3, 10, 0, '2025-07-21 13:57:56', '2025-07-21 06:58:15', 'admin'),
(10, 3, 1, 1, 0, '2025-07-21 14:07:43', '2025-07-21 07:07:43', 'admin');

-- --------------------------------------------------------

--
-- Struktur dari tabel `gl_data_barang`
--

CREATE TABLE `gl_data_barang` (
  `id` int NOT NULL,
  `nama_barang` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `id_gl_jenis_barang` int NOT NULL,
  `id_gl_satuan_barang` int NOT NULL,
  `status` int NOT NULL DEFAULT '1' COMMENT '1: aktif, 2:tidak aktif',
  `hapus` int NOT NULL DEFAULT '0' COMMENT '0: tidak di hapus, 1: dihapus',
  `tgl_insert` datetime NOT NULL,
  `tgl_update` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `jml_stok_gudang` varchar(20) NOT NULL DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COMMENT='Tabel Data Barang Logistik' ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `gl_data_barang`
--

INSERT INTO `gl_data_barang` (`id`, `nama_barang`, `id_gl_jenis_barang`, `id_gl_satuan_barang`, `status`, `hapus`, `tgl_insert`, `tgl_update`, `user_update`, `jml_stok_gudang`) VALUES
(1, 'Aqua 1,500ml', 1, 1, 1, 0, '2025-02-14 15:18:53', '2025-07-21 14:07:57', 'admin', '9924'),
(2, 'Aqua 600ml', 1, 1, 1, 0, '2025-02-14 15:18:53', '2025-05-09 17:15:57', 'admin', '0'),
(3, 'Aqua Galon Refill', 1, 2, 1, 0, '2025-02-14 15:18:53', '2025-07-21 13:58:52', 'admin', '40'),
(4, 'Aqua Gelas', 1, 1, 1, 0, '2025-02-14 15:18:53', '2025-07-21 14:07:57', 'admin', '505'),
(5, 'Le Minerale Botol 330', 1, 1, 1, 0, '2025-02-14 15:18:53', '2025-02-14 15:19:18', 'admin', '0'),
(6, 'Qmas Botol 330', 2, 1, 1, 0, '2025-02-14 15:18:53', '2025-04-25 13:00:06', 'admin', '450'),
(7, 'Qmas Gelas', 2, 1, 1, 0, '2025-02-14 15:18:53', '2025-03-11 14:12:38', 'admin', '50'),
(8, 'Amplop Besar', 2, 3, 1, 0, '2025-02-14 15:18:53', '2025-02-14 15:19:23', 'admin', '0'),
(9, 'Amplop Kecil', 2, 3, 1, 0, '2025-02-14 15:18:53', '2025-02-14 15:19:24', 'admin', '0'),
(10, 'Bantalan Stampel', 2, 4, 1, 0, '2025-02-14 15:18:53', '2025-02-14 15:19:28', 'admin', '0'),
(11, 'Binder Clip 111', 2, 3, 1, 0, '2025-02-14 15:18:53', '2025-02-14 15:19:29', 'admin', '0'),
(12, 'Binder Clip 111', 2, 3, 1, 0, '2025-02-14 15:18:53', '2025-02-14 15:19:32', 'admin', '0'),
(13, 'Pulpen Pilot Hitam', 2, 3, 1, 0, '2025-02-14 15:20:00', '2025-02-24 19:01:40', 'admin', '0'),
(14, 'Pulpen Pilot Biru', 2, 3, 1, 0, '2025-02-14 15:20:02', '2025-02-24 19:02:12', 'admin', '0'),
(15, 'Pensil 2B', 2, 3, 1, 0, '2025-02-14 15:20:04', '2025-02-24 19:02:10', 'admin', '0'),
(16, 'Penghapus Kecil', 2, 3, 1, 0, '2025-02-14 15:20:06', '2025-02-24 19:02:07', 'admin', '0'),
(17, 'Penghapus Putih', 2, 3, 1, 0, '2025-02-14 15:20:08', '2025-02-24 19:02:05', 'admin', '0'),
(18, 'Penggaris Besi 30cm', 2, 3, 1, 0, '2025-02-14 15:20:10', '2025-02-24 19:02:02', 'admin', '0'),
(19, 'Stapler Joyko Kecil', 2, 3, 1, 0, '2025-02-14 15:20:12', '2025-02-24 19:01:59', 'admin', '0'),
(20, 'Staples Isi No.10', 2, 3, 1, 0, '2025-02-14 15:20:14', '2025-02-24 19:01:56', 'admin', '0'),
(21, 'Kertas HVS A4 70gr', 2, 3, 1, 0, '2025-02-14 15:20:16', '2025-02-24 19:01:54', 'admin', '0'),
(22, 'Kertas HVS A4 80gr', 2, 3, 1, 0, '2025-02-14 15:20:18', '2025-02-24 19:01:51', 'admin', '0'),
(23, 'Kertas Folio 70gr', 2, 3, 1, 0, '2025-02-14 15:20:20', '2025-02-24 19:01:49', 'admin', '0'),
(24, 'Kertas Folio 80gr', 2, 3, 1, 0, '2025-02-14 15:20:22', '2025-02-24 19:01:47', 'admin', '0'),
(25, 'Map Plastik Bening', 2, 4, 1, 0, '2025-02-14 15:30:00', '2025-02-14 15:31:20', 'admin', '0'),
(26, 'Map Folder Kertas', 2, 4, 1, 0, '2025-02-14 15:30:02', '2025-02-14 15:31:20', 'admin', '0'),
(27, 'Bolpoin Standard Hitam', 2, 4, 1, 0, '2025-02-14 15:30:04', '2025-02-14 15:31:20', 'admin', '0'),
(28, 'Bolpoin Standard Biru', 2, 4, 1, 0, '2025-02-14 15:30:06', '2025-02-14 15:31:20', 'admin', '0'),
(29, 'Bolpoin Standard Merah', 2, 4, 1, 0, '2025-02-14 15:30:08', '2025-02-14 15:31:20', 'admin', '0'),
(30, 'Correction Tape Joyko', 2, 4, 1, 0, '2025-02-14 15:30:10', '2025-02-14 15:31:20', 'admin', '0'),
(31, 'Correction Pen Pilot', 2, 4, 1, 0, '2025-02-14 15:30:12', '2025-02-14 15:31:20', 'admin', '0'),
(32, 'Sticky Notes Kuning', 2, 3, 1, 0, '2025-02-14 15:30:14', '2025-02-14 15:31:20', 'admin', '0'),
(33, 'Sticky Notes Warna', 2, 3, 1, 0, '2025-02-14 15:30:16', '2025-02-14 15:31:20', 'admin', '0'),
(34, 'Highlighter Stabilo', 2, 4, 1, 0, '2025-02-14 15:30:18', '2025-02-14 15:31:20', 'admin', '0'),
(35, 'Tipe-X Cair', 2, 4, 1, 0, '2025-02-14 15:30:20', '2025-02-14 15:31:20', 'admin', '0'),
(36, 'Gunting Kertas', 2, 4, 1, 0, '2025-02-14 15:30:22', '2025-02-14 15:31:20', 'admin', '0'),
(37, 'Lem Stick UHU', 2, 4, 1, 0, '2025-02-14 15:30:24', '2025-02-14 15:31:20', 'admin', '0'),
(38, 'Lem Cair Fox', 2, 4, 1, 0, '2025-02-14 15:30:26', '2025-02-14 15:31:20', 'admin', '0'),
(39, 'Klip Kertas Besar', 2, 4, 1, 0, '2025-02-14 15:30:28', '2025-02-14 15:31:20', 'admin', '0'),
(40, 'Klip Kertas Kecil', 2, 4, 1, 0, '2025-02-14 15:30:30', '2025-02-14 15:31:20', 'admin', '0'),
(41, 'Lakban Coklat Besar', 2, 1, 1, 0, '2025-02-14 15:30:32', '2025-02-14 15:31:20', 'admin', '0'),
(42, 'Lakban Bening Besar', 2, 1, 1, 0, '2025-02-14 15:30:34', '2025-02-14 15:31:20', 'admin', '0'),
(43, 'Lakban Coklat Kecil', 2, 1, 1, 0, '2025-02-14 15:30:36', '2025-02-14 15:31:20', 'admin', '0'),
(44, 'Lakban Bening Kecil', 2, 1, 1, 0, '2025-02-14 15:30:38', '2025-02-14 15:31:20', 'admin', '0'),
(45, 'Spidol Whiteboard Hitam', 2, 4, 1, 0, '2025-02-14 15:30:40', '2025-02-14 15:31:20', 'admin', '0'),
(46, 'Spidol Whiteboard Merah', 2, 4, 1, 0, '2025-02-14 15:30:42', '2025-02-14 15:31:20', 'admin', '0'),
(47, 'Spidol Whiteboard Biru', 2, 4, 1, 0, '2025-02-14 15:30:44', '2025-02-14 15:31:20', 'admin', '0'),
(48, 'Spidol Permanent Black', 2, 4, 1, 0, '2025-02-14 15:30:46', '2025-02-14 15:31:20', 'admin', '0'),
(49, 'Spidol Permanent Blue', 2, 4, 1, 0, '2025-02-14 15:30:48', '2025-02-14 15:31:20', 'admin', '0'),
(50, 'Spidol Permanent Red', 2, 4, 1, 0, '2025-02-14 15:30:50', '2025-02-14 15:31:20', 'admin', '0');

-- --------------------------------------------------------

--
-- Struktur dari tabel `gl_data_supplier`
--

CREATE TABLE `gl_data_supplier` (
  `id` int NOT NULL,
=======
  `hapus` tinyint(1) NOT NULL DEFAULT 0,
  `tgl_insert` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`id_detail_barang_keluar`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gl_barang_keluar_detail
-- ----------------------------
INSERT INTO `gl_barang_keluar_detail` VALUES (1, 2, 1, 10, 1, '2025-06-16 19:37:26', '2025-06-18 17:51:24', 'admin');
INSERT INTO `gl_barang_keluar_detail` VALUES (6, 2, 1, 10, 0, '2025-06-20 15:44:32', '2025-06-20 16:13:53', 'admin');
INSERT INTO `gl_barang_keluar_detail` VALUES (7, 2, 3, 5, 1, '2025-06-20 15:44:43', '2025-06-20 15:45:02', 'admin');
INSERT INTO `gl_barang_keluar_detail` VALUES (8, 2, 4, 100, 0, '2025-07-21 13:52:34', '2025-07-21 13:52:34', 'admin');
INSERT INTO `gl_barang_keluar_detail` VALUES (9, 4, 3, 10, 0, '2025-07-21 13:57:56', '2025-07-21 13:58:15', 'admin');
INSERT INTO `gl_barang_keluar_detail` VALUES (10, 3, 1, 1, 0, '2025-07-21 14:07:43', '2025-07-21 14:07:43', 'admin');

-- ----------------------------
-- Table structure for gl_data_barang
-- ----------------------------
DROP TABLE IF EXISTS `gl_data_barang`;
CREATE TABLE `gl_data_barang`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `nama_barang` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `id_gl_jenis_barang` int NOT NULL,
  `id_gl_satuan_barang` int NOT NULL,
  `status` int NOT NULL DEFAULT 1 COMMENT '1: aktif, 2:tidak aktif',
  `hapus` int NOT NULL DEFAULT 0 COMMENT '0: tidak di hapus, 1: dihapus',
  `tgl_insert` datetime NOT NULL,
  `tgl_update` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `jml_stok_gudang` decimal(10, 2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 65 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci COMMENT = 'Tabel Data Barang Logistik' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gl_data_barang
-- ----------------------------
INSERT INTO `gl_data_barang` VALUES (1, 'Aqua 1,500ml', 1, 1, 1, 1, '2025-02-14 15:18:53', '2025-12-01 00:59:34', 'admin', 9924.00);
INSERT INTO `gl_data_barang` VALUES (2, 'Barang Selenium Updated', 1, 1, 1, 1, '2025-02-14 15:18:53', '2025-12-01 21:04:42', 'admin', 60.00);
INSERT INTO `gl_data_barang` VALUES (3, 'Barang Selenium Updated', 1, 2, 1, 1, '2025-02-14 15:18:53', '2025-12-02 11:09:20', 'admin', 40.00);
INSERT INTO `gl_data_barang` VALUES (4, 'Barang Selenium Updated', 1, 1, 1, 1, '2025-02-14 15:18:53', '2025-12-02 11:24:22', 'admin', 515.00);
INSERT INTO `gl_data_barang` VALUES (5, 'Barang Selenium Updated', 1, 1, 1, 1, '2025-02-14 15:18:53', '2025-12-02 11:28:45', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (6, 'Barang Selenium Updated', 2, 1, 1, 1, '2025-02-14 15:18:53', '2025-12-02 11:33:12', 'admin', 450.00);
INSERT INTO `gl_data_barang` VALUES (7, 'Barang Selenium Updated', 2, 1, 1, 1, '2025-02-14 15:18:53', '2025-12-02 11:37:00', 'admin', 50.00);
INSERT INTO `gl_data_barang` VALUES (8, 'Barang Selenium Updated', 2, 3, 1, 1, '2025-02-14 15:18:53', '2025-12-02 11:40:17', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (9, 'Amplop Kecil', 2, 3, 1, 0, '2025-02-14 15:18:53', '2025-02-14 15:19:24', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (10, 'Bantalan Stampel', 2, 4, 1, 0, '2025-02-14 15:18:53', '2025-02-14 15:19:28', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (11, 'Binder Clip 111', 2, 3, 1, 0, '2025-02-14 15:18:53', '2025-02-14 15:19:29', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (12, 'Binder Clip 111', 2, 3, 1, 0, '2025-02-14 15:18:53', '2025-02-14 15:19:32', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (13, 'Pulpen Pilot Hitam', 2, 3, 1, 0, '2025-02-14 15:20:00', '2025-02-24 19:01:40', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (14, 'Pulpen Pilot Biru', 2, 3, 1, 0, '2025-02-14 15:20:02', '2025-02-24 19:02:12', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (15, 'Pensil 2B', 2, 3, 1, 0, '2025-02-14 15:20:04', '2025-02-24 19:02:10', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (16, 'Penghapus Kecil', 2, 3, 1, 0, '2025-02-14 15:20:06', '2025-02-24 19:02:07', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (17, 'Penghapus Putih', 2, 3, 1, 0, '2025-02-14 15:20:08', '2025-02-24 19:02:05', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (18, 'Penggaris Besi 30cm', 2, 3, 1, 0, '2025-02-14 15:20:10', '2025-02-24 19:02:02', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (19, 'Stapler Joyko Kecil', 2, 3, 1, 0, '2025-02-14 15:20:12', '2025-02-24 19:01:59', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (20, 'Staples Isi No.10', 2, 3, 1, 0, '2025-02-14 15:20:14', '2025-02-24 19:01:56', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (21, 'Kertas HVS A4 70gr', 2, 3, 1, 0, '2025-02-14 15:20:16', '2025-02-24 19:01:54', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (22, 'Kertas HVS A4 80gr', 2, 3, 1, 0, '2025-02-14 15:20:18', '2025-02-24 19:01:51', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (23, 'Kertas Folio 70gr', 2, 3, 1, 0, '2025-02-14 15:20:20', '2025-02-24 19:01:49', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (24, 'Kertas Folio 80gr', 2, 3, 1, 0, '2025-02-14 15:20:22', '2025-02-24 19:01:47', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (25, 'Map Plastik Bening', 2, 4, 1, 0, '2025-02-14 15:30:00', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (26, 'Map Folder Kertas', 2, 4, 1, 0, '2025-02-14 15:30:02', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (27, 'Bolpoin Standard Hitam', 2, 4, 1, 0, '2025-02-14 15:30:04', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (28, 'Bolpoin Standard Biru', 2, 4, 1, 0, '2025-02-14 15:30:06', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (29, 'Bolpoin Standard Merah', 2, 4, 1, 0, '2025-02-14 15:30:08', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (30, 'Correction Tape Joyko', 2, 4, 1, 0, '2025-02-14 15:30:10', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (31, 'Correction Pen Pilot', 2, 4, 1, 0, '2025-02-14 15:30:12', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (32, 'Sticky Notes Kuning', 2, 3, 1, 0, '2025-02-14 15:30:14', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (33, 'Sticky Notes Warna', 2, 3, 1, 0, '2025-02-14 15:30:16', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (34, 'Highlighter Stabilo', 2, 4, 1, 0, '2025-02-14 15:30:18', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (35, 'Tipe-X Cair', 2, 4, 1, 0, '2025-02-14 15:30:20', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (36, 'Gunting Kertas', 2, 4, 1, 0, '2025-02-14 15:30:22', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (37, 'Lem Stick UHU', 2, 4, 1, 0, '2025-02-14 15:30:24', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (38, 'Lem Cair Fox', 2, 4, 1, 0, '2025-02-14 15:30:26', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (39, 'Klip Kertas Besar', 2, 4, 1, 0, '2025-02-14 15:30:28', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (40, 'Klip Kertas Kecil', 2, 4, 1, 0, '2025-02-14 15:30:30', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (41, 'Lakban Coklat Besar', 2, 1, 1, 0, '2025-02-14 15:30:32', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (42, 'Lakban Bening Besar', 2, 1, 1, 0, '2025-02-14 15:30:34', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (43, 'Lakban Coklat Kecil', 2, 1, 1, 0, '2025-02-14 15:30:36', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (44, 'Lakban Bening Kecil', 2, 1, 1, 0, '2025-02-14 15:30:38', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (45, 'Spidol Whiteboard Hitam', 2, 4, 1, 0, '2025-02-14 15:30:40', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (46, 'Spidol Whiteboard Merah', 2, 4, 1, 0, '2025-02-14 15:30:42', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (47, 'Spidol Whiteboard Biru', 2, 4, 1, 0, '2025-02-14 15:30:44', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (48, 'Spidol Permanent Black', 2, 4, 1, 0, '2025-02-14 15:30:46', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (49, 'Spidol Permanent Blue', 2, 4, 1, 0, '2025-02-14 15:30:48', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (50, 'Spidol Permanent Red', 2, 4, 1, 0, '2025-02-14 15:30:50', '2025-02-14 15:31:20', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (51, 'Le Minerale', 1, 2, 1, 1, '2025-09-29 21:16:26', '2025-10-17 08:36:35', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (52, 'Le Minerale', 1, 2, 1, 1, '2025-09-29 21:23:33', '2025-09-29 21:23:43', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (53, 'Cleo', 1, 2, 1, 1, '2025-09-29 21:32:36', '2025-10-17 08:36:46', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (57, 'Barang Test Selenium', 1, 1, 1, 0, '2025-12-01 00:59:21', '2025-12-01 00:59:21', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (58, 'Barang Test Selenium', 1, 1, 1, 0, '2025-12-01 21:04:29', '2025-12-01 21:04:29', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (59, 'Barang Test Selenium', 1, 1, 1, 0, '2025-12-02 11:09:07', '2025-12-02 11:09:07', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (60, 'Barang Test Selenium', 1, 1, 1, 0, '2025-12-02 11:24:03', '2025-12-02 11:24:03', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (61, 'Barang Test Selenium', 1, 1, 1, 0, '2025-12-02 11:28:26', '2025-12-02 11:28:26', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (62, 'Barang Test Selenium', 1, 1, 1, 0, '2025-12-02 11:32:53', '2025-12-02 11:32:53', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (63, 'Barang Test Selenium', 1, 1, 1, 0, '2025-12-02 11:36:41', '2025-12-02 11:36:41', 'admin', 0.00);
INSERT INTO `gl_data_barang` VALUES (64, 'Barang Test Selenium', 1, 1, 1, 0, '2025-12-02 11:39:56', '2025-12-02 11:39:56', 'admin', 0.00);

-- ----------------------------
-- Table structure for gl_data_supplier
-- ----------------------------
DROP TABLE IF EXISTS `gl_data_supplier`;
CREATE TABLE `gl_data_supplier`  (
  `id` int NOT NULL AUTO_INCREMENT,
>>>>>>> e2e0e69 (Simpan perubahan lokal sebelum pull)
  `nama_supplier` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `status` int NOT NULL,
  `hapus` int NOT NULL,
  `tgl_insert` datetime NOT NULL,
<<<<<<< HEAD
  `tgl_update` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COMMENT='Tabel Master Supplier' ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `gl_data_supplier`
--

INSERT INTO `gl_data_supplier` (`id`, `nama_supplier`, `status`, `hapus`, `tgl_insert`, `tgl_update`, `user_update`) VALUES
(1, 'Aqua', 1, 0, '2025-02-17 16:54:01', '2025-02-17 11:57:55', 'admin'),
(2, 'Club', 1, 1, '2025-02-17 19:00:46', '2025-02-17 12:00:51', 'admin'),
(3, 'Qmas', 1, 0, '2025-02-17 19:01:00', '2025-02-20 05:10:47', 'admin');

-- --------------------------------------------------------

--
-- Struktur dari tabel `gl_jenis_barang`
--

CREATE TABLE `gl_jenis_barang` (
  `id` int NOT NULL,
=======
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 4 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci COMMENT = 'Tabel Master Supplier' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gl_data_supplier
-- ----------------------------
INSERT INTO `gl_data_supplier` VALUES (1, 'Aqua', 1, 0, '2025-02-17 16:54:01', '2025-02-17 18:57:55', 'admin');
INSERT INTO `gl_data_supplier` VALUES (2, 'Club', 1, 1, '2025-02-17 19:00:46', '2025-02-17 19:00:51', 'admin');
INSERT INTO `gl_data_supplier` VALUES (3, 'Qmas', 1, 0, '2025-02-17 19:01:00', '2025-02-20 12:10:47', 'admin');

-- ----------------------------
-- Table structure for gl_jenis_barang
-- ----------------------------
DROP TABLE IF EXISTS `gl_jenis_barang`;
CREATE TABLE `gl_jenis_barang`  (
  `id` int NOT NULL AUTO_INCREMENT,
>>>>>>> e2e0e69 (Simpan perubahan lokal sebelum pull)
  `nama_jenis` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `status` int NOT NULL,
  `hapus` int NOT NULL,
  `tgl_insert` datetime NOT NULL,
<<<<<<< HEAD
  `tgl_update` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COMMENT='Tabel Master Satuan Jenis Logistik' ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `gl_jenis_barang`
--

INSERT INTO `gl_jenis_barang` (`id`, `nama_jenis`, `status`, `hapus`, `tgl_insert`, `tgl_update`, `user_update`) VALUES
(1, 'Air Mineral', 1, 0, '2025-02-14 15:18:41', '0000-00-00 00:00:00', 'admin'),
(2, 'Alat Tulis Kantor', 1, 0, '2025-02-14 15:18:41', '0000-00-00 00:00:00', 'admin');

-- --------------------------------------------------------

--
-- Struktur dari tabel `gl_order`
--

CREATE TABLE `gl_order` (
  `id` int NOT NULL,
=======
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci COMMENT = 'Tabel Master Satuan Jenis Logistik' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gl_jenis_barang
-- ----------------------------
INSERT INTO `gl_jenis_barang` VALUES (1, 'Air Mineral', 1, 0, '2025-02-14 15:18:41', '2025-02-14 15:18:41', 'admin');
INSERT INTO `gl_jenis_barang` VALUES (2, 'Alat Tulis Kantor', 1, 0, '2025-02-14 15:18:41', '2025-02-14 15:18:41', 'admin');

-- ----------------------------
-- Table structure for gl_laporan
-- ----------------------------
DROP TABLE IF EXISTS `gl_laporan`;
CREATE TABLE `gl_laporan`  (
  `id_laporan` int NOT NULL AUTO_INCREMENT,
  `id_referensi` int NULL DEFAULT NULL,
  `no_referensi` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tgl_transaksi` datetime NOT NULL,
  `jenis_transaksi` enum('MASUK','KELUAR') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_barang` int NULL DEFAULT NULL,
  `nama_barang` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `jenis_barang` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `sumber` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tujuan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `jumlah` decimal(10, 2) NOT NULL,
  `satuan` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `harga` decimal(15, 2) NULL DEFAULT NULL,
  `total_nilai` decimal(15, 2) NULL DEFAULT NULL,
  `tahun_transaksi` smallint NULL DEFAULT NULL,
  `bulan_transaksi` tinyint NULL DEFAULT NULL,
  PRIMARY KEY (`id_laporan`) USING BTREE,
  INDEX `idx_tgl_transaksi`(`tgl_transaksi` ASC) USING BTREE,
  INDEX `idx_jenis_transaksi`(`jenis_transaksi` ASC) USING BTREE,
  INDEX `idx_id_barang`(`id_barang` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gl_laporan
-- ----------------------------
INSERT INTO `gl_laporan` VALUES (1, 14, 'INV-15375', '2025-05-10 00:00:00', 'MASUK', 4, 'Aqua Gelas', NULL, 'Aqua', 'Gudang Utama', 10.00, NULL, 5000.00, 50000.00, 2025, 5);
INSERT INTO `gl_laporan` VALUES (2, 4, 'REQ-13457455', '2025-07-21 13:57:00', 'KELUAR', 3, 'Aqua Galon Refill', NULL, 'Gudang Utama', 'IT', 10.00, NULL, 0.00, 0.00, 2025, 7);
INSERT INTO `gl_laporan` VALUES (3, 3, 'REQ-134554', '2025-07-21 13:53:00', 'KELUAR', 1, 'Aqua 1,500ml', NULL, 'Gudang Utama', 'RM', 1.00, NULL, 0.00, 0.00, 2025, 7);

-- ----------------------------
-- Table structure for gl_order
-- ----------------------------
DROP TABLE IF EXISTS `gl_order`;
CREATE TABLE `gl_order`  (
  `id` int NOT NULL AUTO_INCREMENT,
>>>>>>> e2e0e69 (Simpan perubahan lokal sebelum pull)
  `tgl_order` date NOT NULL,
  `id_gl_supplier` int NOT NULL,
  `tgl_datang` date NOT NULL,
  `no_faktur` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `status` int NOT NULL,
<<<<<<< HEAD
  `keterangan` varchar(1000) NOT NULL DEFAULT 'none',
  `simpan` int NOT NULL DEFAULT '0',
  `hapus` int NOT NULL,
  `tgl_insert` datetime NOT NULL,
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COMMENT='Tabel Master Supplier' ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `gl_order`
--

INSERT INTO `gl_order` (`id`, `tgl_order`, `id_gl_supplier`, `tgl_datang`, `no_faktur`, `status`, `keterangan`, `simpan`, `hapus`, `tgl_insert`, `tgl_update`, `user_update`) VALUES
(14, '2025-05-09', 1, '2025-05-10', 'INV-15375', 1, '-', 0, 0, '2025-05-09 17:22:54', '2025-05-14 10:21:55', 'admin'),
(12, '2025-05-09', 1, '2025-05-10', 'INV-091273', 1, 'Order dibatalkan', 0, 1, '2025-05-09 17:02:32', '2025-05-09 10:15:57', 'admin'),
(11, '2025-05-09', 1, '2025-05-09', 'INV-123456', 1, 'salah', 0, 1, '2025-05-09 17:01:15', '2025-05-09 10:01:57', 'admin');

-- --------------------------------------------------------

--
-- Struktur dari tabel `gl_order_barang`
--

CREATE TABLE `gl_order_barang` (
  `id` int NOT NULL,
  `id_gl_order` int NOT NULL,
  `id_gl_data_barang` int NOT NULL,
  `jml_barang` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `harga_beli` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `total_beli` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `hapus` int NOT NULL,
  `tgl_insert` datetime NOT NULL,
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COMMENT='Tabel Data Order' ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `gl_order_barang`
--

INSERT INTO `gl_order_barang` (`id`, `id_gl_order`, `id_gl_data_barang`, `jml_barang`, `harga_beli`, `total_beli`, `hapus`, `tgl_insert`, `tgl_update`, `user_update`) VALUES
(22, 14, 4, '10', '5000', '50000', 0, '2025-05-09 20:33:59', '2025-05-09 13:33:59', 'admin'),
(21, 14, 4, '15', '5000', '75000', 1, '2025-05-09 17:23:54', '2025-05-09 13:30:20', 'admin'),
(20, 13, 3, '10', '15000', '150000', 1, '2025-05-09 17:20:25', '2025-05-09 10:20:58', 'admin'),
(19, 12, 2, '30', '15000', '450000', 1, '2025-05-09 17:02:47', '2025-05-09 10:15:57', 'admin'),
(18, 11, 1, '10', '5000', '50000', 1, '2025-05-09 17:01:28', '2025-05-09 10:01:57', 'admin'),
(17, 10, 1, '15', '5000', '75000', 1, '2025-05-08 16:33:52', '2025-05-08 10:00:27', 'admin');

-- --------------------------------------------------------

--
-- Struktur dari tabel `gl_satuan_barang`
--

CREATE TABLE `gl_satuan_barang` (
  `id` int NOT NULL,
=======
  `keterangan` varchar(1000) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT 'none',
  `simpan` int NOT NULL DEFAULT 0,
  `hapus` int NOT NULL,
  `tgl_insert` datetime NOT NULL,
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 15 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci COMMENT = 'Tabel Master Supplier' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gl_order
-- ----------------------------
INSERT INTO `gl_order` VALUES (14, '2025-05-09', 1, '2025-05-10', 'INV-15375', 1, '-', 1, 0, '2025-05-09 17:22:54', '2025-09-30 17:40:48', 'admin');
INSERT INTO `gl_order` VALUES (12, '2025-05-09', 1, '2025-05-10', 'INV-091273', 1, '', 0, 0, '2025-05-09 17:02:32', '2025-09-30 17:54:28', 'admin');
INSERT INTO `gl_order` VALUES (11, '2025-05-09', 1, '2025-05-09', 'INV-123456', 1, 'salah', 0, 0, '2025-05-09 17:01:15', '2025-09-09 19:25:30', 'admin');

-- ----------------------------
-- Table structure for gl_order_barang
-- ----------------------------
DROP TABLE IF EXISTS `gl_order_barang`;
CREATE TABLE `gl_order_barang`  (
  `id` int NOT NULL,
  `id_gl_order` int NOT NULL,
  `id_gl_data_barang` int NOT NULL,
  `jml_barang` decimal(10, 2) NULL DEFAULT NULL,
  `harga_beli` decimal(15, 2) NULL DEFAULT NULL,
  `total_beli` decimal(15, 2) NULL DEFAULT NULL,
  `hapus` int NOT NULL,
  `tgl_insert` datetime NOT NULL,
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci COMMENT = 'Tabel Data Order' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gl_order_barang
-- ----------------------------
INSERT INTO `gl_order_barang` VALUES (22, 14, 4, 10.00, 5000.00, 50000.00, 0, '2025-05-09 20:33:59', '2025-05-09 20:33:59', 'admin');
INSERT INTO `gl_order_barang` VALUES (21, 14, 4, 15.00, 5000.00, 75000.00, 1, '2025-05-09 17:23:54', '2025-05-09 20:30:20', 'admin');
INSERT INTO `gl_order_barang` VALUES (20, 13, 3, 10.00, 15000.00, 150000.00, 1, '2025-05-09 17:20:25', '2025-05-09 17:20:58', 'admin');
INSERT INTO `gl_order_barang` VALUES (19, 12, 2, 30.00, 15000.00, 450000.00, 0, '2025-05-09 17:02:47', '2025-09-30 17:54:15', 'admin');
INSERT INTO `gl_order_barang` VALUES (18, 11, 1, 10.00, 5000.00, 50000.00, 1, '2025-05-09 17:01:28', '2025-05-09 17:01:57', 'admin');
INSERT INTO `gl_order_barang` VALUES (17, 10, 1, 15.00, 5000.00, 75000.00, 1, '2025-05-08 16:33:52', '2025-05-08 17:00:27', 'admin');

-- ----------------------------
-- Table structure for gl_satuan_barang
-- ----------------------------
DROP TABLE IF EXISTS `gl_satuan_barang`;
CREATE TABLE `gl_satuan_barang`  (
  `id` int NOT NULL AUTO_INCREMENT,
>>>>>>> e2e0e69 (Simpan perubahan lokal sebelum pull)
  `nama_satuan` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `status` int NOT NULL,
  `hapus` int NOT NULL,
  `tgl_insert` datetime NOT NULL,
<<<<<<< HEAD
  `tgl_update` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COMMENT='Tabel Master Satuan Barang Logistik' ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `gl_satuan_barang`
--

INSERT INTO `gl_satuan_barang` (`id`, `nama_satuan`, `status`, `hapus`, `tgl_insert`, `tgl_update`, `user_update`) VALUES
(1, 'Karton', 1, 0, '2025-02-14 15:18:03', '2025-02-14 08:37:08', 'admin'),
(2, 'Gallon', 1, 0, '2025-02-14 15:18:03', '2025-02-14 08:37:14', 'admin'),
(3, 'Pack', 1, 0, '2025-02-14 15:18:03', '2025-02-14 08:37:48', 'admin'),
(4, 'Buah', 1, 0, '2025-02-14 15:18:03', '2025-02-14 08:37:59', 'admin');

-- --------------------------------------------------------

--
-- Struktur dari tabel `permintaan_barang`
--

CREATE TABLE `permintaan_barang` (
  `id` int NOT NULL,
  `id_barang` int NOT NULL,
  `jumlah` int NOT NULL,
  `unit` varchar(255) DEFAULT NULL,
  `tanggal_permintaan` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `stok_opname_barang`
--

CREATE TABLE `stok_opname_barang` (
  `id` int NOT NULL,
  `id_barang` int NOT NULL,
  `stok_aktual` int NOT NULL,
  `tanggal` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `created_at`) VALUES
(1, 'admin', '$2y$12$KvcRscfpsauMJuMXKr0NGuVhrEuX5AAso1wNF2jVdEgOlS/UbX.l6', '2025-01-20 04:09:35');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `barang_masuk`
--
ALTER TABLE `barang_masuk`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_order` (`id_order`);

--
-- Indeks untuk tabel `daftar_hitam_barang`
--
ALTER TABLE `daftar_hitam_barang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_barang` (`id_barang`);

--
-- Indeks untuk tabel `data_barang`
--
ALTER TABLE `data_barang`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `db_menu`
--
ALTER TABLE `db_menu`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indeks untuk tabel `db_setting`
--
ALTER TABLE `db_setting`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indeks untuk tabel `db_user`
--
ALTER TABLE `db_user`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indeks untuk tabel `db_user_akses`
--
ALTER TABLE `db_user_akses`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indeks untuk tabel `db_user_level`
--
ALTER TABLE `db_user_level`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indeks untuk tabel `distribusi_barang`
--
ALTER TABLE `distribusi_barang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_permintaan` (`id_permintaan`);

--
-- Indeks untuk tabel `gl_barang_keluar`
--
ALTER TABLE `gl_barang_keluar`
  ADD PRIMARY KEY (`id_barang_keluar`),
  ADD KEY `no_transaksi` (`no_transaksi`),
  ADD KEY `tanggal_transaksi` (`tanggal_transaksi`);

--
-- Indeks untuk tabel `gl_barang_keluar_detail`
--
ALTER TABLE `gl_barang_keluar_detail`
  ADD PRIMARY KEY (`id_detail_barang_keluar`),
  ADD KEY `id_barang_keluar` (`id_barang_keluar`),
  ADD KEY `id_barang` (`id_barang`);

--
-- Indeks untuk tabel `gl_data_barang`
--
ALTER TABLE `gl_data_barang`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indeks untuk tabel `gl_data_supplier`
--
ALTER TABLE `gl_data_supplier`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indeks untuk tabel `gl_jenis_barang`
--
ALTER TABLE `gl_jenis_barang`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indeks untuk tabel `gl_order`
--
ALTER TABLE `gl_order`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indeks untuk tabel `gl_order_barang`
--
ALTER TABLE `gl_order_barang`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indeks untuk tabel `gl_satuan_barang`
--
ALTER TABLE `gl_satuan_barang`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indeks untuk tabel `permintaan_barang`
--
ALTER TABLE `permintaan_barang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_barang` (`id_barang`);

--
-- Indeks untuk tabel `stok_opname_barang`
--
ALTER TABLE `stok_opname_barang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_barang` (`id_barang`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `barang_masuk`
--
ALTER TABLE `barang_masuk`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `daftar_hitam_barang`
--
ALTER TABLE `daftar_hitam_barang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `data_barang`
--
ALTER TABLE `data_barang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT untuk tabel `db_menu`
--
ALTER TABLE `db_menu`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=171;

--
-- AUTO_INCREMENT untuk tabel `db_setting`
--
ALTER TABLE `db_setting`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT untuk tabel `db_user`
--
ALTER TABLE `db_user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=960;

--
-- AUTO_INCREMENT untuk tabel `db_user_akses`
--
ALTER TABLE `db_user_akses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1554;

--
-- AUTO_INCREMENT untuk tabel `db_user_level`
--
ALTER TABLE `db_user_level`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT untuk tabel `distribusi_barang`
--
ALTER TABLE `distribusi_barang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `gl_barang_keluar`
--
ALTER TABLE `gl_barang_keluar`
  MODIFY `id_barang_keluar` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `gl_barang_keluar_detail`
--
ALTER TABLE `gl_barang_keluar_detail`
  MODIFY `id_detail_barang_keluar` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `gl_data_barang`
--
ALTER TABLE `gl_data_barang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7335;

--
-- AUTO_INCREMENT untuk tabel `gl_data_supplier`
--
ALTER TABLE `gl_data_supplier`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `gl_jenis_barang`
--
ALTER TABLE `gl_jenis_barang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `gl_order`
--
ALTER TABLE `gl_order`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `gl_order_barang`
--
ALTER TABLE `gl_order_barang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT untuk tabel `gl_satuan_barang`
--
ALTER TABLE `gl_satuan_barang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT untuk tabel `permintaan_barang`
--
ALTER TABLE `permintaan_barang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `stok_opname_barang`
--
ALTER TABLE `stok_opname_barang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `daftar_hitam_barang`
--
ALTER TABLE `daftar_hitam_barang`
  ADD CONSTRAINT `daftar_hitam_barang_ibfk_1` FOREIGN KEY (`id_barang`) REFERENCES `data_barang` (`id`);

--
-- Ketidakleluasaan untuk tabel `distribusi_barang`
--
ALTER TABLE `distribusi_barang`
  ADD CONSTRAINT `distribusi_barang_ibfk_1` FOREIGN KEY (`id_permintaan`) REFERENCES `permintaan_barang` (`id`);

--
-- Ketidakleluasaan untuk tabel `gl_barang_keluar_detail`
--
ALTER TABLE `gl_barang_keluar_detail`
  ADD CONSTRAINT `gl_barang_keluar_detail_ibfk_1` FOREIGN KEY (`id_barang_keluar`) REFERENCES `gl_barang_keluar` (`id_barang_keluar`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `permintaan_barang`
--
ALTER TABLE `permintaan_barang`
  ADD CONSTRAINT `permintaan_barang_ibfk_1` FOREIGN KEY (`id_barang`) REFERENCES `data_barang` (`id`);

--
-- Ketidakleluasaan untuk tabel `stok_opname_barang`
--
ALTER TABLE `stok_opname_barang`
  ADD CONSTRAINT `stok_opname_barang_ibfk_1` FOREIGN KEY (`id_barang`) REFERENCES `data_barang` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
=======
  `tgl_update` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_update` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 6 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci COMMENT = 'Tabel Master Satuan Barang Logistik' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gl_satuan_barang
-- ----------------------------
INSERT INTO `gl_satuan_barang` VALUES (1, 'Karton', 1, 0, '2025-02-14 15:18:03', '2025-02-14 15:37:08', 'admin');
INSERT INTO `gl_satuan_barang` VALUES (2, 'Gallon', 1, 0, '2025-02-14 15:18:03', '2025-02-14 15:37:14', 'admin');
INSERT INTO `gl_satuan_barang` VALUES (3, 'Pack', 1, 0, '2025-02-14 15:18:03', '2025-02-14 15:37:48', 'admin');
INSERT INTO `gl_satuan_barang` VALUES (4, 'Buah', 1, 0, '2025-02-14 15:18:03', '2025-02-14 15:37:59', 'admin');
INSERT INTO `gl_satuan_barang` VALUES (5, 'Rim', 1, 0, '2025-10-27 21:41:40', '2025-10-27 21:41:40', 'admin');

-- ----------------------------
-- Procedure structure for sp_refresh_laporan_mutasi_stok
-- ----------------------------
DROP PROCEDURE IF EXISTS `sp_refresh_laporan_mutasi_stok`;
delimiter ;;
CREATE PROCEDURE `sp_refresh_laporan_mutasi_stok`()
BEGIN
    -- Kosongkan tabel laporan
    TRUNCATE TABLE gl_laporan;

    -- Isi ulang dengan data gabungan (versi lebih robust)
    INSERT INTO gl_laporan (
        id_referensi, no_referensi, tgl_transaksi, jenis_transaksi,
        id_barang, nama_barang,
        sumber, tujuan,
        jumlah, harga, total_nilai,
        tahun_transaksi, bulan_transaksi
    )
    SELECT
        o.id, o.no_faktur, o.tgl_datang, 'MASUK', b.id, b.nama_barang,
        s.nama_supplier, 'Gudang Utama', CAST(ob.jml_barang AS DECIMAL(10, 2)),
        CAST(ob.harga_beli AS DECIMAL(15, 2)), CAST(ob.total_beli AS DECIMAL(15, 2)),
        YEAR(o.tgl_datang), MONTH(o.tgl_datang)
    FROM gl_order_barang AS ob 
    JOIN gl_order AS o ON ob.id_gl_order = o.id
    LEFT JOIN gl_data_barang AS b ON ob.id_gl_data_barang = b.id -- LEFT JOIN untuk keamanan
    LEFT JOIN gl_data_supplier AS s ON o.id_gl_supplier = s.id -- LEFT JOIN untuk keamanan
    WHERE o.hapus = 0 AND ob.hapus = 0 AND o.simpan = 1

    UNION ALL

    SELECT
        bk.id_barang_keluar, bk.no_transaksi, bk.tanggal_transaksi, 'KELUAR', b.id, b.nama_barang,
        'Gudang Utama', bk.nama_unit, bkd.jumlah_keluar, 0, 0,
        YEAR(bk.tanggal_transaksi), MONTH(bk.tanggal_transaksi)
    FROM gl_barang_keluar_detail AS bkd 
    JOIN gl_barang_keluar AS bk ON bkd.id_barang_keluar = bk.id_barang_keluar
    LEFT JOIN gl_data_barang AS b ON bkd.id_barang = b.id -- LEFT JOIN untuk keamanan
    WHERE bk.hapus = 0 AND bkd.hapus = 0 AND bk.simpan = 1;

END
;;
delimiter ;

SET FOREIGN_KEY_CHECKS = 1;
>>>>>>> e2e0e69 (Simpan perubahan lokal sebelum pull)
