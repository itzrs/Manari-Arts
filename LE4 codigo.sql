-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: catalogo
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `artista`
--

DROP TABLE IF EXISTS `artista`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `artista` (
  `idArtista` INT NOT NULL AUTO_INCREMENT,
  `Nome` varchar(100) NOT NULL,
  `DataNascimento` date NOT NULL,
  `CPF` varchar(45) NOT NULL,
  `Localizacao` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`idArtista`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `artista`
--

LOCK TABLES `artista` WRITE;
/*!40000 ALTER TABLE `artista` DISABLE KEYS */;
INSERT INTO `artista` VALUES (3,'Gatinhafantasma','2011-05-30','2345633221','campinas'),(4,'cachorrofantasma','2012-06-12','67833221','Sao paulo'),(5,'elefantefantasma','2013-05-30','2345633221','Sao francisco'),(6,'fuinhafantasma','2010-07-21','1245633221','mato grosso'),(7,'Gatinhacosmica','2009-04-12','2345633221','Sao paulo'),(8,'Galinha','2020-05-30','2345645221','Sao joao'),(9,'Gaivotafantasma','2020-05-30','2345346221','Sao paulo'),(10,'baleiafantasma','2013-05-30','23456354721','salto'),(11,'grilofalantefantasma','2022-05-30','2345633221','indaiatuba'),(12,'Gargamelisa','2015-03-30','23456339076','Sao paulo'),(13,'bolinhadegolfe','2014-08-30','2345666821','itu'),(14,'achocolatado','2016-05-30','2345625221','Sorocaba'),(15,'mesma','2018-05-30','23456983221','Sao paulo'),(16,'nataliasan','2010-08-30','2345687221','Santo andre'),(18,'estrelarprata','2009-03-21','5615633221','Mato grosso');
/*!40000 ALTER TABLE `artista` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `desenho`
--

DROP TABLE IF EXISTS `desenho`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `desenho` (
  `idDesenho` INT NOT NULL AUTO_INCREMENT,
  `descricao` varchar(400) DEFAULT NULL,
  `categoria` VARCHAR(50) DEFAULT NULL,
  `datadesenho` date NOT NULL,
  `titulo` varchar(255) DEFAULT NULL,
  `imagem` longtext NOT NULL,
  `MaterialUsado` varchar(200) DEFAULT NULL,
  `Artista_idArtista` int NOT NULL,
  PRIMARY KEY (`idDesenho`,`Artista_idArtista`),
  KEY `fk_Desenho_Artista1_idx` (`Artista_idArtista`),
  CONSTRAINT `fk_Desenho_Artista1` FOREIGN KEY (`Artista_idArtista`) REFERENCES `artista` (`idArtista`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `desenho`
--

LOCK TABLES `desenho` WRITE;
/*!40000 ALTER TABLE `desenho` DISABLE KEYS */;
INSERT INTO `desenho` VALUES (2,'Feito por Nati!','rascunhado', '2025-07-28', 'Garoto','https://i.pinimg.com/736x/74/71/c7/7471c787194be4d207130bc29e73859a.jpg','lapis',3),
(3,'Feito por Maria!','pintado','2026-05-31','Miranha','https://i.pinimg.com/736x/14/9e/99/149e996a0644c74caffdccfa2db3cffd.jpg','Canetas acrílicas',4),
(4,'Feito por Murilo!','rascunhado','2022-06-07','Bendy','https://i.pinimg.com/736x/82/55/4c/82554cd1648af105e7c8b4f76261555f.jpg','Lápis',5),
(5,'Feito por Nati!','pintado','2021-08-20','Tigre','https://i.pinimg.com/736x/b8/2e/72/b82e72992d58f2cdc07e110acd562406.jpg','Canetas acrílicas',6),
(6,'Feito por Maria!','pintado','2026-10-31','Rose','https://i.pinimg.com/736x/48/1e/66/481e66257a7ba1bf160aa6929beaaa5e.jpg','Canetas acrílicas',7),
(7,'Feito por Nati!','rascunhado','2020-05-30','Jovem','https://i.pinimg.com/736x/0c/69/8a/0c698aab74c06ad64fc40d4c1af62a2a.jpg','Lápis',8),
(8,'Feito por Nati!','rascunhado','2025-07-28','Casal','https://i.pinimg.com/736x/58/5b/c0/585bc001aa82de5650e23b15edc34bd9.jpg','Lápis',9),
(9,'Feito por Murilo!','rascunhado','2026-05-31','Dogday e Catnap','https://i.pinimg.com/736x/72/23/57/72235723080c7fa4fe55e4e695f958de.jpg','Lápis',10),
(10,'Feito por Maria!','rascunhado','2022-06-07','Não pense','https://i.pinimg.com/736x/fd/8f/85/fd8f85eac47021ed225ad32011ccce64.jpg','Lápis de cor',11),
(11,'Feito por Nati!','rascunhado','2021-08-20','Rascunho','https://i.pinimg.com/736x/8c/40/cb/8c40cb1040aa4ebd8c1c74ee23a6d542.jpg','Lápis',12),
(12,'Feito por Maria!','pintado','2026-10-31','Tomates','https://i.pinimg.com/736x/1b/e0/8f/1be08f7a9d8c7c0365b854e78adc63b1.jpg','Canetas acrílicas',13),
(13,'Feito por Maria!','pintado','2020-05-30','Coraline','https://i.pinimg.com/736x/5e/37/0f/5e370f9a88a77a55f58516b95709552e.jpg','Canetas acrílicas',14),
(14,'Feito por Nati!','rascunhado','2025-07-28','Menininho','https://i.pinimg.com/736x/bb/90/55/bb90550ab42d5d7c6c50577a097b7510.jpg','Lápis de cor e caneta',15),
(15,'Feito por Maria!','pintado','2026-05-31','Tigrezin','https://i.pinimg.com/736x/7a/19/80/7a19807904141c4c41c6f2a217271a6e.jpg','Canetas acrílicas',16);
/*!40000 ALTER TABLE `desenho` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emailartista`
--

DROP TABLE IF EXISTS `emailartista`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emailartista` (
  `idEmailArtista` INT NOT NULL AUTO_INCREMENT,
  `email` varchar(45) DEFAULT NULL,
  `artista_idArtista` int NOT NULL,
  PRIMARY KEY (`idEmailArtista`,`artista_idArtista`),
  KEY `fk_EmailArtista_artista1_idx` (`artista_idArtista`),
  CONSTRAINT `fk_EmailArtista_artista1` FOREIGN KEY (`artista_idArtista`) REFERENCES `artista` (`idArtista`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emailartista`
--

LOCK TABLES `emailartista` WRITE;
/*!40000 ALTER TABLE `emailartista` DISABLE KEYS */;
INSERT INTO `emailartista` VALUES (1,'fofinha@gmail.com',2),(2,'gacinha@gmail.com',3),(3,'dadasinha@gmail.com',4),(4,'crocantinha@gmail.com',5),(5,'fuzilinha@gmail.com',6),(6,'ratinha@gmail.com',7),(7,'gatinha@gmail.com',8),(8,'docinha@gmail.com',9),(9,'acidinhag@gmail.com',10),(10,'cricrinha@gmail.com',11),(11,'lagartinha@gmail.com',12),(12,'sozinha@gmail.com',13),(13,'cozinha@gmail.com',14),(14,'sugoizinha@gmail.com',15),(15,'panquequinha@gmail.com',16);
/*!40000 ALTER TABLE `emailartista` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emailvisitante`
--

DROP TABLE IF EXISTS `emailvisitante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emailvisitante` (
  `idEmailVisitante` INT NOT NULL AUTO_INCREMENT,
  `Email` varchar(45) DEFAULT NULL,
  `visitante_idVisitante` int NOT NULL,
  PRIMARY KEY (`idEmailVisitante`,`visitante_idVisitante`),
  KEY `fk_EmailVisitante_visitante_idx` (`visitante_idVisitante`),
  CONSTRAINT `fk_EmailVisitante_visitante` FOREIGN KEY (`visitante_idVisitante`) REFERENCES `visitante` (`idVisitante`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emailvisitante`
--

LOCK TABLES `emailvisitante` WRITE;
/*!40000 ALTER TABLE `emailvisitante` DISABLE KEYS */;
INSERT INTO `emailvisitante` VALUES (1,'didi@gmail.com',1),(2,'cardidi@gmail.com',2),(3,'princesalicia@gmail.com',3),(4,'amanda@gmail.com',4),(5,'cricri@gmail.com',5),(6,'cardigang@gmail.com',6),(7,'taylorswift@gmail.com',7),(8,'gorillaz@gmail.com',8),(9,'pharellwilliams@gmail.com',9),(10,'tylerthcreator@gmail.com',10),(11,'billieeilish@gmail.com',11),(12,'oliviarodrigo@gmail.com',12),(13,'tameimpala@gmail.com',13),(14,'sza@gmail.com',14),(15,'conangray@gmail.com',15),(16,'mfdoom@gmail.com',16);
/*!40000 ALTER TABLE `emailvisitante` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visitante`
--

DROP TABLE IF EXISTS `visitante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visitante` (
  `idVisitante` INT NOT NULL AUTO_INCREMENT,
  `Nome` varchar(100) NOT NULL,
  `DataNascimento` date NOT NULL,
  `CPF` varchar(45) NOT NULL,
  `Localizacao` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`idVisitante`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visitante`
--

LOCK TABLES `visitante` WRITE;
/*!40000 ALTER TABLE `visitante` DISABLE KEYS */;
INSERT INTO `visitante` VALUES (2,'poeiracosmica','2005-08-14','2341562321','Sao fernando'),(3,'gatinhalegal','2009-08-11','234511451','Sao pedro'),(4,'Ratinhalegal','2004-09-09','454512321','Santo andre'),(5,'polvinhalegal','2005-06-07','784512321','Salto'),(6,'mikulegal','2009-06-20','234509321','Socrates'),(7,'ordemlegal','2014-08-18','234672321','itapirim'),(8,'pessoalegal','2012-01-31','231012321','Sorocaba'),(9,'gokulegal','2009-03-01','234598321','Itu'),(10,'gugalegal','2010-07-14','234500321','pindamonhangaba'),(11,'escalalegal','2005-08-10','238212321','Sao josé'),(12,'portalegal','2000-09-19','234772321','Sao carlos'),(13,'macalegal','2008-01-26','234566321','Sao sebastião'),(14,'visitalegal','2012-12-12','230012321','Sao paulo'),(15,'chaleiralegal','2002-03-11','014512321','Sao josé'),(16,'cadeiralegal','2019-04-02','098512321','Sao caetano'),(17,'poeiralegal','2009-04-12','234512321','Sao paulo');
/*!40000 ALTER TABLE `visitante` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-06 21:16:52
