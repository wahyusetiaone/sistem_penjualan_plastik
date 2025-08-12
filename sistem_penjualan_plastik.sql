-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 27 Jun 2025 pada 12.27
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sistem_penjualan_plastik`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `chat`
--

CREATE TABLE `chat` (
  `id_pesan` bigint(20) UNSIGNED NOT NULL,
  `from_id` int(11) NOT NULL,
  `to_id` int(11) NOT NULL,
  `pesan` text NOT NULL,
  `status` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `chat`
--

INSERT INTO `chat` (`id_pesan`, `from_id`, `to_id`, `pesan`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 'halo admin', 'on read', '2022-11-03 16:02:30', '2025-06-17 10:34:34'),
(2, 3, 1, 'admin tolong', 'on read', '2022-11-03 16:23:31', '2025-06-17 10:34:25'),
(3, 3, 1, 'tes', 'on read', '2022-11-03 16:31:32', '2025-06-17 10:34:25'),
(4, 3, 1, 'mang', 'on read', '2022-11-03 16:59:31', '2025-06-17 10:34:25'),
(5, 4, 1, 'bang', 'on read', '2022-11-03 17:16:10', '2025-06-27 06:49:07'),
(12, 1, 4, 'hai monica', 'on read', '2022-11-03 17:57:01', '2022-11-18 14:28:11'),
(13, 1, 3, 'iya rizki i love you', 'on read', '2022-11-03 18:03:16', '2022-11-03 19:06:08'),
(14, 3, 1, 'bang minta tolong', 'on read', '2022-11-03 18:18:42', '2025-06-17 10:34:25'),
(15, 1, 2, 'iya ada apa', 'off read', '2022-11-03 18:24:36', '2022-11-03 18:24:36'),
(16, 3, 1, 'kenapa pesanan saya blum di antar ?', 'on read', '2022-11-03 18:34:09', '2025-06-17 10:34:25'),
(17, 1, 4, 'bang saya menangis', 'on read', '2022-11-03 18:35:01', '2022-11-18 14:28:11'),
(18, 1, 3, 'baik mohon d tunggu', 'on read', '2022-11-03 18:35:35', '2022-11-03 19:06:08'),
(19, 1, 4, 'kenapa menangis', 'on read', '2022-11-03 18:50:57', '2022-11-18 14:28:11'),
(20, 6, 1, 'permisi kak selamat sore sudah 3 hari untuk pesanan saya belum datang ya kak ?', 'on read', '2025-06-17 14:07:00', '2025-06-27 06:49:15'),
(21, 1, 6, 'mohon ditunggu ya kak untuk barangnya sedang proses dalam perjalanan', 'on read', '2025-06-17 14:08:22', '2025-06-22 12:44:48');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` bigint(20) UNSIGNED NOT NULL,
  `jenis_kategori` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `jenis_kategori`, `created_at`, `updated_at`) VALUES
(1, 'kantong plastik Tas belanja reusable, goodie bag.\r\n\r\n', '2022-11-03 19:44:29', '2022-11-03 19:44:29'),
(2, 'Kantong sampah rumah tangga/industri', '2022-11-03 19:44:39', '2022-11-03 19:44:39'),
(3, 'kantong Plastik Gulung HD 30cm', '2022-11-03 19:44:51', '2022-11-03 19:44:51'),
(4, 'Kantong Plastik Sampah HD Hitam', '2022-11-03 19:44:57', '2022-11-03 19:44:57'),
(5, 'Kantong Plastik Klip Zipper Lock', '2022-11-03 19:45:04', '2022-11-03 19:45:04'),
(6, 'Kantong plastik kresek salur', '2025-06-07 04:05:56', '2025-06-07 04:05:56'),
(7, 'Kantong plastik kresek salur 2', '2025-06-16 13:12:58', '2025-06-16 13:12:58'),
(8, 'Kantong plastik acc biru', '2025-06-16 13:42:30', '2025-06-16 13:42:30');

-- --------------------------------------------------------

--
-- Struktur dari tabel `keranjang`
--

CREATE TABLE `keranjang` (
  `id_keranjang` bigint(20) UNSIGNED NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `total` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `keranjang`
--

INSERT INTO `keranjang` (`id_keranjang`, `id_user`, `id_produk`, `total`, `created_at`, `updated_at`) VALUES
(12, 6, 1, 100, '2025-06-21 12:39:27', '2025-06-21 14:22:40'),
(13, 6, 2, 12, '2025-06-22 12:43:40', '2025-06-22 12:43:40');

-- --------------------------------------------------------

--
-- Struktur dari tabel `komentar`
--

CREATE TABLE `komentar` (
  `id_komentar` bigint(20) UNSIGNED NOT NULL,
  `id_pesanan` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `komentar_produk` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `komentar`
--

INSERT INTO `komentar` (`id_komentar`, `id_pesanan`, `id_user`, `id_produk`, `komentar_produk`, `created_at`, `updated_at`) VALUES
(1, 3, 4, 2, 'Produk Memuaskan Sekali', '2022-11-03 20:20:14', '2022-11-03 20:20:14'),
(2, 2, 3, 4, 'Produk Memuaskan Sekali', '2022-11-03 20:20:50', '2022-11-03 20:20:50'),
(3, 1, 2, 3, 'Produk Memuaskan Sekali', '2022-11-03 20:21:01', '2022-11-03 20:21:01'),
(4, 4, 5, 5, 'Produk Memuaskan Sekali', '2022-11-17 13:24:05', '2022-11-17 13:24:05'),
(5, 1, 4, 2, 'Produk Memuaskan Sekali', '2022-11-20 09:48:30', '2022-11-20 09:48:30');

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(14, '2014_10_12_000000_create_users_table', 1),
(15, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(16, '2022_10_15_135218_create_kategori_table', 1),
(17, '2022_10_15_153539_create_variasi_table', 1),
(18, '2022_10_15_191158_create_sablon_table', 1),
(19, '2022_10_16_105812_create_produk_table', 1),
(20, '2022_10_17_091741_create_produknon_table', 1),
(21, '2022_10_26_214800_create_keranjang_table', 1),
(22, '2022_10_28_162803_create_user_alamat_table', 1),
(24, '2022_10_31_174230_create_rekening_table', 1),
(25, '2022_11_02_141155_create_komentar_table', 1),
(26, '2022_11_03_151758_create_chat_table', 1),
(30, '2022_10_29_000910_create_pesanan_table', 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pesanan`
--

CREATE TABLE `pesanan` (
  `id_pesanan` bigint(20) UNSIGNED NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `id_alamat` int(11) NOT NULL,
  `id_kota` int(11) NOT NULL,
  `variasi` varchar(255) DEFAULT NULL,
  `variasi_harga` varchar(255) DEFAULT NULL,
  `variasi_total` bigint(20) DEFAULT NULL,
  `sablon` varchar(255) DEFAULT NULL,
  `sablon_harga` varchar(255) DEFAULT NULL,
  `sablon_total` bigint(20) DEFAULT NULL,
  `note_sablon_variasi` text DEFAULT NULL,
  `bayar` bigint(20) DEFAULT NULL,
  `ongkir` bigint(20) DEFAULT NULL,
  `total_bayar` bigint(20) DEFAULT NULL,
  `bukti_bayar` text DEFAULT NULL,
  `no_resi` text DEFAULT NULL,
  `desain` text DEFAULT NULL,
  `request_user` text DEFAULT NULL,
  `total_dp` bigint(20) DEFAULT NULL,
  `bukti_bayar_dp` text DEFAULT NULL,
  `bukti_bayar_dp_lunas` text DEFAULT NULL,
  `dp_status` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `tipe_pembayaran` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pesanan`
--

INSERT INTO `pesanan` (`id_pesanan`, `id_user`, `id_produk`, `quantity`, `id_alamat`, `id_kota`, `variasi`, `variasi_harga`, `variasi_total`, `sablon`, `sablon_harga`, `sablon_total`, `note_sablon_variasi`, `bayar`, `ongkir`, `total_bayar`, `bukti_bayar`, `no_resi`, `desain`, `request_user`, `total_dp`, `bukti_bayar_dp`, `bukti_bayar_dp_lunas`, `dp_status`, `status`, `tipe_pembayaran`, `created_at`, `updated_at`) VALUES
(1, 4, 2, 7, 3, 399, NULL, NULL, 0, NULL, NULL, 0, NULL, 595000, 10000, 605000, NULL, '123456789', NULL, NULL, NULL, 'bukti_bayar.jpeg', 'jne.jpeg', 'lunas', 'selesai', 'dp', '2022-11-18 16:47:25', '2022-11-20 09:48:30'),
(2, 2, 5, 6, 1, 62, NULL, NULL, 0, NULL, NULL, 0, NULL, 780000, 38000, 818000, 'bukti_bayar.jpeg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pesanan Di Terima', 'lunas', '2022-11-18 21:46:03', '2023-07-10 22:38:23'),
(3, 6, 5, 8, 5, 445, NULL, NULL, 0, NULL, NULL, 0, NULL, 1040000, 12000, 1052000, 'Bukti pembayaran.jpg', '890213', NULL, 'Rita', NULL, NULL, NULL, NULL, 'Barang Dalam Pengiriman', 'lunas', '2025-06-16 14:13:16', '2025-06-21 14:24:17'),
(4, 6, 6, 8, 5, 445, NULL, NULL, 0, NULL, NULL, 0, NULL, 400000, 12000, 412000, 'Bukti pembayaran.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Bukti Pembayaraan Sedang Di Tinjau', 'lunas', '2025-06-22 13:44:06', '2025-06-22 13:49:32');

-- --------------------------------------------------------

--
-- Struktur dari tabel `produk`
--

CREATE TABLE `produk` (
  `id_produk` bigint(20) UNSIGNED NOT NULL,
  `nama_produk` varchar(255) NOT NULL,
  `kategori` int(11) NOT NULL,
  `harga_produk1` varchar(255) DEFAULT NULL,
  `harga_produk2` varchar(255) DEFAULT NULL,
  `harga_produk3` varchar(255) DEFAULT NULL,
  `harga_produk4` varchar(255) DEFAULT NULL,
  `harga_produk5` varchar(255) DEFAULT NULL,
  `foto_produk1` varchar(255) DEFAULT NULL,
  `foto_produk2` varchar(255) DEFAULT NULL,
  `foto_produk3` varchar(255) DEFAULT NULL,
  `foto_produk4` varchar(255) DEFAULT NULL,
  `deskripsi` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `produk`
--

INSERT INTO `produk` (`id_produk`, `nama_produk`, `kategori`, `harga_produk1`, `harga_produk2`, `harga_produk3`, `harga_produk4`, `harga_produk5`, `foto_produk1`, `foto_produk2`, `foto_produk3`, `foto_produk4`, `deskripsi`, `created_at`, `updated_at`) VALUES
(1, 'Kantong Plastik PP (Polypropylene)', 1, ' 15000', ' 40000', ' 60000', ' 80000', ' 150000', 'images.jpg', 'images (1).jpg', 'images (2).jpg', 'images (3).jpg', '<p><strong>Lorem Ipsum</strong>&nbsp;is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>', '2022-11-03 19:46:23', '2025-05-23 14:28:36'),
(6, 'Kantong Sampah Plastik', 4, ' 50000', ' 75000', '', '', '', 'kantong sampah hitam (1).jpg', 'kantong sampah warna.jpg', NULL, NULL, '<p>kntl</p>', '2025-06-22 13:01:27', '2025-06-22 13:01:27'),
(7, 'kantong plastik sampah warna warni', 3, ' 20000', ' 30000', ' 35000', '', '', 'kantong sampah warna.jpg', 'kantong sampah hitam (1).jpg', NULL, NULL, '<p>plastik sampah</p>', '2025-06-27 03:08:38', '2025-06-27 03:08:38');

-- --------------------------------------------------------

--
-- Struktur dari tabel `produknon`
--

CREATE TABLE `produknon` (
  `id_produknon` bigint(20) UNSIGNED NOT NULL,
  `nama_produk` varchar(255) NOT NULL,
  `kategori` int(11) NOT NULL,
  `harga_produk` varchar(255) DEFAULT NULL,
  `foto_produk1` varchar(255) DEFAULT NULL,
  `foto_produk2` varchar(255) DEFAULT NULL,
  `foto_produk3` varchar(255) DEFAULT NULL,
  `foto_produk4` varchar(255) DEFAULT NULL,
  `deskripsi` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `rekening`
--

CREATE TABLE `rekening` (
  `id_rekening` bigint(20) UNSIGNED NOT NULL,
  `nama_rek` varchar(255) NOT NULL,
  `no_rek` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `rekening`
--

INSERT INTO `rekening` (`id_rekening`, `nama_rek`, `no_rek`, `created_at`, `updated_at`) VALUES
(1, 'BNI', '19671920', '2022-11-03 20:37:29', '2022-11-03 20:37:29'),
(3, 'BCA', '170896234', '2025-06-22 04:17:34', '2025-06-22 04:17:34');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sablon`
--

CREATE TABLE `sablon` (
  `id_sablon` bigint(20) UNSIGNED NOT NULL,
  `jenis_sablon` varchar(255) NOT NULL,
  `harga_sablon` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sablon`
--

INSERT INTO `sablon` (`id_sablon`, `jenis_sablon`, `harga_sablon`, `created_at`, `updated_at`) VALUES
(1, '+ warna', ' 5000', '2022-11-03 19:42:22', '2022-11-03 19:42:22'),
(2, 'glow phosper', ' 7000', '2022-11-03 19:42:38', '2022-11-03 19:42:38'),
(3, 'sparasi warna', ' 10000', '2022-11-03 19:42:53', '2022-11-03 19:42:53'),
(4, 'metalic silver', ' 5000', '2022-11-03 19:43:06', '2022-11-03 19:43:06'),
(5, 'metalic gold', ' 5000', '2022-11-03 19:43:17', '2022-11-03 19:43:17'),
(6, 'foam/timbul', ' 15000', '2022-11-03 19:43:32', '2022-11-03 19:43:32'),
(7, 'foil paper a4', ' 15000', '2022-11-03 19:43:45', '2022-11-03 19:43:45'),
(8, '+ area sablon a2', ' 5000', '2022-11-03 19:43:59', '2022-11-03 19:43:59'),
(9, 'tabrak samping', ' 7000', '2022-11-03 19:44:09', '2022-11-03 19:44:09'),
(10, 'discharge', ' 10000', '2022-11-03 19:44:20', '2022-11-03 19:44:20');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `tipe` varchar(255) NOT NULL,
  `foto_profile` text DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `email_verified_at`, `password`, `tipe`, `foto_profile`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@admin.com', NULL, '$2y$10$FFSCSdlm.F5zWMJSB9Y7ge3b2dFxgwjSH25EysK6UimSIFIA/cjb.', 'admin', 'logo.png', NULL, '2022-11-03 16:01:16', '2025-05-31 10:44:21'),
(2, 'Rendi', 'Rendi@gmail.com', NULL, '$2y$10$elSkwXHq6iNNxs70qpp6Te407aeoo1tibeN7K7AGxHyTll0aAeokS', 'pembeli', NULL, NULL, '2022-11-03 16:02:04', '2022-11-03 17:08:50'),
(3, 'Doddy Kurniawan', 'Doddy Kurniawan@gmail.com', NULL, '$2y$10$q1BMwVRawYcCXzpWWqMMG.4HIXeCF1bCoQft8I/2VNa.o/3yMirGW', 'pembeli', NULL, NULL, '2022-11-03 16:23:15', '2022-11-03 18:08:21'),
(4, 'Rita', 'Rita@gmail.com', NULL, '$2y$10$xZoKxmG1RRvVlamZWkUKc.qEsANI7A63l/UpQ7sf.MdNnD6X98OKC', 'pembeli', NULL, NULL, '2022-11-03 17:15:57', '2022-11-03 17:15:57'),
(5, 'Roy', 'Roy@gmail.com', NULL, '$2y$10$CxioPoJsuucpueaT5.D/DeVFe3RNBMv.wU0Zpx7gRry9bn7jhJGgC', 'pembeli', NULL, NULL, '2022-11-17 13:20:33', '2022-11-17 13:20:33'),
(6, 'Rita', 'Rita@gmail', NULL, '$2y$10$jsBan407oqdH5G4.57/wJOQPrdzXHN9X5Woo9wfRsGgnQqidl.mOW', 'pembeli', NULL, NULL, '2025-06-16 14:00:12', '2025-06-16 14:00:12');

-- --------------------------------------------------------

--
-- Struktur dari tabel `user_alamat`
--

CREATE TABLE `user_alamat` (
  `id_user_alamat` bigint(20) UNSIGNED NOT NULL,
  `id_user` int(11) NOT NULL,
  `no_telp` varchar(255) NOT NULL,
  `nama_penerima` varchar(255) NOT NULL,
  `id_provinsi` int(11) NOT NULL,
  `nama_prov` varchar(255) NOT NULL,
  `id_kota` int(11) NOT NULL,
  `nama_kota` varchar(255) NOT NULL,
  `kode_pos` varchar(255) DEFAULT NULL,
  `alamat` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `user_alamat`
--

INSERT INTO `user_alamat` (`id_user_alamat`, `id_user`, `no_telp`, `nama_penerima`, `id_provinsi`, `nama_prov`, `id_kota`, `nama_kota`, `kode_pos`, `alamat`, `created_at`, `updated_at`) VALUES
(1, 2, '0812456789', 'Rendi', 4, 'Jawa Tengah', 62, 'Yogyakarta', '41657', 'jl. Anggrek no.77', '2022-11-03 19:52:56', '2022-11-03 19:52:56'),
(2, 3, '087756784321', 'Doddy Kurniawan', 33, 'Jawa Barat ', 327, 'Bandung', '16784', 'jl. Mawar no.65', '2022-11-03 19:56:31', '2022-11-03 19:56:31'),
(3, 4, '082345689213', 'Rita', 10, 'Jawa Timur', 399, 'Pacitan', '34231', 'jl. kaliurang no.34', '2022-11-03 20:12:34', '2022-11-03 20:12:34'),
(4, 5, '081118113193', 'Roy', 8, 'Kalimantan Selatan', 156, 'Banjarmasin', '32547', 'jl. Merak no.65', '2022-11-17 13:21:53', '2022-11-17 13:21:53'),
(5, 6, '08664531521', 'Rita', 10, 'Jawa Tengah', 445, 'Surakarta (Solo)', '57112', 'Jl.harjuno perum indra - indah Rt.03 Rw.13', '2025-06-16 14:12:56', '2025-06-16 14:12:56');

-- --------------------------------------------------------

--
-- Struktur dari tabel `variasi`
--

CREATE TABLE `variasi` (
  `id_variasi` bigint(20) UNSIGNED NOT NULL,
  `jenis_variasi` varchar(255) NOT NULL,
  `harga_variasi` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `variasi`
--

INSERT INTO `variasi` (`id_variasi`, `jenis_variasi`, `harga_variasi`, `created_at`, `updated_at`) VALUES
(1, 'ukuran 17x30 cm', ' 10.000', '2022-11-03 19:39:47', '2022-11-03 19:39:47'),
(2, 'ukuran 24x40 cm', ' 15.000', '2022-11-03 19:39:58', '2022-11-03 19:39:58'),
(3, 'ukuran 28x46 cm', ' 20.000', '2022-11-03 19:40:11', '2022-11-03 19:40:11'),
(4, 'ukuran 35x52 cm', ' 25.000', '2022-11-03 19:40:22', '2022-11-03 19:40:22'),
(5, 'ukuran 40x56 cm', ' 35.000', '2022-11-03 19:40:33', '2022-11-03 19:40:33');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `chat`
--
ALTER TABLE `chat`
  ADD PRIMARY KEY (`id_pesan`);

--
-- Indeks untuk tabel `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indeks untuk tabel `keranjang`
--
ALTER TABLE `keranjang`
  ADD PRIMARY KEY (`id_keranjang`);

--
-- Indeks untuk tabel `komentar`
--
ALTER TABLE `komentar`
  ADD PRIMARY KEY (`id_komentar`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indeks untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id_pesanan`);

--
-- Indeks untuk tabel `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id_produk`);

--
-- Indeks untuk tabel `produknon`
--
ALTER TABLE `produknon`
  ADD PRIMARY KEY (`id_produknon`);

--
-- Indeks untuk tabel `rekening`
--
ALTER TABLE `rekening`
  ADD PRIMARY KEY (`id_rekening`);

--
-- Indeks untuk tabel `sablon`
--
ALTER TABLE `sablon`
  ADD PRIMARY KEY (`id_sablon`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indeks untuk tabel `user_alamat`
--
ALTER TABLE `user_alamat`
  ADD PRIMARY KEY (`id_user_alamat`);

--
-- Indeks untuk tabel `variasi`
--
ALTER TABLE `variasi`
  ADD PRIMARY KEY (`id_variasi`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `chat`
--
ALTER TABLE `chat`
  MODIFY `id_pesan` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT untuk tabel `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `keranjang`
--
ALTER TABLE `keranjang`
  MODIFY `id_keranjang` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `komentar`
--
ALTER TABLE `komentar`
  MODIFY `id_komentar` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id_pesanan` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `produk`
--
ALTER TABLE `produk`
  MODIFY `id_produk` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `produknon`
--
ALTER TABLE `produknon`
  MODIFY `id_produknon` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `rekening`
--
ALTER TABLE `rekening`
  MODIFY `id_rekening` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `sablon`
--
ALTER TABLE `sablon`
  MODIFY `id_sablon` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `user_alamat`
--
ALTER TABLE `user_alamat`
  MODIFY `id_user_alamat` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `variasi`
--
ALTER TABLE `variasi`
  MODIFY `id_variasi` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
