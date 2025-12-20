CREATE DATABASE  IF NOT EXISTS `auto_parts` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `auto_parts`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: auto_parts
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `brand`
--

DROP TABLE IF EXISTS `brand`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brand` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brand`
--

LOCK TABLES `brand` WRITE;
/*!40000 ALTER TABLE `brand` DISABLE KEYS */;
INSERT INTO `brand` VALUES (1,'ACME'),(5,'BrightWay'),(2,'RoadPro'),(4,'SafeStop'),(3,'TurboTech');
/*!40000 ALTER TABLE `brand` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (5,'Battery'),(1,'Brake'),(2,'Filter'),(6,'Fluid'),(3,'Lighting'),(4,'Suspension');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory`
--

DROP TABLE IF EXISTS `inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory` (
  `id` int NOT NULL AUTO_INCREMENT,
  `part_id` int NOT NULL,
  `supplier_id` int NOT NULL,
  `warehouse_id` int DEFAULT NULL,
  `qty` int NOT NULL DEFAULT '0',
  `unit_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `eu_inv` (`part_id`,`supplier_id`,`warehouse_id`),
  KEY `supplier_id` (`supplier_id`),
  KEY `warehouse_id` (`warehouse_id`),
  KEY `ix_inv_part_supplier` (`part_id`,`supplier_id`),
  CONSTRAINT `inventory_ibfk_1` FOREIGN KEY (`part_id`) REFERENCES `part` (`id`),
  CONSTRAINT `inventory_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id`),
  CONSTRAINT `inventory_ibfk_3` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory`
--

LOCK TABLES `inventory` WRITE;
/*!40000 ALTER TABLE `inventory` DISABLE KEYS */;
INSERT INTO `inventory` VALUES (1,1,1,1,200,29.90),(2,1,2,2,150,28.50),(3,1,3,3,120,27.90),(4,2,1,1,180,27.50),(5,2,2,2,140,26.90),(6,3,2,3,80,39.90),(7,3,4,2,60,41.50),(8,4,1,1,90,55.00),(9,4,3,2,70,53.80),(10,5,1,1,80,52.00),(11,5,2,3,60,50.50),(12,6,2,1,220,16.00),(13,6,3,2,200,15.50),(14,7,2,1,180,18.50),(15,7,4,3,160,17.90),(16,8,3,2,140,60.00),(17,8,4,3,130,59.50),(18,9,3,2,100,25.00),(19,9,4,1,110,24.50),(20,10,1,3,70,75.00),(21,10,2,2,60,72.50),(22,11,2,1,90,110.00),(23,11,3,3,85,108.50),(24,12,1,1,300,9.90),(25,12,2,2,280,9.50);
/*!40000 ALTER TABLE `inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_header`
--

DROP TABLE IF EXISTS `order_header`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_header` (
  `id` int NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(120) NOT NULL,
  `order_date` date NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ix_order_date` (`order_date`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_header`
--

LOCK TABLES `order_header` WRITE;
/*!40000 ALTER TABLE `order_header` DISABLE KEYS */;
INSERT INTO `order_header` VALUES (1,'Alice Motors','2025-10-20'),(2,'Bob Service','2025-10-22'),(3,'City Garage','2025-11-01'),(4,'Highway Auto','2025-11-05'),(5,'Downtown Repair','2025-11-10');
/*!40000 ALTER TABLE `order_header` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_item`
--

DROP TABLE IF EXISTS `order_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_item` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `part_id` int NOT NULL,
  `qty` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `part_id` (`part_id`),
  CONSTRAINT `order_item_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `order_header` (`id`),
  CONSTRAINT `order_item_ibfk_2` FOREIGN KEY (`part_id`) REFERENCES `part` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_item`
--

LOCK TABLES `order_item` WRITE;
/*!40000 ALTER TABLE `order_item` DISABLE KEYS */;
INSERT INTO `order_item` VALUES (1,1,1,4,28.50),(2,1,4,2,54.00),(3,2,8,2,60.00),(4,2,6,3,16.00),(5,3,3,4,40.50),(6,3,12,6,9.80),(7,4,11,1,110.00),(8,4,7,2,18.00),(9,4,2,4,26.90),(10,5,10,2,74.00),(11,5,9,2,24.80),(12,5,4,2,53.50);
/*!40000 ALTER TABLE `order_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `part`
--

DROP TABLE IF EXISTS `part`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `part` (
  `id` int NOT NULL AUTO_INCREMENT,
  `part_no` varchar(64) NOT NULL,
  `name` varchar(200) NOT NULL,
  `brand_id` int NOT NULL,
  `category_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `part_no` (`part_no`),
  KEY `brand_id` (`brand_id`),
  KEY `category_id` (`category_id`),
  KEY `ix_part_partno` (`part_no`),
  CONSTRAINT `part_ibfk_1` FOREIGN KEY (`brand_id`) REFERENCES `brand` (`id`),
  CONSTRAINT `part_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `part`
--

LOCK TABLES `part` WRITE;
/*!40000 ALTER TABLE `part` DISABLE KEYS */;
INSERT INTO `part` VALUES (1,'BRK-001','Front Brake Pad Standard',4,1,'2025-11-26 22:09:41'),(2,'BRK-002','Rear Brake Pad Standard',4,1,'2025-11-26 22:09:41'),(3,'BRK-010','Performance Brake Pad',4,1,'2025-11-26 22:09:41'),(4,'BRK-050','Front Brake Rotor',1,1,'2025-11-26 22:09:41'),(5,'BRK-060','Rear Brake Rotor',1,1,'2025-11-26 22:09:41'),(6,'FLT-100','Engine Air Filter A',2,2,'2025-11-26 22:09:41'),(7,'FLT-200','Cabin Air Filter B',2,2,'2025-11-26 22:09:41'),(8,'LGT-900','LED Headlight H11',5,3,'2025-11-26 22:09:41'),(9,'LGT-910','Halogen Headlight H7',5,3,'2025-11-26 22:09:41'),(10,'SUS-300','Front Shock Absorber',3,4,'2025-11-26 22:09:41'),(11,'BAT-500','12V Battery 60Ah',3,5,'2025-11-26 22:09:41'),(12,'FLD-700','DOT4 Brake Fluid 1L',1,6,'2025-11-26 22:09:41');
/*!40000 ALTER TABLE `part` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `part_fitment`
--

DROP TABLE IF EXISTS `part_fitment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `part_fitment` (
  `id` int NOT NULL AUTO_INCREMENT,
  `part_id` int NOT NULL,
  `vehicle_id` int NOT NULL,
  `note` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `eu_part_vehicle` (`part_id`,`vehicle_id`),
  KEY `ix_fitment_part` (`part_id`),
  KEY `ix_fitment_vehicle` (`vehicle_id`),
  CONSTRAINT `part_fitment_ibfk_1` FOREIGN KEY (`part_id`) REFERENCES `part` (`id`),
  CONSTRAINT `part_fitment_ibfk_2` FOREIGN KEY (`vehicle_id`) REFERENCES `vehicle` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `part_fitment`
--

LOCK TABLES `part_fitment` WRITE;
/*!40000 ALTER TABLE `part_fitment` DISABLE KEYS */;
INSERT INTO `part_fitment` VALUES (1,1,1,'1.8L / 2.0L front'),(2,1,2,'2.0L front'),(3,1,3,'All trims'),(4,1,7,'2.5L front'),(5,2,1,'Rear'),(6,2,2,'Rear'),(7,2,3,'Rear'),(8,2,7,'Rear'),(9,3,3,'Sport package'),(10,3,7,'Sport package'),(11,3,5,'Performance trim'),(12,4,1,'Front rotor'),(13,4,2,'Front rotor'),(14,5,1,'Rear rotor'),(15,5,2,'Rear rotor'),(16,6,1,'Engine'),(17,6,2,'Engine'),(18,6,3,'Engine'),(19,7,4,'Cabin'),(20,7,8,'Cabin'),(21,8,1,'H11 low beam'),(22,8,3,'H11 low beam'),(23,9,5,'H7 low beam'),(24,9,6,'H7 truck'),(25,10,4,'Front suspension'),(26,10,7,'Front suspension'),(27,11,3,'Standard battery'),(28,11,8,'Standard battery'),(29,12,3,'Hydraulic system'),(30,12,7,'Hydraulic system');
/*!40000 ALTER TABLE `part_fitment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `supplier`
--

DROP TABLE IF EXISTS `supplier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `supplier`
--

LOCK TABLES `supplier` WRITE;
/*!40000 ALTER TABLE `supplier` DISABLE KEYS */;
INSERT INTO `supplier` VALUES (2,'AutoHub'),(1,'BestSupply'),(4,'GlobalParts'),(3,'PartsNow');
/*!40000 ALTER TABLE `supplier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_catalog`
--

DROP TABLE IF EXISTS `v_catalog`;
/*!50001 DROP VIEW IF EXISTS `v_catalog`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_catalog` AS SELECT 
 1 AS `id`,
 1 AS `part_no`,
 1 AS `part_name`,
 1 AS `brand`,
 1 AS `category`,
 1 AS `min_price`,
 1 AS `total_stock`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `vehicle`
--

DROP TABLE IF EXISTS `vehicle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehicle` (
  `id` int NOT NULL AUTO_INCREMENT,
  `make` varchar(80) NOT NULL,
  `model` varchar(80) NOT NULL,
  `year_from` smallint NOT NULL,
  `year_to` smallint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `eu_vehicle` (`make`,`model`,`year_from`,`year_to`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehicle`
--

LOCK TABLES `vehicle` WRITE;
/*!40000 ALTER TABLE `vehicle` DISABLE KEYS */;
INSERT INTO `vehicle` VALUES (6,'Ford','F-150',2019,2023),(5,'Ford','Focus',2017,2019),(3,'Honda','Civic',2019,2022),(4,'Honda','CR-V',2018,2021),(8,'Nissan','Altima',2018,2021),(7,'Toyota','Camry',2018,2022),(1,'Toyota','Corolla',2018,2020),(2,'Toyota','Corolla',2021,2023);
/*!40000 ALTER TABLE `vehicle` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `warehouse`
--

DROP TABLE IF EXISTS `warehouse`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `warehouse` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  `city` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `warehouse`
--

LOCK TABLES `warehouse` WRITE;
/*!40000 ALTER TABLE `warehouse` DISABLE KEYS */;
INSERT INTO `warehouse` VALUES (1,'WH-East','New York'),(2,'WH-West','Los Angeles'),(3,'WH-Central','Chicago');
/*!40000 ALTER TABLE `warehouse` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `v_catalog`
--

/*!50001 DROP VIEW IF EXISTS `v_catalog`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_catalog` AS select `p`.`id` AS `id`,`p`.`part_no` AS `part_no`,`p`.`name` AS `part_name`,`b`.`name` AS `brand`,`c`.`name` AS `category`,min(`i`.`unit_price`) AS `min_price`,coalesce(sum(`i`.`qty`),0) AS `total_stock` from (((`part` `p` join `brand` `b` on((`b`.`id` = `p`.`brand_id`))) join `category` `c` on((`c`.`id` = `p`.`category_id`))) left join `inventory` `i` on((`i`.`part_id` = `p`.`id`))) group by `p`.`id`,`p`.`part_no`,`p`.`name`,`b`.`name`,`c`.`name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-26 17:15:49
