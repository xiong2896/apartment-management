-- BuildingInfo
DROP TABLE IF EXISTS `building_info`;
CREATE TABLE `building_info` (
  `ID` int(11) AUTO_INCREMENT NOT NULL,
  `name` varchar(255) DEFAULT NULL COMMENT '楼宇名称',
  `address` text DEFAULT NULL COMMENT '楼宇地址',
  `street` varchar(255) DEFAULT NULL COMMENT '街道',
  `community` varchar(255) DEFAULT NULL COMMENT '社区',
  `usage_area` decimal(10,2) DEFAULT NULL COMMENT '总使用面积(m²)',
  `surface_area` decimal(10,2) DEFAULT NULL COMMENT '总建筑面积(m²)',
  `type` int(11) DEFAULT NULL COMMENT '类别 1.平房 2.多层楼 3.高层楼 4.简易楼',
  `rooms` int(11) DEFAULT NULL COMMENT '间数',
  `units` int(11) DEFAULT NULL COMMENT '单元数',
  `layers` int(11) DEFAULT NULL COMMENT '层数',
  `images` text DEFAULT NULL COMMENT '图片',
  `create_date` varchar(255) DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='BuildingInfo';

-- BulletinInfo
DROP TABLE IF EXISTS `bulletin_info`;
CREATE TABLE `bulletin_info` (
  `id` int(11) AUTO_INCREMENT NOT NULL COMMENT '主键ID',
  `title` varchar(255) DEFAULT NULL COMMENT '标题',
  `content` text DEFAULT NULL COMMENT '内容',
  `date` varchar(255) DEFAULT NULL COMMENT '公告时间',
  `rack_up` int(11) DEFAULT NULL COMMENT '上下架（0.下架 1.发布）',
  `type` int(11) DEFAULT NULL COMMENT '消息类型',
  `publisher` varchar(255) DEFAULT NULL COMMENT '发布人',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='BulletinInfo';

-- ComplaintInfo
DROP TABLE IF EXISTS `complaint_info`;
CREATE TABLE `complaint_info` (
  `ID` int(11) AUTO_INCREMENT NOT NULL,
  `user_id` int(11) DEFAULT NULL COMMENT '用户ID',
  `order_id` varchar(255) DEFAULT NULL COMMENT '订单编号',
  `create_date` varchar(255) DEFAULT NULL COMMENT '投诉时间',
  `staff_id` int(11) DEFAULT NULL COMMENT '所属员工',
  `content` text DEFAULT NULL COMMENT '投诉内容',
  `status` varchar(255) DEFAULT NULL COMMENT '状态（0.未处理 1.已处理）',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='ComplaintInfo';

-- ConsumableType
DROP TABLE IF EXISTS `consumable_type`;
CREATE TABLE `consumable_type` (
  `ID` int(11) AUTO_INCREMENT NOT NULL,
  `name` varchar(255) DEFAULT NULL COMMENT '物品类别名称',
  `content` text DEFAULT NULL COMMENT '备注',
  `create_date` varchar(255) DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='ConsumableType';

-- DeviceInfo
DROP TABLE IF EXISTS `device_info`;
CREATE TABLE `device_info` (
  `ID` int(11) AUTO_INCREMENT NOT NULL,
  `code` varchar(255) DEFAULT NULL COMMENT '设备编号',
  `device_name` varchar(255) DEFAULT NULL COMMENT '设备名称',
  `device_charge` varchar(255) DEFAULT NULL COMMENT '负责人',
  `phone` varchar(255) DEFAULT NULL COMMENT '联系方式',
  `content` text DEFAULT NULL COMMENT '设备备注',
  `images` text DEFAULT NULL COMMENT '设备图片',
  `status` varchar(255) DEFAULT NULL COMMENT '设备状态（0.废弃 1.正常 2.维修保养中）',
  `create_date` varchar(255) DEFAULT NULL COMMENT '创建时间',
  `type` varchar(255) DEFAULT NULL COMMENT '设备类型',
  `address` text DEFAULT NULL COMMENT '设备地址',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='DeviceInfo';

-- EvaluateInfo
DROP TABLE IF EXISTS `evaluate_info`;
CREATE TABLE `evaluate_info` (
  `id` int(11) AUTO_INCREMENT NOT NULL COMMENT '主键ID',
  `order_id` int(11) DEFAULT NULL COMMENT '所属订单',
  `user_id` int(11) DEFAULT NULL COMMENT '评价用户',
  `content` text DEFAULT NULL COMMENT '评价内容',
  `score` decimal(10,2) DEFAULT NULL COMMENT '评价分数',
  `create_date` varchar(255) DEFAULT NULL COMMENT '评价时间',
  `images` text DEFAULT NULL COMMENT '评价图片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='EvaluateInfo';

-- GoodsBelong
DROP TABLE IF EXISTS `goods_belong`;
CREATE TABLE `goods_belong` (
  `ID` int(11) AUTO_INCREMENT NOT NULL,
  `name` varchar(255) DEFAULT NULL COMMENT '物品名称',
  `type` varchar(255) DEFAULT NULL COMMENT '型号',
  `unit` varchar(255) DEFAULT NULL COMMENT '单位',
  `amount` int(11) DEFAULT NULL COMMENT '数量',
  `type_id` int(11) DEFAULT NULL COMMENT '物品类型',
  `num` varchar(255) DEFAULT NULL COMMENT '申请/入库单号',
  `price` decimal(10,2) DEFAULT NULL COMMENT '单价',
  `create_date` varchar(255) DEFAULT NULL COMMENT '日期',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='GoodsBelong';

-- GoodsRequest
DROP TABLE IF EXISTS `goods_request`;
CREATE TABLE `goods_request` (
  `ID` int(11) AUTO_INCREMENT NOT NULL,
  `num` varchar(255) DEFAULT NULL COMMENT '申请单号',
  `user_id` int(11) DEFAULT NULL COMMENT '申请人',
  `content` text DEFAULT NULL COMMENT '申请说明',
  `process` int(11) DEFAULT NULL COMMENT '申请流程 0是正在审核 1是审核通过 2驳回',
  `step` int(11) DEFAULT NULL COMMENT '当前流程',
  `create_date` varchar(255) DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='GoodsRequest';

-- HousesInfo
DROP TABLE IF EXISTS `houses_info`;
CREATE TABLE `houses_info` (
  `ID` int(11) AUTO_INCREMENT NOT NULL,
  `address` text DEFAULT NULL COMMENT '房屋地址',
  `building_id` int(11) DEFAULT NULL COMMENT '所属楼宇',
  `number` varchar(255) DEFAULT NULL COMMENT '号',
  `floor` int(11) DEFAULT NULL COMMENT '层',
  `usage_area` decimal(10,2) DEFAULT NULL COMMENT '使用面积(m²)',
  `surface_area` decimal(10,2) DEFAULT NULL COMMENT '建筑面积(m²)',
  `nature` int(11) DEFAULT NULL COMMENT '性质 1.住宅楼房 2.社区用处',
  `rooms` int(11) DEFAULT NULL COMMENT '间数',
  `buyer` varchar(255) DEFAULT NULL COMMENT '购房人姓名',
  `staff_id` int(11) DEFAULT NULL COMMENT '物业工作人员',
  `owner_id` int(11) DEFAULT NULL COMMENT '业主ID',
  `create_date` varchar(255) DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='HousesInfo';

-- OwnerInfo
DROP TABLE IF EXISTS `owner_info`;
CREATE TABLE `owner_info` (
  `ID` int(11) AUTO_INCREMENT NOT NULL,
  `name` varchar(255) DEFAULT NULL COMMENT '业主姓名',
  `code` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL COMMENT '手机号码',
  `id_number` varchar(255) DEFAULT NULL COMMENT '身份证号',
  `images` text DEFAULT NULL COMMENT '照片',
  `user_id` int(11) DEFAULT NULL COMMENT '所属账户',
  `create_date` varchar(255) DEFAULT NULL COMMENT '创建时间',
  `email` varchar(255) DEFAULT NULL COMMENT '邮箱地址',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='OwnerInfo';

-- RepairInfo
DROP TABLE IF EXISTS `repair_info`;
CREATE TABLE `repair_info` (
  `ID` int(11) AUTO_INCREMENT NOT NULL,
  `code` varchar(255) DEFAULT NULL COMMENT '订单编号',
  `user_id` int(11) DEFAULT NULL COMMENT '所属用户',
  `houses_id` int(11) DEFAULT NULL COMMENT '房屋',
  `content` text DEFAULT NULL COMMENT '内容',
  `images` text DEFAULT NULL COMMENT '图片',
  `repair_status` int(11) DEFAULT NULL COMMENT '维修状态 -1.未支付 0.未派修 1.已派修 2.已完成',
  `repair_level` varchar(255) DEFAULT NULL COMMENT '紧急程度（1.急 2.重 3.轻 4.缓）',
  `worker` int(11) DEFAULT NULL COMMENT '工作人员',
  `create_date` varchar(255) DEFAULT NULL COMMENT '创建时间',
  `pay_date` varchar(255) DEFAULT NULL,
  `repair_type` varchar(255) DEFAULT NULL COMMENT '维修类型（1.上下水管道 2.落水管 3.水箱 4.天线 5.供电线路 6.通讯线路 7.照明 8.供气线路 9.消防设施）',
  `total_price` decimal(10,2) DEFAULT NULL,
  `repair_date` varchar(255) DEFAULT NULL,
  `device_id` varchar(255) DEFAULT NULL,
  `request_no` varchar(255) DEFAULT NULL COMMENT '申请单号',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='RepairInfo';

-- RurchaseRequest
DROP TABLE IF EXISTS `rurchase_request`;
CREATE TABLE `rurchase_request` (
  `ID` int(11) AUTO_INCREMENT NOT NULL,
  `num` varchar(255) DEFAULT NULL COMMENT '采购申请单号',
  `content` text DEFAULT NULL COMMENT '采购说明',
  `price` decimal(10,2) DEFAULT NULL COMMENT '预计金额',
  `process` int(11) DEFAULT NULL COMMENT '采购流程 0是正在采购 1是入库完成',
  `step` int(11) DEFAULT NULL COMMENT '当前流程',
  `applicant` varchar(255) DEFAULT NULL COMMENT '申请人',
  `create_date` varchar(255) DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='RurchaseRequest';

-- SafetyInspection
DROP TABLE IF EXISTS `safety_inspection`;
CREATE TABLE `safety_inspection` (
  `ID` int(11) AUTO_INCREMENT NOT NULL,
  `staff_id` int(11) DEFAULT NULL COMMENT '员工编号',
  `station_name` varchar(255) DEFAULT NULL COMMENT '站点编号',
  `check_type` varchar(255) DEFAULT NULL COMMENT '检查类型（1.早 2.中 3.晚）',
  `check_date` varchar(255) DEFAULT NULL COMMENT '检查时间',
  `content` text DEFAULT NULL,
  `images` text DEFAULT NULL COMMENT '打卡图片',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='SafetyInspection';

-- StockInfo
DROP TABLE IF EXISTS `stock_info`;
CREATE TABLE `stock_info` (
  `ID` int(11) AUTO_INCREMENT NOT NULL,
  `name` varchar(255) DEFAULT NULL COMMENT '入库物品名称',
  `type_id` int(11) DEFAULT NULL COMMENT '类别',
  `type` varchar(255) DEFAULT NULL COMMENT '型号',
  `amount` int(11) DEFAULT NULL COMMENT '物品数量',
  `unit` varchar(255) DEFAULT NULL COMMENT '物品单位',
  `content` text DEFAULT NULL COMMENT '备注',
  `price` decimal(10,2) DEFAULT NULL COMMENT '单价',
  `create_date` varchar(255) DEFAULT NULL COMMENT '出/入库时间',
  `is_in` int(11) DEFAULT NULL COMMENT '是否是库房数据 0.库房数据 1.入库数据 2.出库数据',
  `to_user_id` int(11) DEFAULT NULL COMMENT '出库到哪个学生',
  `parent_id` int(11) DEFAULT NULL COMMENT '入库信息对应的库房ID',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='StockInfo';

-- StockOut
DROP TABLE IF EXISTS `stock_out`;
CREATE TABLE `stock_out` (
  `ID` int(11) AUTO_INCREMENT NOT NULL,
  `num` varchar(255) DEFAULT NULL COMMENT '单号',
  `user_id` int(11) DEFAULT NULL COMMENT '学生ID',
  `price` decimal(10,2) DEFAULT NULL COMMENT '总价',
  `custodian` varchar(255) DEFAULT NULL COMMENT '保管员',
  `handler` varchar(255) DEFAULT NULL COMMENT '经手人',
  `create_date` varchar(255) DEFAULT NULL COMMENT '出库时间',
  `apply_id` int(11) DEFAULT NULL COMMENT '申请单ID',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='StockOut';

-- StockPut
DROP TABLE IF EXISTS `stock_put`;
CREATE TABLE `stock_put` (
  `ID` int(11) AUTO_INCREMENT NOT NULL,
  `num` varchar(255) DEFAULT NULL COMMENT '单号',
  `price` decimal(10,2) DEFAULT NULL COMMENT '总价',
  `custodian` varchar(255) DEFAULT NULL COMMENT '保管人',
  `put_user` varchar(255) DEFAULT NULL COMMENT '入库人',
  `content` text DEFAULT NULL COMMENT '备注',
  `create_date` varchar(255) DEFAULT NULL COMMENT '入库时间',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='StockPut';

-- WorkerInfo
DROP TABLE IF EXISTS `worker_info`;
CREATE TABLE `worker_info` (
  `ID` int(11) AUTO_INCREMENT NOT NULL,
  `name` varchar(255) DEFAULT NULL COMMENT '姓名',
  `phone` varchar(255) DEFAULT NULL COMMENT '联系方式',
  `image` varchar(255) DEFAULT NULL COMMENT '照片',
  `type` int(11) DEFAULT NULL COMMENT '人员类型 1.物业管理员 2.维修人员 3.抄表员 4.保洁人员',
  `create_date` varchar(255) DEFAULT NULL COMMENT '创建时间',
  `user_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='WorkerInfo';

-- Dept
DROP TABLE IF EXISTS `t_dept`;
CREATE TABLE `t_dept` (
  `DEPT_ID` bigint(20) AUTO_INCREMENT NOT NULL,
  `parent_id` bigint(20) DEFAULT NULL,
  `dept_name` varchar(255) DEFAULT NULL,
  `order_num` double DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `modify_time` datetime DEFAULT NULL,
  PRIMARY KEY (`DEPT_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Dept';

-- Dict
DROP TABLE IF EXISTS `t_dict`;
CREATE TABLE `t_dict` (
  `DICT_ID` bigint(20) AUTO_INCREMENT NOT NULL,
  `keyy` varchar(255) DEFAULT NULL,
  `valuee` varchar(255) DEFAULT NULL,
  `table_name` varchar(255) DEFAULT NULL,
  `field_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`DICT_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Dict';

-- LoginLog
DROP TABLE IF EXISTS `t_login_log`;
CREATE TABLE `t_login_log` (
  `username` varchar(255) DEFAULT NULL COMMENT '用户 ID',
  `login_time` datetime DEFAULT NULL COMMENT '登录时间',
  `location` varchar(255) DEFAULT NULL COMMENT '登录地点',
  `ip` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='LoginLog';

-- Menu
DROP TABLE IF EXISTS `t_menu`;
CREATE TABLE `t_menu` (
  `MENU_ID` bigint(20) AUTO_INCREMENT NOT NULL,
  `parent_id` bigint(20) DEFAULT NULL,
  `menu_name` varchar(255) DEFAULT NULL,
  `path` varchar(255) DEFAULT NULL,
  `component` varchar(255) DEFAULT NULL,
  `perms` varchar(255) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `order_num` double DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `modify_time` datetime DEFAULT NULL,
  PRIMARY KEY (`MENU_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Menu';

-- Role
DROP TABLE IF EXISTS `t_role`;
CREATE TABLE `t_role` (
  `ROLE_ID` bigint(20) AUTO_INCREMENT NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `remark` text DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `modify_time` datetime DEFAULT NULL,
  PRIMARY KEY (`ROLE_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Role';

-- RoleMenu
DROP TABLE IF EXISTS `t_role_menu`;
CREATE TABLE `t_role_menu` (
  `role_id` bigint(20) DEFAULT NULL,
  `menu_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='RoleMenu';

-- SysLog
DROP TABLE IF EXISTS `t_log`;
CREATE TABLE `t_log` (
  `ID` bigint(20) AUTO_INCREMENT NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `operation` varchar(255) DEFAULT NULL,
  `time` bigint(20) DEFAULT NULL,
  `method` varchar(255) DEFAULT NULL,
  `params` varchar(255) DEFAULT NULL,
  `ip` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='SysLog';

-- Test
DROP TABLE IF EXISTS `t_test`;
CREATE TABLE `t_test` (
  `field1` varchar(255) DEFAULT NULL,
  `field2` int(11) DEFAULT NULL,
  `field3` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Test';

-- User
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user` (
  `USER_ID` bigint(20) AUTO_INCREMENT NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `dept_id` bigint(20) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `mobile` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `modify_time` datetime DEFAULT NULL,
  `last_login_time` datetime DEFAULT NULL,
  `ssex` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`USER_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='User';

-- UserConfig
DROP TABLE IF EXISTS `t_user_config`;
CREATE TABLE `t_user_config` (
  `USER_ID` bigint(20) NOT NULL COMMENT '用户 ID',
  `theme` varchar(255) DEFAULT NULL COMMENT '系统主题 dark暗色风格，light明亮风格',
  `layout` varchar(255) DEFAULT NULL COMMENT '系统布局 side侧边栏，head顶部栏',
  `multi_page` varchar(255) DEFAULT NULL COMMENT '页面风格 1多标签页 0单页',
  `fix_siderbar` varchar(255) DEFAULT NULL COMMENT '页面滚动是否固定侧边栏 1固定 0不固定',
  `fix_header` varchar(255) DEFAULT NULL COMMENT '页面滚动是否固定顶栏 1固定 0不固定',
  `color` varchar(255) DEFAULT NULL COMMENT '主题颜色 RGB值',
  PRIMARY KEY (`USER_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='UserConfig';

-- UserRole
DROP TABLE IF EXISTS `t_user_role`;
CREATE TABLE `t_user_role` (
  `user_id` bigint(20) DEFAULT NULL,
  `role_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='UserRole';

-- PayRecord（支付单，模拟支付用；实体 PayRecord，手工补入）
DROP TABLE IF EXISTS `t_pay_record`;
CREATE TABLE `t_pay_record` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `pay_no` varchar(64) NOT NULL COMMENT '支付单号',
  `order_code` varchar(64) DEFAULT NULL COMMENT '关联工单号',
  `user_id` int(11) DEFAULT NULL COMMENT '付款人',
  `amount` decimal(10,2) DEFAULT '0.00' COMMENT '支付金额',
  `channel` varchar(16) DEFAULT 'alipay' COMMENT '支付方式',
  `status` int(11) DEFAULT '0' COMMENT '0待支付 1已支付 2已关闭',
  `subject` varchar(255) DEFAULT NULL COMMENT '交易标题',
  `pay_time` varchar(32) DEFAULT NULL COMMENT '支付时间',
  `create_date` varchar(32) DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`ID`),
  UNIQUE KEY `uk_pay_no` (`pay_no`),
  KEY `idx_order_code` (`order_code`),
  KEY `idx_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='支付单';

-- RepairLog（工单流转记录，时间轴用）
DROP TABLE IF EXISTS `t_repair_log`;
CREATE TABLE `t_repair_log` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `repair_id` int(11) NOT NULL COMMENT '工单ID',
  `order_code` varchar(64) DEFAULT NULL COMMENT '工单编号',
  `from_status` int(11) DEFAULT NULL COMMENT '原状态',
  `to_status` int(11) DEFAULT NULL COMMENT '新状态',
  `action` varchar(32) DEFAULT NULL COMMENT '动作：提交/派单/接单/完工/取消',
  `operator_id` int(11) DEFAULT NULL COMMENT '操作人ID',
  `operator_name` varchar(64) DEFAULT NULL COMMENT '操作人',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_date` varchar(32) DEFAULT NULL COMMENT '发生时间',
  PRIMARY KEY (`ID`),
  KEY `idx_repair` (`repair_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='工单流转记录';
