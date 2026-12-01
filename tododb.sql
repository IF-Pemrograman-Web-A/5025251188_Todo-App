-- MariaDB dump 10.19  Distrib 10.4.28-MariaDB, for osx10.10 (x86_64)
--
-- Host: localhost    Database: tododb
-- ------------------------------------------------------
-- Server version	10.4.28-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `apikey`
--

DROP TABLE IF EXISTS `apikey`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `apikey` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nama` varchar(64) NOT NULL,
  `kunci` varchar(64) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `apikey`
--

LOCK TABLES `apikey` WRITE;
/*!40000 ALTER TABLE `apikey` DISABLE KEYS */;
INSERT INTO `apikey` VALUES (1,'MYTODO Web','mytodo-5025251188');
/*!40000 ALTER TABLE `apikey` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tugas`
--

DROP TABLE IF EXISTS `tugas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tugas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `judul` varchar(128) NOT NULL,
  `kategori` varchar(16) NOT NULL,
  `tanggal` varchar(16) NOT NULL,
  `jam` varchar(16) NOT NULL,
  `prioritas` varchar(16) NOT NULL,
  `ket` varchar(255) NOT NULL,
  `foto` longtext NOT NULL,
  `selesai` int(11) NOT NULL,
  `jenis` varchar(16) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tugas`
--

LOCK TABLES `tugas` WRITE;
/*!40000 ALTER TABLE `tugas` DISABLE KEYS */;
INSERT INTO `tugas` VALUES (1,'Jogging 5 km','Pribadi','2026-10-20','05:30','Sedang','Jaga pace tetap stabil','',0,'personal'),(2,'Upload SKEM','Kampus','2026-10-21','19:00','Tinggi','Unggah bukti kegiatan ke myITS sebelum ditutup','',0,'personal'),(3,'Baca modul praktikum Jarkom','Kampus','2026-10-22','20:00','Tinggi','Modulnya dibaca2 dong Mas','',0,'personal'),(4,'Belajar HTML','Kampus','2026-10-23','16:00','Sedang','Belajar dari W3Schools','',0,'personal'),(5,'Belajar 1 jam tanpa distraksi','Pribadi','2026-10-18','21:00','Rendah','HP disilent jangan buka apa-apa sampai satu jam kelar','',1,'personal'),(6,'Rapat rutin divisi','Kampus','2026-10-20','16:00','Tinggi','Bahas progres tiap anggota, jangan telat','',0,'shared'),(7,'Siapkan materi sharing session','Kampus','2026-10-24','13:00','Sedang','Slide dibagi ke semua anggota H-1','',0,'shared'),(8,'Rekap stok barang Centa Ultra','Bisnis','2026-10-25','10:00','Tinggi','Cek sisa stok sebelum restock','',0,'shared'),(9,'Bikin notulen rapat minggu lalu','Kampus','2026-10-17','20:00','Rendah','Sudah diunggah ke drive bersama','',1,'shared');
/*!40000 ALTER TABLE `tugas` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01  8:10:32
