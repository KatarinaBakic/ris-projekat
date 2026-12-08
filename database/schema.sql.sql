CREATE DATABASE  IF NOT EXISTS `risprojekat_new` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `risprojekat_new`;
-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: risprojekat_new
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `imageUrl` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Letovanje','Leto je ...','/risTourist/uploadImages/zanzibar.jfif'),(2,'Zimovanje','Zimi je lepo!','/risTourist/uploadImages/bugarska-zima.jpg'),(3,'Planinarenje','Zimi je lepo! :)','/risTourist/uploadImages/planinarenje.jpeg'),(4,'Kampovanje','Zimovanje je jedinstvena prilika da otputujete u planinske krajeve i ski centre, gde ćete najhladnije godišnje doba iskoristiti na najaktivniji način.','/risTourist/uploadImages/kampovanje.jpg'),(25,'Evropski gradovi','Evropski gradovi putovanja 2025\r\nKao i svake godine do sada, i ove godine smo za vas spremili najbolje ponude za putovanje u evropske gradove 2025! Uz odlične ponude aranžmana koji svojim putnicima svake godine pripremi , sledi i nezaboravan provod i uživanje na sjajnim destinacijama.\r\n\r\nNa svakoj destinaciji imaćete mogućnost obilaska znamenitosti, a ukoliko Vaša destinacija bude planina, tu je naravno mogućunost skijanja, snowbordinga kao i ostalih zimskih čarolija koje vas očekuju na najlepšim planinama Srbije i regiona.','/risTourist/uploadImages/evropskiGradovi.jfif'),(28,'Daleke destinacije','Daleke destinacije','/risTourist/uploadImages/daleke-destinacije.jpg'),(29,'test','test test test','/risTourist/uploadImages/jahorina.jfif'),(30,'Test kategorija','Test kategorija','/risTourist/uploadImages/bansko.jpg'),(31,'test123','test123','/risTourist/uploadImages/image.jpg');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `favorites`
--

DROP TABLE IF EXISTS `favorites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `favorites` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `userId` bigint(20) NOT NULL,
  `tourPackageId` bigint(20) NOT NULL,
  `addedAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `isDeleted` int(2) DEFAULT -1,
  PRIMARY KEY (`id`),
  KEY `fk_user_favorite` (`userId`),
  KEY `fk_tour_package_favorite` (`tourPackageId`),
  CONSTRAINT `fk_tour_package_favorite` FOREIGN KEY (`tourPackageId`) REFERENCES `tourpackages` (`id`),
  CONSTRAINT `fk_user_favorite` FOREIGN KEY (`userId`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favorites`
--

LOCK TABLES `favorites` WRITE;
/*!40000 ALTER TABLE `favorites` DISABLE KEYS */;
INSERT INTO `favorites` VALUES (11,4,21,'2025-01-24 23:23:12',1),(12,4,25,'2025-10-09 01:27:34',1),(13,4,26,'2025-10-09 01:10:09',1),(14,1,21,'2025-10-08 00:16:41',1),(15,1,2,'2025-10-16 15:36:02',1),(16,1,22,'2025-01-22 02:26:37',-1),(17,1,26,'2025-01-22 02:26:42',1),(18,1,25,'2025-10-17 01:31:49',1),(19,4,36,'2025-09-28 00:04:38',-1),(20,4,38,'2025-09-28 00:27:45',-1),(21,1,1,'2025-09-30 00:18:34',1),(22,1,29,'2025-09-30 00:38:17',1),(23,4,1,'2025-10-08 15:41:46',1),(24,4,2,'2025-10-06 13:44:53',1),(25,1,30,'2025-10-09 01:09:53',1),(26,4,35,'2025-10-09 01:58:48',-1),(27,4,32,'2025-10-09 00:57:12',1),(28,4,28,'2025-10-09 01:39:41',1),(29,1,27,'2025-10-09 01:16:18',-1),(30,4,39,'2025-10-09 02:15:04',-1),(31,4,41,'2025-10-09 01:49:45',-1),(32,4,43,'2025-10-09 02:31:49',1),(33,1,42,'2025-10-17 00:49:08',1),(34,4,42,'2025-10-16 17:44:44',1),(35,1,45,'2025-10-17 01:31:54',1),(36,4,49,'2025-10-17 01:43:11',1),(37,4,51,'2025-10-17 01:43:19',1),(38,1,43,'2025-10-17 10:08:51',1),(39,1,38,'2026-04-11 00:57:00',-1);
/*!40000 ALTER TABLE `favorites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `friends`
--

DROP TABLE IF EXISTS `friends`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `friends` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `userId` bigint(20) NOT NULL,
  `friendId` bigint(20) NOT NULL,
  `status` varchar(20) DEFAULT 'pending',
  `isDeleted` int(2) DEFAULT -1,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_user_friend` (`userId`),
  KEY `fk_friend` (`friendId`),
  CONSTRAINT `fk_friend` FOREIGN KEY (`friendId`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_user_friend` FOREIGN KEY (`userId`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `friends`
--

LOCK TABLES `friends` WRITE;
/*!40000 ALTER TABLE `friends` DISABLE KEYS */;
INSERT INTO `friends` VALUES (2,2,1,'pending',0,'2026-03-18 13:35:33'),(3,1,3,'pending',0,'2025-10-16 23:32:34'),(4,1,2,'removed',1,'2026-03-18 13:33:14'),(5,2,3,'pending',0,'2024-11-01 11:35:26'),(6,3,1,'pending',1,'2024-11-01 14:38:04'),(7,4,1,'accept',0,'2025-10-16 14:08:19'),(8,4,2,'pending',1,'2025-10-16 14:09:35'),(9,1,5,'accept',0,'2025-10-07 22:19:19'),(10,4,5,'pending',0,'2025-10-16 14:09:39'),(11,1,9,'pending',0,'2026-03-15 22:23:10'),(12,1,7,'pending',0,'2026-04-02 18:00:27'),(13,4,3,'removed',1,'2026-04-07 15:21:27'),(14,4,7,'removed',1,'2026-04-13 00:33:09');
/*!40000 ALTER TABLE `friends` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `messages` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `senderId` bigint(20) NOT NULL,
  `receiverId` bigint(20) NOT NULL,
  `content` text NOT NULL,
  `title` varchar(45) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `isDeleted` int(2) DEFAULT -1,
  PRIMARY KEY (`id`),
  KEY `fk_sender` (`senderId`),
  KEY `fk_receiver` (`receiverId`),
  CONSTRAINT `fk_receiver` FOREIGN KEY (`receiverId`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_sender` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
INSERT INTO `messages` VALUES (1,2,1,'Cao katarina.','poz cao','2024-10-30 21:50:40',-1),(2,1,2,'Cao test test, ja sam Katarina.','cao poz','2024-10-30 22:33:51',0),(3,1,2,'hehehehhehe','hehe','2024-10-30 22:33:58',0),(4,1,2,'<!DOCTYPE html>\r\n<html>\r\n<head>\r\n<title>Font Awesome Icons</title>\r\n<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\r\n<link rel=\"stylesheet\" href=\"https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css\">\r\n</head>\r\n<body>\r\n\r\n<h1>fa fa-heart</h1>\r\n\r\n<i class=\"fa fa-heart\"></i>\r\n<i class=\"fa fa-heart\" style=\"font-size:24px\"></i>\r\n<i class=\"fa fa-heart\" style=\"font-size:36px;\"></i>\r\n<i class=\"fa fa-heart\" style=\"font-size:48px;color:red\"></i>\r\n<br>\r\n\r\n<p>Used on a button:</p>\r\n<button style=\"font-size:24px\">Button <i class=\"fa fa-heart\"></i></button>\r\n\r\n<p>Unicode:</p>\r\n<i style=\"font-size:24px\" class=\"fa\">&#xf004;</i>\r\n\r\n</body>\r\n</html> \r\n','Html kod','2025-01-08 00:59:20',0),(5,4,1,'Kreirati funkcionalnost koja ´ce za uneti datum i naziv scene generisati izveˇ staj sa svim izvodenjima nakon unetog datuma na unetoj sceni 2 Validirati uneti datum i naziv scene, pri ˇ cemu datum treba da bude formatu yyyy-MM-dd, u suprotnom vratiti adekvatnu poruku 3 Uizveˇ staju u tabeli ispisati datum izvodenja, kao naziv i trajanje predstave. Iznad tabele ispisati naziv scene za koju se prikazuju izvodenja,kao i datum posle kog su izvodenja 4 Grupisati prikazana izvodenja po reˇ ziseru predstave 5 Na kraju stranice ispisati ukupan broj prikazanih predstava i numerisati stranice izveˇ staja','Kreiranje funkcionalnosti','2025-01-12 23:00:46',0),(6,4,2,'Na poˇcetnoj stranici dodati link Pretraga karata. Klikom na link, otvara se nova JSP stranica na kojoj se dva polja za unos imena i prezimena posetioca i dugme Pretraˇ zi 2 Klikom na dugme, provera se da li su uneta oba polja i da li postoji posetilac sa unetim imenom i prezimenoms 3 Ako posetilac postoji, na istoj stranici se prikazuju njegove karte koje je kupio, u suprotnom se ispisuje adekvatna poruka (ispis svih greˇ saka). U tabeli prikazati datum rezervacije i pla´canja, datum izvodenja, naziv scene i naziv predstave 4 Ispod tabele prikazati formu za rezervaciju karte: dva polja za unos datuma, polje za unos cene, padaju´ci meni sa slobodnim mestima i dostupnim izvodenjima i dugme Rezerviˇ si 5 Popunjena forma se validira, ukoliko su svi uslovi ispunjeni, karta se ˇ cuva u bazi. U svakom sluˇcaju, ispisati adekvatnu poruku ispod forme','Pozdrav pocetna strana','2025-01-12 23:01:08',0),(7,1,4,'Cao admine, kako si?','Pozdrav','2025-01-22 01:29:54',0),(8,1,4,'Odgovor za poruku','Odgovor','2025-01-22 03:01:23',0),(9,1,2,'cao','CAo','2025-01-22 03:13:45',-1),(10,1,4,'Kreirati funkcionalnost koja ´ce za uneti datum i naziv scene generisati izveˇ staj sa svim izvodenjima nakon unetog datuma na unetoj sceni 2 Validirati uneti datum i naziv scene, pri ˇ cemu datum treba da bude formatu yyyy-MM-dd, u suprotnom vratiti adekvatnu poruku 3 Uizveˇ staju u tabeli ispisati datum izvodenja, kao naziv i trajanje predstave. Iznad tabele ispisati naziv scene za koju se prikazuju izvodenja,kao i datum posle kog su izvodenja 4 Grupisati prikazana izvodenja po reˇ ziseru predstave 5 Na kraju stranice ispisati ukupan broj prikazanih predstava i numerisati stranice izveˇ staja','Kreiranje funkcionalnosti','2025-01-22 03:34:14',0),(11,4,1,'3. DAN / ZAMAK BRAN (fakultativno) – BRAŠOV\r\nDoručak. Slobodno vreme ili odlazak na fakultativni izlet i posetu zamku Bran. Dolazak do zamka Bran u Transilvaniji koji su podigli vitezovi Tevtonskog reda u XIII veku. U ovom zamku bio je zatvoren kontroverzni vlaški vladar Vlad Cepeš, poznatiji kao Drakula. Tokom prve polovine XX veka zamak Bran bio je, inače, rezidencija Ferdinanda i Marije, drugog rumunskog kraljevskog para (roditelja Marije, kraljice Jugoslavije). Fakultativna poseta zamku. Posle podne odlazak u Brašov, centar jugoistočne Transilvanije i jedan od najlepših gradova Rumunije. Panoramsko razgledanje grada: Crna crkva iz XV veka (najveća gotička crkva između Beča i Carigrada), Kapija Ekaterina (1559. god), kuća Hiršer (1545. god), stara gradska većnica (1420. god), sagrađene u renesansnom stilu (od kojih je ova poslednja zadržala elemente gotike)… Slobodno vreme. Povratak u hotel. Noćenje.\r\n\r\n4. DAN / MANASTIR SINAJA / DVORAC PELEŠ (fakultativno) – SIBINJ\r\nDoručak. Odjava iz hotela i pakovanje stvari do 9h. Slobodno vreme ili fakultativna poseta manastiru Sinaja (XVII vek) i dvorcu Peleš, letnjoj rezidenciji prvog rumunskog kraljevskog para Karola I Hoencolerna i Elizabete. Polazak za Sibinj, grad u južnoj Transilvaniji, koji je 2007. godine, nakon ulaska Rumunije u Evropsku uniju, nosio titulu kulturne prestonice Evrope. Razgledanje starog gradskog jezgra Sibiua, koji nosi tradicionalni epitet „muzej na otvorenom“: Veliki trg na kojm se, između ostalog, nalaze Palata Brukental (1785. god; austrijski barok) i rimokatolička, jezuitska crkva (barok; 1733. god.); Mali trg sa Savetnom kulom (XIII vek); Trg Huet sa evangelističkom katedralnom crkvom iz XIV veka (gotička bazilika); Ulica Mitropolije u kojoj se nalazi saborna crkva Erdeljske mitropolije (1906. god)… Polazak za Srbiju. Vožnja sa usputnim zadržavanjima radi odmora.\r\n\r\n5. DAN / NOVI SAD, BEOGRAD\r\nDolazak u Beograd na mesto polaska u ranim jutarnjim časovima – zavisno od uslova na putu i zadržavanja na graničnim prelazima. Kraj programa.\', price=179.0}\r\nUSER ID: 4\r\n','Test naslov poruke','2025-01-23 01:50:14',0),(12,1,4,'test naslov poruke testiranje','Test naslov poruke','2025-09-29 21:28:41',0),(13,1,4,'hghjghghgjh','Kreiranje ','2025-09-29 21:29:04',0),(14,1,3,'Bootstrap Icons\r\nFree, high quality, open source icon library with over 2,000 icons. Include them anyway you like—SVGs, SVG sprite, or web fonts. Use them with or without Bootstrap in any project.','nova poruka ','2025-09-29 21:30:07',0),(15,1,5,'123456','cao ','2025-10-07 22:20:13',0),(16,5,1,'cao','cao ','2025-10-07 22:20:32',0),(17,4,1,'kreiranje odgovor','Kreiranje ','2025-10-16 21:56:07',-1),(18,1,5,'Cao Nemanja, saljemo ti pozdrave sa Malte.','Pozdrav','2025-10-16 23:02:06',0),(19,1,5,'Koja su nam dokumenta potrebna za granicu?','Dokumenta','2025-10-17 08:10:15',0),(20,1,5,'1111','cao ','2025-10-17 08:10:30',0);
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `packagereviews`
--

DROP TABLE IF EXISTS `packagereviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `packagereviews` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `userId` bigint(20) NOT NULL,
  `tourPackageId` bigint(20) NOT NULL,
  `rating` int(11) NOT NULL CHECK (`rating` between 1 and 5),
  `review` text DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `isDeleted` int(2) DEFAULT -1,
  PRIMARY KEY (`id`),
  KEY `fk_user_review` (`userId`),
  KEY `fk_tour_package_review` (`tourPackageId`),
  CONSTRAINT `fk_tour_package_review` FOREIGN KEY (`tourPackageId`) REFERENCES `tourpackages` (`id`),
  CONSTRAINT `fk_user_review` FOREIGN KEY (`userId`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `packagereviews`
--

LOCK TABLES `packagereviews` WRITE;
/*!40000 ALTER TABLE `packagereviews` DISABLE KEYS */;
INSERT INTO `packagereviews` VALUES (1,1,21,3,'haha','2025-01-18 17:21:29',0),(2,1,21,4,'test','2025-01-22 00:38:31',0),(3,1,21,4,'test','2025-01-22 00:38:37',0),(4,1,21,5,'lala','2025-01-22 00:39:02',0),(5,1,21,5,'lala','2025-01-22 00:39:05',0),(6,1,21,5,'lala','2025-01-22 00:39:18',0),(7,1,21,1,NULL,'2025-01-22 00:45:19',0),(8,1,21,3,'4444','2025-01-22 00:49:08',0),(9,1,21,3,'4444','2025-01-22 00:49:11',0),(10,1,21,3,'4444','2025-01-22 00:49:59',0),(11,1,21,5,'11111111111111111111','2025-01-22 00:51:16',0),(12,1,21,5,'11111111111111111111','2025-01-22 00:51:23',0),(13,1,21,2,'tttttttttttttttttttttttttttttttttttttttttttttttt','2025-01-22 00:59:09',0),(14,1,21,2,'tttttttttttttttttttttttttttttttttttttttttttttttt','2025-01-22 00:59:09',0),(15,1,21,2,'tttttttttttttttttttttttttttttttttttttttttttttttt','2025-01-22 00:59:13',0),(16,1,21,5,'555555555555555','2025-01-22 01:00:48',0),(17,1,21,2,'55555555555555577777','2025-01-22 01:01:33',0),(18,1,21,2,'55555555555555577777','2025-01-22 01:01:43',0),(19,1,21,4,'44444444444444444444444444','2025-01-22 01:02:00',0),(20,1,21,4,'44444444444444444444444444','2025-01-22 01:02:20',0),(21,1,21,4,'44444444444444444444444444','2025-01-22 01:02:30',0),(22,1,21,4,'44444444444444444444444444','2025-01-22 01:02:40',0),(23,1,21,4,'1111111111111','2025-01-22 01:03:10',0),(24,1,21,4,'1111111111111','2025-01-22 01:04:04',0),(25,1,21,2,'55555555555555577777','2025-01-22 01:04:28',0),(26,1,21,2,'55555555555555577777','2025-01-22 01:04:32',0),(27,1,21,3,'5465454654','2025-01-22 01:05:35',0),(28,1,21,3,'12345','2025-01-22 01:06:00',0),(29,1,21,3,'34567','2025-01-22 01:06:22',0),(30,1,1,3,'TestTTTTTTTTTTTTTTTTTTTTTT','2025-01-22 01:16:10',0),(31,1,1,3,'TestTTTTTTTTTTTTTTTTTTTTTT','2025-01-22 01:16:15',0),(32,1,2,5,'Cista petica','2025-01-22 01:17:16',0),(33,1,21,4,'testeeeeeeeeeeee','2025-09-26 23:42:01',0),(34,4,39,3,NULL,'2025-09-29 23:07:53',0),(35,4,39,3,NULL,'2025-09-29 23:12:16',0),(36,4,39,3,NULL,'2025-09-29 23:13:46',0),(37,4,39,3,NULL,'2025-09-29 23:13:47',0),(38,4,39,3,NULL,'2025-09-29 23:13:47',0),(39,4,39,3,NULL,'2025-09-29 23:13:47',0),(40,4,39,3,NULL,'2025-09-29 23:13:47',0),(41,4,26,3,'Recenzija lepote 10.07.2025.','2025-10-07 15:03:46',0),(42,4,27,5,'Prelepi instanbul...','2025-10-07 15:06:32',0),(43,4,28,5,'Dvorci lepote','2025-10-07 15:06:56',0),(44,4,28,5,'Dvorci lepote','2025-10-07 15:10:38',0),(45,4,25,2,NULL,'2025-10-07 22:45:16',0),(46,4,25,5,'test 08.10.2025.','2025-10-07 23:09:39',0),(47,4,26,1,NULL,'2025-10-07 23:10:06',0),(48,4,25,5,NULL,'2025-10-07 23:57:59',0),(49,4,39,3,'Obisli smo Fruske terme i bilo je izuzetno lepo','2025-10-08 23:22:55',0),(50,4,39,3,'Obisli smo Fruske terme i bilo je izuzetno lepo','2025-10-08 23:23:29',0),(51,4,39,3,'Obisli smo Fruske terme i bilo je izuzetno lepo','2025-10-08 23:25:39',0),(52,4,39,3,'Obisli smo Fruske terme i bilo je izuzetno lepo','2025-10-08 23:25:41',0),(53,1,42,5,'Maldivi su jedna od lepsih destinacija na kojoj sam bila, usluga je bila vise nego odlicna. ','2025-10-16 13:36:47',0),(54,4,42,5,NULL,'2025-10-16 15:44:53',0),(55,4,42,5,'Sve pohvale za organizaciju.','2025-10-16 15:45:15',0),(56,4,44,4,NULL,'2025-10-16 19:50:00',0),(57,4,51,5,'Test aranzman2','2025-10-16 21:52:57',0),(58,1,42,4,'test ocena 4','2025-10-16 22:51:16',0),(59,1,42,4,'ocena4','2025-10-16 22:58:07',0),(60,1,26,3,'ocena 3','2025-10-16 23:01:13',0),(61,1,45,5,'sve preporuke za destinaciju!','2025-10-16 23:32:06',0),(62,1,43,3,'nismo previse zadovoljni uslugom hotela','2026-03-24 13:47:51',0),(63,1,42,5,'','2026-04-03 15:51:49',0),(64,1,42,1,'test 1','2026-04-03 15:52:29',0),(65,1,42,5,'test 5 ','2026-04-07 12:55:19',0),(66,1,42,3,'test123','2026-04-07 12:56:24',0),(67,1,42,5,'cista 5','2026-04-07 12:56:39',0);
/*!40000 ALTER TABLE `packagereviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `passwordtoken`
--

DROP TABLE IF EXISTS `passwordtoken`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `passwordtoken` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `token` varchar(255) NOT NULL,
  `expiryDate` datetime NOT NULL,
  `userId` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_passwordtoken_user` (`userId`),
  CONSTRAINT `fk_passwordtoken_user` FOREIGN KEY (`userId`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `passwordtoken`
--

LOCK TABLES `passwordtoken` WRITE;
/*!40000 ALTER TABLE `passwordtoken` DISABLE KEYS */;
INSERT INTO `passwordtoken` VALUES (1,'b9f6e9d8-8103-4689-ab8a-ada6ce48c946','2025-10-16 18:17:32',1),(2,'2cbff1b1-d683-4ba3-9c04-b969e407cdfe','2025-10-16 18:20:59',1),(3,'8928408f-ea3e-4684-87a0-efa055b6e6c4','2025-10-16 18:21:06',1),(4,'f9d674df-8ab6-4345-8165-b65ed26838a5','2025-10-16 18:22:20',1),(5,'5c0873c5-87a5-4e40-85ca-d9aa08629c01','2025-10-16 18:34:26',1),(6,'615fb17b-cb8a-4b92-98ed-4b911dc580bb','2025-10-16 22:48:17',1),(7,'424dd4e7-20bf-4636-813a-ca8a9194c765','2025-10-17 00:56:47',1),(8,'476f38ca-58ba-40f5-af01-d4ab3c1d6bdf','2025-10-17 01:48:05',1),(9,'a00694e8-7946-4104-9c3d-d5b90f40c242','2025-10-17 11:15:50',1),(10,'100bec98-dd45-4a21-ab33-d2ae0ba0a2db','2025-10-17 12:03:58',1),(11,'aeb4cb5b-a16b-4e0f-913a-e869baf001a0','2026-04-14 03:23:04',1),(12,'22eb539a-e4c9-466e-97c3-6e077b9f9056','2026-04-14 03:30:21',1),(13,'f180a9cc-6ae7-4726-9beb-e62266259c3c','2026-04-14 22:18:41',1),(14,'17ac3a21-3c05-4175-a8e7-9beb5b5130a1','2026-04-14 22:26:22',1);
/*!40000 ALTER TABLE `passwordtoken` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tourpackageimages`
--

DROP TABLE IF EXISTS `tourpackageimages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tourpackageimages` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `tourPackageId` bigint(20) NOT NULL,
  `imageUrl` varchar(255) NOT NULL,
  `isDeleted` int(2) DEFAULT -1,
  `uploadedAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `isMain` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `fk_tour_package` (`tourPackageId`),
  CONSTRAINT `fk_tour_package` FOREIGN KEY (`tourPackageId`) REFERENCES `tourpackages` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tourpackageimages`
--

LOCK TABLES `tourpackageimages` WRITE;
/*!40000 ALTER TABLE `tourpackageimages` DISABLE KEYS */;
INSERT INTO `tourpackageimages` VALUES (1,1,'/risTourist/uploadImages/zip-line-kopaonik.jpg',-1,'2025-01-15 19:35:37',1),(2,1,'/risTourist/uploadImages/kopaonik_crna_duboka_ss.jpg',-1,'2025-01-15 21:07:38',1),(3,2,'/risTourist/uploadImages/kopaonik_crna_duboka_ss.jpg',-1,'2025-01-16 00:54:32',1),(4,25,'/risTourist/uploadImages/budimpesta.jpg',-1,'2025-01-16 01:11:46',1),(5,25,'/risTourist/uploadImages/budimpesta_2.jpg',1,'2025-01-16 01:11:46',0),(6,26,'/risTourist/uploadImages/Dvorci-Transilvanije-putovanje.webp',-1,'2025-01-16 01:16:39',1),(7,27,'/risTourist/uploadImages/istanbul.jfif',-1,'2025-01-16 01:19:03',1),(8,28,'/risTourist/uploadImages/Dvorci-Bavarske-4.webp',1,'2025-01-16 01:21:52',0),(9,28,'/risTourist/uploadImages/Dvorci-Bavarske-2.webp',-1,'2025-01-16 01:21:52',1),(10,28,'/risTourist/uploadImages/Dvorci-Bavarske-1.webp',1,'2025-01-16 01:21:52',0),(11,28,'/risTourist/uploadImages/Dvorci-Bavarske-5.webp',1,'2025-01-16 01:21:52',0),(12,29,'/risTourist/uploadImages/Nica-letovanje-4.webp',-1,'2025-01-16 01:46:31',1),(13,30,'/risTourist/uploadImages/Alanja-letovanje-1.webp',-1,'2025-01-16 01:46:31',1),(14,31,'/risTourist/uploadImages/Belek-avio.webp',-1,'2025-01-16 01:46:31',1),(15,32,'/risTourist/uploadImages/kemer_avio.webp',-1,'2025-01-16 01:46:31',1),(16,33,'/risTourist/uploadImages/kipar_putovanje.webp',-1,'2025-01-16 01:46:31',1),(19,36,'/risTourist/uploadImages/trebinje-grad-jezero___media_library_original_1200_630.jpg',-1,'2025-09-27 22:01:01',1),(20,37,'/risTourist/uploadImages/advent_zagreb.jpg',1,'2025-09-27 22:14:02',0),(21,38,'/risTourist/uploadImages/italija_milano.jpg',-1,'2025-09-27 22:19:21',1),(22,2,'/risTourist/uploadImages/tornik.jfif',-1,'2025-09-27 22:19:21',0),(23,22,'/risTourist/uploadImages/zlatiborJezero.jfif',1,'2025-09-27 22:19:21',0),(24,21,'/risTourist/uploadImages/jasminHamamet.jfif',-1,'2025-09-27 22:19:21',1),(25,23,'/risTourist/uploadImages/halkidiki.jpg',-1,'2025-09-27 22:19:21',1),(27,28,'/risTourist/uploadImages/evropskiGradovi.jfif',1,'2025-10-08 17:58:49',0),(28,40,'/risTourist/uploadImages/malta.jpg',-1,'2025-10-08 22:39:07',1),(29,35,'/risTourist/uploadImages/bansko.jpg',-1,'2025-10-08 22:48:43',1),(30,22,'/risTourist/uploadImages/zip-line-kopaonik.jpg',-1,'2025-10-08 22:50:32',1),(31,34,'/risTourist/uploadImages/jahorina.jfif',-1,'2025-10-08 22:54:03',1),(32,39,'/risTourist/uploadImages/fruskaGora.jpg',-1,'2025-10-08 23:13:11',1),(33,41,'/risTourist/uploadImages/staraPlanina.jpg',-1,'2025-10-08 23:49:24',1),(34,42,'/risTourist/uploadImages/maldivi.jpg',-1,'2025-10-09 00:29:14',1),(35,43,'/risTourist/uploadImages/tajland.jpg',-1,'2025-10-09 00:31:41',1),(36,44,'/risTourist/uploadImages/meksiko.jfif',1,'2025-10-09 00:33:45',0),(37,45,'/risTourist/uploadImages/zanzibar.jfif',-1,'2025-10-09 00:36:23',1),(38,46,'/risTourist/uploadImages/dominikanskaRepublika.jfif',-1,'2025-10-09 00:41:09',1),(41,49,'/risTourist/uploadImages/bansko.jpg',-1,'2025-10-16 14:01:37',1),(42,42,'/risTourist/uploadImages/viber_image_2024-10-12_20-40-10-602.jpg',1,'2025-10-16 15:43:59',0),(43,50,'/risTourist/uploadImages/trebinje-grad-jezero___media_library_original_1200_630.jpg',-1,'2025-10-16 21:52:25',1),(44,51,'/risTourist/uploadImages/Dvorci-Bavarske-1.webp',-1,'2025-10-16 21:52:38',1),(45,44,'/risTourist/uploadImages/164e0d06-bb81-4ca2-a572-b453d9392700_temp_image_1775774246218.jpg',1,'2026-04-09 22:37:28',0),(46,44,'/risTourist/uploadImages/a1020c4c-a57a-4d0a-8600-bd4367ef707c_temp_image_1775774267400.jpg',-1,'2026-04-09 22:37:47',1),(47,38,'/risTourist/uploadImages/83696da9-13dd-4a8c-a49f-7dcc405bc352_temp_image_1775861094016.jpg',1,'2026-04-10 22:44:54',1),(48,39,'/risTourist/uploadImages/588a4853-47a3-424c-908a-77b1fc469e81_temp_image_1775861771550.jpg',1,'2026-04-10 22:56:10',0),(49,37,'/risTourist/uploadImages/3e56911a-65c4-41e3-9cc0-422e218529b8_temp_image_1775864054674.jpg',-1,'2026-04-10 23:34:14',1),(50,52,'/risTourist/uploadImages/destination_image.jpg',1,'2026-04-12 01:28:22',0),(51,52,'/risTourist/uploadImages/8db3bab3-3cdd-4902-abd3-2fa268aeebb6_temp_image_1775957354114.jpg',-1,'2026-04-12 01:29:14',1),(52,53,'/risTourist/uploadImages/destination_image.jpg',-1,'2026-04-12 21:00:12',1);
/*!40000 ALTER TABLE `tourpackageimages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tourpackages`
--

DROP TABLE IF EXISTS `tourpackages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tourpackages` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` float NOT NULL DEFAULT 0,
  `categoryId` bigint(20) DEFAULT NULL,
  `userId` bigint(20) DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `isDeleted` int(2) DEFAULT -1,
  `isMain` tinyint(1) DEFAULT 0,
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_user` (`userId`),
  KEY `fk_category` (`categoryId`),
  CONSTRAINT `fk_category` FOREIGN KEY (`categoryId`) REFERENCES `categories` (`id`),
  CONSTRAINT `fk_user` FOREIGN KEY (`userId`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tourpackages`
--

LOCK TABLES `tourpackages` WRITE;
/*!40000 ALTER TABLE `tourpackages` DISABLE KEYS */;
INSERT INTO `tourpackages` VALUES (1,'Kopaonik, Srbija','Kopaonik (poznat i kao Srebrna planina) je najveći planinski masiv u južnoj Srbiji koji se pruža od severozapada ka jugoistoku dužinom od oko 75 km, dosežući u srednjem delu širinu od oko 40 km. Jedan njegov deo je zaštićena zona pod imenom nacionalni park',651,3,4,'2024-11-02 00:33:30',-1,0,43.2745861,20.7858323),(2,'Kopaonik, Srbija','Kopaonik (poznat i kao Srebrna planina) je najveći planinski masiv u južnoj Srbiji koji se pruža od severozapada ka jugoistoku dužinom od oko 75 km, dosežući u srednjem delu širinu od oko 40 km. Jedan njegov deo je zaštićena zona pod imenom nacionalni park',655,2,4,'2024-11-02 00:42:06',-1,0,43.2745861,20.7858323),(21,'Jasmin Hamamet, Tunis','Tunis letovanje 2024. Tunis je zemlja kontrasta, sjajnih utisaka, mirisa mediteranskog zelenila i peska Sahare na jugu. Tamo su afričke tradicije i evropska kultura divno prepletene a prestonica se naziva „Pariz severne Afrike“. Uz more je izgradjeno šetal',745,1,4,'2024-11-03 00:40:41',-1,0,36.37823910625357,10.539640411734581),(22,'Zlatibor, Srbija','Zlatibor je planina i park prirode u Srbiji koja se prostire na površini od oko 1.000 km², dugačka je 55 km, a široka i do 20 km.',680,3,4,'2024-11-03 00:41:20',-1,0,43.730449199999995,19.698216499999997),(23,'Halkidiki, Grcka','Halkidiki, sa ukupno 500 kilometara obale, nalazi se na severozapadnom priobalju Egejskog mora.',700,4,4,'2024-11-03 00:41:56',-1,0,40.275210233675075,23.374313972890377),(25,'Budimpešta, Madjarska','Budimpešta je glavni i najveći grad Mađarske. Nalazi se na severu zemlje i leži na Panonskoj niziji. Grad Budimpešta čini posebnu županiju u sklopu županijske podele Mađarske, a sa svih strana okružuje je županija Pešta. Prema popisu iz 2023. bilo je 1.685.342 stanovnika, dok je u široj okolini živelo 2.999.794 ljudi.',179,30,4,'2025-01-16 01:05:33',-1,0,47.497912,19.040235),(26,'Dvorci Transilvanije, Rumunija','Zapanjujući dvorci Transilvanije pričaju priče pune legendi i mističnih elemenata. Zamak Bran, smešten u blizini grada Brašov, predstavlja oličenje gotske arhitekture koja svojom pojavom pleni i mami uzdah. Ovaj zamak se često povezuje sa vlaškim princem Vladom Tepešom iz 15. veka, koji je ujedno poslužio kao inspiracija za roman Drakula  autora Brema Stokera.',181,25,4,'2025-01-16 01:15:25',-1,0,46.1840561,25.2223974),(27,'Istanbul, Turska','Plan puta\r\n1. DAN / NOVI SAD / BEOGRAD\r\nTransfer iz Novog Sada oko 12:30h sa parkinga ispred autobuske stanice ATP Vojvodina (Sentandrejski put 9, iza NIS-ove pumpe).\r\n\r\nPolazak iz Beograda oko 14h sa glavne autobuske stanice BAS, blok 42, ulaz iz ulice Antifašističkih borbi br 46-48, sa perona od 57 do 63 koji su predviđeni za polazak turističkih autobusa.\r\n\r\nVožnja kroz Srbiju, Bugarsku i Tursku sa kraćim usputnim zadržavanjima radi odmora.\r\n\r\nNapomena: Detaljnije informacije o polasku (tačno vreme okupljanja, kontakt vodiča, naziv prevoznika, tačan broj perona za polazak iz Beograda), – organizator šalje u SMS poruci svim putnicima. Ukoliko ne dobijete obaveštenje dan pred putovanje, najkasnije do 14h, obavezno kontaktirajte agenciju.\r\n\r\n2. DAN / ISTANBUL – DŽAMIJA SULEJMANIJA (fakultativno)\r\nDolazak u Istanbul u prepodnevnim časovima. Panoramsko razgledanje grada autobusom uz pratnju stručnog lokalnog vodiča / starog jezgra Istanbula: Zlatni rog, Galata most, obilazak modernih kvartova Istanbula – Taksim i Bejolu. Smeštaj u hotel oko 15h. Slobodno vreme. Fakultativna poseta i obilazak džamije Sulejmanija – lepotice Istanbula. Druga je po veličini džamija u Istanbulu. Ova veličanstvena građevina je delo najpoznatijeg arhitekte iz Osmanskog doba – Mimar Sinana. Sagrađena je po naredbi Sultana Sulejmana Veličanstvenog. Sulejmanija je u narodu poznata i pod nazivom džamija koja nikada neće biti srušena. Ovaj naslov naglašava izuzetno jaku strukturu građevine koja je od izgradnje doživela više od stotinu zemljotresa, a da na njenim zidovima se nisu pojavile ni najmanje pukotine. Prema istoričarima, na izgradnju kompleksa utrošeno je oko 3200 kilograma zlata. U njoj je mauzolej osmanlijskog sultana Sulejmana Veličanstvenog kao i njegove žene Haseki sultan, poznatije kao Hurem. Nakon obilaska, slobodno vreme. Noćenje.\r\n\r\n3. DAN / ISTANBUL – UPOZNAJTE AZIJU (fakultativno) – TURSKO VEČE (fakultativno)\r\nDoručak. Slobodno vreme ili fakultativni izlet Upoznajte Aziju. Izlet počinje odlaskom na vidikovac Čamlidža i prelep pogled na Evropsku stranu Istanbula. Nastavlja se dalje prema Uskudaru, starom Azijskom naselju. Šetnja obalom do Devojačke kule. Fotografisanje jednog od simbola grada i prilika da se čuje mitološka priča vezana za ovaj lokalitet. Zatim sledi odlazak do trga Kadikoy. Slobodno vremene za upoznavanje sa čaršijom i uskim isprepletanim ulicima. Na kraju izleta odalzak do Bagdad ulice, najpoznatije pešačke i trgovačke ulice na ovoj strani grada. Povratak u hotel. Slobodno vreme. Uveče fakultativno odlazak u nacionalni restoran na večeru sa programom /trbušni ples/. Noćenje.\r\n\r\n4. DAN / ISTANBUL – KRSTARENJE BOSFOROM I POSETA VASELJENSKOJ PATRIJARŠIJI (fakultativno)\r\nDoručak. Slobodno vreme ili odlazak na fakultativno dnevno krstarenje Bosforom uz razgledanje grada: Zlatni Rog – najlepši deo Istanbula, Galata most i Galata kula, Džamija Selimija, Dolmabahče palata, Bešiktaš – kvart grada sa stadionom istoimenog fudbalskog kluba, Ortokoj kvart, Rumenli hisar – čuvena vizantijska tvrđava, Jedi kule (sedam kula), Devojačka kula, Jildiz palata… Nakon krstarenja, odlazak u kvart grada Fener i poseta Vaseljenskoj patrijaršiji. Slobodno vreme. Noćenje.\r\n\r\n5. DAN / ISTANBUL – PEŠAČKA TURA I OBILAZAK LOKALITETA Hipodrom, Plava Džamija, Aja Sofija, dvorište Topkapi palate (fakultativno)\r\nDoručak. Odjava iz hotela i pakovanje stvari do 9h. Slobodno vreme ili fakultativno odlazak na pešačku turu i obilazak nekoh od mnogobrojnih muzeja Istanbula / Topkapi, Aja Sofija, Plava džamija, Hipodrom/. Obilazak Plave Džamije (jedne od tri najveće i najlepše džamije u islamskom svetu), Svete Sofije (nekada najveće pravoslavne crkve na svetu, pa džamije, muzeja i opet džamije od 2020. godine, stare skoro 1500 godina – individualno ulazak, kupovina ulaznica na licu mesta), dvorišta Topkapi palate (velelepne sultanske palate, gde je živela većina turskih sultana sa riznicom dragulja, dijamanata, zlata i ostalih poklona koje su sultani dobijali od svojih vazala i podanika) – individualno ulazak, kupovina ulaznica na licu mesta, Rimski Hipodrom (ogromnog platoa, gde su se za vreme starog Rima održavale trke dvokolica).. Slobodno vreme do polaska za Srbiju. Polazak u popodnevnim časovima. Noćna vožnja kroz Bugarsku sa kraćim usputnim zadržavanjima radi odmora.\r\n\r\n6. DAN / BEOGRAD / NOVI SAD\r\nDolazak na mesto polaska u prepodnevnim časovima – zavisno od uslova na putu i zadržavanja na graničnim prelazima. Kraj programa.',149,25,4,'2025-01-16 01:17:48',-1,0,41.0082376,28.9783589),(28,'Dvorci Bavarske – Minhen – Salcburg, Nemack','Palata Linderhof je dvorac u Nemačkoj, u jugozapadnoj Bavarskoj, u blizini sela Ettal. To je najmanja od tri palate koje je izgradio kralj Luj IV od Bavarske i jedina koja je zaista završena i u kojoj je živeo veći deo vremena od 1876. godine.',259,30,4,'2025-01-16 01:20:09',-1,0,48.1351253,11.5819806),(29,'Nica, Francuska','Nica letovanje - Savršena destinacija za letovanje i nezaboravno putovanje\r\nNica letovanje: smeštena na jugoistoku Francuske, na Azurnoj obali (Côte d’Azur), važi za jednu od najlepših i najposećenijih destinacija u Evropi. Ovo slikovito mesto je sinonim za glamur, mediteransku eleganciju, istoriju i neodoljiv spoj prirodnih lepota i kulturnih atrakcija. Nica je idealna destinacija za letovanje i putovanje jer nudi prelepe plaže, bogatu gastronomiju, brojne znamenitosti i atmosferu koja savršeno kombinuje opuštanje i luksuz.\r\n\r\nLetovanje u Nici: raj na Azurnoj obali\r\nPlaže Nice – Mediteranska čarolija\r\nNica je poznata po svojim prostranim plažama koje se prostiru duž prelepe Promenade des Anglais. Gradske plaže, sa sitnim kamenčićima i kristalno čistim morem, savršene su za kupanje, sunčanje i uživanje u morskom povetarcu. Pored javnih plaža, Nica nudi i luksuzne privatne plaže poput Plage Beau Rivage i Blue Beach, gde možete uživati u udobnim ležaljkama, vrhunskim koktelima i usluzi na visokom nivou.',965,1,4,'2025-01-16 01:37:22',-1,0,43.710172799999995,7.261953200000001),(30,'Alanja , Turska','Alanja je udaljena 100 kilometara od Antalije i oko 2 i po sata vožnje od najbližeg velikog međunarodnog aerodroma u Antaliji. Alanja je odmaralište smešteno na južnoj obali Turske sa svojom veoma poznatom istorijom. Ovo mesto krase prelepe gradske plaže sa oznakom plave zastavice. Prosečna temperatura vazduha tokom letnjih meseci u Alanji je 29° C, dok je prosečna temperatura mora 26° C.\r\n\r\nDa li možete da zamislite tirkiznu boju mora, nasuprot belom pesku i bujnim zelenim šumama čempresa. To je ono što vas očekuje na plažama u Antalijiskoj regiji, koje su autentični deo mediteranske obale južnog dela Turske. Plaže u antalijskoj regiji su najveći turski magnet za turiste. Naravno uvek možete da pročitate koji su to naši Alanja utisci i da na osnovu toga napravite svoje.',995,1,4,'2025-01-16 01:38:59',-1,0,36.544443,31.995407999999998),(31,'Belek, Turska','Belek je malo, luksuzno odmaralište u Turskoj, ali je svetski poznato i njegovo ime se spominje širom sveta pogotovo u delu luksuznih putovanja.\r\n\r\nBelek je lider u gostoprimstvu sa preko 30 hotela sa 5 zvezdica. Ovaj grad je bio i domaćin samita G20 2016. godine, na kome su učestvovali lideri iz mnogih zemalja i uživali u raskoši ovog mesta.\r\n\r\nNaporni rad i posvećenost isplatili su se, te je Belek postao turska prestonica golfa. Belek je bio domaćin svetskog golf turnira Turkish Airlinesa, na kome su učestvovali mnogi svetski poznati igrači, a najpoznatije je definitivno bio Tajger Vuds.\r\n\r\nDok turistička sezona traje od maja do oktobra, golf tereni su otvoreni tokom cele godine. Ukoliko ste zaljubljenici u ovaj sport možete da uživate u Beleku tokom cele godine. Naravno uvek možete da pročitate koji su to naši Belek utisci i da na osnovu toga napravite.\r\n\r\nBelek je luskuzno odmaralište na Mediteranu, i definitivno mesto sa koga ćete se vratiti prepuni letnjih uspomena.',1105,1,4,'2025-01-16 01:41:01',-1,0,36.854170001526285,31.057811826467514),(32,'Kemer, Turska','Kemer je prelepo i živo turističko odmaralište u kojem turisti mogu naći mnoštvo zabave i sjajnih dnevnih aktivnosti. Kemer obiluje peščanim plažama i mnogim prirodnim lepotama.\r\n\r\nKemer ima čak 46 km prelepe obale. Kombinacija kristalno čistog mora i zelenog okruženja sa šumama čine ovo odmaralište idealnom destinacijom na Mediteranu za uživanje i odmor.',980,1,4,'2025-01-16 01:42:39',-1,0,36.602792,30.559762000000003),(33,'Aja Napa, Kipar','Kipar je ostrvska država smeštena na istoku Mediterana, poznata po svojim prelepim plažama, antičkim građevinama i živopisnom kulturnom nasleđu. Ovo ostrvo ima dugu i zanimljivu istoriju, koja seže od antičkih vremena do današnjeg dana.\r\n\r\nPrvo naseljavanje Kipra datira iz neolitskog perioda, oko 8200. godine pre nove ere, a tokom istorije su ga osvajali i naseljavali Feničani, Asirci, Egipćani, Rimljani, Vizantijci, Osmanski Turci, Britanci, kao i Grci i Turci, koji žive na ostrvu i danas. Zahvaljujući ovim različitim uticajima, Kipar ima bogato kulturno nasleđe koje se ogleda u arhitekturi, umetnosti, muzici i kuhinji.\r\n\r\nJedna od najpoznatijih građevina na Kipru je drevni grad Kition, smešten u Larnaci. Ovo antičko naselje bilo je važan grad u periodu od 13. do 4. veka pre nove ere, a danas su ostaci grada popularna turistička atrakcija. Još jedna zanimljiva lokacija je drevni grad Salamina, koji se nalazi na istočnoj obali Kipra i datira iz 11. veka pre nove ere. Ovaj grad je bio značajan u antičkom dobu zbog svoje luke, koja je bila jedna od najvećih u Sredozemlju.',750,1,4,'2025-01-16 01:43:57',-1,0,34.988736599999996,34.0002782),(34,'Jahorina','Na obroncima staza Ogorjelica i Skočine, na 1650m nadmorske visine, smešten je novoizgrađeni hotel Lavina. Hotel predstavlja savršen spoj savremenog i modernog, te je pogodan za sve generacije. Jos jedna sjajna odlika ovog hotela je što sve sobe i apartmani imaju pogled na skijašku stazu. Treba napomenuti da se do i od hotela dolazi na skijama, kao i da se u njegovom sklopu nalazi ski-rental, a za one manje iskusne skijaše tu je ski škola sa licenciranim ski instruktorima',199,2,4,'2025-01-26 03:13:46',-1,0,43.7385239,18.5635638),(35,'BANSKO Individualni polasci Zima 25/26','Ski centar Bansko nalazi se na obroncima planine Pirin i predstavlja najpopularniju ski destinaciju u Bugarskoj. Od Sofije je udaljen oko 160km. Jedinstvene i autentične kućice, bogata infrastruktura, nove skijaške staze i liftovi, čine ga jednim od najboljih ski centara u istočnoj Evropi. Sa svojih 75km ski staza različitih nivoa, Bansko nudi odlične uslove za skijanje, a posetioci mogu uživati u skijanju od decembra do maja.Topovi za veštačko osnežavanje pokrivaju skoro sve staze i daju mogućnost skijanja čak i u toplijim uslovima.',534,2,4,'2025-01-26 03:15:02',-1,0,41.8404241,23.485653),(36,'Trebinje, Bosna i Hercegovina','Trebinje je gradsko naselje i sedište grada Trebinja u Republici Srpskoj, BiH. Prema konačnim podacima popisa stanovništva iz 2013. godine, u naseljenom mestu Trebinje ukupno je popisano 22.987 lica.',119,1,4,'2025-09-27 22:01:01',-1,0,42.7119194,18.3464408),(37,'Advent u Zagrebu, Hrvatska','Advent u Zagrebu je pretpraznična manifestacija koja se održava već godinama u nazad i svakom je sve popularnija kako na Balkanu, tako i širom Evrope. Počinje paljenjem božićne sveće na trgu Bana Jelačića i traje sve do 07.01., s tim sto je prvom polovinom decembra u jeku.\r\n\r\nU koliko do sada niste bili u Zagrebu, ili jeste, ali ne u ovoj sezoni, naša je preporuka da obavezno otkrijete šta grad nudi u doba zimske čarolije.',149,25,4,'2025-09-27 22:14:02',-1,0,45.815010799999996,15.981919000000001),(38,'Milano, Italija','Milano je drugi po veličini grad u Italiji, glavni grad okruga Milano i regije Lombardija u severnoj Italiji. Milano se smatra „privrednim srcem“ Italije. Grad je takođe i svetski poznat privredni, modni i medijski centar.',159,25,4,'2025-09-27 22:19:21',-1,0,45.468503,9.182402699999999),(39,'Fruska gora, Srbija','Fruška gora je ostrvska planina u Srbiji, u okviru koje se nalazi Nacionalni park. Najveći deo Fruške gore se nalazi u severnom delu Srbije, u Sremu, delu Autonomne pokrajine Vojvodine, dok mali deo zalazi u istočnu Hrvatsku, u Vukovarsko-sremsku županiju.',200,3,4,'2025-09-29 23:07:27',-1,0,45.1570803,19.7093272),(40,'MALTA 2025 - 2026 4, 5 ili 8 DANA','Republika Malta je mala i gusto naseljena ostvrska zemlja koju sačinjava arhipelag u Sredozemnom moru. Arhipelag čine tri ostrva: Malta, Gozo i Komino i zauzimaju ukupnu površinu od oko 316 kvadratnih kilometara. Nalazi se južno od Sicilije, istočno od Tunisa i severno od Libije, pa tako geografski pripada severnoj Africi, ali politički pripada Evropi. Glavni grad je Valeta.',399,1,4,'2025-10-08 22:39:07',-1,0,35.89218076941778,14.505753144621849),(41,'Stara planina, Srbija','Stara planina, ili planina Balkan, jeste planinski lanac koji pripada Balkanskim planinama, a nalazi se pretežno u Bugarskoj i znatno manjim delom u jugoistočnoj Srbiji. Dužina ovog planinskog sistema iznosi 530 km. Pruža se od Vrške čuke sa srpsko-bugarske granice na zapadu sve do rta Emine kod Crnog mora na istoku.',198,4,4,'2025-10-08 23:49:24',-1,0,43.363797,22.582839),(42,'Maldivi','Maldivi, zvanično Maldivska Republika, ostrvska je država koja se nalazi u Indijskom okeanu. Geografski pripada južnoj Aziji. Maldivi su grupe atola rasprostranjenih južno od indijskih Lakadiva, između ostrva Minikoj i arhipelaga Čagos i oko 700 km jugozapadno od Šri Lanke u Lakadivskom moru Indijskog okeana.',1530,1,4,'2025-10-09 00:29:14',-1,0,3.202778,73.22068),(43,'Tajland','Tajland, ili zvanično Kraljevina Tajland, država je u jugoistočnoj Aziji. Pre 1939. ova država se zvala Sijam koja je nastala 1782. Na jugu izlazi na Tajlandski zaliv, deo Južnog kineskog mora. Graniči se na zapadu sa Mjanmarom, na severu i istoku sa Laosom, na istoku sa Kambodžom i na jugu sa Malezijom.',1291,2,4,'2025-10-09 00:31:41',-1,0,15.870032000000002,100.99254099999999),(44,'Kankun, Meksiko','Kankun je grad u Meksiku u saveznoj državi Kintana Ro. Nalazi se na poluostrvu Jukatan, na obali Karipskog mora. U blizini je ostrvo Muheres do koga se iz Kankuna stiže trajektom. Prema proceni iz 2020. u gradu je živelo 628.306 stanovnika. Kankun je poznat širom sveta kao turistički centar.',1274,28,4,'2025-10-09 00:33:45',-1,0,21.161908,-86.8515279),(45,'Zanzibar','Zanzibar je polu-autonomna oblast i ostrvo u Indijskom okeanu uz istočnu obalu Afrike, koje je sastavni deo Tanzanije. Najveći grad ovog ostrva je istoimeni Zanzibar i nalazi se na zapadnom delu ostrva. U okviru njega je Stoun Taun. Ostrvo Zanzibar je administrativno podeljeno na tri regiona: severni, južni i zapadni.',1351,28,4,'2025-10-09 00:36:23',-1,1,-6.167511647002812,39.203362092375755),(46,'Dominikanska Republika','Dominikanska Republika, ponekad označena i kao Dominikana, je država u Karibima, smeštena na istočne dve trećine ostrva Haiti, na kojem se graniči sa Republikom Haiti. Haiti je drugo po veličini ostrvo Velikih Antila i leži istočno od Kube i Jamajke, a zapadno od Portorika.',1518,30,4,'2025-10-09 00:41:09',-1,1,18.880544082493522,-70.20106595009565),(49,'test destinacija','opis testtt',1,29,4,'2025-10-16 14:01:37',1,1,NULL,NULL),(50,'Test aranzman1','Test aranzman1',111,30,4,'2025-10-16 21:52:25',1,1,NULL,NULL),(51,'Test aranzman2','Test aranzman2',112,30,4,'2025-10-16 21:52:37',1,1,NULL,NULL),(52,'twst12345','jfjfufu',123,1,4,'2026-04-12 01:28:22',-1,1,NULL,NULL),(53,'madrid','madrid test',145,1,4,'2026-04-12 21:00:12',-1,1,40.416727900000005,-3.7032905);
/*!40000 ALTER TABLE `tourpackages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'ROLE_USER',
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `isActive` int(2) DEFAULT -1,
  `firstName` varchar(45) DEFAULT NULL,
  `lastName` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'ina123','12345678','katarina.bakic.jovic@gmail.com','ROLE_USER','2024-10-30 21:45:02',1,'Katarina','Bakic Jovic'),(2,'test','12345678','test@test.rttt','ROLE_USER','2024-10-30 21:50:22',1,'test','testPrezime'),(3,'test2','12345678','test2@test2.tttt','ROLE_USER','2024-10-30 23:19:58',1,'test2','test2Prezime'),(4,'admin','12345678','ina.bakic95@gmail.com','ROLE_ADMIN','2024-10-30 23:19:58',1,'Admin','Adminovic'),(5,'nemsi94','12345678','nemsi_94@hotmail.com','ROLE_USER','2025-01-13 22:44:12',1,'Nemanja','Bakic'),(7,'darija.jovicc','12345678','kaca.bebac2@gmail.com','ROLE_USER','2025-10-16 15:55:19',1,'Darija','Jovic'),(9,'darija.jovic','12345678','kaca.bebac@gmail.com','ROLE_USER','2025-10-16 15:58:55',1,'Darija','Jovic');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-08 20:11:38
