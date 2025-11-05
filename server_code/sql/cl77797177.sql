-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl77797177
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl77797177`
--

/*!40000 DROP DATABASE IF EXISTS `cl77797177`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl77797177` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl77797177`;

--
-- Table structure for table `aboutus`
--

DROP TABLE IF EXISTS `aboutus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `aboutus` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `subtitle` varchar(200) DEFAULT NULL COMMENT '副标题',
  `content` longtext NOT NULL COMMENT '内容',
  `picture1` longtext COMMENT '图片1',
  `picture2` longtext COMMENT '图片2',
  `picture3` longtext COMMENT '图片3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='发展历程';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aboutus`
--

LOCK TABLES `aboutus` WRITE;
/*!40000 ALTER TABLE `aboutus` DISABLE KEYS */;
INSERT INTO `aboutus` VALUES (1,'2024-03-29 02:05:06','发展历程','DEVELOPMENT HISTORY','让我掉下眼泪的，不止昨夜的酒，让我依依不舍的，不止你的温柔，余路还要走多久，你攥着我的手，让我感到为难的，是挣扎的自由，分别总是在九月，回忆是思念的愁，深秋嫩绿的垂柳，亲吻着我额头，在那座阴雨的小城里，我从未忘记你，成都 带不走的 只有你，和我在成都的街头走一走，直到所有的灯都熄灭了也不停留，你会挽着我的衣袖，我会把手揣进裤兜，走到玉林路的尽头，坐在小酒馆的门口，分别总是在九月，回忆是思念的愁，深秋嫩绿的垂柳，亲吻着我额头，在那座阴雨的小城里，我从未忘记你，成都 带不走的 只有你，和我在成都的街头走一走，直到所有的灯都熄灭了也不停留，你会挽着我的衣袖，我会把手揣进裤兜，走到玉林路的尽头，坐在小酒馆的门口，和我在成都的街头走一走，直到所有的灯都熄灭了也不停留，和我在成都的街头走一走，直到所有的灯都熄灭了也不停留，你会挽着我的衣袖，我会把手揣进裤兜，走到玉林路的尽头，走过小酒馆的门口，和我在成都的街头走一走，直到所有的灯都熄灭了也不停留。','file/aboutusPicture1.jpg','file/aboutusPicture2.jpg','file/aboutusPicture3.jpg');
/*!40000 ALTER TABLE `aboutus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mangbananzhuang`
--

DROP TABLE IF EXISTS `mangbananzhuang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mangbananzhuang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `anzhuangrenzhanghao` varchar(200) DEFAULT NULL COMMENT '安装人账号',
  `anzhuangxingming` varchar(200) DEFAULT NULL COMMENT '安装姓名',
  `mangbanweizhi` varchar(200) DEFAULT NULL COMMENT '盲板位置',
  `mangbanbianhao` varchar(200) DEFAULT NULL COMMENT '盲板编号',
  `mangbanleixing` varchar(200) DEFAULT NULL COMMENT '盲板类型',
  `mangbanchicun` varchar(200) DEFAULT NULL COMMENT '盲板尺寸',
  `anzhuangshijian` date DEFAULT NULL COMMENT '安装时间',
  `anzhuanggongjuyushebei` varchar(200) DEFAULT NULL COMMENT '安装工具与设备',
  `anzhuangbuzhou` longtext COMMENT '安装步骤',
  `mifengjiancha` varchar(200) DEFAULT NULL COMMENT '密封检查',
  `tupian` longtext COMMENT '图片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1711678360685 DEFAULT CHARSET=utf8 COMMENT='盲板安装';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mangbananzhuang`
--

LOCK TABLES `mangbananzhuang` WRITE;
/*!40000 ALTER TABLE `mangbananzhuang` DISABLE KEYS */;
INSERT INTO `mangbananzhuang` VALUES (61,'2024-03-29 02:05:06','安装人账号1','安装姓名1','盲板位置1','盲板编号1','盲板类型1','盲板尺寸1','2024-03-29','安装工具与设备1','安装步骤1','密封检查1','file/mangbananzhuangTupian1.jpg,file/mangbananzhuangTupian2.jpg,file/mangbananzhuangTupian3.jpg'),(62,'2024-03-29 02:05:06','安装人账号2','安装姓名2','盲板位置2','盲板编号2','盲板类型2','盲板尺寸2','2024-03-29','安装工具与设备2','安装步骤2','密封检查2','file/mangbananzhuangTupian2.jpg,file/mangbananzhuangTupian3.jpg,file/mangbananzhuangTupian4.jpg'),(63,'2024-03-29 02:05:06','安装人账号3','安装姓名3','盲板位置3','盲板编号3','盲板类型3','盲板尺寸3','2024-03-29','安装工具与设备3','安装步骤3','密封检查3','file/mangbananzhuangTupian3.jpg,file/mangbananzhuangTupian4.jpg,file/mangbananzhuangTupian5.jpg'),(64,'2024-03-29 02:05:06','安装人账号4','安装姓名4','盲板位置4','盲板编号4','盲板类型4','盲板尺寸4','2024-03-29','安装工具与设备4','安装步骤4','密封检查4','file/mangbananzhuangTupian4.jpg,file/mangbananzhuangTupian5.jpg,file/mangbananzhuangTupian6.jpg'),(65,'2024-03-29 02:05:06','安装人账号5','安装姓名5','盲板位置5','盲板编号5','盲板类型5','盲板尺寸5','2024-03-29','安装工具与设备5','安装步骤5','密封检查5','file/mangbananzhuangTupian5.jpg,file/mangbananzhuangTupian6.jpg,file/mangbananzhuangTupian7.jpg'),(66,'2024-03-29 02:05:06','安装人账号6','安装姓名6','盲板位置6','盲板编号6','盲板类型6','盲板尺寸6','2024-03-29','安装工具与设备6','安装步骤6','密封检查6','file/mangbananzhuangTupian6.jpg,file/mangbananzhuangTupian7.jpg,file/mangbananzhuangTupian8.jpg'),(1711678360684,'2024-03-29 02:12:40','11','李玉','某炼油厂盲板管理系统','1711678295552','某炼油厂盲板管理系统','某炼油厂盲板管理系统','2024-03-29','某炼油厂盲板管理系统','某炼油厂盲板管理系统','某炼油厂盲板管理系统','file/1711678315860.jpg');
/*!40000 ALTER TABLE `mangbananzhuang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mangbanchaichu`
--

DROP TABLE IF EXISTS `mangbanchaichu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mangbanchaichu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mangbanbianhao` varchar(200) DEFAULT NULL COMMENT '盲板编号',
  `mangbanleixing` varchar(200) DEFAULT NULL COMMENT '盲板类型',
  `mangbanweizhi` varchar(200) DEFAULT NULL COMMENT '盲板位置',
  `chaichubuzhou` varchar(200) DEFAULT NULL COMMENT '拆除步骤',
  `anquancuoshi` varchar(200) DEFAULT NULL COMMENT '安全措施',
  `chaichugongju` varchar(200) DEFAULT NULL COMMENT '拆除工具',
  `mifengjiance` varchar(200) DEFAULT NULL COMMENT '密封检测',
  `feiqiwuchuli` varchar(200) DEFAULT NULL COMMENT '废弃物处理',
  `chaichushijian` datetime DEFAULT NULL COMMENT '拆除时间',
  `chaichurenzhanghao` varchar(200) DEFAULT NULL COMMENT '拆除人账号',
  `chaichurenxingming` varchar(200) DEFAULT NULL COMMENT '拆除人姓名',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  `tupian` longtext COMMENT '图片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1711678422948 DEFAULT CHARSET=utf8 COMMENT='盲板拆除';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mangbanchaichu`
--

LOCK TABLES `mangbanchaichu` WRITE;
/*!40000 ALTER TABLE `mangbanchaichu` DISABLE KEYS */;
INSERT INTO `mangbanchaichu` VALUES (81,'2024-03-29 02:05:06','盲板编号1','盲板类型1','盲板位置1','拆除步骤1','安全措施1','拆除工具1','密封检测1','废弃物处理1','2024-03-29 10:05:06','拆除人账号1','拆除人姓名1','是','','file/mangbanchaichuTupian1.jpg,file/mangbanchaichuTupian2.jpg,file/mangbanchaichuTupian3.jpg'),(82,'2024-03-29 02:05:06','盲板编号2','盲板类型2','盲板位置2','拆除步骤2','安全措施2','拆除工具2','密封检测2','废弃物处理2','2024-03-29 10:05:06','拆除人账号2','拆除人姓名2','是','','file/mangbanchaichuTupian2.jpg,file/mangbanchaichuTupian3.jpg,file/mangbanchaichuTupian4.jpg'),(83,'2024-03-29 02:05:06','盲板编号3','盲板类型3','盲板位置3','拆除步骤3','安全措施3','拆除工具3','密封检测3','废弃物处理3','2024-03-29 10:05:06','拆除人账号3','拆除人姓名3','是','','file/mangbanchaichuTupian3.jpg,file/mangbanchaichuTupian4.jpg,file/mangbanchaichuTupian5.jpg'),(84,'2024-03-29 02:05:06','盲板编号4','盲板类型4','盲板位置4','拆除步骤4','安全措施4','拆除工具4','密封检测4','废弃物处理4','2024-03-29 10:05:06','拆除人账号4','拆除人姓名4','是','','file/mangbanchaichuTupian4.jpg,file/mangbanchaichuTupian5.jpg,file/mangbanchaichuTupian6.jpg'),(85,'2024-03-29 02:05:06','盲板编号5','盲板类型5','盲板位置5','拆除步骤5','安全措施5','拆除工具5','密封检测5','废弃物处理5','2024-03-29 10:05:06','拆除人账号5','拆除人姓名5','是','','file/mangbanchaichuTupian5.jpg,file/mangbanchaichuTupian6.jpg,file/mangbanchaichuTupian7.jpg'),(86,'2024-03-29 02:05:06','盲板编号6','盲板类型6','盲板位置6','拆除步骤6','安全措施6','拆除工具6','密封检测6','废弃物处理6','2024-03-29 10:05:06','拆除人账号6','拆除人姓名6','是','','file/mangbanchaichuTupian6.jpg,file/mangbanchaichuTupian7.jpg,file/mangbanchaichuTupian8.jpg'),(1711678422947,'2024-03-29 02:13:42','1711678295552','某炼油厂盲板管理系统','某炼油厂盲板管理系统','某炼油厂盲板管理系统','某炼油厂盲板管理系统','某炼油厂盲板管理系统','某炼油厂盲板管理系统','某炼油厂盲板管理系统','2024-03-29 10:13:41','11','李玉','是','同意','file/1711678315860.jpg');
/*!40000 ALTER TABLE `mangbanchaichu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mangbanshenqing`
--

DROP TABLE IF EXISTS `mangbanshenqing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mangbanshenqing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `mangbanbianhao` varchar(200) DEFAULT NULL COMMENT '盲板编号',
  `mangbanweizhi` varchar(200) DEFAULT NULL COMMENT '盲板位置',
  `mangbanleixing` varchar(200) DEFAULT NULL COMMENT '盲板类型',
  `mangbanchicun` varchar(200) DEFAULT NULL COMMENT '盲板尺寸',
  `shenqingyuanyin` varchar(200) DEFAULT NULL COMMENT '申请原因',
  `shenqingshijian` date DEFAULT NULL COMMENT '申请时间',
  `beizhu` varchar(200) DEFAULT NULL COMMENT '备注',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  `tupian` longtext COMMENT '图片',
  PRIMARY KEY (`id`),
  UNIQUE KEY `mangbanbianhao` (`mangbanbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=1711678318689 DEFAULT CHARSET=utf8 COMMENT='盲板申请';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mangbanshenqing`
--

LOCK TABLES `mangbanshenqing` WRITE;
/*!40000 ALTER TABLE `mangbanshenqing` DISABLE KEYS */;
INSERT INTO `mangbanshenqing` VALUES (51,'2024-03-29 02:05:06','用户账号1','用户姓名1','1111111111','盲板位置1','盲板类型1','盲板尺寸1','申请原因1','2024-03-29','备注1','是','','file/mangbanshenqingTupian1.jpg,file/mangbanshenqingTupian2.jpg,file/mangbanshenqingTupian3.jpg'),(52,'2024-03-29 02:05:06','用户账号2','用户姓名2','2222222222','盲板位置2','盲板类型2','盲板尺寸2','申请原因2','2024-03-29','备注2','是','','file/mangbanshenqingTupian2.jpg,file/mangbanshenqingTupian3.jpg,file/mangbanshenqingTupian4.jpg'),(53,'2024-03-29 02:05:06','用户账号3','用户姓名3','3333333333','盲板位置3','盲板类型3','盲板尺寸3','申请原因3','2024-03-29','备注3','是','','file/mangbanshenqingTupian3.jpg,file/mangbanshenqingTupian4.jpg,file/mangbanshenqingTupian5.jpg'),(54,'2024-03-29 02:05:06','用户账号4','用户姓名4','4444444444','盲板位置4','盲板类型4','盲板尺寸4','申请原因4','2024-03-29','备注4','是','','file/mangbanshenqingTupian4.jpg,file/mangbanshenqingTupian5.jpg,file/mangbanshenqingTupian6.jpg'),(55,'2024-03-29 02:05:06','用户账号5','用户姓名5','5555555555','盲板位置5','盲板类型5','盲板尺寸5','申请原因5','2024-03-29','备注5','是','','file/mangbanshenqingTupian5.jpg,file/mangbanshenqingTupian6.jpg,file/mangbanshenqingTupian7.jpg'),(56,'2024-03-29 02:05:06','用户账号6','用户姓名6','6666666666','盲板位置6','盲板类型6','盲板尺寸6','申请原因6','2024-03-29','备注6','是','','file/mangbanshenqingTupian6.jpg,file/mangbanshenqingTupian7.jpg,file/mangbanshenqingTupian8.jpg'),(1711678318688,'2024-03-29 02:11:57','11','李玉','1711678295552','某炼油厂盲板管理系统','某炼油厂盲板管理系统','某炼油厂盲板管理系统','某炼油厂盲板管理系统','2024-03-29','某炼油厂盲板管理系统','是','通过','file/1711678315860.jpg');
/*!40000 ALTER TABLE `mangbanshenqing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mangbanxunjian`
--

DROP TABLE IF EXISTS `mangbanxunjian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mangbanxunjian` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mangbanbianhao` varchar(200) DEFAULT NULL COMMENT '盲板编号',
  `mangbanleixing` varchar(200) DEFAULT NULL COMMENT '盲板类型',
  `mangbanweizhi` varchar(200) DEFAULT NULL COMMENT '盲板位置',
  `xunjianquyu` varchar(200) DEFAULT NULL COMMENT '巡检区域',
  `mangbanzhuangtai` varchar(200) DEFAULT NULL COMMENT '盲板状态',
  `jinguqingkuang` varchar(200) DEFAULT NULL COMMENT '紧固情况',
  `xunjianshijian` datetime DEFAULT NULL COMMENT '巡检时间',
  `xielujiancha` varchar(200) DEFAULT NULL COMMENT '泄露检查',
  `zhoubianhuanjing` varchar(200) DEFAULT NULL COMMENT '周边环境',
  `wentijilu` longtext COMMENT '问题记录',
  `zhenggaicuoshi` varchar(200) DEFAULT NULL COMMENT '整改措施',
  `fuchashijian` datetime DEFAULT NULL COMMENT '复查时间',
  `xunjianrenzhanghao` varchar(200) DEFAULT NULL COMMENT '巡检人账号',
  `xunjianrenxingming` varchar(200) DEFAULT NULL COMMENT '巡检人姓名',
  `tupian` longtext COMMENT '图片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1711678394059 DEFAULT CHARSET=utf8 COMMENT='盲板巡检';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mangbanxunjian`
--

LOCK TABLES `mangbanxunjian` WRITE;
/*!40000 ALTER TABLE `mangbanxunjian` DISABLE KEYS */;
INSERT INTO `mangbanxunjian` VALUES (71,'2024-03-29 02:05:06','盲板编号1','盲板类型1','盲板位置1','巡检区域1','正常','紧固情况1','2024-03-29 10:05:06','泄露检查1','周边环境1','问题记录1','整改措施1','2024-03-29 10:05:06','巡检人账号1','巡检人姓名1','file/mangbanxunjianTupian1.jpg,file/mangbanxunjianTupian2.jpg,file/mangbanxunjianTupian3.jpg'),(72,'2024-03-29 02:05:06','盲板编号2','盲板类型2','盲板位置2','巡检区域2','正常','紧固情况2','2024-03-29 10:05:06','泄露检查2','周边环境2','问题记录2','整改措施2','2024-03-29 10:05:06','巡检人账号2','巡检人姓名2','file/mangbanxunjianTupian2.jpg,file/mangbanxunjianTupian3.jpg,file/mangbanxunjianTupian4.jpg'),(73,'2024-03-29 02:05:06','盲板编号3','盲板类型3','盲板位置3','巡检区域3','正常','紧固情况3','2024-03-29 10:05:06','泄露检查3','周边环境3','问题记录3','整改措施3','2024-03-29 10:05:06','巡检人账号3','巡检人姓名3','file/mangbanxunjianTupian3.jpg,file/mangbanxunjianTupian4.jpg,file/mangbanxunjianTupian5.jpg'),(74,'2024-03-29 02:05:06','盲板编号4','盲板类型4','盲板位置4','巡检区域4','正常','紧固情况4','2024-03-29 10:05:06','泄露检查4','周边环境4','问题记录4','整改措施4','2024-03-29 10:05:06','巡检人账号4','巡检人姓名4','file/mangbanxunjianTupian4.jpg,file/mangbanxunjianTupian5.jpg,file/mangbanxunjianTupian6.jpg'),(75,'2024-03-29 02:05:06','盲板编号5','盲板类型5','盲板位置5','巡检区域5','正常','紧固情况5','2024-03-29 10:05:06','泄露检查5','周边环境5','问题记录5','整改措施5','2024-03-29 10:05:06','巡检人账号5','巡检人姓名5','file/mangbanxunjianTupian5.jpg,file/mangbanxunjianTupian6.jpg,file/mangbanxunjianTupian7.jpg'),(76,'2024-03-29 02:05:06','盲板编号6','盲板类型6','盲板位置6','巡检区域6','正常','紧固情况6','2024-03-29 10:05:06','泄露检查6','周边环境6','问题记录6','整改措施6','2024-03-29 10:05:06','巡检人账号6','巡检人姓名6','file/mangbanxunjianTupian6.jpg,file/mangbanxunjianTupian7.jpg,file/mangbanxunjianTupian8.jpg'),(1711678394058,'2024-03-29 02:13:13','1711678295552','某炼油厂盲板管理系统','某炼油厂盲板管理系统','某炼油厂盲板管理系统','正常','某炼油厂盲板管理系统','2024-03-29 10:13:04','某炼油厂盲板管理系统','某炼油厂盲板管理系统','某炼油厂盲板管理系统某炼油厂盲板管理系统','某炼油厂盲板管理系统','2024-03-30 00:00:00','11','李玉','file/1711678315860.jpg');
/*!40000 ALTER TABLE `mangbanxunjian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-03-29 02:05:06','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common26\",\"menu\":\"轮播图管理\",\"unicode\":\"&#xee2b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"}],\"fontClass\":\"icon-common31\",\"menu\":\"管理员管理\",\"unicode\":\"&#xee48;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-time\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"新闻资讯\",\"menuJump\":\"列表\",\"tableName\":\"xinwenzixun\"}],\"fontClass\":\"icon-common24\",\"menu\":\"新闻资讯管理\",\"unicode\":\"&#xee07;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\"}],\"fontClass\":\"icon-user1\",\"menu\":\"用户管理\",\"unicode\":\"&#xef97;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-brand\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"menu\":\"盲板申请\",\"menuJump\":\"列表\",\"tableName\":\"mangbanshenqing\"}],\"fontClass\":\"icon-common39\",\"menu\":\"盲板申请管理\",\"unicode\":\"&#xeeba;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"盲板安装\",\"menuJump\":\"列表\",\"tableName\":\"mangbananzhuang\"}],\"fontClass\":\"icon-common9\",\"menu\":\"盲板安装管理\",\"unicode\":\"&#xedc9;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"盲板巡检\",\"menuJump\":\"列表\",\"tableName\":\"mangbanxunjian\"}],\"fontClass\":\"icon-common24\",\"menu\":\"盲板巡检管理\",\"unicode\":\"&#xee07;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"menu\":\"盲板拆除\",\"menuJump\":\"列表\",\"tableName\":\"mangbanchaichu\"}],\"fontClass\":\"icon-common8\",\"menu\":\"盲板拆除管理\",\"unicode\":\"&#xedb6;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"发展历程\",\"menuJump\":\"列表\",\"tableName\":\"aboutus\"}],\"fontClass\":\"icon-common45\",\"menu\":\"发展历程管理\",\"unicode\":\"&#xef3b;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"查看\"],\"menu\":\"新闻资讯\",\"menuJump\":\"列表\",\"tableName\":\"xinwenzixun\"}],\"menu\":\"新闻资讯管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-brand\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"安装\"],\"menu\":\"盲板申请\",\"menuJump\":\"列表\",\"tableName\":\"mangbanshenqing\"}],\"fontClass\":\"icon-common39\",\"menu\":\"盲板申请管理\",\"unicode\":\"&#xeeba;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"巡检\"],\"menu\":\"盲板安装\",\"menuJump\":\"列表\",\"tableName\":\"mangbananzhuang\"}],\"fontClass\":\"icon-common9\",\"menu\":\"盲板安装管理\",\"unicode\":\"&#xedc9;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"拆除\"],\"menu\":\"盲板巡检\",\"menuJump\":\"列表\",\"tableName\":\"mangbanxunjian\"}],\"fontClass\":\"icon-common24\",\"menu\":\"盲板巡检管理\",\"unicode\":\"&#xee07;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"盲板拆除\",\"menuJump\":\"列表\",\"tableName\":\"mangbanchaichu\"}],\"fontClass\":\"icon-common8\",\"menu\":\"盲板拆除管理\",\"unicode\":\"&#xedb6;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"查看\"],\"menu\":\"新闻资讯\",\"menuJump\":\"列表\",\"tableName\":\"xinwenzixun\"}],\"menu\":\"新闻资讯管理\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"用户\",\"tableName\":\"yonghu\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1,'admin','users','管理员','8m7svt487q0gcb36nfj56qg1526w674o','2024-03-29 02:10:01','2024-03-29 03:10:33'),(2,1711678281681,'11','yonghu','用户','8y78w9s7pl0zc6hvoms1t9pq9rwtssxs','2024-03-29 02:11:27','2024-03-29 03:11:27');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-03-29 02:05:06','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xinwenzixun`
--

DROP TABLE IF EXISTS `xinwenzixun`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xinwenzixun` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) NOT NULL COMMENT '标题',
  `jianjie` longtext COMMENT '简介',
  `tupian` longtext NOT NULL COMMENT '图片',
  `neirong` longtext NOT NULL COMMENT '内容',
  `fabushijian` date DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1711678246615 DEFAULT CHARSET=utf8 COMMENT='新闻资讯';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xinwenzixun`
--

LOCK TABLES `xinwenzixun` WRITE;
/*!40000 ALTER TABLE `xinwenzixun` DISABLE KEYS */;
INSERT INTO `xinwenzixun` VALUES (31,'2024-03-29 02:05:06','标题1','简介1','file/xinwenzixunTupian1.jpg,file/xinwenzixunTupian2.jpg,file/xinwenzixunTupian3.jpg','内容1','2024-03-29'),(32,'2024-03-29 02:05:06','标题2','简介2','file/xinwenzixunTupian2.jpg,file/xinwenzixunTupian3.jpg,file/xinwenzixunTupian4.jpg','内容2','2024-03-29'),(33,'2024-03-29 02:05:06','标题3','简介3','file/xinwenzixunTupian3.jpg,file/xinwenzixunTupian4.jpg,file/xinwenzixunTupian5.jpg','内容3','2024-03-29'),(34,'2024-03-29 02:05:06','标题4','简介4','file/xinwenzixunTupian4.jpg,file/xinwenzixunTupian5.jpg,file/xinwenzixunTupian6.jpg','内容4','2024-03-29'),(35,'2024-03-29 02:05:06','标题5','简介5','file/xinwenzixunTupian5.jpg,file/xinwenzixunTupian6.jpg,file/xinwenzixunTupian7.jpg','内容5','2024-03-29'),(36,'2024-03-29 02:05:06','标题6','简介6','file/xinwenzixunTupian6.jpg,file/xinwenzixunTupian7.jpg,file/xinwenzixunTupian8.jpg','内容6','2024-03-29'),(1711678246614,'2024-03-29 02:10:46','某炼油厂盲板管理系统','某炼油厂盲板管理系统','file/1711678242396.jpg','<p><span style=\"color: rgb(255, 255, 255); background-color: rgb(47, 50, 59); font-size: 22px;\">某炼油厂盲板管理系统某炼油厂盲板管理系统某炼油厂盲板管理系统某炼油厂盲板管理系统某炼油厂盲板管理系统某炼油厂盲板管理系统</span></p>','2024-03-29');
/*!40000 ALTER TABLE `xinwenzixun` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) NOT NULL COMMENT '用户账号',
  `yonghumima` varchar(200) NOT NULL COMMENT '用户密码',
  `yonghuxingming` varchar(200) NOT NULL COMMENT '用户姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1711678281682 DEFAULT CHARSET=utf8 COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (41,'2024-03-29 02:05:06','用户账号1','123456','用户姓名1','file/yonghuTouxiang1.jpg','男','19819881111'),(42,'2024-03-29 02:05:06','用户账号2','123456','用户姓名2','file/yonghuTouxiang2.jpg','男','19819881112'),(43,'2024-03-29 02:05:06','用户账号3','123456','用户姓名3','file/yonghuTouxiang3.jpg','男','19819881113'),(44,'2024-03-29 02:05:06','用户账号4','123456','用户姓名4','file/yonghuTouxiang4.jpg','男','19819881114'),(45,'2024-03-29 02:05:06','用户账号5','123456','用户姓名5','file/yonghuTouxiang5.jpg','男','19819881115'),(1711678281681,'2024-03-29 02:11:21','11','11','李玉','file/1711678277104.jpg','女','13112121212');
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-04-12 16:04:08
