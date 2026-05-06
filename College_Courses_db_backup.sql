-- Host: localhost    Database: College_Courses_db
-- ------------------------------------------------------
-- Server version	8.0.45-0ubuntu0.24.04.1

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
-- Table structure for table `Admins`
--

DROP TABLE IF EXISTS `Admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Admins` (
  `AdminID` int NOT NULL AUTO_INCREMENT,
  `AdminFirstName` varchar(50) NOT NULL,
  `AdminLastName` varchar(50) NOT NULL,
  `AdminEmail` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`AdminID`),
  UNIQUE KEY `AdminEmail` (`AdminEmail`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Admins`
--

LOCK TABLES `Admins` WRITE;
/*!40000 ALTER TABLE `Admins` DISABLE KEYS */;
INSERT INTO `Admins` VALUES (1,'Brian','Doe','Brian_Doe@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(2,'John','Malone','John_Malone@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(3,'Jenny','Kratz','Jenny_Kratz@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20');
/*!40000 ALTER TABLE `Admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `CourseAvailability`
--

DROP TABLE IF EXISTS `CourseAvailability`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CourseAvailability` (
  `CourseAvailabilityID` int NOT NULL AUTO_INCREMENT,
  `AdminID` int NOT NULL,
  `DepartmentID` int NOT NULL,
  `CourseID` int NOT NULL,
  `Semester` varchar(10) NOT NULL,
  `AcademicYear` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`CourseAvailabilityID`),
  UNIQUE KEY `CourseID` (`CourseID`,`Semester`,`AcademicYear`),
  KEY `AdminID` (`AdminID`),
  KEY `DepartmentID` (`DepartmentID`),
  CONSTRAINT `CourseAvailability_ibfk_1` FOREIGN KEY (`AdminID`) REFERENCES `Admins` (`AdminID`),
  CONSTRAINT `CourseAvailability_ibfk_2` FOREIGN KEY (`DepartmentID`) REFERENCES `Departments` (`DepartmentID`),
  CONSTRAINT `CourseAvailability_ibfk_3` FOREIGN KEY (`CourseID`) REFERENCES `Courses` (`CourseID`),
  CONSTRAINT `FallSpringOrSummerSemester` CHECK (((`Semester` = _latin1'Fall') or (`Semester` = _latin1'Spring') or (`Semester` = _latin1'Summer'))),
  CONSTRAINT `YearsAvailability` CHECK (((`AcademicYear` >= 2024) and (`AcademicYear` <= 2026)))
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CourseAvailability`
--

LOCK TABLES `CourseAvailability` WRITE;
/*!40000 ALTER TABLE `CourseAvailability` DISABLE KEYS */;
INSERT INTO `CourseAvailability` VALUES (1,1,1,1,'Fall',2024,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(2,1,1,2,'Spring',2026,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(3,2,9,3,'Fall',2026,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(4,2,9,4,'Summer',2025,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(5,1,4,5,'Spring',2025,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(6,1,4,6,'Summer',2024,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(7,1,7,7,'Fall',2026,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(8,1,7,8,'Spring',2026,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(9,2,12,9,'Fall',2024,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(10,2,8,10,'Summer',2025,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(11,1,5,11,'Spring',2026,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(12,1,5,12,'Fall',2024,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(13,2,14,13,'Fall',2025,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(14,3,19,14,'Spring',2024,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(15,1,2,15,'Fall',2026,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(16,2,10,16,'Fall',2026,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(17,2,11,17,'Spring',2025,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(18,2,13,18,'Spring',2025,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(19,3,18,19,'Spring',2026,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(20,3,21,20,'Fall',2026,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(21,1,6,21,'Summer',2024,'2026-05-01 18:02:20','2026-05-01 18:02:20');
/*!40000 ALTER TABLE `CourseAvailability` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Courses`
--

DROP TABLE IF EXISTS `Courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Courses` (
  `CourseID` int NOT NULL AUTO_INCREMENT,
  `CourseName` varchar(50) NOT NULL,
  `CourseCode` varchar(7) NOT NULL,
  `CourseType` varchar(10) NOT NULL,
  `MaxEnrollment` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`CourseID`),
  UNIQUE KEY `CourseCode` (`CourseCode`),
  CONSTRAINT `EnrollmentNumberLimit` CHECK (((`MaxEnrollment` >= 20) and (`MaxEnrollment` <= 50))),
  CONSTRAINT `MandatoryOrElective` CHECK ((`CourseType` in (_latin1'Core',_latin1'Elective')))
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Courses`
--

LOCK TABLES `Courses` WRITE;
/*!40000 ALTER TABLE `Courses` DISABLE KEYS */;
INSERT INTO `Courses` VALUES (1,'Fundamentals of Nursing','NUR101','Core',50,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(2,'Patient Care Ethics','NUR222','Elective',35,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(3,'Calculus I','MAT151','Core',50,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(4,'Differential Geometry','MAT312','Elective',45,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(5,'Introduction to Business','BUS101','Core',50,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(6,'Marketing Management','BUS242','Elective',30,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(7,'Constitutional Law','LAW151','Core',50,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(8,'Criminal Procedure','LAW251','Core',45,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(9,'Organic Chemistry','CHM201','Core',50,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(10,'Landscape Architecture','ARC422','Elective',25,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(11,'Oncology Treatments','MED243','Elective',40,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(12,'Human Anatomy II','MED251','Core',50,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(13,'Epistemology','PHI211','Core',40,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(14,'Creative Writing','ENL151','Core',50,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(15,'Environmental Engineering','ENG301','Core',50,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(16,'Quantum Mechanics','PHY401','Core',50,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(17,'Cell Biology','BIO221','Core',45,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(18,'Medieval Europe','HIS354','Elective',20,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(19,'Research Methods in Criminology','CRI451','Core',50,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(20,'Irrigation and Water Management','AGR351','Core',45,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(21,'Public Speaking','COM252','Elective',20,'2026-05-01 18:02:20','2026-05-01 18:02:20');
/*!40000 ALTER TABLE `Courses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Departments`
--

DROP TABLE IF EXISTS `Departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Departments` (
  `DepartmentID` int NOT NULL AUTO_INCREMENT,
  `FacultyName` varchar(50) NOT NULL,
  `DepartmentCode` varchar(3) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`DepartmentID`),
  UNIQUE KEY `FacultyName` (`FacultyName`),
  UNIQUE KEY `DepartmentCode` (`DepartmentCode`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Departments`
--

LOCK TABLES `Departments` WRITE;
/*!40000 ALTER TABLE `Departments` DISABLE KEYS */;
INSERT INTO `Departments` VALUES (1,'Nursing','NUR','2026-05-01 18:02:20','2026-05-01 18:02:20'),(2,'Engineering','ENG','2026-05-01 18:02:20','2026-05-01 18:02:20'),(3,'Social Sciences','SS','2026-05-01 18:02:20','2026-05-01 18:02:20'),(4,'Business','BUS','2026-05-01 18:02:20','2026-05-01 18:02:20'),(5,'Medicine','MED','2026-05-01 18:02:20','2026-05-01 18:02:20'),(6,'Communications','COM','2026-05-01 18:02:20','2026-05-01 18:02:20'),(7,'Law','LAW','2026-05-01 18:02:20','2026-05-01 18:02:20'),(8,'Architecture','ARC','2026-05-01 18:02:20','2026-05-01 18:02:20'),(9,'Mathematics','MAT','2026-05-01 18:02:20','2026-05-01 18:02:20'),(10,'Physics','PHY','2026-05-01 18:02:20','2026-05-01 18:02:20'),(11,'Biology','BIO','2026-05-01 18:02:20','2026-05-01 18:02:20'),(12,'Chemistry','CHM','2026-05-01 18:02:20','2026-05-01 18:02:20'),(13,'History','HIS','2026-05-01 18:02:20','2026-05-01 18:02:20'),(14,'Philosophy','PHI','2026-05-01 18:02:20','2026-05-01 18:02:20'),(15,'Arts','ART','2026-05-01 18:02:20','2026-05-01 18:02:20'),(16,'Theology','THE','2026-05-01 18:02:20','2026-05-01 18:02:20'),(17,'Political Sciences','POL','2026-05-01 18:02:20','2026-05-01 18:02:20'),(18,'Criminology','CRI','2026-05-01 18:02:20','2026-05-01 18:02:20'),(19,'English Literature','ENL','2026-05-01 18:02:20','2026-05-01 18:02:20'),(20,'Education','EDU','2026-05-01 18:02:20','2026-05-01 18:02:20'),(21,'Agriculture','AGR','2026-05-01 18:02:20','2026-05-01 18:02:20');
/*!40000 ALTER TABLE `Departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `StudentEnrollments`
--

DROP TABLE IF EXISTS `StudentEnrollments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `StudentEnrollments` (
  `StudentID` int NOT NULL,
  `CourseAvailabilityID` int NOT NULL,
  `Grade` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`StudentID`,`CourseAvailabilityID`),
  KEY `CourseAvailabilityID` (`CourseAvailabilityID`),
  CONSTRAINT `StudentEnrollments_ibfk_1` FOREIGN KEY (`StudentID`) REFERENCES `Students` (`StudentID`) ON DELETE CASCADE,
  CONSTRAINT `StudentEnrollments_ibfk_2` FOREIGN KEY (`CourseAvailabilityID`) REFERENCES `CourseAvailability` (`CourseAvailabilityID`),
  CONSTRAINT `StudentEnrollments_chk_1` CHECK ((`Grade` between 0 and 100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `StudentEnrollments`
--

LOCK TABLES `StudentEnrollments` WRITE;
/*!40000 ALTER TABLE `StudentEnrollments` DISABLE KEYS */;
INSERT INTO `StudentEnrollments` VALUES (1,1,95,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(1,2,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(1,18,45,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(2,5,69,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(2,6,73,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(2,21,89,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(3,4,99,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(3,12,43,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(3,13,54,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(4,6,78,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(4,7,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(4,8,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(5,9,67,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(5,13,88,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(5,17,47,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(6,18,70,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(6,19,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(6,21,94,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(7,13,44,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(7,14,66,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(7,21,82,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(8,4,32,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(8,20,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(8,21,56,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(9,3,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(9,4,53,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(9,16,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(10,1,87,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(10,2,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(10,14,97,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(11,5,87,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(11,6,74,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(11,15,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(12,11,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(12,14,62,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(12,19,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(13,1,49,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(13,2,61,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(13,3,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(14,15,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(14,16,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(14,21,77,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(15,3,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(15,4,47,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(15,9,56,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(16,6,96,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(16,7,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(16,8,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(17,3,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(17,9,69,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(17,17,45,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(18,3,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(18,10,78,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(18,21,84,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(19,2,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(19,11,NULL,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(19,12,44,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(20,6,77,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(20,13,75,'2026-05-01 18:02:20','2026-05-01 18:02:20'),(20,14,86,'2026-05-01 18:02:20','2026-05-01 18:02:20');
/*!40000 ALTER TABLE `StudentEnrollments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `StudentResults`
--

DROP TABLE IF EXISTS `StudentResults`;
/*!50001 DROP VIEW IF EXISTS `StudentResults`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `StudentResults` AS SELECT 
 1 AS `StudentID`,
 1 AS `CourseAvailabilityID`,
 1 AS `Grade`,
 1 AS `Result`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Students`
--

DROP TABLE IF EXISTS `Students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Students` (
  `StudentID` int NOT NULL AUTO_INCREMENT,
  `StudentFirstName` varchar(50) NOT NULL,
  `StudentLastName` varchar(50) NOT NULL,
  `StudentEmail` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`StudentID`),
  UNIQUE KEY `StudentEmail` (`StudentEmail`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Students`
--

LOCK TABLES `Students` WRITE;
/*!40000 ALTER TABLE `Students` DISABLE KEYS */;
INSERT INTO `Students` VALUES (1,'Christian','Garriga','Christian_Garriga@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(2,'Daniel','Herard','Daniel_Herard@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(3,'Eve','Sandler','Eve_Sandler@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(4,'Persila','Steinfeld','Persila_Steinfeld@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(5,'Anastasia','Lewis','Anastasia_Lewis@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(6,'Mackenzie','Goldhart','Mackenzie_Goldhart@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(7,'Dean','Breuning','Dean_Breauning@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(8,'Sophia','Vergara','Sophia_Vergara@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(9,'John','Dillon','John_Dillon@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(10,'Lea','Schramm','Lea_Schramm@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(11,'Felicia','Augustine','Felicia_Augustine@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(12,'Jason','Danis','Jason_Danis@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(13,'Zachary','Caspar','Zachary_Caspar@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(14,'Carlos','Acosta','Carlos_Acosta@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(15,'Carole','Demontigny','Carole_Demontigny@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(16,'Kyra','Rosato','Kyra_Rosato@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(17,'Joshua','Campsall','Joshua_Campsall@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(18,'Myriam','Audet','Myriam_Audet@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(19,'Enrique','Gonzales','Enrique_Gonzales@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(20,'Sasha','Nikitin','Sasha_Nikitin@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20');
/*!40000 ALTER TABLE `Students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `TeacherCourses`
--

DROP TABLE IF EXISTS `TeacherCourses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TeacherCourses` (
  `TeacherID` int NOT NULL,
  `CourseAvailabilityID` int NOT NULL,
  `AcademicRole` varchar(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`TeacherID`,`CourseAvailabilityID`),
  KEY `CourseAvailabilityID` (`CourseAvailabilityID`),
  CONSTRAINT `TeacherCourses_ibfk_1` FOREIGN KEY (`TeacherID`) REFERENCES `Teachers` (`TeacherID`),
  CONSTRAINT `TeacherCourses_ibfk_2` FOREIGN KEY (`CourseAvailabilityID`) REFERENCES `CourseAvailability` (`CourseAvailabilityID`),
  CONSTRAINT `chk_teacher_role` CHECK ((`AcademicRole` in (_latin1'Lecturer',_latin1'Assistant',_latin1'Coordinator')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `TeacherCourses`
--

LOCK TABLES `TeacherCourses` WRITE;
/*!40000 ALTER TABLE `TeacherCourses` DISABLE KEYS */;
INSERT INTO `TeacherCourses` VALUES (1,5,'Coordinator','2026-05-01 18:02:20','2026-05-01 18:02:20'),(1,6,'Assistant','2026-05-01 18:02:20','2026-05-01 18:02:20'),(1,21,'Lecturer','2026-05-01 18:02:20','2026-05-01 18:02:20'),(2,3,'Assistant','2026-05-01 18:02:20','2026-05-01 18:02:20'),(2,4,'Lecturer','2026-05-01 18:02:20','2026-05-01 18:02:20'),(2,16,'Coordinator','2026-05-01 18:02:20','2026-05-01 18:02:20'),(3,13,'Coordinator','2026-05-01 18:02:20','2026-05-01 18:02:20'),(3,14,'Assistant','2026-05-01 18:02:20','2026-05-01 18:02:20'),(3,18,'Lecturer','2026-05-01 18:02:20','2026-05-01 18:02:20'),(4,7,'Lecturer','2026-05-01 18:02:20','2026-05-01 18:02:20'),(4,8,'Lecturer','2026-05-01 18:02:20','2026-05-01 18:02:20'),(4,15,'Assistant','2026-05-01 18:02:20','2026-05-01 18:02:20'),(5,11,'Assistant','2026-05-01 18:02:20','2026-05-01 18:02:20'),(5,12,'Lecturer','2026-05-01 18:02:20','2026-05-01 18:02:20'),(5,20,'Coordinator','2026-05-01 18:02:20','2026-05-01 18:02:20'),(6,1,'Lecturer','2026-05-01 18:02:20','2026-05-01 18:02:20'),(6,2,'Assistant','2026-05-01 18:02:20','2026-05-01 18:02:20'),(6,17,'Coordinator','2026-05-01 18:02:20','2026-05-01 18:02:20'),(7,9,'Coordinator','2026-05-01 18:02:20','2026-05-01 18:02:20'),(7,10,'Lecturer','2026-05-01 18:02:20','2026-05-01 18:02:20'),(7,19,'Assistant','2026-05-01 18:02:20','2026-05-01 18:02:20');
/*!40000 ALTER TABLE `TeacherCourses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Teachers`
--

DROP TABLE IF EXISTS `Teachers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Teachers` (
  `TeacherID` int NOT NULL AUTO_INCREMENT,
  `TeacherFirstName` varchar(50) NOT NULL,
  `TeacherLastName` varchar(50) NOT NULL,
  `TeacherEmail` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`TeacherID`),
  UNIQUE KEY `TeacherEmail` (`TeacherEmail`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Teachers`
--

LOCK TABLES `Teachers` WRITE;
/*!40000 ALTER TABLE `Teachers` DISABLE KEYS */;
INSERT INTO `Teachers` VALUES (1,'Katie','Lainster','Katie_Lainster@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(2,'George','Orwell','George_Orwell@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(3,'Ryan','Boyd','Ryan_Boyd@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(4,'Sadie','Graham','Sadie_Graham@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(5,'Kimberly','Clark','Kimberly_Clark@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(6,'Meridith','Lortie','Meridith_Lortie@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20'),(7,'Michael','Daza','Michael_Daza@uOttawa.edu','2026-05-01 18:02:20','2026-05-01 18:02:20');
/*!40000 ALTER TABLE `Teachers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `StudentResults`
--

/*!50001 DROP VIEW IF EXISTS `StudentResults`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = latin1 */;
/*!50001 SET character_set_results     = latin1 */;
/*!50001 SET collation_connection      = latin1_swedish_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `StudentResults` AS select `StudentEnrollments`.`StudentID` AS `StudentID`,`StudentEnrollments`.`CourseAvailabilityID` AS `CourseAvailabilityID`,`StudentEnrollments`.`Grade` AS `Grade`,(case when (`StudentEnrollments`.`Grade` is null) then 'Pending' when (`StudentEnrollments`.`Grade` >= 50) then 'Pass' else 'Fail' end) AS `Result` from `StudentEnrollments` */;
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

-- Dump completed on 2026-05-01 18:02:24
