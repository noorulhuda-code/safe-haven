-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: safehaven
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `contact_messages`
--

DROP TABLE IF EXISTS `contact_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `message` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_messages`
--

LOCK TABLES `contact_messages` WRITE;
/*!40000 ALTER TABLE `contact_messages` DISABLE KEYS */;
INSERT INTO `contact_messages` VALUES (1,'noor','noor@gmail.com','03441986828','hey!','2025-08-22 17:07:36'),(2,'Alina','noor@gmail.com','03441986828','byeeeeeee','2025-08-22 17:19:15'),(3,'Alina','noor@gmail.com','03441986828','byeeeeeee','2025-08-23 05:33:00'),(4,'Ali','ali@mail.com','123456','Hello','2025-08-23 07:05:56'),(5,'Ali','ali@mail.com','123456','Hello','2025-08-23 07:12:29'),(6,'zoee','zoha18@gmail.com','03114075232','qwertyuioplkjhgfds','2025-08-23 07:42:40'),(7,'noor','umaira@gmail.com','03441986828','sdfgj','2025-08-23 07:58:41');
/*!40000 ALTER TABLE `contact_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donation_centers`
--

DROP TABLE IF EXISTS `donation_centers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donation_centers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `location` varchar(200) DEFAULT NULL,
  `contact` varchar(100) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `description` text,
  `verified` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donation_centers`
--

LOCK TABLES `donation_centers` WRITE;
/*!40000 ALTER TABLE `donation_centers` DISABLE KEYS */;
INSERT INTO `donation_centers` VALUES (1,'Edhi Donation Center','Karachi','Ms. Fatima','03019876543','edhi@example.com','Main donation center handling food and medicine donations.',1,'2025-08-22 11:48:27');
/*!40000 ALTER TABLE `donation_centers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donations`
--

DROP TABLE IF EXISTS `donations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `donor_name` varchar(100) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `donate_where` enum('donation','orphanages') DEFAULT 'donation',
  `method` enum('bank','easypaisa','jazzcash') DEFAULT 'jazzcash',
  `account_details` varchar(255) DEFAULT NULL,
  `message` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_donations_user` (`user_id`),
  CONSTRAINT `fk_donations_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donations`
--

LOCK TABLES `donations` WRITE;
/*!40000 ALTER TABLE `donations` DISABLE KEYS */;
INSERT INTO `donations` VALUES (1,2,'irshad User','123456789','irshad@gamil.com',100.00,'donation','jazzcash','1234-5678-9012','Helping the cause!','2025-08-25 20:38:00'),(2,12,'maheer','03441986828','maheer@gmail.com',100.00,'donation','easypaisa','23578','wty','2025-08-27 16:24:42'),(13,12,'maheer','03441986828','maheer@gmail.com',122.00,'donation','jazzcash','1234567890','why?','2025-08-28 10:09:03');
/*!40000 ALTER TABLE `donations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `newsletter_subscribers`
--

DROP TABLE IF EXISTS `newsletter_subscribers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `newsletter_subscribers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `subscribed_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `newsletter_subscribers`
--

LOCK TABLES `newsletter_subscribers` WRITE;
/*!40000 ALTER TABLE `newsletter_subscribers` DISABLE KEYS */;
INSERT INTO `newsletter_subscribers` VALUES (1,'umaira@gmail.com','2025-08-23 08:09:11'),(2,'noorulhuda2229@gmail.com','2025-08-24 12:52:43');
/*!40000 ALTER TABLE `newsletter_subscribers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `organizations`
--

DROP TABLE IF EXISTS `organizations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `organizations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role` enum('orphanage','donation') NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `address` text NOT NULL,
  `password` varchar(255) NOT NULL,
  `reg_no` varchar(100) DEFAULT NULL,
  `services` enum('shelter','education','healthcare','others') DEFAULT NULL,
  `donation_type` enum('money','food','clothes','books','others') DEFAULT NULL,
  `amount` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `organizations`
--

LOCK TABLES `organizations` WRITE;
/*!40000 ALTER TABLE `organizations` DISABLE KEYS */;
INSERT INTO `organizations` VALUES (1,'orphanage','Giving Tree','givingtree777@gmail.com','03086106882','Christian colony, Sialkot','$2b$10$rsuCuPPzJb0AQGR05EB1VOBLExv/XxpMZxJesov8J/FYtFros.wQu','234567890-=','education',NULL,NULL,'2025-08-25 09:21:53','2025-08-25 09:21:53'),(3,'orphanage','Giving Tree','givingtree123777@gmail.com','03086106882','Christian town, Sialkot','$2b$10$fMTQH/T4S5G0B0heLQTbyejcPHb3xUW2xOWWCvvJRu7LJLGX4Mxc.',NULL,NULL,NULL,NULL,'2025-08-25 09:31:30','2025-08-25 09:31:30'),(4,'orphanage','coin','coiin@gmail.com','03441986828','sialkot','$2b$10$L.ugV4Wr49FS0yjKNaYDBuS8reNhdoFl7G.pKrOFuWh4Np.h8sllu',NULL,NULL,NULL,NULL,'2025-08-25 10:04:57','2025-08-25 10:04:57'),(5,'orphanage','fill','fill@gmail.com','1234567890-','qwertyuiop','$2b$10$meA.x5hL2FJYOiWQGoKNReUfNFgusNiMmL5fkSpU9Ncbnt4lfkKPq',NULL,NULL,NULL,NULL,'2025-08-25 15:15:49','2025-08-25 15:15:49'),(6,'orphanage','noor','noor@gmail.com','03441986828','sialkot','$2b$10$tK0gKmJtlQo3NqxehgtUYuCHLcr.rjS5fDwhYSRiAvlhKqCGNq7ey',NULL,NULL,NULL,NULL,'2025-08-27 13:37:15','2025-08-27 13:37:15'),(7,'orphanage','sos children villlage','sos@gmail.com','03114075232','sialkot,pakistan','$2b$10$SwjmmWXHBySjOfTACj2oC.WgpVFVmBK374VLiOb9ildLmldtChuii',NULL,NULL,NULL,NULL,'2025-08-27 16:41:05','2025-08-27 16:41:05'),(9,'orphanage','sos children villlage','sos1@gmail.com','03114075232','sialkot,pakistan','$2b$10$fTtt6bxIrzFHGbC/kvgdROvd/kS2fHAL0AHxFHd5ABHheqJkcHgWW',NULL,NULL,NULL,NULL,'2025-08-27 16:43:19','2025-08-27 16:43:19');
/*!40000 ALTER TABLE `organizations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orphanage_needs`
--

DROP TABLE IF EXISTS `orphanage_needs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orphanage_needs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `orphanage_id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `quantity` varchar(255) DEFAULT NULL,
  `urgency` enum('urgent','medium','low') DEFAULT 'medium',
  `icon` varchar(100) DEFAULT 'bx-heart',
  `status` enum('active','fulfilled','inactive') DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_orphanage_needs_orphanage_id` (`orphanage_id`),
  KEY `idx_orphanage_needs_status` (`status`),
  CONSTRAINT `orphanage_needs_ibfk_1` FOREIGN KEY (`orphanage_id`) REFERENCES `orphanages` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orphanage_needs`
--

LOCK TABLES `orphanage_needs` WRITE;
/*!40000 ALTER TABLE `orphanage_needs` DISABLE KEYS */;
INSERT INTO `orphanage_needs` VALUES (1,1,'Winter Clothes','Children need warm clothes for the upcoming winter season. Sizes needed: 6-16 years.','50 items needed','urgent','bx-tshirt','active','2025-08-24 12:07:23','2025-08-24 12:07:23'),(2,1,'Educational Books','School textbooks and storybooks required for children education and development.','100 books needed','medium','bx-book','active','2025-08-24 12:07:23','2025-08-24 12:07:23'),(3,1,'Medical Supplies','First aid supplies and basic medications needed for the health clinic.','Monthly supply needed','urgent','bx-first-aid','active','2025-08-24 12:07:23','2025-08-24 12:07:23');
/*!40000 ALTER TABLE `orphanage_needs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orphanages`
--

DROP TABLE IF EXISTS `orphanages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orphanages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `location` varchar(200) DEFAULT NULL,
  `contact` varchar(100) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `description` text,
  `verified` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orphanages`
--

LOCK TABLES `orphanages` WRITE;
/*!40000 ALTER TABLE `orphanages` DISABLE KEYS */;
INSERT INTO `orphanages` VALUES (1,'SOS Children\'s Village','Karachi','Mr. Ahmed','03001234567','sos@example.com','Provides shelter and education for orphaned children.',1,'2025-08-22 11:46:38');
/*!40000 ALTER TABLE `orphanages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'iqra','iqra@gmail.com','$2b$10$QjnON1nM/1DUu5uyhjbAy.y9o8CK0mB4C3lZygsJpEOuxkwAv9IIm'),(2,'irshad','irshad@gmail.com','$2b$10$6YlIxmxI7n.RqK8QGLq/V.X80Zl1Ux6K5FHhplHa.BBUyxtmAYjXi'),(3,'Test User','testuser@example.com','$2b$10$qmFaxgV4o3tVnSMNOmg3K.H.ySw8ChgnvMZozDTBmbD7at9h8HnKi'),(9,'noor','noorulhuda2229@gmail.com','$2b$10$pXzOoAXJ1GN2ffxpYpi66uvJ38xguD/un/amiqbQReZq39SooEOQ2'),(12,'maheer','maheer@gmail.com','$2b$10$w.kiPCpIRpCSu0PnFVCtfOqMGSVXrUGmmTU0RGScloS/XLeRbfnpW');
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

-- Dump completed on 2025-08-29 22:03:25
