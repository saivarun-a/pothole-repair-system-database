-- MySQL dump 10.13  Distrib 8.0.31, for macos12 (x86_64)
--
-- Host: localhost    Database: pothole_repair_systsem
-- ------------------------------------------------------
-- Server version	8.0.32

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
-- Table structure for table `assigns`
--

DROP TABLE IF EXISTS `assigns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assigns` (
  `department_id` int NOT NULL,
  `engineer_id` int NOT NULL,
  PRIMARY KEY (`department_id`,`engineer_id`),
  KEY `engineer_id_idx` (`engineer_id`),
  CONSTRAINT `dpartment_id` FOREIGN KEY (`department_id`) REFERENCES `road_transportation_department` (`department_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `engineer_id` FOREIGN KEY (`engineer_id`) REFERENCES `engineer` (`engineer_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assigns`
--

LOCK TABLES `assigns` WRITE;
/*!40000 ALTER TABLE `assigns` DISABLE KEYS */;
INSERT INTO `assigns` VALUES (112,0),(385,8),(463,21),(826,25),(1042,26),(1162,28),(1273,36),(1963,39),(2044,64),(2589,76),(2692,108),(2961,183),(3239,199),(3294,242),(3346,259),(3508,262),(3572,273),(3586,287),(3875,288),(4036,323),(4076,329),(4344,359),(4404,379),(4541,397),(4806,410),(5579,447),(5618,467),(5649,497),(5734,538),(5840,570);
/*!40000 ALTER TABLE `assigns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contractor`
--

DROP TABLE IF EXISTS `contractor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contractor` (
  `company_id` int NOT NULL,
  `company_name` varchar(45) DEFAULT NULL,
  `supervisor_name` varchar(45) DEFAULT NULL,
  `office_address` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contractor`
--

LOCK TABLES `contractor` WRITE;
/*!40000 ALTER TABLE `contractor` DISABLE KEYS */;
INSERT INTO `contractor` VALUES (6,'Ernser-Reilly','vero','03596 Helena Rest\nJulietport, IL 28725'),(54,'Ratke-Roob','ea','07348 Hagenes Springs\nStammfort, KS 17037-005'),(120,'Dickinson-Wiza','omnis','71122 Walter Knoll Apt. 764\nNorth Tianna, HI '),(178,'Wehner LLC','expedita','7064 Milo Port Apt. 428\nMarksbury, MT 96902'),(199,'Kshlerin-Pacocha','suscipit','478 Sammie Ports\nNew Marjorie, RI 92371-5166'),(201,'Senger-Smitham','corrupti','513 Murazik Fords Apt. 313\nPort Marilyneport,'),(293,'Hahn-Stehr','eveniet','97267 Robel Port\nTressiebury, AR 54460'),(328,'Jacobi and Sons','repellendus','43924 Justine Path\nBradleyshire, OH 51030'),(345,'Wisozk and Sons','maiores','4961 Zieme Lane Suite 041\nNew Ravenland, MT 1'),(347,'Lehner-Botsford','ut','0957 O\'Keefe Neck\nEast Asahaven, IA 87067'),(553,'McLaughlin Group','commodi','36710 Heaven Forge Apt. 908\nLake Martina, LA '),(581,'Trantow, Streich and Hermann','velit','29161 Schoen Track Suite 785\nNew Helga, IL 11'),(651,'Parker LLC','expedita','723 Schimmel Keys\nLake Gwenshire, RI 46837-76'),(656,'Waters, Aufderhar and Roberts','saepe','9461 Heathcote Burgs\nMaritzamouth, WV 38619'),(661,'Doyle Group','aut','0564 McClure Street Suite 499\nGerlachshire, K'),(665,'Hudson Ltd','officiis','6205 Sarina Trafficway\nEast Anaischester, AL '),(705,'Cremin-Ward','doloremque','1478 Keenan Wells Suite 725\nLake Ara, GA 7864'),(740,'Fay Ltd','aut','0021 Samanta Springs Apt. 586\nNestorview, ND '),(771,'Hermiston, Treutel and Pacocha','ipsam','706 Jacky Keys\nKarlishire, VT 69359-5560'),(809,'Feil PLC','eos','4227 Effertz Forges\nLake Kaileechester, CT 65');
/*!40000 ALTER TABLE `contractor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `engineer`
--

DROP TABLE IF EXISTS `engineer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `engineer` (
  `engineer_id` int NOT NULL,
  `ssn` int NOT NULL,
  `company_name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`engineer_id`,`ssn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `engineer`
--

LOCK TABLES `engineer` WRITE;
/*!40000 ALTER TABLE `engineer` DISABLE KEYS */;
INSERT INTO `engineer` VALUES (0,226012915,'Rice, Crooks and Renner'),(8,738007777,'Kuhlman, Haley and Bode'),(21,629973133,'Emard PLC'),(25,17569624,'Johnston Inc'),(26,240082007,'Kshlerin and Sons'),(28,834102174,'Stracke-Nikolaus'),(36,103656706,'Botsford-Kulas'),(39,871147570,'Gusikowski-Jacobson'),(64,258080607,'Lebsack-Schneider'),(76,125482527,'Heathcote, McKenzie and Grant'),(108,501338314,'Labadie, Stroman and Kuhic'),(183,425151139,'Gusikowski-Gottlieb'),(199,45022842,'O\'Conner-Gorczany'),(242,648662971,'Schinner Inc'),(259,791522881,'Hickle, Wiza and Emmerich'),(262,281023113,'Davis-Hilpert'),(273,132854967,'Reichel, Hayes and Pollich'),(287,409761372,'Vandervort, Greenfelder and Zieme'),(288,384374539,'Labadie and Sons'),(323,646218107,'Auer, Will and Luettgen'),(329,999249671,'Kuhlman, Bauch and Wisoky'),(359,103499640,'Grant-Stoltenberg'),(379,807428977,'Ebert, Parisian and Smith'),(397,912637158,'Torphy-Mante'),(410,951345497,'Mann, Littel and Klein'),(447,699817473,'Jast-Gaylord'),(467,43100074,'Langworth, Rippin and Lang'),(497,813686220,'Nicolas, Brown and Corwin'),(538,650240102,'O\'Keefe, Kihn and Klein'),(570,244626012,'Green, Lakin and Block'),(585,108390126,'Macejkovic Group'),(620,523312467,'Hagenes, O\'Hara and Mosciski'),(640,797925196,'Kutch, Rosenbaum and Crist'),(657,669143607,'Goodwin Ltd'),(660,341364248,'Glover, Ratke and O\'Reilly'),(675,695176259,'Kutch, Jenkins and Stehr'),(676,688692822,'Schimmel and Sons'),(680,9692359,'Gerlach, Berge and Bogisich'),(684,823112474,'Botsford, Wuckert and West'),(703,405553009,'Roberts Ltd'),(706,16132408,'Keebler-Runte'),(722,448804065,'Lubowitz PLC'),(740,225395151,'Terry-Hessel'),(748,457532265,'Dickinson, Kerluke and Beer'),(751,162340695,'Wolff, Pollich and Parker'),(752,802756310,'Toy-Fadel'),(800,144760573,'Wilderman-Flatley'),(836,252448148,'Treutel Inc'),(843,402394549,'Mraz, Kozey and Skiles'),(850,531426808,'Koelpin-Mante'),(851,149196530,'Hane, Gottlieb and Kassulke'),(855,891584685,'Daugherty, Little and Strosin'),(875,476789460,'Koepp and Sons'),(899,839965338,'Hauck-Frami'),(905,912975645,'Kassulke, Heidenreich and Stiedemann'),(910,299113746,'Torphy Group'),(916,392545985,'Herman-Anderson'),(925,95948280,'Hoppe-O\'Reilly'),(929,901667176,'Hoeger Group'),(963,97766352,'Klocko-Kunze');
/*!40000 ALTER TABLE `engineer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hires`
--

DROP TABLE IF EXISTS `hires`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hires` (
  `department_id` int NOT NULL,
  `company_id` int NOT NULL,
  PRIMARY KEY (`company_id`,`department_id`),
  KEY `department_id_idx` (`department_id`),
  CONSTRAINT `company_id` FOREIGN KEY (`company_id`) REFERENCES `contractor` (`company_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `hires_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `road_transportation_department` (`department_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hires`
--

LOCK TABLES `hires` WRITE;
/*!40000 ALTER TABLE `hires` DISABLE KEYS */;
INSERT INTO `hires` VALUES (112,6),(385,54),(463,120),(826,178),(1042,199),(1162,201),(1273,293),(1963,328),(2044,345),(2589,347),(2692,553),(2961,581),(3239,651),(3294,656),(3346,661),(3508,665),(3572,705),(3586,740),(3875,771),(4036,809),(4076,6),(4344,54),(4404,120),(4541,178),(4806,199),(5579,201),(5618,293),(5649,328),(5734,345),(5840,347),(6021,553),(6023,581),(6061,651),(6090,656),(6218,661),(6221,665),(7069,705),(7085,740),(7389,771),(7427,809);
/*!40000 ALTER TABLE `hires` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inspection_engineer`
--

DROP TABLE IF EXISTS `inspection_engineer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inspection_engineer` (
  `engineer_id` int NOT NULL,
  PRIMARY KEY (`engineer_id`),
  CONSTRAINT `inspection_engineer_ibfk_1` FOREIGN KEY (`engineer_id`) REFERENCES `engineer` (`engineer_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inspection_engineer`
--

LOCK TABLES `inspection_engineer` WRITE;
/*!40000 ALTER TABLE `inspection_engineer` DISABLE KEYS */;
INSERT INTO `inspection_engineer` VALUES (0),(8),(21),(25),(26),(28),(36),(39),(64),(76),(108),(183),(199),(242),(259),(262),(273),(287),(288),(323);
/*!40000 ALTER TABLE `inspection_engineer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inspection_report`
--

DROP TABLE IF EXISTS `inspection_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inspection_report` (
  `ir_id` int NOT NULL,
  `size` varchar(45) DEFAULT NULL,
  `approach` varchar(45) DEFAULT NULL,
  `surface_type` varchar(45) DEFAULT NULL,
  `priority_rating` varchar(45) DEFAULT NULL,
  `engineer_id` int NOT NULL,
  `department_id` int NOT NULL,
  PRIMARY KEY (`ir_id`),
  KEY `engineer_id_idx` (`engineer_id`),
  KEY `department_id_idx` (`department_id`),
  CONSTRAINT `inspection_report_ibfk_1` FOREIGN KEY (`engineer_id`) REFERENCES `inspection_engineer` (`engineer_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `inspection_report_ibfk_2` FOREIGN KEY (`department_id`) REFERENCES `road_transportation_department` (`department_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inspection_report`
--

LOCK TABLES `inspection_report` WRITE;
/*!40000 ALTER TABLE `inspection_report` DISABLE KEYS */;
INSERT INTO `inspection_report` VALUES (0,'medium','Praesentium sint sit et autem qui.','ut','moderate',323,4036),(75,'large','Illum non temporibus voluptatem soluta volupt','itaque','high',28,1162),(96,'large','Officia veniam dolor reiciendis ad cumque par','sunt','moderate',8,385),(144,'medium','Facilis ut nisi explicabo pariatur quia odio ','sit','moderate',36,1273),(149,'small','Temporibus quasi saepe eos incidunt recusanda','nam','high',262,3508),(159,'small','Repellat asperiores necessitatibus ut omnis.','distinctio','low',259,3346),(165,'very small','Ipsum culpa ut nulla id tempora vel.','distinctio','moderate',287,3586),(220,'very small','Qui nobis fugiat deleniti et aut molestiae il','omnis','low',199,3239),(499,'very small','Distinctio odio voluptatem rerum praesentium ','dolorem','low',273,3572),(534,'very small','Quis placeat sit et.','consequatur','high',26,1042),(697,'very small','Nam occaecati dolore et reiciendis saepe corr','praesentium','moderate',242,3294),(766,'very small','Aut quia optio dicta nisi sunt ad.','non','low',21,463),(788,'medium','Quae aut quod velit optio libero placeat a re','enim','moderate',183,2961),(804,'medium','Quis animi beatae vero necessitatibus sunt au','qui','low',39,1963),(805,'very small','Sequi nulla voluptatem vel in quia ut.','sapiente','high',25,826),(875,'very small','Modi voluptatem qui esse iste dolor laboriosa','rem','moderate',108,2692),(900,'large','Et est voluptas voluptatibus aut quo et.','aperiam','low',76,2589),(922,'medium','Vero harum voluptatem nostrum aut facere.','aliquid','low',0,112),(927,'very small','Repellat tempora non voluptatem.','consequatur','low',288,3875),(991,'medium','Ut voluptatem eum explicabo voluptates non li','voluptas','high',64,2044);
/*!40000 ALTER TABLE `inspection_report` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pays`
--

DROP TABLE IF EXISTS `pays`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pays` (
  `department_id` int NOT NULL,
  `engineer_id` int NOT NULL,
  `amount` decimal(20,2) DEFAULT NULL,
  PRIMARY KEY (`department_id`,`engineer_id`),
  KEY `engineer_id_idx` (`engineer_id`),
  CONSTRAINT `pays_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `road_transportation_department` (`department_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `pays_ibfk_2` FOREIGN KEY (`engineer_id`) REFERENCES `engineer` (`engineer_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pays`
--

LOCK TABLES `pays` WRITE;
/*!40000 ALTER TABLE `pays` DISABLE KEYS */;
INSERT INTO `pays` VALUES (112,0,1167267.00),(385,8,20230.71),(463,21,2356.54),(826,25,6753197.30),(1042,26,0.00),(1162,28,0.00),(1273,36,93.88),(1963,39,9.71),(2044,64,0.91),(2589,76,55068.18),(2692,108,21534.60),(2961,183,5676030.00),(3239,199,1422.15),(3294,242,5689.66),(3346,259,17081.00),(3508,262,11134294.30),(3572,273,840816.77),(3586,287,0.00),(3875,288,0.00),(4036,323,214.57),(4076,329,8.11),(4344,359,413397.00),(4404,379,3076082.84),(4541,397,20.70),(4806,410,6446.12),(5579,447,191.17),(5618,467,797646.29),(5649,497,812.00),(5734,538,48.98),(5840,570,22.00);
/*!40000 ALTER TABLE `pays` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pays_contractor`
--

DROP TABLE IF EXISTS `pays_contractor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pays_contractor` (
  `department_id` int NOT NULL,
  `company_id` int NOT NULL,
  `bill_amount` decimal(20,2) DEFAULT NULL,
  PRIMARY KEY (`department_id`,`company_id`),
  KEY `company_id_idx` (`company_id`),
  CONSTRAINT `pays_contractor_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `road_transportation_department` (`department_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `pays_contractor_ibfk_2` FOREIGN KEY (`company_id`) REFERENCES `contractor` (`company_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pays_contractor`
--

LOCK TABLES `pays_contractor` WRITE;
/*!40000 ALTER TABLE `pays_contractor` DISABLE KEYS */;
INSERT INTO `pays_contractor` VALUES (112,6,7.69),(385,54,17750.03),(463,120,20102.06),(826,178,6695056.75),(1042,199,2940702.79),(1162,201,16.48),(1273,293,7077.11),(1963,328,68.40),(2044,345,26.71),(2589,347,2.04),(2692,553,19130.73),(2961,581,9.91),(3239,651,26554163.77),(3294,656,29571749.28),(3346,661,484.57),(3508,665,25976.98),(3572,705,4234716.35),(3586,740,607.90),(3875,771,7002091.39),(4036,809,9.17),(4076,6,55782614.86),(4344,54,99005.20),(4404,120,352826.41),(4541,178,2917.12),(4806,199,27015.82),(5579,201,568.05),(5618,293,40974.25),(5649,328,101.00),(5734,345,0.37),(5840,347,103.94),(6021,553,252283.47),(6023,581,35955.86),(6061,651,65.34),(6090,656,4.85),(6218,661,106171.99),(6221,665,690006.18),(7069,705,485900.43),(7085,740,2624375.36),(7389,771,5221345.00),(7427,809,84772877.89);
/*!40000 ALTER TABLE `pays_contractor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pothole_complaint`
--

DROP TABLE IF EXISTS `pothole_complaint`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pothole_complaint` (
  `pothole_id` int NOT NULL,
  `location` varchar(45) DEFAULT NULL,
  `size` varchar(45) DEFAULT NULL,
  `road_type` varchar(45) DEFAULT NULL,
  `username` varchar(45) NOT NULL,
  `department_id` int NOT NULL,
  PRIMARY KEY (`pothole_id`),
  KEY `username_idx` (`username`),
  KEY `department_id_idx` (`department_id`),
  CONSTRAINT `department_id` FOREIGN KEY (`department_id`) REFERENCES `road_transportation_department` (`department_id`),
  CONSTRAINT `username` FOREIGN KEY (`username`) REFERENCES `user` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pothole_complaint`
--

LOCK TABLES `pothole_complaint` WRITE;
/*!40000 ALTER TABLE `pothole_complaint` DISABLE KEYS */;
INSERT INTO `pothole_complaint` VALUES (1006,'62098 Considine Estates Apt. 535\nWest Troy, M','quibusdam','deserunt','tyrique.powlowski',3572),(1329,'43663 King Gateway Suite 847\nEast Reggieton, ','minus','excepturi','samara14',3294),(2413,'128 Lang Roads Apt. 481\nEast Gordon, IN 59513','voluptatum','dicta','vkozey',3875),(2726,'8818 Prudence Crest\nMalindaberg, AL 69310-507','exercitationem','laboriosam','katrina75',1042),(3152,'58491 Toy Landing\nNew Noble, NV 54396-4617','ut','ullam','klein.erin',1273),(3511,'2498 Floyd Flat Apt. 172\nSouth Kaylah, IN 420','odit','illum','shaylee.friesen',3346),(4155,'4702 Leanne Landing\nLake Ansley, OK 58158-028','harum','et','leopoldo30',1963),(5336,'68524 Hayes View Suite 898\nElisastad, AK 7607','deleniti','corporis','ondricka.kaci',2961),(5486,'045 Medhurst Estates\nFlatleyport, VA 07948','voluptatem','pariatur','freda92',385),(5526,'28370 Clyde Creek\nHaleyfurt, KY 64950','quo','in','terry.fredrick',3508),(5712,'5810 Nienow Fork\nCormierview, MT 68163-2174','rem','sunt','ryleigh36',3239),(6028,'067 Audreanne Station Suite 795\nCronamouth, N','soluta','eos','ogrant',2692),(6047,'795 Torp Courts Apt. 028\nSmithbury, TN 77107','consequuntur','adipisci','jon.welch',826),(6650,'98181 Roberts Junction\nJerelshire, ID 83370','non','autem','joaquin.kutch',463),(7304,'653 Nestor Islands Suite 471\nCorkeryport, FL ','qui','iure','marcia09',2589),(7577,'142 Rutherford Mission\nEast Javier, NM 38439-','explicabo','a','uwisoky',3586),(8239,'926 Gleason Neck\nZiemannhaven, MI 03693','voluptas','et','vlubowitz',4036),(8694,'24889 Jaclyn Road Apt. 243\nPort Kurtis, ND 39','ea','est','ernesto.green',112),(9678,'43916 Justine Mountains Apt. 359\nCollinsfort,','nobis','non','lora35',2044),(9857,'4824 Hermiston Park\nNorth Trentonborough, NE ','fugiat','libero','kframi',1162);
/*!40000 ALTER TABLE `pothole_complaint` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `procures_funds`
--

DROP TABLE IF EXISTS `procures_funds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `procures_funds` (
  `department_id` int NOT NULL,
  `treasury_id` int NOT NULL,
  PRIMARY KEY (`department_id`,`treasury_id`),
  KEY `treasury_id_idx` (`treasury_id`),
  CONSTRAINT `procures_funds_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `road_transportation_department` (`department_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `treasury_id` FOREIGN KEY (`treasury_id`) REFERENCES `treasury` (`treasury_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `procures_funds`
--

LOCK TABLES `procures_funds` WRITE;
/*!40000 ALTER TABLE `procures_funds` DISABLE KEYS */;
INSERT INTO `procures_funds` VALUES (112,0),(385,25),(463,54),(826,74),(1042,104),(1162,120),(1273,140),(1963,145),(2044,157),(2589,252),(2692,273),(2961,275),(3239,307),(3294,321),(3346,341),(3508,377),(3572,397),(3586,399),(3875,415),(4036,453),(4076,531),(4344,554),(4404,590),(4541,651),(4806,705),(5579,709),(5618,723),(5649,736),(5734,842),(5840,939);
/*!40000 ALTER TABLE `procures_funds` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quality_engineer`
--

DROP TABLE IF EXISTS `quality_engineer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quality_engineer` (
  `engineer_id` int NOT NULL,
  PRIMARY KEY (`engineer_id`),
  CONSTRAINT `quality_engineer_ibfk_1` FOREIGN KEY (`engineer_id`) REFERENCES `engineer` (`engineer_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quality_engineer`
--

LOCK TABLES `quality_engineer` WRITE;
/*!40000 ALTER TABLE `quality_engineer` DISABLE KEYS */;
INSERT INTO `quality_engineer` VALUES (0),(8),(21),(25),(26),(28),(36),(39),(64),(76),(108),(183),(199),(242),(259),(262),(273),(287),(288),(323),(397);
/*!40000 ALTER TABLE `quality_engineer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quality_report`
--

DROP TABLE IF EXISTS `quality_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quality_report` (
  `qr_id` int NOT NULL,
  `rating` int DEFAULT NULL,
  `approval` varchar(45) DEFAULT NULL,
  `engineer_id` int NOT NULL,
  `department_id` int NOT NULL,
  PRIMARY KEY (`qr_id`),
  KEY `department_id_idx` (`department_id`),
  KEY `quality_report_ibfk_1_idx` (`engineer_id`),
  CONSTRAINT `quality_report_ibfk_1` FOREIGN KEY (`engineer_id`) REFERENCES `quality_engineer` (`engineer_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `quality_report_ibfk_2` FOREIGN KEY (`department_id`) REFERENCES `road_transportation_department` (`department_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quality_report`
--

LOCK TABLES `quality_report` WRITE;
/*!40000 ALTER TABLE `quality_report` DISABLE KEYS */;
INSERT INTO `quality_report` VALUES (1,0,'quae',8,385),(40,0,'dolorem',64,2044),(345,0,'suscipit',26,1042),(487,0,'quibusdam',36,1273),(669,0,'consequatur',0,112),(686,0,'dolorum',39,1963),(817,0,'ut',25,826),(819,0,'commodi',76,2589),(832,0,'illo',28,1162),(940,0,'rerum',21,463);
/*!40000 ALTER TABLE `quality_report` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `road_closure`
--

DROP TABLE IF EXISTS `road_closure`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `road_closure` (
  `road_closure_id` int NOT NULL,
  `location` varchar(45) DEFAULT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `number_of_days` int DEFAULT NULL,
  PRIMARY KEY (`road_closure_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `road_closure`
--

LOCK TABLES `road_closure` WRITE;
/*!40000 ALTER TABLE `road_closure` DISABLE KEYS */;
INSERT INTO `road_closure` VALUES (17,'27972 Tiffany Greens\nLake Frederique, ND 8836','2019-04-24 16:52:28','1979-10-02 11:15:47',86),(35,'675 Heaney Forges\nEast Gonzalostad, WI 04364-','1994-08-19 01:30:38','2003-04-01 15:36:56',83),(48,'239 Merle Mount Suite 598\nHesterfort, MD 6641','1973-12-20 15:50:02','1974-04-20 22:21:03',19),(124,'1838 Katrine Villages\nAgustinaland, SC 05833','2015-01-10 19:30:51','2021-06-11 13:39:22',19),(171,'323 Dare Ford Suite 714\nNorth Randi, FL 71575','2003-12-23 06:11:36','2010-04-13 11:48:40',7),(174,'26580 Gerhold Oval Suite 383\nJennyferport, MA','1976-11-18 19:20:48','2011-05-14 01:31:44',43),(192,'2653 Schmeler Causeway\nLaronmouth, TX 00485-4','2020-03-08 05:33:41','1992-03-06 20:42:31',23),(240,'70222 Waelchi Courts Suite 770\nDorotheafurt, ','1982-01-03 16:16:54','2010-05-21 12:02:18',39),(295,'88814 Nicholaus Village Apt. 207\nSchoenside, ','1981-12-16 15:06:13','2015-08-30 18:17:27',50),(302,'206 Dicki Landing\nAronhaven, WA 14624','2006-06-18 11:24:25','1988-11-10 09:38:36',5),(324,'8212 Mitchell Row\nSawaynbury, TX 70829','1995-04-28 03:24:55','2019-05-29 23:38:55',49),(383,'7204 Andre Inlet\nPort Karltown, WV 98494','2005-04-03 04:50:36','1998-08-19 11:47:31',38),(397,'0100 Janae Prairie\nBreannemouth, WA 33179','1981-05-14 19:38:10','2010-12-03 14:50:59',46),(407,'7287 Lurline Drives\nMarcbury, ME 28350-7370','1975-06-09 02:48:47','1971-06-20 12:49:52',29),(410,'935 Welch Run\nNathanside, VT 01362','1979-02-16 16:18:49','2003-06-30 08:48:26',33),(419,'9767 Mekhi Glen Suite 259\nAngiefort, NC 27093','1977-08-11 23:05:09','1972-06-26 04:06:21',71),(476,'3662 Icie Via\nLake Edmondhaven, NV 74415-5151','1973-04-25 20:36:31','1978-10-16 12:48:51',86),(512,'307 Crooks Prairie Apt. 149\nMartinaside, ID 8','2002-03-22 20:29:19','1995-10-11 15:55:33',18),(551,'99725 Hilll Way Apt. 290\nLake Diegobury, NY 3','1980-04-24 13:44:27','1986-08-25 18:49:40',51),(614,'36105 Daisy Heights Apt. 134\nSimonischester, ','2021-05-07 19:36:56','2020-08-24 10:53:27',75),(631,'30292 Stokes Junction Suite 588\nNew Nola, CO ','1978-03-15 07:50:30','2012-08-01 11:59:15',34),(637,'69114 Lou Ferry\nSpencertown, NJ 26000-8503','1986-10-05 06:24:39','2011-03-24 17:48:20',38),(744,'972 Bode Mall Apt. 778\nTitomouth, ID 60595','2020-12-16 01:40:41','1987-04-18 03:27:31',39),(764,'893 Donnelly Spurs\nPort Miller, NC 72247-6325','1993-11-29 13:07:39','1993-10-23 17:32:38',46),(768,'072 Rosalee Plain Apt. 126\nNew Marlee, MS 708','1980-02-26 00:33:11','1981-02-24 20:02:38',50),(793,'5095 McCullough Fort Apt. 974\nLake Perrytown,','2012-10-08 14:37:03','2008-08-28 06:14:15',92),(799,'33544 Franecki Streets\nNew Bette, MA 23756-24','1978-04-28 18:01:34','1978-02-14 16:43:18',38),(894,'5039 Angelica Roads Apt. 787\nBartton, NH 9828','2002-09-06 12:42:21','1983-05-31 14:03:06',100),(965,'755 Zemlak Crescent Apt. 264\nLake Gunner, VA ','1987-09-07 15:55:06','1997-12-26 07:43:53',13),(997,'4642 Judson Underpass\nCordellborough, NH 0453','2003-05-24 18:01:17','1993-07-17 11:38:14',87);
/*!40000 ALTER TABLE `road_closure` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `road_transportation_department`
--

DROP TABLE IF EXISTS `road_transportation_department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `road_transportation_department` (
  `department_id` int NOT NULL,
  `state` varchar(45) DEFAULT NULL,
  `county` varchar(45) DEFAULT NULL,
  `office_address` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `road_transportation_department`
--

LOCK TABLES `road_transportation_department` WRITE;
/*!40000 ALTER TABLE `road_transportation_department` DISABLE KEYS */;
INSERT INTO `road_transportation_department` VALUES (112,'Louisiana','Blickshire','9208 Gladys Shoals Apt. 102\nWest Mae, NJ 4834'),(385,'Massachusetts','West Averymouth','933 Gorczany Rue Suite 508\nSanfordville, KS 5'),(463,'Massachusetts','Port Melynaport','46762 Telly Corners Apt. 272\nO\'Reillyside, AL'),(826,'Iowa','West Brodyshire','729 Kozey Fields\nBruenland, MN 75013'),(1042,'Oklahoma','Lake Lorimouth','9088 Terence Trail\nNorth Columbuston, SD 3048'),(1162,'SouthCarolina','Port Alyce','429 Isadore Fort Suite 213\nKamrynfurt, CT 831'),(1273,'Wisconsin','New Mossiestad','7926 Schiller Flat Apt. 083\nRomamouth, CA 731'),(1963,'Utah','Lake Davon','127 Meredith Extension\nWest Joseshire, MN 979'),(2044,'Nebraska','Chaztown','9562 Daniel Fords\nLuettgenmouth, HI 37296-236'),(2589,'Colorado','Klington','10401 Swift Points\nBrakusmouth, OR 72546'),(2692,'Pennsylvania','Williemouth','4674 Robert Garden Apt. 949\nFloychester, IN 3'),(2961,'Nebraska','Dachfort','5471 Smitham Tunnel\nNew Colt, AL 61648'),(3239,'Idaho','Metzport','6350 Cummerata Point\nEast Mya, FL 22767'),(3294,'Maryland','Juanitamouth','06617 Amaya Green\nSoledadbury, MT 04827-2361'),(3346,'Alabama','Kaneshire','322 Casper Forks\nBoyerchester, WI 43425'),(3508,'Massachusetts','Blickstad','68392 Hills Vista Suite 745\nLindgrenshire, OK'),(3572,'Arkansas','Waltershire','905 Witting Forest Apt. 501\nTurnerborough, RI'),(3586,'Nebraska','Milanshire','860 Feil Street\nSouth Filomenabury, NE 82237-'),(3875,'NewHampshire','Daltonfurt','984 Helene Underpass\nHirthefort, NH 48237-865'),(4036,'Florida','Donnellyfurt','274 Maye Forks\nWalterton, KY 39912-1948'),(4076,'Michigan','New Bennieville','85634 Elian Forks Apt. 928\nEast Augusta, WY 9'),(4344,'Indiana','East Ramiro','98327 Becker Manor\nMaximillianport, NV 82109'),(4404,'SouthDakota','New Maximillia','445 Darian Rapids Apt. 567\nSchadenchester, KY'),(4541,'Ohio','New Lamar','2788 Jast Falls\nNew Elisabethchester, MT 4733'),(4806,'Pennsylvania','Kilbacktown','8052 Lakin Corner Apt. 850\nEast Benfort, RI 2'),(5579,'California','Labadiefort','036 Lue Summit\nNewtonville, AL 74715-2299'),(5618,'Delaware','Budtown','281 Ritchie Trace Apt. 529\nJosefinamouth, WA '),(5649,'NorthDakota','Port Timmy','2731 Funk Hollow\nElseview, PA 02325'),(5734,'NewYork','Prosaccofurt','46549 Brielle Coves\nNew Kacifurt, CA 97832-35'),(5840,'Ohio','Littelside','70209 Matt River\nLake Angie, IL 25655'),(6021,'Connecticut','Lake Mallie','495 Woodrow Tunnel Suite 924\nDemarcusborough,'),(6023,'Alaska','Lexieshire','80315 Morissette Trace\nPort Hudson, OH 69153'),(6061,'Oklahoma','North Kallietown','94851 Hammes Mission\nLake Brooklyn, WA 32422'),(6090,'NorthDakota','Port Alaynafurt','05738 Streich Well Suite 364\nLake Johannview,'),(6218,'WestVirginia','Lake Arvidhaven','083 Friesen Hills Apt. 111\nNew Domenico, MT 3'),(6221,'NorthCarolina','Treutelport','58602 Robyn Station Apt. 580\nWolfmouth, RI 50'),(7069,'Indiana','East Larrystad','81203 Lulu Locks\nWittingchester, CO 20652-743'),(7085,'NewJersey','South River','755 Amya Light\nWest Freedaburgh, TN 48936'),(7389,'Nevada','Ziemannport','006 Legros Shore\nAbigayleland, IL 63469'),(7427,'Virginia','Effertzborough','66981 Leora Mews\nHalvorsonfurt, CO 98673-5789'),(7519,'Mississippi','Lucasmouth','89861 Emilia Route\nEast Juliana, CA 48527'),(7529,'NewHampshire','New Freedaville','324 Ferry Shoals\nWest Tobymouth, MN 23116-302'),(7562,'Indiana','Bradtkeland','866 Yoshiko Lake\nHoppeport, DC 64738-1360'),(7859,'Texas','Lake Noemi','902 Jeremy Way\nKennaberg, MA 78296'),(7963,'Wisconsin','Lake Adrien','11895 Chester Plaza\nLake Marinaborough, NM 82'),(7988,'Iowa','Shanahanhaven','843 Ryder Bridge Suite 560\nAmaraview, NE 6138'),(8349,'Maine','Whiteport','0876 Bechtelar Forks\nEast Joy, IL 60194-0393'),(8389,'Oklahoma','Franeckiburgh','867 Kerluke Glen\nLake Wyattbury, AZ 93151'),(8526,'Georgia','Legrosfort','033 Maymie Dale\nWest Carlos, ID 60256-2716'),(8538,'Vermont','Port Sheldon','5135 Clyde Manor Suite 794\nBoganborough, NE 3'),(8766,'Texas','East Stanport','7018 Will Summit Apt. 647\nUptonborough, GA 65'),(8985,'Maryland','West Marcelinachester','206 Raynor Rapids Suite 277\nWest Glennaton, F'),(9132,'Louisiana','Charlieland','643 Gladys Port\nRyanport, NJ 76974'),(9158,'NewJersey','East Dannyshire','44163 Josue Springs Apt. 184\nElsestad, MO 890'),(9296,'Oregon','North Josianneland','61873 Laura Lake Suite 404\nMonserrateview, AK'),(9465,'Pennsylvania','New Mariana','6322 Glover Mountains\nPort Bell, ME 31700'),(9471,'Georgia','Lake Greta','3005 Remington Mill\nLake Erik, WV 59339'),(9535,'Kansas','West Mellie','6100 Nader Oval\nCurtistown, RI 66366-6005'),(9605,'NewMexico','Myrtleport','427 Zemlak Square Suite 290\nNew Heloise, KY 6'),(9644,'NorthDakota','East Aydenside','0998 Farrell Junction\nBatzview, VT 29844-8839');
/*!40000 ALTER TABLE `road_transportation_department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `schedules`
--

DROP TABLE IF EXISTS `schedules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `schedules` (
  `department_id` int NOT NULL,
  `road_closure_id` int NOT NULL,
  PRIMARY KEY (`department_id`,`road_closure_id`),
  KEY `road_closure_id_idx` (`road_closure_id`),
  CONSTRAINT `schedules_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `road_transportation_department` (`department_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `schedules_ibfk_2` FOREIGN KEY (`road_closure_id`) REFERENCES `road_closure` (`road_closure_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `schedules`
--

LOCK TABLES `schedules` WRITE;
/*!40000 ALTER TABLE `schedules` DISABLE KEYS */;
INSERT INTO `schedules` VALUES (112,17),(385,35),(463,48),(826,124),(1042,171),(1162,174),(1273,192),(1963,240),(2044,295),(2589,302),(2692,324),(2961,383),(3239,397),(3294,407),(3346,410),(3508,419),(3572,476),(3586,512),(3875,551),(4036,614),(4076,631),(4344,637),(4404,744),(4541,764),(4806,768),(5579,793),(5618,799),(5649,894),(5734,965),(5840,997);
/*!40000 ALTER TABLE `schedules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `treasury`
--

DROP TABLE IF EXISTS `treasury`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `treasury` (
  `treasury_id` int NOT NULL,
  `state` varchar(45) DEFAULT NULL,
  `county` varchar(45) DEFAULT NULL,
  `office_address` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`treasury_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `treasury`
--

LOCK TABLES `treasury` WRITE;
/*!40000 ALTER TABLE `treasury` DISABLE KEYS */;
INSERT INTO `treasury` VALUES (0,'Minnesota','West Irwinfort','39820 Annabell Village Suite 193\nKarianeside,'),(25,'Massachusetts','Verniemouth','8330 Colby Park\nLake Larry, WY 89229'),(54,'Missouri','North Juwan','3551 Boyle Vista Suite 457\nLeilaniland, PA 64'),(74,'Maine','Aufderharside','2197 Ulices Manors Apt. 823\nBreitenbergfurt, '),(104,'Montana','New Westonhaven','9280 Nelle Passage\nWest Glenna, ME 10046-3865'),(120,'Nebraska','Lake Connorview','036 Halvorson Land Suite 405\nWest Gabrielboro'),(140,'NorthDakota','Vadaland','277 Dessie Crest\nLake Burdettefurt, MO 62520-'),(145,'Tennessee','Hermistonberg','890 Ilene Square Suite 348\nSouth Jennifer, ND'),(157,'Alabama','Yasmineberg','976 Reese Road\nLake Kirk, MI 65464'),(252,'Missouri','New Clarabelle','68560 Bauch Mountains\nNorth Giuseppe, NM 9888'),(273,'Vermont','Bartonton','058 Myra Underpass\nHeloiseton, MI 19516'),(275,'Montana','Reichertbury','3585 Pouros Freeway Apt. 577\nEulafort, AZ 252'),(307,'District of Columbia','South Jameltown','7114 Dillon Burgs Suite 223\nHoegerville, NJ 8'),(321,'Washington','North Jamilberg','63166 Okuneva Villages Suite 357\nEast Baileyc'),(341,'Missouri','Lake Ryanberg','389 Myron Point\nNorth Meganeville, WA 00490'),(377,'RhodeIsland','Murrayside','9530 Roberts Light\nMarlonmouth, OH 76359'),(397,'Georgia','East Monty','15877 Bayer Highway Apt. 657\nPort Antonia, OH'),(399,'SouthCarolina','North Bobbyburgh','45333 Mosciski Row\nNew Monte, ID 44547-9059'),(415,'Virginia','Ardithfort','9431 Feil Lane Apt. 060\nSouth Jesusbury, SC 3'),(453,'Ohio','South Aubrey','514 Jacobi Square\nEast Ed, IL 19199-6356'),(531,'Utah','Schimmeltown','749 Goldner Springs Apt. 357\nEast Rosaleeview'),(554,'Alabama','Lake Drew','891 Monserrat Summit\nBlancashire, MT 42904-44'),(590,'Idaho','Laurelhaven','901 Tianna Road Apt. 789\nDesireestad, IN 2751'),(651,'NewYork','New Delta','61145 Schroeder Shoals\nTalonfort, DC 28728-72'),(705,'Wisconsin','Georgetteburgh','9737 Homenick Pines Apt. 899\nEast Edmondshire'),(709,'Wisconsin','Eugeniafurt','769 Duncan Locks Suite 854\nAndreaneton, LA 33'),(723,'WestVirginia','Walkermouth','46082 Miller Parkway Apt. 826\nTorphyfurt, ND '),(736,'Virginia','Strackebury','4959 Delilah Terrace Suite 937\nJuwantown, CO '),(842,'Michigan','Schuppeside','944 Hauck Forks\nNoelview, AK 14213'),(939,'Kansas','North Victoria','081 Rosemary Parks Suite 968\nTurcottemouth, A');
/*!40000 ALTER TABLE `treasury` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `username` varchar(25) NOT NULL,
  `name` varchar(45) DEFAULT NULL,
  `address` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES ('ernesto.green','Justina Carter','27473 Brionna Squares\nLittleville, DC 08915'),('freda92','Evans Heaney','79891 Santiago Coves\nLennieton, SC 84432'),('joaquin.kutch','Kaylin Casper','034 Funk Ridges Apt. 467\nPort Beatrice, TX 01758-7'),('jon.welch','Brock VonRueden PhD','5675 Durgan Curve Apt. 001\nPort Evie, IN 21656-389'),('katrina75','Laverna Jakubowski','72312 Serenity Summit\nFerryhaven, WY 24497'),('kframi','Santiago Hessel','6584 Troy Meadows Suite 404\nEast Marianne, AZ 7884'),('klein.erin','Hazle Christiansen Sr.','8218 Marquardt Ford Apt. 524\nNew Bereniceburgh, HI'),('leopoldo30','Dolly Stamm','723 Winnifred Isle Apt. 518\nKoeppmouth, TN 04344'),('lora35','Freida Trantow','8328 Tobin Plaza Apt. 631\nPort Alyson, OR 41466-78'),('marcia09','Isabella Haley','26194 Quitzon Forges Suite 062\nJoannystad, MN 7553'),('ogrant','Dr. Beryl Swift','41613 Gislason Lodge Suite 876\nSouth Evans, NH 233'),('ondricka.kaci','Kyle Hettinger DDS','938 Ledner Walks\nLake Oletown, IL 20712'),('ryleigh36','Miss Earlene Krajcik','2133 Pollich Plains\nMohrport, ME 15417'),('samara14','Dr. Elisabeth Kassulke MD','95043 Kreiger Pike Suite 173\nPort Alycia, UT 77311'),('shaylee.friesen','Elias Gibson','154 Bode Grove\nBeckerchester, WY 18235-4575'),('terry.fredrick','Prof. Guiseppe Ward','064 Sabryna Groves Apt. 849\nMetzview, SC 09431'),('tyrique.powlowski','Christian Prosacco DDS','53511 Renner Cliffs\nSiennafort, WV 36256'),('uwisoky','Dr. Alana Johns','399 Medhurst River Suite 512\nLake Billietown, IN 2'),('vkozey','Cecile Luettgen','7675 Lorenz Alley Suite 844\nSouth Othoburgh, NV 79'),('vlubowitz','Kaylah Haag','07024 Kling Roads Apt. 509\nNorth Priceshire, WA 55');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-03-30 15:39:27
