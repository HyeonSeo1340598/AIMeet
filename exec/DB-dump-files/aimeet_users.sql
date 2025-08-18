-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: aimeet
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` bigint NOT NULL AUTO_INCREMENT,
  `provider_id` varchar(100) NOT NULL COMMENT '제공자에서 받은 고유 ID',
  `email` varchar(255) NOT NULL,
  `nickname` varchar(50) NOT NULL COMMENT '사용자 별명',
  `gender` enum('MALE','FEMALE') DEFAULT NULL COMMENT '성별 (남성, 여성)',
  `birth` date DEFAULT NULL COMMENT '생년월일',
  `profile_image` varchar(500) DEFAULT NULL COMMENT '프로필 이미지 URL',
  `is_del` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'google_1','user1@gmail.com','김철수','MALE','1990-01-15','https://example.com/profile1.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(2,'google_2','user2@gmail.com','이영희','FEMALE','1992-03-20','https://example.com/profile2.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(3,'google_3','user3@gmail.com','박민수','MALE','1988-07-10','https://example.com/profile3.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(4,'google_4','user4@gmail.com','정다운','FEMALE','1995-11-25','https://example.com/profile4.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(5,'google_5','user5@gmail.com','강지훈','MALE','1993-09-05','https://example.com/profile5.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(6,'google_6','user6@gmail.com','윤서연','FEMALE','1991-04-30','https://example.com/profile6.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(7,'google_7','user7@gmail.com','임현우','MALE','1994-12-15','https://example.com/profile7.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(8,'google_8','user8@gmail.com','한미라','FEMALE','1989-06-20','https://example.com/profile8.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(9,'google_9','user9@gmail.com','송재민','MALE','1996-02-28','https://example.com/profile9.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(10,'google_10','user10@gmail.com','조은영','FEMALE','1987-08-12','https://example.com/profile10.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(11,'google_11','user11@gmail.com','백승호','MALE','1992-10-08','https://example.com/profile11.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(12,'google_12','user12@gmail.com','신지은','FEMALE','1993-05-17','https://example.com/profile12.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(13,'google_13','user13@gmail.com','권도현','MALE','1990-03-22','https://example.com/profile13.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(14,'google_14','user14@gmail.com','황수민','FEMALE','1994-09-14','https://example.com/profile14.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(15,'google_15','user15@gmail.com','류준호','MALE','1991-07-29','https://example.com/profile15.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(16,'google_16','user16@gmail.com','문예진','FEMALE','1988-12-03','https://example.com/profile16.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(17,'google_17','user17@gmail.com','양현석','MALE','1995-01-19','https://example.com/profile17.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(18,'google_18','user18@gmail.com','최유라','FEMALE','1993-11-11','https://example.com/profile18.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(19,'google_19','user19@gmail.com','장민준','MALE','1989-04-25','https://example.com/profile19.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27'),(20,'google_20','user20@gmail.com','구혜원','FEMALE','1996-08-07','https://example.com/profile20.jpg',0,'2025-08-17 23:33:27','2025-08-17 23:33:27');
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

-- Dump completed on 2025-08-18  8:35:05
