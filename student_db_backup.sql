-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: student_db
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `subject` varchar(30) DEFAULT NULL,
  `marks` int DEFAULT NULL,
  `roll_no` int DEFAULT NULL,
  `department` varchar(30) DEFAULT NULL,
  `year` int DEFAULT NULL,
  `section` char(1) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `attendance` decimal(5,2) DEFAULT NULL,
  `internal_marks` int DEFAULT NULL,
  `external_marks` int DEFAULT NULL,
  `total_marks` int DEFAULT NULL,
  `grade` char(2) DEFAULT NULL,
  `result` varchar(10) DEFAULT NULL,
  `city` varchar(30) DEFAULT NULL,
  `state` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roll_no` (`roll_no`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (1,'Student1','DSA',78,101,'CSE',2,'A','Male',19,'s1@mail.com','9000000001',85.50,25,53,78,'B+','Pass','Pune','Maharashtra'),(2,'Student2','DSA',88,102,'CSE',2,'A','Female',20,'s2@mail.com','9000000002',90.00,28,60,88,'A','Pass','Mumbai','Maharashtra'),(3,'Student3','DSA',67,103,'CSE',2,'A','Male',19,'s3@mail.com','9000000003',75.00,22,45,67,'B','Pass','Nagpur','Maharashtra'),(4,'Student4','DSA',92,104,'CSE',2,'A','Female',20,'s4@mail.com','9000000004',95.00,30,62,92,'A+','Pass','Delhi','Delhi'),(5,'Student5','DSA',55,105,'CSE',2,'A','Male',21,'s5@mail.com','9000000005',60.00,20,35,55,'C','Pass','Jaipur','Rajasthan'),(6,'Student6','DSA',48,106,'CSE',2,'B','Male',20,'s6@mail.com','9000000006',55.00,18,30,48,'D','Fail','Bhopal','MP'),(7,'Student7','DSA',73,107,'CSE',2,'B','Female',19,'s7@mail.com','9000000007',82.00,24,49,73,'B+','Pass','Indore','MP'),(8,'Student8','DSA',81,108,'CSE',2,'B','Male',20,'s8@mail.com','9000000008',88.00,26,55,81,'A','Pass','Surat','Gujarat'),(9,'Student9','DSA',90,109,'CSE',2,'B','Female',21,'s9@mail.com','9000000009',92.00,29,61,90,'A+','Pass','Ahmedabad','Gujarat'),(10,'Student10','DSA',62,110,'CSE',2,'B','Male',20,'s10@mail.com','9000000010',70.00,21,41,62,'B','Pass','Vadodara','Gujarat'),(11,'Student11','DSA',77,111,'IT',3,'A','Male',21,'s11@mail.com','9000000011',85.00,25,52,77,'B+','Pass','Chennai','TN'),(12,'Student12','DSA',84,112,'IT',3,'A','Female',22,'s12@mail.com','9000000012',89.00,27,57,84,'A','Pass','Coimbatore','TN'),(13,'Student13','DSA',69,113,'IT',3,'A','Male',21,'s13@mail.com','9000000013',78.00,23,46,69,'B','Pass','Madurai','TN'),(14,'Student14','DSA',91,114,'IT',3,'A','Female',22,'s14@mail.com','9000000014',94.00,30,61,91,'A+','Pass','Trichy','TN'),(15,'Student15','DSA',58,115,'IT',3,'A','Male',23,'s15@mail.com','9000000015',65.00,20,38,58,'C','Pass','Salem','TN'),(16,'Student16','DSA',45,116,'ECE',1,'A','Male',18,'s16@mail.com','9000000016',50.00,18,27,45,'D','Fail','Kochi','Kerala'),(17,'Student17','DSA',72,117,'ECE',1,'A','Female',18,'s17@mail.com','9000000017',80.00,24,48,72,'B+','Pass','Trivandrum','Kerala'),(18,'Student18','DSA',86,118,'ECE',1,'A','Male',19,'s18@mail.com','9000000018',90.00,28,58,86,'A','Pass','Kollam','Kerala'),(19,'Student19','DSA',94,119,'ECE',1,'A','Female',19,'s19@mail.com','9000000019',96.00,30,64,94,'A+','Pass','Thrissur','Kerala'),(20,'Student20','DSA',66,120,'ECE',1,'A','Male',18,'s20@mail.com','9000000020',74.00,22,44,66,'B','Pass','Calicut','Kerala'),(21,'Student21','DSA',71,121,'ME',4,'A','Male',22,'s21@mail.com','9000000021',80.00,24,47,71,'B+','Pass','Patna','Bihar'),(22,'Student22','DSA',83,122,'ME',4,'A','Female',23,'s22@mail.com','9000000022',88.00,27,56,83,'A','Pass','Gaya','Bihar'),(23,'Student23','DSA',59,123,'ME',4,'A','Male',22,'s23@mail.com','9000000023',68.00,20,39,59,'C','Pass','Ranchi','Jharkhand'),(24,'Student24','DSA',47,124,'ME',4,'A','Female',23,'s24@mail.com','9000000024',55.00,18,29,47,'D','Fail','Dhanbad','Jharkhand'),(25,'Student25','DSA',89,125,'ME',4,'A','Male',22,'s25@mail.com','9000000025',92.00,29,60,89,'A','Pass','Jamshedpur','Jharkhand');
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-31 13:54:55
