-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl8428495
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
-- Current Database: `cl8428495`
--

/*!40000 DROP DATABASE IF EXISTS `cl8428495`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl8428495` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl8428495`;

--
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `address` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `address` varchar(200) NOT NULL COMMENT '地址',
  `name` varchar(200) DEFAULT NULL COMMENT '收货人',
  `phone` varchar(200) DEFAULT NULL COMMENT '电话',
  `isdefault` varchar(200) DEFAULT NULL COMMENT '是否默认地址',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COMMENT='地址';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (1,'2024-01-20 06:25:38','地址1','张三','19819881111','是',11),(2,'2024-01-20 06:25:38','地址2','李四','19819882222','是',12),(3,'2024-01-20 06:25:38','地址3','王五','19819883333','是',13),(4,'2024-01-20 06:25:38','地址4','赵六','19819884444','是',14),(5,'2024-01-20 06:25:38','地址5','孙七','19819885555','是',15),(6,'2024-01-20 06:25:38','地址6','周八','19819886666','是',16);
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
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
-- Table structure for table `jihuaqianding`
--

DROP TABLE IF EXISTS `jihuaqianding`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jihuaqianding` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mudedi` varchar(200) NOT NULL COMMENT '目的地',
  `jiaotongfangshi` varchar(200) NOT NULL COMMENT '交通方式',
  `xiangmumingcheng` varchar(200) NOT NULL COMMENT '项目名称',
  `zhusu` varchar(200) DEFAULT NULL COMMENT '住宿',
  `lvyoushijian` datetime NOT NULL COMMENT '旅游时间',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `yusuan` double NOT NULL COMMENT '预算',
  `qiandingshijian` datetime DEFAULT NULL COMMENT '签订时间',
  `zhuyishixiang` varchar(200) DEFAULT NULL COMMENT '注意事项',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1705732901897 DEFAULT CHARSET=utf8 COMMENT='计划签订';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jihuaqianding`
--

LOCK TABLES `jihuaqianding` WRITE;
/*!40000 ALTER TABLE `jihuaqianding` DISABLE KEYS */;
INSERT INTO `jihuaqianding` VALUES (101,'2024-01-20 06:25:38','目的地1','交通方式1','项目名称1','住宿1','2024-01-20 14:25:38','用户账号1','用户姓名1',1,'2024-01-20 14:25:38','注意事项1',1),(102,'2024-01-20 06:25:38','目的地2','交通方式2','项目名称2','住宿2','2024-01-20 14:25:38','用户账号2','用户姓名2',2,'2024-01-20 14:25:38','注意事项2',2),(103,'2024-01-20 06:25:38','目的地3','交通方式3','项目名称3','住宿3','2024-01-20 14:25:38','用户账号3','用户姓名3',3,'2024-01-20 14:25:38','注意事项3',3),(104,'2024-01-20 06:25:38','目的地4','交通方式4','项目名称4','住宿4','2024-01-20 14:25:38','用户账号4','用户姓名4',4,'2024-01-20 14:25:38','注意事项4',4),(105,'2024-01-20 06:25:38','目的地5','交通方式5','项目名称5','住宿5','2024-01-20 14:25:38','用户账号5','用户姓名5',5,'2024-01-20 14:25:38','注意事项5',5),(106,'2024-01-20 06:25:38','目的地6','交通方式6','项目名称6','住宿6','2024-01-20 14:25:38','用户账号6','用户姓名6',6,'2024-01-20 14:25:38','注意事项6',6),(1705732901896,'2024-01-20 06:41:41','广东','飞机','和林','酒店','2024-01-20 14:41:07','11','11',100,'2024-01-20 14:41:40','1',1705732553888);
/*!40000 ALTER TABLE `jihuaqianding` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lvxingshe`
--

DROP TABLE IF EXISTS `lvxingshe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lvxingshe` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `lvxingshezhanghao` varchar(200) NOT NULL COMMENT '旅行社账号',
  `lvxingshemima` varchar(200) NOT NULL COMMENT '旅行社密码',
  `lvxingshexingming` varchar(200) NOT NULL COMMENT '旅行社姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihao` varchar(200) DEFAULT NULL COMMENT '手机号',
  `shenfenzhenghao` varchar(200) DEFAULT NULL COMMENT '身份证号',
  PRIMARY KEY (`id`),
  UNIQUE KEY `lvxingshezhanghao` (`lvxingshezhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1705732432523 DEFAULT CHARSET=utf8 COMMENT='旅行社';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lvxingshe`
--

LOCK TABLES `lvxingshe` WRITE;
/*!40000 ALTER TABLE `lvxingshe` DISABLE KEYS */;
INSERT INTO `lvxingshe` VALUES (51,'2024-01-20 06:25:38','旅行社账号1','123456','旅行社姓名1','file/lvxingsheTouxiang1.jpg','男','19819881111','441622200101010001'),(52,'2024-01-20 06:25:38','旅行社账号2','123456','旅行社姓名2','file/lvxingsheTouxiang2.jpg','男','19819881112','441622200202020002'),(53,'2024-01-20 06:25:38','旅行社账号3','123456','旅行社姓名3','file/lvxingsheTouxiang3.jpg','男','19819881113','441622200303030003'),(54,'2024-01-20 06:25:38','旅行社账号4','123456','旅行社姓名4','file/lvxingsheTouxiang4.jpg','男','19819881114','441622200404040004'),(55,'2024-01-20 06:25:38','旅行社账号5','123456','旅行社姓名5','file/lvxingsheTouxiang5.jpg','男','19819881115','441622200505050005'),(56,'2024-01-20 06:25:38','旅行社账号6','123456','旅行社姓名6','file/lvxingsheTouxiang6.jpg','男','19819881116','441622200606060006'),(1705732432522,'2024-01-20 06:33:52','33','33','李云刚','file/1705732418140.jpg','男','13215151515','441251201212122121');
/*!40000 ALTER TABLE `lvxingshe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lvyoujihua`
--

DROP TABLE IF EXISTS `lvyoujihua`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lvyoujihua` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mudedi` varchar(200) DEFAULT NULL COMMENT '目的地',
  `jiaotongfangshi` varchar(200) DEFAULT NULL COMMENT '交通方式',
  `xiangmumingcheng` varchar(200) DEFAULT NULL COMMENT '项目名称',
  `lvyoushijian` datetime NOT NULL COMMENT '旅游时间',
  `zhusu` varchar(200) DEFAULT NULL COMMENT '住宿',
  `yusuan` double NOT NULL COMMENT '预算',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `zhuyishixiang` varchar(200) DEFAULT NULL COMMENT '注意事项',
  `lvxingshezhanghao` varchar(200) DEFAULT NULL COMMENT '旅行社账号',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1705732989188 DEFAULT CHARSET=utf8 COMMENT='旅游计划';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lvyoujihua`
--

LOCK TABLES `lvyoujihua` WRITE;
/*!40000 ALTER TABLE `lvyoujihua` DISABLE KEYS */;
INSERT INTO `lvyoujihua` VALUES (91,'2024-01-20 06:25:38','目的地1','交通方式1','项目名称1','2024-01-20 14:25:38','酒店',1,1,'注意事项1','旅行社账号1','用户账号1'),(92,'2024-01-20 06:25:38','目的地2','交通方式2','项目名称2','2024-01-20 14:25:38','酒店',2,2,'注意事项2','旅行社账号2','用户账号2'),(93,'2024-01-20 06:25:38','目的地3','交通方式3','项目名称3','2024-01-20 14:25:38','酒店',3,3,'注意事项3','旅行社账号3','用户账号3'),(94,'2024-01-20 06:25:38','目的地4','交通方式4','项目名称4','2024-01-20 14:25:38','酒店',4,4,'注意事项4','旅行社账号4','用户账号4'),(95,'2024-01-20 06:25:38','目的地5','交通方式5','项目名称5','2024-01-20 14:25:38','酒店',5,5,'注意事项5','旅行社账号5','用户账号5'),(96,'2024-01-20 06:25:38','目的地6','交通方式6','项目名称6','2024-01-20 14:25:38','酒店',6,6,'注意事项6','旅行社账号6','用户账号6'),(1705732875658,'2024-01-20 06:41:15','广东','飞机','和林','2024-01-20 14:41:07','酒店',100,1705732432522,'1','33','11'),(1705732989187,'2024-01-20 06:43:08','广东','飞机','礼盒','2024-01-20 14:42:59','酒店',101,1705732432522,'1','33','11');
/*!40000 ALTER TABLE `lvyoujihua` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lvyouxinxi`
--

DROP TABLE IF EXISTS `lvyouxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lvyouxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mudedi` varchar(200) NOT NULL COMMENT '目的地',
  `jiaotongfangshi` varchar(200) DEFAULT NULL COMMENT '交通方式',
  `zhusu` varchar(200) DEFAULT NULL COMMENT '住宿',
  `jingdiantuijian` varchar(200) DEFAULT NULL COMMENT '景点推荐',
  `zhuyishixiang` longtext COMMENT '注意事项',
  `lvyoushijian` datetime DEFAULT NULL COMMENT '旅游时间',
  `tupian` longtext COMMENT '图片',
  `groupprice` double DEFAULT NULL COMMENT '团购价',
  `grouppeople` int(11) DEFAULT NULL COMMENT '拼团人数',
  `curpeople` int(11) DEFAULT NULL COMMENT '当前人数',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `price` double DEFAULT NULL COMMENT '价格',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1705732478247 DEFAULT CHARSET=utf8 COMMENT='旅游信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lvyouxinxi`
--

LOCK TABLES `lvyouxinxi` WRITE;
/*!40000 ALTER TABLE `lvyouxinxi` DISABLE KEYS */;
INSERT INTO `lvyouxinxi` VALUES (61,'2024-01-20 06:25:38','目的地1','交通方式1','酒店','景点推荐1','注意事项1','2024-01-20 14:25:38','file/lvyouxinxiTupian1.jpg,file/lvyouxinxiTupian2.jpg,file/lvyouxinxiTupian3.jpg',9.9,2,0,'是','','2024-01-20 14:37:31',99.9),(62,'2024-01-20 06:25:38','目的地2','交通方式2','酒店','景点推荐2','注意事项2','2024-01-20 14:25:38','file/lvyouxinxiTupian2.jpg,file/lvyouxinxiTupian3.jpg,file/lvyouxinxiTupian4.jpg',9.9,2,0,'是','','2024-01-20 14:38:39',99.9),(63,'2024-01-20 06:25:38','目的地3','交通方式3','酒店','景点推荐3','注意事项3','2024-01-20 14:25:38','file/lvyouxinxiTupian3.jpg,file/lvyouxinxiTupian4.jpg,file/lvyouxinxiTupian5.jpg',9.9,2,0,'是','','2024-01-20 14:25:38',99.9),(64,'2024-01-20 06:25:38','目的地4','交通方式4','酒店','景点推荐4','注意事项4','2024-01-20 14:25:38','file/lvyouxinxiTupian4.jpg,file/lvyouxinxiTupian5.jpg,file/lvyouxinxiTupian6.jpg',9.9,2,1,'是','','2024-01-20 14:38:42',99.9),(65,'2024-01-20 06:25:38','目的地5','交通方式5','酒店','景点推荐5','注意事项5','2024-01-20 14:25:38','file/lvyouxinxiTupian5.jpg,file/lvyouxinxiTupian6.jpg,file/lvyouxinxiTupian7.jpg',9.9,2,0,'是','','2024-01-20 14:25:38',99.9),(66,'2024-01-20 06:25:38','目的地6','交通方式6','酒店','景点推荐6','注意事项6','2024-01-20 14:25:38','file/lvyouxinxiTupian6.jpg,file/lvyouxinxiTupian7.jpg,file/lvyouxinxiTupian8.jpg',9.9,2,0,'是','','2024-01-20 14:25:38',99.9),(1705732478246,'2024-01-20 06:34:37','广东','飞机','酒店','深圳','1','2024-01-20 14:34:24','file/1705732468044.jpg',30,2,0,'是','1','2024-01-20 14:39:01',80);
/*!40000 ALTER TABLE `lvyouxinxi` ENABLE KEYS */;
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
INSERT INTO `menu` VALUES (1,'2024-01-20 06:25:38','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\",\"物流\"],\"menu\":\"已完成订单\",\"menuJump\":\"已完成\",\"tableName\":\"orders\"},{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\"],\"menu\":\"商品订单\",\"tableName\":\"orders\"},{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\"],\"menu\":\"拼团中订单\",\"menuJump\":\"拼团中\",\"tableName\":\"orders\"},{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\"],\"menu\":\"已取消订单\",\"menuJump\":\"已取消\",\"tableName\":\"orders\"},{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\"],\"menu\":\"未支付订单\",\"menuJump\":\"未支付\",\"tableName\":\"orders\"},{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\",\"物流\"],\"menu\":\"已退款订单\",\"menuJump\":\"已退款\",\"tableName\":\"orders\"},{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\",\"发货\",\"物流\",\"核销\"],\"menu\":\"已支付订单\",\"menuJump\":\"已支付\",\"tableName\":\"orders\"},{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\",\"物流\"],\"menu\":\"已发货订单\",\"menuJump\":\"已发货\",\"tableName\":\"orders\"}],\"menu\":\"订单管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"},{\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\"},{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"旅行社\",\"menuJump\":\"列表\",\"tableName\":\"lvxingshe\"}],\"fontClass\":\"icon-common3\",\"menu\":\"管理员管理\",\"unicode\":\"&#xeda5;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"查看\"],\"menu\":\"计划签订\",\"menuJump\":\"列表\",\"tableName\":\"jihuaqianding\"}],\"fontClass\":\"icon-common45\",\"menu\":\"计划签订\",\"unicode\":\"&#xef3b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"},{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"fontClass\":\"icon-common45\",\"menu\":\"公告信息\",\"unicode\":\"&#xef3b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"查看\",\"审核\"],\"menu\":\"旅游信息\",\"menuJump\":\"列表\",\"tableName\":\"lvyouxinxi\"}],\"fontClass\":\"icon-common9\",\"menu\":\"旅游信息管理\",\"unicode\":\"&#xedc9;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"查看\"],\"menu\":\"旅游计划\",\"menuJump\":\"列表\",\"tableName\":\"lvyoujihua\"}],\"fontClass\":\"icon-common21\",\"menu\":\"旅游计划管理\",\"unicode\":\"&#xee03;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"新闻资讯管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"查看\"],\"menu\":\"旅游信息\",\"menuJump\":\"列表\",\"tableName\":\"lvyouxinxi\"}],\"menu\":\"旅游信息管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"查看\"],\"menu\":\"计划签订\",\"menuJump\":\"列表\",\"tableName\":\"jihuaqianding\"}],\"fontClass\":\"icon-common45\",\"menu\":\"计划签订\",\"unicode\":\"&#xef3b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\",\"取消拼团\"],\"menu\":\"拼团中订单\",\"menuJump\":\"拼团中\",\"tableName\":\"orders\"}],\"menu\":\"订单管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"查看\",\"签订[1]\",\"签订\"],\"menu\":\"旅游计划\",\"menuJump\":\"列表\",\"tableName\":\"lvyoujihua\"}],\"fontClass\":\"icon-common21\",\"menu\":\"旅游计划管理\",\"unicode\":\"&#xee03;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"新闻资讯管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"查看\"],\"menu\":\"旅游信息\",\"menuJump\":\"列表\",\"tableName\":\"lvyouxinxi\"}],\"menu\":\"旅游信息管理\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"否\",\"roleName\":\"用户\",\"tableName\":\"yonghu\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"查看\",\"新增\",\"修改\",\"删除\",\"发送\"],\"menu\":\"旅游信息\",\"menuJump\":\"列表\",\"tableName\":\"lvyouxinxi\"}],\"fontClass\":\"icon-common9\",\"menu\":\"旅游信息管理\",\"unicode\":\"&#xedc9;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"查看\",\"新增\",\"修改\",\"删除\"],\"menu\":\"旅游计划\",\"menuJump\":\"列表\",\"tableName\":\"lvyoujihua\"}],\"fontClass\":\"icon-common21\",\"menu\":\"旅游计划管理\",\"unicode\":\"&#xee03;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"新增\",\"查看\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"fontClass\":\"icon-common45\",\"menu\":\"公告信息\",\"unicode\":\"&#xef3b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"查看\"],\"menu\":\"计划签订\",\"menuJump\":\"列表\",\"tableName\":\"jihuaqianding\"}],\"fontClass\":\"icon-common45\",\"menu\":\"计划签订\",\"unicode\":\"&#xef3b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\"],\"menu\":\"拼团中订单\",\"menuJump\":\"拼团中\",\"tableName\":\"orders\"}],\"menu\":\"订单管理\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"新闻资讯管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"查看\"],\"menu\":\"旅游信息\",\"menuJump\":\"列表\",\"tableName\":\"lvyouxinxi\"}],\"menu\":\"旅游信息管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"旅行社\",\"tableName\":\"lvxingshe\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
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
  `title` varchar(200) NOT NULL COMMENT '标题',
  `introduction` longtext COMMENT '简介',
  `picture` longtext NOT NULL COMMENT '图片',
  `content` longtext NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1705732491812 DEFAULT CHARSET=utf8 COMMENT='公告信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (31,'2024-01-20 06:25:38','青花瓷','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起','file/newsPicture1.jpg','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起， 隔江千万里，在瓶底书前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起， 晕开了局，如传世的青花瓷自顾自美丽，你眼带笑意，色白花青的锦鲤跃然于碗底，临摹宋体落款时却惦记着你，你隐藏在窑烧里千年的秘密，极细腻犹如绣花针落地，帘外芭蕉惹骤雨门环惹铜绿，而我路过那江南小镇惹了你，在泼墨山水画里，你从墨色深处被隐去，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天色等烟雨 ，而我在等你，月色被打捞起， 晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起 ，晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意。'),(32,'2024-01-20 06:25:38','理想三旬','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在','file/newsPicture2.jpg','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在，青春又醉倒在，籍籍无名的怀，靠嬉笑来虚度，聚散得慷慨，辗转却去不到，对的站台，如果漂泊是成长，必经的路牌，你迷醒岁月中，那贫瘠的未来，像遗憾季节里，未结果的爱，弄脏了每一页诗，吻最疼痛的告白，而风声吹到这，已不需要释怀，就老去吧，孤独别醒来，渴望的离开只是无处停摆就歌唱吧，眼睛眯起来而热泪的崩坏，只是没抵达的存在，就甜蜜地忍耐，繁星润湿窗台，光影跳动着像在，困倦里说爱，再无谓的感慨，以为明白，梦倒塌的地方，今已爬满青苔。'),(33,'2024-01-20 06:25:38','七里香','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠','file/newsPicture3.jpg','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，雨下整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，你是我唯一想要的了解，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，那饱满的稻穗幸福了这个季节，而你的脸颊像田里熟透的番茄，你突然对我说七里香的名字很美，我此刻却只想亲吻你倔强的嘴，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，是我唯一想要的了解。'),(34,'2024-01-20 06:25:38','江南','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸','file/newsPicture4.jpg','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天 抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，相信爱一天抵过永远。在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂。'),(35,'2024-01-20 06:25:38','那些你很冒险的梦','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落','file/newsPicture5.jpg','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心有多执着就加倍心痛，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，我不想放手 你松开的左手，你爱的放纵 我白不回天空，我输了 累了，但你再也 不回头，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，你真的不懂 我的爱已降落。'),(36,'2024-01-20 06:25:38','孤勇者','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望','file/newsPicture6.jpg','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望，不肯哭一场，爱你破烂的衣裳，却敢堵命运的枪，爱你和我那么像，缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，他们说 要戒了你的狂，就像擦掉了污垢，他们说 要顺台阶而上，而代价是低头，那就让我 不可 乘风，你一样骄傲着 那种孤勇，谁说对弈平凡的不算英雄，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你破烂的衣裳 却敢堵命运的枪，爱你和我那么像 缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，你的斑驳 与众不同 与众不同，你的沉默 震耳欲聋 震耳欲聋，You Are The Hero，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你来自于蛮荒 一生不借谁的光，你将造你的城邦 在废墟之上，去吗 去啊 以最卑微的梦，战吗 战啊 以最孤高的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄。'),(1705732491811,'2024-01-20 06:34:50','1','12','file/1705732487673.jpg','<p>1213</p>');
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
  `orderid` varchar(200) NOT NULL COMMENT '订单编号',
  `tablename` varchar(200) DEFAULT NULL COMMENT '商品表名',
  `goodid` bigint(20) NOT NULL COMMENT '商品id',
  `goodname` varchar(200) DEFAULT NULL COMMENT '商品名称',
  `picture` longtext NOT NULL COMMENT '图片',
  `buynumber` int(11) DEFAULT NULL COMMENT '购买数量',
  `price` double DEFAULT NULL COMMENT '单价',
  `discountprice` double DEFAULT NULL COMMENT '折扣价',
  `total` double DEFAULT NULL COMMENT '总价',
  `discounttotal` double DEFAULT NULL COMMENT '折扣总价格',
  `type` varchar(200) DEFAULT NULL COMMENT '支付类型',
  `status` varchar(200) DEFAULT NULL COMMENT '订单状态',
  `address` varchar(200) DEFAULT NULL COMMENT '地址',
  `tel` varchar(200) DEFAULT NULL COMMENT '电话',
  `consignee` varchar(200) DEFAULT NULL COMMENT '收货人',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `logistics` longtext COMMENT '物流',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `groupno` varchar(200) DEFAULT NULL COMMENT '团购编号',
  PRIMARY KEY (`id`),
  UNIQUE KEY `orderid` (`orderid`)
) ENGINE=InnoDB AUTO_INCREMENT=1705732741243 DEFAULT CHARSET=utf8 COMMENT='商品订单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1705732677978,'2024-01-20 06:37:57','202412014375731638804','lvyouxinxi',64,'目的地4','file/lvyouxinxiTupian4.jpg',1,9.9,NULL,9.9,NULL,'3','拼团中',NULL,NULL,NULL,NULL,NULL,1705732553888,NULL),(1705732688449,'2024-01-20 06:38:07','20241201438769525980','lvyouxinxi',1705732478246,'广东','file/1705732468044.jpg',1,30,NULL,30,NULL,'3','已支付',NULL,NULL,NULL,NULL,NULL,1705732553888,'20241201439068878791'),(1705732741242,'2024-01-20 06:39:00','20241201439071267998','lvyouxinxi',1705732478246,'广东','file/1705732468044.jpg',1,30,NULL,30,NULL,'3','已支付',NULL,NULL,NULL,NULL,NULL,1705732531425,'20241201439068878791');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1705732432522,'33','lvxingshe','旅行社','5cmpw49akblu9yxefng3gjvugyfgarlf','2024-01-20 06:33:59','2024-01-20 07:42:33'),(2,1,'admin','users','管理员','ocz3fq5c05n2pdq5sx7u4gdu6vurbtx1','2024-01-20 06:35:00','2024-01-20 07:35:00'),(3,1705732553888,'11','yonghu','用户','iel55ufoyxhbi3bikbgqitvim1khd00z','2024-01-20 06:37:27','2024-01-20 07:39:15'),(4,1705732531425,'22','yonghu','用户','61l4nl8ihrdb67lwk59t54kogptt7yz9','2024-01-20 06:38:36','2024-01-20 07:38:36');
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
INSERT INTO `users` VALUES (1,'2024-01-20 06:25:38','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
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
  `shoujihao` varchar(200) DEFAULT NULL COMMENT '手机号',
  `shenfenzhenghao` varchar(200) DEFAULT NULL COMMENT '身份证号',
  `money` double DEFAULT '0' COMMENT '余额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1705732553889 DEFAULT CHARSET=utf8 COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (41,'2024-01-20 06:25:38','用户账号1','123456','用户姓名1','file/yonghuTouxiang1.jpg','男','19819881111','441622200101010001',200),(42,'2024-01-20 06:25:38','用户账号2','123456','用户姓名2','file/yonghuTouxiang2.jpg','男','19819881112','441622200202020002',200),(43,'2024-01-20 06:25:38','用户账号3','123456','用户姓名3','file/yonghuTouxiang3.jpg','男','19819881113','441622200303030003',200),(44,'2024-01-20 06:25:38','用户账号4','123456','用户姓名4','file/yonghuTouxiang4.jpg','男','19819881114','441622200404040004',200),(45,'2024-01-20 06:25:38','用户账号5','123456','用户姓名5','file/yonghuTouxiang5.jpg','男','19819881115','441622200505050005',200),(46,'2024-01-20 06:25:38','用户账号6','123456','用户姓名6','file/yonghuTouxiang6.jpg','男','19819881116','441622200606060006',200),(1705732531425,'2024-01-20 06:35:31','22','22','李玉','file/1705732514397.jpg','女','13456212541','441215200123654456',270),(1705732553888,'2024-01-20 06:35:53','11','11','11','file/1705732541889.jpg','女','13254545454','441251533215612232',2960.1);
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

-- Dump completed on 2024-01-23 14:23:19
