-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 06, 2023 at 03:29 AM
-- Server version: 10.4.21-MariaDB
-- PHP Version: 7.4.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `poliklinik`
--

-- --------------------------------------------------------

--
-- Table structure for table `detail`
--

CREATE TABLE `detail` (
  `NomorResep` int(11) NOT NULL,
  `KodeObat` varchar(5) NOT NULL,
  `Dosis` varchar(20) NOT NULL,
  `Jumlah` smallint(6) NOT NULL,
  `SubTotal` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `detail`
--

INSERT INTO `detail` (`NomorResep`, `KodeObat`, `Dosis`, `Jumlah`, `SubTotal`) VALUES
(6, 'O-5', '3x Sehari', 1, '50000.00');

--
-- Triggers `detail`
--
DELIMITER $$
CREATE TRIGGER `kembalikan_obat` AFTER DELETE ON `detail` FOR EACH ROW BEGIN
	UPDATE obat SET StokObat=StokObat+OLD.Jumlah WHERE KodeObat=OLD.KodeObat;
	UPDATE resep SET TotalHarga=TotalHarga-OLD.SubTotal WHERE NomorResep=OLD.NomorResep;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `kurangi_obat` AFTER INSERT ON `detail` FOR EACH ROW BEGIN
	UPDATE obat SET StokObat=StokObat-NEW.Jumlah WHERE KodeObat=NEW.KodeObat;
	UPDATE resep SET TotalHarga = TotalHarga + NEW.SubTotal WHERE NomorResep = NEW.NomorResep;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `update_obat` AFTER UPDATE ON `detail` FOR EACH ROW BEGIN
	IF(NEW.Jumlah < OLD.Jumlah) THEN
	UPDATE obat SET StokObat = StokObat+(OLD.Jumlah-NEW.Jumlah) WHERE KodeObat=OLD.KodeObat;
	ELSE
	UPDATE obat SET StokObat = StokObat-(NEW.Jumlah-OLD.Jumlah) WHERE KodeObat=OLD.KodeObat;
	END IF;
	
	IF(NEW.SubTotal < OLD.SubTotal) THEN
	UPDATE resep SET TotalHarga = TotalHarga-(OLD.SubTotal-NEW.SubTotal) WHERE NomorResep=OLD.NomorResep;
	ELSE
	UPDATE resep SET TotalHarga = TotalHarga+(NEW.SubTotal-OLD.SubTotal) WHERE NomorResep=OLD.NomorResep;
	END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `dokter`
--

CREATE TABLE `dokter` (
  `KodeDokter` varchar(5) NOT NULL,
  `NamaDokter` varchar(40) NOT NULL,
  `Spesialis` varchar(30) NOT NULL,
  `AlamatDokter` varchar(50) NOT NULL,
  `TeleponDokter` varchar(13) NOT NULL,
  `Tarif` decimal(15,2) NOT NULL,
  `KodePoli` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `dokter`
--

INSERT INTO `dokter` (`KodeDokter`, `NamaDokter`, `Spesialis`, `AlamatDokter`, `TeleponDokter`, `Tarif`, `KodePoli`) VALUES
('DO-1', 'Dokter Gigi', 'Gigi', 'Malang', '0000', '100000.00', 'PO-1'),
('DO-2', 'Dokter Jantung', 'Jantung', 'Malang', '0000', '700000.00', 'PO-2'),
('DO-3', 'Dokter Ginjal', 'Ginjal', 'Malang', '0000', '50000.00', 'PO-2'),
('DO-4', 'Dokter Usus', 'Usus', 'Malang', '0000', '150000.00', 'PO-2');

-- --------------------------------------------------------

--
-- Table structure for table `jadwalpraktek`
--

CREATE TABLE `jadwalpraktek` (
  `KodeJadwal` varchar(5) NOT NULL,
  `Hari` varchar(15) DEFAULT NULL,
  `JamMulai` varchar(10) DEFAULT NULL,
  `JamSelesai` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `obat`
--

CREATE TABLE `obat` (
  `KodeObat` varchar(5) NOT NULL,
  `NamaObat` varchar(40) NOT NULL,
  `JenisObat` varchar(30) NOT NULL,
  `Kategori` varchar(30) NOT NULL,
  `HargaObat` decimal(15,2) NOT NULL,
  `StokObat` int(7) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `obat`
--

INSERT INTO `obat` (`KodeObat`, `NamaObat`, `JenisObat`, `Kategori`, `HargaObat`, `StokObat`) VALUES
('O-1', 'Panadol', 'Strip', 'Bebas', '7000.00', 97),
('O-2', 'Mixagrip', 'Strip', 'Bebas', '2000.00', 100),
('O-3', 'Oskadon', 'Pusing', 'Bebas', '1500.00', 100),
('O-4', 'Bodrex', 'Pil', 'Bebas', '30000.00', 90),
('O-5', 'Geliga Balsem', 'Pack', 'Bebas', '50000.00', 99);

--
-- Triggers `obat`
--
DELIMITER $$
CREATE TRIGGER `update_subtotal` AFTER UPDATE ON `obat` FOR EACH ROW BEGIN
	IF(OLD.HargaObat<NEW.HargaObat) THEN
	UPDATE detail SET SubTotal = SubTotal+((NEW.HargaObat-OLD.HargaObat));
	END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `pasien`
--

CREATE TABLE `pasien` (
  `KodePasien` int(11) NOT NULL,
  `NamaPasien` varchar(40) NOT NULL,
  `AlamatPasien` varchar(50) NOT NULL,
  `GenderPasien` varchar(1) NOT NULL,
  `TglLahirPasien` date DEFAULT NULL,
  `UmurPasien` tinyint(4) NOT NULL,
  `TeleponPasien` varchar(13) NOT NULL,
  `TglRegPasien` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `pasien`
--

INSERT INTO `pasien` (`KodePasien`, `NamaPasien`, `AlamatPasien`, `GenderPasien`, `TglLahirPasien`, `UmurPasien`, `TeleponPasien`, `TglRegPasien`) VALUES
(1, 'Pasien 1', 'Malang', 'P', '1990-08-02', 17, '0000', '2023-08-02'),
(2, 'Pasien 2', 'Malang', 'L', '1990-08-02', 17, '0000', '2023-08-02'),
(3, 'Pasien 3', 'Malang', 'L', '1990-08-02', 20, '0000', '2023-08-02'),
(4, 'Pasien 4', 'Malang', 'L', '1990-08-02', 15, '0000', '2023-08-02'),
(5, 'Pasien 5', 'Malang', 'L', '1990-08-02', 30, '0000', '2023-08-02'),
(6, 'Agus', 'Malang', 'P', '2024-12-20', -1, '1234abc', '2023-03-02');

-- --------------------------------------------------------

--
-- Table structure for table `pegawai`
--

CREATE TABLE `pegawai` (
  `NIP` varchar(25) NOT NULL,
  `NamaPeg` varchar(25) DEFAULT NULL,
  `TelpPeg` varchar(20) DEFAULT NULL,
  `TglLahirPeg` date DEFAULT NULL,
  `JnsKelPeg` varchar(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `pendaftaran`
--

CREATE TABLE `pendaftaran` (
  `NoDaftar` int(11) NOT NULL,
  `WaktuDaftar` datetime NOT NULL,
  `KodePasien` int(11) NOT NULL,
  `KodeDokter` varchar(5) NOT NULL,
  `IdUser` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `pendaftaran`
--

INSERT INTO `pendaftaran` (`NoDaftar`, `WaktuDaftar`, `KodePasien`, `KodeDokter`, `IdUser`) VALUES
(1, '2023-03-06 04:54:06', 2, 'DO-2', 'ID-1'),
(3, '2023-03-06 04:46:18', 2, 'DO-3', 'ID-1'),
(5, '2023-03-06 04:51:50', 5, 'DO-4', 'ID-1'),
(6, '2023-03-06 04:51:58', 6, 'DO-2', 'ID-1'),
(12, '2023-03-06 06:30:59', 4, 'DO-3', 'ID-1');

--
-- Triggers `pendaftaran`
--
DELIMITER $$
CREATE TRIGGER `tambah_resep` AFTER INSERT ON `pendaftaran` FOR EACH ROW BEGIN
	INSERT INTO resep values(NEW.NoDaftar,now(),0,0,0,NEW.NoDaftar,NEW.IdUser);
	UPDATE resep SET TotalHarga = (SELECT Tarif FROM dokter WHERE KodeDokter = NEW.KodeDokter) where NEW.NoDaftar=NoDaftar;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `poli`
--

CREATE TABLE `poli` (
  `KodePoli` varchar(5) NOT NULL,
  `NamaPoli` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `poli`
--

INSERT INTO `poli` (`KodePoli`, `NamaPoli`) VALUES
('PO-1', 'Gigi'),
('PO-2', 'Penyakit Dalam'),
('PO-3', 'Penyakit Luar');

-- --------------------------------------------------------

--
-- Table structure for table `rekammedis`
--

CREATE TABLE `rekammedis` (
  `NoRemed` int(11) NOT NULL,
  `Keluhan` varchar(225) DEFAULT NULL,
  `Diagnosa` varchar(225) DEFAULT NULL,
  `Perawatan` varchar(225) DEFAULT NULL,
  `Tindakan` varchar(225) DEFAULT NULL,
  `BeratBadan` int(11) DEFAULT NULL,
  `TensiDiastolik` int(11) DEFAULT NULL,
  `TensiSistolik` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `resep`
--

CREATE TABLE `resep` (
  `NomorResep` int(11) NOT NULL,
  `TanggalTebus` date NOT NULL,
  `TotalHarga` decimal(15,2) DEFAULT NULL,
  `Bayar` decimal(15,2) DEFAULT NULL,
  `Kembali` decimal(15,2) DEFAULT NULL,
  `NoDaftar` int(11) NOT NULL,
  `IdUser` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `resep`
--

INSERT INTO `resep` (`NomorResep`, `TanggalTebus`, `TotalHarga`, `Bayar`, `Kembali`, `NoDaftar`, `IdUser`) VALUES
(1, '2023-03-06', '700000.00', '0.00', '0.00', 1, 'ID-1'),
(3, '2023-03-06', '50000.00', '0.00', '0.00', 3, 'ID-1'),
(5, '2023-03-06', '150000.00', '0.00', '0.00', 5, 'ID-1'),
(6, '2023-03-06', '750000.00', '0.00', '0.00', 6, 'ID-1'),
(12, '2023-03-06', '50000.00', '0.00', '0.00', 12, 'ID-1');

--
-- Triggers `resep`
--
DELIMITER $$
CREATE TRIGGER `hapus_resep` AFTER DELETE ON `resep` FOR EACH ROW BEGIN
	DELETE from pendaftaran where OLD.NoDaftar=NoDaftar;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `useradmin`
--

CREATE TABLE `useradmin` (
  `IdUser` varchar(5) NOT NULL,
  `Nama` varchar(30) NOT NULL,
  `JenisKelamin` varchar(1) NOT NULL,
  `Alamat` varchar(50) NOT NULL,
  `NoTelp` varchar(13) NOT NULL,
  `Username` varchar(20) NOT NULL,
  `Password` varchar(20) NOT NULL,
  `Level` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `useradmin`
--

INSERT INTO `useradmin` (`IdUser`, `Nama`, `JenisKelamin`, `Alamat`, `NoTelp`, `Username`, `Password`, `Level`) VALUES
('ID-1', 'YogaDwpm', 'L', 'Malang', '0000', 'admin', 'admin', 'Superadmin'),
('ID-3', 'Dokter', 'L', 'Malang', '0000', 'dokter', 'dokter', 'Dokter'),
('ID-4', 'admin1', 'P', 'a', '12', 'admin1', 'admin1', 'Admin');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `detail`
--
ALTER TABLE `detail`
  ADD KEY `KodeObat` (`KodeObat`),
  ADD KEY `detail_ibfk_2` (`NomorResep`);

--
-- Indexes for table `dokter`
--
ALTER TABLE `dokter`
  ADD PRIMARY KEY (`KodeDokter`),
  ADD KEY `KodePoli` (`KodePoli`);

--
-- Indexes for table `jadwalpraktek`
--
ALTER TABLE `jadwalpraktek`
  ADD PRIMARY KEY (`KodeJadwal`);

--
-- Indexes for table `obat`
--
ALTER TABLE `obat`
  ADD PRIMARY KEY (`KodeObat`);

--
-- Indexes for table `pasien`
--
ALTER TABLE `pasien`
  ADD PRIMARY KEY (`KodePasien`);

--
-- Indexes for table `pegawai`
--
ALTER TABLE `pegawai`
  ADD PRIMARY KEY (`NIP`);

--
-- Indexes for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD PRIMARY KEY (`NoDaftar`),
  ADD KEY `KodePasien` (`KodePasien`),
  ADD KEY `KodeDokter` (`KodeDokter`),
  ADD KEY `IdUser` (`IdUser`);

--
-- Indexes for table `poli`
--
ALTER TABLE `poli`
  ADD PRIMARY KEY (`KodePoli`);

--
-- Indexes for table `rekammedis`
--
ALTER TABLE `rekammedis`
  ADD PRIMARY KEY (`NoRemed`);

--
-- Indexes for table `resep`
--
ALTER TABLE `resep`
  ADD PRIMARY KEY (`NomorResep`),
  ADD KEY `IdUser` (`IdUser`),
  ADD KEY `resep_ibfk_1` (`NoDaftar`);

--
-- Indexes for table `useradmin`
--
ALTER TABLE `useradmin`
  ADD PRIMARY KEY (`IdUser`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `resep`
--
ALTER TABLE `resep`
  MODIFY `NomorResep` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail`
--
ALTER TABLE `detail`
  ADD CONSTRAINT `detail_ibfk_1` FOREIGN KEY (`KodeObat`) REFERENCES `obat` (`KodeObat`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detail_ibfk_2` FOREIGN KEY (`NomorResep`) REFERENCES `resep` (`NomorResep`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `dokter`
--
ALTER TABLE `dokter`
  ADD CONSTRAINT `dokter_ibfk_1` FOREIGN KEY (`KodePoli`) REFERENCES `poli` (`KodePoli`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD CONSTRAINT `pendaftaran_ibfk_1` FOREIGN KEY (`KodePasien`) REFERENCES `pasien` (`KodePasien`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pendaftaran_ibfk_2` FOREIGN KEY (`KodeDokter`) REFERENCES `dokter` (`KodeDokter`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pendaftaran_ibfk_3` FOREIGN KEY (`IdUser`) REFERENCES `useradmin` (`IdUser`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `resep`
--
ALTER TABLE `resep`
  ADD CONSTRAINT `resep_ibfk_1` FOREIGN KEY (`NoDaftar`) REFERENCES `pendaftaran` (`NoDaftar`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `resep_ibfk_2` FOREIGN KEY (`IdUser`) REFERENCES `useradmin` (`IdUser`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
