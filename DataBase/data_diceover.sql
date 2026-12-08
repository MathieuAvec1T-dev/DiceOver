START TRANSACTION;

--
-- Base de données : `diceover`
--
USE `diceover`;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE `campaign`;
TRUNCATE TABLE `campaign_rule`;
TRUNCATE TABLE `campaign_user`;
TRUNCATE TABLE `character`;
TRUNCATE TABLE `character_stat`;
TRUNCATE TABLE `item`;
TRUNCATE TABLE `item_stat`;
TRUNCATE TABLE `rule`;
TRUNCATE TABLE `rule_stat`;
TRUNCATE TABLE `rule_tag`;
TRUNCATE TABLE `stat`;
TRUNCATE TABLE `stat_checkpoint`;
TRUNCATE TABLE `stat_stat_checkpoint`;
TRUNCATE TABLE `tag`;
TRUNCATE TABLE `token`;
TRUNCATE TABLE `user`;

INSERT INTO `campaign` VALUES (1,'TestCampaign',0);
INSERT INTO `campaign_rule` VALUES (1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(1,11),(1,12),(1,13),(1,14),(1,15),(1,16),(1,17),(1,18),(1,19),(1,20),(1,21),(1,22),(1,23),(1,24),(1,25),(1,26),(1,27),(1,28),(1,29),(1,30),(1,31),(1,32),(1,33),(1,34),(1,35),(1,36),(1,37),(1,38),(1,39),(1,40),(1,41),(1,42),(1,43);
INSERT INTO `campaign_user` VALUES (1,1,'Owner');
INSERT INTO `character` VALUES (1,'TestCharacter','TestLastname',NULL,1,1,1);
INSERT INTO `character_stat` VALUES (1,1,'30'),(1,2,'80'),(1,3,'Blessé'),(1,4,'50'),(1,5,'50'),(1,6,'30'),(1,7,'500'),(1,8,'2'),(1,9,'10'),(1,10,'3'),(1,11,'Humain'),(1,12,'Guerrier'),(1,13,'60'),(1,14,'60'),(1,15,'60'),(1,16,'60'),(1,17,'60'),(1,18,'60'),(1,19,'60');
INSERT INTO `rule` VALUES (1,'PV','Votre vie.',NULL,0),(2,'PV max','Vos Point de Vie maximal.',NULL,0),(3,'Etat','Votre etat de blessure.',NULL,0),(4,'Mana','Votre Mana.',NULL,0),(5,'Mana max','Votre Mana maximal.',NULL,0),(6,'Armure','Votre Armure.',NULL,0),(7,'Argent','Votre Argent.',NULL,0),(8,'Niveau','Votre Niveau.',NULL,0),(9,'Experience','Votre Experience.',NULL,0),(10,'PdM','Vos Points de Mouvement.',NULL,0),(11,'Race','Votre Race.',NULL,0),(12,'Classe','Votre Classe.',NULL,0),(13,'Dextérité','Votre Dextérité.',NULL,0),(14,'Force','Votre Force.',NULL,0),(15,'Charisme','Votre Charisme.',NULL,0),(16,'Intelligence','Votre Intelligence.',NULL,0),(17,'Discrétion','Votre Discrétion.',NULL,0),(18,'Constitution','Votre Constitution.',NULL,0),(19,'Ascendance','Votres Ascendance.',NULL,0),(20,'Auto Blessé','Met l\'état blessé au character si ses pv passent sous les 50% de ses pv max.','_BEFORE_ #2 > 0 AND #3 = Sain AND #1 < PERCENT(#2,50) : #3 = Blessé _DEF_',1),(21,'Blessé Dextérité','Retire 5 à la stat si l\'état est Blessé.','_BEFORE_ #3 = Blessé : #13 - 5',2),(22,'Blessé Force','Retire 5 à la stat si l\'état est Blessé.','_BEFORE_ #3 = Blessé : #14 - 5',2),(23,'Blessé Charisme','Retire 5 à la stat si l\'état est Blessé.','_BEFORE_ #3 = Blessé : #15 - 5',2),(24,'Blessé Intelligence','Retire 5 à la stat si l\'état est Blessé.','_BEFORE_ #3 = Blessé : #16 - 5',2),(25,'Blessé Discrétion','Retire 5 à la stat si l\'état est Blessé.','_BEFORE_ #3 = Blessé : #17 - 5',2),(26,'Blessé Constitution','Retire 5 à la stat si l\'état est Blessé.','_BEFORE_ #3 = Blessé : #18 - 5',2),(27,'Blessé Ascendance','Retire 5 à la stat si l\'état est Blessé.','_BEFORE_ #3 = Blessé : #19 - 5',2),(28,'Gravement Blessé Dextérité','Retire 10 à la stat si l\'état est Gravement Blessé.','_BEFORE_ #3 = Gravement Blessé : #13 - 10',2),(29,'Gravement Blessé Force','Retire 10 à la stat si l\'état est Gravement Blessé.','_BEFORE_ #3 = Gravement Blessé : #14 - 10',2),(30,'Gravement Blessé Charisme','Retire 10 à la stat si l\'état est Gravement Blessé.','_BEFORE_ #3 = Gravement Blessé : #15 - 10',2),(31,'Gravement Blessé Intelligence','Retire 10 à la stat si l\'état est Gravement Blessé.','_BEFORE_ #3 = Gravement Blessé : #16 - 10',2),(32,'Gravement Blessé Discrétion','Retire 10 à la stat si l\'état est Gravement Blessé.','_BEFORE_ #3 = Gravement Blessé : #17 - 10',2),(33,'Gravement Blessé Constitution','Retire 10 à la stat si l\'état est Gravement Blessé.','_BEFORE_ #3 = Gravement Blessé : #18 - 10',2),(34,'Gravement Blessé Ascendance','Retire 10 à la stat si l\'état est Gravement Blessé.','_BEFORE_ #3 = Gravement Blessé : #19 - 10',2),(35,'Gravement Blessé PdM','Retire 1 Point de Mouvement si l\'état est Gravement Blessé.','_BEFORE_ #3 = Gravement Blessé : #10 - 1',2),(36,'Blessure Critique Dextérité','Retire 15 à la stat si l\'état est Blessure Critique.','_BEFORE_ #3 = Blessure Critique : #13 - 15',2),(37,'Blessure Critique Force','Retire 15 à la stat si l\'état est Blessure Critique.','_BEFORE_ #3 = Blessure Critique : #14 - 15',2),(38,'Blessure Critique Charisme','Retire 15 à la stat si l\'état est Blessure Critique.','_BEFORE_ #3 = Blessure Critique : #15 - 15',2),(39,'Blessure Critique Intelligence','Retire 15 à la stat si l\'état est Blessure Critique.','_BEFORE_ #3 = Blessure Critique : #16 - 15',2),(40,'Blessure Critique Discrétion','Retire 15 à la stat si l\'état est Blessure Critique.','_BEFORE_ #3 = Blessure Critique : #17 - 15',2),(41,'Blessure Critique Constitution','Retire 15 à la stat si l\'état est Blessure Critique.','_BEFORE_ #3 = Blessure Critique : #18 - 15',2),(42,'Blessure Critique Ascendance','Retire 15 à la stat si l\'état est Blessure Critique.','_BEFORE_ #3 = Blessure Critique : #19 - 15',2),(43,'Blessure Critique PdM','Retire 2 Point de Mouvement si l\'état est Blessure Critique.','_BEFORE_ #3 = Blessure Critique : #10 - 2',2);
INSERT INTO `rule_stat` VALUES (1,1),(20,1),(2,2),(20,2),(3,3),(20,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10),(11,11),(12,12),(13,13),(14,14),(15,15),(16,16),(17,17),(18,18),(19,19);
INSERT INTO `rule_tag` VALUES (1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(7,1),(8,1),(9,1),(10,1),(11,1),(12,1),(13,1),(14,1),(15,1),(16,1),(17,1),(18,1),(19,1),(20,1),(21,1),(22,1),(23,1),(24,1),(25,1),(26,1),(27,1),(28,1),(29,1),(30,1),(31,1),(32,1),(33,1),(34,1),(35,1),(36,1),(37,1),(38,1),(39,1),(40,1),(41,1),(42,1),(43,1),(1,2),(2,2),(3,2),(4,2),(5,2),(6,2),(7,2),(8,2),(9,2),(10,2),(11,2),(12,2),(13,2),(14,2),(15,2),(16,2),(17,2),(18,2),(19,2),(20,3),(21,3),(22,3),(23,3),(24,3),(25,3),(26,3),(27,3),(28,3),(29,3),(30,3),(31,3),(32,3),(33,3),(34,3),(35,3),(36,3),(37,3),(38,3),(39,3),(40,3),(41,3),(42,3),(43,3),(11,4);
INSERT INTO `stat` VALUES (1,'PV',0,NULL,'50',0,80,0,NULL),(2,'PV max',0,NULL,'50',0,80,0,NULL),(3,'Etat',0,'Sain ||| Blessé ||| Gravement Blessé ||| Blessure Critique','Blessé',NULL,NULL,1,NULL),(4,'Mana',0,NULL,'50',0,80,0,NULL),(5,'Mana max',0,NULL,'50',0,80,0,NULL),(6,'Armure',0,NULL,'50',0,80,0,NULL),(7,'Argent',0,NULL,'0',0,999999999,0,NULL),(8,'Niveau',0,NULL,'0',0,500,0,NULL),(9,'Experience',0,NULL,'0',0,1000,0,NULL),(10,'PdM',0,NULL,'0',0,100,0,NULL),(11,'Race',0,'Humain ||| Elfe ||| Orc','Humain',NULL,NULL,0,NULL),(12,'Classe',0,'Guerrier ||| Magicien ||| Healer','Guerrier',NULL,NULL,0,NULL),(13,'Dextérité',1,NULL,'50',0,80,0,100),(14,'Force',1,NULL,'50',0,80,0,100),(15,'Charisme',1,NULL,'50',0,80,0,100),(16,'Intelligence',1,NULL,'50',0,80,0,100),(17,'Discrétion',1,NULL,'50',0,80,0,100),(18,'Constitution',1,NULL,'50',0,80,0,100),(19,'Ascendance',1,NULL,'50',0,80,0,100);
INSERT INTO `tag` VALUES (1,'One For Roll', 'ORIGIN'),(2,'Stat', 'STAT'),(3,'Automatisme', 'AUTO'),(4,'TestTag', 'MISC');
INSERT INTO `user` VALUES (1,'testmail@gmail.com','TestPseudo','$2a$10$l.8siKTZbbz8NT94UUCTduCHp/ra.ZnfWrll33.zzUzPq5kWD/MOO',NULL);
SET FOREIGN_KEY_CHECKS=1;
--User pwd = bestpassword

COMMIT;