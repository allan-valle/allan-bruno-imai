CREATE DATABASE  IF NOT EXISTS `catalogo` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `catalogo`;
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
-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `idCategoria` int NOT NULL AUTO_INCREMENT,
  `Nome_categoria` varchar(45) NOT NULL,
  `Descricao` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`idCategoria`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
INSERT INTO `categoria` VALUES (4,'Filmes','Longa-metragens para ver de uma vez'),(5,'Séries','Histórias divididas em temporadas e episódios'),(6,'Animes','Animações japonesas'),(7,'Super-heróis','Heróis, poderes e grandes batalhas');
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `filme`
--

DROP TABLE IF EXISTS `filme`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `filme` (
  `idFilme` int NOT NULL AUTO_INCREMENT,
  `Titulo` varchar(150) NOT NULL,
  `Tipo` enum('Filme','Série','Anime') NOT NULL DEFAULT 'Filme',
  `Sinopse` text NOT NULL,
  `Classificacao` tinyint unsigned NOT NULL,
  `IMDb` decimal(3,1) NOT NULL,
  `Data` date NOT NULL,
  `Diretor` varchar(100) NOT NULL,
  `Trailer` varchar(255) DEFAULT NULL,
  `Capa` varchar(500) NOT NULL,
  `Banner` varchar(500) NOT NULL,
  PRIMARY KEY (`idFilme`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `filme`
--

LOCK TABLES `filme` WRITE;
/*!40000 ALTER TABLE `filme` DISABLE KEYS */;
INSERT INTO `filme` VALUES (1,'Breaking Bad','Série','Breaking Bad (2008–2013) acompanha Walter White (Bryan Cranston), um professor de química do ensino médio que começa a produzir e vender metanfetamina após ser diagnosticado com câncer de pulmão para garantir o futuro financeiro da família.',14,9.5,'2008-01-20','Vince Gilligan',NULL,'https://m.media-amazon.com/images/M/MV5BMzU5ZGYzNmQtMTdhYy00OGRiLTg0NmQtYjVjNzliZTg1ZGE4XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg','https://blog.nxfacil.com.br/wp-content/uploads/2017/03/breaking_bad-nxfacil-1.jpg'),(2,'Homem Aranha: Um Novo Dia','Filme','Homem-Aranha: Um Novo Dia acompanha Peter Parker quatro anos após os eventos de Sem Volta para Casa, vivendo em Nova York de forma anônima e solitária depois que todos esqueceram sua identidade.',14,8.3,'2026-07-29','Destin Daniel Cretton','https://www.youtube.com/embed/PlulyWs1kS4','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSeH7Rvk6EcPwl8MyO9CbcGFeW1ksGRodFO-Q&s','https://cultura.uol.com.br/upload/tvcultura/entretenimento/20250811114239_homemaranha4teaserbastidores.jpg'),(3,'Devoradores de Estrelas','Filme','Devoradores de Estrelas (Project Hail Mary) acompanha Ryland Grace (Ryan Gosling), um professor de ciências que acorda sem memória em uma nave espacial a anos-luz da Terra. À medida que suas lembranças voltam, ele descobre que foi enviado em uma missão para investigar o que está matando o Sol e ameaçando a humanidade, mas logo percebe que pode não estar sozinho nessa jornada.',14,8.2,'2026-03-19','Phil Lord e Christopher Miller',NULL,'https://br.web.img3.acsta.net/c_310_420/img/00/51/0051bc7965f851f46f856d4119741487.jpg','https://rollingstone.com.br/wp-content/uploads/2026/07/Devoradores-de-Estrelas-com-Ryan-Gosling-ganha-data-de-estreia-no-streaming-DivulgacaoSony-Pictures-800x450.jpg'),(4,'Avatar: Fogo e Cinzas','Filme','Avatar: Fogo e Cinzas (Avatar: Fire and Ash), dirigido por James Cameron, acompanha a família Sully em Pandora após a guerra contra a RDA e a morte de seu filho mais velho, Neteyam.',14,7.2,'2025-12-18','James Cameron','https://www.youtube.com/embed/yXPWsdT43YE','https://m.media-amazon.com/images/M/MV5BZDYxY2I1OGMtN2Y4MS00ZmU1LTgyNDAtODA0MzAyYjI0N2Y2XkEyXkFqcGc@._V1_.jpg','https://static.nationalgeographicbrasil.com/files/styles/image_3200/public/3019a0010v1167le1322.jpg?w=1900&h=1002'),(5,'Vingadores: Doutor Destino','Filme','Vingadores: Doutor Destino, heróis de três universos diferentes entram em rota de colisão mortal e precisam se unir para enfrentar uma ameaça existencial sem precedentes: Doutor Destino (Victor von Doom), interpretado por Robert Downey Jr.',12,8.4,'2026-12-19','Anthony Russo e Joe Russo','https://www.youtube.com/embed/OCvR-nay2K0','https://stories.cnnbrasil.com.br/wp-content/uploads/sites/9/2026/08/SaveClip.App_756857818_18374006194231417_1727966469717189022_n.jpg','https://tl.ctcdn.com.br/lTq9ULGkmU0bYxaxW9Y3OfCT1lc=/640x360/smart/filters:format(webp):quality(85)/7d955582-fad3-4e2c-9624-abf507ce834b.jpg'),(6,'The Walking Dead','Série','The Walking Dead acompanha o xerife Rick Grimes e um grupo de sobreviventes em um mundo pós-apocalíptico tomado por mortos-vivos chamados \"caminhantes\". Ao longo de 11 temporadas, a série mostra que os maiores perigos muitas vezes vêm de outros humanos e de dilemas morais, não apenas dos zumbis.',16,8.1,'2010-10-31','Frank Darabont','https://www.youtube.com/embed/Rj-OobZL8cM','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRO-cQrghwQ-p3J2kEm7n_3FBEziLiVrnRlrbNEbrcMcddbrrdcGayIO85c&s=10','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSOjj4a4H6Qd-RiiXp5fTOCJlChbPbHyBDQEy0vo_5WztBlCvE9FdMHaVY&s=10'),(7,'Stranger Things','Série','Stranger Things é uma série de ficção científica, terror e mistério criada pelos irmãos Matt e Ross Duffer para a Netflix, exibida entre 2016 e 2025 ao longo de cinco temporadas. Ambientada na cidade fictícia de Hawkins, Indiana, nos anos 1980, a trama acompanha um grupo de amigos, suas famílias e autoridades locais lidando com experimentos secretos e uma dimensão sombria chamada Mundo Invertido.',16,8.6,'2016-07-15','Irmãos Duffer','https://www.youtube.com/embed/Wb3kaP580kA','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrPls9rZtuIWtDvESGz-JtttBHQE2O__xbeluI6oUADQ&s=10','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQb4bg5vSrJbKmTiC2EPSnDtYuhJJfSRs8ArCeySvaFng&s=10'),(8,'Dragon Ball','Anime','Dragon Ball Z acompanha a vida adulta de Son Goku e a defesa da Terra contra ameaças extraterrestres e cósmicas cada vez mais poderosas, começando com a revelação de sua origem alienígena como um guerreiro Saiyajin.',12,8.8,'1984-11-20','Akira Toriyama','https://www.youtube.com/embed/36YR8WOtou4','https://m.media-amazon.com/images/M/MV5BN2VlNTdlMzQtYzE5OC00YmYwLTgyZTItYjEzMWY0ZDNjMTJhXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg','https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcQoi95X6ro7wb4rthV_LTGNHLwaaXsKDJN2eMn6cFRxOsRf4Oo21UKWmks3gY8'),(9,'Naruto','Anime','Naruto Uzumaki é um jovem ninja órfão da Aldeia Oculta da Folha que carrega a temida Raposa de Nove Caudas selada em seu corpo desde bebê. Rejeitado e temido pelos moradores da vila, ele treina duro ao lado de seus colegas Sasuke Uchiha e Sakura Haruno para conquistar o respeito de todos e realizar o sonho de se tornar o Hokage, o líder e ninja mais poderoso da aldeia.',12,8.2,'2002-10-03','Hayato Date','https://www.youtube.com/embed/QczGoCmX-pI','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrwu5tp5VXFscxrNB4qp2XuMBcv-0LiA8_CHtO8qHkEg&s=10','https://static0.cbrimages.com/wordpress/wp-content/uploads/2026/07/videoframe_81206.png?w=1600&h=900&fit=crop'),(10,'Demon Slayer','Anime','No Japão da era Taisho, a família de Tanjiro Kamado é massacrada por demônios enquanto ele estava fora. Sua única irmã sobrevivente, Nezuko, é transformada em uma criatura demoníaca, mas ainda mantém traços de emoção humana. Tanjiro decide se tornar um caçador de demônios para vingar sua família e encontrar uma cura para Nezuko.',16,8.5,'2019-04-06','Haruo Sotozaki','https://www.youtube.com/embed/x7uLutVRBfI','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ_yXqUpyPhtlEXjD69KGIssqQB6CjO_hGMeQgOG0wQQ-gQaP3QVJ-hHbw&s=10','https://imgsrv.crunchyroll.com/cdn-cgi/image/fit=contain%2Cformat=auto%2Cquality=70%2Cwidth=1200%2Cheight=675/catalog/crunchyroll/a14f5fe4545f4c51441d9b7437d9c6d9.png'),(11,'Attack on Titan','Anime','A humanidade vive confinada atrás de muralhas gigantescas para se proteger dos Titãs, criaturas colossais que devoram humanos. Acompanhamos os jovens Eren, Mikasa e Armin, que decidem se juntar ao exército para combater esses monstros e descobrir o que existe além dos muros.',16,9.1,'2013-04-07','Tetsurō Araki, Masashi Koizuka e Yūichirō Hayashi','https://www.youtube.com/embed/6MRxT8kz30k','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRqOAt-JyBtdJQ250xbUJ_8ShKyS9aL-A5pRY2qWKW3g&s=10','https://static.wikia.nocookie.net/shingekinokyojin/images/b/b0/The_trainees_offer_up_their_hearts_to_mankind.jpg/revision/latest/scale-to-width-down/650?cb=20160412142629'),(12,'One Piece','Anime','Monkey D. Luffy é um jovem capitão cujo corpo ganhou as propriedades da borracha após comer acidentalmente uma Fruta do Diabo. Inspirado a se tornar o próximo Rei dos Piratas, ele reúne uma tripulação leal, os Piratas do Chapéu de Palha. Juntos, eles navegam pelos mares perigosos da Grand Line enfrentando rivais e a Marinha em busca do tesouro lendário conhecido como \"One Piece\".',12,9.0,'1999-10-20','Eiichiro Oda','https://www.youtube.com/embed/Dh8wBxUv3Is','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLLLS3zCYJtHmoSB-g2RWtkXal9vNqZksXt5ckjsPk_43w9K8YurStAIqb&s=10','https://assetsio.gnwcdn.com/Captura-de-ecrã-2026-12-02%2C-às-18.11.09.png?width=690&quality=85&format=jpg&dpr=3&auto=webp'),(13,'Game of Thrones','Série','Visão geral criada por IA\n\nGame of Thrones é uma série de fantasia e drama (2011–2019), baseada nos livros As Crônicas de Gelo e Fogo, de George R. R. Martin. A história acompanha famílias nobres de Westeros na disputa pelo Trono de Ferro, enquanto uma ameaça sobrenatural avança do Norte.',18,9.2,'2011-04-17','David Benioff e D.B. Weiss','https://www.youtube.com/embed/KPLWWIOCOOQ','https://m.media-amazon.com/images/M/MV5BNGYxOGJkMjItZjVkZC00OGEzLWExNjktOTZmNGZhZmRlMTk2XkEyXkFqcGc@._V1_.jpg','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS6PXM6kE-yVunXnyy_hCjG0ZXcjUeArVBwwxsS-c6kJEeEdlUJZTaGrWR6&s=10'),(14,'Senhor dos Anéis','Filme','Na batalha decisiva pelo destino da Terra-média, os hobbits Frodo Bolseiro e Samwise Gamgee avançam por Mordor rumo ao Monte da Perdição para destruir o Um Anel, enquanto Gollum espreita à espera de trair a dupla. Ao mesmo tempo, Gandalf e Aragorn reúnem os exércitos dos Homens para defender Minas Tirith contra as forças de Sauron e desviar sua atenção, dando a Frodo a chance de concluir a missão.',14,9.0,'2003-12-01','Peter Jackson','https://www.youtube.com/embed/LiKeQrChkTY','https://upload.wikimedia.org/wikipedia/pt/0/0d/EsdlaIII.jpg?utm_source=pt.wikipedia.org&utm_campaign=index&utm_content=original','https://isabelaboscov.com/wp-content/uploads/2019/10/blogib_lotr-o-retorno-do-rei_feat.jpg');
/*!40000 ALTER TABLE `filme` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `filme_categoria`
--

DROP TABLE IF EXISTS `filme_categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `filme_categoria` (
  `idFilme` int NOT NULL,
  `idCategoria` int NOT NULL,
  PRIMARY KEY (`idFilme`,`idCategoria`),
  KEY `fk_Filme_categoria_Categoria1_idx` (`idCategoria`),
  CONSTRAINT `fk_Filme_categoria_Categoria1` FOREIGN KEY (`idCategoria`) REFERENCES `categoria` (`idCategoria`) ON DELETE CASCADE,
  CONSTRAINT `fk_Filme_categoria_Filme1` FOREIGN KEY (`idFilme`) REFERENCES `filme` (`idFilme`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `filme_categoria`
--

LOCK TABLES `filme_categoria` WRITE;
/*!40000 ALTER TABLE `filme_categoria` DISABLE KEYS */;
INSERT INTO `filme_categoria` VALUES (4,4),(1,5),(8,6),(5,7);
/*!40000 ALTER TABLE `filme_categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `perfil`
--

DROP TABLE IF EXISTS `perfil`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `perfil` (
  `idPerfil` int NOT NULL AUTO_INCREMENT,
  `Nome` varchar(45) NOT NULL,
  `Foto` varchar(500) NOT NULL,
  `idUsuario` int NOT NULL,
  PRIMARY KEY (`idPerfil`),
  KEY `fk_Perfil_Cadastro_idx` (`idUsuario`),
  CONSTRAINT `fk_Perfil_Cadastro` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `perfil`
--

LOCK TABLES `perfil` WRITE;
/*!40000 ALTER TABLE `perfil` DISABLE KEYS */;
INSERT INTO `perfil` VALUES (5,'Batman','https://i.redd.it/batman-profile-pics-v0-n1jfml9s6fid1.jpg?width=735&format=pjpg&auto=webp&s=100cf9e74dfc54438a80d8e795f6e31f49aa7649',4),(6,'Mario','https://projectn.com.br/wp-content/uploads/2020/11/awards-supermario.png',5),(7,'Donald','https://www.shutterstock.com/image-photo/donald-duck-600nw-2645075531.jpg',6),(8,'Pikachu','https://i.pinimg.com/736x/78/03/50/78035012eb75c09af51e76e5c10ed8a0.jpg',7);
/*!40000 ALTER TABLE `perfil` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `perfil_categoria`
--

DROP TABLE IF EXISTS `perfil_categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `perfil_categoria` (
  `idPerfil` int NOT NULL,
  `idCategoria` int NOT NULL,
  PRIMARY KEY (`idPerfil`,`idCategoria`),
  KEY `fk_Perfil_categoria_Categoria1_idx` (`idCategoria`),
  CONSTRAINT `fk_Perfil_categoria_Categoria1` FOREIGN KEY (`idCategoria`) REFERENCES `categoria` (`idCategoria`) ON DELETE CASCADE,
  CONSTRAINT `fk_Perfil_categoria_Perfil1` FOREIGN KEY (`idPerfil`) REFERENCES `perfil` (`idPerfil`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `perfil_categoria`
--

LOCK TABLES `perfil_categoria` WRITE;
/*!40000 ALTER TABLE `perfil_categoria` DISABLE KEYS */;
INSERT INTO `perfil_categoria` VALUES (5,4),(6,5),(7,6),(8,7);
/*!40000 ALTER TABLE `perfil_categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `idUsuario` int NOT NULL AUTO_INCREMENT,
  `Nome` varchar(45) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Senha` varchar(200) NOT NULL,
  PRIMARY KEY (`idUsuario`),
  UNIQUE KEY `Email_UNIQUE` (`Email`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (4,'Ana Souza','ana@email.com','8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92'),(5,'Bruno Lima','bruno@email.com','8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92'),(6,'Carla Dias','carla@email.com','8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92'),(7,'Diego Alves','diego@email.com','8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 19:48:59
