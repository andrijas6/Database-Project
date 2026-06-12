-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: project
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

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
-- Table structure for table `centar`
--

DROP TABLE IF EXISTS `centar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `centar` (
  `centar_id` int(11) NOT NULL AUTO_INCREMENT,
  `naziv` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `telefon` varchar(20) NOT NULL,
  `ulica` varchar(50) NOT NULL,
  `broj` varchar(10) NOT NULL,
  `opstina` varchar(100) NOT NULL,
  PRIMARY KEY (`centar_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `centar`
--

LOCK TABLES `centar` WRITE;
/*!40000 ALTER TABLE `centar` DISABLE KEYS */;
INSERT INTO `centar` VALUES (1,'Fokus','kontakt@fokus.rs','0601234567','Kneza Milosa','14','Savski venac'),(2,'PsihoEdu','info@psihoedu.rs','0612244556','Bulevar Oslobođenja','123','Vračar'),(3,'Psihoterapija Plus','kontakt@plus.rs','0611121666','Nemanjina','45','Zvezdara'),(4,'Centar Balans','balans@centar.rs','0622222122','Kralja Petra','22','Stari Grad'),(5,'Nova Nada','info@novanada.rs','0633322156','Palmotićeva','77','Palilula'),(6,'Razvojni Centar','rc@razvoj.rs','0654988667','M. Milankovića','10','Novi Beograd'),(7,'Sigurnost','sigurno@centar.rs','0614566778','Takovska','88','Dorćol'),(8,'Rast','rast@centar.rs','0676677889','Resavska','11','Vračar'),(9,'Napredak','napredak@edu.rs','0687788990','Gospodar Jovanova','6','Zemun'),(10,'MindCentar','mind@mind.rs','0698899001','Učiteljska','3','Čukarica');
/*!40000 ALTER TABLE `centar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fakultet`
--

DROP TABLE IF EXISTS `fakultet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fakultet` (
  `fakultet_id` int(11) NOT NULL AUTO_INCREMENT,
  `naziv` varchar(100) NOT NULL,
  `univerzitet_id` int(11) NOT NULL,
  `oblast_usmerenja_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`fakultet_id`),
  KEY `fk_fakultet_oblast` (`oblast_usmerenja_id`),
  KEY `fk_fakultet_univerzitet` (`univerzitet_id`),
  CONSTRAINT `fk_fakultet_oblast` FOREIGN KEY (`oblast_usmerenja_id`) REFERENCES `oblast_usmerenja` (`oblast_usmerenja_id`),
  CONSTRAINT `fk_fakultet_univerzitet` FOREIGN KEY (`univerzitet_id`) REFERENCES `univerzitet` (`univerzitet_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fakultet`
--

LOCK TABLES `fakultet` WRITE;
/*!40000 ALTER TABLE `fakultet` DISABLE KEYS */;
INSERT INTO `fakultet` VALUES (1,'Filozofski fakultet',1,1),(2,'Fakultet političkih nauka',2,2),(3,'Fakultet za medije',3,10),(4,'Pedagoški fakultet',4,6),(5,'Filološki fakultet',5,7),(6,'Fakultet društvenih nauka',6,2),(7,'Fakultet umetnosti',3,4),(8,'Fakultet komunikacija',7,8),(9,'Psihološki institut',1,1),(10,'Fakultet humanističkih nauka',9,3);
/*!40000 ALTER TABLE `fakultet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `istorija_cena`
--

DROP TABLE IF EXISTS `istorija_cena`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `istorija_cena` (
  `istorija_cena_id` int(11) NOT NULL AUTO_INCREMENT,
  `datum_promene` date DEFAULT NULL,
  `cena_po_satu` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`istorija_cena_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `istorija_cena`
--

LOCK TABLES `istorija_cena` WRITE;
/*!40000 ALTER TABLE `istorija_cena` DISABLE KEYS */;
INSERT INTO `istorija_cena` VALUES (1,'2022-01-01',2000.00),(2,'2022-06-01',2200.00),(3,'2022-12-15',2500.00),(4,'2023-03-10',2700.00),(5,'2023-06-25',3000.00),(6,'2023-09-01',3200.00),(7,'2023-11-15',3400.00),(8,'2024-02-01',3600.00),(9,'2024-05-01',3800.00),(10,'2024-10-01',4000.00);
/*!40000 ALTER TABLE `istorija_cena` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kandidat`
--

DROP TABLE IF EXISTS `kandidat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kandidat` (
  `kandidat_id` int(11) NOT NULL AUTO_INCREMENT,
  `ime` varchar(50) NOT NULL,
  `prezime` varchar(50) NOT NULL,
  `jmbg` char(13) NOT NULL,
  `datum_rodjenja` date NOT NULL,
  `prebivaliste` varchar(200) NOT NULL,
  `telefon` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `fakultet_id` int(11) NOT NULL,
  `stepen_id` int(11) NOT NULL,
  `centar_id` int(11) NOT NULL,
  `supervizor_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`kandidat_id`),
  KEY `fk_kandidat_fakultet` (`fakultet_id`),
  KEY `fk_kandidat_stepen` (`stepen_id`),
  KEY `fk_kandidat_centar` (`centar_id`),
  KEY `fk_kandidat_supervizor` (`supervizor_id`),
  CONSTRAINT `fk_kandidat_centar` FOREIGN KEY (`centar_id`) REFERENCES `centar` (`centar_id`),
  CONSTRAINT `fk_kandidat_fakultet` FOREIGN KEY (`fakultet_id`) REFERENCES `fakultet` (`fakultet_id`),
  CONSTRAINT `fk_kandidat_stepen` FOREIGN KEY (`stepen_id`) REFERENCES `stepen_studija` (`stepen_id`),
  CONSTRAINT `fk_kandidat_supervizor` FOREIGN KEY (`supervizor_id`) REFERENCES `psihoterapeut` (`psihoterapeut_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kandidat`
--

LOCK TABLES `kandidat` WRITE;
/*!40000 ALTER TABLE `kandidat` DISABLE KEYS */;
INSERT INTO `kandidat` VALUES (1,'Ana','Lukić','1206990715055','1990-06-12','Niš','0601122334','ana.lukic@gmail.com',1,1,1,1),(2,'Ivan','Petrović','0101998710023','1998-01-01','Novi Sad','0643344556','ivan.p@gmail.com',2,2,2,2),(3,'Sanja','Jovanović','2206997715031','1997-06-22','Beograd','0617788990','sanja.j@gmail.com',3,1,3,3),(4,'Nikola','Marković','0505996710022','1996-05-05','Mladenovac','0629988776','nikola@psih.rs',4,2,4,4),(5,'Jelena','Stojanović','1812995715011','1995-12-18','Kragujevac','0635544332','jelena@gmail.com',5,3,5,5),(6,'Stefan','Vasić','0406996710099','1996-06-04','Pančevo','0656677889','stefan@gmail.rs',6,1,6,6),(7,'Sara','Đorđević','0707997715033','1997-07-07','Valjevo','0671234567','sara@gmail.com',7,1,7,7),(8,'Luka','Milošević','2306995710044','1995-06-23','Subotica','0689876543','luka@mail.com',8,2,8,8),(9,'Marija','Ilić','1212997715015','1997-12-12','Novi Beograd','0694567890','marija@gmail.com',9,1,9,9),(10,'Marko','Živković','0202998710077','1998-02-02','Čačak','0609988776','marko.z@gmail.com',10,3,10,10);
/*!40000 ALTER TABLE `kandidat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `klijent`
--

DROP TABLE IF EXISTS `klijent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `klijent` (
  `klijent_id` int(11) NOT NULL AUTO_INCREMENT,
  `ime` varchar(30) NOT NULL,
  `prezime` varchar(30) NOT NULL,
  `datum_rodjenja` date DEFAULT NULL,
  `pol` enum('m','z') DEFAULT NULL,
  `email` varchar(30) NOT NULL,
  `telefon` varchar(20) NOT NULL,
  `imao_psihoterapiju` tinyint(1) DEFAULT NULL,
  `opis_problema` text DEFAULT NULL,
  PRIMARY KEY (`klijent_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `klijent`
--

LOCK TABLES `klijent` WRITE;
/*!40000 ALTER TABLE `klijent` DISABLE KEYS */;
INSERT INTO `klijent` VALUES (1,'Marko','Jovanović','1990-04-15','m','marko.jovanovic@srb.rs','+381641112223',1,'Anksioznost i poteškoće u donošenju odluka.'),(2,'Nemanja','Petrović','1985-09-30','m','nemanja.p@srb.rs','+381638889999',0,'Problemi sa samopouzdanjem.'),(3,'Luka','Milić','1992-07-20','m','luka.milic@srb.rs','+381601234567',1,'Stres zbog posla i poremećaj spavanja.'),(4,'Stefan','Nikolić','1995-01-10','m','stefan.nikolic@srb.rs','+381637654321',0,'Teškoće u komunikaciji sa partnerkom.'),(5,'Aleksandar','Vasić','1988-12-05','m','aleks.vasic@srb.rs','+381648888888',1,'Depresivno raspoloženje i gubitak motivacije.'),(6,'Ana','Stanković','1991-06-18','z','ana.stankovic@srb.rs','+381642223334',1,'Panični napadi i socijalna anksioznost.'),(7,'Milica','Ilić','1987-03-25','z','milica.ilic@srb.rs','+381606066066',0,'Nesigurnost u karijeri i sumnja u sebe.'),(8,'Jelena','Kovačević','1993-08-12','z','jelena.k@srb.rs','+381651234321',1,'Poteškoće u međuljudskim odnosima.'),(9,'Teodora','Đorđević','1996-11-22','z','teodora.d@srb.rs','+381649998887',0,'Perfekcionizam i preopterećenost.'),(10,'Ivana','Ristić','1989-05-03','z','ivana.ristic@srb.rs','+381638001122',1,'Postporođajna depresija i osećaj izolovanosti.');
/*!40000 ALTER TABLE `klijent` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kurs_valute`
--

DROP TABLE IF EXISTS `kurs_valute`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kurs_valute` (
  `kurs_id` int(11) NOT NULL AUTO_INCREMENT,
  `valuta_id` int(11) NOT NULL,
  `datum` date DEFAULT NULL,
  `kurs_prema_dinaru` decimal(12,4) DEFAULT NULL,
  PRIMARY KEY (`kurs_id`),
  KEY `fk_kurs_valuta` (`valuta_id`),
  CONSTRAINT `fk_kurs_valuta` FOREIGN KEY (`valuta_id`) REFERENCES `valuta` (`valuta_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kurs_valute`
--

LOCK TABLES `kurs_valute` WRITE;
/*!40000 ALTER TABLE `kurs_valute` DISABLE KEYS */;
INSERT INTO `kurs_valute` VALUES (1,1,'2024-01-01',117.5000),(2,4,'2025-01-01',122.1000),(3,5,'2025-01-01',134.7000),(4,6,'2025-01-01',10.5000),(5,7,'2025-01-01',11.2000),(6,8,'2025-01-01',84.3000),(7,10,'2025-01-01',0.8500),(8,2,'2024-02-01',117.8000),(9,3,'2025-01-01',110.3000),(10,9,'2025-01-01',76.8000);
/*!40000 ALTER TABLE `kurs_valute` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `objava_podataka`
--

DROP TABLE IF EXISTS `objava_podataka`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `objava_podataka` (
  `id_objava` int(11) NOT NULL AUTO_INCREMENT,
  `seansa_id` int(11) NOT NULL,
  `datum` datetime NOT NULL,
  `razlog` varchar(255) DEFAULT NULL,
  `primaoc` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_objava`),
  KEY `fk_objava_podataka_seansa` (`seansa_id`),
  CONSTRAINT `fk_objava_podataka_seansa` FOREIGN KEY (`seansa_id`) REFERENCES `seansa` (`seansa_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `objava_podataka`
--

LOCK TABLES `objava_podataka` WRITE;
/*!40000 ALTER TABLE `objava_podataka` DISABLE KEYS */;
INSERT INTO `objava_podataka` VALUES (1,1,'2025-05-01 00:00:00','Klijent priznao krivično delo tokom seanse','POLICIJA'),(2,2,'2025-05-02 00:00:00','Seansa relevantna za tekući sudski postupak','SUD'),(3,3,'2025-05-03 00:00:00','Psihoterapeut je bio pod supervizijom','SUPERVIZOR'),(4,4,'2025-05-04 00:00:00','Podaci dostavljeni sudu po nalogu','SUD'),(5,5,'2025-05-05 00:00:00','Klijent je dao izričit pristanak za objavljivanje','POLICIJA'),(6,6,'2025-05-06 00:00:00','Supervizor zahteva uvid u beleške radi ocene','SUPERVIZOR'),(7,7,'2025-05-07 00:00:00','Nalog suda за доставу извештаја са сеансе','SUD'),(8,8,'2025-05-08 00:00:00','Klijent сам затражио копију бележака','KLIJENT'),(9,9,'2025-05-09 00:00:00','Прилози достављени полицији ради истраге','POLICIJA'),(10,10,'2025-05-10 00:00:00','Supervizор жели додатни увид у рад кандидата','SUPERVIZOR'),(11,6,'2025-05-23 00:00:00','zlocin','policija'),(12,5,'2025-05-29 00:00:00','nema','raf');
/*!40000 ALTER TABLE `objava_podataka` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oblast_psihoterapije`
--

DROP TABLE IF EXISTS `oblast_psihoterapije`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `oblast_psihoterapije` (
  `oblast_id` int(11) NOT NULL AUTO_INCREMENT,
  `naziv` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`oblast_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oblast_psihoterapije`
--

LOCK TABLES `oblast_psihoterapije` WRITE;
/*!40000 ALTER TABLE `oblast_psihoterapije` DISABLE KEYS */;
INSERT INTO `oblast_psihoterapije` VALUES (1,'Kognitivno-bihevioralna terapija'),(2,'Terapija prihvatanja i posvećenosti'),(3,'Humanistička terapija'),(4,'Geštalt terapija'),(5,'Porodična terapija'),(6,'Sistemska terapija'),(7,'Psihodinamska terapija'),(8,'Mindfulness terapija'),(9,'Eksperimentalna terapija'),(10,'Somatska terapija');
/*!40000 ALTER TABLE `oblast_psihoterapije` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oblast_usmerenja`
--

DROP TABLE IF EXISTS `oblast_usmerenja`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `oblast_usmerenja` (
  `oblast_usmerenja_id` int(11) NOT NULL AUTO_INCREMENT,
  `naziv` varchar(100) NOT NULL,
  `univerzitet_id` int(11) NOT NULL,
  PRIMARY KEY (`oblast_usmerenja_id`),
  KEY `fk_oblast_univerzitet` (`univerzitet_id`),
  CONSTRAINT `fk_oblast_univerzitet` FOREIGN KEY (`univerzitet_id`) REFERENCES `univerzitet` (`univerzitet_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oblast_usmerenja`
--

LOCK TABLES `oblast_usmerenja` WRITE;
/*!40000 ALTER TABLE `oblast_usmerenja` DISABLE KEYS */;
INSERT INTO `oblast_usmerenja` VALUES (1,'Psihologija',1),(2,'Sociologija',8),(3,'Filozofija',4),(4,'Istorija',7),(5,'Antropologija',5),(6,'Pedagogija',10),(7,'Lingvistika',9),(8,'Komunikologija',6),(9,'Književnost',2),(10,'Kultura i mediji',3);
/*!40000 ALTER TABLE `oblast_usmerenja` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `placanje`
--

DROP TABLE IF EXISTS `placanje`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `placanje` (
  `placanje_id` int(11) NOT NULL AUTO_INCREMENT,
  `klijent_id` int(11) NOT NULL,
  `seansa_id` int(11) DEFAULT NULL,
  `svrha` varchar(50) NOT NULL,
  `rata` int(11) DEFAULT NULL,
  `valuta_id` int(11) NOT NULL,
  `nacin_placanja` enum('gotovina','kartica') DEFAULT NULL,
  `iznos` decimal(12,2) DEFAULT NULL,
  `datum` date DEFAULT NULL,
  PRIMARY KEY (`placanje_id`),
  KEY `fk_placanje_klijent` (`klijent_id`),
  KEY `fk_placanje_seansa` (`seansa_id`),
  KEY `fk_placanje_valuta` (`valuta_id`),
  CONSTRAINT `fk_placanje_klijent` FOREIGN KEY (`klijent_id`) REFERENCES `klijent` (`klijent_id`),
  CONSTRAINT `fk_placanje_seansa` FOREIGN KEY (`seansa_id`) REFERENCES `seansa` (`seansa_id`),
  CONSTRAINT `fk_placanje_valuta` FOREIGN KEY (`valuta_id`) REFERENCES `valuta` (`valuta_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `placanje`
--

LOCK TABLES `placanje` WRITE;
/*!40000 ALTER TABLE `placanje` DISABLE KEYS */;
INSERT INTO `placanje` VALUES (1,2,2,'Plaćanje za seansu 2',1,2,'gotovina',13.00,'2024-04-02'),(2,3,3,'Plaćanje za seansu 3',1,3,'kartica',18.00,'2024-04-03'),(3,1,4,'Plaćanje za seansu 4',1,1,'kartica',500.00,'2024-04-04'),(4,3,6,'Plaćanje za seansu 6',1,3,'kartica',18.00,'2024-04-06'),(5,4,7,'Plaćanje za seansu 7',1,4,'gotovina',20.00,'2024-04-07'),(6,5,8,'Plaćanje za seansu 8',1,5,'kartica',25.00,'2024-04-08'),(7,6,9,'Plaćanje za seansu 9',1,1,'gotovina',1500.00,'2024-04-09'),(8,2,5,'Plaćanje za seansu 5',1,2,'gotovina',15.00,'2024-04-05'),(9,1,1,'Plaćanje za seansu 1',1,1,'kartica',1500.00,'2024-04-01'),(10,1,4,'Plaćanje za seansu 4',2,1,'kartica',1000.00,'2024-04-04');
/*!40000 ALTER TABLE `placanje` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `psihoterapeut`
--

DROP TABLE IF EXISTS `psihoterapeut`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `psihoterapeut` (
  `psihoterapeut_id` int(11) NOT NULL AUTO_INCREMENT,
  `ime` varchar(50) NOT NULL,
  `prezime` varchar(50) NOT NULL,
  `jmbg` char(13) NOT NULL,
  `datum_rodjenja` date DEFAULT NULL,
  `prebivaliste` varchar(100) NOT NULL,
  `telefon` varchar(20) NOT NULL,
  `email` varchar(30) NOT NULL,
  `oblast_id` int(11) NOT NULL,
  `datum_sertifikacije` date DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`psihoterapeut_id`),
  KEY `fk_psihoterapeut_oblast` (`oblast_id`),
  CONSTRAINT `fk_psihoterapeut_oblast` FOREIGN KEY (`oblast_id`) REFERENCES `oblast_psihoterapije` (`oblast_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `psihoterapeut`
--

LOCK TABLES `psihoterapeut` WRITE;
/*!40000 ALTER TABLE `psihoterapeut` DISABLE KEYS */;
INSERT INTO `psihoterapeut` VALUES (1,'Ivana','Milić','0101990715001','1990-01-01','Beograd','06000021001','ivana@terapija.rs',1,'2020-01-15','sifra_ivana'),(2,'Dejan','Nikolić','0202990710002','1990-02-02','Novi Sad','0600170002','dejan@terapija.rs',2,'2020-02-20','sifra_dejan'),(3,'Tanja','Pavlović','0303990715003','1990-03-03','Niš','0600009003','tanja@terapija.rs',3,'2020-03-25','sifra_tanja'),(4,'Marko','Ristić','0404990710004','1990-04-04','Zrenjanin','0600630004','marko@terapija.rs',4,'2020-04-10','sifra_marko'),(5,'Sandra','Simić','0505990715005','1990-05-05','Kragujevac','0601800005','sandra@terapija.rs',5,'2020-05-30','sifra_sandra'),(6,'Petar','Lazić','0606990710006','1990-06-06','Pančevo','0600990006','petar@terapija.rs',6,'2020-06-15','sifra_petar'),(7,'Jovana','Knežević','0707990715007','1990-07-07','Valjevo','0611000007','jovana@terapija.rs',7,'2020-07-07','sifra_jovana'),(8,'Nikola','Gajić','0808990710008','1990-08-08','Subotica','0607600008','nikola@terapija.rs',8,'2020-08-08','sifra_nikola'),(9,'Maja','Todorović','0909990715009','1990-09-09','Loznica','0601100009','maja@terapija.rs',9,'2020-09-09','sifra_maja'),(10,'Vladimir','Vuković','1010990710010','1990-10-10','Čačak','0600099010','vladimir@terapija.rs',10,'2020-10-10','sifra_vlada'),(11,'Andrija','S','1111111111111','2017-05-24','Mld','0641111444','andrija@gmail.rs',2,'2022-05-20','sifra_andrija'),(13,'Sanja','J','1111111111111','2025-05-07','Bg','06411111111','sanja@terapija.rs',3,'2025-05-28','1111');
/*!40000 ALTER TABLE `psihoterapeut` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seansa`
--

DROP TABLE IF EXISTS `seansa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `seansa` (
  `seansa_id` int(11) NOT NULL AUTO_INCREMENT,
  `klijent_id` int(11) NOT NULL,
  `vodeci_korisnik` int(11) NOT NULL,
  `pod_supervizijom` tinyint(1) DEFAULT NULL,
  `datum` date DEFAULT NULL,
  `vreme` time NOT NULL,
  `trajanje_min` int(11) NOT NULL,
  `beleske` text DEFAULT NULL,
  `psihoterapeut_id` int(11) NOT NULL,
  PRIMARY KEY (`seansa_id`),
  KEY `fk_seansa_klijent` (`klijent_id`),
  KEY `fk_seansa_psihoterapeut` (`psihoterapeut_id`),
  CONSTRAINT `fk_seansa_klijent` FOREIGN KEY (`klijent_id`) REFERENCES `klijent` (`klijent_id`),
  CONSTRAINT `fk_seansa_psihoterapeut` FOREIGN KEY (`psihoterapeut_id`) REFERENCES `psihoterapeut` (`psihoterapeut_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seansa`
--

LOCK TABLES `seansa` WRITE;
/*!40000 ALTER TABLE `seansa` DISABLE KEYS */;
INSERT INTO `seansa` VALUES (1,3,1,1,'2024-04-01','10:00:00',60,'Uvodna seansa, osnovni podaci.',8),(2,10,2,1,'2024-04-02','11:00:00',60,'Razgovor o problemima u porodici.',9),(3,1,3,1,'2024-04-03','09:30:00',45,'Analiza ponašanja i emocija.',10),(4,6,1,0,'2024-04-04','10:00:00',60,'Dalja razrada uzroka stresa.',1),(5,2,2,0,'2024-04-05','11:00:00',60,'Tehnike relaksacije.',2),(6,9,3,0,'2024-04-06','09:30:00',45,'Praćenje napretka.',3),(7,4,4,1,'2024-04-07','14:00:00',60,'Prva procena stanja.',4),(8,5,5,1,'2024-04-08','15:00:00',60,'Postavljanje ciljeva terapije.',5),(9,8,6,1,'2024-04-09','13:00:00',60,'Psihodinamski pristup.',6),(10,7,7,0,'2024-04-10','12:00:00',60,'Kognitivna analiza.',7),(11,1,2,1,'2025-06-01','09:00:00',60,'Uvodna sesija, upoznavanje',2),(12,2,3,0,'2025-06-02','10:30:00',45,'Fokus na anksioznost',3),(13,1,2,1,'2025-06-03','14:00:00',60,'Vežbe disanja i relaksacije',6),(14,3,4,0,'2025-06-04','11:15:00',30,'Kratki pregled napretka',7),(15,2,3,1,'2025-06-05','16:45:00',60,'Priprema za psihološko testiranje',10);
/*!40000 ALTER TABLE `seansa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stepen_studija`
--

DROP TABLE IF EXISTS `stepen_studija`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `stepen_studija` (
  `stepen_id` int(11) NOT NULL AUTO_INCREMENT,
  `naziv` varchar(50) NOT NULL,
  PRIMARY KEY (`stepen_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stepen_studija`
--

LOCK TABLES `stepen_studija` WRITE;
/*!40000 ALTER TABLE `stepen_studija` DISABLE KEYS */;
INSERT INTO `stepen_studija` VALUES (1,'Osnovne'),(2,'Master'),(3,'Doktorske');
/*!40000 ALTER TABLE `stepen_studija` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test`
--

DROP TABLE IF EXISTS `test`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `test` (
  `test_id` int(11) NOT NULL AUTO_INCREMENT,
  `oblast` varchar(100) NOT NULL,
  `naziv` varchar(100) NOT NULL,
  `cena` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`test_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test`
--

LOCK TABLES `test` WRITE;
/*!40000 ALTER TABLE `test` DISABLE KEYS */;
INSERT INTO `test` VALUES (1,'MMPI-2','Ličnost',3500.00),(2,'BDI-II','Depresija',2500.00),(3,'BAI','Anksioznost',2000.00),(4,'SCL-90','Opšta psihopatologija',3000.00),(5,'WAIS-IV','Inteligencija',4000.00),(6,'NEO-PI-R','Ličnost',3800.00),(7,'TAT','Projektivni test',2700.00),(8,'Rorschach','Projektivni test',2900.00),(9,'DASS-21','Stres, anksioznost, depresija',2100.00),(10,'CBCL','Deca i adolescenti',2600.00);
/*!40000 ALTER TABLE `test` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `testiranje`
--

DROP TABLE IF EXISTS `testiranje`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `testiranje` (
  `testiranje_id` int(11) NOT NULL AUTO_INCREMENT,
  `seansa_id` int(11) NOT NULL,
  `test_id` int(11) NOT NULL,
  `krajnji_rezultat` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`testiranje_id`),
  KEY `fk_testiranje_seansa` (`seansa_id`),
  KEY `fk_testiranje_test` (`test_id`),
  CONSTRAINT `fk_testiranje_seansa` FOREIGN KEY (`seansa_id`) REFERENCES `seansa` (`seansa_id`),
  CONSTRAINT `fk_testiranje_test` FOREIGN KEY (`test_id`) REFERENCES `test` (`test_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `testiranje`
--

LOCK TABLES `testiranje` WRITE;
/*!40000 ALTER TABLE `testiranje` DISABLE KEYS */;
INSERT INTO `testiranje` VALUES (1,2,1,'Normalni raspon'),(2,9,4,'Visoka impulsivnost'),(3,8,5,'Umeren stres'),(4,3,6,'Neuroticizam izražen'),(5,7,2,'Blaga depresija'),(6,4,10,'Nizak prag tolerancije'),(7,5,8,'Blaga anksioznost'),(8,10,3,'Povišena anksioznost'),(9,6,9,'Introverzija prisutna'),(10,1,7,'Visoka inteligencija');
/*!40000 ALTER TABLE `testiranje` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `univerzitet`
--

DROP TABLE IF EXISTS `univerzitet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `univerzitet` (
  `univerzitet_id` int(11) NOT NULL AUTO_INCREMENT,
  `naziv` varchar(100) NOT NULL,
  `uze_usmerenje` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`univerzitet_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `univerzitet`
--

LOCK TABLES `univerzitet` WRITE;
/*!40000 ALTER TABLE `univerzitet` DISABLE KEYS */;
INSERT INTO `univerzitet` VALUES (1,'Univerzitet u Beogradu','humanisticke nauke'),(2,'Univerzitet u Novom Sadu',NULL),(3,'Univerzitet umetnosti','Primenjene umetnosti'),(4,'Univerzitet u Nišu','Univerzitet društvenih nauka'),(5,'Univerzitet u Kragujevcu',NULL),(6,'Univerzitet u Sarajevu',NULL),(7,'Univerzitet Novom Pazaru','Primenjene nauke'),(8,'Internacionalni univerzitet',NULL),(9,'Univerzitet u Ljubljani','Univerzitet humanističkih nauka'),(10,'Univerzitet u Kruševcu',NULL);
/*!40000 ALTER TABLE `univerzitet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `valuta`
--

DROP TABLE IF EXISTS `valuta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `valuta` (
  `valuta_id` int(11) NOT NULL AUTO_INCREMENT,
  `skraceni_naziv` char(3) DEFAULT NULL,
  `puni_naziv` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`valuta_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `valuta`
--

LOCK TABLES `valuta` WRITE;
/*!40000 ALTER TABLE `valuta` DISABLE KEYS */;
INSERT INTO `valuta` VALUES (1,'RSD','Srpski dinar'),(2,'EUR','Evro'),(3,'USD','Američki dolar'),(4,'CHF','Švajcarski franak'),(5,'GBP','Britanska funta'),(6,'NOK','Norveška kruna'),(7,'SEK','Švedska kruna'),(8,'CAD','Kanadski dolar'),(9,'AUD','Australijski dolar'),(10,'JPY','Japanski jen');
/*!40000 ALTER TABLE `valuta` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-12 14:08:03
