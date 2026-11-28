-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 03, 2026 at 08:38 AM
-- Server version: 8.0.30
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_aslab`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_catat_presensi` (IN `p_jadwal_id` INT UNSIGNED, IN `p_mahasiswa_id` INT UNSIGNED, IN `p_status` ENUM('HADIR','IZIN','SAKIT','ALPA'))   BEGIN
    IF EXISTS (SELECT 1 FROM presensi_mahasiswa
               WHERE jadwal_id = p_jadwal_id AND mahasiswa_id = p_mahasiswa_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Mahasiswa sudah melakukan presensi pada jadwal ini';
    ELSE
        INSERT INTO presensi_mahasiswa (jadwal_id, mahasiswa_id, status)
        VALUES (p_jadwal_id, p_mahasiswa_id, p_status);
    END IF;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `aslab`
--

CREATE TABLE `aslab` (
  `aslab_id` int UNSIGNED NOT NULL,
  `npm` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('KOOR','ASLAB') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ASLAB',
  `db_username` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `aslab`
--

INSERT INTO `aslab` (`aslab_id`, `npm`, `nama`, `email`, `status`, `db_username`) VALUES
(1, '2310631170001', 'Mohamad Reffa Al Pratama', 'reffa@univ.ac.id', 'KOOR', NULL),
(2, '2310631170002', 'Cindy Priauly Maharani Putri', 'cindy@univ.ac.id', 'ASLAB', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `dosen`
--

CREATE TABLE `dosen` (
  `dosen_id` int UNSIGNED NOT NULL,
  `nidn` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dosen`
--

INSERT INTO `dosen` (`dosen_id`, `nidn`, `nama`, `email`) VALUES
(1, '0401018801', 'Dr. Budi Santoso, M.Kom.', 'budi@univ.ac.id');

-- --------------------------------------------------------

--
-- Table structure for table `jadwal_praktikum`
--

CREATE TABLE `jadwal_praktikum` (
  `jadwal_id` int UNSIGNED NOT NULL,
  `praktikum_id` int UNSIGNED NOT NULL,
  `pertemuan_ke` tinyint UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `jam_mulai` time NOT NULL,
  `jam_selesai` time NOT NULL,
  `ruangan` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL
) ;

--
-- Dumping data for table `jadwal_praktikum`
--

INSERT INTO `jadwal_praktikum` (`jadwal_id`, `praktikum_id`, `pertemuan_ke`, `tanggal`, `jam_mulai`, `jam_selesai`, `ruangan`) VALUES
(1, 1, 1, '2026-11-10', '08:00:00', '10:00:00', 'Lab 1'),
(2, 1, 2, '2026-11-17', '08:00:00', '10:00:00', 'Lab 1');

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `mahasiswa_id` int UNSIGNED NOT NULL,
  `npm` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kelas` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `angkatan` year DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`mahasiswa_id`, `npm`, `nama`, `kelas`, `angkatan`) VALUES
(1, '2410631170101', 'Andi Pratama', '2A', 2024),
(2, '2410631170102', 'Siti Aisyah', '2A', 2024);

-- --------------------------------------------------------

--
-- Table structure for table `mata_kuliah`
--

CREATE TABLE `mata_kuliah` (
  `matkul_id` int UNSIGNED NOT NULL,
  `kode_matkul` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_matkul` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sks` tinyint UNSIGNED NOT NULL,
  `dosen_id` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mata_kuliah`
--

INSERT INTO `mata_kuliah` (`matkul_id`, `kode_matkul`, `nama_matkul`, `sks`, `dosen_id`) VALUES
(1, 'IF2101', 'Basis Data', 3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `pengumpulan_tugas`
--

CREATE TABLE `pengumpulan_tugas` (
  `pengumpulan_id` int UNSIGNED NOT NULL,
  `tugas_id` int UNSIGNED NOT NULL,
  `mahasiswa_id` int UNSIGNED NOT NULL,
  `waktu_kumpul` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `file_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `catatan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengumpulan_tugas`
--

INSERT INTO `pengumpulan_tugas` (`pengumpulan_id`, `tugas_id`, `mahasiswa_id`, `waktu_kumpul`, `file_url`, `catatan`) VALUES
(1, 1, 1, '2026-11-03 15:30:33', 'https://example.com/andi_erd.pdf', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `penilaian`
--

CREATE TABLE `penilaian` (
  `penilaian_id` int UNSIGNED NOT NULL,
  `mahasiswa_id` int UNSIGNED NOT NULL,
  `tugas_id` int UNSIGNED DEFAULT NULL,
  `praktikum_id` int UNSIGNED DEFAULT NULL,
  `jenis` enum('TUGAS','UTS','UAS') COLLATE utf8mb4_unicode_ci NOT NULL,
  `nilai` decimal(5,2) NOT NULL,
  `dinilai_oleh` int UNSIGNED DEFAULT NULL,
  `tanggal_nilai` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ;

--
-- Dumping data for table `penilaian`
--

INSERT INTO `penilaian` (`penilaian_id`, `mahasiswa_id`, `tugas_id`, `praktikum_id`, `jenis`, `nilai`, `dinilai_oleh`, `tanggal_nilai`) VALUES
(1, 1, 1, NULL, 'TUGAS', '85.00', 2, '2026-11-03 15:30:33'),
(2, 1, NULL, 1, 'UTS', '78.00', 2, '2026-11-03 15:30:33');

--
-- Triggers `penilaian`
--
DELIMITER $$
CREATE TRIGGER `trg_penilaian_cek_aslab` BEFORE INSERT ON `penilaian` FOR EACH ROW BEGIN
    DECLARE v_praktikum INT UNSIGNED;

    IF (NEW.jenis = 'TUGAS' AND NEW.tugas_id IS NULL)
       OR (NEW.jenis IN ('UTS','UAS') AND NEW.praktikum_id IS NULL) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'TUGAS wajib tugas_id; UTS/UAS wajib praktikum_id';
    END IF;

    IF NEW.dinilai_oleh IS NOT NULL THEN
        IF NEW.jenis = 'TUGAS' THEN
            SELECT j.praktikum_id INTO v_praktikum
            FROM tugas t JOIN jadwal_praktikum j ON j.jadwal_id = t.jadwal_id
            WHERE t.tugas_id = NEW.tugas_id;
        ELSE
            SET v_praktikum = NEW.praktikum_id;
        END IF;

        IF NOT EXISTS (SELECT 1
                       FROM penugasan_aslab pa
                       JOIN jadwal_praktikum j ON j.jadwal_id = pa.jadwal_id
                       WHERE pa.aslab_id = NEW.dinilai_oleh
                         AND j.praktikum_id = v_praktikum) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Aslab tidak mengampu praktikum ini';
        END IF;
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_penilaian_cek_jenis_upd` BEFORE UPDATE ON `penilaian` FOR EACH ROW BEGIN
    IF (NEW.jenis = 'TUGAS' AND NEW.tugas_id IS NULL)
       OR (NEW.jenis IN ('UTS','UAS') AND NEW.praktikum_id IS NULL) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'TUGAS wajib tugas_id; UTS/UAS wajib praktikum_id';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `penugasan_aslab`
--

CREATE TABLE `penugasan_aslab` (
  `penugasan_id` int UNSIGNED NOT NULL,
  `jadwal_id` int UNSIGNED NOT NULL,
  `aslab_id` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `penugasan_aslab`
--

INSERT INTO `penugasan_aslab` (`penugasan_id`, `jadwal_id`, `aslab_id`) VALUES
(1, 1, 2),
(2, 2, 2);

-- --------------------------------------------------------

--
-- Table structure for table `praktikum`
--

CREATE TABLE `praktikum` (
  `praktikum_id` int UNSIGNED NOT NULL,
  `matkul_id` int UNSIGNED NOT NULL,
  `nama_praktikum` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `semester` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `praktikum`
--

INSERT INTO `praktikum` (`praktikum_id`, `matkul_id`, `nama_praktikum`, `semester`) VALUES
(1, 1, 'Praktikum Basis Data', 'Ganjil 2026/2027');

-- --------------------------------------------------------

--
-- Table structure for table `presensi_mahasiswa`
--

CREATE TABLE `presensi_mahasiswa` (
  `presensi_id` int UNSIGNED NOT NULL,
  `jadwal_id` int UNSIGNED NOT NULL,
  `mahasiswa_id` int UNSIGNED NOT NULL,
  `status` enum('HADIR','IZIN','SAKIT','ALPA') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'HADIR',
  `waktu_presensi` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `presensi_mahasiswa`
--

INSERT INTO `presensi_mahasiswa` (`presensi_id`, `jadwal_id`, `mahasiswa_id`, `status`, `waktu_presensi`) VALUES
(1, 1, 1, 'HADIR', '2026-11-03 15:30:33'),
(2, 1, 2, 'HADIR', '2026-11-03 15:30:33'),
(3, 2, 1, 'IZIN', '2026-11-03 15:30:33');

-- --------------------------------------------------------

--
-- Table structure for table `tugas`
--

CREATE TABLE `tugas` (
  `tugas_id` int UNSIGNED NOT NULL,
  `jadwal_id` int UNSIGNED NOT NULL,
  `aslab_id` int UNSIGNED NOT NULL,
  `judul` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `deadline` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tugas`
--

INSERT INTO `tugas` (`tugas_id`, `jadwal_id`, `aslab_id`, `judul`, `deskripsi`, `deadline`) VALUES
(1, 1, 2, 'Tugas 1 - ERD', 'Buat ERD sederhana', '2026-11-14 23:59:00');

--
-- Triggers `tugas`
--
DELIMITER $$
CREATE TRIGGER `trg_tugas_cek_aslab` BEFORE INSERT ON `tugas` FOR EACH ROW BEGIN
    IF NOT EXISTS (SELECT 1 FROM penugasan_aslab
                   WHERE jadwal_id = NEW.jadwal_id AND aslab_id = NEW.aslab_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Aslab tidak ditugaskan pada jadwal ini';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_jadwal_aslab`
-- (See below for the actual view)
--
CREATE TABLE `v_jadwal_aslab` (
`aslab_id` int unsigned
,`jadwal_id` int unsigned
,`jam_mulai` time
,`jam_selesai` time
,`nama_aslab` varchar(100)
,`nama_praktikum` varchar(100)
,`pertemuan_ke` tinyint unsigned
,`ruangan` varchar(30)
,`tanggal` date
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_rekap_kehadiran`
-- (See below for the actual view)
--
CREATE TABLE `v_rekap_kehadiran` (
`alpa` decimal(23,0)
,`hadir` decimal(23,0)
,`izin` decimal(23,0)
,`mahasiswa_id` int unsigned
,`nama_mahasiswa` varchar(100)
,`nama_praktikum` varchar(100)
,`npm` varchar(20)
,`persen_hadir` decimal(29,2)
,`praktikum_id` int unsigned
,`sakit` decimal(23,0)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_rekap_nilai`
-- (See below for the actual view)
--
CREATE TABLE `v_rekap_nilai` (
`mahasiswa_id` int unsigned
,`nama_mahasiswa` varchar(100)
,`npm` varchar(20)
,`praktikum_id` bigint unsigned
,`rata_tugas` decimal(6,2)
,`uas` decimal(5,2)
,`uts` decimal(5,2)
);

-- --------------------------------------------------------

--
-- Structure for view `v_jadwal_aslab`
--
DROP TABLE IF EXISTS `v_jadwal_aslab`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_jadwal_aslab`  AS SELECT `a`.`aslab_id` AS `aslab_id`, `a`.`nama` AS `nama_aslab`, `j`.`jadwal_id` AS `jadwal_id`, `p`.`nama_praktikum` AS `nama_praktikum`, `j`.`pertemuan_ke` AS `pertemuan_ke`, `j`.`tanggal` AS `tanggal`, `j`.`jam_mulai` AS `jam_mulai`, `j`.`jam_selesai` AS `jam_selesai`, `j`.`ruangan` AS `ruangan` FROM (((`penugasan_aslab` `pa` join `aslab` `a` on((`a`.`aslab_id` = `pa`.`aslab_id`))) join `jadwal_praktikum` `j` on((`j`.`jadwal_id` = `pa`.`jadwal_id`))) join `praktikum` `p` on((`p`.`praktikum_id` = `j`.`praktikum_id`)))  ;

-- --------------------------------------------------------

--
-- Structure for view `v_rekap_kehadiran`
--
DROP TABLE IF EXISTS `v_rekap_kehadiran`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_rekap_kehadiran`  AS SELECT `p`.`praktikum_id` AS `praktikum_id`, `p`.`nama_praktikum` AS `nama_praktikum`, `m`.`mahasiswa_id` AS `mahasiswa_id`, `m`.`npm` AS `npm`, `m`.`nama` AS `nama_mahasiswa`, sum((`pr`.`status` = 'HADIR')) AS `hadir`, sum((`pr`.`status` = 'IZIN')) AS `izin`, sum((`pr`.`status` = 'SAKIT')) AS `sakit`, sum((`pr`.`status` = 'ALPA')) AS `alpa`, round(((100 * sum((`pr`.`status` = 'HADIR'))) / count(0)),2) AS `persen_hadir` FROM (((`presensi_mahasiswa` `pr` join `jadwal_praktikum` `j` on((`j`.`jadwal_id` = `pr`.`jadwal_id`))) join `praktikum` `p` on((`p`.`praktikum_id` = `j`.`praktikum_id`))) join `mahasiswa` `m` on((`m`.`mahasiswa_id` = `pr`.`mahasiswa_id`))) GROUP BY `p`.`praktikum_id`, `p`.`nama_praktikum`, `m`.`mahasiswa_id`, `m`.`npm`, `m`.`nama`  ;

-- --------------------------------------------------------

--
-- Structure for view `v_rekap_nilai`
--
DROP TABLE IF EXISTS `v_rekap_nilai`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_rekap_nilai`  AS SELECT `m`.`mahasiswa_id` AS `mahasiswa_id`, `m`.`npm` AS `npm`, `m`.`nama` AS `nama_mahasiswa`, coalesce(`p1`.`praktikum_id`,`ps`.`praktikum_id`) AS `praktikum_id`, round(avg((case when (`n`.`jenis` = 'TUGAS') then `n`.`nilai` end)),2) AS `rata_tugas`, max((case when (`n`.`jenis` = 'UTS') then `n`.`nilai` end)) AS `uts`, max((case when (`n`.`jenis` = 'UAS') then `n`.`nilai` end)) AS `uas` FROM ((((`penilaian` `n` join `mahasiswa` `m` on((`m`.`mahasiswa_id` = `n`.`mahasiswa_id`))) left join `tugas` `t` on((`t`.`tugas_id` = `n`.`tugas_id`))) left join `jadwal_praktikum` `p1` on((`p1`.`jadwal_id` = `t`.`jadwal_id`))) left join `praktikum` `ps` on((`ps`.`praktikum_id` = `n`.`praktikum_id`))) GROUP BY `m`.`mahasiswa_id`, `m`.`npm`, `m`.`nama`, coalesce(`p1`.`praktikum_id`,`ps`.`praktikum_id`)  ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `aslab`
--
ALTER TABLE `aslab`
  ADD PRIMARY KEY (`aslab_id`),
  ADD UNIQUE KEY `npm` (`npm`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `db_username` (`db_username`);

--
-- Indexes for table `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`dosen_id`),
  ADD UNIQUE KEY `nidn` (`nidn`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `jadwal_praktikum`
--
ALTER TABLE `jadwal_praktikum`
  ADD PRIMARY KEY (`jadwal_id`),
  ADD UNIQUE KEY `uq_jadwal_pertemuan` (`praktikum_id`,`pertemuan_ke`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`mahasiswa_id`),
  ADD UNIQUE KEY `npm` (`npm`);

--
-- Indexes for table `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD PRIMARY KEY (`matkul_id`),
  ADD UNIQUE KEY `kode_matkul` (`kode_matkul`),
  ADD KEY `fk_matkul_dosen` (`dosen_id`);

--
-- Indexes for table `pengumpulan_tugas`
--
ALTER TABLE `pengumpulan_tugas`
  ADD PRIMARY KEY (`pengumpulan_id`),
  ADD UNIQUE KEY `uq_kumpul` (`tugas_id`,`mahasiswa_id`),
  ADD KEY `fk_kumpul_mhs` (`mahasiswa_id`);

--
-- Indexes for table `penilaian`
--
ALTER TABLE `penilaian`
  ADD PRIMARY KEY (`penilaian_id`),
  ADD UNIQUE KEY `uq_nilai_tugas` (`mahasiswa_id`,`tugas_id`),
  ADD UNIQUE KEY `uq_nilai_ujian` (`mahasiswa_id`,`praktikum_id`,`jenis`),
  ADD KEY `fk_nilai_tugas` (`tugas_id`),
  ADD KEY `fk_nilai_praktikum` (`praktikum_id`),
  ADD KEY `fk_nilai_aslab` (`dinilai_oleh`);

--
-- Indexes for table `penugasan_aslab`
--
ALTER TABLE `penugasan_aslab`
  ADD PRIMARY KEY (`penugasan_id`),
  ADD UNIQUE KEY `uq_penugasan` (`jadwal_id`,`aslab_id`),
  ADD KEY `fk_penugasan_aslab` (`aslab_id`);

--
-- Indexes for table `praktikum`
--
ALTER TABLE `praktikum`
  ADD PRIMARY KEY (`praktikum_id`),
  ADD KEY `fk_praktikum_matkul` (`matkul_id`);

--
-- Indexes for table `presensi_mahasiswa`
--
ALTER TABLE `presensi_mahasiswa`
  ADD PRIMARY KEY (`presensi_id`),
  ADD UNIQUE KEY `uq_presensi` (`jadwal_id`,`mahasiswa_id`),
  ADD KEY `fk_presensi_mhs` (`mahasiswa_id`);

--
-- Indexes for table `tugas`
--
ALTER TABLE `tugas`
  ADD PRIMARY KEY (`tugas_id`),
  ADD KEY `fk_tugas_jadwal` (`jadwal_id`),
  ADD KEY `fk_tugas_aslab` (`aslab_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `aslab`
--
ALTER TABLE `aslab`
  MODIFY `aslab_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `dosen`
--
ALTER TABLE `dosen`
  MODIFY `dosen_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `jadwal_praktikum`
--
ALTER TABLE `jadwal_praktikum`
  MODIFY `jadwal_id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `mahasiswa_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  MODIFY `matkul_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pengumpulan_tugas`
--
ALTER TABLE `pengumpulan_tugas`
  MODIFY `pengumpulan_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `penilaian`
--
ALTER TABLE `penilaian`
  MODIFY `penilaian_id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penugasan_aslab`
--
ALTER TABLE `penugasan_aslab`
  MODIFY `penugasan_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `praktikum`
--
ALTER TABLE `praktikum`
  MODIFY `praktikum_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `presensi_mahasiswa`
--
ALTER TABLE `presensi_mahasiswa`
  MODIFY `presensi_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tugas`
--
ALTER TABLE `tugas`
  MODIFY `tugas_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `jadwal_praktikum`
--
ALTER TABLE `jadwal_praktikum`
  ADD CONSTRAINT `fk_jadwal_praktikum` FOREIGN KEY (`praktikum_id`) REFERENCES `praktikum` (`praktikum_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD CONSTRAINT `fk_matkul_dosen` FOREIGN KEY (`dosen_id`) REFERENCES `dosen` (`dosen_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `pengumpulan_tugas`
--
ALTER TABLE `pengumpulan_tugas`
  ADD CONSTRAINT `fk_kumpul_mhs` FOREIGN KEY (`mahasiswa_id`) REFERENCES `mahasiswa` (`mahasiswa_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_kumpul_tugas` FOREIGN KEY (`tugas_id`) REFERENCES `tugas` (`tugas_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `penilaian`
--
ALTER TABLE `penilaian`
  ADD CONSTRAINT `fk_nilai_aslab` FOREIGN KEY (`dinilai_oleh`) REFERENCES `aslab` (`aslab_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_nilai_mhs` FOREIGN KEY (`mahasiswa_id`) REFERENCES `mahasiswa` (`mahasiswa_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_nilai_praktikum` FOREIGN KEY (`praktikum_id`) REFERENCES `praktikum` (`praktikum_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_nilai_tugas` FOREIGN KEY (`tugas_id`) REFERENCES `tugas` (`tugas_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `penugasan_aslab`
--
ALTER TABLE `penugasan_aslab`
  ADD CONSTRAINT `fk_penugasan_aslab` FOREIGN KEY (`aslab_id`) REFERENCES `aslab` (`aslab_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_penugasan_jadwal` FOREIGN KEY (`jadwal_id`) REFERENCES `jadwal_praktikum` (`jadwal_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `praktikum`
--
ALTER TABLE `praktikum`
  ADD CONSTRAINT `fk_praktikum_matkul` FOREIGN KEY (`matkul_id`) REFERENCES `mata_kuliah` (`matkul_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `presensi_mahasiswa`
--
ALTER TABLE `presensi_mahasiswa`
  ADD CONSTRAINT `fk_presensi_jadwal` FOREIGN KEY (`jadwal_id`) REFERENCES `jadwal_praktikum` (`jadwal_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_presensi_mhs` FOREIGN KEY (`mahasiswa_id`) REFERENCES `mahasiswa` (`mahasiswa_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tugas`
--
ALTER TABLE `tugas`
  ADD CONSTRAINT `fk_tugas_aslab` FOREIGN KEY (`aslab_id`) REFERENCES `aslab` (`aslab_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_tugas_jadwal` FOREIGN KEY (`jadwal_id`) REFERENCES `jadwal_praktikum` (`jadwal_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
