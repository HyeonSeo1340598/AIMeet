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
-- Table structure for table `meeting`
--

DROP TABLE IF EXISTS `meeting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meeting` (
  `meeting_id` bigint NOT NULL AUTO_INCREMENT,
  `creator_id` bigint NOT NULL COMMENT '회의 생성한 user_id',
  `team_id` bigint NOT NULL COMMENT '회의가 속한 그룹 ID',
  `title` varchar(200) NOT NULL COMMENT '회의 제목',
  `is_recording` tinyint(1) NOT NULL DEFAULT '0' COMMENT '녹음 여부',
  `start_time` timestamp NOT NULL COMMENT '회의 시작 시간',
  `end_time` timestamp NOT NULL COMMENT '회의 종료 시간',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '회의 등록 시간',
  `summary` text COMMENT '회의 요약 내용',
  `meeting_status` enum('SCHEDULED','OPEN','CLOSED') NOT NULL DEFAULT 'SCHEDULED' COMMENT '회의 상태',
  PRIMARY KEY (`meeting_id`),
  KEY `team_id` (`team_id`),
  KEY `creator_id` (`creator_id`),
  CONSTRAINT `meeting_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `teams` (`team_id`) ON DELETE CASCADE,
  CONSTRAINT `meeting_ibfk_2` FOREIGN KEY (`creator_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meeting`
--

LOCK TABLES `meeting` WRITE;
/*!40000 ALTER TABLE `meeting` DISABLE KEYS */;
INSERT INTO `meeting` VALUES (1,1,1,'주말 회의',0,'2025-07-22 01:00:00','2025-07-22 02:00:00','2025-07-20 02:00:00',NULL,'CLOSED'),(2,2,1,'스프링 부트 학습',0,'2025-07-23 05:00:00','2025-07-23 06:30:00','2025-07-21 00:00:00',NULL,'CLOSED'),(3,3,1,'JPA 실습',0,'2025-07-24 07:00:00','2025-07-24 08:00:00','2025-07-22 01:00:00',NULL,'CLOSED'),(4,5,2,'사진 촬영 기법',0,'2025-07-25 04:00:00','2025-07-25 05:30:00','2025-07-23 06:00:00',NULL,'SCHEDULED'),(5,11,2,'편집 소프트웨어 학습',0,'2025-07-26 01:00:00','2025-07-26 02:30:00','2025-07-24 07:00:00',NULL,'SCHEDULED'),(6,9,3,'프로젝트 기획 회의',0,'2025-07-27 00:00:00','2025-07-27 01:30:00','2025-07-25 05:00:00',NULL,'SCHEDULED'),(7,19,3,'개발 환경 설정',0,'2025-07-28 06:00:00','2025-07-28 07:00:00','2025-07-26 02:00:00',NULL,'SCHEDULED');
/*!40000 ALTER TABLE `meeting` ENABLE KEYS */;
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
