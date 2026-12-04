-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 02:51 PM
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
-- Database: `rengginang_putra_jaya`
--

-- --------------------------------------------------------

--
-- Table structure for table `akun_pemilik`
--

CREATE TABLE `akun_pemilik` (
  `id_pemilik` int(10) UNSIGNED NOT NULL,
  `nama_pengguna` varchar(50) NOT NULL,
  `kata_sandi_hash` varchar(255) NOT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `akun_pemilik`
--

INSERT INTO `akun_pemilik` (`id_pemilik`, `nama_pengguna`, `kata_sandi_hash`, `dibuat_pada`) VALUES
(1, 'owner1', '$2a$10$z/u8asFkNMG0pKZ3ESIkW.kj0SRsuyW54shXHWo.mcZp8PNBCiZjC', '2026-11-14 05:39:21');

-- --------------------------------------------------------

--
-- Table structure for table `alamat_pengiriman_pesanan`
--

CREATE TABLE `alamat_pengiriman_pesanan` (
  `id_alamat` bigint(20) UNSIGNED NOT NULL,
  `id_pesanan` varchar(64) DEFAULT NULL,
  `nama_penerima` varchar(150) NOT NULL,
  `nomor_whatsapp` varchar(25) NOT NULL,
  `metode_penerimaan` varchar(20) NOT NULL DEFAULT 'kurir',
  `provinsi` varchar(100) NOT NULL DEFAULT '',
  `kota_kabupaten` varchar(100) NOT NULL DEFAULT '',
  `kecamatan` varchar(100) NOT NULL DEFAULT '',
  `kode_pos` varchar(10) NOT NULL DEFAULT '',
  `alamat_lengkap` text NOT NULL,
  `catatan_alamat` text DEFAULT NULL,
  `kurir_ready` tinyint(1) NOT NULL DEFAULT 1,
  `waktu_dibuat` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `alamat_pengiriman_pesanan`
--

INSERT INTO `alamat_pengiriman_pesanan` (`id_alamat`, `id_pesanan`, `nama_penerima`, `nomor_whatsapp`, `metode_penerimaan`, `provinsi`, `kota_kabupaten`, `kecamatan`, `kode_pos`, `alamat_lengkap`, `catatan_alamat`, `kurir_ready`, `waktu_dibuat`) VALUES
(1, NULL, 'Contoh Pelanggan', '081234567890', 'kurir', 'Jawa Timur', 'Kabupaten Sidoarjo', 'Kecamatan Gedangan', '68131', 'Jl. sumenep', NULL, 1, '2026-12-02 18:11:23');

-- --------------------------------------------------------

--
-- Table structure for table `batas_minimum_stok`
--

CREATE TABLE `batas_minimum_stok` (
  `id_varian` bigint(20) UNSIGNED NOT NULL,
  `batas_minimum` int(10) UNSIGNED NOT NULL DEFAULT 15,
  `catatan` varchar(255) DEFAULT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT current_timestamp(),
  `diperbarui_pada` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Dumping data for table `batas_minimum_stok`
--

INSERT INTO `batas_minimum_stok` (`id_varian`, `batas_minimum`, `catatan`, `dibuat_pada`, `diperbarui_pada`) VALUES
(1, 15, NULL, '2026-12-01 07:01:58', '2026-12-01 07:01:58'),
(2, 15, NULL, '2026-12-01 07:01:58', '2026-12-01 07:01:58');

-- --------------------------------------------------------

--
-- Table structure for table `detail_transaksi`
--

CREATE TABLE `detail_transaksi` (
  `id_detail` bigint(20) UNSIGNED NOT NULL,
  `id_transaksi` bigint(20) UNSIGNED NOT NULL,
  `id_varian` bigint(20) UNSIGNED NOT NULL,
  `nama_varian_snapshot` varchar(100) NOT NULL,
  `harga_jual_snapshot` decimal(12,2) NOT NULL,
  `jumlah` int(10) UNSIGNED NOT NULL,
  `subtotal` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_transaksi`
--

INSERT INTO `detail_transaksi` (`id_detail`, `id_transaksi`, `id_varian`, `nama_varian_snapshot`, `harga_jual_snapshot`, `jumlah`, `subtotal`) VALUES
(1, 1, 1, 'Udang', 30000.00, 2, 60000.00),
(2, 2, 1, 'Udang', 35000.00, 2, 70000.00);

-- --------------------------------------------------------

--
-- Table structure for table `idempotensi_webhook_pembayaran`
--

CREATE TABLE `idempotensi_webhook_pembayaran` (
  `id` bigint(20) NOT NULL,
  `idempotency_key` varchar(150) NOT NULL,
  `nomor_pesanan` varchar(64) NOT NULL,
  `transaction_id` varchar(100) NOT NULL,
  `status_transaksi` varchar(50) NOT NULL,
  `sudah_diproses` tinyint(1) NOT NULL DEFAULT 0,
  `jumlah_percobaan` int(11) NOT NULL DEFAULT 1,
  `pertama_kali_diterima` datetime DEFAULT current_timestamp(),
  `terakhir_diterima` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `log_kegagalan_api_kurir`
--

CREATE TABLE `log_kegagalan_api_kurir` (
  `id` int(11) NOT NULL,
  `tipe_error` varchar(100) NOT NULL,
  `wilayah_tujuan` varchar(255) NOT NULL,
  `pesan_error` varchar(255) NOT NULL,
  `detail` text NOT NULL,
  `dibuat_pada` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `log_kegagalan_api_kurir`
--

INSERT INTO `log_kegagalan_api_kurir` (`id`, `tipe_error`, `wilayah_tujuan`, `pesan_error`, `detail`, `dibuat_pada`) VALUES
(1, 'API_DOWN', 'Jember, Jawa Timur', 'Tarif pengiriman tidak tersedia', 'API gagal atau layanan tidak melayani wilayah tujuan.', '2026-11-21 18:49:47');

-- --------------------------------------------------------

--
-- Table structure for table `log_pemutusan_reservasi_stok`
--

CREATE TABLE `log_pemutusan_reservasi_stok` (
  `id` bigint(20) NOT NULL,
  `nomor_pesanan` varchar(64) NOT NULL,
  `id_varian` bigint(20) NOT NULL DEFAULT 1,
  `nama_varian` varchar(100) NOT NULL,
  `jumlah_dilepas` int(11) NOT NULL,
  `status_sebelumnya` varchar(30) NOT NULL DEFAULT 'menahan_stok',
  `status_akhir` varchar(30) NOT NULL DEFAULT 'dilepas_otomatis',
  `alasan` varchar(255) NOT NULL,
  `dibuat_pada` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `log_pengembalian_stok_batal`
--

CREATE TABLE `log_pengembalian_stok_batal` (
  `id` bigint(20) NOT NULL,
  `nomor_pesanan` varchar(64) NOT NULL,
  `id_varian` bigint(20) NOT NULL,
  `nama_varian` varchar(100) NOT NULL,
  `jumlah_dikembalikan` int(11) NOT NULL,
  `alasan` varchar(255) NOT NULL,
  `dibuat_pada` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `log_pengembalian_stok_batal`
--

INSERT INTO `log_pengembalian_stok_batal` (`id`, `nomor_pesanan`, `id_varian`, `nama_varian`, `jumlah_dikembalikan`, `alasan`, `dibuat_pada`) VALUES
(1, 'PJ-DEMO-0001', 1, 'Rengginang Udang', 2, 'Pembatalan oleh Owner: Pelanggan minta batalkan order sebelum dikirim', '2026-11-26 20:23:04'),
(2, 'PJ-CANCEL-1795699879', 1, 'Rengginang Udang', 1, 'Pembatalan oleh Owner: Pelanggan minta batalkan order sebelum dikirim', '2026-11-26 20:31:21');

-- --------------------------------------------------------

--
-- Table structure for table `log_webhook_pembayaran`
--

CREATE TABLE `log_webhook_pembayaran` (
  `id` bigint(20) NOT NULL,
  `nomor_pesanan` varchar(64) NOT NULL,
  `transaction_id` varchar(100) NOT NULL,
  `status_transaksi` varchar(50) NOT NULL,
  `status_code` varchar(10) NOT NULL,
  `gross_amount` varchar(30) NOT NULL,
  `payment_type` varchar(50) DEFAULT NULL,
  `signature_key` varchar(150) DEFAULT NULL,
  `raw_payload` text NOT NULL,
  `status_respon_http` int(11) NOT NULL DEFAULT 200,
  `pesan_respon` varchar(255) DEFAULT NULL,
  `dibuat_pada` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `modal_varian`
--

CREATE TABLE `modal_varian` (
  `id_modal` bigint(20) UNSIGNED NOT NULL,
  `id_varian` bigint(20) UNSIGNED NOT NULL,
  `harga_modal` decimal(12,2) NOT NULL,
  `berlaku_mulai` date NOT NULL,
  `catatan` varchar(255) DEFAULT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifikasi_pesanan`
--

CREATE TABLE `notifikasi_pesanan` (
  `id` bigint(20) NOT NULL,
  `nomor_pesanan` varchar(64) NOT NULL,
  `nomor_invoice` varchar(64) DEFAULT NULL,
  `tipe_pemberitahuan` varchar(50) NOT NULL DEFAULT 'pesanan_masuk',
  `judul` varchar(100) NOT NULL,
  `pesan` text NOT NULL,
  `metode_penerimaan` varchar(50) NOT NULL DEFAULT 'Kirim Kurir',
  `total_transaksi` bigint(20) NOT NULL DEFAULT 0,
  `status_pesanan` varchar(30) NOT NULL DEFAULT 'baru',
  `sudah_dibaca` tinyint(1) NOT NULL DEFAULT 0,
  `waktu_dibaca` datetime DEFAULT NULL,
  `dibuat_pada` datetime DEFAULT current_timestamp(),
  `diperbarui_pada` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifikasi_pesanan`
--

INSERT INTO `notifikasi_pesanan` (`id`, `nomor_pesanan`, `nomor_invoice`, `tipe_pemberitahuan`, `judul`, `pesan`, `metode_penerimaan`, `total_transaksi`, `status_pesanan`, `sudah_dibaca`, `waktu_dibaca`, `dibuat_pada`, `diperbarui_pada`) VALUES
(1, 'PJ-DEMO-0001', 'INV-PJ-DEMO-0001', 'pesanan_masuk', 'Pesanan Baru: PJ-DEMO-0001', 'Pesanan baru masuk dengan metode Ambil Sendiri di Toko', 'Ambil Sendiri', 84000, 'baru', 0, NULL, '2026-11-24 13:42:51', '2026-11-24 20:57:51'),
(2, 'PJ-DEMO-0002', 'INV-PJ-DEMO-0002', 'pesanan_terbayar', 'Pesanan Baru: PJ-DEMO-0002', 'Pesanan baru terbayar via QRIS dengan metode Kirim Kurir', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 13:52:51', '2026-11-24 20:57:51'),
(3, 'PJ-DEMO-0001', 'INV-PJ-DEMO-0001', 'pesanan_masuk', 'Pesanan Baru: PJ-DEMO-0001', 'Pesanan baru masuk dari Pelanggan Rengginang dengan metode Kirim Kurir', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 21:00:27', '2026-11-24 21:00:27'),
(4, 'PJ-DEMO-0001', 'INV-PJ-DEMO-0001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-DEMO-0001', 'Pembayaran pesanan PJ-DEMO-0001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 21:00:27', '2026-11-24 21:00:27'),
(5, 'PJ-DEMO-0001', 'INV-PJ-DEMO-0001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-DEMO-0001', 'Pembayaran pesanan PJ-DEMO-0001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 21:00:27', '2026-11-24 21:00:27'),
(6, 'PJ-DEMO-0001', 'INV-PJ-DEMO-0001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-DEMO-0001', 'Pembayaran pesanan PJ-DEMO-0001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 21:00:27', '2026-11-24 21:00:27'),
(7, 'PJ-20261124-6904', 'INV-20261124-4564', 'pesanan_masuk', 'Pesanan Baru: PJ-20261124-6904', 'Pesanan baru masuk dari Ahmad Santoso dengan metode Ambil Sendiri', 'Ambil Sendiri', 84000, 'baru', 0, NULL, '2026-11-24 21:01:20', '2026-11-24 21:01:20'),
(8, 'PJ-20261124-6904', 'INV-20261124-4564', 'pesanan_masuk', 'Pesanan Baru: PJ-20261124-6904', 'Pesanan baru masuk dari Ahmad Santoso dengan metode Ambil Sendiri', 'Ambil Sendiri', 84000, 'baru', 0, NULL, '2026-11-24 21:01:20', '2026-11-24 21:01:20'),
(9, 'PJ-TEST-QA', 'INV-PJ-TEST-QA', 'pesanan_masuk', 'Pesanan Baru: PJ-TEST-QA', 'Pesanan baru masuk dari Pelanggan Rengginang dengan metode Kirim Kurir', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 22:50:39', '2026-11-24 22:50:39'),
(10, 'PJ-TEST-QA', 'INV-PJ-TEST-QA', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-TEST-QA', 'Pembayaran pesanan PJ-TEST-QA via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 22:50:39', '2026-11-24 22:50:39'),
(11, 'PJ-TEST-QA', 'INV-PJ-TEST-QA', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-TEST-QA', 'Pembayaran pesanan PJ-TEST-QA telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 22:50:39', '2026-11-24 22:50:39'),
(12, 'PJ-QA03-0001', 'INV-PJ-QA03-0001', 'pesanan_masuk', 'Pesanan Baru: PJ-QA03-0001', 'Pesanan baru masuk dari Pelanggan Rengginang dengan metode Kirim Kurir', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 22:52:38', '2026-11-24 22:52:38'),
(13, 'PJ-QA03-0001', 'INV-PJ-QA03-0001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-QA03-0001', 'Pembayaran pesanan PJ-QA03-0001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 22:52:38', '2026-11-24 22:52:38'),
(14, 'PJ-QA03-0001', 'INV-PJ-QA03-0001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-QA03-0001', 'Pembayaran pesanan PJ-QA03-0001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 22:52:38', '2026-11-24 22:52:38'),
(15, 'PJ-QA03-0001', 'INV-PJ-QA03-0001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-QA03-0001', 'Pembayaran pesanan PJ-QA03-0001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 22:52:40', '2026-11-24 22:52:40'),
(16, 'PJ-QA03-0001', 'INV-PJ-QA03-0001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-QA03-0001', 'Pembayaran pesanan PJ-QA03-0001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 22:52:42', '2026-11-24 22:52:42'),
(17, 'PJ-QA03-EXPIRE', 'INV-PJ-QA03-EXPIRE', 'pesanan_masuk', 'Pesanan Baru: PJ-QA03-EXPIRE', 'Pesanan baru masuk dari Pelanggan Rengginang dengan metode Kirim Kurir', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 22:52:44', '2026-11-24 22:52:44'),
(18, 'PJ-QA03-DENY', 'INV-PJ-QA03-DENY', 'pesanan_masuk', 'Pesanan Baru: PJ-QA03-DENY', 'Pesanan baru masuk dari Pelanggan Rengginang dengan metode Kirim Kurir', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 22:52:46', '2026-11-24 22:52:46'),
(19, 'PJ-QA03-0001', 'INV-PJ-QA03-0001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-QA03-0001', 'Pembayaran pesanan PJ-QA03-0001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 23:00:36', '2026-11-24 23:00:36'),
(20, 'PJ-QA03-0001', 'INV-PJ-QA03-0001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-QA03-0001', 'Pembayaran pesanan PJ-QA03-0001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 23:00:36', '2026-11-24 23:00:36'),
(21, 'PJ-QA03-0001', 'INV-PJ-QA03-0001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-QA03-0001', 'Pembayaran pesanan PJ-QA03-0001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 23:00:39', '2026-11-24 23:00:39'),
(22, 'PJ-QA03-0001', 'INV-PJ-QA03-0001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-QA03-0001', 'Pembayaran pesanan PJ-QA03-0001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 23:00:41', '2026-11-24 23:00:41'),
(23, 'PJ-QA03-0001', 'INV-PJ-QA03-0001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-QA03-0001', 'Pembayaran pesanan PJ-QA03-0001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 23:23:50', '2026-11-24 23:23:50'),
(24, 'PJ-QA03-0001', 'INV-PJ-QA03-0001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-QA03-0001', 'Pembayaran pesanan PJ-QA03-0001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 23:23:50', '2026-11-24 23:23:50'),
(25, 'PJ-QA03-0001', 'INV-PJ-QA03-0001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-QA03-0001', 'Pembayaran pesanan PJ-QA03-0001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 23:23:52', '2026-11-24 23:23:52'),
(26, 'PJ-QA03-0001', 'INV-PJ-QA03-0001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-QA03-0001', 'Pembayaran pesanan PJ-QA03-0001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-11-24 23:23:54', '2026-11-24 23:23:54'),
(27, 'PJ-20261128-5752', 'INV-20261128-9661', 'pesanan_masuk', 'Pesanan Baru: PJ-20261128-5752', 'Pesanan baru masuk dari Rakha dengan metode Ambil Sendiri', 'Ambil Sendiri', 28000, 'baru', 0, NULL, '2026-11-28 19:56:40', '2026-11-28 19:56:40'),
(28, 'PJ-20261128-5752', 'INV-20261128-9661', 'pesanan_masuk', 'Pesanan Baru: PJ-20261128-5752', 'Pesanan baru masuk dari Rakha dengan metode Ambil Sendiri', 'Ambil Sendiri', 28000, 'baru', 0, NULL, '2026-11-28 19:56:40', '2026-11-28 19:56:40'),
(29, 'PJ-20261128-4373', 'INV-20261128-8043', 'pesanan_masuk', 'Pesanan Baru: PJ-20261128-4373', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Ambil Sendiri', 'Ambil Sendiri', 56000, 'baru', 0, NULL, '2026-11-28 20:13:16', '2026-11-28 20:13:16'),
(30, 'PJ-20261128-4373', 'INV-20261128-8043', 'pesanan_masuk', 'Pesanan Baru: PJ-20261128-4373', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Ambil Sendiri', 'Ambil Sendiri', 56000, 'baru', 0, NULL, '2026-11-28 20:13:16', '2026-11-28 20:13:16'),
(31, 'PJ-20261201-6172', 'INV-20261201-7851', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-6172', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 13:58:59', '2026-12-01 13:58:59'),
(32, 'PJ-20261201-6172', 'INV-20261201-7851', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-6172', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 13:58:59', '2026-12-01 13:58:59'),
(33, 'PJ-MYSQL-TEST-001', 'INV-PJ-MYSQL-TEST-001', 'pesanan_masuk', 'Pesanan Baru: PJ-MYSQL-TEST-001', 'Pesanan baru masuk dari Pelanggan Rengginang dengan metode Kirim Kurir', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 13:59:04', '2026-12-01 13:59:04'),
(34, 'PJ-MYSQL-TEST-001', 'INV-PJ-MYSQL-TEST-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-MYSQL-TEST-001', 'Pembayaran pesanan PJ-MYSQL-TEST-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 13:59:04', '2026-12-01 13:59:04'),
(35, 'PJ-MYSQL-TEST-001', 'INV-PJ-MYSQL-TEST-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-MYSQL-TEST-001', 'Pembayaran pesanan PJ-MYSQL-TEST-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 13:59:04', '2026-12-01 13:59:04'),
(36, 'PJ-20261201-3030', 'INV-20261201-9217', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-3030', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:06:49', '2026-12-01 14:06:49'),
(37, 'PJ-20261201-3030', 'INV-20261201-9217', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-3030', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:06:49', '2026-12-01 14:06:49'),
(38, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_masuk', 'Pesanan Baru: PJ-JMETER-FULL-001', 'Pesanan baru masuk dari Pelanggan Rengginang dengan metode Kirim Kurir', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:06:54', '2026-12-01 14:06:54'),
(39, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:06:54', '2026-12-01 14:06:54'),
(40, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:06:54', '2026-12-01 14:06:54'),
(41, 'PJ-20261201-6581', 'INV-20261201-4421', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-6581', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:10:56', '2026-12-01 14:10:56'),
(42, 'PJ-20261201-6581', 'INV-20261201-4421', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-6581', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:10:56', '2026-12-01 14:10:56'),
(43, 'PJ-20261201-5585', 'INV-20261201-9010', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-5585', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:10:56', '2026-12-01 14:10:56'),
(44, 'PJ-20261201-5585', 'INV-20261201-9010', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-5585', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:10:56', '2026-12-01 14:10:56'),
(45, 'PJ-20261201-8609', 'INV-20261201-1280', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-8609', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:10:57', '2026-12-01 14:10:57'),
(46, 'PJ-20261201-8609', 'INV-20261201-1280', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-8609', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:10:57', '2026-12-01 14:10:57'),
(47, 'PJ-20261201-9754', 'INV-20261201-7412', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-9754', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:10:57', '2026-12-01 14:10:57'),
(48, 'PJ-20261201-9754', 'INV-20261201-7412', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-9754', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:10:57', '2026-12-01 14:10:57'),
(49, 'PJ-20261201-8417', 'INV-20261201-9417', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-8417', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:10:57', '2026-12-01 14:10:57'),
(50, 'PJ-20261201-8417', 'INV-20261201-9417', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-8417', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:10:57', '2026-12-01 14:10:57'),
(51, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:10:58', '2026-12-01 14:10:58'),
(52, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:10:58', '2026-12-01 14:10:58'),
(53, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:10:58', '2026-12-01 14:10:58'),
(54, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:10:58', '2026-12-01 14:10:58'),
(55, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:10:58', '2026-12-01 14:10:58'),
(56, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:10:58', '2026-12-01 14:10:58'),
(57, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:10:58', '2026-12-01 14:10:58'),
(58, 'PJ-20261201-8805', 'INV-20261201-2238', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-8805', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:14:43', '2026-12-01 14:14:43'),
(59, 'PJ-20261201-8805', 'INV-20261201-2238', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-8805', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:14:43', '2026-12-01 14:14:43'),
(60, 'PJ-20261201-9169', 'INV-20261201-3872', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-9169', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:14:44', '2026-12-01 14:14:44'),
(61, 'PJ-20261201-9169', 'INV-20261201-3872', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-9169', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:14:44', '2026-12-01 14:14:44'),
(62, 'PJ-20261201-7111', 'INV-20261201-2479', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-7111', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:14:44', '2026-12-01 14:14:44'),
(63, 'PJ-20261201-7111', 'INV-20261201-2479', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-7111', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:14:44', '2026-12-01 14:14:44'),
(64, 'PJ-20261201-9502', 'INV-20261201-7427', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-9502', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:14:44', '2026-12-01 14:14:44'),
(65, 'PJ-20261201-9502', 'INV-20261201-7427', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-9502', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:14:44', '2026-12-01 14:14:44'),
(66, 'PJ-20261201-6330', 'INV-20261201-5882', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-6330', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:14:44', '2026-12-01 14:14:44'),
(67, 'PJ-20261201-6330', 'INV-20261201-5882', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-6330', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:14:44', '2026-12-01 14:14:44'),
(68, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:14:45', '2026-12-01 14:14:45'),
(69, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:14:45', '2026-12-01 14:14:45'),
(70, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:14:45', '2026-12-01 14:14:45'),
(71, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:14:45', '2026-12-01 14:14:45'),
(72, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:14:45', '2026-12-01 14:14:45'),
(73, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:14:45', '2026-12-01 14:14:45'),
(74, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:14:45', '2026-12-01 14:14:45'),
(75, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:14:45', '2026-12-01 14:14:45'),
(76, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:14:45', '2026-12-01 14:14:45'),
(77, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:14:45', '2026-12-01 14:14:45'),
(78, 'PJ-20261201-3765', 'INV-20261201-5809', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-3765', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:17:19', '2026-12-01 14:17:19'),
(79, 'PJ-20261201-3765', 'INV-20261201-5809', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-3765', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:17:19', '2026-12-01 14:17:19'),
(80, 'PJ-20261201-7307', 'INV-20261201-2550', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-7307', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:17:19', '2026-12-01 14:17:19'),
(81, 'PJ-20261201-7307', 'INV-20261201-2550', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-7307', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:17:19', '2026-12-01 14:17:19'),
(82, 'PJ-20261201-1100', 'INV-20261201-6422', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-1100', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:17:19', '2026-12-01 14:17:19'),
(83, 'PJ-20261201-2803', 'INV-20261201-5883', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-2803', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:17:20', '2026-12-01 14:17:20'),
(84, 'PJ-20261201-5207', 'INV-20261201-5059', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-5207', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:17:20', '2026-12-01 14:17:20'),
(85, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:17:20', '2026-12-01 14:17:20'),
(86, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:17:20', '2026-12-01 14:17:20'),
(87, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:17:20', '2026-12-01 14:17:20'),
(88, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:17:20', '2026-12-01 14:17:20'),
(89, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:17:20', '2026-12-01 14:17:20'),
(90, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:17:21', '2026-12-01 14:17:21'),
(91, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:17:21', '2026-12-01 14:17:21'),
(92, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:17:21', '2026-12-01 14:17:21'),
(93, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:17:21', '2026-12-01 14:17:21'),
(94, 'PJ-20261201-2501', 'INV-20261201-4979', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-2501', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:18:21', '2026-12-01 14:18:21'),
(95, 'PJ-20261201-8148', 'INV-20261201-5182', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-8148', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:18:23', '2026-12-01 14:18:23'),
(96, 'PJ-20261201-1262', 'INV-20261201-4741', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-1262', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:18:25', '2026-12-01 14:18:25'),
(97, 'PJ-20261201-3388', 'INV-20261201-9238', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-3388', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:18:27', '2026-12-01 14:18:27'),
(98, 'PJ-20261201-1217', 'INV-20261201-2863', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-1217', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:18:30', '2026-12-01 14:18:30'),
(99, 'PJ-20261201-5050', 'INV-20261201-6468', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-5050', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:21:35', '2026-12-01 14:21:35'),
(100, 'PJ-20261201-2853', 'INV-20261201-4288', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-2853', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:21:35', '2026-12-01 14:21:35'),
(101, 'PJ-20261201-7640', 'INV-20261201-8827', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-7640', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:21:35', '2026-12-01 14:21:35'),
(102, 'PJ-20261201-7209', 'INV-20261201-9153', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-7209', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:21:36', '2026-12-01 14:21:36'),
(103, 'PJ-20261201-9101', 'INV-20261201-9522', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-9101', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:21:36', '2026-12-01 14:21:36'),
(104, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:21:36', '2026-12-01 14:21:36'),
(105, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:21:36', '2026-12-01 14:21:36'),
(106, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:21:36', '2026-12-01 14:21:36'),
(107, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:21:36', '2026-12-01 14:21:36'),
(108, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:21:36', '2026-12-01 14:21:36'),
(109, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:21:37', '2026-12-01 14:21:37'),
(110, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:21:37', '2026-12-01 14:21:37'),
(111, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:21:37', '2026-12-01 14:21:37'),
(112, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:21:37', '2026-12-01 14:21:37'),
(113, 'PJ-20261201-4930', 'INV-20261201-4893', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-4930', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:33:47', '2026-12-01 14:33:47'),
(114, 'PJ-20261201-5607', 'INV-20261201-4137', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-5607', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:36:07', '2026-12-01 14:36:07'),
(115, 'PJ-20261201-3497', 'INV-20261201-5950', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-3497', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:40:12', '2026-12-01 14:40:12'),
(116, 'PJ-20261201-3497', 'INV-20261201-5950', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-3497', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:40:12', '2026-12-01 14:40:12'),
(117, 'PJ-20261201-5505', 'INV-20261201-6193', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-5505', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:40:12', '2026-12-01 14:40:12'),
(118, 'PJ-20261201-5505', 'INV-20261201-6193', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-5505', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:40:12', '2026-12-01 14:40:12'),
(119, 'PJ-20261201-6660', 'INV-20261201-7182', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-6660', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:40:12', '2026-12-01 14:40:12'),
(120, 'PJ-20261201-6660', 'INV-20261201-7182', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-6660', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:40:12', '2026-12-01 14:40:12'),
(121, 'PJ-20261201-1499', 'INV-20261201-4597', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-1499', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:40:13', '2026-12-01 14:40:13'),
(122, 'PJ-20261201-1499', 'INV-20261201-4597', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-1499', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:40:13', '2026-12-01 14:40:13'),
(123, 'PJ-20261201-9019', 'INV-20261201-8725', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-9019', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:40:13', '2026-12-01 14:40:13'),
(124, 'PJ-20261201-9019', 'INV-20261201-8725', 'pesanan_masuk', 'Pesanan Baru: PJ-20261201-9019', 'Pesanan baru masuk dari Pelanggan Contoh dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-01 14:40:13', '2026-12-01 14:40:13'),
(125, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:40:14', '2026-12-01 14:40:14'),
(126, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:40:14', '2026-12-01 14:40:14'),
(127, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:40:14', '2026-12-01 14:40:14'),
(128, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:40:14', '2026-12-01 14:40:14'),
(129, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:40:14', '2026-12-01 14:40:14'),
(130, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:40:14', '2026-12-01 14:40:14'),
(131, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:40:14', '2026-12-01 14:40:14'),
(132, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-JMETER-FULL-001', 'Pembayaran pesanan PJ-JMETER-FULL-001 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-01 14:40:14', '2026-12-01 14:40:14'),
(133, 'PJ-20261202-1452', 'INV-20261202-1803', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-1452', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Ambil Sendiri', 'Ambil Sendiri', 56000, 'baru', 0, NULL, '2026-12-02 16:47:48', '2026-12-02 16:47:48'),
(134, 'PJ-20261202-1452', 'INV-20261202-1803', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-1452', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Ambil Sendiri', 'Ambil Sendiri', 56000, 'baru', 0, NULL, '2026-12-02 16:47:48', '2026-12-02 16:47:48'),
(135, 'PJ-20261202-2716', 'INV-20261202-9652', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-2716', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-02 17:16:22', '2026-12-02 17:16:22'),
(136, 'PJ-20261202-2716', 'INV-20261202-9652', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-2716', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-02 17:16:22', '2026-12-02 17:16:22'),
(137, 'PJ-20261202-7254', 'INV-20261202-5091', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-7254', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Ambil Sendiri', 'Ambil Sendiri', 28000, 'baru', 0, NULL, '2026-12-02 17:20:32', '2026-12-02 17:20:32'),
(138, 'PJ-20261202-7254', 'INV-20261202-5091', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-7254', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Ambil Sendiri', 'Ambil Sendiri', 28000, 'baru', 0, NULL, '2026-12-02 17:20:32', '2026-12-02 17:20:32'),
(139, 'PJ-20261202-2254', 'INV-20261202-5589', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-2254', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Ambil Sendiri', 'Ambil Sendiri', 28000, 'baru', 0, NULL, '2026-12-02 17:29:33', '2026-12-02 17:29:33'),
(140, 'PJ-20261202-2254', 'INV-20261202-5589', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-2254', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Ambil Sendiri', 'Ambil Sendiri', 28000, 'baru', 0, NULL, '2026-12-02 17:29:33', '2026-12-02 17:29:33'),
(141, 'PJ-20261202-2254', 'INV-20261202-5589', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-20261202-2254', 'Pembayaran pesanan PJ-20261202-2254 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 28000, 'baru', 0, NULL, '2026-12-02 17:32:14', '2026-12-02 17:32:14'),
(142, 'PJ-20261202-2254', 'INV-PJ-20261202-2254', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-20261202-2254', 'Pembayaran pesanan PJ-20261202-2254 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-02 17:32:14', '2026-12-02 17:32:14'),
(143, 'PJ-20261202-2818', 'INV-20261202-9080', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-2818', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Ambil Sendiri', 'Ambil Sendiri', 84000, 'baru', 0, NULL, '2026-12-02 17:40:08', '2026-12-02 17:40:08'),
(144, 'PJ-20261202-2818', 'INV-20261202-9080', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-2818', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Ambil Sendiri', 'Ambil Sendiri', 84000, 'baru', 0, NULL, '2026-12-02 17:40:08', '2026-12-02 17:40:08'),
(145, 'PJ-20261202-6437', 'INV-20261202-5888', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-6437', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Kirim Kurir', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-02 18:11:35', '2026-12-02 18:11:35'),
(146, 'PJ-20261202-6437', 'INV-20261202-5888', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-6437', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Kirim Kurir', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-02 18:11:35', '2026-12-02 18:11:35'),
(147, 'PJ-20261202-4811', 'INV-20261202-4645', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-4811', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-02 18:24:10', '2026-12-02 18:24:10'),
(148, 'PJ-20261202-4811', 'INV-20261202-4645', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-4811', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-02 18:24:10', '2026-12-02 18:24:10'),
(149, 'PJ-20261202-2148', 'INV-20261202-1340', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-2148', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Kirim Kurir', 'Kirim Kurir', 62000, 'baru', 0, NULL, '2026-12-02 18:24:43', '2026-12-02 18:24:43'),
(150, 'PJ-20261202-2148', 'INV-20261202-1340', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-2148', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Kirim Kurir', 'Kirim Kurir', 62000, 'baru', 0, NULL, '2026-12-02 18:24:43', '2026-12-02 18:24:43'),
(151, 'PJ-20261202-8292', 'INV-20261202-7041', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-8292', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-02 18:35:52', '2026-12-02 18:35:52'),
(152, 'PJ-20261202-8292', 'INV-20261202-7041', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-8292', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-02 18:35:52', '2026-12-02 18:35:52'),
(153, 'PJ-20261202-6437', 'INV-20261202-5888', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-20261202-6437', 'Pembayaran pesanan PJ-20261202-6437 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-02 18:55:49', '2026-12-02 18:55:49'),
(154, 'PJ-20261202-6437', 'INV-PJ-20261202-6437', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-20261202-6437', 'Pembayaran pesanan PJ-20261202-6437 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-02 18:55:49', '2026-12-02 18:55:49'),
(155, 'PJ-20261202-6277', 'INV-20261202-5378', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-6277', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Kirim Kurir', 'Kirim Kurir', 62000, 'baru', 0, NULL, '2026-12-02 19:27:58', '2026-12-02 19:27:58'),
(156, 'PJ-20261202-6277', 'INV-20261202-5378', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-6277', 'Pesanan baru masuk dari Contoh Pelanggan dengan metode Kirim Kurir', 'Kirim Kurir', 62000, 'baru', 0, NULL, '2026-12-02 19:27:58', '2026-12-02 19:27:58'),
(157, 'PJ-20261202-6277', 'INV-20261202-5378', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-20261202-6277', 'Pembayaran pesanan PJ-20261202-6277 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 62000, 'baru', 0, NULL, '2026-12-02 19:28:55', '2026-12-02 19:28:55'),
(158, 'PJ-20261202-6277', 'INV-PJ-20261202-6277', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-20261202-6277', 'Pembayaran pesanan PJ-20261202-6277 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-02 19:28:55', '2026-12-02 19:28:55'),
(159, 'PJ-20261202-7861', 'INV-20261202-4682', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-7861', 'Pesanan baru masuk dari ARIEL dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-02 19:44:43', '2026-12-02 19:44:43'),
(160, 'PJ-20261202-7861', 'INV-20261202-4682', 'pesanan_masuk', 'Pesanan Baru: PJ-20261202-7861', 'Pesanan baru masuk dari ARIEL dengan metode Kirim Kurir', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-02 19:44:43', '2026-12-02 19:44:43'),
(161, 'PJ-20261202-7861', 'INV-20261202-4682', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-20261202-7861', 'Pembayaran pesanan PJ-20261202-7861 via qris telah berhasil diverifikasi gateway.', 'Kirim Kurir', 64000, 'baru', 0, NULL, '2026-12-02 19:45:14', '2026-12-02 19:45:14'),
(162, 'PJ-20261202-7861', 'INV-PJ-20261202-7861', 'pesanan_terbayar', 'Pembayaran Lunas: PJ-20261202-7861', 'Pembayaran pesanan PJ-20261202-7861 telah berhasil diverifikasi gateway Midtrans.', 'Kirim Kurir', 120000, 'baru', 0, NULL, '2026-12-02 19:45:14', '2026-12-02 19:45:14');

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan`
--

CREATE TABLE `pelanggan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(150) NOT NULL,
  `email` varchar(191) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `dibuat_pada` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pelanggan`
--

INSERT INTO `pelanggan` (`id`, `nama`, `email`, `password_hash`, `aktif`, `dibuat_pada`) VALUES
(1, 'Pelanggan Test PPL02', 'testppl02@example.com', '$2a$10$UMUV90V3XCIFPW6mgwDOuexRpsUx2ofR/0zOuNbDtcHqjg9tV1qS2', 1, '2026-11-16 14:08:41'),
(2, 'Pelanggan Uji FE PPL02', 'ujife02@example.com', '$2a$10$Aloq09hgoGV1ND1433BsiOFSlIVag5cGXHmROr3UvIP7cRHnw2QSa', 1, '2026-11-16 16:14:00'),
(3, 'Moch Zibyan Kadada', 'kadada735@gmail.com', '$2a$10$8gtKxMmMdvSLbzpFQnJQj./fCnGYzH6ioMztILNTZEdhMvXsno1ue', 1, '2026-11-23 06:54:37'),
(4, 'Budi JMeter', 'budi.1796111037@example.com', '$2a$10$lUX8nVOzBo4lF34W3Wt8XO61Ih7wnf/oTkYPfOsf4IMMCgexCDgv2', 1, '2026-12-01 07:43:59'),
(5, 'ariel ibnu', 'ariel@gmail.com', '$2a$10$slz9EzDrDNFfA05tUg8W2eKnIkdAF9AnLV3mENd9wFy3zOSNl6Vvm', 1, '2026-12-02 10:38:44');

-- --------------------------------------------------------

--
-- Table structure for table `pengeluaran_usaha`
--

CREATE TABLE `pengeluaran_usaha` (
  `id_pengeluaran` bigint(20) UNSIGNED NOT NULL,
  `tanggal_pengeluaran` date NOT NULL,
  `kategori` varchar(100) NOT NULL,
  `nominal` decimal(12,2) NOT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT current_timestamp(),
  `diperbarui_pada` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penjualan_offline`
--

CREATE TABLE `penjualan_offline` (
  `id` bigint(20) NOT NULL,
  `nomor_transaksi` varchar(64) NOT NULL,
  `tanggal_penjualan` varchar(50) NOT NULL,
  `id_varian` bigint(20) NOT NULL,
  `nama_varian` varchar(100) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_satuan` decimal(12,2) NOT NULL,
  `total_harga` decimal(15,2) NOT NULL,
  `metode_pembayaran` varchar(50) NOT NULL DEFAULT 'Tunai',
  `sumber_transaksi` varchar(50) NOT NULL DEFAULT 'offline_kasir',
  `flag_lingkungan` varchar(50) NOT NULL DEFAULT 'PRODUKSI_NYATA',
  `is_sandbox` tinyint(1) NOT NULL DEFAULT 0,
  `stok_sebelum` int(11) NOT NULL DEFAULT 0,
  `stok_sesudah` int(11) NOT NULL DEFAULT 0,
  `kasir_nama` varchar(100) NOT NULL DEFAULT 'Owner Toko',
  `catatan` text DEFAULT NULL,
  `dibuat_pada` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `penjualan_offline`
--

INSERT INTO `penjualan_offline` (`id`, `nomor_transaksi`, `tanggal_penjualan`, `id_varian`, `nama_varian`, `jumlah`, `harga_satuan`, `total_harga`, `metode_pembayaran`, `sumber_transaksi`, `flag_lingkungan`, `is_sandbox`, `stok_sebelum`, `stok_sesudah`, `kasir_nama`, `catatan`, `dibuat_pada`) VALUES
(1, 'POS-20261124-0101', '20 November 2026', 1, 'Rengginang Udang', 2, 28000.00, 56000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 40, 38, 'Owner Toko', '', '2026-11-24 21:40:48'),
(3, 'POS-20261124-3014', '24 November 2026', 1, 'Rengginang Udang', 3, 28000.00, 84000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 38, 35, 'Owner Toko', '', '2026-11-24 21:45:13'),
(4, 'POS-20261124-3216', '24 November 2026', 1, 'Rengginang Udang', 2, 28000.00, 56000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 35, 33, 'Owner Toko', 'Pengujian QA-03 Kasir Offline', '2026-11-24 22:52:53'),
(5, 'POS-20261124-1472', '24 November 2026', 1, 'Rengginang Udang', 2, 28000.00, 56000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 33, 31, 'Owner Toko', 'Pengujian QA-03 Kasir Offline', '2026-11-24 23:00:51'),
(6, 'POS-20261124-4986', '24 November 2026', 1, 'Rengginang Udang', 2, 28000.00, 56000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 31, 29, 'Owner Toko', 'Pengujian QA-03 Kasir Offline', '2026-11-24 23:24:05'),
(7, 'POS-20261201-3050', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 32, 31, 'Owner Toko', '', '2026-12-01 13:59:13'),
(8, 'POS-20261201-2534', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 31, 30, 'Owner Toko', '', '2026-12-01 14:07:02'),
(9, 'POS-20261201-8500', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 30, 29, 'Owner Toko', '', '2026-12-01 14:10:58'),
(10, 'POS-20261201-8745', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 29, 28, 'Owner Toko', '', '2026-12-01 14:10:58'),
(11, 'POS-20261201-8765', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 28, 27, 'Owner Toko', '', '2026-12-01 14:10:58'),
(12, 'POS-20261201-8780', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 27, 26, 'Owner Toko', '', '2026-12-01 14:10:58'),
(13, 'POS-20261201-8799', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 26, 25, 'Owner Toko', '', '2026-12-01 14:10:58'),
(14, 'POS-20261201-5139', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 25, 24, 'Owner Toko', '', '2026-12-01 14:14:45'),
(15, 'POS-20261201-5271', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 24, 23, 'Owner Toko', '', '2026-12-01 14:14:45'),
(16, 'POS-20261201-5377', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 23, 22, 'Owner Toko', '', '2026-12-01 14:14:45'),
(17, 'POS-20261201-5619', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 22, 21, 'Owner Toko', '', '2026-12-01 14:14:45'),
(18, 'POS-20261201-5801', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 21, 20, 'Owner Toko', '', '2026-12-01 14:14:45'),
(19, 'POS-20261201-0763', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 20, 19, 'Owner Toko', '', '2026-12-01 14:17:20'),
(20, 'POS-20261201-0860', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 19, 18, 'Owner Toko', '', '2026-12-01 14:17:20'),
(21, 'POS-20261201-0875', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 18, 17, 'Owner Toko', '', '2026-12-01 14:17:20'),
(22, 'POS-20261201-1122', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 17, 16, 'Owner Toko', '', '2026-12-01 14:17:21'),
(23, 'POS-20261201-1294', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 16, 15, 'Owner Toko', '', '2026-12-01 14:17:21'),
(24, 'POS-20261201-6816', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 15, 14, 'Owner Toko', '', '2026-12-01 14:21:36'),
(25, 'POS-20261201-6984', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 14, 13, 'Owner Toko', '', '2026-12-01 14:21:36'),
(26, 'POS-20261201-7001', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 13, 12, 'Owner Toko', '', '2026-12-01 14:21:37'),
(27, 'POS-20261201-7134', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 12, 11, 'Owner Toko', '', '2026-12-01 14:21:37'),
(28, 'POS-20261201-7339', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 11, 10, 'Owner Toko', '', '2026-12-01 14:21:37'),
(29, 'POS-20261201-4273', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 5000, 4999, 'Owner Toko', '', '2026-12-01 14:40:14'),
(30, 'POS-20261201-4289', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 4999, 4998, 'Owner Toko', '', '2026-12-01 14:40:14'),
(31, 'POS-20261201-4343', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 4998, 4997, 'Owner Toko', '', '2026-12-01 14:40:14'),
(32, 'POS-20261201-4352', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 4997, 4996, 'Owner Toko', '', '2026-12-01 14:40:14'),
(33, 'POS-20261201-4453', '01 Desember 2026', 1, 'Rengginang Udang', 1, 28000.00, 28000.00, 'Tunai', 'offline_kasir', 'PRODUKSI_NYATA', 0, 4996, 4995, 'Owner Toko', '', '2026-12-01 14:40:14');

-- --------------------------------------------------------

--
-- Table structure for table `pesanan`
--

CREATE TABLE `pesanan` (
  `id` bigint(20) NOT NULL,
  `nomor_pesanan` varchar(64) NOT NULL,
  `nomor_invoice` varchar(64) NOT NULL,
  `tipe_checkout` varchar(20) NOT NULL DEFAULT 'guest',
  `id_pelanggan` bigint(20) DEFAULT NULL,
  `nama_penerima` varchar(100) NOT NULL,
  `nomor_whatsapp` varchar(30) NOT NULL,
  `alamat_lengkap` text NOT NULL,
  `kota_kabupaten` varchar(100) NOT NULL,
  `provinsi` varchar(100) NOT NULL,
  `kurir_id` varchar(50) NOT NULL,
  `kurir_nama` varchar(100) NOT NULL,
  `kurir_layanan` varchar(50) NOT NULL,
  `snapshot_subtotal` int(11) NOT NULL,
  `snapshot_ongkir` int(11) NOT NULL,
  `snapshot_total` int(11) NOT NULL,
  `status_pesanan` varchar(30) NOT NULL DEFAULT 'menunggu_pembayaran',
  `status_reservasi` varchar(30) NOT NULL DEFAULT 'direservasi',
  `batas_waktu_reservasi` datetime NOT NULL,
  `dibuat_pada` datetime DEFAULT current_timestamp(),
  `diperbarui_pada` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status_pemrosesan` varchar(30) NOT NULL DEFAULT 'menunggu_diproses',
  `nomor_resi` varchar(100) DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pesanan`
--

INSERT INTO `pesanan` (`id`, `nomor_pesanan`, `nomor_invoice`, `tipe_checkout`, `id_pelanggan`, `nama_penerima`, `nomor_whatsapp`, `alamat_lengkap`, `kota_kabupaten`, `provinsi`, `kurir_id`, `kurir_nama`, `kurir_layanan`, `snapshot_subtotal`, `snapshot_ongkir`, `snapshot_total`, `status_pesanan`, `status_reservasi`, `batas_waktu_reservasi`, `dibuat_pada`, `diperbarui_pada`, `status_pemrosesan`, `nomor_resi`) VALUES
(1, 'PJ-20261122-1486', 'INV-20261122-5080', 'guest', NULL, 'Pelanggan Contoh', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE REG', 'REG', 84000, 36000, 120000, 'menunggu_pembayaran', 'direservasi', '2026-11-23 15:06:56', '2026-11-22 15:06:56', '2026-11-22 22:06:56', 'menunggu_diproses', ''),
(2, 'PJ-20261122-1153', 'INV-20261122-6625', 'guest', NULL, 'Pelanggan', '081234567890', 'Jl. Contoh', '', '', 'jne', 'JNE REG', '', 27972000, 36000, 28008000, 'menunggu_pembayaran', 'direservasi', '2026-11-23 15:09:11', '2026-11-22 15:09:11', '2026-11-22 22:09:11', 'menunggu_diproses', ''),
(3, 'PJ-20261122-4986', 'INV-20261122-8659', 'guest', NULL, 'Pelanggan Contoh', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'sicepat', 'SiCepat', 'REG', 84000, 38000, 122000, 'menunggu_pembayaran', 'direservasi', '2026-11-23 15:24:20', '2026-11-22 15:24:20', '2026-11-22 23:21:28', 'Diproses', ''),
(4, 'PJ-20261123-1869', 'INV-20261123-8990', 'guest', NULL, 'Pelanggan Contoh', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE REG', 'REG', 84000, 36000, 120000, 'menunggu_pembayaran', 'direservasi', '2026-11-24 07:13:48', '2026-11-23 07:13:48', '2026-11-23 14:13:48', 'menunggu_diproses', ''),
(5, 'PJ-20261123-4882', 'INV-20261123-1679', 'guest', NULL, 'Pelanggan Contoh', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jnt', 'J&T Express', 'REG', 84000, 34000, 118000, 'menunggu_pembayaran', 'direservasi', '2026-11-24 07:21:35', '2026-11-23 07:21:35', '2026-11-23 14:21:35', 'menunggu_diproses', ''),
(6, 'PJ-20261124-999', 'INV-PJ-20261124-999', 'guest', NULL, 'Pelanggan Rengginang', '081234567890', 'Jl. PB Sudirman No. 45', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE Express', 'REG', 84000, 36000, 120000, 'menunggu_pembayaran', 'direservasi', '2026-11-25 13:42:22', '2026-11-24 13:42:22', '2026-11-24 13:42:23', 'menunggu_diproses', ''),
(8, 'PJ-20261124-777', 'INV-PJ-20261124-777', 'guest', NULL, 'Pelanggan Rengginang', '081234567890', 'Jl. PB Sudirman No. 45', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE Express', 'REG', 84000, 36000, 120000, 'dibayar', 'direservasi', '2026-11-25 13:46:25', '2026-11-24 13:46:25', '2026-11-24 14:08:03', 'menunggu_diproses', ''),
(11, 'PJ-20261124-8953', 'INV-20261124-8713', 'guest', NULL, 'Pelanggan Contoh', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE REG', 'REG', 84000, 36000, 120000, 'dibayar', 'direservasi', '2026-11-25 07:11:03', '2026-11-24 07:11:03', '2026-11-24 15:57:57', 'menunggu_diproses', ''),
(12, 'PJ-20261124-1214', 'INV-20261124-4454', 'guest', NULL, 'Pelanggan Contoh', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE REG', 'REG', 84000, 36000, 120000, 'menunggu_pembayaran', 'direservasi', '2026-11-25 11:32:07', '2026-11-24 11:32:07', '2026-11-24 18:32:07', 'menunggu_diproses', ''),
(13, 'PJ-20261124-8876', 'INV-20261124-9122', 'guest', NULL, 'Pelanggan Contoh', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE REG', 'REG', 84000, 36000, 120000, 'menunggu_pembayaran', 'direservasi', '2026-11-25 11:49:42', '2026-11-24 11:49:42', '2026-11-24 18:49:42', 'menunggu_diproses', ''),
(14, 'PJ-20261124-4254', 'INV-20261124-3087', 'guest', NULL, 'Budi Santoso', '081234567890', 'Jl. Sudirman No. 5', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-11-25 12:05:21', '2026-11-24 12:05:21', '2026-11-24 19:05:21', 'menunggu_diproses', ''),
(15, 'PJ-20261124-4629', 'INV-20261124-2103', 'guest', NULL, 'Pelanggan Contoh', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-11-25 12:08:13', '2026-11-24 12:08:13', '2026-11-24 19:08:13', 'menunggu_diproses', ''),
(16, 'PJ-20261124-7071', 'INV-20261124-2206', 'guest', NULL, 'Pelanggan Contoh', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-11-25 12:09:01', '2026-11-24 12:09:01', '2026-11-24 19:09:01', 'menunggu_diproses', ''),
(17, 'PJ-20261124-9813', 'INV-20261124-8799', 'guest', NULL, 'Pelanggan Contoh', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-11-25 12:11:58', '2026-11-24 12:11:58', '2026-11-24 19:11:58', 'menunggu_diproses', ''),
(18, 'PJ-20261124-4407', 'INV-20261124-5723', 'guest', NULL, 'Pelanggan Contoh', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE REG', 'REG', 56000, 36000, 92000, 'menunggu_pembayaran', 'direservasi', '2026-11-25 12:23:37', '2026-11-24 12:23:37', '2026-11-24 19:23:37', 'menunggu_diproses', ''),
(19, 'PJ-20261124-7292', 'INV-20261124-3634', 'pickup', NULL, 'Contoh Pelanggan', '081234567890', '', '', '', 'pickup', 'Ambil Sendiri di Toko', '', 28000, 0, 28000, 'menunggu_pembayaran', 'direservasi', '2026-11-25 12:49:26', '2026-11-24 12:49:26', '2026-11-24 19:49:26', 'menunggu_diproses', ''),
(20, 'PJ-20261124-5479', 'INV-20261124-2654', 'pickup', NULL, 'Contoh Pelanggan', '081234567890', 'Outlet Situbondo (Ambil Sendiri)', 'Kabupaten Situbondo', 'Jawa Timur', 'pickup', 'Ambil Sendiri di Toko', 'PICKUP', 28000, 0, 28000, 'menunggu_pembayaran', 'direservasi', '2026-11-25 12:51:03', '2026-11-24 12:51:03', '2026-11-24 19:51:03', 'menunggu_diproses', ''),
(21, 'PJ-20261124-4794', 'INV-20261124-4682', 'guest', NULL, 'Contoh Pelanggan', '081234567890', 'kolor sumenep', 'Kabupaten Jember', 'Jawa Timur', 'jnt', 'J&T Express', 'REG', 56000, 34000, 90000, 'menunggu_pembayaran', 'direservasi', '2026-11-25 12:52:50', '2026-11-24 12:52:50', '2026-11-24 19:52:50', 'menunggu_diproses', ''),
(22, 'PJ-DEMO-0001', 'INV-PJ-DEMO-0001', 'guest', NULL, 'Pelanggan Rengginang', '081234567890', 'Jl. PB Sudirman No. 45', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE Express', 'REG', 84000, 36000, 120000, 'dibayar', 'direservasi', '2026-11-25 21:00:27', '2026-11-24 21:00:27', '2026-11-26 20:29:53', 'batal', ''),
(23, 'PJ-20261124-6904', 'INV-20261124-4564', 'guest', NULL, 'Ahmad Santoso', '081299887766', 'Jl. Mawar No. 12', '', '', 'pickup', 'Ambil Sendiri di Toko', 'PICKUP', 84000, 0, 84000, 'menunggu_pembayaran', 'direservasi', '2026-11-25 14:01:20', '2026-11-24 14:01:20', '2026-11-24 21:01:20', 'menunggu_diproses', ''),
(24, 'PJ-TEST-QA', 'INV-PJ-TEST-QA', 'guest', NULL, 'Pelanggan Rengginang', '081234567890', 'Jl. PB Sudirman No. 45', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE Express', 'REG', 84000, 36000, 120000, 'dibayar', 'direservasi', '2026-11-25 22:50:39', '2026-11-24 22:50:39', '2026-11-24 22:50:39', 'menunggu_diproses', ''),
(25, 'PJ-QA03-0001', 'INV-PJ-QA03-0001', 'guest', NULL, 'Pelanggan Rengginang', '081234567890', 'Jl. PB Sudirman No. 45', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE Express', 'REG', 84000, 36000, 120000, 'dibayar', 'direservasi', '2026-11-25 22:52:38', '2026-11-24 22:52:38', '2026-11-24 23:23:54', 'menunggu_diproses', ''),
(26, 'PJ-QA03-EXPIRE', 'INV-PJ-QA03-EXPIRE', 'guest', NULL, 'Pelanggan Rengginang', '081234567890', 'Jl. PB Sudirman No. 45', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE Express', 'REG', 84000, 36000, 120000, 'dibatalkan', 'direservasi', '2026-11-25 22:52:44', '2026-11-24 22:52:44', '2026-11-24 23:23:56', 'menunggu_diproses', ''),
(27, 'PJ-QA03-DENY', 'INV-PJ-QA03-DENY', 'guest', NULL, 'Pelanggan Rengginang', '081234567890', 'Jl. PB Sudirman No. 45', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE Express', 'REG', 84000, 36000, 120000, 'dibatalkan', 'direservasi', '2026-11-25 22:52:46', '2026-11-24 22:52:46', '2026-11-24 23:23:58', 'menunggu_diproses', ''),
(28, 'PJ-20261128-5752', 'INV-20261128-9661', 'pickup', NULL, 'Rakha', '081333403939', 'Outlet Situbondo (Ambil Sendiri)', 'Kabupaten Situbondo', 'Jawa Timur', 'pickup', 'Ambil Sendiri di Toko', 'PICKUP', 28000, 0, 28000, 'menunggu_pembayaran', 'direservasi', '2026-11-29 12:56:40', '2026-11-28 12:56:40', '2026-11-28 19:56:40', 'menunggu_diproses', ''),
(29, 'PJ-20261128-4373', 'INV-20261128-8043', 'pickup', NULL, 'Contoh Pelanggan', '081234567890', 'Outlet Situbondo (Ambil Sendiri)', 'Kabupaten Situbondo', 'Jawa Timur', 'pickup', 'Ambil Sendiri di Toko', 'PICKUP', 56000, 0, 56000, 'menunggu_pembayaran', 'direservasi', '2026-11-29 13:13:16', '2026-11-28 13:13:16', '2026-11-28 20:13:16', 'menunggu_diproses', ''),
(30, 'PJ-20261201-6172', 'INV-20261201-7851', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 06:58:59', '2026-12-01 06:58:59', '2026-12-01 13:58:59', 'menunggu_diproses', ''),
(31, 'PJ-MYSQL-TEST-001', 'INV-PJ-MYSQL-TEST-001', 'guest', NULL, 'Pelanggan Rengginang', '081234567890', 'Jl. PB Sudirman No. 45', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE Express', 'REG', 84000, 36000, 120000, 'dibayar', 'direservasi', '2026-12-02 13:59:04', '2026-12-01 13:59:04', '2026-12-01 13:59:04', 'menunggu_diproses', ''),
(32, 'PJ-20261201-3030', 'INV-20261201-9217', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:06:49', '2026-12-01 07:06:49', '2026-12-01 14:06:49', 'menunggu_diproses', ''),
(33, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'guest', NULL, 'Pelanggan Rengginang', '081234567890', 'Jl. PB Sudirman No. 45', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE Express', 'REG', 84000, 36000, 120000, 'dibayar', 'direservasi', '2026-12-02 14:06:54', '2026-12-01 14:06:54', '2026-12-01 14:40:14', 'menunggu_diproses', ''),
(34, 'PJ-20261201-6581', 'INV-20261201-4421', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:10:56', '2026-12-01 07:10:56', '2026-12-01 14:10:56', 'menunggu_diproses', ''),
(35, 'PJ-20261201-5585', 'INV-20261201-9010', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:10:56', '2026-12-01 07:10:56', '2026-12-01 14:10:56', 'menunggu_diproses', ''),
(36, 'PJ-20261201-8609', 'INV-20261201-1280', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:10:57', '2026-12-01 07:10:57', '2026-12-01 14:10:57', 'menunggu_diproses', ''),
(37, 'PJ-20261201-9754', 'INV-20261201-7412', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:10:57', '2026-12-01 07:10:57', '2026-12-01 14:10:57', 'menunggu_diproses', ''),
(38, 'PJ-20261201-8417', 'INV-20261201-9417', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:10:57', '2026-12-01 07:10:57', '2026-12-01 14:10:57', 'menunggu_diproses', ''),
(43, 'PJ-20261201-8805', 'INV-20261201-2238', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:14:43', '2026-12-01 07:14:43', '2026-12-01 14:14:43', 'menunggu_diproses', ''),
(44, 'PJ-20261201-9169', 'INV-20261201-3872', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:14:44', '2026-12-01 07:14:44', '2026-12-01 14:14:44', 'menunggu_diproses', ''),
(45, 'PJ-20261201-7111', 'INV-20261201-2479', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:14:44', '2026-12-01 07:14:44', '2026-12-01 14:14:44', 'menunggu_diproses', ''),
(46, 'PJ-20261201-9502', 'INV-20261201-7427', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:14:44', '2026-12-01 07:14:44', '2026-12-01 14:14:44', 'menunggu_diproses', ''),
(47, 'PJ-20261201-6330', 'INV-20261201-5882', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:14:44', '2026-12-01 07:14:44', '2026-12-01 14:14:44', 'menunggu_diproses', ''),
(52, 'PJ-20261201-3765', 'INV-20261201-5809', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:17:19', '2026-12-01 07:17:19', '2026-12-01 14:17:19', 'menunggu_diproses', ''),
(53, 'PJ-20261201-7307', 'INV-20261201-2550', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:17:19', '2026-12-01 07:17:19', '2026-12-01 14:17:19', 'menunggu_diproses', ''),
(54, 'PJ-20261201-1100', 'INV-20261201-6422', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:17:19', '2026-12-01 07:17:19', '2026-12-01 14:17:19', 'menunggu_diproses', ''),
(55, 'PJ-20261201-2803', 'INV-20261201-5883', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:17:20', '2026-12-01 07:17:20', '2026-12-01 14:17:20', 'menunggu_diproses', ''),
(56, 'PJ-20261201-5207', 'INV-20261201-5059', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:17:20', '2026-12-01 07:17:20', '2026-12-01 14:17:20', 'menunggu_diproses', ''),
(60, 'PJ-20261201-2501', 'INV-20261201-4979', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:18:21', '2026-12-01 07:18:21', '2026-12-01 14:18:21', 'menunggu_diproses', ''),
(61, 'PJ-20261201-8148', 'INV-20261201-5182', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:18:23', '2026-12-01 07:18:23', '2026-12-01 14:18:23', 'menunggu_diproses', ''),
(62, 'PJ-20261201-1262', 'INV-20261201-4741', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:18:25', '2026-12-01 07:18:25', '2026-12-01 14:18:25', 'menunggu_diproses', ''),
(63, 'PJ-20261201-3388', 'INV-20261201-9238', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:18:27', '2026-12-01 07:18:27', '2026-12-01 14:18:27', 'menunggu_diproses', ''),
(64, 'PJ-20261201-1217', 'INV-20261201-2863', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:18:30', '2026-12-01 07:18:30', '2026-12-01 14:18:30', 'menunggu_diproses', ''),
(65, 'PJ-20261201-5050', 'INV-20261201-6468', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:21:35', '2026-12-01 07:21:35', '2026-12-01 14:21:35', 'menunggu_diproses', ''),
(66, 'PJ-20261201-2853', 'INV-20261201-4288', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:21:35', '2026-12-01 07:21:35', '2026-12-01 14:21:35', 'menunggu_diproses', ''),
(67, 'PJ-20261201-7640', 'INV-20261201-8827', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:21:35', '2026-12-01 07:21:35', '2026-12-01 14:21:35', 'menunggu_diproses', ''),
(68, 'PJ-20261201-7209', 'INV-20261201-9153', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:21:36', '2026-12-01 07:21:36', '2026-12-01 14:21:36', 'menunggu_diproses', ''),
(69, 'PJ-20261201-9101', 'INV-20261201-9522', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:21:36', '2026-12-01 07:21:36', '2026-12-01 14:21:36', 'menunggu_diproses', ''),
(73, 'PJ-20261201-4930', 'INV-20261201-4893', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:33:47', '2026-12-01 07:33:47', '2026-12-01 14:33:47', 'menunggu_diproses', ''),
(74, 'PJ-20261201-5607', 'INV-20261201-4137', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:36:07', '2026-12-01 07:36:07', '2026-12-01 14:36:07', 'menunggu_diproses', ''),
(75, 'PJ-20261201-3497', 'INV-20261201-5950', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:40:12', '2026-12-01 07:40:12', '2026-12-01 14:40:12', 'menunggu_diproses', ''),
(76, 'PJ-20261201-5505', 'INV-20261201-6193', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:40:12', '2026-12-01 07:40:12', '2026-12-01 14:40:12', 'menunggu_diproses', ''),
(77, 'PJ-20261201-6660', 'INV-20261201-7182', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:40:12', '2026-12-01 07:40:12', '2026-12-01 14:40:12', 'menunggu_diproses', ''),
(78, 'PJ-20261201-1499', 'INV-20261201-4597', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:40:13', '2026-12-01 07:40:13', '2026-12-01 14:40:13', 'menunggu_diproses', ''),
(79, 'PJ-20261201-9019', 'INV-20261201-8725', '', NULL, 'Pelanggan Contoh', '081234567890', '', '', '', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-02 07:40:13', '2026-12-01 07:40:13', '2026-12-01 14:40:13', 'menunggu_diproses', ''),
(84, 'PJ-20261202-1452', 'INV-20261202-1803', 'pickup', NULL, 'Contoh Pelanggan', '081234567890', 'Outlet Situbondo (Ambil Sendiri)', 'Kabupaten Situbondo', 'Jawa Timur', 'pickup', 'Ambil Sendiri di Toko', 'PICKUP', 56000, 0, 56000, 'dibatalkan', 'direservasi', '2026-12-03 09:47:48', '2026-12-02 09:47:48', '2026-12-02 18:20:57', 'menunggu_diproses', ''),
(85, 'PJ-20261202-2716', 'INV-20261202-9652', 'guest', NULL, 'Contoh Pelanggan', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-03 10:16:22', '2026-12-02 10:16:22', '2026-12-02 17:16:22', 'menunggu_diproses', ''),
(86, 'PJ-20261202-7254', 'INV-20261202-5091', 'pickup', NULL, 'Contoh Pelanggan', '081234567890', 'Outlet Situbondo (Ambil Sendiri)', 'Kabupaten Situbondo', 'Jawa Timur', 'pickup', 'Ambil Sendiri di Toko', 'PICKUP', 28000, 0, 28000, 'menunggu_pembayaran', 'direservasi', '2026-12-03 10:20:32', '2026-12-02 10:20:32', '2026-12-02 17:28:23', 'menunggu_diproses', ''),
(87, 'PJ-20261202-2254', 'INV-20261202-5589', 'pickup', NULL, 'Contoh Pelanggan', '081234567890', 'Outlet Situbondo (Ambil Sendiri)', 'Kabupaten Situbondo', 'Jawa Timur', 'pickup', 'Ambil Sendiri di Toko', 'PICKUP', 28000, 0, 28000, 'dibayar', 'direservasi', '2026-12-03 10:29:33', '2026-12-02 10:29:33', '2026-12-02 17:32:14', 'menunggu_diproses', ''),
(88, 'PJ-20261202-2818', 'INV-20261202-9080', 'pickup', NULL, 'Contoh Pelanggan', '081234567890', 'Outlet Situbondo (Ambil Sendiri)', 'Kabupaten Situbondo', 'Jawa Timur', 'pickup', 'Ambil Sendiri di Toko', 'PICKUP', 84000, 0, 84000, 'menunggu_pembayaran', 'direservasi', '2026-12-03 10:40:08', '2026-12-02 10:40:08', '2026-12-02 17:40:08', 'menunggu_diproses', ''),
(89, 'PJ-20261202-6437', 'INV-20261202-5888', 'guest', NULL, 'Contoh Pelanggan', '081234567890', 'Jl. sumenep', 'Kabupaten Sidoarjo', 'Jawa Timur', 'jne', 'JNE REG', 'REG', 84000, 36000, 120000, 'dibayar', 'direservasi', '2026-12-03 11:11:35', '2026-12-02 11:11:35', '2026-12-02 18:55:49', 'menunggu_diproses', ''),
(90, 'PJ-20261202-4811', 'INV-20261202-4645', 'guest', NULL, 'Contoh Pelanggan', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-03 11:24:10', '2026-12-02 11:24:10', '2026-12-02 18:24:10', 'menunggu_diproses', ''),
(91, 'PJ-20261202-2148', 'INV-20261202-1340', 'guest', NULL, 'Contoh Pelanggan', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jnt', 'J&T Express', 'REG', 28000, 34000, 62000, 'menunggu_pembayaran', 'direservasi', '2026-12-03 11:24:43', '2026-12-02 11:24:43', '2026-12-02 18:24:43', 'menunggu_diproses', ''),
(92, 'PJ-20261202-8292', 'INV-20261202-7041', 'guest', NULL, 'Contoh Pelanggan', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'menunggu_pembayaran', 'direservasi', '2026-12-03 11:35:52', '2026-12-02 11:35:52', '2026-12-02 18:35:52', 'menunggu_diproses', ''),
(93, 'PJ-20261202-6277', 'INV-20261202-5378', 'guest', NULL, 'Contoh Pelanggan', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jnt', 'J&T Express', 'REG', 28000, 34000, 62000, 'dibayar', 'direservasi', '2026-12-03 12:27:58', '2026-12-02 12:27:58', '2026-12-02 19:43:49', 'selesai', ''),
(94, 'PJ-20261202-7861', 'INV-20261202-4682', 'guest', NULL, 'ARIEL', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE REG', 'REG', 28000, 36000, 64000, 'dibayar', 'direservasi', '2026-12-03 12:44:43', '2026-12-02 12:44:43', '2026-12-02 19:45:45', 'selesai', '');

--
-- Triggers `pesanan`
--
DELIMITER $$
CREATE TRIGGER `trg_catat_pesanan_baru` AFTER INSERT ON `pesanan` FOR EACH ROW BEGIN
    DECLARE v_metode VARCHAR(50);
    IF NEW.kurir_id = 'pickup' OR LOWER(NEW.kurir_nama) LIKE '%ambil%' THEN
        SET v_metode = 'Ambil Sendiri';
    ELSE
        SET v_metode = 'Kirim Kurir';
    END IF;

    INSERT INTO notifikasi_pesanan (
        nomor_pesanan,
        nomor_invoice,
        tipe_pemberitahuan,
        judul,
        pesan,
        metode_penerimaan,
        total_transaksi,
        status_pesanan,
        sudah_dibaca,
        dibuat_pada
    ) VALUES (
        NEW.nomor_pesanan,
        NEW.nomor_invoice,
        'pesanan_masuk',
        CONCAT('Pesanan Baru: ', NEW.nomor_pesanan),
        CONCAT('Pesanan baru masuk dari ', NEW.nama_penerima, ' dengan metode ', v_metode),
        v_metode,
        NEW.snapshot_total,
        'baru',
        0,
        NOW()
    );
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `pesanan_checkout`
--

CREATE TABLE `pesanan_checkout` (
  `id` bigint(20) NOT NULL,
  `nomor_pesanan` varchar(64) NOT NULL,
  `tipe_checkout` varchar(20) NOT NULL DEFAULT 'guest',
  `id_pelanggan` bigint(20) DEFAULT NULL,
  `nama_penerima` varchar(100) NOT NULL,
  `nomor_whatsapp` varchar(30) NOT NULL,
  `alamat_lengkap` text NOT NULL,
  `kota_kabupaten` varchar(100) NOT NULL,
  `provinsi` varchar(100) NOT NULL,
  `kurir_id` varchar(50) NOT NULL,
  `kurir_nama` varchar(100) NOT NULL,
  `kurir_layanan` varchar(50) NOT NULL,
  `subtotal` int(11) NOT NULL,
  `ongkos_kirim` int(11) NOT NULL,
  `total_pembayaran` int(11) NOT NULL,
  `status_pesanan` varchar(30) NOT NULL DEFAULT 'menunggu_pembayaran',
  `dibuat_pada` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pesanan_checkout`
--

INSERT INTO `pesanan_checkout` (`id`, `nomor_pesanan`, `tipe_checkout`, `id_pelanggan`, `nama_penerima`, `nomor_whatsapp`, `alamat_lengkap`, `kota_kabupaten`, `provinsi`, `kurir_id`, `kurir_nama`, `kurir_layanan`, `subtotal`, `ongkos_kirim`, `total_pembayaran`, `status_pesanan`, `dibuat_pada`) VALUES
(1, 'PJ-20261122-4109', 'guest', NULL, 'Pelanggan Contoh', '081234567890', 'Jl. Contoh No. 12', 'Kabupaten Jember', 'Jawa Timur', 'jne', 'JNE REG', 'REG', 84000, 36000, 120000, 'menunggu_pembayaran', '2026-11-22 20:51:59');

-- --------------------------------------------------------

--
-- Table structure for table `pesanan_item_checkout`
--

CREATE TABLE `pesanan_item_checkout` (
  `id` bigint(20) NOT NULL,
  `id_pesanan` bigint(20) NOT NULL,
  `nomor_pesanan` varchar(64) NOT NULL,
  `id_produk` varchar(50) NOT NULL,
  `nama_produk` varchar(150) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_satuan` int(11) NOT NULL,
  `subtotal` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pesanan_item_checkout`
--

INSERT INTO `pesanan_item_checkout` (`id`, `id_pesanan`, `nomor_pesanan`, `id_produk`, `nama_produk`, `jumlah`, `harga_satuan`, `subtotal`) VALUES
(1, 1, 'PJ-20261122-4109', 'prod-1', 'Rengginang Udang', 2, 28000, 56000),
(2, 1, 'PJ-20261122-4109', 'prod-2', 'Rengginang Bawang', 1, 28000, 28000);

-- --------------------------------------------------------

--
-- Table structure for table `pilihan_kurir_checkout`
--

CREATE TABLE `pilihan_kurir_checkout` (
  `id` int(11) NOT NULL,
  `id_kurir` varchar(50) NOT NULL,
  `nama_kurir` varchar(100) NOT NULL,
  `tarif` int(11) NOT NULL,
  `estimasi_hari` varchar(50) NOT NULL,
  `alamat_tujuan` text NOT NULL,
  `nama_penerima` varchar(150) NOT NULL,
  `dibuat_pada` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pilihan_kurir_checkout`
--

INSERT INTO `pilihan_kurir_checkout` (`id`, `id_kurir`, `nama_kurir`, `tarif`, `estimasi_hari`, `alamat_tujuan`, `nama_penerima`, `dibuat_pada`) VALUES
(1, 'jne', 'JNE REG', 36000, '2-3 hari', 'Jember, Jawa Timur . Jl. Contoh No. 12', 'Pelanggan Contoh', '2026-11-21 18:49:46'),
(2, 'jne', 'JNE REG', 36000, '2-3 hari', 'Jember, Jawa Timur • Jl. Contoh No. 12', 'Pelanggan Contoh', '2026-11-22 20:40:12'),
(3, 'sicepat', 'SiCepat', 38000, '2-3 hari', 'Jember, Jawa Timur • Jl. Contoh No. 12', 'Pelanggan Contoh', '2026-11-22 22:24:18'),
(4, 'jne', 'JNE REG', 36000, '2-3 hari', 'Jember, Jawa Timur • Jl. Contoh No. 12', 'Pelanggan Contoh', '2026-11-23 14:13:44'),
(5, 'jnt', 'J&T Express', 34000, '1-2 hari', 'Jember, Jawa Timur • Jl. Contoh No. 12', 'Pelanggan Contoh', '2026-11-23 14:21:24'),
(6, 'jne', 'JNE REG', 36000, '2-3 hari', 'Jember, Jawa Timur • Jl. Contoh No. 12', 'Pelanggan Contoh', '2026-11-24 14:11:01'),
(7, 'jne', 'JNE REG', 36000, '2-3 hari', 'Jember, Jawa Timur • Jl. Contoh No. 12', 'Pelanggan Contoh', '2026-11-24 18:32:05'),
(8, 'jne', 'JNE REG', 36000, '2-3 hari', 'Jember, Jawa Timur • Jl. Contoh No. 12', 'Pelanggan Contoh', '2026-11-24 18:49:40'),
(9, 'jne', 'JNE REG', 36000, '2-3 hari', 'Jember, Jawa Timur • Jl. Contoh No. 12', 'Pelanggan Contoh', '2026-11-24 19:08:09'),
(10, 'jne', 'JNE REG', 36000, '2-3 hari', 'Jember, Jawa Timur • Jl. Contoh No. 12', 'Pelanggan Contoh', '2026-11-24 19:08:59'),
(11, 'jne', 'JNE REG', 36000, '2-3 hari', 'Jember, Jawa Timur • Jl. Contoh No. 12', 'Pelanggan Contoh', '2026-11-24 19:11:53'),
(12, 'jne', 'JNE REG', 36000, '2-3 hari', 'Jember, Jawa Timur • Jl. Contoh No. 12', 'Pelanggan Contoh', '2026-11-24 19:23:28'),
(13, 'jnt', 'J&T Express', 34000, '1-2 hari', 'Jember, Jawa Timur • kolor sumenep', 'Contoh Pelanggan', '2026-11-24 19:52:49'),
(14, 'jne', 'JNE REG', 36000, '2-3 hari', 'Jember, Jawa Timur • Jl. Contoh No. 12', 'Contoh Pelanggan', '2026-12-02 17:16:17'),
(15, 'jne', 'JNE REG', 36000, '2-3 hari', 'Sidoarjo, Jawa Timur • Jl. sumenep', 'Contoh Pelanggan', '2026-12-02 18:11:31'),
(16, 'jnt', 'J&T Express', 34000, '1-2 hari', 'Jember, Jawa Timur • Jl. Contoh No. 12', 'Contoh Pelanggan', '2026-12-02 18:24:38'),
(17, 'jne', 'JNE REG', 36000, '2-3 hari', 'Jember, Jawa Timur • Jl. Contoh No. 12', 'Contoh Pelanggan', '2026-12-02 18:35:50'),
(18, 'jnt', 'J&T Express', 34000, '1-2 hari', 'Jember, Jawa Timur • Jl. Contoh No. 12', 'Contoh Pelanggan', '2026-12-02 19:27:55'),
(19, 'jne', 'JNE REG', 36000, '2-3 hari', 'Jember, Jawa Timur • Jl. Contoh No. 12', 'ARIEL', '2026-12-02 19:44:42');

-- --------------------------------------------------------

--
-- Table structure for table `produk`
--

CREATE TABLE `produk` (
  `id_produk` bigint(20) UNSIGNED NOT NULL,
  `nama_produk` varchar(150) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `status_aktif` tinyint(1) NOT NULL DEFAULT 1,
  `dibuat_pada` timestamp NOT NULL DEFAULT current_timestamp(),
  `diperbarui_pada` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` (`id_produk`, `nama_produk`, `deskripsi`, `status_aktif`, `dibuat_pada`, `diperbarui_pada`) VALUES
(1, 'Rengginang Putra Jaya Revisi', 'Deskripsi telah diperbarui melalui API Golang', 1, '2026-11-15 15:08:32', '2026-11-15 15:46:48'),
(2, 'Rengginang Test PPL03', 'Pengujian UPDATE produk PPL03 berhasil', 0, '2026-11-15 18:15:14', '2026-11-15 18:27:51');

-- --------------------------------------------------------

--
-- Table structure for table `reservasi_stok`
--

CREATE TABLE `reservasi_stok` (
  `id` bigint(20) NOT NULL,
  `nomor_pesanan` varchar(64) NOT NULL,
  `id_varian` bigint(20) NOT NULL DEFAULT 1,
  `nama_varian` varchar(100) NOT NULL,
  `jumlah_direservasi` int(11) NOT NULL,
  `status_reservasi` varchar(30) NOT NULL DEFAULT 'menahan_stok',
  `kadaluarsa_pada` datetime NOT NULL,
  `dibuat_pada` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reservasi_stok`
--

INSERT INTO `reservasi_stok` (`id`, `nomor_pesanan`, `id_varian`, `nama_varian`, `jumlah_direservasi`, `status_reservasi`, `kadaluarsa_pada`, `dibuat_pada`) VALUES
(1, 'PJ-20261122-1486', 1, 'Udang Gurih', 2, 'selesai', '2026-11-23 15:06:56', '2026-11-22 15:06:56'),
(2, 'PJ-20261122-1486', 2, 'Bawang Renyah', 1, 'selesai', '2026-11-23 15:06:56', '2026-11-22 15:06:56'),
(3, 'PJ-20261122-4986', 1, 'Udang Gurih', 2, 'selesai', '2026-11-23 15:24:20', '2026-11-22 15:24:20'),
(4, 'PJ-20261122-4986', 2, 'Bawang Renyah', 1, 'selesai', '2026-11-23 15:24:20', '2026-11-22 15:24:20'),
(5, 'PJ-20261123-1869', 1, 'Udang Gurih', 2, 'selesai', '2026-11-24 07:13:48', '2026-11-23 07:13:48'),
(6, 'PJ-20261123-1869', 2, 'Bawang Renyah', 1, 'selesai', '2026-11-24 07:13:48', '2026-11-23 07:13:48'),
(7, 'PJ-20261123-4882', 1, 'Udang Gurih', 2, 'selesai', '2026-11-24 07:21:35', '2026-11-23 07:21:35'),
(8, 'PJ-20261123-4882', 2, 'Bawang Renyah', 1, 'selesai', '2026-11-24 07:21:35', '2026-11-23 07:21:35'),
(9, 'PJ-20261124-8953', 1, 'Udang Gurih', 2, 'selesai', '2026-11-25 07:11:03', '2026-11-24 07:11:03'),
(10, 'PJ-20261124-8953', 2, 'Bawang Renyah', 1, 'selesai', '2026-11-25 07:11:03', '2026-11-24 07:11:03'),
(11, 'PJ-20261124-1214', 1, 'Udang Gurih', 2, 'selesai', '2026-11-25 11:32:07', '2026-11-24 11:32:07'),
(12, 'PJ-20261124-1214', 2, 'Bawang Renyah', 1, 'selesai', '2026-11-25 11:32:07', '2026-11-24 11:32:07'),
(13, 'PJ-20261124-8876', 1, 'Udang Gurih', 2, 'selesai', '2026-11-25 11:49:42', '2026-11-24 11:49:42'),
(14, 'PJ-20261124-8876', 2, 'Bawang Renyah', 1, 'selesai', '2026-11-25 11:49:42', '2026-11-24 11:49:42'),
(15, 'PJ-20261124-4254', 1, 'Udang', 1, 'selesai', '2026-11-25 12:05:21', '2026-11-24 12:05:21'),
(16, 'PJ-20261124-4629', 4, 'Terasi', 1, 'selesai', '2026-11-25 12:08:13', '2026-11-24 12:08:13'),
(17, 'PJ-20261124-7071', 2, 'Bawang', 1, 'selesai', '2026-11-25 12:09:01', '2026-11-24 12:09:01'),
(18, 'PJ-20261124-9813', 4, 'Terasi', 1, 'selesai', '2026-11-25 12:11:58', '2026-11-24 12:11:58'),
(19, 'PJ-20261124-4407', 1, 'Udang', 2, 'selesai', '2026-11-25 12:23:37', '2026-11-24 12:23:37'),
(20, 'PJ-20261124-7292', 0, 'Rengginang Udang', 1, 'selesai', '2026-11-25 12:49:26', '2026-11-24 12:49:26'),
(21, 'PJ-20261124-5479', 2, 'Bawang', 1, 'selesai', '2026-11-25 12:51:03', '2026-11-24 12:51:03'),
(22, 'PJ-20261124-4794', 2, 'Bawang', 1, 'selesai', '2026-11-25 12:52:50', '2026-11-24 12:52:50'),
(23, 'PJ-20261124-4794', 1, 'Udang', 1, 'selesai', '2026-11-25 12:52:50', '2026-11-24 12:52:50'),
(24, 'PJ-20261124-6904', 0, 'Udang Gurih', 2, 'selesai', '2026-11-25 14:01:20', '2026-11-24 14:01:20'),
(25, 'PJ-20261124-6904', 0, 'Bawang Renyah', 1, 'selesai', '2026-11-25 14:01:20', '2026-11-24 14:01:20'),
(26, 'PJ-20261128-5752', 1, 'Udang', 1, 'selesai', '2026-11-29 12:56:40', '2026-11-28 12:56:40'),
(27, 'PJ-20261128-4373', 1, 'Udang', 2, 'selesai', '2026-11-29 13:13:16', '2026-11-28 13:13:16'),
(28, 'PJ-20261201-6172', 1, 'Rengginang Udang', 1, 'selesai', '2026-12-02 06:58:59', '2026-12-01 06:58:59'),
(29, 'PJ-20261201-3030', 1, 'Rengginang Udang', 1, 'selesai', '2026-12-02 07:06:49', '2026-12-01 07:06:49'),
(30, 'PJ-20261201-6581', 1, 'Rengginang Udang', 1, 'selesai', '2026-12-02 07:10:56', '2026-12-01 07:10:56'),
(31, 'PJ-20261201-5585', 1, 'Rengginang Udang', 1, 'selesai', '2026-12-02 07:10:56', '2026-12-01 07:10:56'),
(32, 'PJ-20261201-8609', 1, 'Rengginang Udang', 1, 'selesai', '2026-12-02 07:10:57', '2026-12-01 07:10:57'),
(33, 'PJ-20261201-9754', 1, 'Rengginang Udang', 1, 'selesai', '2026-12-02 07:10:57', '2026-12-01 07:10:57'),
(34, 'PJ-20261201-8417', 1, 'Rengginang Udang', 1, 'selesai', '2026-12-02 07:10:57', '2026-12-01 07:10:57'),
(35, 'PJ-20261201-8805', 1, 'Rengginang Udang', 1, 'selesai', '2026-12-02 07:14:43', '2026-12-01 07:14:43'),
(36, 'PJ-20261201-9169', 1, 'Rengginang Udang', 1, 'selesai', '2026-12-02 07:14:44', '2026-12-01 07:14:44'),
(37, 'PJ-20261201-7111', 1, 'Rengginang Udang', 1, 'selesai', '2026-12-02 07:14:44', '2026-12-01 07:14:44'),
(38, 'PJ-20261201-9502', 1, 'Rengginang Udang', 1, 'selesai', '2026-12-02 07:14:44', '2026-12-01 07:14:44'),
(39, 'PJ-20261201-6330', 1, 'Rengginang Udang', 1, 'selesai', '2026-12-02 07:14:44', '2026-12-01 07:14:44'),
(40, 'PJ-20261201-3765', 1, 'Rengginang Udang', 1, 'selesai', '2026-12-02 07:17:19', '2026-12-01 07:17:19'),
(41, 'PJ-20261201-7307', 1, 'Rengginang Udang', 1, 'selesai', '2026-12-02 07:17:19', '2026-12-01 07:17:19'),
(42, 'PJ-20261201-3497', 2, 'Rengginang Bawang', 1, 'menahan_stok', '2026-12-02 07:40:12', '2026-12-01 07:40:12'),
(43, 'PJ-20261201-5505', 2, 'Rengginang Bawang', 1, 'menahan_stok', '2026-12-02 07:40:12', '2026-12-01 07:40:12'),
(44, 'PJ-20261201-6660', 2, 'Rengginang Bawang', 1, 'menahan_stok', '2026-12-02 07:40:12', '2026-12-01 07:40:12'),
(45, 'PJ-20261201-1499', 2, 'Rengginang Bawang', 1, 'menahan_stok', '2026-12-02 07:40:13', '2026-12-01 07:40:13'),
(46, 'PJ-20261201-9019', 2, 'Rengginang Bawang', 1, 'menahan_stok', '2026-12-02 07:40:13', '2026-12-01 07:40:13'),
(47, 'PJ-20261202-1452', 1, 'Udang', 2, 'menahan_stok', '2026-12-03 09:47:48', '2026-12-02 09:47:48'),
(48, 'PJ-20261202-2716', 1, 'Udang', 1, 'menahan_stok', '2026-12-03 10:16:22', '2026-12-02 10:16:22'),
(49, 'PJ-20261202-7254', 1, 'Udang', 1, 'menahan_stok', '2026-12-03 10:20:32', '2026-12-02 10:20:32'),
(50, 'PJ-20261202-2254', 2, 'Bawang', 1, 'menahan_stok', '2026-12-03 10:29:33', '2026-12-02 10:29:33'),
(51, 'PJ-20261202-2818', 2, 'Bawang', 3, 'menahan_stok', '2026-12-03 10:40:08', '2026-12-02 10:40:08'),
(52, 'PJ-20261202-6437', 4, 'Terasi', 3, 'menahan_stok', '2026-12-03 11:11:35', '2026-12-02 11:11:35'),
(53, 'PJ-20261202-4811', 1, 'Udang', 1, 'menahan_stok', '2026-12-03 11:24:10', '2026-12-02 11:24:10'),
(54, 'PJ-20261202-2148', 2, 'Bawang', 1, 'menahan_stok', '2026-12-03 11:24:43', '2026-12-02 11:24:43'),
(55, 'PJ-20261202-8292', 2, 'Bawang', 1, 'menahan_stok', '2026-12-03 11:35:52', '2026-12-02 11:35:52'),
(56, 'PJ-20261202-6277', 1, 'Udang', 1, 'menahan_stok', '2026-12-03 12:27:58', '2026-12-02 12:27:58'),
(57, 'PJ-20261202-7861', 1, 'Udang', 1, 'menahan_stok', '2026-12-03 12:44:43', '2026-12-02 12:44:43');

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_kalkulasi_ongkir`
--

CREATE TABLE `riwayat_kalkulasi_ongkir` (
  `id` int(11) NOT NULL,
  `asal_kota` varchar(100) NOT NULL DEFAULT 'Kabupaten Situbondo',
  `tujuan_provinsi` varchar(100) NOT NULL,
  `tujuan_kota` varchar(100) NOT NULL,
  `tujuan_kecamatan` varchar(100) NOT NULL,
  `tujuan_kodepos` varchar(10) NOT NULL,
  `berat_gram` int(11) NOT NULL,
  `opsi_layanan_json` text NOT NULL,
  `dibuat_pada` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `riwayat_kalkulasi_ongkir`
--

INSERT INTO `riwayat_kalkulasi_ongkir` (`id`, `asal_kota`, `tujuan_provinsi`, `tujuan_kota`, `tujuan_kecamatan`, `tujuan_kodepos`, `berat_gram`, `opsi_layanan_json`, `dibuat_pada`) VALUES
(1, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-11-21 18:49:46'),
(2, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-11-21 21:21:44'),
(3, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-11-22 20:40:10'),
(4, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-11-22 22:24:14'),
(5, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-11-23 14:13:41'),
(6, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-11-23 14:21:19'),
(7, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-11-24 14:11:00'),
(8, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-11-24 18:31:38'),
(9, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-11-24 18:49:37'),
(10, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-11-24 19:08:08'),
(11, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-11-24 19:08:58'),
(12, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-11-24 19:10:53'),
(13, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-11-24 19:23:26'),
(14, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-11-24 19:52:33'),
(15, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 13:58:57'),
(16, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:06:47'),
(17, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:10:56'),
(18, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:10:56'),
(19, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:10:57'),
(20, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:10:57'),
(21, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:10:57'),
(22, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:14:43'),
(23, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:14:44'),
(24, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:14:44'),
(25, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:14:44'),
(26, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:14:44'),
(27, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:17:19'),
(28, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:17:19'),
(29, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:17:19'),
(30, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:17:20'),
(31, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:17:20'),
(32, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:21:35'),
(33, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:21:35'),
(34, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:21:35'),
(35, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:21:36'),
(36, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:21:36'),
(37, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:40:12'),
(38, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:40:12'),
(39, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:40:12'),
(40, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:40:13'),
(41, 'Kabupaten Situbondo', 'Jawa Timur', 'Situbondo', 'Panarukan', '', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":18000,\"tarif_format\":\"Rp18.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":17000,\"tarif_format\":\"Rp17.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":19000,\"tarif_format\":\"Rp19.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-01 14:40:13'),
(42, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-12-02 17:16:15'),
(43, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Sidoarjo', 'Kecamatan Gedangan', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":30000,\"tarif_format\":\"Rp30.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":30000,\"tarif_format\":\"Rp30.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":32000,\"tarif_format\":\"Rp32.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-12-02 18:11:23'),
(44, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-12-02 18:24:35'),
(45, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-12-02 18:35:49'),
(46, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-12-02 19:27:45'),
(47, 'Kabupaten Situbondo', 'Jawa Timur', 'Kabupaten Jember', 'Kecamatan Kaliwates', '68131', 1350, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":36000,\"tarif_format\":\"Rp36.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":34000,\"tarif_format\":\"Rp34.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":38000,\"tarif_format\":\"Rp38.000\",\"estimasi_hari\":\"2-3 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":1350,\"terpilih\":false}]', '2026-12-02 19:44:40'),
(48, 'Kabupaten Situbondo', 'Jawa Timur', 'Kota Surabaya', 'Kecamatan Wonokromo', '60241', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":15000,\"tarif_format\":\"Rp15.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":14000,\"tarif_format\":\"Rp14.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":16000,\"tarif_format\":\"Rp16.000\",\"estimasi_hari\":\"2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-02 20:26:30'),
(49, 'Kabupaten Situbondo', 'Jawa Timur', 'Kota Surabaya', 'Kecamatan Wonokromo', '60241', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":15000,\"tarif_format\":\"Rp15.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":14000,\"tarif_format\":\"Rp14.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":16000,\"tarif_format\":\"Rp16.000\",\"estimasi_hari\":\"2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-02 20:27:22'),
(50, 'Kabupaten Situbondo', 'Jawa Timur', 'Kota Surabaya', 'Kecamatan Wonokromo', '60241', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":15000,\"tarif_format\":\"Rp15.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":14000,\"tarif_format\":\"Rp14.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":16000,\"tarif_format\":\"Rp16.000\",\"estimasi_hari\":\"2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-02 20:29:51'),
(51, 'Kabupaten Situbondo', 'Jawa Timur', 'Kota Surabaya', 'Kecamatan Wonokromo', '60241', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":15000,\"tarif_format\":\"Rp15.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":14000,\"tarif_format\":\"Rp14.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":16000,\"tarif_format\":\"Rp16.000\",\"estimasi_hari\":\"2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-02 20:31:44'),
(52, 'Kabupaten Situbondo', 'Jawa Timur', 'Kota Surabaya', 'Kecamatan Wonokromo', '60241', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":15000,\"tarif_format\":\"Rp15.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":true},{\"id_kurir\":\"jnt\",\"kode_layanan\":\"EZ\",\"nama_kurir\":\"J\\u0026T Express\",\"tarif\":14000,\"tarif_format\":\"Rp14.000\",\"estimasi_hari\":\"1-2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false},{\"id_kurir\":\"sicepat\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"SiCepat\",\"tarif\":16000,\"tarif_format\":\"Rp16.000\",\"estimasi_hari\":\"2 hari\",\"keterangan\":\"Estimasi dan harga: mengikuti API pengiriman\",\"berat_dihitung_gram\":900,\"terpilih\":false}]', '2026-12-02 20:35:31'),
(53, 'Kabupaten Situbondo', 'Jawa Timur', 'Kota Surabaya', 'Kecamatan Wonokromo', '60241', 900, '[{\"id_kurir\":\"jne\",\"kode_layanan\":\"REG\",\"nama_kurir\":\"JNE REG\",\"tarif\":9000,\"tarif_format\":\"Rp9.000\",\"estimasi_hari\":\"1 - 2 days\",\"keterangan\":\"Tarif langsung dari Biteship API\",\"berat_dihitung_gram\":900,\"terpilih\":true}]', '2026-12-02 20:37:12');

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_mutasi_stok`
--

CREATE TABLE `riwayat_mutasi_stok` (
  `id_mutasi` bigint(20) UNSIGNED NOT NULL,
  `id_varian` bigint(20) UNSIGNED NOT NULL,
  `jenis_mutasi` enum('MASUK','KELUAR','PENYESUAIAN') NOT NULL,
  `mode_stok` enum('RIIL','SIMULASI') NOT NULL DEFAULT 'RIIL',
  `jumlah` int(10) UNSIGNED NOT NULL,
  `stok_sebelum` int(10) UNSIGNED NOT NULL,
  `stok_sesudah` int(10) UNSIGNED NOT NULL,
  `catatan` varchar(255) DEFAULT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `riwayat_mutasi_stok`
--

INSERT INTO `riwayat_mutasi_stok` (`id_mutasi`, `id_varian`, `jenis_mutasi`, `mode_stok`, `jumlah`, `stok_sebelum`, `stok_sesudah`, `catatan`, `dibuat_pada`) VALUES
(1, 1, 'MASUK', 'SIMULASI', 5, 40, 45, 'Pengujian PPL 1.1.4.2 - stok masuk', '2026-11-17 07:58:32'),
(2, 1, 'KELUAR', 'SIMULASI', 3, 45, 42, 'Pengujian PPL 1.1.4.2 - stok keluar', '2026-11-17 07:58:32'),
(3, 1, 'PENYESUAIAN', 'SIMULASI', 8, 42, 50, 'Pengujian PPL 1.1.4.2 - penyesuaian', '2026-11-17 07:58:32'),
(4, 1, 'KELUAR', 'RIIL', 2, 40, 38, 'Penjualan Offline Kasir Langsung (POS-20261124-0101) - PRODUKSI_NYATA', '2026-11-24 14:40:48'),
(6, 1, 'KELUAR', 'RIIL', 3, 38, 35, 'Penjualan Offline Kasir Langsung (POS-20261124-3014) - PRODUKSI_NYATA', '2026-11-24 14:45:13'),
(7, 1, 'KELUAR', 'RIIL', 2, 35, 33, 'Penjualan Offline Kasir Langsung (POS-20261124-3216) - PRODUKSI_NYATA', '2026-11-24 15:52:53'),
(8, 1, 'KELUAR', 'RIIL', 2, 33, 31, 'Penjualan Offline Kasir Langsung (POS-20261124-1472) - PRODUKSI_NYATA', '2026-11-24 16:00:51'),
(9, 1, 'KELUAR', 'RIIL', 2, 31, 29, 'Penjualan Offline Kasir Langsung (POS-20261124-4986) - PRODUKSI_NYATA', '2026-11-24 16:24:04'),
(10, 1, 'MASUK', 'RIIL', 2, 29, 31, 'Pengembalian Stok Pesanan Dibatalkan (PJ-DEMO-0001): Pembatalan oleh Owner: Pelanggan minta batalkan order sebelum dikirim', '2026-11-26 13:23:04'),
(11, 1, 'MASUK', 'RIIL', 1, 31, 32, 'Pengembalian Stok Pesanan Dibatalkan (PJ-CANCEL-1795699879): Pembatalan oleh Owner: Pelanggan minta batalkan order sebelum dikirim', '2026-11-26 13:31:21'),
(12, 1, 'KELUAR', 'RIIL', 1, 32, 31, 'Penjualan Offline Kasir Langsung (POS-20261201-3050) - PRODUKSI_NYATA', '2026-12-01 06:59:13'),
(13, 1, 'KELUAR', 'RIIL', 1, 31, 30, 'Penjualan Offline Kasir Langsung (POS-20261201-2534) - PRODUKSI_NYATA', '2026-12-01 07:07:02'),
(14, 1, 'KELUAR', 'RIIL', 1, 30, 29, 'Penjualan Offline Kasir Langsung (POS-20261201-8500) - PRODUKSI_NYATA', '2026-12-01 07:10:58'),
(15, 1, 'KELUAR', 'RIIL', 1, 29, 28, 'Penjualan Offline Kasir Langsung (POS-20261201-8745) - PRODUKSI_NYATA', '2026-12-01 07:10:58'),
(16, 1, 'KELUAR', 'RIIL', 1, 28, 27, 'Penjualan Offline Kasir Langsung (POS-20261201-8765) - PRODUKSI_NYATA', '2026-12-01 07:10:58'),
(17, 1, 'KELUAR', 'RIIL', 1, 27, 26, 'Penjualan Offline Kasir Langsung (POS-20261201-8780) - PRODUKSI_NYATA', '2026-12-01 07:10:58'),
(18, 1, 'KELUAR', 'RIIL', 1, 26, 25, 'Penjualan Offline Kasir Langsung (POS-20261201-8799) - PRODUKSI_NYATA', '2026-12-01 07:10:58'),
(19, 1, 'KELUAR', 'RIIL', 1, 25, 24, 'Penjualan Offline Kasir Langsung (POS-20261201-5139) - PRODUKSI_NYATA', '2026-12-01 07:14:45'),
(20, 1, 'KELUAR', 'RIIL', 1, 24, 23, 'Penjualan Offline Kasir Langsung (POS-20261201-5271) - PRODUKSI_NYATA', '2026-12-01 07:14:45'),
(21, 1, 'KELUAR', 'RIIL', 1, 23, 22, 'Penjualan Offline Kasir Langsung (POS-20261201-5377) - PRODUKSI_NYATA', '2026-12-01 07:14:45'),
(22, 1, 'KELUAR', 'RIIL', 1, 22, 21, 'Penjualan Offline Kasir Langsung (POS-20261201-5619) - PRODUKSI_NYATA', '2026-12-01 07:14:45'),
(23, 1, 'KELUAR', 'RIIL', 1, 21, 20, 'Penjualan Offline Kasir Langsung (POS-20261201-5801) - PRODUKSI_NYATA', '2026-12-01 07:14:45'),
(24, 1, 'KELUAR', 'RIIL', 1, 20, 19, 'Penjualan Offline Kasir Langsung (POS-20261201-0763) - PRODUKSI_NYATA', '2026-12-01 07:17:20'),
(25, 1, 'KELUAR', 'RIIL', 1, 19, 18, 'Penjualan Offline Kasir Langsung (POS-20261201-0860) - PRODUKSI_NYATA', '2026-12-01 07:17:20'),
(26, 1, 'KELUAR', 'RIIL', 1, 18, 17, 'Penjualan Offline Kasir Langsung (POS-20261201-0875) - PRODUKSI_NYATA', '2026-12-01 07:17:20'),
(27, 1, 'KELUAR', 'RIIL', 1, 17, 16, 'Penjualan Offline Kasir Langsung (POS-20261201-1122) - PRODUKSI_NYATA', '2026-12-01 07:17:21'),
(28, 1, 'KELUAR', 'RIIL', 1, 16, 15, 'Penjualan Offline Kasir Langsung (POS-20261201-1294) - PRODUKSI_NYATA', '2026-12-01 07:17:21'),
(29, 1, 'KELUAR', 'RIIL', 1, 15, 14, 'Penjualan Offline Kasir Langsung (POS-20261201-6816) - PRODUKSI_NYATA', '2026-12-01 07:21:36'),
(30, 1, 'KELUAR', 'RIIL', 1, 14, 13, 'Penjualan Offline Kasir Langsung (POS-20261201-6984) - PRODUKSI_NYATA', '2026-12-01 07:21:36'),
(31, 1, 'KELUAR', 'RIIL', 1, 13, 12, 'Penjualan Offline Kasir Langsung (POS-20261201-7001) - PRODUKSI_NYATA', '2026-12-01 07:21:37'),
(32, 1, 'KELUAR', 'RIIL', 1, 12, 11, 'Penjualan Offline Kasir Langsung (POS-20261201-7134) - PRODUKSI_NYATA', '2026-12-01 07:21:37'),
(33, 1, 'KELUAR', 'RIIL', 1, 11, 10, 'Penjualan Offline Kasir Langsung (POS-20261201-7339) - PRODUKSI_NYATA', '2026-12-01 07:21:37'),
(34, 1, 'KELUAR', 'RIIL', 1, 5000, 4999, 'Penjualan Offline Kasir Langsung (POS-20261201-4273) - PRODUKSI_NYATA', '2026-12-01 07:40:14'),
(35, 1, 'KELUAR', 'RIIL', 1, 4999, 4998, 'Penjualan Offline Kasir Langsung (POS-20261201-4289) - PRODUKSI_NYATA', '2026-12-01 07:40:14'),
(36, 1, 'KELUAR', 'RIIL', 1, 4998, 4997, 'Penjualan Offline Kasir Langsung (POS-20261201-4343) - PRODUKSI_NYATA', '2026-12-01 07:40:14'),
(37, 1, 'KELUAR', 'RIIL', 1, 4997, 4996, 'Penjualan Offline Kasir Langsung (POS-20261201-4352) - PRODUKSI_NYATA', '2026-12-01 07:40:14'),
(38, 1, 'KELUAR', 'RIIL', 1, 4996, 4995, 'Penjualan Offline Kasir Langsung (POS-20261201-4453) - PRODUKSI_NYATA', '2026-12-01 07:40:14');

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_status_pemrosesan`
--

CREATE TABLE `riwayat_status_pemrosesan` (
  `id` bigint(20) NOT NULL,
  `nomor_pesanan` varchar(64) NOT NULL,
  `status_lama` varchar(50) NOT NULL,
  `status_baru` varchar(50) NOT NULL,
  `nomor_resi` varchar(100) DEFAULT '',
  `diubah_oleh` varchar(50) NOT NULL DEFAULT 'Owner',
  `catatan` varchar(255) DEFAULT '',
  `dibuat_pada` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `riwayat_status_pemrosesan`
--

INSERT INTO `riwayat_status_pemrosesan` (`id`, `nomor_pesanan`, `status_lama`, `status_baru`, `nomor_resi`, `diubah_oleh`, `catatan`, `dibuat_pada`) VALUES
(1, 'PJ-DEMO-0002', 'diproses', 'dikirim', 'JNT-9988771122', 'Owner', 'Pesanan diserahkan ke kurir J&T', '2026-11-26 20:22:58'),
(2, 'PJ-DEMO-0002', 'dikirim', 'selesai', '', 'Owner', 'Paket diterima oleh pelanggan', '2026-11-26 20:23:00'),
(3, 'PJ-DEMO-0001', 'menunggu_diproses', 'batal', '', 'Owner', 'Pelanggan minta batalkan order sebelum dikirim', '2026-11-26 20:23:04'),
(4, 'PJ-DEMO-0002', 'diproses', 'dikirim', 'JNT-9988771122', 'Owner', 'Pesanan diserahkan ke kurir J&T', '2026-11-26 20:29:47'),
(5, 'PJ-DEMO-0002', 'dikirim', 'selesai', '', 'Owner', 'Paket diterima oleh pelanggan', '2026-11-26 20:29:49'),
(6, 'PJ-DEMO-0001', 'batal', 'batal', '', 'Owner', 'Pelanggan minta batalkan order sebelum dikirim', '2026-11-26 20:29:53'),
(7, 'PJ-SM-1795699873', 'diproses', 'dikirim', 'JNT-9988771122', 'Owner', 'Pesanan diserahkan ke kurir J&T', '2026-11-26 20:31:15'),
(8, 'PJ-SM-1795699873', 'dikirim', 'selesai', '', 'Owner', 'Paket diterima oleh pelanggan', '2026-11-26 20:31:17'),
(9, 'PJ-CANCEL-1795699879', 'diproses', 'batal', '', 'Owner', 'Pelanggan minta batalkan order sebelum dikirim', '2026-11-26 20:31:21'),
(10, 'PJ-20261202-6277', 'menunggu_diproses', 'dikirim', '', 'Owner', '', '2026-12-02 19:43:21'),
(11, 'PJ-20261202-6277', 'dikirim', 'selesai', '', 'Owner', '', '2026-12-02 19:43:49'),
(12, 'PJ-20261202-7861', 'menunggu_diproses', 'dikirim', '', 'Owner', '', '2026-12-02 19:45:36'),
(13, 'PJ-20261202-7861', 'dikirim', 'selesai', '', 'Owner', '', '2026-12-02 19:45:45');

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_status_transaksi`
--

CREATE TABLE `riwayat_status_transaksi` (
  `id` bigint(20) NOT NULL,
  `nomor_pesanan` varchar(64) NOT NULL,
  `transaction_id` varchar(100) NOT NULL,
  `status_lama` varchar(50) NOT NULL,
  `status_baru` varchar(50) NOT NULL,
  `label_status` varchar(50) NOT NULL,
  `pemicu` varchar(50) NOT NULL DEFAULT 'webhook',
  `dibuat_pada` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sesi_pelanggan`
--

CREATE TABLE `sesi_pelanggan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pelanggan_id` bigint(20) UNSIGNED NOT NULL,
  `token_hash` char(64) NOT NULL,
  `kedaluwarsa_pada` datetime NOT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sesi_pelanggan`
--

INSERT INTO `sesi_pelanggan` (`id`, `pelanggan_id`, `token_hash`, `kedaluwarsa_pada`, `dibuat_pada`) VALUES
(2, 1, '8145573084b2798d6d3939f11d8cabe1163ad294436ad38152b140b41bb27939', '2026-11-17 15:59:54', '2026-11-16 15:59:54'),
(3, 1, '93b1615044d89bf9c6cc7cb44013f86bc04a54613abd564041d6b56060f24018', '2026-11-17 16:00:40', '2026-11-16 16:00:40'),
(4, 1, 'a56d08bdc2b14e1f1ecd214e58f4dc3da845caa244f2f38ebc84feb6e304fff5', '2026-11-17 16:06:43', '2026-11-16 16:06:43'),
(5, 1, '6828e3d366013c27ad749076f2664fecfaf4a5fb81167e1316ef3b2d1b61bf2e', '2026-11-17 16:08:26', '2026-11-16 16:08:26'),
(10, 4, '803407cd56092578dc0381b8c6a98b110d5380ac7cc18c0dd659c7803c62cbf2', '2026-12-02 07:44:02', '2026-12-01 07:44:02'),
(14, 5, 'b907bca60a04b685cc13812bd598a3bed6ceffef3339e62a090957b9cc07910c', '2026-12-03 12:42:40', '2026-12-02 12:42:40');

-- --------------------------------------------------------

--
-- Table structure for table `sesi_pemilik`
--

CREATE TABLE `sesi_pemilik` (
  `id_sesi` bigint(20) UNSIGNED NOT NULL,
  `id_pemilik` int(10) UNSIGNED NOT NULL,
  `token_hash` char(64) NOT NULL,
  `kedaluwarsa_pada` datetime NOT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sesi_pemilik`
--

INSERT INTO `sesi_pemilik` (`id_sesi`, `id_pemilik`, `token_hash`, `kedaluwarsa_pada`, `dibuat_pada`) VALUES
(2, 1, 'ea7fb13359bf2891b98f84829ff256700ca280c33208a21b138d7e591dcf0bfc', '2026-11-14 13:50:17', '2026-11-14 05:50:17'),
(6, 1, '64f28dbb5cee67fc2f9e9b348ed6ae8f51db6dd388fc904f20f702d1e7901411', '2026-11-14 16:51:05', '2026-11-14 08:51:05'),
(11, 1, '78839871fdda3ca9226ced3313343af96b0dea10daa24b165185485ab583bd59', '2026-11-15 02:53:10', '2026-11-14 18:53:10'),
(12, 1, 'ec1874be66cab9e685cf4e6236ea9543f8c02cf80052670c41106bb7a09c9b15', '2026-11-15 03:02:26', '2026-11-14 19:02:26'),
(14, 1, 'b8eb8518f6a282d9f2f89ac7b80c719f46b538ec50f243cf7c54d998ab812b4d', '2026-11-15 03:19:00', '2026-11-14 19:19:00'),
(17, 1, '9053839e3d81f605ea0353d78536421a06e7498311bbe68f684aadfe78e91480', '2026-11-15 05:27:16', '2026-11-14 21:27:16'),
(21, 1, '49073412511443f46fbaed87be50f2755e1ea6ff4803922a0617f708c6d6494a', '2026-11-15 22:57:25', '2026-11-15 14:57:25'),
(22, 1, '56b956a5cfd58cd588e4ea10b26309880fcc2da9f32080bd6094d48de070c9d5', '2026-11-15 23:50:50', '2026-11-15 15:50:50'),
(23, 1, '3d80fa8c5c9e57dcf72dafb013e26c3065ae83ed5f2d16be8e28d8bba95dd0c7', '2026-11-16 01:16:09', '2026-11-15 17:16:09'),
(24, 1, 'c3c1745159340dd3206a98730bce73b9e1923f9de7e475ee038003781515167f', '2026-11-16 01:34:39', '2026-11-15 17:34:39'),
(25, 1, '2ed49bb9d8193f965c55c9dd0994ef0108ece14ba45e96434d6566c6059eb6f8', '2026-11-16 01:58:02', '2026-11-15 17:58:02'),
(26, 1, '9f14ea364cb75bb4f9981866587529bd1112e48a6e6d71a86330120ca17c16d3', '2026-11-17 00:17:36', '2026-11-16 16:17:36'),
(27, 1, 'e9197c0b3ce71f5deafeb556b278bb32436ba3137e00d199ab307e6f85ab3045', '2026-11-17 15:48:26', '2026-11-17 07:48:26'),
(28, 1, '308fc876b7f8fa3e0dafb1055989cd44ae6e8370b6750cfcf085aba9ada07c50', '2026-11-23 14:50:49', '2026-11-23 06:50:49'),
(36, 1, 'b70385f06a9b547bbc7f4858556f2b68de0d5b0695c48d2e3a851eb97e6f2f89', '2026-11-24 13:57:26', '2026-11-24 05:57:26'),
(37, 1, '9114ed43e5a32e9111be9e99874ce901b7a2464de0d16bc326f550e3fd984d5b', '2026-11-24 21:25:17', '2026-11-24 13:25:17'),
(38, 1, '581c9390cf070b075cef6303d59ce88fa9aec6e4ab6a1e21b1772e65caa2621b', '2026-11-24 22:30:45', '2026-11-24 14:30:45'),
(39, 1, '05d5abdf68322ec285bbf59e2348281644c99c2f57d59b7c1957f5ff3d739048', '2026-11-26 20:46:41', '2026-11-26 12:46:41'),
(40, 1, 'aebafada7516ad9faccddd6f9bd8504ef96257e5a2ec839d7b6bea0a77439e85', '2026-11-26 21:07:12', '2026-11-26 13:07:12'),
(41, 1, 'e61cfec244e7ecd576d21e83b39057174d845bd6c16c0c9e9b1351faf8f67521', '2026-11-26 22:08:08', '2026-11-26 14:08:08'),
(42, 1, '7d4d396942271b38f3f9c6dac88c3ee72473b8d837c16b611471995285258a9a', '2026-11-26 23:18:59', '2026-11-26 15:18:59'),
(43, 1, '8f60d659b5b5f6443e9f63b0720413665cbef9c5387d1307af255f51db4a969c', '2026-12-01 14:58:30', '2026-12-01 06:58:30'),
(44, 1, '4c065cf013b6655611241c931f9d723486e6b2a384e7f4d147a1b39a140e249b', '2026-12-01 15:00:57', '2026-12-01 07:00:57'),
(45, 1, '316ada60142f3fdae6111afdc7d1e64be5c1aeed7bde791ad3ef7449684c181e', '2026-12-01 15:03:56', '2026-12-01 07:03:56'),
(46, 1, '0b0d76c9aa89426e538f4c3db853c048501e266f645793138a06a6b7040067b3', '2026-12-01 15:06:20', '2026-12-01 07:06:20'),
(47, 1, '5d8c25690dae928cf7d43435606f40935a7351acd4331641fbb48b6be1d226da', '2026-12-01 15:10:56', '2026-12-01 07:10:56'),
(48, 1, 'e4be982d44da31d4a0dcf830329f20a052f948149bbb5ce65695174ee656429a', '2026-12-01 15:14:43', '2026-12-01 07:14:43'),
(49, 1, '243d982de13392944a2c4e714c63448092e79cb4bc0a1ce72d40830bde4b9be6', '2026-12-01 15:17:19', '2026-12-01 07:17:19'),
(50, 1, '0546a0443df9181be0498d798f4511ed4c69444ab523d7204e5f522619660171', '2026-12-01 15:21:35', '2026-12-01 07:21:35'),
(51, 1, 'b48b6d06e99d2923e06483779e02aaf851bee26d181bab478a8900e2053ad0d5', '2026-12-01 15:40:12', '2026-12-01 07:40:12'),
(52, 1, 'c91cc09e3fb3dd11405039b1bedfb678b2a8049e6b524c773f165e6991ca3b7b', '2026-12-02 19:52:56', '2026-12-02 11:52:56'),
(53, 1, '122e09b8bcb01a55270c5b8912c7d0afd8d3baf147e0c9eab95da0367c927803', '2026-12-02 19:56:58', '2026-12-02 11:56:58'),
(54, 1, '7991fb4fd834933716e703cbf519b687b08b79d36655f595510810ede75ca2cf', '2026-12-02 20:29:13', '2026-12-02 12:29:13');

-- --------------------------------------------------------

--
-- Table structure for table `snapshot_item_pesanan`
--

CREATE TABLE `snapshot_item_pesanan` (
  `id` bigint(20) NOT NULL,
  `id_pesanan` bigint(20) NOT NULL,
  `nomor_pesanan` varchar(64) NOT NULL,
  `id_varian` bigint(20) NOT NULL DEFAULT 1,
  `id_produk` varchar(50) NOT NULL,
  `nama_produk` varchar(150) NOT NULL,
  `nama_varian` varchar(100) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_satuan_snapshot` int(11) NOT NULL,
  `subtotal_snapshot` int(11) NOT NULL,
  `berat_satuan_gram` int(11) NOT NULL DEFAULT 500,
  `dibuat_pada` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `snapshot_item_pesanan`
--

INSERT INTO `snapshot_item_pesanan` (`id`, `id_pesanan`, `nomor_pesanan`, `id_varian`, `id_produk`, `nama_produk`, `nama_varian`, `jumlah`, `harga_satuan_snapshot`, `subtotal_snapshot`, `berat_satuan_gram`, `dibuat_pada`) VALUES
(1, 1, 'PJ-20261122-1486', 1, 'prod-1', 'Rengginang Udang', 'Udang Gurih', 2, 28000, 56000, 0, '2026-11-22 15:06:56'),
(2, 1, 'PJ-20261122-1486', 2, 'prod-2', 'Rengginang Bawang', 'Bawang Renyah', 1, 28000, 28000, 0, '2026-11-22 15:06:56'),
(3, 2, 'PJ-20261122-1153', 0, 'prod-1', 'Rengginang Udang', 'Udang', 999, 28000, 27972000, 0, '2026-11-22 15:09:11'),
(4, 3, 'PJ-20261122-4986', 1, 'prod-1', 'Rengginang Udang', 'Udang Gurih', 2, 28000, 56000, 500, '2026-11-22 15:24:20'),
(5, 3, 'PJ-20261122-4986', 2, 'prod-2', 'Rengginang Bawang', 'Bawang Renyah', 1, 28000, 28000, 350, '2026-11-22 15:24:20'),
(6, 4, 'PJ-20261123-1869', 1, 'prod-1', 'Rengginang Udang', 'Udang Gurih', 2, 28000, 56000, 500, '2026-11-23 07:13:48'),
(7, 4, 'PJ-20261123-1869', 2, 'prod-2', 'Rengginang Bawang', 'Bawang Renyah', 1, 28000, 28000, 350, '2026-11-23 07:13:48'),
(8, 5, 'PJ-20261123-4882', 1, 'prod-1', 'Rengginang Udang', 'Udang Gurih', 2, 28000, 56000, 500, '2026-11-23 07:21:35'),
(9, 5, 'PJ-20261123-4882', 2, 'prod-2', 'Rengginang Bawang', 'Bawang Renyah', 1, 28000, 28000, 350, '2026-11-23 07:21:35'),
(10, 11, 'PJ-20261124-8953', 1, 'prod-1', 'Rengginang Udang', 'Udang Gurih', 2, 28000, 56000, 500, '2026-11-24 07:11:03'),
(11, 11, 'PJ-20261124-8953', 2, 'prod-2', 'Rengginang Bawang', 'Bawang Renyah', 1, 28000, 28000, 350, '2026-11-24 07:11:03'),
(12, 12, 'PJ-20261124-1214', 1, 'prod-1', 'Rengginang Udang', 'Udang Gurih', 2, 28000, 56000, 500, '2026-11-24 11:32:07'),
(13, 12, 'PJ-20261124-1214', 2, 'prod-2', 'Rengginang Bawang', 'Bawang Renyah', 1, 28000, 28000, 350, '2026-11-24 11:32:07'),
(14, 13, 'PJ-20261124-8876', 1, 'prod-1', 'Rengginang Udang', 'Udang Gurih', 2, 28000, 56000, 500, '2026-11-24 11:49:42'),
(15, 13, 'PJ-20261124-8876', 2, 'prod-2', 'Rengginang Bawang', 'Bawang Renyah', 1, 28000, 28000, 350, '2026-11-24 11:49:42'),
(16, 14, 'PJ-20261124-4254', 1, 'udang', 'Rengginang Udang', 'Udang', 1, 28000, 28000, 450, '2026-11-24 12:05:21'),
(17, 15, 'PJ-20261124-4629', 4, 'terasi', 'Rengginang Terasi', 'Terasi', 1, 28000, 28000, 450, '2026-11-24 12:08:13'),
(18, 16, 'PJ-20261124-7071', 2, 'bawang', 'Rengginang Bawang', 'Bawang', 1, 28000, 28000, 450, '2026-11-24 12:09:01'),
(19, 17, 'PJ-20261124-9813', 4, 'terasi', 'Rengginang Terasi', 'Terasi', 1, 28000, 28000, 450, '2026-11-24 12:11:58'),
(20, 18, 'PJ-20261124-4407', 1, 'udang', 'Rengginang Udang', 'Udang', 2, 28000, 56000, 450, '2026-11-24 12:23:37'),
(21, 19, 'PJ-20261124-7292', 0, '1', 'Rengginang Udang', '', 1, 28000, 28000, 0, '2026-11-24 12:49:26'),
(22, 20, 'PJ-20261124-5479', 2, 'bawang', 'Rengginang Bawang', 'Bawang', 1, 28000, 28000, 450, '2026-11-24 12:51:03'),
(23, 21, 'PJ-20261124-4794', 2, 'bawang', 'Rengginang Bawang', 'Bawang', 1, 28000, 28000, 450, '2026-11-24 12:52:50'),
(24, 21, 'PJ-20261124-4794', 1, 'udang', 'Rengginang Udang', 'Udang', 1, 28000, 28000, 450, '2026-11-24 12:52:50'),
(25, 23, 'PJ-20261124-6904', 0, 'prod-1', 'Rengginang Udang', 'Udang Gurih', 2, 28000, 56000, 0, '2026-11-24 14:01:20'),
(26, 23, 'PJ-20261124-6904', 0, 'prod-2', 'Rengginang Bawang', 'Bawang Renyah', 1, 28000, 28000, 0, '2026-11-24 14:01:20'),
(27, 28, 'PJ-20261128-5752', 1, 'udang', 'Rengginang Udang', 'Udang', 1, 28000, 28000, 450, '2026-11-28 12:56:40'),
(28, 29, 'PJ-20261128-4373', 1, 'udang', 'Rengginang Udang', 'Udang', 2, 28000, 56000, 450, '2026-11-28 13:13:16'),
(29, 30, 'PJ-20261201-6172', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 06:58:59'),
(30, 32, 'PJ-20261201-3030', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:06:49'),
(31, 34, 'PJ-20261201-6581', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:10:56'),
(32, 35, 'PJ-20261201-5585', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:10:56'),
(33, 36, 'PJ-20261201-8609', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:10:57'),
(34, 37, 'PJ-20261201-9754', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:10:57'),
(35, 38, 'PJ-20261201-8417', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:10:57'),
(36, 43, 'PJ-20261201-8805', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:14:43'),
(37, 44, 'PJ-20261201-9169', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:14:44'),
(38, 45, 'PJ-20261201-7111', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:14:44'),
(39, 46, 'PJ-20261201-9502', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:14:44'),
(40, 47, 'PJ-20261201-6330', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:14:44'),
(41, 52, 'PJ-20261201-3765', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:17:19'),
(42, 53, 'PJ-20261201-7307', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:17:19'),
(43, 54, 'PJ-20261201-1100', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:17:19'),
(44, 55, 'PJ-20261201-2803', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:17:20'),
(45, 56, 'PJ-20261201-5207', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:17:20'),
(46, 60, 'PJ-20261201-2501', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:18:21'),
(47, 61, 'PJ-20261201-8148', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:18:23'),
(48, 62, 'PJ-20261201-1262', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:18:25'),
(49, 63, 'PJ-20261201-3388', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:18:27'),
(50, 64, 'PJ-20261201-1217', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:18:30'),
(51, 65, 'PJ-20261201-5050', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:21:35'),
(52, 66, 'PJ-20261201-2853', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:21:35'),
(53, 67, 'PJ-20261201-7640', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:21:35'),
(54, 68, 'PJ-20261201-7209', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:21:36'),
(55, 69, 'PJ-20261201-9101', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:21:36'),
(56, 73, 'PJ-20261201-4930', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:33:47'),
(57, 74, 'PJ-20261201-5607', 1, '', '', 'Rengginang Udang', 1, 28000, 28000, 0, '2026-12-01 07:36:07'),
(58, 75, 'PJ-20261201-3497', 2, '', '', 'Rengginang Bawang', 1, 28000, 28000, 0, '2026-12-01 07:40:12'),
(59, 76, 'PJ-20261201-5505', 2, '', '', 'Rengginang Bawang', 1, 28000, 28000, 0, '2026-12-01 07:40:12'),
(60, 77, 'PJ-20261201-6660', 2, '', '', 'Rengginang Bawang', 1, 28000, 28000, 0, '2026-12-01 07:40:12'),
(61, 78, 'PJ-20261201-1499', 2, '', '', 'Rengginang Bawang', 1, 28000, 28000, 0, '2026-12-01 07:40:13'),
(62, 79, 'PJ-20261201-9019', 2, '', '', 'Rengginang Bawang', 1, 28000, 28000, 0, '2026-12-01 07:40:13'),
(63, 84, 'PJ-20261202-1452', 1, 'udang', 'Rengginang Udang', 'Udang', 2, 28000, 56000, 450, '2026-12-02 09:47:48'),
(64, 85, 'PJ-20261202-2716', 1, 'udang', 'Rengginang Udang', 'Udang', 1, 28000, 28000, 450, '2026-12-02 10:16:22'),
(65, 86, 'PJ-20261202-7254', 1, 'udang', 'Rengginang Udang', 'Udang', 1, 28000, 28000, 450, '2026-12-02 10:20:32'),
(66, 87, 'PJ-20261202-2254', 2, 'bawang', 'Rengginang Bawang', 'Bawang', 1, 28000, 28000, 450, '2026-12-02 10:29:33'),
(67, 88, 'PJ-20261202-2818', 2, 'bawang', 'Rengginang Bawang', 'Bawang', 3, 28000, 84000, 450, '2026-12-02 10:40:08'),
(68, 89, 'PJ-20261202-6437', 4, 'terasi', 'Rengginang Terasi', 'Terasi', 3, 28000, 84000, 450, '2026-12-02 11:11:35'),
(69, 90, 'PJ-20261202-4811', 1, 'udang', 'Rengginang Udang', 'Udang', 1, 28000, 28000, 450, '2026-12-02 11:24:10'),
(70, 91, 'PJ-20261202-2148', 2, 'bawang', 'Rengginang Bawang', 'Bawang', 1, 28000, 28000, 450, '2026-12-02 11:24:43'),
(71, 92, 'PJ-20261202-8292', 2, 'bawang', 'Rengginang Bawang', 'Bawang', 1, 28000, 28000, 450, '2026-12-02 11:35:52'),
(72, 93, 'PJ-20261202-6277', 1, 'udang', 'Rengginang Udang', 'Udang', 1, 28000, 28000, 450, '2026-12-02 12:27:58'),
(73, 94, 'PJ-20261202-7861', 1, 'udang', 'Rengginang Udang', 'Udang', 1, 28000, 28000, 450, '2026-12-02 12:44:43');

-- --------------------------------------------------------

--
-- Table structure for table `stok_simulasi`
--

CREATE TABLE `stok_simulasi` (
  `id_varian` bigint(20) UNSIGNED NOT NULL,
  `stok_simulasi` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `dibuat_pada` timestamp NOT NULL DEFAULT current_timestamp(),
  `diperbarui_pada` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stok_simulasi`
--

INSERT INTO `stok_simulasi` (`id_varian`, `stok_simulasi`, `dibuat_pada`, `diperbarui_pada`) VALUES
(1, 5000, '2026-11-17 07:58:32', '2026-12-01 07:34:56');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` bigint(20) UNSIGNED NOT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id_transaksi`, `dibuat_pada`) VALUES
(1, '2026-11-15 15:52:26'),
(2, '2026-11-15 15:54:23');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_pembayaran_gateway`
--

CREATE TABLE `transaksi_pembayaran_gateway` (
  `id` bigint(20) NOT NULL,
  `id_pesanan` bigint(20) DEFAULT NULL,
  `nomor_pesanan` varchar(64) NOT NULL,
  `nomor_invoice` varchar(64) DEFAULT NULL,
  `transaction_id` varchar(100) NOT NULL,
  `payment_type` varchar(50) NOT NULL,
  `bank` varchar(30) DEFAULT NULL,
  `va_number` varchar(100) DEFAULT NULL,
  `qr_url` text DEFAULT NULL,
  `qr_string` text DEFAULT NULL,
  `gross_amount` bigint(20) NOT NULL,
  `transaction_status` varchar(50) NOT NULL DEFAULT 'pending',
  `fraud_status` varchar(50) DEFAULT 'accept',
  `raw_gateway_response` text DEFAULT NULL,
  `dibuat_pada` datetime DEFAULT current_timestamp(),
  `diperbarui_pada` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transaksi_pembayaran_gateway`
--

INSERT INTO `transaksi_pembayaran_gateway` (`id`, `id_pesanan`, `nomor_pesanan`, `nomor_invoice`, `transaction_id`, `payment_type`, `bank`, `va_number`, `qr_url`, `qr_string`, `gross_amount`, `transaction_status`, `fraud_status`, `raw_gateway_response`, `dibuat_pada`, `diperbarui_pada`) VALUES
(1, 1, 'PJ-20261124-001', 'INV-PJ-20261124-001', 'trx-sandbox-1795501569', 'qris', 'bca', '', 'https://api.sandbox.midtrans.com/v2/qris/trx-sandbox-1795501514/qr-code', '00020101021226580016ID.CO.MIDTRANS0118PJ-20261124-0015204581253033605401200005802ID', 120000, '', 'accept', '{\"error\":\"Access denied\"}', '2026-11-24 13:25:14', '2026-11-24 13:26:09'),
(2, 1, 'PJ-20261124-001', 'INV-PJ-20261124-001', 'trx-sandbox-1795501569', 'qris', 'bca', '', 'https://api.sandbox.midtrans.com/v2/qris/trx-sandbox-1795501526/qr-code', '00020101021226580016ID.CO.MIDTRANS0118PJ-20261124-0015204581253033605401200005802ID', 120000, '', 'accept', '{\"error\":\"Access denied\"}', '2026-11-24 13:25:26', '2026-11-24 13:26:09'),
(3, 1, 'PJ-20261124-002', 'INV-PJ-20261124-002', 'trx-sandbox-1795501551', 'bank_transfer', 'bca', '8801261124002', '', '', 120000, 'pending', 'accept', '{\"error\":\"Access denied\"}', '2026-11-24 13:25:51', '2026-11-24 13:25:51'),
(4, 1, 'PJ-DEMO-0001', 'INV-PJ-DEMO-0001', 'trx-sim-1795528827', 'qris', 'bca', '', 'https://api.sandbox.midtrans.com/v2/qris/trx-sandbox-1795502223/qr-code', '00020101021226580016ID.CO.MIDTRANS0118PJ-DEMO-00015204581253033605401200005802ID', 120000, 'settlement', 'accept', '{\"error\":\"Access denied\"}', '2026-11-24 13:37:03', '2026-11-24 21:00:27'),
(5, 1, 'PJ-DEMO-0002', 'INV-PJ-DEMO-0002', 'trx-sandbox-1795502223', 'bank_transfer', 'bca', '88012DEMO0002', '', '', 120000, 'pending', 'accept', '{\"error\":\"Access denied\"}', '2026-11-24 13:37:03', '2026-11-24 13:37:03'),
(6, NULL, 'PJ-DEMO-0001', 'INV-PJ-DEMO-0001', 'trx-sim-1795528827', 'qris', NULL, NULL, NULL, NULL, 120000, 'settlement', 'accept', NULL, '2026-11-24 13:37:04', '2026-11-24 21:00:27'),
(7, 1, 'PJ-20261124-999', 'INV-PJ-20261124-999', 'trx-sim-1795502542', 'qris', 'bca', '', 'https://api.sandbox.midtrans.com/v2/qris/trx-sandbox-1795502542/qr-code', '00020101021226580016ID.CO.MIDTRANS0118PJ-20261124-9995204581253033605401200005802ID', 120000, '', 'accept', '{\"error\":\"Access denied\"}', '2026-11-24 13:42:22', '2026-11-24 13:42:23'),
(8, NULL, 'PJ-20261124-999', 'INV-PJ-20261124-999', 'trx-sim-1795502542', 'qris', NULL, NULL, NULL, NULL, 120000, '', 'accept', NULL, '2026-11-24 13:42:23', '2026-11-24 13:42:23'),
(9, 1, 'PJ-20261124-777', 'INV-PJ-20261124-777', 'trx-sim-1795504083', 'qris', 'bca', '', 'https://api.sandbox.midtrans.com/v2/qris/trx-sandbox-1795502785/qr-code', '00020101021226580016ID.CO.MIDTRANS0118PJ-20261124-7775204581253033605401200005802ID', 120000, 'settlement', 'accept', '{\"error\":\"Access denied\"}', '2026-11-24 13:46:25', '2026-11-24 14:08:03'),
(10, 1, 'PJ-20261124-778', 'INV-PJ-20261124-778', 'trx-sandbox-1795504083', 'bank_transfer', 'bca', '8801261124778', '', '', 120000, 'pending', 'accept', '{\"error\":\"Access denied\"}', '2026-11-24 13:46:25', '2026-11-24 14:08:03'),
(11, NULL, 'PJ-20261124-777', 'INV-PJ-20261124-777', 'trx-sim-1795504083', 'qris', 'bca', '', 'https://api.sandbox.midtrans.com/v2/qris/trx-sandbox-1795503799/qr-code', '00020101021226580016ID.CO.MIDTRANS0118PJ-20261124-7775204581253033605401200005802ID', 120000, 'settlement', 'accept', '{\"error\":\"Access denied\"}', '2026-11-24 13:46:25', '2026-11-24 14:08:03'),
(12, NULL, 'PJ-20261124-777', 'INV-PJ-20261124-777', 'trx-sim-1795504083', 'qris', 'bca', '', 'https://api.sandbox.midtrans.com/v2/qris/trx-sandbox-1795504083/qr-code', '00020101021226580016ID.CO.MIDTRANS0118PJ-20261124-7775204581253033605401200005802ID', 120000, 'settlement', 'accept', '{\"error\":\"Access denied\"}', '2026-11-24 14:03:19', '2026-11-24 14:08:03'),
(13, 11, 'PJ-20261124-8953', 'INV-20261124-8713', 'e0320211-1920-4041-8f6e-2ef334d0e4f1', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Fe0320211-1920-4041-8f6e-2ef334d0e4f1', 'https://app.sandbox.midtrans.com/snap/v4/redirection/e0320211-1920-4041-8f6e-2ef334d0e4f1', 120000, 'pending', 'accept', '{\"token\":\"e0320211-1920-4041-8f6e-2ef334d0e4f1\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/e0320211-1920-4041-8f6e-2ef334d0e4f1\"}', '2026-11-24 14:11:06', '2026-11-24 18:27:36'),
(14, 12, 'PJ-20261124-1214', 'INV-20261124-4454', '6782503e-fdef-44b0-b4cf-677ef68c7396', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2F6782503e-fdef-44b0-b4cf-677ef68c7396', 'https://app.sandbox.midtrans.com/snap/v4/redirection/6782503e-fdef-44b0-b4cf-677ef68c7396', 120000, 'pending', 'accept', '{\"token\":\"6782503e-fdef-44b0-b4cf-677ef68c7396\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/6782503e-fdef-44b0-b4cf-677ef68c7396\"}', '2026-11-24 18:32:10', '2026-11-24 18:32:10'),
(15, 12, 'PJ-20261124-1214', 'INV-20261124-4454', '8fd5f00a-f578-4e4e-bccb-178b171450b4', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2F8fd5f00a-f578-4e4e-bccb-178b171450b4', 'https://app.sandbox.midtrans.com/snap/v4/redirection/8fd5f00a-f578-4e4e-bccb-178b171450b4', 120000, 'pending', 'accept', '{\"token\":\"8fd5f00a-f578-4e4e-bccb-178b171450b4\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/8fd5f00a-f578-4e4e-bccb-178b171450b4\"}', '2026-11-24 18:32:10', '2026-11-24 18:32:10'),
(16, 13, 'PJ-20261124-8876', 'INV-20261124-9122', 'fb0bb2f4-b440-41ed-a8a8-f2401dab4022', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Ffb0bb2f4-b440-41ed-a8a8-f2401dab4022', 'https://app.sandbox.midtrans.com/snap/v4/redirection/fb0bb2f4-b440-41ed-a8a8-f2401dab4022', 120000, 'pending', 'accept', '{\"token\":\"fb0bb2f4-b440-41ed-a8a8-f2401dab4022\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/fb0bb2f4-b440-41ed-a8a8-f2401dab4022\"}', '2026-11-24 18:49:46', '2026-11-24 18:49:46'),
(17, 14, 'PJ-20261124-4254', 'INV-20261124-3087', 'cb51fe47-9173-4559-ad36-12bf2f3c3f3c', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Fcb51fe47-9173-4559-ad36-12bf2f3c3f3c', 'https://app.sandbox.midtrans.com/snap/v4/redirection/cb51fe47-9173-4559-ad36-12bf2f3c3f3c', 64000, 'pending', 'accept', '{\"token\":\"cb51fe47-9173-4559-ad36-12bf2f3c3f3c\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/cb51fe47-9173-4559-ad36-12bf2f3c3f3c\"}', '2026-11-24 19:06:11', '2026-11-24 19:06:11'),
(18, 15, 'PJ-20261124-4629', 'INV-20261124-2103', 'b2911f99-148b-4c10-a102-56739fc5bb12', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Fb2911f99-148b-4c10-a102-56739fc5bb12', 'https://app.sandbox.midtrans.com/snap/v4/redirection/b2911f99-148b-4c10-a102-56739fc5bb12', 64000, 'pending', 'accept', '{\"token\":\"b2911f99-148b-4c10-a102-56739fc5bb12\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/b2911f99-148b-4c10-a102-56739fc5bb12\"}', '2026-11-24 19:08:16', '2026-11-24 19:08:16'),
(19, 16, 'PJ-20261124-7071', 'INV-20261124-2206', '5d6f2e66-031a-4f4c-a5d7-8568592ff365', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2F5d6f2e66-031a-4f4c-a5d7-8568592ff365', 'https://app.sandbox.midtrans.com/snap/v4/redirection/5d6f2e66-031a-4f4c-a5d7-8568592ff365', 64000, 'pending', 'accept', '{\"token\":\"5d6f2e66-031a-4f4c-a5d7-8568592ff365\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/5d6f2e66-031a-4f4c-a5d7-8568592ff365\"}', '2026-11-24 19:09:03', '2026-11-24 19:09:03'),
(20, 17, 'PJ-20261124-9813', 'INV-20261124-8799', '256b08ee-ce9b-4bf6-8d57-0850ed18eaad', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2F256b08ee-ce9b-4bf6-8d57-0850ed18eaad', 'https://app.sandbox.midtrans.com/snap/v4/redirection/256b08ee-ce9b-4bf6-8d57-0850ed18eaad', 64000, 'pending', 'accept', '{\"token\":\"256b08ee-ce9b-4bf6-8d57-0850ed18eaad\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/256b08ee-ce9b-4bf6-8d57-0850ed18eaad\"}', '2026-11-24 19:12:01', '2026-11-24 19:12:01'),
(21, 17, 'PJ-20261124-9813', 'INV-20261124-8799', '765110a5-dc78-4fb2-8607-803d999e6b2c', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2F765110a5-dc78-4fb2-8607-803d999e6b2c', 'https://app.sandbox.midtrans.com/snap/v4/redirection/765110a5-dc78-4fb2-8607-803d999e6b2c', 64000, 'pending', 'accept', '{\"token\":\"765110a5-dc78-4fb2-8607-803d999e6b2c\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/765110a5-dc78-4fb2-8607-803d999e6b2c\"}', '2026-11-24 19:12:01', '2026-11-24 19:12:01'),
(22, 18, 'PJ-20261124-4407', 'INV-20261124-5723', '7bc02f8b-a5f9-4ba2-8e49-8a2e9c498940', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2F7bc02f8b-a5f9-4ba2-8e49-8a2e9c498940', 'https://app.sandbox.midtrans.com/snap/v4/redirection/7bc02f8b-a5f9-4ba2-8e49-8a2e9c498940', 92000, 'pending', 'accept', '{\"token\":\"7bc02f8b-a5f9-4ba2-8e49-8a2e9c498940\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/7bc02f8b-a5f9-4ba2-8e49-8a2e9c498940\"}', '2026-11-24 19:23:42', '2026-11-24 19:23:43'),
(23, 20, 'PJ-20261124-5479', 'INV-20261124-2654', 'bfd4a5e5-9042-46f5-b04e-bfa28d75461f', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Fbfd4a5e5-9042-46f5-b04e-bfa28d75461f', 'https://app.sandbox.midtrans.com/snap/v4/redirection/bfd4a5e5-9042-46f5-b04e-bfa28d75461f', 28000, 'pending', 'accept', '{\"token\":\"bfd4a5e5-9042-46f5-b04e-bfa28d75461f\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/bfd4a5e5-9042-46f5-b04e-bfa28d75461f\"}', '2026-11-24 19:51:06', '2026-11-24 19:51:06'),
(24, 21, 'PJ-20261124-4794', 'INV-20261124-4682', 'cbc441f2-4602-4908-a13d-c4237f23440b', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Fcbc441f2-4602-4908-a13d-c4237f23440b', 'https://app.sandbox.midtrans.com/snap/v4/redirection/cbc441f2-4602-4908-a13d-c4237f23440b', 90000, 'pending', 'accept', '{\"token\":\"cbc441f2-4602-4908-a13d-c4237f23440b\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/cbc441f2-4602-4908-a13d-c4237f23440b\"}', '2026-11-24 19:52:53', '2026-11-24 20:24:54'),
(25, 1, 'PJ-TEST-QA', 'INV-PJ-TEST-QA', 'trx-sim-1795535439', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Ff5dd8fc7-ba0d-45a5-9e44-ae4f0d1af31a', 'https://app.sandbox.midtrans.com/snap/v4/redirection/f5dd8fc7-ba0d-45a5-9e44-ae4f0d1af31a', 120000, 'settlement', 'accept', '{\"token\":\"f5dd8fc7-ba0d-45a5-9e44-ae4f0d1af31a\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/f5dd8fc7-ba0d-45a5-9e44-ae4f0d1af31a\"}', '2026-11-24 22:50:35', '2026-11-24 22:50:39'),
(26, 1, 'PJ-QA03-0001', 'INV-PJ-QA03-0001', 'trx-qa03-settle-01', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Fd47c5555-07a1-41ad-a72d-916162eb4145', 'https://app.sandbox.midtrans.com/snap/v4/redirection/d47c5555-07a1-41ad-a72d-916162eb4145', 120000, 'settlement', 'accept', '{\"token\":\"d47c5555-07a1-41ad-a72d-916162eb4145\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/d47c5555-07a1-41ad-a72d-916162eb4145\"}', '2026-11-24 22:52:34', '2026-11-24 23:23:54'),
(27, 1, 'PJ-QA03-0002', 'INV-PJ-QA03-0002', '95ecbeed-be8f-4b14-b467-9396ad20cc3a', 'bank_transfer', 'bca', '88012QA030002', '', '', 120000, 'pending', 'accept', '{\"token\":\"95ecbeed-be8f-4b14-b467-9396ad20cc3a\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/95ecbeed-be8f-4b14-b467-9396ad20cc3a\"}', '2026-11-24 22:52:36', '2026-11-24 23:23:48'),
(28, NULL, 'PJ-QA03-EXPIRE', 'INV-PJ-QA03-EXPIRE', '', 'qris', NULL, NULL, NULL, NULL, 120000, 'expire', 'accept', NULL, '2026-11-24 22:52:44', '2026-11-24 23:23:56'),
(29, NULL, 'PJ-QA03-DENY', 'INV-PJ-QA03-DENY', '', 'qris', NULL, NULL, NULL, NULL, 120000, 'deny', 'accept', NULL, '2026-11-24 22:52:46', '2026-11-24 23:23:58'),
(30, 28, 'PJ-20261128-5752', 'INV-20261128-9661', '7f24a3f4-0de3-4681-9a27-461ced7477d0', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2F7f24a3f4-0de3-4681-9a27-461ced7477d0', 'https://app.sandbox.midtrans.com/snap/v4/redirection/7f24a3f4-0de3-4681-9a27-461ced7477d0', 28000, 'pending', 'accept', '{\"token\":\"7f24a3f4-0de3-4681-9a27-461ced7477d0\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/7f24a3f4-0de3-4681-9a27-461ced7477d0\"}', '2026-11-28 19:56:45', '2026-11-28 19:57:14'),
(31, 29, 'PJ-20261128-4373', 'INV-20261128-8043', 'da12c157-1135-4856-87c6-ff1e7a1ad0a8', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Fda12c157-1135-4856-87c6-ff1e7a1ad0a8', 'https://app.sandbox.midtrans.com/snap/v4/redirection/da12c157-1135-4856-87c6-ff1e7a1ad0a8', 56000, 'pending', 'accept', '{\"token\":\"da12c157-1135-4856-87c6-ff1e7a1ad0a8\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/da12c157-1135-4856-87c6-ff1e7a1ad0a8\"}', '2026-11-28 20:13:30', '2026-11-28 21:10:33'),
(32, 1, 'PJ-MYSQL-TEST-001', 'INV-PJ-MYSQL-TEST-001', 'f45eb2cc-bd7a-407c-8a77-71823125751f', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Ff45eb2cc-bd7a-407c-8a77-71823125751f', 'https://app.sandbox.midtrans.com/snap/v4/redirection/f45eb2cc-bd7a-407c-8a77-71823125751f', 120000, 'settlement', 'accept', '{\"token\":\"f45eb2cc-bd7a-407c-8a77-71823125751f\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/f45eb2cc-bd7a-407c-8a77-71823125751f\"}', '2026-12-01 13:59:02', '2026-12-01 13:59:04'),
(33, 1, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', '0d199daa-b6de-486f-9c65-b10dbd5935e9', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Ftrx-sandbox-1796109058', 'https://app.sandbox.midtrans.com/snap/v4/redirection/0d199daa-b6de-486f-9c65-b10dbd5935e9', 120000, 'settlement', 'accept', '', '2026-12-01 14:06:52', '2026-12-01 14:40:14'),
(34, NULL, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', '', 'qris', NULL, NULL, NULL, NULL, 120000, 'settlement', 'accept', NULL, '2026-12-01 14:10:58', '2026-12-01 14:40:14'),
(35, NULL, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', '', 'qris', NULL, NULL, NULL, NULL, 120000, 'settlement', 'accept', NULL, '2026-12-01 14:10:58', '2026-12-01 14:40:14'),
(36, NULL, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', '63ed4457-0407-4890-a56f-f286a83287e6', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2F63ed4457-0407-4890-a56f-f286a83287e6', 'https://app.sandbox.midtrans.com/snap/v4/redirection/63ed4457-0407-4890-a56f-f286a83287e6', 120000, 'settlement', 'accept', '{\"token\":\"63ed4457-0407-4890-a56f-f286a83287e6\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/63ed4457-0407-4890-a56f-f286a83287e6\"}', '2026-12-01 14:10:58', '2026-12-01 14:40:14'),
(37, NULL, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', 'b0d169e7-2d46-4b8d-8d52-9f9be8af1d10', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Fb0d169e7-2d46-4b8d-8d52-9f9be8af1d10', 'https://app.sandbox.midtrans.com/snap/v4/redirection/b0d169e7-2d46-4b8d-8d52-9f9be8af1d10', 120000, 'settlement', 'accept', '{\"token\":\"b0d169e7-2d46-4b8d-8d52-9f9be8af1d10\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/b0d169e7-2d46-4b8d-8d52-9f9be8af1d10\"}', '2026-12-01 14:17:20', '2026-12-01 14:40:14'),
(38, NULL, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', '461daa95-163e-4aaa-b892-8ead073df8f9', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2F461daa95-163e-4aaa-b892-8ead073df8f9', 'https://app.sandbox.midtrans.com/snap/v4/redirection/461daa95-163e-4aaa-b892-8ead073df8f9', 120000, 'settlement', 'accept', '{\"token\":\"461daa95-163e-4aaa-b892-8ead073df8f9\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/461daa95-163e-4aaa-b892-8ead073df8f9\"}', '2026-12-01 14:21:36', '2026-12-01 14:40:14'),
(39, NULL, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', '429d9d7c-45f8-498f-b5ca-6d9a5256aa4c', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2F429d9d7c-45f8-498f-b5ca-6d9a5256aa4c', 'https://app.sandbox.midtrans.com/snap/v4/redirection/429d9d7c-45f8-498f-b5ca-6d9a5256aa4c', 120000, 'settlement', 'accept', '{\"token\":\"429d9d7c-45f8-498f-b5ca-6d9a5256aa4c\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/429d9d7c-45f8-498f-b5ca-6d9a5256aa4c\"}', '2026-12-01 14:40:14', '2026-12-01 14:40:14'),
(40, NULL, 'PJ-JMETER-FULL-001', 'INV-PJ-JMETER-FULL-001', '27802dc6-da8c-4d17-a8ca-2e61f64e602b', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2F27802dc6-da8c-4d17-a8ca-2e61f64e602b', 'https://app.sandbox.midtrans.com/snap/v4/redirection/27802dc6-da8c-4d17-a8ca-2e61f64e602b', 120000, 'settlement', 'accept', '{\"token\":\"27802dc6-da8c-4d17-a8ca-2e61f64e602b\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/27802dc6-da8c-4d17-a8ca-2e61f64e602b\"}', '2026-12-01 14:40:14', '2026-12-01 14:40:14'),
(41, 84, 'PJ-20261202-1452', 'INV-20261202-1803', 'fa04925d-0b6f-4299-9636-7c8b8d7714be', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Ftrx-sandbox-1796207777', 'https://app.sandbox.midtrans.com/snap/v4/redirection/15d94dbc-da07-4b48-a635-fe64fbebc30a', 56000, 'expire', 'accept', '', '2026-12-02 16:48:02', '2026-12-02 18:20:57'),
(42, 85, 'PJ-20261202-2716', 'INV-20261202-9652', '3575e755-805c-4904-855f-2a3ea850436f', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2F3575e755-805c-4904-855f-2a3ea850436f', 'https://app.sandbox.midtrans.com/snap/v4/redirection/3575e755-805c-4904-855f-2a3ea850436f', 64000, 'pending', 'accept', '{\"token\":\"3575e755-805c-4904-855f-2a3ea850436f\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/3575e755-805c-4904-855f-2a3ea850436f\"}', '2026-12-02 17:16:27', '2026-12-02 17:16:27'),
(43, 86, 'PJ-20261202-7254', 'INV-20261202-5091', '80de3a24-3379-4032-8d06-3839b78f4593', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Ftrx-sandbox-1796207301', 'https://app.sandbox.midtrans.com/snap/v4/redirection/80de3a24-3379-4032-8d06-3839b78f4593', 28000, 'pending', 'accept', '', '2026-12-02 17:20:36', '2026-12-02 17:28:23'),
(44, 87, 'PJ-20261202-2254', 'INV-20261202-5589', '99425079-b241-44b5-8bc8-d074ffb77040', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Ftrx-sandbox-1796207562', 'https://app.sandbox.midtrans.com/snap/v4/redirection/99425079-b241-44b5-8bc8-d074ffb77040', 28000, 'pending', 'accept', '', '2026-12-02 17:29:35', '2026-12-02 17:32:42'),
(45, 88, 'PJ-20261202-2818', 'INV-20261202-9080', '04444d24-b544-4a46-95c2-d5a2530991ea', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2F04444d24-b544-4a46-95c2-d5a2530991ea', 'https://app.sandbox.midtrans.com/snap/v4/redirection/04444d24-b544-4a46-95c2-d5a2530991ea', 84000, 'pending', 'accept', '{\"token\":\"04444d24-b544-4a46-95c2-d5a2530991ea\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/04444d24-b544-4a46-95c2-d5a2530991ea\"}', '2026-12-02 17:40:27', '2026-12-02 17:44:15'),
(46, 89, 'PJ-20261202-6437', 'INV-20261202-5888', '6e0d00b1-c4a3-4603-b900-bf5924daf200', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2F1e22df15-f599-42a9-9d06-cf7b8b301cd4', 'https://app.sandbox.midtrans.com/snap/v4/redirection/1e22df15-f599-42a9-9d06-cf7b8b301cd4', 120000, 'settlement', 'accept', '{\"token\":\"1e22df15-f599-42a9-9d06-cf7b8b301cd4\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/1e22df15-f599-42a9-9d06-cf7b8b301cd4\"}', '2026-12-02 18:11:41', '2026-12-02 18:55:49'),
(47, 91, 'PJ-20261202-2148', 'INV-20261202-1340', 'trx-sandbox-1796210696', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Ftrx-sandbox-1796210696', 'https://app.sandbox.midtrans.com/snap/v4/redirection/trx-sandbox-1796210696', 62000, 'pending', 'accept', '', '2026-12-02 18:24:56', '2026-12-02 18:24:56'),
(48, 91, 'PJ-20261202-2148', 'INV-20261202-1340', '959677e8-503a-4211-9240-700ee4e575b3', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Ftrx-sandbox-1796211305', 'https://app.sandbox.midtrans.com/snap/v4/redirection/959677e8-503a-4211-9240-700ee4e575b3', 62000, 'pending', 'accept', '', '2026-12-02 18:24:56', '2026-12-02 18:35:05'),
(49, 92, 'PJ-20261202-8292', 'INV-20261202-7041', 'ad7df1c9-1286-4600-be33-e95b88409982', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2Fad7df1c9-1286-4600-be33-e95b88409982', 'https://app.sandbox.midtrans.com/snap/v4/redirection/ad7df1c9-1286-4600-be33-e95b88409982', 64000, 'pending', 'accept', '{\"token\":\"ad7df1c9-1286-4600-be33-e95b88409982\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/ad7df1c9-1286-4600-be33-e95b88409982\"}', '2026-12-02 18:35:55', '2026-12-02 18:41:33'),
(50, 93, 'PJ-20261202-6277', 'INV-20261202-5378', '77c5ee32-2975-4a3b-a312-30d44c9a4a7b', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2F0c199427-dd5b-4d84-af45-0ae9420b7bb8', 'https://app.sandbox.midtrans.com/snap/v4/redirection/0c199427-dd5b-4d84-af45-0ae9420b7bb8', 62000, 'settlement', 'accept', '{\"token\":\"0c199427-dd5b-4d84-af45-0ae9420b7bb8\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/0c199427-dd5b-4d84-af45-0ae9420b7bb8\"}', '2026-12-02 19:28:08', '2026-12-02 19:28:55'),
(51, 94, 'PJ-20261202-7861', 'INV-20261202-4682', '59e02a42-15b7-44c4-95c8-b6a5c81f4d4e', 'qris', 'bca', '', 'https://api.qrserver.com/v1/create-qr-code/?size=300x300&margin=10&data=https%3A%2F%2Fapp.sandbox.midtrans.com%2Fsnap%2Fv4%2Fredirection%2F66d1d9a2-f6d9-449d-88ba-767be0faea55', 'https://app.sandbox.midtrans.com/snap/v4/redirection/66d1d9a2-f6d9-449d-88ba-767be0faea55', 64000, 'settlement', 'accept', '{\"token\":\"66d1d9a2-f6d9-449d-88ba-767be0faea55\",\"redirect_url\":\"https://app.sandbox.midtrans.com/snap/v4/redirection/66d1d9a2-f6d9-449d-88ba-767be0faea55\"}', '2026-12-02 19:44:47', '2026-12-02 19:45:14');

--
-- Triggers `transaksi_pembayaran_gateway`
--
DELIMITER $$
CREATE TRIGGER `trg_catat_pesanan_terbayar` AFTER UPDATE ON `transaksi_pembayaran_gateway` FOR EACH ROW BEGIN
    IF (NEW.transaction_status IN ('settlement', 'capture') AND (OLD.transaction_status NOT IN ('settlement', 'capture') OR OLD.transaction_status IS NULL)) THEN
        INSERT INTO notifikasi_pesanan (
            nomor_pesanan,
            nomor_invoice,
            tipe_pemberitahuan,
            judul,
            pesan,
            metode_penerimaan,
            total_transaksi,
            status_pesanan,
            sudah_dibaca,
            dibuat_pada
        ) VALUES (
            NEW.nomor_pesanan,
            NEW.nomor_invoice,
            'pesanan_terbayar',
            CONCAT('Pembayaran Lunas: ', NEW.nomor_pesanan),
            CONCAT('Pembayaran pesanan ', NEW.nomor_pesanan, ' via ', NEW.payment_type, ' telah berhasil diverifikasi gateway.'),
            'Kirim Kurir',
            NEW.gross_amount,
            'baru',
            0,
            NOW()
        );
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `validasi_order_checkout`
--

CREATE TABLE `validasi_order_checkout` (
  `id` bigint(20) NOT NULL,
  `nomor_referensi` varchar(64) NOT NULL,
  `status` varchar(20) NOT NULL,
  `nama_pelanggan` varchar(100) NOT NULL,
  `nomor_whatsapp` varchar(30) NOT NULL,
  `subtotal_klien` int(11) NOT NULL,
  `subtotal_server` int(11) NOT NULL,
  `ongkir_klien` int(11) NOT NULL,
  `ongkir_server` int(11) NOT NULL,
  `total_klien` int(11) NOT NULL,
  `total_server` int(11) NOT NULL,
  `selisih_nominal` int(11) DEFAULT 0,
  `kode_penolakan` varchar(50) DEFAULT 'DATA_VALID',
  `pesan_keterangan` text DEFAULT NULL,
  `payload_order` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payload_order`)),
  `dibuat_pada` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `validasi_order_checkout`
--

INSERT INTO `validasi_order_checkout` (`id`, `nomor_referensi`, `status`, `nama_pelanggan`, `nomor_whatsapp`, `subtotal_klien`, `subtotal_server`, `ongkir_klien`, `ongkir_server`, `total_klien`, `total_server`, `selisih_nominal`, `kode_penolakan`, `pesan_keterangan`, `payload_order`, `dibuat_pada`) VALUES
(1, 'REF-20261122-204012-0893', 'invalid', 'Pelanggan Contoh', '08xx-xxxx-xxxx', 84000, 84000, 36000, 36000, 120000, 120000, 0, 'INTEGRITAS_NOMINAL_GAGAL', 'Data pesanan atau nominal pembayaran gagal diverifikasi oleh server.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"08xx-xxxx-xxxx\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"prod-1\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":2,\"harga_satuan\":28000,\"subtotal\":56000},{\"id_produk\":\"prod-2\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":84000,\"ongkos_kirim\":36000,\"total_akhir\":120000}}', '2026-11-22 20:40:12'),
(2, 'REF-20261122-204015-4915', 'invalid', 'Pelanggan Contoh', '08xx-xxxx-xxxx', 84000, 84000, 36000, 36000, 120000, 120000, 0, 'INTEGRITAS_NOMINAL_GAGAL', 'Data pesanan atau nominal pembayaran gagal diverifikasi oleh server.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"08xx-xxxx-xxxx\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"prod-1\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":2,\"harga_satuan\":28000,\"subtotal\":56000},{\"id_produk\":\"prod-2\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":84000,\"ongkos_kirim\":36000,\"total_akhir\":120000}}', '2026-11-22 20:40:15'),
(3, 'REF-20261122-204017-6681', 'invalid', 'Pelanggan Contoh', '08xx-xxxx-xxxx', 84000, 84000, 36000, 36000, 120000, 120000, 0, 'INTEGRITAS_NOMINAL_GAGAL', 'Data pesanan atau nominal pembayaran gagal diverifikasi oleh server.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"08xx-xxxx-xxxx\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"prod-1\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":2,\"harga_satuan\":28000,\"subtotal\":56000},{\"id_produk\":\"prod-2\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":84000,\"ongkos_kirim\":36000,\"total_akhir\":120000}}', '2026-11-22 20:40:17'),
(4, 'REF-20261122-204018-9044', 'invalid', 'Pelanggan Contoh', '08xx-xxxx-xxxx', 84000, 84000, 36000, 36000, 120000, 120000, 0, 'INTEGRITAS_NOMINAL_GAGAL', 'Data pesanan atau nominal pembayaran gagal diverifikasi oleh server.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"08xx-xxxx-xxxx\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"prod-1\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":2,\"harga_satuan\":28000,\"subtotal\":56000},{\"id_produk\":\"prod-2\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":84000,\"ongkos_kirim\":36000,\"total_akhir\":120000}}', '2026-11-22 20:40:18'),
(5, 'REF-20261122-204036-5301', 'invalid', 'Pelanggan Contoh', '08xx-xxxx-xxxx', 84000, 84000, 36000, 36000, 120000, 120000, 0, 'INTEGRITAS_NOMINAL_GAGAL', 'Data pesanan atau nominal pembayaran gagal diverifikasi oleh server.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"08xx-xxxx-xxxx\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"prod-1\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":2,\"harga_satuan\":28000,\"subtotal\":56000},{\"id_produk\":\"prod-2\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":84000,\"ongkos_kirim\":36000,\"total_akhir\":120000}}', '2026-11-22 20:40:36'),
(6, 'REF-20261122-204038-9240', 'invalid', 'Pelanggan Contoh', '08xx-xxxx-xxxx', 84000, 84000, 36000, 36000, 120000, 120000, 0, 'INTEGRITAS_NOMINAL_GAGAL', 'Data pesanan atau nominal pembayaran gagal diverifikasi oleh server.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"08xx-xxxx-xxxx\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"prod-1\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":2,\"harga_satuan\":28000,\"subtotal\":56000},{\"id_produk\":\"prod-2\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":84000,\"ongkos_kirim\":36000,\"total_akhir\":120000}}', '2026-11-22 20:40:38'),
(7, 'REF-20261122-204038-2704', 'invalid', 'Pelanggan Contoh', '08xx-xxxx-xxxx', 84000, 84000, 36000, 36000, 120000, 120000, 0, 'INTEGRITAS_NOMINAL_GAGAL', 'Data pesanan atau nominal pembayaran gagal diverifikasi oleh server.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"08xx-xxxx-xxxx\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"prod-1\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":2,\"harga_satuan\":28000,\"subtotal\":56000},{\"id_produk\":\"prod-2\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":84000,\"ongkos_kirim\":36000,\"total_akhir\":120000}}', '2026-11-22 20:40:38'),
(8, 'REF-20261122-204039-4129', 'invalid', 'Pelanggan Contoh', '08xx-xxxx-xxxx', 84000, 84000, 36000, 36000, 120000, 120000, 0, 'INTEGRITAS_NOMINAL_GAGAL', 'Data pesanan atau nominal pembayaran gagal diverifikasi oleh server.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"08xx-xxxx-xxxx\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"prod-1\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":2,\"harga_satuan\":28000,\"subtotal\":56000},{\"id_produk\":\"prod-2\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":84000,\"ongkos_kirim\":36000,\"total_akhir\":120000}}', '2026-11-22 20:40:39'),
(9, 'REF-20261122-205159-2426', 'valid', 'Pelanggan Contoh', '081234567890', 84000, 84000, 36000, 36000, 120000, 120000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"prod-1\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":2,\"harga_satuan\":28000,\"subtotal\":56000},{\"id_produk\":\"prod-2\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":84000,\"ongkos_kirim\":36000,\"total_akhir\":120000}}', '2026-11-22 20:51:59'),
(10, 'REF-20261122-222418-1956', 'valid', 'Pelanggan Contoh', '081234567890', 84000, 84000, 38000, 38000, 122000, 122000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"sicepat\",\"nama_kurir\":\"SiCepat\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":38000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"prod-1\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":2,\"harga_satuan\":28000,\"subtotal\":56000},{\"id_produk\":\"prod-2\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":84000,\"ongkos_kirim\":38000,\"total_akhir\":122000}}', '2026-11-22 22:24:18'),
(11, 'REF-20261123-141344-6139', 'valid', 'Pelanggan Contoh', '081234567890', 84000, 84000, 36000, 36000, 120000, 120000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"prod-1\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":2,\"harga_satuan\":28000,\"subtotal\":56000},{\"id_produk\":\"prod-2\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":84000,\"ongkos_kirim\":36000,\"total_akhir\":120000}}', '2026-11-23 14:13:44'),
(12, 'REF-20261123-142124-4163', 'valid', 'Pelanggan Contoh', '081234567890', 84000, 84000, 34000, 34000, 118000, 118000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jnt\",\"nama_kurir\":\"J\\u0026T Express\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":34000,\"estimasi_hari\":\"1-2 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"prod-1\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":2,\"harga_satuan\":28000,\"subtotal\":56000},{\"id_produk\":\"prod-2\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":84000,\"ongkos_kirim\":34000,\"total_akhir\":118000}}', '2026-11-23 14:21:24'),
(13, 'REF-20261124-141101-8360', 'valid', 'Pelanggan Contoh', '081234567890', 84000, 84000, 36000, 36000, 120000, 120000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"prod-1\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":2,\"harga_satuan\":28000,\"subtotal\":56000},{\"id_produk\":\"prod-2\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":84000,\"ongkos_kirim\":36000,\"total_akhir\":120000}}', '2026-11-24 14:11:01'),
(14, 'REF-20261124-183205-3317', 'valid', 'Pelanggan Contoh', '081234567890', 84000, 84000, 36000, 36000, 120000, 120000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"prod-1\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":2,\"harga_satuan\":28000,\"subtotal\":56000},{\"id_produk\":\"prod-2\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":84000,\"ongkos_kirim\":36000,\"total_akhir\":120000}}', '2026-11-24 18:32:05'),
(15, 'REF-20261124-184940-5598', 'valid', 'Pelanggan Contoh', '081234567890', 84000, 84000, 36000, 36000, 120000, 120000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"prod-1\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":2,\"harga_satuan\":28000,\"subtotal\":56000},{\"id_produk\":\"prod-2\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":84000,\"ongkos_kirim\":36000,\"total_akhir\":120000}}', '2026-11-24 18:49:40'),
(16, 'REF-20261124-190809-9651', 'valid', 'Pelanggan Contoh', '081234567890', 28000, 28000, 36000, 36000, 64000, 64000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"terasi\",\"nama_produk\":\"Rengginang Terasi\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":28000,\"ongkos_kirim\":36000,\"total_akhir\":64000}}', '2026-11-24 19:08:09'),
(17, 'REF-20261124-190859-6725', 'valid', 'Pelanggan Contoh', '081234567890', 28000, 28000, 36000, 36000, 64000, 64000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"bawang\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":28000,\"ongkos_kirim\":36000,\"total_akhir\":64000}}', '2026-11-24 19:08:59'),
(18, 'REF-20261124-191153-3018', 'valid', 'Pelanggan Contoh', '081234567890', 28000, 28000, 36000, 36000, 64000, 64000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"terasi\",\"nama_produk\":\"Rengginang Terasi\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":28000,\"ongkos_kirim\":36000,\"total_akhir\":64000}}', '2026-11-24 19:11:53'),
(19, 'REF-20261124-192328-5731', 'valid', 'Pelanggan Contoh', '081234567890', 56000, 56000, 36000, 36000, 92000, 92000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Pelanggan Contoh\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"udang\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":2,\"harga_satuan\":28000,\"subtotal\":56000}],\"ringkasan_klien\":{\"subtotal\":56000,\"ongkos_kirim\":36000,\"total_akhir\":92000}}', '2026-11-24 19:23:28'),
(20, 'REF-20261124-195249-9940', 'valid', 'Contoh Pelanggan', '081234567890', 56000, 56000, 34000, 34000, 90000, 90000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Contoh Pelanggan\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"kolor sumenep\"},\"kurir\":{\"id_kurir\":\"jnt\",\"nama_kurir\":\"J\\u0026T Express\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":34000,\"estimasi_hari\":\"1-2 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"bawang\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000},{\"id_produk\":\"udang\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":56000,\"ongkos_kirim\":34000,\"total_akhir\":90000}}', '2026-11-24 19:52:49'),
(21, 'REF-20261201-144230-3238', 'invalid', 'Pelanggan Contoh', '081234567890', 0, 56000, 0, 0, 0, 56000, 0, 'ONGKIR_BELUM_TERVERIFIKASI', 'Pilih kurir dan tarif yang valid sebelum membuat pesanan.', '{\"tipe_checkout\":\"\",\"metode_penerimaan\":\"kirim_kurir\",\"kontak\":{\"nama\":\"\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"\",\"kota_kabupaten\":\"\",\"kecamatan\":\"\",\"alamat_lengkap\":\"\"},\"kurir\":{\"id_kurir\":\"\",\"nama_kurir\":\"\",\"kode_layanan\":\"\",\"tarif_ongkir\":0,\"estimasi_hari\":\"\",\"terverifikasi_api\":false},\"items\":[{\"id_produk\":\"\",\"nama_produk\":\"\",\"jumlah\":2,\"harga_satuan\":0,\"subtotal\":0}],\"ringkasan_klien\":{\"subtotal\":0,\"ongkos_kirim\":0,\"total_akhir\":0}}', '2026-12-01 14:42:30'),
(22, 'REF-20261202-171617-0109', 'valid', 'Contoh Pelanggan', '081234567890', 28000, 28000, 36000, 36000, 64000, 64000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Contoh Pelanggan\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"udang\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":28000,\"ongkos_kirim\":36000,\"total_akhir\":64000}}', '2026-12-02 17:16:17'),
(23, 'REF-20261202-181131-9517', 'valid', 'Contoh Pelanggan', '081234567890', 84000, 84000, 36000, 36000, 120000, 120000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Contoh Pelanggan\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Sidoarjo\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. sumenep\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"terasi\",\"nama_produk\":\"Rengginang Terasi\",\"jumlah\":3,\"harga_satuan\":28000,\"subtotal\":84000}],\"ringkasan_klien\":{\"subtotal\":84000,\"ongkos_kirim\":36000,\"total_akhir\":120000}}', '2026-12-02 18:11:31'),
(24, 'REF-20261202-182438-1230', 'valid', 'Contoh Pelanggan', '081234567890', 28000, 28000, 34000, 34000, 62000, 62000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Contoh Pelanggan\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jnt\",\"nama_kurir\":\"J\\u0026T Express\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":34000,\"estimasi_hari\":\"1-2 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"bawang\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":28000,\"ongkos_kirim\":34000,\"total_akhir\":62000}}', '2026-12-02 18:24:38'),
(25, 'REF-20261202-183550-4045', 'valid', 'Contoh Pelanggan', '081234567890', 28000, 28000, 36000, 36000, 64000, 64000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Contoh Pelanggan\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"bawang\",\"nama_produk\":\"Rengginang Bawang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":28000,\"ongkos_kirim\":36000,\"total_akhir\":64000}}', '2026-12-02 18:35:50'),
(26, 'REF-20261202-192755-2879', 'valid', 'Contoh Pelanggan', '081234567890', 28000, 28000, 34000, 34000, 62000, 62000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"Contoh Pelanggan\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jnt\",\"nama_kurir\":\"J\\u0026T Express\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":34000,\"estimasi_hari\":\"1-2 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"udang\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":28000,\"ongkos_kirim\":34000,\"total_akhir\":62000}}', '2026-12-02 19:27:55'),
(27, 'REF-20261202-194442-4499', 'valid', 'ARIEL', '081234567890', 28000, 28000, 36000, 36000, 64000, 64000, 0, 'DATA_VALID', 'Seluruh data kontak, alamat, stok dan kurir sudah diperiksa. Total pembayaran dihitung dari subtotal dan ongkir valid.', '{\"tipe_checkout\":\"guest\",\"metode_penerimaan\":\"Kirim via Kurir\",\"kontak\":{\"nama\":\"ARIEL\",\"nomor_whatsapp\":\"081234567890\"},\"alamat\":{\"provinsi\":\"Jawa Timur\",\"kota_kabupaten\":\"Kabupaten Jember\",\"kecamatan\":\"\",\"alamat_lengkap\":\"Jl. Contoh No. 12\"},\"kurir\":{\"id_kurir\":\"jne\",\"nama_kurir\":\"JNE REG\",\"kode_layanan\":\"REG\",\"tarif_ongkir\":36000,\"estimasi_hari\":\"2-3 hari\",\"terverifikasi_api\":true},\"items\":[{\"id_produk\":\"udang\",\"nama_produk\":\"Rengginang Udang\",\"jumlah\":1,\"harga_satuan\":28000,\"subtotal\":28000}],\"ringkasan_klien\":{\"subtotal\":28000,\"ongkos_kirim\":36000,\"total_akhir\":64000}}', '2026-12-02 19:44:42');

-- --------------------------------------------------------

--
-- Table structure for table `varian_produk`
--

CREATE TABLE `varian_produk` (
  `id_varian` bigint(20) UNSIGNED NOT NULL,
  `id_produk` bigint(20) UNSIGNED NOT NULL,
  `nama_varian` varchar(100) NOT NULL,
  `harga_jual` decimal(12,2) NOT NULL,
  `berat_gram` int(10) UNSIGNED NOT NULL,
  `stok` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `batas_minimum` int(10) UNSIGNED NOT NULL DEFAULT 15,
  `status_aktif` tinyint(1) NOT NULL DEFAULT 1,
  `dibuat_pada` timestamp NOT NULL DEFAULT current_timestamp(),
  `diperbarui_pada` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `varian_produk`
--

INSERT INTO `varian_produk` (`id_varian`, `id_produk`, `nama_varian`, `harga_jual`, `berat_gram`, `stok`, `batas_minimum`, `status_aktif`, `dibuat_pada`, `diperbarui_pada`) VALUES
(1, 1, 'Udang', 35000.00, 450, 4995, 15, 1, '2026-11-15 15:13:23', '2026-12-01 07:40:14'),
(2, 2, 'Udang Test', 35000.00, 450, 15, 15, 0, '2026-11-15 18:23:14', '2026-11-15 18:25:24');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `akun_pemilik`
--
ALTER TABLE `akun_pemilik`
  ADD PRIMARY KEY (`id_pemilik`),
  ADD UNIQUE KEY `nama_pengguna` (`nama_pengguna`);

--
-- Indexes for table `alamat_pengiriman_pesanan`
--
ALTER TABLE `alamat_pengiriman_pesanan`
  ADD PRIMARY KEY (`id_alamat`);

--
-- Indexes for table `batas_minimum_stok`
--
ALTER TABLE `batas_minimum_stok`
  ADD PRIMARY KEY (`id_varian`);

--
-- Indexes for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `fk_detail_transaksi` (`id_transaksi`),
  ADD KEY `fk_detail_varian` (`id_varian`);

--
-- Indexes for table `idempotensi_webhook_pembayaran`
--
ALTER TABLE `idempotensi_webhook_pembayaran`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `idempotency_key` (`idempotency_key`),
  ADD KEY `idx_idempotency_pesanan` (`nomor_pesanan`),
  ADD KEY `idx_idempotency_trx` (`transaction_id`);

--
-- Indexes for table `log_kegagalan_api_kurir`
--
ALTER TABLE `log_kegagalan_api_kurir`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_pemutusan_reservasi_stok`
--
ALTER TABLE `log_pemutusan_reservasi_stok`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_log_reservasi_pesanan` (`nomor_pesanan`);

--
-- Indexes for table `log_pengembalian_stok_batal`
--
ALTER TABLE `log_pengembalian_stok_batal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_log_kembali_pesanan` (`nomor_pesanan`);

--
-- Indexes for table `log_webhook_pembayaran`
--
ALTER TABLE `log_webhook_pembayaran`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_webhook_pesanan` (`nomor_pesanan`),
  ADD KEY `idx_webhook_trx` (`transaction_id`),
  ADD KEY `idx_webhook_status` (`status_transaksi`);

--
-- Indexes for table `modal_varian`
--
ALTER TABLE `modal_varian`
  ADD PRIMARY KEY (`id_modal`),
  ADD KEY `idx_modal_varian` (`id_varian`),
  ADD KEY `idx_modal_berlaku` (`berlaku_mulai`);

--
-- Indexes for table `notifikasi_pesanan`
--
ALTER TABLE `notifikasi_pesanan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_nomor_pesanan` (`nomor_pesanan`),
  ADD KEY `idx_tipe_pemberitahuan` (`tipe_pemberitahuan`),
  ADD KEY `idx_status_pesanan` (`status_pesanan`),
  ADD KEY `idx_sudah_dibaca` (`sudah_dibaca`),
  ADD KEY `idx_dibuat_pada` (`dibuat_pada`);

--
-- Indexes for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `pengeluaran_usaha`
--
ALTER TABLE `pengeluaran_usaha`
  ADD PRIMARY KEY (`id_pengeluaran`),
  ADD KEY `idx_pengeluaran_tanggal` (`tanggal_pengeluaran`),
  ADD KEY `idx_pengeluaran_kategori` (`kategori`);

--
-- Indexes for table `penjualan_offline`
--
ALTER TABLE `penjualan_offline`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nomor_transaksi` (`nomor_transaksi`),
  ADD KEY `idx_nomor` (`nomor_transaksi`),
  ADD KEY `idx_varian` (`id_varian`),
  ADD KEY `idx_flag` (`flag_lingkungan`),
  ADD KEY `idx_sumber` (`sumber_transaksi`),
  ADD KEY `idx_dibuat` (`dibuat_pada`);

--
-- Indexes for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nomor_pesanan` (`nomor_pesanan`),
  ADD UNIQUE KEY `nomor_invoice` (`nomor_invoice`),
  ADD KEY `idx_nomor_pesanan` (`nomor_pesanan`),
  ADD KEY `idx_nomor_invoice` (`nomor_invoice`),
  ADD KEY `idx_status_pesanan` (`status_pesanan`);

--
-- Indexes for table `pesanan_checkout`
--
ALTER TABLE `pesanan_checkout`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nomor_pesanan` (`nomor_pesanan`);

--
-- Indexes for table `pesanan_item_checkout`
--
ALTER TABLE `pesanan_item_checkout`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pilihan_kurir_checkout`
--
ALTER TABLE `pilihan_kurir_checkout`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id_produk`);

--
-- Indexes for table `reservasi_stok`
--
ALTER TABLE `reservasi_stok`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_nomor_reservasi` (`nomor_pesanan`),
  ADD KEY `idx_status_reservasi` (`status_reservasi`),
  ADD KEY `idx_kadaluarsa` (`kadaluarsa_pada`);

--
-- Indexes for table `riwayat_kalkulasi_ongkir`
--
ALTER TABLE `riwayat_kalkulasi_ongkir`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `riwayat_mutasi_stok`
--
ALTER TABLE `riwayat_mutasi_stok`
  ADD PRIMARY KEY (`id_mutasi`),
  ADD KEY `idx_mutasi_varian` (`id_varian`),
  ADD KEY `idx_mutasi_tanggal` (`dibuat_pada`),
  ADD KEY `idx_mutasi_mode` (`mode_stok`);

--
-- Indexes for table `riwayat_status_pemrosesan`
--
ALTER TABLE `riwayat_status_pemrosesan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_riwayat_pemrosesan_pesanan` (`nomor_pesanan`);

--
-- Indexes for table `riwayat_status_transaksi`
--
ALTER TABLE `riwayat_status_transaksi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_riwayat_pesanan` (`nomor_pesanan`),
  ADD KEY `idx_riwayat_trx` (`transaction_id`);

--
-- Indexes for table `sesi_pelanggan`
--
ALTER TABLE `sesi_pelanggan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `fk_sesi_pelanggan` (`pelanggan_id`),
  ADD KEY `idx_sesi_pelanggan_kedaluwarsa` (`kedaluwarsa_pada`);

--
-- Indexes for table `sesi_pemilik`
--
ALTER TABLE `sesi_pemilik`
  ADD PRIMARY KEY (`id_sesi`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `fk_sesi_pemilik` (`id_pemilik`);

--
-- Indexes for table `snapshot_item_pesanan`
--
ALTER TABLE `snapshot_item_pesanan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_pesanan_snapshot` (`nomor_pesanan`);

--
-- Indexes for table `stok_simulasi`
--
ALTER TABLE `stok_simulasi`
  ADD PRIMARY KEY (`id_varian`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`);

--
-- Indexes for table `transaksi_pembayaran_gateway`
--
ALTER TABLE `transaksi_pembayaran_gateway`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_nomor_pesanan` (`nomor_pesanan`),
  ADD KEY `idx_transaction_id` (`transaction_id`),
  ADD KEY `idx_transaction_status` (`transaction_status`);

--
-- Indexes for table `validasi_order_checkout`
--
ALTER TABLE `validasi_order_checkout`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `varian_produk`
--
ALTER TABLE `varian_produk`
  ADD PRIMARY KEY (`id_varian`),
  ADD UNIQUE KEY `uq_varian_per_produk` (`id_produk`,`nama_varian`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `akun_pemilik`
--
ALTER TABLE `akun_pemilik`
  MODIFY `id_pemilik` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `alamat_pengiriman_pesanan`
--
ALTER TABLE `alamat_pengiriman_pesanan`
  MODIFY `id_alamat` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  MODIFY `id_detail` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `idempotensi_webhook_pembayaran`
--
ALTER TABLE `idempotensi_webhook_pembayaran`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `log_kegagalan_api_kurir`
--
ALTER TABLE `log_kegagalan_api_kurir`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `log_pemutusan_reservasi_stok`
--
ALTER TABLE `log_pemutusan_reservasi_stok`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `log_pengembalian_stok_batal`
--
ALTER TABLE `log_pengembalian_stok_batal`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `log_webhook_pembayaran`
--
ALTER TABLE `log_webhook_pembayaran`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `modal_varian`
--
ALTER TABLE `modal_varian`
  MODIFY `id_modal` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifikasi_pesanan`
--
ALTER TABLE `notifikasi_pesanan`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=163;

--
-- AUTO_INCREMENT for table `pelanggan`
--
ALTER TABLE `pelanggan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pengeluaran_usaha`
--
ALTER TABLE `pengeluaran_usaha`
  MODIFY `id_pengeluaran` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penjualan_offline`
--
ALTER TABLE `penjualan_offline`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=95;

--
-- AUTO_INCREMENT for table `pesanan_checkout`
--
ALTER TABLE `pesanan_checkout`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pesanan_item_checkout`
--
ALTER TABLE `pesanan_item_checkout`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `pilihan_kurir_checkout`
--
ALTER TABLE `pilihan_kurir_checkout`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `produk`
--
ALTER TABLE `produk`
  MODIFY `id_produk` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `reservasi_stok`
--
ALTER TABLE `reservasi_stok`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `riwayat_kalkulasi_ongkir`
--
ALTER TABLE `riwayat_kalkulasi_ongkir`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `riwayat_mutasi_stok`
--
ALTER TABLE `riwayat_mutasi_stok`
  MODIFY `id_mutasi` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `riwayat_status_pemrosesan`
--
ALTER TABLE `riwayat_status_pemrosesan`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `riwayat_status_transaksi`
--
ALTER TABLE `riwayat_status_transaksi`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sesi_pelanggan`
--
ALTER TABLE `sesi_pelanggan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `sesi_pemilik`
--
ALTER TABLE `sesi_pemilik`
  MODIFY `id_sesi` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `snapshot_item_pesanan`
--
ALTER TABLE `snapshot_item_pesanan`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `transaksi_pembayaran_gateway`
--
ALTER TABLE `transaksi_pembayaran_gateway`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `validasi_order_checkout`
--
ALTER TABLE `validasi_order_checkout`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `varian_produk`
--
ALTER TABLE `varian_produk`
  MODIFY `id_varian` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `batas_minimum_stok`
--
ALTER TABLE `batas_minimum_stok`
  ADD CONSTRAINT `fk_batas_min_varian` FOREIGN KEY (`id_varian`) REFERENCES `varian_produk` (`id_varian`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  ADD CONSTRAINT `fk_detail_transaksi` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`),
  ADD CONSTRAINT `fk_detail_varian` FOREIGN KEY (`id_varian`) REFERENCES `varian_produk` (`id_varian`);

--
-- Constraints for table `modal_varian`
--
ALTER TABLE `modal_varian`
  ADD CONSTRAINT `fk_modal_varian` FOREIGN KEY (`id_varian`) REFERENCES `varian_produk` (`id_varian`) ON UPDATE CASCADE;

--
-- Constraints for table `riwayat_mutasi_stok`
--
ALTER TABLE `riwayat_mutasi_stok`
  ADD CONSTRAINT `fk_mutasi_varian` FOREIGN KEY (`id_varian`) REFERENCES `varian_produk` (`id_varian`) ON UPDATE CASCADE;

--
-- Constraints for table `sesi_pelanggan`
--
ALTER TABLE `sesi_pelanggan`
  ADD CONSTRAINT `fk_sesi_pelanggan` FOREIGN KEY (`pelanggan_id`) REFERENCES `pelanggan` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sesi_pemilik`
--
ALTER TABLE `sesi_pemilik`
  ADD CONSTRAINT `fk_sesi_pemilik` FOREIGN KEY (`id_pemilik`) REFERENCES `akun_pemilik` (`id_pemilik`) ON DELETE CASCADE;

--
-- Constraints for table `stok_simulasi`
--
ALTER TABLE `stok_simulasi`
  ADD CONSTRAINT `fk_simulasi_varian` FOREIGN KEY (`id_varian`) REFERENCES `varian_produk` (`id_varian`) ON UPDATE CASCADE;

--
-- Constraints for table `varian_produk`
--
ALTER TABLE `varian_produk`
  ADD CONSTRAINT `fk_varian_produk` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
