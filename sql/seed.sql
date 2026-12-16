-- MySQL dump 10.13  Distrib 8.0.40, for Linux (x86_64)
--
-- Host: localhost    Database: movies_db
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `Movies`
--

DROP TABLE IF EXISTS `Movies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Movies` (
  `movieid` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `year` int DEFAULT NULL,
  `genres` varchar(255) DEFAULT NULL,
  `imdbid` int DEFAULT NULL,
  `rating` float DEFAULT NULL,
  `raters` int DEFAULT NULL,
  PRIMARY KEY (`movieid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Movies`
--

LOCK TABLES `Movies` WRITE;
/*!40000 ALTER TABLE `Movies` DISABLE KEYS */;
INSERT INTO `Movies` VALUES (1,'The Matrix',1999,'Action,Sci-Fi',133093,8.7,2000000),(2,'The Shawshank Redemption',1994,'Drama',111161,9.3,2900000),(3,'The Godfather',1972,'Crime,Drama',68646,9.2,2000000),(4,'The Dark Knight',2008,'Action,Crime,Drama',468569,9,2900000),(5,'The Godfather Part II',1974,'Crime,Drama',71562,9,1380000),(6,'12 Angry Men',1957,'Crime,Drama',50083,9,880000),(7,'Schindler\'s List',1993,'Biography,Drama,History',108052,9,1470000),(8,'The Lord of the Rings: The Return of the King',2003,'Action,Adventure,Drama',167260,9,2000000),(9,'Pulp Fiction',1994,'Crime,Drama',110912,8.9,2250000),(10,'The Lord of the Rings: The Fellowship of the Ring',2001,'Action,Adventure,Drama',120737,8.9,2030000),(11,'The Good, the Bad and the Ugly',1966,'Adventure,Western',60196,8.8,820000),(12,'Forrest Gump',1994,'Drama,Romance',109830,8.8,2290000),(13,'The Lord of the Rings: The Two Towers',2002,'Action,Adventure,Drama',167261,8.8,1810000),(14,'Fight Club',1999,'Drama',137523,8.8,2360000),(15,'Inception',2010,'Action,Adventure,Sci-Fi',1375666,8.8,2580000),(16,'Star Wars: Episode V - The Empire Strikes Back',1980,'Action,Adventure,Fantasy',80684,8.7,1390000),(17,'Goodfellas',1990,'Biography,Crime,Drama',99685,8.7,1270000),(18,'One Flew Over the Cuckoo\'s Nest',1975,'Drama',73486,8.7,1080000),(19,'Interstellar',2014,'Adventure,Drama,Sci-Fi',816692,8.7,2150000),(20,'Se7en',1995,'Crime,Drama,Mystery',114369,8.6,1820000),(21,'It\'s a Wonderful Life',1946,'Drama,Family,Fantasy',38650,8.6,505000),(22,'Seven Samurai',1954,'Action,Drama',47478,8.6,370000),(23,'The Silence of the Lambs',1991,'Crime,Drama,Thriller',102926,8.6,1570000),(24,'Saving Private Ryan',1998,'Drama,War',120815,8.6,1510000),(25,'City of God',2002,'Crime,Drama',317248,8.6,810000),(26,'Life Is Beautiful',1997,'Comedy,Drama,Romance',118799,8.6,750000),(27,'The Green Mile',1999,'Crime,Drama,Fantasy',120689,8.6,1430000),(28,'Star Wars: Episode IV - A New Hope',1977,'Action,Adventure,Fantasy',76759,8.6,1460000),(29,'Terminator 2: Judgment Day',1991,'Action,Adventure,Sci-Fi',103064,8.6,1190000),(30,'Spirited Away',2001,'Animation,Adventure,Family',245429,8.6,860000),(31,'Oppenheimer',2023,'Biography,Drama,History',15398776,8.3,790000),(32,'Back to the Future',1985,'Adventure,Comedy,Sci-Fi',88763,8.5,1320000),(33,'The Pianist',2002,'Biography,Drama,Music',253474,8.5,925000),(34,'Parasite',2019,'Drama,Thriller',6751668,8.5,985000),(35,'Psycho',1960,'Horror,Mystery,Thriller',54215,8.5,725000),(36,'Gladiator',2000,'Action,Adventure,Drama',172495,8.5,1650000),(37,'The Lion King',1994,'Animation,Adventure,Drama',110357,8.5,1150000),(38,'The Departed',2006,'Crime,Drama,Thriller',407887,8.5,1440000),(39,'Whiplash',2014,'Drama,Music',2582802,8.5,1010000),(40,'The Prestige',2006,'Drama,Mystery,Sci-Fi',482571,8.5,1460000),(41,'American History X',1998,'Crime,Drama',120586,8.5,1200000),(42,'Leon: The Professional',1994,'Action,Crime,Drama',110413,8.5,1260000),(43,'Grave of the Fireflies',1988,'Animation,Drama,War',95327,8.5,320000),(44,'Casablanca',1942,'Drama,Romance,War',34583,8.5,610000),(45,'The Usual Suspects',1995,'Crime,Drama,Mystery',114814,8.5,1150000),(46,'The Intouchables',2011,'Biography,Comedy,Drama',1675434,8.5,940000),(47,'Cinema Paradiso',1988,'Drama,Romance',95765,8.5,285000),(48,'Modern Times',1936,'Comedy,Drama,Romance',27977,8.5,260000),(49,'Rear Window',1954,'Mystery,Thriller',47396,8.5,525000),(50,'Once Upon a Time in the West',1968,'Western',64116,8.5,355000),(51,'Alien',1979,'Horror,Sci-Fi',78748,8.5,970000),(52,'City Lights',1931,'Comedy,Drama,Romance',21749,8.5,200000),(53,'Apocalypse Now',1979,'Drama,Mystery,War',78788,8.4,715000),(54,'Memento',2000,'Mystery,Thriller',209144,8.4,1330000),(55,'Dune: Part Two',2024,'Action,Adventure,Drama',15239678,8.5,510000),(56,'Raiders of the Lost Ark',1981,'Action,Adventure',82971,8.4,1050000),(57,'Django Unchained',2012,'Drama,Western',1853728,8.5,1720000),(58,'WALL-E',2008,'Animation,Adventure,Family',910970,8.4,1210000),(59,'The Lives of Others',2006,'Drama,Mystery,Thriller',405094,8.4,415000),(60,'Sunset Blvd.',1950,'Drama,Film-Noir',43014,8.4,240000),(61,'Paths of Glory',1957,'Drama,War',50825,8.4,215000),(62,'Avengers: Infinity War',2018,'Action,Adventure,Sci-Fi',4154756,8.4,1220000),(63,'The Shining',1980,'Drama,Horror',81505,8.4,1120000),(64,'The Great Dictator',1940,'Comedy,Drama,War',32553,8.4,240000),(65,'Witness for the Prosecution',1957,'Crime,Drama,Mystery',51201,8.4,140000),(66,'Aliens',1986,'Action,Adventure,Sci-Fi',90605,8.4,775000),(67,'Spider-Man: Into the Spider-Verse',2018,'Animation,Action,Adventure',4633694,8.4,685000),(68,'American Beauty',1999,'Drama',169547,8.3,1220000),(69,'Dr. Strangelove',1964,'Comedy,War',57012,8.4,520000),(70,'The Dark Knight Rises',2012,'Action,Drama,Thriller',1345836,8.4,1850000),(71,'Oldboy',2003,'Action,Drama,Mystery',364569,8.3,645000),(72,'Inglourious Basterds',2009,'Adventure,Drama,War',361748,8.4,1610000),(73,'Amadeus',1984,'Biography,Drama,Music',86879,8.4,430000),(74,'Coco',2017,'Animation,Adventure,Drama',2380307,8.4,605000),(75,'Toy Story',1995,'Animation,Adventure,Comedy',114709,8.3,1080000),(76,'Joker',2019,'Crime,Drama,Thriller',7286456,8.4,1520000),(77,'Braveheart',1995,'Biography,Drama,History',112573,8.3,1100000),(78,'The Boat',1981,'Drama,War',82096,8.4,265000),(79,'Avengers: Endgame',2019,'Action,Adventure,Drama',4154796,8.4,1290000),(80,'Princess Mononoke',1997,'Animation,Action,Adventure',119698,8.3,440000),(81,'Good Will Hunting',1997,'Drama,Romance',119217,8.3,1080000),(82,'Once Upon a Time in America',1984,'Crime,Drama',87843,8.3,380000),(83,'Your Name.',2016,'Animation,Drama,Fantasy',5311514,8.4,330000),(84,'3 Idiots',2009,'Comedy,Drama',1187043,8.4,440000),(85,'Singin\' in the Rain',1952,'Comedy,Musical,Romance',45152,8.3,260000),(86,'Requiem for a Dream',2000,'Drama',180093,8.3,910000),(87,'Toy Story 3',2010,'Animation,Adventure,Comedy',435761,8.3,900000),(88,'High and Low',1963,'Crime,Drama,Mystery',57565,8.4,55000),(89,'Capernaum',2018,'Drama',8267604,8.4,107000),(90,'Star Wars: Episode VI - Return of the Jedi',1983,'Action,Adventure,Fantasy',86190,8.3,1130000),(91,'Eternal Sunshine of the Spotless Mind',2004,'Drama,Romance,Sci-Fi',338013,8.3,1090000),(92,'2001: A Space Odyssey',1968,'Adventure,Sci-Fi',62622,8.3,730000),(93,'Reservoir Dogs',1992,'Crime,Thriller',105236,8.3,1100000),(94,'The Hunt',2012,'Drama',2106476,8.3,370000),(95,'Citizen Kane',1941,'Drama,Mystery',33467,8.3,470000),(96,'Lawrence of Arabia',1962,'Adventure,Biography,Drama',56172,8.3,315000),(97,'M',1931,'Crime,Mystery,Thriller',22100,8.3,170000),(98,'North by Northwest',1959,'Action,Adventure,Mystery',53125,8.3,350000),(99,'Vertigo',1958,'Mystery,Romance,Thriller',52357,8.3,430000),(100,'Come and See',1985,'Drama,Thriller,War',91251,8.4,102000);
/*!40000 ALTER TABLE `Movies` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-16 18:09:10
