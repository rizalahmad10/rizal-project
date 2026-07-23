-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 23, 2026 at 08:21 PM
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
-- Database: `db_sekolah_rizal`
--

-- --------------------------------------------------------

--
-- Table structure for table `galeri`
--

CREATE TABLE `galeri` (
  `id` int(11) NOT NULL,
  `foto` varchar(50) NOT NULL,
  `keterangan` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `galeri`
--

INSERT INTO `galeri` (`id`, `foto`, `keterangan`, `created_at`, `updated_at`) VALUES
(3, 'galeri1763662940.jpg', 'Ekologi Vokasi Kamis: Menumbuhkan Karakter Panca W', '2021-09-01 15:33:35', '2025-11-21 01:22:20'),
(4, 'galeri1763662799.jpg', 'Senyum Guru, Karakter Siswa: Tradisi Pagi Panca Wa', '2021-09-01 15:34:03', '2025-11-21 01:19:59'),
(5, 'galeri1776695093.jpg', 'TGP Salah Satu Jurusan Yang Ada Di SMKN 1 PADAHERA', '2021-09-01 15:34:26', '2026-04-20 21:24:53');

-- --------------------------------------------------------

--
-- Table structure for table `informasi`
--

CREATE TABLE `informasi` (
  `id` int(11) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `keterangan` text NOT NULL,
  `gambar` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `created_by` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `informasi`
--

INSERT INTO `informasi` (`id`, `judul`, `keterangan`, `gambar`, `created_at`, `updated_at`, `created_by`) VALUES
(1, 'Pengumuman Tanggal 1 September Dibagi Raport', '<p>untuk para siswa/i harap hadir dalam cara pembagian raport, jangan lupa membawa orang tua atau wali masing-masing</p>', 'informasi1630510538.jpg', '2021-09-01 15:35:38', '2021-09-01 22:40:26', 2),
(2, 'PPDB Akan Dibuka Pada Tanggal 2 September 2021', '<p>Penerimaan Peserta Didik Baru akan dibuka pada tanggal 2 September 2021, bagi calon siswa yang akan mendaftar, silahkan datang ke sekolah pada tanggal yang telah ditentukan.</p>', 'informasi1630510959.jpg', '2021-09-01 15:42:39', NULL, 2),
(3, 'Persyaratan PPDB', '<p>Silahkan membawa persyaratan PPDB pada saat mendaftar<br />1. Alat tulis<br />2. Uang saku</p>', 'informasi1630511107.jpg', '2021-09-01 15:45:07', NULL, 2);

-- --------------------------------------------------------

--
-- Table structure for table `jurusan`
--

CREATE TABLE `jurusan` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `keterangan` text NOT NULL,
  `gambar` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jurusan`
--

INSERT INTO `jurusan` (`id`, `nama`, `keterangan`, `gambar`, `created_at`, `updated_at`) VALUES
(3, 'Teknik Pengolahan Migas Dan Petrokimia', 'Profil Teknik Pengolahan Migas dan Petrokimia (TPMP) SMK Negeri 1 Padaherang Kabupaten Pangandaran. Teknik Pengolahan Migas dan Petrokimia (TPMP) merupakan kompetensi keahlian kelima yang diselenggarakan di SMK Negeri 1 Padaherang. Dengan harapan dapat diselaraskan dengan Kompetensi Keahlian Geologi Pertambangan dan memenuhi kebutuhan akan tenaga di bidang Migas dan Petrokimia.', 'jurusan1776695122.png', '2021-09-01 15:18:35', '2026-04-20 21:25:22'),
(4, 'Teknik Komputer Dan Jaringan', 'Kompetensi Keahlian Teknik Komputer dan Jaringan (TKJ) merupakan model pendidikan kejuruan yang berbasis teknologi informasi dan komunikasi. ', 'jurusan1776695113.png', '2021-09-01 15:18:56', '2026-04-20 21:25:13'),
(5, 'Pengembangan Perangkat Lunak & Gim', 'Program Keahlian Pengembangan Perangkat Lunak dan Gim (PPLG), sebelumnya dikenal sebagai Rekayasa Perangkat Lunak (RPL), merupakan salah satu jurusan unggulan di SMKN 1 Padaherang. Sejak didirikan pada tahun 2007, jurusan ini telah berkomitmen untuk membekali siswa dengan keterampilan dan pengetahuan di bidang teknologi informasi, khususnya dalam pengembangan perangkat lunak (software) komputer, website dan aplikasi/game Android.', 'jurusan1776695106.png', '2021-09-01 15:19:09', '2026-04-20 21:25:06'),
(8, 'Kompetensi Keahlian Teknik Elektronika Industri (TEIN)', 'Kompetensi Keahlian Teknik Elektronika Industri (TEIN) mendidik siswa agar mempunyai kemampuan / keterampilan kepada anak didik pada bidang sistem kontrol dan maintenance peralatan industri berbasis electrical control dan micro processor. Kompetensi tersebut meliputi pengetahuan dan keterampilan elektronika umum, mikrokontroller dan mikroprocessor, pneumatic dan PLC, programming berbasis komputer yang erat kaitannya dengan proses produksi di Industri.\r\n\r\n', 'jurusan1776695272.png', '2026-04-20 14:27:52', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pengaturan`
--

CREATE TABLE `pengaturan` (
  `id` int(11) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `telepon` varchar(20) NOT NULL,
  `alamat` text NOT NULL,
  `logo` varchar(50) NOT NULL,
  `favicon` varchar(50) NOT NULL,
  `tentang_sekolah` text NOT NULL,
  `foto_sekolah` varchar(50) NOT NULL,
  `google_maps` text NOT NULL,
  `nama_kepsek` varchar(50) NOT NULL,
  `foto_kepsek` varchar(50) NOT NULL,
  `sambutan_kepsek` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengaturan`
--

INSERT INTO `pengaturan` (`id`, `nama`, `email`, `telepon`, `alamat`, `logo`, `favicon`, `tentang_sekolah`, `foto_sekolah`, `google_maps`, `nama_kepsek`, `foto_kepsek`, `sambutan_kepsek`, `created_at`, `updated_at`) VALUES
(1, 'SMKN 1 PADAHERANG', 'smkn1padaherang@gmail.com', '012345678911', ' Padaherang No.Km.1, Karangsari, Kec. Padaherang, Kab. Pangandaran, Jawa Barat 46384', 'logo1763663105.jpg', 'favicon1776695340.png', '<p style=\"text-align: center;\"><strong>TENTANG</strong></p>\r\n<p style=\"text-align: center;\">Web sekolah ini didirikan pada tahun 2021 dengan penuh kegembiraan dan semangat yang membara. Web sekolah ini berlokasi di jalur internet dengan posisi yang sangat strategis.</p>\r\n<p style=\"text-align: center;\">&nbsp;</p>\r\n<p style=\"text-align: center;\"><strong>Visi Misi</strong></p>\r\n<p style=\"text-align: center;\">Menjadikan media informasi seperti youtube sebagai sarana untuk berbagi ilmu dan pengalaman tanpa batasan tempat dan waktu, sehingga dapat dimanfaatkan dengan baik oleh para pencari ilmu.</p>', 'sekolah1777940445.jpeg', 'https://share.google/pJCMLOt8ultLyj4eo', 'Drs. H. Ngadino Riadi, M.Pd', 'kepsek1763663340.jpg', '<p>Selamat datang para pencari inspirasi, semoga kalian sehat semua ya. Semangat terus dalam menuntut ilmu, jangan pernah bosan ya, kelak ilmu yang kamu pelajari hari ini, akan bermanfaat di masa yang akan datang, semoga hari-harimu selalu bahagia.</p>', '2021-08-14 15:24:49', '2026-05-05 07:20:45');

-- --------------------------------------------------------

--
-- Table structure for table `pengguna`
--

CREATE TABLE `pengguna` (
  `id` int(11) NOT NULL,
  `nama` varchar(30) NOT NULL,
  `username` varchar(30) NOT NULL,
  `password` varchar(50) NOT NULL,
  `level` enum('Super Admin','Admin') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengguna`
--

INSERT INTO `pengguna` (`id`, `nama`, `username`, `password`, `level`, `created_at`, `updated_at`) VALUES
(1, 'rizal', 'rizal sa123', '202cb962ac59075b964b07152d234b70', 'Super Admin', '2025-11-20 17:40:21', '2025-11-21 00:52:09'),
(2, 'rizal', 'rizal a123', '202cb962ac59075b964b07152d234b70', 'Admin', '2025-11-20 17:40:21', '2026-01-20 08:02:23');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `galeri`
--
ALTER TABLE `galeri`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `informasi`
--
ALTER TABLE `informasi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jurusan`
--
ALTER TABLE `jurusan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pengaturan`
--
ALTER TABLE `pengaturan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `galeri`
--
ALTER TABLE `galeri`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `informasi`
--
ALTER TABLE `informasi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `jurusan`
--
ALTER TABLE `jurusan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `pengaturan`
--
ALTER TABLE `pengaturan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
