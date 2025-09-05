-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommy
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminemail` varchar(50) NOT NULL,
  `adminname` varchar(50) NOT NULL,
  `password` varbinary(255) DEFAULT NULL,
  `address` text NOT NULL,
  `agree` enum('on','off') DEFAULT NULL,
  `dp` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`adminemail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES ('bapanapalli2001@gmail.com','yaswanth',_binary '$2b$12$wrOneF2ljZo4Gz/2eWM1Aui0dzk5JWKrKjbb9nmDC3fOkwqjODDc.\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0','mangalagiri','on',NULL),('yaswanthbabu2001@gmail.com','yaswanth',_binary '$2b$12$gAd4MxGtPsuiQs5rvkoqneP7hrp3e3gocWdv6qWvPuuxzBbZ8TuEq','mangalagiri','on','Y5aK8n.jpg');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `itemname` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `category` enum('Home appliences','Electronics','Fashion','Grocery','sports') DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `quantity` int unsigned NOT NULL DEFAULT '1',
  `added_by` varchar(50) DEFAULT NULL,
  `create_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `imagename` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`itemid`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminemail`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary '<£\ä\Â}\ðš%\ÝX\"£\Ê\n','VSH Vishal Sport House Cricket Bat, 90 cm, Plastic Cover, Rubber Grip, Intermediate Level, Multicolour','Size	90.0 Centimeters\r\nSport	Cricket\r\nBrand	VSH Vishal Sport House\r\nMaterial	Wood\r\nColour	Multicolour','sports',3499.00,1,'yaswanthbabu2001@gmail.com','2025-08-20 12:08:09','J3kP7d.jpg'),(_binary 'Wl[{}Œ\ðš%\ÝX\"£\Ê\n','Cmf By Nothing Wireless Earbuds (Orange) - In Ear','Brand	CMF BY NOTHING\r\nColour	Orange\r\nEar Placement	In Ear\r\nForm Factor	In Ear\r\nImpedance	32 Ohm','Electronics',3990.00,1,'yaswanthbabu2001@gmail.com','2025-08-20 11:40:16','Z7zE8f.jpg'),(_binary '~\Ý}\ðš%\ÝX\"£\Ê\n','Decathlon Rubber Football Ball Training Size 5 (Above 12 Years) First Kick- Yellow','Brand	Decathlon\r\nMaterial	Rubber\r\nColour	YELLOW\r\nAge Range (Description)	Youth\r\nItem Weight	0.5 Kilogramsss','Home appliences',899.00,1,'yaswanthbabu2001@gmail.com','2025-08-20 12:09:59','Y8cF6k.jpg'),(_binary '—A\î}†\ðš%\ÝX\"£\Ê\n','Daikin 1.5 Ton 3 Star Inverter Split AC (Copper, PM 2.5 Filter, Triple Display, Dew Clean Technology, Coanda Airflow, 2024 Model, MTKL50U, White)','Brand	DAIKIN\r\nCapacity	1.5 Tons\r\nCooling Power	17100 British Thermal Units\r\nSpecial Feature	3D Airflow, Dew Clean Technology, High Ambient Operation upto 52Â°C, PM 2.5 Filter, Triple Display\r\nProduct Dimensions	22.9D x 88.5W x 29.8H Centimeters','Electronics',37490.00,1,'yaswanthbabu2001@gmail.com','2025-08-20 10:59:06','N2iA7x.jpg'),(_binary ' \ç\è4}‰\ðš%\ÝX\"£\Ê\n','Godrej 180L 2Star Advanced Capillary Technology | Jumbo Vegetable Tray | Wired Shelves | 2.25L Bottle Space | Wide Shelf Space | Direct Cool Single Door Refrigerator (RD EDGE 205B WRF PP BL, Pep Blue)','Product Dimensions	64.5D x 57.6W x 118H Centimeters\r\nBrand	Godrej\r\nCapacity	180 litres\r\nConfiguration	Freezer-on-Top\r\nBEE Star Rating	2 Star','Electronics',12490.00,1,'yaswanthbabu2001@gmail.com','2025-08-20 11:20:51','G8kA7r.jpg'),(_binary '\Õ!!P}ˆ\ðš%\ÝX\"£\Ê\n','Daikin 1.5 Ton 3 Star Inverter Split AC (Copper, PM 2.5 Filter, Triple Display, Dew Clean Technology, Coanda Airflow, 2024 Model, MTKL50U, White)','Brand	DAIKIN\r\nCapacity	1.5 Tons\r\nCooling Power	17100 British Thermal Units\r\nSpecial Feature	3D Airflow, Dew Clean Technology, High Ambient Operation upto 52Â°C, PM 2.5 Filter, Triple Display\r\nProduct Dimensions	22.9D x 88.5W x 29.8H Centimeters','Electronics',37490.00,1,'yaswanthbabu2001@gmail.com','2025-08-20 11:15:09','X5aM0b.jpg'),(_binary '\Õ55}Œ\ðš%\ÝX\"£\Ê\n','Matrix Black, Blue, White Dial, Day & Date Functioning, Stainless Steel Strap Analog Watch for Men & Women','Case diameter42 Millimetres\r\nBand colourSilver\r\nBand material typeStainless Steel\r\nWarranty typeManufacturer\r\nWatch movement typeQuartz\r\nItem weight0.12 Kilograms\r\nCountry of OriginIndia','Fashion',298.00,1,'yaswanthbabu2001@gmail.com','2025-08-20 11:43:47','O9rT9s.jpg');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` varchar(50) NOT NULL,
  `order_name` longtext,
  `total_amount` decimal(20,4) DEFAULT NULL,
  `quantity` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `payment_by` binary(16) DEFAULT NULL,
  `order_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`orderid`),
  KEY `itemid` (`itemid`),
  KEY `payment_by` (`payment_by`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`payment_by`) REFERENCES `users` (`userid`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES ('order_RBRgseAbFL2jqk','VSH Vishal Sport House Cricket Bat, 90 cm, Plastic Cover, Rubber Grip, Intermediate Level, Multicolour',349900.0000,1,_binary '<£\ä\Â}\ðš%\ÝX\"£\Ê\n',_binary '=\r\öF~W\ðš%\ÝX\"£\Ê\n','2025-08-30 11:55:56'),('order_RBSKJgzxgZjtTj','VSH Vishal Sport House Cricket Bat, 90 cm, Plastic Cover, Rubber Grip, Intermediate Level, Multicolour',349900.0000,1,_binary '<£\ä\Â}\ðš%\ÝX\"£\Ê\n',_binary '=\r\öF~W\ðš%\ÝX\"£\Ê\n','2025-08-30 12:31:22'),('order_RDpuIhhOoXhdYg','Cmf By Nothing Wireless Earbuds (Orange) - In Ear',399000.0000,1,_binary 'Wl[{}Œ\ðš%\ÝX\"£\Ê\n',_binary '=\r\öF~W\ðš%\ÝX\"£\Ê\n','2025-09-05 12:58:35');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `reviewid` int unsigned NOT NULL AUTO_INCREMENT,
  `title` text,
  `reviewtxt` longtext,
  `rating` enum('1','2','3','4','5') DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `reviewby` binary(16) DEFAULT NULL,
  `reviewed_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`reviewid`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (1,'feedback','good','3',_binary 'Wl[{}Œ\ðš%\ÝX\"£\Ê\n',_binary '=\r\öF~W\ðš%\ÝX\"£\Ê\n','2025-08-28 16:52:54'),(2,'feedback','good','4',_binary 'Wl[{}Œ\ðš%\ÝX\"£\Ê\n',_binary '=\r\öF~W\ðš%\ÝX\"£\Ê\n','2025-08-28 16:54:42');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `address` text,
  `gender` enum('male','female') DEFAULT NULL,
  `password` varbinary(255) NOT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (_binary '=\r\öF~W\ðš%\ÝX\"£\Ê\n','yaswanth','yaswanthbabu2001@gmail.com','mangalagiri','male',_binary '$2b$12$eY2Ap6UcvbEsmLsHTx7/NufBdLDgvjKFgvFtY.E0.ldKkJV6e8ahi');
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

-- Dump completed on 2025-09-05 13:21:48
