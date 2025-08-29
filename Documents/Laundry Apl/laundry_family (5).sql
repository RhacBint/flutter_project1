-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 13, 2025 at 02:20 AM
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
-- Database: `laundry family`
--

-- --------------------------------------------------------

--
-- Table structure for table `akun`
--

CREATE TABLE `akun` (
  `username` char(10) NOT NULL,
  `password` char(10) NOT NULL,
  `nama` varchar(15) NOT NULL,
  `id_barang` int(11) NOT NULL,
  `id_pelanggan` int(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `akun`
--

INSERT INTO `akun` (`username`, `password`, `nama`, `id_barang`, `id_pelanggan`) VALUES
('aldo', '123', 'aldo pandu', 9, 1);

-- --------------------------------------------------------

--
-- Table structure for table `barang`
--

CREATE TABLE `barang` (
  `id_barang` int(11) NOT NULL,
  `jenis_barang` varchar(100) NOT NULL,
  `harga_barang` decimal(10,2) NOT NULL,
  `stok` int(15) NOT NULL,
  `id_paket` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `barang`
--

INSERT INTO `barang` (`id_barang`, `jenis_barang`, `harga_barang`, `stok`, `id_paket`) VALUES
(1, 'cuci kering setrika: deterjen,pelembut pakaian,kanji, pewangi pakaian,plastik laundry  ', 500.00, 2, 5),
(2, 'cuci kering lipat: deterjen,pelembut pakaian,pewangi pakaian,plastik laundry', 500.00, 27, 2),
(3, 'cuci kering: untuk pakaian bahan wol, sutra dan berlabel dry-clean pelarut kering,sabun kering,uap', 1000.00, 6, 3),
(4, 'cuci basah: deterjen,pelembut pakaian,pewangi pakaian', 500.00, 12, 1),
(5, 'cuci satuan: deterjen,pelembut pakaian,pewangi pakaian,kanji,bahan kimia penghilang noda,bahan kimia', 1500.00, 27, 3),
(6, 'cuci sepatu: deterjen khusus sepatu,sabun cuci piring,baking soda,cuka putih,sikat,kain microfiber', 3500.00, 35, 15),
(7, 'cuci kering saja: deterjen,pelembut pakaian,pewangi pakaian,hanger', 300.00, 17, 8),
(8, 'cuci barang lainnya: deterjen lembut,sabun cuci piring,baking soda,cuka putih,sabun mandi cair,sampo', 1500.00, 14, 10),
(9, 'setrika: pewangi baju', 300.00, 10, 7);

-- --------------------------------------------------------

--
-- Table structure for table `paket`
--

CREATE TABLE `paket` (
  `id_paket` int(11) NOT NULL,
  `harga_paket` decimal(10,2) NOT NULL,
  `jenis_paket` varchar(50) NOT NULL,
  `nama_paket` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `paket`
--

INSERT INTO `paket` (`id_paket`, `harga_paket`, `jenis_paket`, `nama_paket`) VALUES
(1, 15000.00, 'kg', 'cuci basah express/2hari'),
(2, 4500.00, 'kg', 'cuci kering reguler/4hari'),
(3, 15000.00, 'kg', 'cuci kering express/2hari'),
(4, 7500.00, 'kg', 'cuci kering setrika express/2hari'),
(5, 5500.00, 'kg', 'cuci kering setrika reguler/4hari'),
(6, 5500.00, 'kg', 'setrika express/2hari'),
(7, 4500.00, 'kg', 'setrika reguler/4hari'),
(8, 15000.00, 'kg', 'cuci kering express/2hari'),
(9, 15000.00, 'kg', 'badcover reguler/4hari'),
(10, 25000.00, 'kg', 'badcover express/2hari'),
(11, 15000.00, 'kg', 'selimut reguler/4hari'),
(12, 25000.00, 'kg', 'selimut express/2hari'),
(13, 15000.00, 'satuan', 'jaket reguler/4hari'),
(14, 18000.00, 'satuan', 'jaket express/3hari'),
(15, 15000.00, 'satuan', 'sepatu reguler/4hari'),
(16, 18000.00, 'satuan', 'sepatu express/2hari'),
(17, 15000.00, 'satuan', 'jas reguler/6hari'),
(18, 18000.00, 'satuan', 'jas express/2hari'),
(19, 25000.00, 'satuan', 'cuci basah express/3hari');

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan`
--

CREATE TABLE `pelanggan` (
  `id_pelanggan` int(15) NOT NULL,
  `nama_pelanggan` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pelanggan`
--

INSERT INTO `pelanggan` (`id_pelanggan`, `nama_pelanggan`) VALUES
(1, 'reni'),
(2, 'iqbal'),
(3, 'Gendon');

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `id_supplier` int(11) NOT NULL,
  `nama_supplier` varchar(100) NOT NULL,
  `no_telp` varchar(15) NOT NULL,
  `alamat` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `supplier`
--

INSERT INTO `supplier` (`id_supplier`, `nama_supplier`, `no_telp`, `alamat`, `email`) VALUES
(3, 'RajaWangi11', '081234569212', 'jln.Merdeka IV,cangkriman,Nganjuk', 'RajaWangi@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_beli`
--

CREATE TABLE `transaksi_beli` (
  `id_transaksi_b` int(11) NOT NULL,
  `jmlh_beli` int(11) NOT NULL,
  `total_harga` decimal(10,2) NOT NULL,
  `tgl_beli` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `id_supplier` int(11) NOT NULL,
  `id_barang` int(11) NOT NULL,
  `harga_barang` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaksi_beli`
--

INSERT INTO `transaksi_beli` (`id_transaksi_b`, `jmlh_beli`, `total_harga`, `tgl_beli`, `id_supplier`, `id_barang`, `harga_barang`) VALUES
(35, 11, 5500.00, '2024-12-13 07:35:57', 3, 4, 500.00),
(36, 12, 6000.00, '2024-12-13 07:36:54', 3, 1, 500.00),
(37, 12, 12000.00, '2024-12-13 07:37:25', 3, 3, 1000.00),
(38, 2, 600.00, '2024-12-13 07:39:45', 3, 9, 300.00),
(39, 1, 500.00, '2025-01-20 16:17:42', 3, 4, 500.00),
(40, 10, 10000.00, '2025-02-03 01:42:46', 3, 3, 1000.00),
(41, 6, 3000.00, '2025-02-12 11:49:24', 3, 2, 500.00),
(42, 6, 3000.00, '2025-02-12 11:50:27', 3, 2, 500.00);

--
-- Triggers `transaksi_beli`
--
DELIMITER $$
CREATE TRIGGER `update_beli` AFTER INSERT ON `transaksi_beli` FOR EACH ROW BEGIN
    UPDATE barang 
    SET stok = stok + NEW.jmlh_beli
    WHERE id_barang = NEW.id_barang;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_jual`
--

CREATE TABLE `transaksi_jual` (
  `id_transaksi_j` int(11) NOT NULL,
  `jmlh_jual` int(11) NOT NULL,
  `total_harga` decimal(10,2) NOT NULL,
  `tgl_selesai` date NOT NULL,
  `tgl_masuk` date NOT NULL DEFAULT current_timestamp(),
  `id_paket` int(11) NOT NULL,
  `id_barang` int(11) NOT NULL,
  `nama_pelanggan` varchar(50) NOT NULL,
  `jenis_paket` varchar(50) NOT NULL,
  `harga_paket` decimal(10,2) NOT NULL,
  `id_pelanggan` int(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaksi_jual`
--

INSERT INTO `transaksi_jual` (`id_transaksi_j`, `jmlh_jual`, `total_harga`, `tgl_selesai`, `tgl_masuk`, `id_paket`, `id_barang`, `nama_pelanggan`, `jenis_paket`, `harga_paket`, `id_pelanggan`) VALUES
(1, 5, 20000.00, '2024-12-07', '2024-12-03', 11, 1, 'Reni', 'kg', 60000.00, 1),
(2, 6, 45000.00, '2024-12-04', '2024-12-03', 4, 1, 'Iqbal', 'kg', 7500.00, 2),
(106, 8, 44000.00, '2024-12-06', '2024-12-03', 5, 1, 'Gendon', 'kg', 5500.00, 3),
(107, 8, 200000.00, '2024-12-06', '2024-12-03', 19, 4, 'Gendon', 'kg', 25000.00, 3),
(108, 8, 200000.00, '2024-12-05', '2024-12-03', 19, 4, 'Gendon', 'kg', 25000.00, 3),
(109, 8, 200000.00, '2024-12-09', '2024-12-03', 19, 4, 'Gendon', 'kg', 25000.00, 3),
(114, 4, 18000.00, '2025-02-06', '2025-02-03', 2, 3, 'rendi', 'kg', 4500.00, NULL);

--
-- Triggers `transaksi_jual`
--
DELIMITER $$
CREATE TRIGGER `update jual` AFTER INSERT ON `transaksi_jual` FOR EACH ROW BEGIN
    DECLARE current_stock INT;

    -- Mengambil stok saat ini
    SELECT stok INTO current_stock 
    FROM barang 
    WHERE id_barang = NEW.id_barang;

    -- Memeriksa apakah stok mencukupi
    IF current_stock >= NEW.jmlh_jual THEN
        -- Melakukan pembaruan stok jika mencukupi
        UPDATE barang 
        SET stok = stok - NEW.jmlh_jual
        WHERE id_barang = NEW.id_barang;
    ELSE
        -- Jika stok tidak mencukupi, transaksi dibatalkan
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Stok tidak mencukupi. Transaksi tidak dapat dilakukan.';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Stand-in structure for view `transaksi_jual_paket`
-- (See below for the actual view)
--
CREATE TABLE `transaksi_jual_paket` (
`id_transaksi_j` int(11)
,`tgl_selesai` date
,`id_paket` int(11)
,`nama_paket` varchar(100)
,`nama_pelanggan` varchar(50)
,`jmlh_jual` int(11)
,`jenis_paket` varchar(50)
,`harga_paket` decimal(10,2)
,`total_harga` decimal(10,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_transaksi_beli_barang`
-- (See below for the actual view)
--
CREATE TABLE `view_transaksi_beli_barang` (
`id_transaksi_b` int(11)
,`tgl_beli` timestamp
,`id_barang` int(11)
,`jenis_barang` varchar(100)
,`jmlh_beli` int(11)
,`harga_barang` decimal(10,2)
,`total_harga` decimal(20,2)
);

-- --------------------------------------------------------

--
-- Structure for view `transaksi_jual_paket`
--
DROP TABLE IF EXISTS `transaksi_jual_paket`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `transaksi_jual_paket`  AS SELECT `tj`.`id_transaksi_j` AS `id_transaksi_j`, `tj`.`tgl_selesai` AS `tgl_selesai`, `p`.`id_paket` AS `id_paket`, `p`.`nama_paket` AS `nama_paket`, `tj`.`nama_pelanggan` AS `nama_pelanggan`, `tj`.`jmlh_jual` AS `jmlh_jual`, `p`.`jenis_paket` AS `jenis_paket`, `p`.`harga_paket` AS `harga_paket`, `tj`.`total_harga` AS `total_harga` FROM (`transaksi_jual` `tj` join `paket` `p` on(`tj`.`id_paket` = `p`.`id_paket`)) ;

-- --------------------------------------------------------

--
-- Structure for view `view_transaksi_beli_barang`
--
DROP TABLE IF EXISTS `view_transaksi_beli_barang`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_transaksi_beli_barang`  AS SELECT `tb`.`id_transaksi_b` AS `id_transaksi_b`, `tb`.`tgl_beli` AS `tgl_beli`, `tb`.`id_barang` AS `id_barang`, `b`.`jenis_barang` AS `jenis_barang`, `tb`.`jmlh_beli` AS `jmlh_beli`, `b`.`harga_barang` AS `harga_barang`, `b`.`harga_barang`* `tb`.`jmlh_beli` AS `total_harga` FROM (`transaksi_beli` `tb` join `barang` `b` on(`tb`.`id_barang` = `b`.`id_barang`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `akun`
--
ALTER TABLE `akun`
  ADD PRIMARY KEY (`username`),
  ADD KEY `id_barang` (`id_barang`),
  ADD KEY `id_customer` (`id_pelanggan`),
  ADD KEY `id_pelanggan` (`id_pelanggan`);

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id_barang`),
  ADD KEY `id_paket` (`id_paket`);

--
-- Indexes for table `paket`
--
ALTER TABLE `paket`
  ADD PRIMARY KEY (`id_paket`);

--
-- Indexes for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`id_pelanggan`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`id_supplier`);

--
-- Indexes for table `transaksi_beli`
--
ALTER TABLE `transaksi_beli`
  ADD PRIMARY KEY (`id_transaksi_b`),
  ADD KEY `id_supplier` (`id_supplier`,`id_barang`),
  ADD KEY `id_barang` (`id_barang`);

--
-- Indexes for table `transaksi_jual`
--
ALTER TABLE `transaksi_jual`
  ADD PRIMARY KEY (`id_transaksi_j`),
  ADD KEY `id_paket` (`id_paket`,`id_barang`),
  ADD KEY `id_barang` (`id_barang`),
  ADD KEY `id_pelanggan` (`id_pelanggan`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `barang`
--
ALTER TABLE `barang`
  MODIFY `id_barang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

--
-- AUTO_INCREMENT for table `paket`
--
ALTER TABLE `paket`
  MODIFY `id_paket` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `supplier`
--
ALTER TABLE `supplier`
  MODIFY `id_supplier` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `transaksi_beli`
--
ALTER TABLE `transaksi_beli`
  MODIFY `id_transaksi_b` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `transaksi_jual`
--
ALTER TABLE `transaksi_jual`
  MODIFY `id_transaksi_j` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=116;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `akun`
--
ALTER TABLE `akun`
  ADD CONSTRAINT `akun_ibfk_1` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id_barang`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `akun_ibfk_2` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `barang`
--
ALTER TABLE `barang`
  ADD CONSTRAINT `barang_ibfk_1` FOREIGN KEY (`id_paket`) REFERENCES `paket` (`id_paket`);

--
-- Constraints for table `transaksi_beli`
--
ALTER TABLE `transaksi_beli`
  ADD CONSTRAINT `transaksi_beli_ibfk_1` FOREIGN KEY (`id_supplier`) REFERENCES `supplier` (`id_supplier`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `transaksi_beli_ibfk_2` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id_barang`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `transaksi_jual`
--
ALTER TABLE `transaksi_jual`
  ADD CONSTRAINT `transaksi_jual_ibfk_1` FOREIGN KEY (`id_paket`) REFERENCES `paket` (`id_paket`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `transaksi_jual_ibfk_2` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
