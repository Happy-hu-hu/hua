-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: springboot602gifq7
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `springboot602gifq7`
--

/*!40000 DROP DATABASE IF EXISTS `springboot602gifq7`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `springboot602gifq7` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `springboot602gifq7`;

--
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `address` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `address` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '地址',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '收货人',
  `phone` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '电话',
  `isdefault` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '是否默认地址[是/否]',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='地址';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (1,'2026-02-04 08:41:52',11,'宇宙银河系金星1号','金某','13823888881','是'),(2,'2026-02-04 08:41:52',12,'宇宙银河系木星1号','木某','13823888882','是'),(3,'2026-02-04 08:41:52',13,'宇宙银河系水星1号','水某','13823888883','是'),(4,'2026-02-04 08:41:52',14,'宇宙银河系火星1号','火某','13823888884','是'),(5,'2026-02-04 08:41:52',15,'宇宙银河系土星1号','土某','13823888885','是'),(6,'2026-02-04 08:41:52',16,'宇宙银河系月球1号','月某','13823888886','是'),(7,'2026-02-04 08:41:52',17,'宇宙银河系黑洞1号','黑某','13823888887','是'),(8,'2026-02-04 08:41:52',18,'宇宙银河系地球1号','地某','13823888888','是');
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cart` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT 'xianhuashangpin' COMMENT '商品表名',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `goodid` bigint(20) NOT NULL COMMENT '商品id',
  `goodname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `buynumber` int(11) NOT NULL COMMENT '购买数量',
  `price` double DEFAULT NULL COMMENT '单价',
  `discountprice` double DEFAULT NULL COMMENT '会员价',
  PRIMARY KEY (`id`),
  KEY `price` (`price`),
  KEY `discountprice` (`discountprice`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`price`) REFERENCES `xianhuashangpin` (`price`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`discountprice`) REFERENCES `xianhuashangpin` (`vipprice`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='购物车表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chargerecord`
--

DROP TABLE IF EXISTS `chargerecord`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chargerecord` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色',
  `amount` double NOT NULL COMMENT '金额',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='充值记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chargerecord`
--

LOCK TABLES `chargerecord` WRITE;
/*!40000 ALTER TABLE `chargerecord` DISABLE KEYS */;
INSERT INTO `chargerecord` VALUES (1,'2026-02-04 08:41:52',1,'用户名1','角色1',1),(2,'2026-02-04 08:41:52',2,'用户名2','角色2',2),(3,'2026-02-04 08:41:52',3,'用户名3','角色3',3),(4,'2026-02-04 08:41:52',4,'用户名4','角色4',4),(5,'2026-02-04 08:41:52',5,'用户名5','角色5',5),(6,'2026-02-04 08:41:52',6,'用户名6','角色6',6),(7,'2026-02-04 08:41:52',7,'用户名7','角色7',7),(8,'2026-02-04 08:41:52',8,'用户名8','角色8',8);
/*!40000 ALTER TABLE `chargerecord` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat`
--

DROP TABLE IF EXISTS `chat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chat` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `adminid` bigint(20) DEFAULT NULL COMMENT '管理员id',
  `ask` longtext COLLATE utf8mb4_unicode_ci COMMENT '提问',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复',
  `isreply` int(11) DEFAULT NULL COMMENT '是否回复',
  `isread` int(11) DEFAULT '0' COMMENT '已读/未读(1:已读,0:未读)',
  `uname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `uimage` longtext COLLATE utf8mb4_unicode_ci COMMENT '用户头像',
  `type` int(11) DEFAULT '1' COMMENT '内容类型(1:文本,2:图片,3:视频,4:文件,5:表情)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='在线咨询';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat`
--

LOCK TABLES `chat` WRITE;
/*!40000 ALTER TABLE `chat` DISABLE KEYS */;
INSERT INTO `chat` VALUES (1,'2026-02-04 08:41:52',1,1,'提问1','回复1',1,1,'用户名1','upload/chat_uimage1.jpg,upload/chat_uimage2.jpg,upload/chat_uimage3.jpg',1),(2,'2026-02-04 08:41:52',2,2,'提问2','回复2',2,2,'用户名2','upload/chat_uimage2.jpg,upload/chat_uimage3.jpg,upload/chat_uimage4.jpg',2),(3,'2026-02-04 08:41:52',3,3,'提问3','回复3',3,3,'用户名3','upload/chat_uimage3.jpg,upload/chat_uimage4.jpg,upload/chat_uimage5.jpg',3),(4,'2026-02-04 08:41:52',4,4,'提问4','回复4',4,4,'用户名4','upload/chat_uimage4.jpg,upload/chat_uimage5.jpg,upload/chat_uimage6.jpg',4),(5,'2026-02-04 08:41:52',5,5,'提问5','回复5',5,5,'用户名5','upload/chat_uimage5.jpg,upload/chat_uimage6.jpg,upload/chat_uimage7.jpg',5),(6,'2026-02-04 08:41:52',6,6,'提问6','回复6',6,6,'用户名6','upload/chat_uimage6.jpg,upload/chat_uimage7.jpg,upload/chat_uimage8.jpg',6),(7,'2026-02-04 08:41:52',7,7,'提问7','回复7',7,7,'用户名7','upload/chat_uimage7.jpg,upload/chat_uimage8.jpg,upload/chat_uimage1.jpg',7),(8,'2026-02-04 08:41:52',8,8,'提问8','回复8',8,8,'用户名8','upload/chat_uimage8.jpg,upload/chat_uimage1.jpg,upload/chat_uimage2.jpg',8);
/*!40000 ALTER TABLE `chat` ENABLE KEYS */;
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
  `value` varchar(200) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  `type` int(11) DEFAULT NULL COMMENT '参数类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'picture1','upload/picture1.jpg',NULL,1),(2,'picture2','upload/picture2.jpg',NULL,1),(3,'picture3','upload/picture3.jpg',NULL,1),(11,'baidu','{\"appId\":\"49214550\",\"apiKey\":\"7Otjpv2kn0ljQk45qXOXh5MO\",\"secretKey\":\"BMfbXRbTIVaB4C3SbRTtGqDv1wHDvyXS\"}',NULL,2),(21,'bLoginBackgroundImg','',NULL,3),(22,'bRegisterBackgroundImg','',NULL,3),(23,'bIndexBackgroundImg','',NULL,3),(24,'bTopLogo','',NULL,3),(25,'bHomeLogo','',NULL,3),(26,'fLoginBackgroundImg','',NULL,3),(27,'fRegisterBackgroudImg','',NULL,3),(28,'fTopLogo','',NULL,3);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussxianhuashangpin`
--

DROP TABLE IF EXISTS `discussxianhuashangpin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussxianhuashangpin` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `score` double DEFAULT NULL COMMENT '评分',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `istop` int(11) DEFAULT '0' COMMENT '置顶(1:置顶,0:非置顶)',
  `tuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '赞用户ids',
  `cuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '踩用户ids',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='鲜花商品评论';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussxianhuashangpin`
--

LOCK TABLES `discussxianhuashangpin` WRITE;
/*!40000 ALTER TABLE `discussxianhuashangpin` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussxianhuashangpin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `introduction` longtext COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发布人',
  `headportrait` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='平台公告';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (1,'2026-02-04 08:41:52','紧急停机通知','系统考核提升技能','upload/news_picture1.jpg','因突发故障，将于1小时后紧急停机进行处理','发布人1','upload/news_headportrait1.jpg'),(2,'2026-02-04 08:41:52','支付系统优化通知','故障处理确保运转','upload/news_picture2.jpg','支付系统已优化，支付流程更便捷','发布人2','upload/news_headportrait2.jpg'),(3,'2026-02-04 08:41:52','新政策解读公告','新菜上线系统同步','upload/news_picture3.jpg','对最新发布的XX政策进行详细解读','发布人3','upload/news_headportrait3.jpg'),(4,'2026-02-04 08:41:52','服务条款更新通知','系统对接数据同步','upload/news_picture4.jpg','服务条款有更新，请重新确认','发布人4','upload/news_headportrait4.jpg'),(5,'2026-02-04 08:41:52','网站界面改版通知','团体订单提前规划','upload/news_picture5.jpg','网站将进行界面改版，提升用户体验','发布人5','upload/news_headportrait5.jpg'),(6,'2026-02-04 08:41:52','安全漏洞修复公告','外卖通道专属排单','upload/news_picture6.jpg','已成功修复XX安全漏洞，保障系统安全','发布人6','upload/news_headportrait6.jpg'),(7,'2026-02-04 08:41:52','隐私政策变更通知','异常处理规范流程','upload/news_picture7.jpg','隐私政策发生变更，请知悉','发布人7','upload/news_headportrait7.jpg'),(8,'2026-02-04 08:41:52','系统软件升级通知','权限优化各司其职','upload/news_picture8.jpg','本次升级将优化系统性能，修复部分已知问题','发布人8','upload/news_headportrait8.jpg');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `orderid` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '订单编号',
  `goodid` bigint(20) NOT NULL COMMENT '商品id',
  `goodname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `buynumber` int(11) DEFAULT NULL COMMENT '购买数量',
  `price` double DEFAULT NULL COMMENT '单价',
  `total` double DEFAULT NULL COMMENT '总价',
  `type` int(11) DEFAULT NULL COMMENT '支付类型',
  `status` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '订单状态',
  `address` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  `tel` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话',
  `consignee` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '收货人',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) DEFAULT NULL COMMENT '用户id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT 'xianhuashangpin' COMMENT '商品表名',
  `discountprice` double DEFAULT '0' COMMENT '折扣价格',
  `discounttotal` double DEFAULT '0' COMMENT '折扣总价格',
  `logistics` longtext COLLATE utf8mb4_unicode_ci COMMENT '物流',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户角色',
  `returnreason` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '退货原因',
  PRIMARY KEY (`id`),
  UNIQUE KEY `orderid` (`orderid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `peisonganpai`
--

DROP TABLE IF EXISTS `peisonganpai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `peisonganpai` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `orderid` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '订单编号',
  `goodname` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '鲜花名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `buynumber` int(11) DEFAULT NULL COMMENT '购买数量',
  `price` double DEFAULT NULL COMMENT '单价',
  `total` double DEFAULT NULL COMMENT '总价',
  `address` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `lianxifangshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系方式',
  `peisongzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '配送状态',
  `anpaishijian` datetime DEFAULT NULL COMMENT '安排时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='配送安排';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `peisonganpai`
--

LOCK TABLES `peisonganpai` WRITE;
/*!40000 ALTER TABLE `peisonganpai` DISABLE KEYS */;
INSERT INTO `peisonganpai` VALUES (1,'2026-02-04 08:41:52','订单编号1','玫瑰','upload/peisonganpai_玫瑰1.jpg,upload/peisonganpai_玫瑰2.jpg,upload/peisonganpai_玫瑰3.jpg',1,99.9,1,'黑龙江省哈尔滨市南岗区果戈里大街327号','006','姓名1','13466667776','已签收','2026-02-04 16:41:52'),(2,'2026-02-04 08:41:52','订单编号2','黄色郁金香','upload/peisonganpai_黄色郁金香1.jpg,upload/peisonganpai_黄色郁金香2.jpg,upload/peisonganpai_黄色郁金香3.jpg',2,99.9,2,'福建省福州市鼓楼区东街口1号','018','姓名2','15299900008','已签收','2026-02-04 16:41:52'),(3,'2026-02-04 08:41:52','订单编号3','粉色满天星','upload/peisonganpai_粉色满天星1.jpg,upload/peisonganpai_粉色满天星2.jpg,upload/peisonganpai_粉色满天星3.jpg',3,99.9,3,'安徽省合肥市庐阳区长江中路98号','016','姓名3','15477788886','已签收','2026-02-04 16:41:52'),(4,'2026-02-04 08:41:52','订单编号4','百合','upload/peisonganpai_百合1.jpg,upload/peisonganpai_百合2.jpg,upload/peisonganpai_百合3.jpg',4,99.9,4,'云南省昆明市五华区北京路155号','003','姓名4','13733334443','已签收','2026-02-04 16:41:52'),(5,'2026-02-04 08:41:52','订单编号5','康乃馨','upload/peisonganpai_康乃馨1.jpg,upload/peisonganpai_康乃馨2.jpg,upload/peisonganpai_康乃馨3.jpg',5,99.9,5,'山东省济南市历下区泉城路188号','004','姓名5','13644445554','已签收','2026-02-04 16:41:52'),(6,'2026-02-04 08:41:52','订单编号6','满天星','upload/peisonganpai_满天星1.jpg,upload/peisonganpai_满天星2.jpg,upload/peisonganpai_满天星3.jpg',6,99.9,6,'湖北省武汉市江汉区解放大道690号','012','姓名6','15833344442','已签收','2026-02-04 16:41:52'),(7,'2026-02-04 08:41:52','订单编号7','向日葵','upload/peisonganpai_向日葵1.jpg,upload/peisonganpai_向日葵2.jpg,upload/peisonganpai_向日葵3.jpg',7,99.9,7,'上海市浦东新区张江高科技园区科苑路88号','009','姓名7','13199990009','已签收','2026-02-04 16:41:52'),(8,'2026-02-04 08:41:52','订单编号8','白玫瑰','upload/peisonganpai_白玫瑰1.jpg,upload/peisonganpai_白玫瑰2.jpg,upload/peisonganpai_白玫瑰3.jpg',8,99.9,8,'陕西省西安市雁塔区长安南路45号','015','姓名8','15566677775','已签收','2026-02-04 16:41:52');
/*!40000 ALTER TABLE `peisonganpai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qianshouxinxi`
--

DROP TABLE IF EXISTS `qianshouxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `qianshouxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `orderid` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '订单编号',
  `goodname` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '鲜花名称',
  `buynumber` int(11) DEFAULT NULL COMMENT '购买数量',
  `price` double DEFAULT NULL COMMENT '单价',
  `total` double DEFAULT NULL COMMENT '总价',
  `address` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `lianxifangshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系方式',
  `qianshoutupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `qianshoushijian` datetime DEFAULT NULL COMMENT '签收时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='签收信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qianshouxinxi`
--

LOCK TABLES `qianshouxinxi` WRITE;
/*!40000 ALTER TABLE `qianshouxinxi` DISABLE KEYS */;
INSERT INTO `qianshouxinxi` VALUES (1,'2026-02-04 08:41:52','订单编号1','玫瑰',1,99.9,1,'黑龙江省哈尔滨市南岗区果戈里大街327号','006','姓名1','13466667776','upload/qianshouxinxi_玫瑰1.jpg,upload/qianshouxinxi_玫瑰2.jpg,upload/qianshouxinxi_玫瑰3.jpg','2026-02-04 16:41:52'),(2,'2026-02-04 08:41:52','订单编号2','黄色郁金香',2,99.9,2,'福建省福州市鼓楼区东街口1号','018','姓名2','15299900008','upload/qianshouxinxi_黄色郁金香1.jpg,upload/qianshouxinxi_黄色郁金香2.jpg,upload/qianshouxinxi_黄色郁金香3.jpg','2026-02-04 16:41:52'),(3,'2026-02-04 08:41:52','订单编号3','粉色满天星',3,99.9,3,'安徽省合肥市庐阳区长江中路98号','016','姓名3','15477788886','upload/qianshouxinxi_粉色满天星1.jpg,upload/qianshouxinxi_粉色满天星2.jpg,upload/qianshouxinxi_粉色满天星3.jpg','2026-02-04 16:41:52'),(4,'2026-02-04 08:41:52','订单编号4','百合',4,99.9,4,'云南省昆明市五华区北京路155号','003','姓名4','13733334443','upload/qianshouxinxi_百合1.jpg,upload/qianshouxinxi_百合2.jpg,upload/qianshouxinxi_百合3.jpg','2026-02-04 16:41:52'),(5,'2026-02-04 08:41:52','订单编号5','康乃馨',5,99.9,5,'山东省济南市历下区泉城路188号','004','姓名5','13644445554','upload/qianshouxinxi_康乃馨1.jpg,upload/qianshouxinxi_康乃馨2.jpg,upload/qianshouxinxi_康乃馨3.jpg','2026-02-04 16:41:52'),(6,'2026-02-04 08:41:52','订单编号6','满天星',6,99.9,6,'湖北省武汉市江汉区解放大道690号','012','姓名6','15833344442','upload/qianshouxinxi_满天星1.jpg,upload/qianshouxinxi_满天星2.jpg,upload/qianshouxinxi_满天星3.jpg','2026-02-04 16:41:52'),(7,'2026-02-04 08:41:52','订单编号7','向日葵',7,99.9,7,'上海市浦东新区张江高科技园区科苑路88号','009','姓名7','13199990009','upload/qianshouxinxi_向日葵1.jpg,upload/qianshouxinxi_向日葵2.jpg,upload/qianshouxinxi_向日葵3.jpg','2026-02-04 16:41:52'),(8,'2026-02-04 08:41:52','订单编号8','白玫瑰',8,99.9,8,'陕西省西安市雁塔区长安南路45号','015','姓名8','15566677775','upload/qianshouxinxi_白玫瑰1.jpg,upload/qianshouxinxi_白玫瑰2.jpg,upload/qianshouxinxi_白玫瑰3.jpg','2026-02-04 16:41:52');
/*!40000 ALTER TABLE `qianshouxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `syslog`
--

DROP TABLE IF EXISTS `syslog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `syslog` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `operation` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户操作',
  `method` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '请求方法',
  `params` longtext COLLATE utf8mb4_unicode_ci COMMENT '请求参数',
  `time` bigint(20) DEFAULT NULL COMMENT '请求时长(毫秒)',
  `ip` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'IP地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统日志';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `syslog`
--

LOCK TABLES `syslog` WRITE;
/*!40000 ALTER TABLE `syslog` DISABLE KEYS */;
/*!40000 ALTER TABLE `syslog` ENABLE KEYS */;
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
  `token` varchar(255) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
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
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '管理员' COMMENT '角色',
  `image` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2026-02-04 08:41:52','admin','admin','管理员','upload/image1.jpg');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xianhualeixing`
--

DROP TABLE IF EXISTS `xianhualeixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xianhualeixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xianhualeixing` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '鲜花类型',
  PRIMARY KEY (`id`),
  UNIQUE KEY `xianhualeixing` (`xianhualeixing`),
  KEY `xianhualeixing_89z5` (`xianhualeixing`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='鲜花类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xianhualeixing`
--

LOCK TABLES `xianhualeixing` WRITE;
/*!40000 ALTER TABLE `xianhualeixing` DISABLE KEYS */;
INSERT INTO `xianhualeixing` VALUES (1,'2026-02-04 08:41:52','蔷薇科'),(2,'2026-02-04 08:41:52','百合科'),(3,'2026-02-04 08:41:52','石竹科'),(4,'2026-02-04 08:41:52','菊科'),(5,'2026-02-04 08:41:52','鲜花类型5'),(6,'2026-02-04 08:41:52','鲜花类型6'),(7,'2026-02-04 08:41:52','鲜花类型7'),(8,'2026-02-04 08:41:52','鲜花类型8');
/*!40000 ALTER TABLE `xianhualeixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xianhuashangpin`
--

DROP TABLE IF EXISTS `xianhuashangpin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xianhuashangpin` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xianhuamingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '鲜花名称',
  `xianhualeixing` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '鲜花类型',
  `huayu` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '话语',
  `shiyongchangjing` longtext COLLATE utf8mb4_unicode_ci COMMENT '适用场景',
  `xianhuatupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '鲜花图片',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  `onelimittimes` int(11) DEFAULT '-1' COMMENT '单限',
  `alllimittimes` int(11) DEFAULT '-1' COMMENT '库存',
  `price` double NOT NULL DEFAULT '0' COMMENT '价格',
  `vipprice` double DEFAULT '-1' COMMENT '会员价',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `discussnum` int(11) DEFAULT '0' COMMENT '评论数',
  `totalscore` double DEFAULT '0' COMMENT '评分',
  `onshelves` int(11) DEFAULT '1' COMMENT '是否上架(1:上架，0:下架)',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`),
  KEY `xianhuashangpin_price` (`price`),
  KEY `xianhuashangpin_vipprice` (`vipprice`),
  KEY `xianhualeixing` (`xianhualeixing`),
  CONSTRAINT `xianhuashangpin_ibfk_1` FOREIGN KEY (`xianhualeixing`) REFERENCES `xianhualeixing` (`xianhualeixing`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='鲜花商品';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xianhuashangpin`
--

LOCK TABLES `xianhuashangpin` WRITE;
/*!40000 ALTER TABLE `xianhuashangpin` DISABLE KEYS */;
INSERT INTO `xianhuashangpin` VALUES (1,'2026-02-04 08:41:52','玫瑰','蔷薇科','爱情与浪漫','婚庆表白','upload/xianhuashangpin_玫瑰1.jpg,upload/xianhuashangpin_玫瑰2.jpg,upload/xianhuashangpin_玫瑰3.jpg','2026-02-04 16:41:52',1,99,99.9,1,'2026-02-04 16:41:52',0,0,1,1),(2,'2026-02-04 08:41:52','黄色郁金香','百合科','财富友谊','开业赠礼朋友聚会','upload/xianhuashangpin_黄色郁金香1.jpg,upload/xianhuashangpin_黄色郁金香2.jpg,upload/xianhuashangpin_黄色郁金香3.jpg','2026-02-04 16:41:52',2,99,99.9,2,'2026-02-04 16:41:52',0,0,1,2),(3,'2026-02-04 08:41:52','粉色满天星','石竹科','浪漫青春','花束配材生日','upload/xianhuashangpin_粉色满天星1.jpg,upload/xianhuashangpin_粉色满天星2.jpg,upload/xianhuashangpin_粉色满天星3.jpg','2026-02-04 16:41:52',3,99,99.9,3,'2026-02-04 16:41:52',0,0,1,3),(4,'2026-02-04 08:41:52','百合','百合科','纯洁祝福','乔迁祝寿','upload/xianhuashangpin_百合1.jpg,upload/xianhuashangpin_百合2.jpg,upload/xianhuashangpin_百合3.jpg','2026-02-04 16:41:52',4,99,99.9,4,'2026-02-04 16:41:52',0,0,1,4),(5,'2026-02-04 08:41:52','康乃馨','石竹科','母爱尊敬','母亲节探望','upload/xianhuashangpin_康乃馨1.jpg,upload/xianhuashangpin_康乃馨2.jpg,upload/xianhuashangpin_康乃馨3.jpg','2026-02-04 16:41:52',5,99,99.9,5,'2026-02-04 16:41:52',0,0,1,5),(6,'2026-02-04 08:41:52','满天星','石竹科','思念清纯','配花礼盒装饰','upload/xianhuashangpin_满天星1.jpg,upload/xianhuashangpin_满天星2.jpg,upload/xianhuashangpin_满天星3.jpg','2026-02-04 16:41:52',6,99,99.9,6,'2026-02-04 16:41:52',0,0,1,6),(7,'2026-02-04 08:41:52','向日葵','菊科','阳光活力','开业庆典生日','upload/xianhuashangpin_向日葵1.jpg,upload/xianhuashangpin_向日葵2.jpg,upload/xianhuashangpin_向日葵3.jpg','2026-02-04 16:41:52',7,99,99.9,7,'2026-02-04 16:41:52',0,0,1,7),(8,'2026-02-04 08:41:52','白玫瑰','蔷薇科','纯洁高贵','婚礼布置祭奠','upload/xianhuashangpin_白玫瑰1.jpg,upload/xianhuashangpin_白玫瑰2.jpg,upload/xianhuashangpin_白玫瑰3.jpg','2026-02-04 16:41:52',8,99,99.9,8,'2026-02-04 16:41:52',0,0,1,8);
/*!40000 ALTER TABLE `xianhuashangpin` ENABLE KEYS */;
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
  `zhanghao` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '账号',
  `xingming` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '姓名',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `lianxifangshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系方式',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `money` double DEFAULT '0' COMMENT '余额',
  `vip` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '否' COMMENT '是否会员',
  `pquestion` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '密保问题',
  `panswer` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '密保答案',
  `status` int(11) DEFAULT '0' COMMENT '状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `zhanghao` (`zhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (11,'2026-02-04 08:41:52','006','赵静','123456','女','13466667776','upload/yonghu_touxiang1.jpg',200,'否','密保问题1','密保答案1',0),(12,'2026-02-04 08:41:52','018','邓琪','123456','女','15299900008','upload/yonghu_touxiang2.jpg',200,'否','密保问题2','密保答案2',0),(13,'2026-02-04 08:41:52','016','梁艳','123456','女','15477788886','upload/yonghu_touxiang3.jpg',200,'否','密保问题3','密保答案3',0),(14,'2026-02-04 08:41:52','003','张伟','123456','男','13733334443','upload/yonghu_touxiang4.jpg',200,'否','密保问题4','密保答案4',0),(15,'2026-02-04 08:41:52','004','王丽','123456','女','13644445554','upload/yonghu_touxiang5.jpg',200,'否','密保问题5','密保答案5',0),(16,'2026-02-04 08:41:52','012','胡燕','123456','女','15833344442','upload/yonghu_touxiang6.jpg',200,'否','密保问题6','密保答案6',0),(17,'2026-02-04 08:41:52','009','郑明','123456','男','13199990009','upload/yonghu_touxiang7.jpg',200,'否','密保问题7','密保答案7',0),(18,'2026-02-04 08:41:52','015','罗勇','123456','男','15566677775','upload/yonghu_touxiang8.jpg',200,'否','密保问题8','密保答案8',0);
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

-- Dump completed on 2026-02-04 18:10:35
