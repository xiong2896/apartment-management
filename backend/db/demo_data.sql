-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: apartment_repair_cos
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Dumping data for table `building_info`
--

INSERT INTO `building_info` (`ID`, `name`, `address`, `street`, `community`, `usage_area`, `surface_area`, `type`, `rooms`, `units`, `layers`, `images`, `create_date`) VALUES (1,'A栋','南昌市青山湖区学府路1号','学府路','阳光小区',8000.00,6000.00,0,120,2,18,'','2026-11-01');

--
-- Dumping data for table `bulletin_info`
--

INSERT INTO `bulletin_info` (`id`, `title`, `content`, `date`, `rack_up`, `type`, `publisher`) VALUES (1,'11月28日 A栋停水通知','因市政管网检修，A栋 11月28日 09:00-17:00 停水，请各位业主提前储水。','2026-11-26',1,0,'物业管理处'),(2,'电梯年检安排','A栋1单元电梯将于11月30日进行年度检验，检验期间暂停使用约2小时。','2026-11-25',1,0,'物业管理处'),(3,'物业费缴纳提醒','2026年度物业费已开始收缴，可通过业主端「费用支付」在线缴纳。','2026-11-20',1,0,'物业管理处');

--
-- Dumping data for table `complaint_info`
--


--
-- Dumping data for table `consumable_type`
--

INSERT INTO `consumable_type` (`ID`, `name`, `content`, `create_date`) VALUES (1,'五金配件','水龙头、阀门、合页等','2026-11-26 11:40:19'),(2,'电工材料','灯管、开关、电线等','2026-11-26 11:40:19'),(3,'水暖管件','PVC管、弯头、生料带等','2026-11-26 11:40:19');

--
-- Dumping data for table `device_info`
--


--
-- Dumping data for table `evaluate_info`
--


--
-- Dumping data for table `goods_belong`
--

INSERT INTO `goods_belong` (`ID`, `name`, `type`, `unit`, `amount`, `type_id`, `num`, `price`, `create_date`) VALUES (1,'不锈钢水龙头','五金','个',50,1,'G0001',15.00,'2026-11-26 11:40:19'),(2,'LED灯管 T8','电工','根',120,2,'G0002',8.50,'2026-11-26 11:40:19'),(3,'PVC 排水管 DN50','水暖','根',30,3,'G0003',12.00,'2026-11-26 11:40:19'),(4,'生料带','水暖','卷',200,3,'G0004',1.50,'2026-11-26 11:40:19'),(5,'灯','11','2131',1,2,'REQ-1795668560194',88.00,'2026-11-26 12:49:20'),(6,'不锈钢水龙头','五金','个',2,1,'REQ-1795668717002',15.00,'2026-11-26 12:51:57'),(7,NULL,NULL,NULL,NULL,NULL,'REQ-1795668717002',NULL,'2026-11-26 12:51:57');

--
-- Dumping data for table `goods_request`
--

INSERT INTO `goods_request` (`ID`, `num`, `user_id`, `content`, `process`, `step`, `create_date`) VALUES (1,'REQ202611260001',1,'A栋1单元101厨房水管渗漏，申请领用不锈钢水龙头1个、生料带2卷',0,0,'2026-11-26 10:20'),(2,'REQ202611260002',1,'客厅灯管不亮，申请领用LED灯管2根',1,1,'2026-11-26 11:05'),(3,'REQ-1795668560194',1,'要个灯',NULL,0,'2026-11-26 12:49:20'),(4,'REQ-1795668717002',1,'测试申请A',NULL,0,'2026-11-26 12:51:57');

--
-- Dumping data for table `houses_info`
--

INSERT INTO `houses_info` (`ID`, `address`, `building_id`, `number`, `floor`, `usage_area`, `surface_area`, `nature`, `rooms`, `buyer`, `staff_id`, `owner_id`, `create_date`) VALUES (1,'阳光小区A栋1单元101',1,'A-101',1,89.00,98.00,0,3,'樊科',NULL,1,'2026-11-01');

--
-- Dumping data for table `owner_info`
--

INSERT INTO `owner_info` (`ID`, `name`, `code`, `phone`, `id_number`, `images`, `user_id`, `create_date`, `email`) VALUES (1,'樊科','O0001','13900000000','360102199001011234','',2,'2026-11-01','fank@qq.com');

--
-- Dumping data for table `repair_info`
--

INSERT INTO `repair_info` (`ID`, `code`, `user_id`, `houses_id`, `content`, `images`, `repair_status`, `repair_level`, `worker`, `create_date`, `pay_date`, `repair_type`, `total_price`, `repair_date`, `device_id`, `request_no`) VALUES (1,'ORD-1795664300303',1,1,'1312',NULL,2,NULL,NULL,'2026-11-26 11:38:20','2026-11-26 12:38:01','1',120.00,'2026-11-26 12:30',NULL,NULL),(2,'ORD-1795667382586',1,1,'dada',NULL,1,NULL,1,'2026-11-26 12:29:42',NULL,'4',NULL,NULL,NULL,NULL),(3,'ORD-DEMO-0003',1,1,'厨房下水管接口渗水，需更换三通和生料带','',2,'1',1,'2026-11-26 09:12','2026-11-26 12:50:08','1',88.00,'2026-11-26 11:40',NULL,NULL),(4,'ORD-1795668505019',1,1,'灯啊啊啊',NULL,2,NULL,NULL,'2026-11-26 12:48:25','2026-11-26 13:03:10','7',66.00,'2026-11-26 12:54:52',NULL,NULL),(5,'ORD-1795669417519',1,1,'水箱',NULL,1,NULL,2,'2026-11-26 13:03:37',NULL,'3',1098.00,NULL,NULL,NULL),(6,'ORD-1795672101705',1,1,'状态机测试-门锁坏了',NULL,2,'2',1,'2026-11-26 13:48:21','2026-11-26 13:48:40','3',45.00,'2026-11-26 13:48:34',NULL,NULL);

--
-- Dumping data for table `rurchase_request`
--


--
-- Dumping data for table `safety_inspection`
--


--
-- Dumping data for table `stock_info`
--


--
-- Dumping data for table `stock_out`
--


--
-- Dumping data for table `stock_put`
--


--
-- Dumping data for table `t_dept`
--

INSERT INTO `t_dept` (`DEPT_ID`, `parent_id`, `dept_name`, `order_num`, `create_time`, `modify_time`) VALUES (1,0,'物业管理处',1,'2026-11-26 10:43:09','2026-11-26 10:43:09'),(2,1,'维修班组',2,'2026-11-26 13:23:41','2026-11-26 13:23:41'),(3,1,'客服中心',3,'2026-11-26 13:23:41','2026-11-26 13:23:41');

--
-- Dumping data for table `t_dict`
--


--
-- Dumping data for table `t_log`
--


--
-- Dumping data for table `t_login_log`
--

INSERT INTO `t_login_log` (`username`, `login_time`, `location`, `ip`) VALUES ('admin','2026-11-26 10:45:25','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:08:38','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:08:46','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:08:48','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:09:27','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:10:29','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:11:51','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:11:57','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:12:50','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:13:42','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:13:42','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:14:41','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:16:42','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:19:57','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 11:19:57','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:21:08','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 11:21:50','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:22:46','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 11:23:21','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:24:07','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:26:21','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 11:26:36','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 11:27:49','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 11:28:01','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 11:30:25','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 11:38:02','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:39:59','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 11:40:20','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 11:44:23','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:46:32','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:46:52','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:57:30','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 11:57:30','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:57:36','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 11:57:36','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 11:57:41','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 11:57:41','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 11:58:08','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 12:29:00','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 12:37:48','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 12:38:01','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 12:38:10','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 12:47:55','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 12:51:57','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 12:54:46','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 12:54:52','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 12:54:53','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 13:21:30','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('zhangsan','2026-11-26 13:23:49','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('lisi','2026-11-26 13:23:50','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('staff','2026-11-26 13:23:50','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('zhangsan','2026-11-26 13:23:58','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('zhangsan','2026-11-26 13:25:49','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('lisi','2026-11-26 13:25:50','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 13:25:50','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('lisi','2026-11-26 13:25:57','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 13:29:08','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('lisi','2026-11-26 13:29:47','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 13:30:18','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('lisi','2026-11-26 13:30:40','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('lisi','2026-11-26 13:31:31','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 13:37:02','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 13:37:40','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 13:37:40','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('zhangsan','2026-11-26 13:37:40','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('lisi','2026-11-26 13:37:41','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('staff','2026-11-26 13:37:41','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 13:48:21','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 13:48:34','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('zhangsan','2026-11-26 13:48:34','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('fank','2026-11-26 13:48:40','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('zhangsan','2026-11-26 13:48:47','内网IP|0|0|内网IP|内网IP','127.0.0.1'),('admin','2026-11-26 13:48:47','内网IP|0|0|内网IP|内网IP','127.0.0.1');

--
-- Dumping data for table `t_menu`
--

INSERT INTO `t_menu` (`MENU_ID`, `parent_id`, `menu_name`, `path`, `component`, `perms`, `icon`, `type`, `order_num`, `create_time`, `modify_time`) VALUES (1,0,'物业管理','/manage','EmptyPageView',NULL,'appstore','0',1,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(2,1,'楼宇管理','/manage/building','manage/building/Building',NULL,'bank','0',1,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(3,1,'房屋管理','/manage/houses','manage/houses/Houses',NULL,'home','0',2,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(4,1,'业主管理','/manage/owner','manage/owner/Owner',NULL,'team','0',3,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(5,1,'设备管理','/manage/device','manage/device/Device',NULL,'tool','0',4,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(6,1,'物品管理','/manage/goods','manage/goods/Goods',NULL,'shopping','0',5,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(7,1,'采购申请','/manage/rurchase','manage/rurchase/Rurchase',NULL,'shopping-cart','0',6,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(8,1,'安全巡检','/manage/inspection','manage/inspection/Inspection',NULL,'safety','0',7,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(9,0,'报修管理','/repair','EmptyPageView',NULL,'tool','0',2,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(10,9,'报修工单','/repair/order','manage/repair/Repair',NULL,'file-done','0',1,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(11,9,'房屋报修','/repair/houses','manage/houses-repair/Repair',NULL,'file','0',2,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(12,9,'投诉建议','/repair/complaint','manage/complaint/Complaint',NULL,'message','0',3,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(13,9,'评价管理','/repair/evaluate','manage/evaluate/Evaluate',NULL,'star','0',4,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(14,0,'信息公告','/bulletin','EmptyPageView',NULL,'notification','0',3,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(15,14,'公告管理','/bulletin/list','manage/bulletin/Bulletin',NULL,'sound','0',1,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(16,0,'系统管理','/system','EmptyPageView',NULL,'setting','0',4,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(17,16,'用户管理','/system/user','system/user/User',NULL,'user','0',1,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(18,16,'角色管理','/system/role','system/role/Role',NULL,'idcard','0',2,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(19,16,'菜单管理','/system/menu','system/menu/Menu',NULL,'menu','0',3,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(20,16,'部门管理','/system/dept','system/dept/Dept',NULL,'cluster','0',4,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(21,16,'字典管理','/system/dict','system/dict/Dict',NULL,'book','0',5,'2026-11-26 11:16:37','2026-11-26 11:16:37'),(22,0,'我的服务','/u','EmptyPageView',NULL,'appstore','0',1,'2026-11-26 11:19:52','2026-11-26 11:19:52'),(23,22,'我的房屋','/u/houses','user/houses/Houses',NULL,'home','0',1,'2026-11-26 11:19:52','2026-11-26 11:19:52'),(24,22,'我要报修','/u/repair','user/repair/Repair',NULL,'tool','0',2,'2026-11-26 11:19:52','2026-11-26 11:19:52'),(25,22,'申请记录','/u/request','user/request/Request',NULL,'file','0',3,'2026-11-26 11:19:52','2026-11-26 11:19:52'),(26,22,'费用支付','/u/pay','user/pay/Pay',NULL,'pay-circle','0',4,'2026-11-26 11:19:52','2026-11-26 11:19:52'),(27,22,'我的评价','/u/evaluate','user/evaluate/Evaluate',NULL,'star','0',5,'2026-11-26 11:19:52','2026-11-26 11:19:52'),(28,22,'投诉建议','/u/complaint','user/complaint/Complaint',NULL,'message','0',6,'2026-11-26 11:19:52','2026-11-26 11:19:52'),(29,22,'个人中心','/u/personal','user/personal/Personal',NULL,'user','0',7,'2026-11-26 11:19:52','2026-11-26 11:19:52'),(30,0,'维修工作台','/s','EmptyPageView',NULL,'tool','0',1,'2026-11-26 11:19:52','2026-11-26 11:19:52'),(31,30,'我的工单','/s/repair','staff/repair/Repair',NULL,'file-done','0',1,'2026-11-26 11:19:52','2026-11-26 11:19:52'),(32,30,'设施巡检','/s/inspection','staff/inspection/Inspection',NULL,'safety','0',2,'2026-11-26 11:19:52','2026-11-26 11:19:52'),(33,30,'工单评价','/s/evaluate','staff/evaluate/Evaluate',NULL,'star','0',3,'2026-11-26 11:19:52','2026-11-26 11:19:52'),(34,30,'投诉记录','/s/complaint','staff/complaint/Complaint',NULL,'message','0',4,'2026-11-26 11:19:52','2026-11-26 11:19:52'),(35,30,'个人中心','/s/personal','staff/personal/Personal',NULL,'user','0',5,'2026-11-26 11:19:52','2026-11-26 11:19:52'),(36,22,'房屋看板','/u/dashboard','user/dashboard/Houses',NULL,'dashboard','0',0,'2026-11-26 11:30:14','2026-11-26 11:30:14');

--
-- Dumping data for table `t_pay_record`
--

INSERT INTO `t_pay_record` (`ID`, `pay_no`, `order_code`, `user_id`, `amount`, `channel`, `status`, `subject`, `pay_time`, `create_date`) VALUES (1,'PAY1795667868659','ORD-1795664300303',2,120.00,'alipay',1,'维修费用 - ORD-1795664300303','2026-11-26 12:38:01','2026-11-26 12:37:48'),(2,'PAY1795668605155','ORD-DEMO-0003',2,88.00,'alipay',1,'维修费用 - ORD-DEMO-0003','2026-11-26 12:50:08','2026-11-26 12:50:05'),(3,'PAY1795669388772','ORD-1795668505019',2,66.00,'alipay',1,'维修费用 - ORD-1795668505019','2026-11-26 13:03:10','2026-11-26 13:03:08'),(4,'PAY1795672120042','ORD-1795672101705',2,45.00,'wechat',1,'维修费用 - ORD-1795672101705','2026-11-26 13:48:40','2026-11-26 13:48:40');

--
-- Dumping data for table `t_repair_log`
--

INSERT INTO `t_repair_log` (`ID`, `repair_id`, `order_code`, `from_status`, `to_status`, `action`, `operator_id`, `operator_name`, `remark`, `create_date`) VALUES (1,6,'ORD-1795672101705',NULL,0,'提交',2,'fank','业主提交报修','2026-11-26 13:48:21'),(2,6,'ORD-1795672101705',0,1,'派单',1,'admin','派单给 张伟','2026-11-26 13:48:34'),(3,6,'ORD-1795672101705',1,3,'接单',4,'zhangsan','维修工接单，开始上门维修','2026-11-26 13:48:34'),(4,6,'ORD-1795672101705',3,2,'完工',4,'zhangsan','更换门锁芯','2026-11-26 13:48:34');

--
-- Dumping data for table `t_role`
--

INSERT INTO `t_role` (`ROLE_ID`, `role_name`, `remark`, `create_time`, `modify_time`) VALUES (1,'管理员','系统管理员','2026-11-26 10:43:09','2026-11-26 10:43:09'),(2,'业主','业主小程序/网页端','2026-11-26 11:19:52','2026-11-26 11:19:52'),(3,'维修工','维修工端','2026-11-26 11:19:52','2026-11-26 11:19:52'),(4,'物业员工','物业工作人员/客服，只能管业务，不碰系统设置','2026-11-26 13:23:41','2026-11-26 13:23:41');

--
-- Dumping data for table `t_role_menu`
--

INSERT INTO `t_role_menu` (`role_id`, `menu_id`) VALUES (1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(1,11),(1,12),(1,13),(1,14),(1,15),(1,16),(1,17),(1,18),(1,19),(1,20),(1,21),(2,22),(2,23),(2,24),(2,25),(2,26),(2,27),(2,28),(2,29),(3,30),(3,31),(3,32),(3,33),(3,34),(3,35),(2,36),(4,1),(4,2),(4,3),(4,4),(4,5),(4,6),(4,7),(4,8),(4,9),(4,10),(4,11),(4,12),(4,13),(4,14),(4,15);

--
-- Dumping data for table `t_test`
--


--
-- Dumping data for table `t_user`
--

INSERT INTO `t_user` (`USER_ID`, `username`, `password`, `dept_id`, `email`, `mobile`, `status`, `create_time`, `modify_time`, `last_login_time`, `ssex`, `description`, `avatar`) VALUES (1,'admin','bfc62b3f67a4c3e57df84dad8cc48a3b',1,'admin@qq.com','13800000000','1','2026-11-26 10:43:09','2026-11-26 10:43:09','2026-11-26 13:48:47','男','系统管理员',''),(2,'fank','5cfdfa876f1908a8432c752c67b3c748',1,'fank@qq.com','13900000000','1','2026-11-26 11:19:52','2026-11-26 11:19:52','2026-11-26 13:48:40','男','业主账号',''),(4,'zhangsan','423ce0fe0939bd2e3a61b8faffe79ccc',2,'zhangwei@qq.com','13700000001','1','2026-11-26 13:23:41','2026-11-26 13:23:41','2026-11-26 13:48:47','男','维修工-电工',''),(5,'lisi','a86c34bda4aece41356eb2adbf6c8d33',2,'liqiang@qq.com','13700000002','1','2026-11-26 13:23:41','2026-11-26 13:23:41','2026-11-26 13:37:41','男','维修工-水暖',''),(6,'staff','8b410380cfb8b848a82aeda98ef60a34',3,'wangfang@qq.com','13600000001','1','2026-11-26 13:23:41','2026-11-26 13:23:41','2026-11-26 13:37:41','女','物业客服','');

--
-- Dumping data for table `t_user_config`
--

INSERT INTO `t_user_config` (`USER_ID`, `theme`, `layout`, `multi_page`, `fix_siderbar`, `fix_header`, `color`) VALUES (1,'light','side','1','1','1','rgb(24, 144, 255)'),(2,'light','side','1','1','1','rgb(24, 144, 255)'),(4,'light','side','1','1','1','rgb(24, 144, 255)'),(5,'light','side','1','1','1','rgb(24, 144, 255)'),(6,'light','side','1','1','1','rgb(24, 144, 255)');

--
-- Dumping data for table `t_user_role`
--

INSERT INTO `t_user_role` (`user_id`, `role_id`) VALUES (1,1),(2,2),(4,3),(5,3),(6,4);

--
-- Dumping data for table `worker_info`
--

INSERT INTO `worker_info` (`ID`, `name`, `phone`, `image`, `type`, `create_date`, `user_id`) VALUES (1,'张伟','13700000001','',1,'2026-11-01',4),(2,'李强','13700000002','',2,'2026-11-26 13:23:41',5);
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-26 13:48:54
