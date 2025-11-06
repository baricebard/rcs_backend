/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 50726
 Source Host           : localhost:3306
 Source Schema         : envelope

 Target Server Type    : MySQL
 Target Server Version : 50726
 File Encoding         : 65001

 Date: 26/05/2025 19:08:59
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for env_action_log
-- ----------------------------
DROP TABLE IF EXISTS `env_action_log`;
CREATE TABLE `env_action_log`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `member_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '执行会员id',
  `username` char(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '用户名',
  `ip` char(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '执行行为者ip',
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '行为名称',
  `describe` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '描述',
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '执行的URL',
  `status` tinyint(2) NOT NULL DEFAULT 1 COMMENT '状态',
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '执行行为的时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1330 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '行为日志表' ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of env_action_log
-- ----------------------------
INSERT INTO `env_action_log` VALUES (1311, 1, 'clara', '127.0.0.1', '登录', '登录操作，username：clara', '/admin/login/loginhandle.html', 1, 1532802914, 1532802914);
INSERT INTO `env_action_log` VALUES (1312, 1, 'clara', '127.0.0.1', '新增', '新增配置，name：logo', '/admin/config/configadd.html', 1, 1532803811, 1532803811);
INSERT INTO `env_action_log` VALUES (1313, 1, 'clara', '127.0.0.1', '编辑', '编辑配置，name：logo', '/admin/config/configedit.html', 1, 1532803839, 1532803839);
INSERT INTO `env_action_log` VALUES (1314, 1, 'clara', '127.0.0.1', '新增', '新增配置，name：ico', '/admin/config/configadd.html', 1, 1532804032, 1532804032);
INSERT INTO `env_action_log` VALUES (1315, 1, 'clara', '127.0.0.1', '新增', '新增配置，name：defaul_background', '/admin/config/configadd.html', 1, 1532804104, 1532804104);
INSERT INTO `env_action_log` VALUES (1316, 1, 'clara', '127.0.0.1', '新增', '新增配置，name：reg_ban', '/admin/config/configadd.html', 1, 1532804204, 1532804204);
INSERT INTO `env_action_log` VALUES (1317, 1, 'clara', '127.0.0.1', '新增', '新增配置，name：msg_ban', '/admin/config/configadd.html', 1, 1532804317, 1532804317);
INSERT INTO `env_action_log` VALUES (1318, 1, 'clara', '127.0.0.1', '新增', '新增配置，name：reg_audit', '/admin/config/configadd.html', 1, 1532804418, 1532804418);
INSERT INTO `env_action_log` VALUES (1319, 1, 'clara', '127.0.0.1', '新增', '新增配置，name：login_notice', '/admin/config/configadd.html', 1, 1532804806, 1532804806);
INSERT INTO `env_action_log` VALUES (1320, 1, 'clara', '127.0.0.1', '新增', '新增配置，name：anaysis', '/admin/config/configadd.html', 1, 1532805993, 1532805993);
INSERT INTO `env_action_log` VALUES (1321, 1, 'clara', '127.0.0.1', '编辑', '编辑配置，name：anaysis', '/admin/config/configedit.html', 1, 1532806013, 1532806013);
INSERT INTO `env_action_log` VALUES (1322, 1, 'clara', '127.0.0.1', '新增', '新增配置，name：web_copyright', '/admin/config/configadd.html', 1, 1532806204, 1532806204);
INSERT INTO `env_action_log` VALUES (1323, 1, 'clara', '127.0.0.1', '新增', '新增配置，name：chat_server', '/admin/config/configadd.html', 1, 1532806314, 1532806314);
INSERT INTO `env_action_log` VALUES (1324, 1, 'clara', '114.33.111.36', '登录', '登录操作，username：clara', '/admin/login/loginhandle.html', 1, 1541261170, 1541261170);
INSERT INTO `env_action_log` VALUES (1325, 1, 'clara', '114.33.111.36', '新增', '新增权限组，name：客服', '/admin/auth/groupadd.html', 1, 1541261199, 1541261199);
INSERT INTO `env_action_log` VALUES (1326, 1, 'clara', '114.33.111.36', '授权', '设置权限组权限，id：1', '/admin/auth/menuauth.html', 1, 1541263387, 1541263387);
INSERT INTO `env_action_log` VALUES (1327, 1, 'clara', '114.33.111.36', '登录', '登录操作，username：clara', '/admin/login/loginhandle.html', 1, 1541754422, 1541754422);
INSERT INTO `env_action_log` VALUES (1328, 1, 'clara', '114.33.111.36', '登录', '登录操作，username：clara', '/admin/login/loginhandle.html', 1, 1541755225, 1541755225);
INSERT INTO `env_action_log` VALUES (1329, 1, 'clara', '114.33.111.36', '登录', '登录操作，username：clara', '/admin/login/loginhandle.html', 1, 1544675214, 1544675214);

-- ----------------------------
-- Table structure for env_addon
-- ----------------------------
DROP TABLE IF EXISTS `env_addon`;
CREATE TABLE `env_addon`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '插件名或标识',
  `title` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '中文名称',
  `describe` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '插件描述',
  `config` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '配置',
  `author` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '作者',
  `version` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '版本号',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态',
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '安装时间',
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '插件表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of env_addon
-- ----------------------------
INSERT INTO `env_addon` VALUES (3, 'File', '文件上传', '文件上传插件', '', 'Jack', '1.0', 1, 0, 0);
INSERT INTO `env_addon` VALUES (4, 'Icon', '图标选择', '图标选择插件', '', 'Bigotry', '1.0', 1, 0, 0);
INSERT INTO `env_addon` VALUES (5, 'Editor', '文本编辑器', '富文本编辑器', '', 'Bigotry', '1.0', 1, 0, 0);

-- ----------------------------
-- Table structure for env_admin
-- ----------------------------
DROP TABLE IF EXISTS `env_admin`;
CREATE TABLE `env_admin`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `nickname` char(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '昵称',
  `username` char(16) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '用户名',
  `password` char(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '密码',
  `email` char(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '用户邮箱',
  `mobile` char(15) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '用户手机',
  `score` decimal(15, 4) NOT NULL,
  `agent_sn` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `proportion` float(8, 4) NULL DEFAULT NULL COMMENT '佔成數',
  `turnover` float(8, 4) NULL DEFAULT NULL COMMENT '洗碼獎金',
  `update_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '注册时间',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '用户状态',
  `leader_id` int(10) UNSIGNED NOT NULL DEFAULT 1 COMMENT '上级会员ID',
  `is_share_member` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否共享会员',
  `is_inside` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否为后台使用者',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '会员表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of env_admin
-- ----------------------------
INSERT INTO `env_admin` VALUES (1, 'clara', 'clara', '0f883ad5b7d69a88d5f98e2248557c49', 'baricebard@hotmail.com', '18555550710', 0.0000, NULL, NULL, NULL, 1532802914, 1529588072, 1, 0, 0, 1);

-- ----------------------------
-- Table structure for env_agent
-- ----------------------------
DROP TABLE IF EXISTS `env_agent`;
CREATE TABLE `env_agent`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `login_id` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '帳號',
  `pwd` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '密碼',
  `token` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `admin_type` tinyint(3) UNSIGNED NULL DEFAULT 2 COMMENT '後台类型 1管理 2代理',
  `code` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `agent_sn` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '代理商编号',
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '匿稱',
  `score` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '游戏系统分数',
  `score_pay` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '支付系统分数',
  `auth_group` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '權限群组',
  `group_name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '群組名稱',
  `uplink` int(11) UNSIGNED NULL DEFAULT 0 COMMENT '上線',
  `client_url` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '专属网址',
  `percent` float(10, 2) UNSIGNED NOT NULL DEFAULT 0.00 COMMENT '占成',
  `is_work` tinyint(1) UNSIGNED NULL DEFAULT 1 COMMENT '是否可以登入',
  `ip` varchar(39) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0.0.0.0' COMMENT '最後ip',
  `login_ts` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '登入時間',
  `allow_ip` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '允许登入的 白名单',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 36 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '後台賬號表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of env_agent
-- ----------------------------
INSERT INTO `env_agent` VALUES (1, 'clara', '123456', NULL, 2, '', '0001', '公司clara', 0.0000, 0.0000, 0, '公司', 5, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 0, 1544525132);
INSERT INTO `env_agent` VALUES (2, 'mandy', '123456', NULL, 2, '', '00010002', '股东mandy', 0.0000, 0.0000, 0, '股东', 1, '', 0.00, 1, '0.0.0.0', 0, NULL, 1, 0, 1542719420);
INSERT INTO `env_agent` VALUES (3, 'torro', '123456', NULL, 2, '', '000100020003', '总代torro', 0.0000, 0.0000, 0, '总代理', 2, '', 0.00, 1, '0.0.0.0', 0, NULL, 1, 0, 1542284765);
INSERT INTO `env_agent` VALUES (4, 'pala', '123456', NULL, 2, '', '0001000200030004', '代理pala', 0.0000, 963.8560, 0, '代理', 3, '', 0.00, 1, '0.0.0.0', 0, NULL, 1, 0, 1547020367);
INSERT INTO `env_agent` VALUES (5, 'coko', '123456', NULL, 1, '', '', '扣扣', 138390221.1995, 0.0000, 0, '总管理', 0, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 0, 1725350160);
INSERT INTO `env_agent` VALUES (9, '罗伯特', '123456', NULL, 2, '', '0001000200030009', '罗伯特', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1541341283, 1542719583);
INSERT INTO `env_agent` VALUES (10, 'tongan1', '123456', NULL, 2, '', '000100020003000a', 'tongan1', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1541341331, 1544291521);
INSERT INTO `env_agent` VALUES (11, 'cz6688', '123456', NULL, 2, '', '000100020003000b', 'cz6688', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1541341405, 1544291529);
INSERT INTO `env_agent` VALUES (12, 'nan5566', '123456', NULL, 2, '', '000100020003000c', 'nan5566', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1541341442, 1547124936);
INSERT INTO `env_agent` VALUES (13, 'chenss', '123456', NULL, 3, '', '000100020003', '财务c', 0.0000, 0.0000, 0, '财务', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 0, 1542719446);
INSERT INTO `env_agent` VALUES (14, 'shengaa', '123456', NULL, 3, '', '000100020003', '财务s', 0.0000, 0.0000, 0, '财务', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 0, 0);
INSERT INTO `env_agent` VALUES (15, '3939889', '3939889', NULL, 2, '', '000100020003000f', '大肥仔', 30989.9000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1541413863, 1544375010);
INSERT INTO `env_agent` VALUES (16, '西瓜太郎', '123456', NULL, 2, '', '0001000200030010', '西瓜太郎', 19661.1280, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1541426198, 1543988540);
INSERT INTO `env_agent` VALUES (17, '小财神', '319888', NULL, 2, '', '0001000200030011', '小财神', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1541427212, 1544291542);
INSERT INTO `env_agent` VALUES (18, '乐抢会', '123456', NULL, 2, '', '0001000200030012', '乐抢会', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1541500397, 1547124947);
INSERT INTO `env_agent` VALUES (19, '创世纪', '123456', NULL, 2, '', '0001000200030013', '创世纪', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1541664759, 1544291549);
INSERT INTO `env_agent` VALUES (20, '听说', '123456', NULL, 2, '', '0001000200030014', '听说', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1541666256, 1544291553);
INSERT INTO `env_agent` VALUES (21, '游乐园', '123456', NULL, 2, '', '0001000200030015', '游乐园', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1541743208, 1544291559);
INSERT INTO `env_agent` VALUES (22, '大地汇', '123456', NULL, 2, '', '0001000200030016', '大地汇', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1541743242, 1544291564);
INSERT INTO `env_agent` VALUES (23, '鱼儿', '123456', NULL, 2, '', '0001000200030017', '鱼哥', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1542866454, 1547124913);
INSERT INTO `env_agent` VALUES (24, 'motors001', '123456', NULL, 2, '', '0001000200030018', 'motors001', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1543386608, 1544291575);
INSERT INTO `env_agent` VALUES (25, 'no1', '123456', NULL, 2, '', '0001000200030019', 'no1', 17700.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1543576317, 1547131383);
INSERT INTO `env_agent` VALUES (26, 'superwilly', '123456', NULL, 2, '', '000100020003001a', 'superwilly', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1543768240, 1544843868);
INSERT INTO `env_agent` VALUES (27, '1314520', '123456', NULL, 2, '', '000100020003001b', '1314520', 9968.7500, 1397.6000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1543936248, 1547644206);
INSERT INTO `env_agent` VALUES (28, '777888test', '123456', NULL, 2, '', '000100020003001c', '777888test', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1544257066, 1544843858);
INSERT INTO `env_agent` VALUES (29, '18859237887', '123456', NULL, 2, '', '000100020003001d', '18859237887', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1544267448, 1544843846);
INSERT INTO `env_agent` VALUES (30, '13588888888', 'qwe123', NULL, 2, '', '000100020003001e', '13588888888', 0.0000, 100.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1544268264, 1547126760);
INSERT INTO `env_agent` VALUES (31, '胖胖红包', '123456', NULL, 2, '', '000100020003001f', '胖胖红包', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1544429634, 1547124972);
INSERT INTO `env_agent` VALUES (32, '13816816888', '123456', NULL, 2, '', '0001000200030020', 'mros', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1544752315, 1544752315);
INSERT INTO `env_agent` VALUES (33, '奇哥', '123456', NULL, 2, '', '0001000200030021', '奇哥（红包）', 0.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1544758186, 1546147943);
INSERT INTO `env_agent` VALUES (34, '老布布', '123456', NULL, 2, '', '0001000200030022', '布老大', 50000.0000, 0.0000, 0, '代理', 3, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 1546094112, 1547279623);
INSERT INTO `env_agent` VALUES (35, 'rcs', '123456', NULL, 11, '', '', 'RCS用戶', 50000.0000, 0.0000, 0, 'RCS群組', 0, NULL, 0.00, 1, '0.0.0.0', 0, NULL, 1, 0, 0);

-- ----------------------------
-- Table structure for env_agent_group
-- ----------------------------
DROP TABLE IF EXISTS `env_agent_group`;
CREATE TABLE `env_agent_group`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '群組名稱',
  `admin_type` tinyint(3) UNSIGNED NULL DEFAULT NULL COMMENT '管理類型 1管理 2代理 3财务',
  `level` tinyint(3) NULL DEFAULT NULL COMMENT '等级 用来确定上下级，换算长度',
  `url_path` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '主頁',
  `menu_list` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '菜单id,以逗號分開',
  `auth_tag` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '允许行为标签',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '權限-群組權限表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of env_agent_group
-- ----------------------------
INSERT INTO `env_agent_group` VALUES (1, '總管理組', 1, 0, '/backend/main/index', '1,93,2,4,5,6,10,11,12,20,21,22,23,30,31,34,40,41,50,51,52,53,60,61,62,63,70,72,73,74,80,81,90,91,92', NULL, 1, 0, 0);
INSERT INTO `env_agent_group` VALUES (2, '開發組', 1, 0, '/backend/main/index', '1,93,2,4,5,6,10,11,12,20,21,22,23,30,31,34,40,41,42,43,44,50,51,52,53,54,55,60,61,62,63,70,72,73,74,80,81,90,91,92', NULL, 1, 0, 0);
INSERT INTO `env_agent_group` VALUES (3, '網站管理組', 1, 0, '/backend/main/index', '1,2,6,10,11,12,20,21,22,23,70,72,73,74', NULL, 1, 0, 0);
INSERT INTO `env_agent_group` VALUES (4, '客戶服務組', 1, 0, '/backend/main/att', '1,93,2,4,5,6,10,11,12,20,21,22,23,30,31,34,40,41,50,51,52,53,54,55,60,61,62,63,70,72,73,74,80,81,90,91,92', NULL, 1, 0, 0);
INSERT INTO `env_agent_group` VALUES (5, '公司', 2, 1, '/agency/main/index', '1,5,20,22,23,30,31,50,51,52,53', NULL, 1, 0, 0);
INSERT INTO `env_agent_group` VALUES (6, '股東', 2, 2, '/agency/main/index', '1,5,20,23,30,31,50,51,52,53', NULL, 1, 0, 0);
INSERT INTO `env_agent_group` VALUES (7, '總代理', 2, 3, '/agency/main/index', '1,5,30,31,50,51,52,53', NULL, 1, 0, 0);
INSERT INTO `env_agent_group` VALUES (8, '代理', 2, 4, '/agency/main/index', '1,4,5,6,10,11,12,20,21,22,23,30,31,34,40,41,50,51,52,60,61,62,70,72,73,74,80,81', NULL, 1, 0, 0);
INSERT INTO `env_agent_group` VALUES (9, '财务', 3, 0, '/agency/main/acc', '', NULL, 1, 0, 0);

-- ----------------------------
-- Table structure for env_agent_site
-- ----------------------------
DROP TABLE IF EXISTS `env_agent_site`;
CREATE TABLE `env_agent_site`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `agent_id` int(10) UNSIGNED NULL DEFAULT 0,
  `site_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '对接 uuid',
  `aes_key` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT 'aes_key',
  `aes_iv` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT 'aes_iv',
  `site_sn` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '管理序号',
  `prefix` varchar(4) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '前缀',
  `score` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '对接转分',
  `site_url` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户返回',
  `refer_url` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '用户来源',
  `is_work` tinyint(3) NULL DEFAULT NULL COMMENT '开关',
  `expire_ts` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '过期时间',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_agent_site
-- ----------------------------
INSERT INTO `env_agent_site` VALUES (1, 4, '635f0e5309a449368d29b50a5658c0fd', '83f127463a4f459d80f8bde32e94fa7d', 'asDFgoi894fV45(*', '0001000200030004', 'st01', 0.0000, NULL, NULL, 1, 0, 1, 1526285286, NULL);
INSERT INTO `env_agent_site` VALUES (2, 0, '2c53edff707c47f6a3c718d5a535740b', 'c514cf1f5702445f9970ace56538780a', 'abG2254KK0!h*66z', '000200020002', 'km01', 0.0000, NULL, NULL, 1, 0, 1, 1526290758, 0);
INSERT INTO `env_agent_site` VALUES (3, 4, '14faf765dc90443ab6a961c5afddc65c', '473fd9358ba64c41a03be6b058ae24a3', 'bk1ui765849!!Ze)', '0001000200030004', 'tst1', 0.0000, NULL, NULL, 1, 0, 1, 1526291243, 1539589821);

-- ----------------------------
-- Table structure for env_api
-- ----------------------------
DROP TABLE IF EXISTS `env_api`;
CREATE TABLE `env_api`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` char(150) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '接口名称',
  `group_id` int(6) UNSIGNED NOT NULL DEFAULT 0 COMMENT '接口分组',
  `request_type` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '请求类型 0:POST  1:GET',
  `api_url` char(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '请求路径',
  `describe` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '接口描述',
  `describe_text` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL COMMENT '接口富文本描述',
  `is_request_data` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否需要请求数据',
  `request_data` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '请求数据',
  `response_data` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '响应数据',
  `is_response_data` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否需要响应数据',
  `is_user_token` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否需要用户token',
  `is_response_sign` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否返回数据签名',
  `is_request_sign` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否验证请求数据签名',
  `response_examples` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '响应栗子',
  `developer` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '研发者',
  `api_status` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '接口状态（0:待研发，1:研发中，2:测试中，3:已完成）',
  `is_page` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否为分页接口 0：否  1：是',
  `sort` tinyint(5) UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '数据状态',
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 192 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'API表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_api
-- ----------------------------
INSERT INTO `env_api` VALUES (186, '登录或注册', 34, 0, 'common/login', '系统登录注册接口，若用户名存在则验证密码正确性，若用户名不存在则注册新用户，返回 user_token 用于操作需验证身份的接口', '', 1, '[{\"field_name\":\"username\",\"data_type\":\"0\",\"is_require\":\"1\",\"field_describe\":\"\\u7528\\u6237\\u540d\"},{\"field_name\":\"password\",\"data_type\":\"0\",\"is_require\":\"1\",\"field_describe\":\"\\u5bc6\\u7801\"}]', '[{\"field_name\":\"data\",\"data_type\":\"2\",\"field_describe\":\"\\u4f1a\\u5458\\u6570\\u636e\\u53causer_token\"}]', 1, 0, 1, 0, '{\r\n    &quot;code&quot;: 0,\r\n    &quot;msg&quot;: &quot;操作成功&quot;,\r\n    &quot;data&quot;: {\r\n        &quot;member_id&quot;: 51,\r\n        &quot;nickname&quot;: &quot;sadasdas&quot;,\r\n        &quot;username&quot;: &quot;sadasdas&quot;,\r\n        &quot;create_time&quot;: &quot;2017-09-09 13:40:17&quot;,\r\n        &quot;user_token&quot;: &quot;eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJPbmVCYXNlIEpXVCIsImlhdCI6MTUwNDkzNTYxNywiZXhwIjoxNTA0OTM2NjE3LCJhdWQiOiJPbmVCYXNlIiwic3ViIjoiT25lQmFzZSIsImRhdGEiOnsibWVtYmVyX2lkIjo1MSwibmlja25hbWUiOiJzYWRhc2RhcyIsInVzZXJuYW1lIjoic2FkYXNkYXMiLCJjcmVhdGVfdGltZSI6IjIwMTctMDktMDkgMTM6NDA6MTcifX0.6PEShODuifNsa-x1TumLoEaR2TCXpUEYgjpD3Mz3GRM&quot;\r\n    }\r\n}', 0, 1, 0, 0, 1, 1504501410, 1520504982);
INSERT INTO `env_api` VALUES (187, '文章分类列表', 44, 0, 'article/categorylist', '文章分类列表接口', '', 0, '', '[{\"field_name\":\"id\",\"data_type\":\"0\",\"field_describe\":\"\\u6587\\u7ae0\\u5206\\u7c7bID\"},{\"field_name\":\"name\",\"data_type\":\"0\",\"field_describe\":\"\\u6587\\u7ae0\\u5206\\u7c7b\\u540d\\u79f0\"}]', 1, 0, 0, 0, '{\r\n    &quot;code&quot;: 0,\r\n    &quot;msg&quot;: &quot;操作成功&quot;,\r\n    &quot;data&quot;: [\r\n        {\r\n            &quot;id&quot;: 2,\r\n            &quot;name&quot;: &quot;测试文章分类2&quot;\r\n        },\r\n        {\r\n            &quot;id&quot;: 1,\r\n            &quot;name&quot;: &quot;测试文章分类1&quot;\r\n        }\r\n    ]\r\n}', 0, 0, 0, 2, 1, 1504765581, 1520504982);
INSERT INTO `env_api` VALUES (188, '文章列表', 44, 0, 'article/articlelist', '文章列表接口', '', 1, '[{\"field_name\":\"category_id\",\"data_type\":\"0\",\"is_require\":\"0\",\"field_describe\":\"\\u82e5\\u4e0d\\u4f20\\u9012\\u6b64\\u53c2\\u6570\\u5219\\u4e3a\\u6240\\u6709\\u5206\\u7c7b\"}]', '', 0, 0, 0, 0, '{\r\n    &quot;code&quot;: 0,\r\n    &quot;msg&quot;: &quot;操作成功&quot;,\r\n    &quot;data&quot;: {\r\n        &quot;total&quot;: 9,\r\n        &quot;per_page&quot;: &quot;10&quot;,\r\n        &quot;current_page&quot;: 1,\r\n        &quot;last_page&quot;: 1,\r\n        &quot;data&quot;: [\r\n            {\r\n                &quot;id&quot;: 16,\r\n                &quot;name&quot;: &quot;11111111&quot;,\r\n                &quot;category_id&quot;: 2,\r\n                &quot;describe&quot;: &quot;22222222&quot;,\r\n                &quot;create_time&quot;: &quot;2017-08-07 13:58:37&quot;\r\n            },\r\n            {\r\n                &quot;id&quot;: 15,\r\n                &quot;name&quot;: &quot;tttttt&quot;,\r\n                &quot;category_id&quot;: 1,\r\n                &quot;describe&quot;: &quot;sddd&quot;,\r\n                &quot;create_time&quot;: &quot;2017-08-07 13:24:46&quot;\r\n            }\r\n        ]\r\n    }\r\n}', 0, 0, 1, 1, 1, 1504779780, 1520504982);
INSERT INTO `env_api` VALUES (189, '首页接口', 45, 0, 'combination/index', '首页聚合接口', '', 1, '[{\"field_name\":\"category_id\",\"data_type\":\"0\",\"is_require\":\"0\",\"field_describe\":\"\\u6587\\u7ae0\\u5206\\u7c7bID\"}]', '[{\"field_name\":\"article_category_list\",\"data_type\":\"2\",\"field_describe\":\"\\u6587\\u7ae0\\u5206\\u7c7b\\u6570\\u636e\"},{\"field_name\":\"article_list\",\"data_type\":\"2\",\"field_describe\":\"\\u6587\\u7ae0\\u6570\\u636e\"}]', 1, 0, 1, 0, '{\r\n    &quot;code&quot;: 0,\r\n    &quot;msg&quot;: &quot;操作成功&quot;,\r\n    &quot;data&quot;: {\r\n        &quot;article_category_list&quot;: [\r\n            {\r\n                &quot;id&quot;: 2,\r\n                &quot;name&quot;: &quot;测试文章分类2&quot;\r\n            },\r\n            {\r\n                &quot;id&quot;: 1,\r\n                &quot;name&quot;: &quot;测试文章分类1&quot;\r\n            }\r\n        ],\r\n        &quot;article_list&quot;: {\r\n            &quot;total&quot;: 8,\r\n            &quot;per_page&quot;: &quot;2&quot;,\r\n            &quot;current_page&quot;: &quot;1&quot;,\r\n            &quot;last_page&quot;: 4,\r\n            &quot;data&quot;: [\r\n                {\r\n                    &quot;id&quot;: 15,\r\n                    &quot;name&quot;: &quot;tttttt&quot;,\r\n                    &quot;category_id&quot;: 1,\r\n                    &quot;describe&quot;: &quot;sddd&quot;,\r\n                    &quot;create_time&quot;: &quot;2017-08-07 13:24:46&quot;\r\n                },\r\n                {\r\n                    &quot;id&quot;: 14,\r\n                    &quot;name&quot;: &quot;1111111111111111111&quot;,\r\n                    &quot;category_id&quot;: 1,\r\n                    &quot;describe&quot;: &quot;123123&quot;,\r\n                    &quot;create_time&quot;: &quot;2017-08-04 15:37:20&quot;\r\n                }\r\n            ]\r\n        }\r\n    }\r\n}', 0, 0, 1, 0, 1, 1504785072, 1520504982);
INSERT INTO `env_api` VALUES (190, '详情页接口', 45, 0, 'combination/details', '详情页接口', '', 1, '[{\"field_name\":\"article_id\",\"data_type\":\"0\",\"is_require\":\"1\",\"field_describe\":\"\\u6587\\u7ae0ID\"}]', '[{\"field_name\":\"article_category_list\",\"data_type\":\"2\",\"field_describe\":\"\\u6587\\u7ae0\\u5206\\u7c7b\\u6570\\u636e\"},{\"field_name\":\"article_details\",\"data_type\":\"2\",\"field_describe\":\"\\u6587\\u7ae0\\u8be6\\u60c5\\u6570\\u636e\"}]', 1, 0, 0, 0, '{\r\n    &quot;code&quot;: 0,\r\n    &quot;msg&quot;: &quot;操作成功&quot;,\r\n    &quot;data&quot;: {\r\n        &quot;article_category_list&quot;: [\r\n            {\r\n                &quot;id&quot;: 2,\r\n                &quot;name&quot;: &quot;测试文章分类2&quot;\r\n            },\r\n            {\r\n                &quot;id&quot;: 1,\r\n                &quot;name&quot;: &quot;测试文章分类1&quot;\r\n            }\r\n        ],\r\n        &quot;article_details&quot;: {\r\n            &quot;id&quot;: 1,\r\n            &quot;name&quot;: &quot;213&quot;,\r\n            &quot;category_id&quot;: 1,\r\n            &quot;describe&quot;: &quot;test001&quot;,\r\n            &quot;content&quot;: &quot;第三方发送到&quot;&quot;&quot;,\r\n            &quot;create_time&quot;: &quot;2014-07-22 11:56:53&quot;\r\n        }\r\n    }\r\n}', 0, 0, 0, 0, 1, 1504922092, 1520504982);
INSERT INTO `env_api` VALUES (191, '修改密码', 34, 0, 'common/changepassword', '修改密码接口', '', 1, '[{\"field_name\":\"old_password\",\"data_type\":\"0\",\"is_require\":\"1\",\"field_describe\":\"\\u65e7\\u5bc6\\u7801\"},{\"field_name\":\"new_password\",\"data_type\":\"0\",\"is_require\":\"1\",\"field_describe\":\"\\u65b0\\u5bc6\\u7801\"}]', '', 0, 1, 0, 0, '{\r\n    &quot;code&quot;: 0,\r\n    &quot;msg&quot;: &quot;操作成功&quot;,\r\n    &quot;exe_time&quot;: &quot;0.037002&quot;\r\n}', 0, 0, 0, 0, 1, 1504941496, 1520504982);

-- ----------------------------
-- Table structure for env_api_group
-- ----------------------------
DROP TABLE IF EXISTS `env_api_group`;
CREATE TABLE `env_api_group`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` char(120) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT 'aip分组名称',
  `sort` tinyint(4) UNSIGNED NOT NULL DEFAULT 0,
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 72 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'api分组表' ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of env_api_group
-- ----------------------------
INSERT INTO `env_api_group` VALUES (34, '基础接口', 0, 1504501195, 0, 1);
INSERT INTO `env_api_group` VALUES (44, '文章接口', 1, 1504765319, 1504765319, 1);
INSERT INTO `env_api_group` VALUES (45, '聚合接口', 0, 1504784149, 1504784149, 1);

-- ----------------------------
-- Table structure for env_article
-- ----------------------------
DROP TABLE IF EXISTS `env_article`;
CREATE TABLE `env_article`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '文章ID',
  `member_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '会员id',
  `name` char(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '文章名称',
  `category_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '文章分类',
  `describe` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '描述',
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '文章内容',
  `cover_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '封面图片id',
  `file_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '文件id',
  `img_ids` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '数据状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 41 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '文章表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of env_article
-- ----------------------------
INSERT INTO `env_article` VALUES (23, 1, '序言', 7, 'OneBase 是什么？', '&lt;h3 class=&quot;line&quot;&gt;\r\n	ThinkPHP -&amp;gt; OneBase -&amp;gt; 产品\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	OneBase是一个免费开源的，快速、简单的面向对象的应用研发架构，是为了快速研发应用而诞生的。在保持出色的性能和新颖设计思想同时，也注重易用性。遵循Apache2开源许可协议发布，意味着你可以免费使用OneBase，允许把您基于OneBase研发的应用开源或商业产品发布/销售。\r\n&lt;/p&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	主要特性\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;strong&gt;规范&lt;/strong&gt;： OneBase 提供一套编码规范，可使团队研发协作事半功倍。&lt;br /&gt;\r\n&lt;strong&gt;严谨&lt;/strong&gt;： 异常严谨的错误检测和安全机制，详细的日志信息，为您的研发保驾护航。&lt;br /&gt;\r\n&lt;strong&gt;灵活&lt;/strong&gt;： 分层，服务，插件等合理的解耦合设计使您升级框架或需求变更得心应手。&lt;br /&gt;\r\n&lt;strong&gt;接口&lt;/strong&gt;： 完善的接口研发架构，使您只需关注业务逻辑研发，省心省力。&lt;br /&gt;\r\n&lt;strong&gt;高效&lt;/strong&gt;： 自动缓存设计，抛弃了处处判断的尴尬，使您不知不觉中已经使用了缓存。&lt;br /&gt;\r\n&lt;strong&gt;特色&lt;/strong&gt;： 无限级权限控制，垃圾资源回收，系统通用回收站，SEO变量支持，性能与操作监控，等各种脑洞大开的设计思想。\r\n&lt;/p&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	捐赠我们\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	OneBase致力于简化企业和个人应用研发，您的帮助是对我们最大的支持和动力！\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	OneBase团队一直在坚持不懈地努力，并坚持开源和免费提供使用，帮助开发人员更加方便的进行应用快速研发，如果您对我们的成果表示认同并且觉得对您有所帮助我们愿意接受来自各方面的捐赠^_^。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	************ &lt;strong&gt;微信捐赠&lt;/strong&gt; ************************* &lt;strong&gt;支付宝捐赠&lt;/strong&gt; ************\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/6640ec28b9701a85b8a970e53b870da3_265x265.png&quot; alt=&quot;&quot; /&gt;&lt;img src=&quot;https://box.kancloud.cn/b63395ec098a6e3c823825167bd6ffd7_265x265.png&quot; alt=&quot;&quot; /&gt;&lt;br /&gt;\r\n************************* &lt;strong&gt;QQ交流群：477824874&lt;/strong&gt; *********************\r\n&lt;/p&gt;', 0, 0, '', 1509620805, 1509762405, 1);
INSERT INTO `env_article` VALUES (24, 1, '安装OneBase', 7, 'OneBase安装环境要求', '&lt;h1 class=&quot;line&quot;&gt;\r\n	OneBase安装环境要求\r\n&lt;/h1&gt;\r\n&lt;hr /&gt;\r\n&lt;pre&gt;PHP &amp;gt;= &lt;span class=&quot;hljs-number&quot;&gt;7.0&lt;/span&gt;&lt;span class=&quot;hljs-number&quot;&gt;.0&lt;/span&gt; PDO PHP &lt;span class=&quot;hljs-keyword&quot;&gt;Extension&lt;/span&gt; MBstring PHP &lt;span class=&quot;hljs-keyword&quot;&gt;Extension&lt;/span&gt; CURL PHP &lt;span class=&quot;hljs-keyword&quot;&gt;Extension&lt;/span&gt; &lt;/pre&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	开始安装\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;strong&gt;下载源码&lt;/strong&gt;：&lt;a href=&quot;https://gitee.com/Bigotry/OneBase&quot;&gt;https://gitee.com/Bigotry/OneBase&lt;/a&gt; \r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	1.下载源码后解压至Web目录。&lt;br /&gt;\r\n2.配置虚拟主机指向源码public目录。&lt;br /&gt;\r\n3.一切就绪后访问域名会看到引导安装界面。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	若安装流程正常执行完毕会跳转至系统首页，此时OneBase已经安装完成啦 ^_^\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;br /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;br /&gt;\r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	&lt;strong&gt;常见安装问题：&lt;/strong&gt; \r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	&lt;strong&gt;1. No input file specified&lt;/strong&gt; \r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	&lt;strong&gt;解决办法 （.htaccess 文件 RewriteRule 改成这句 ^(.*)$ index.php [L,E=PATH_INFO:$1]）&lt;/strong&gt; \r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;br /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;strong&gt;2. 某些Nginx版本下出现，控制器不存在问题，参考以下配置文件&lt;/strong&gt; \r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;br /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;/upload/picture/20171206/a770f61efb2ce03d85bb4bff7a8c70d7.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;br /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	演示系统配置文件参考 &lt;a href=&quot;https://www.kancloud.cn/onebase/onebase/441504&quot;&gt;https://www.kancloud.cn/onebase/onebase/441504&lt;/a&gt; \r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;br /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;span id=&quot;__kindeditor_bookmark_start_0__&quot;&gt;&lt;/span&gt; \r\n&lt;/p&gt;', 0, 0, '', 1509762474, 1512538659, 1);
INSERT INTO `env_article` VALUES (25, 1, '研发规范', 7, '团队研发事半功倍', '&lt;h1 class=&quot;line&quot;&gt;\r\n	研发规范\r\n&lt;/h1&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	目录和文件命名\r\n&lt;/h3&gt;\r\n&lt;ul&gt;\r\n	&lt;li&gt;\r\n		目录命令使用小写加下划线。\r\n	&lt;/li&gt;\r\n	&lt;li&gt;\r\n		类库、函数文件统一以.php为后缀。\r\n	&lt;/li&gt;\r\n	&lt;li&gt;\r\n		类的文件名均以命名空间定义，并且命名空间的路径和类库文件所在路径一致。\r\n	&lt;/li&gt;\r\n	&lt;li&gt;\r\n		类文件采用驼峰法命名（首字母大写），其它文件采用小写加下划线命名。\r\n	&lt;/li&gt;\r\n	&lt;li&gt;\r\n		类名和类文件名保持一致，统一采用驼峰法命名（首字母大写）。\r\n	&lt;/li&gt;\r\n&lt;/ul&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	函数和类、属性命名\r\n&lt;/h3&gt;\r\n&lt;ul&gt;\r\n	&lt;li&gt;\r\n		类的命名采用驼峰法（首字母大写），例如 User。\r\n	&lt;/li&gt;\r\n	&lt;li&gt;\r\n		函数的命名使用小写字母和下划线（小写字母开头）的方式，例如 get_client_ip。\r\n	&lt;/li&gt;\r\n	&lt;li&gt;\r\n		方法的命名使用驼峰法（首字母小写），例如 getUserName。\r\n	&lt;/li&gt;\r\n	&lt;li&gt;\r\n		属性的命名使用驼峰法（首字母小写），例如 tableName、instance。\r\n	&lt;/li&gt;\r\n	&lt;li&gt;\r\n		类名和类文件名保持一致，统一采用驼峰法命名（首字母大写）。\r\n	&lt;/li&gt;\r\n&lt;/ul&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	常量和配置命名\r\n&lt;/h3&gt;\r\n&lt;ul&gt;\r\n	&lt;li&gt;\r\n		常量以大写字母和下划线命名，例如 APP_PATH。\r\n	&lt;/li&gt;\r\n	&lt;li&gt;\r\n		配置参数以小写字母和下划线命名，例如 url_route_on。\r\n	&lt;/li&gt;\r\n&lt;/ul&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	数据表和字段命名\r\n&lt;/h3&gt;\r\n&lt;ul&gt;\r\n	&lt;li&gt;\r\n		数据表和字段采用小写加下划线方式命名，并注意字段名不要以下划线开头，例如 think_user 表和 user_name字段，不建议使用驼峰和中文作为数据表字段命名。\r\n	&lt;/li&gt;\r\n&lt;/ul&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	编码建议\r\n&lt;/h3&gt;\r\n&lt;ul&gt;\r\n	&lt;li&gt;\r\n		每个类（不含注释）代码应在200行以内，每个方法（不含注释）代码应在20行以内。\r\n	&lt;/li&gt;\r\n	&lt;li&gt;\r\n		控制器层（controller）中，尽量不出现 if else switch 等流程分支语句。\r\n	&lt;/li&gt;\r\n	&lt;li&gt;\r\n		业务逻辑尽量封装在逻辑层（logic）中，供控制器调用。\r\n	&lt;/li&gt;\r\n	&lt;li&gt;\r\n		数据模型层（model）尽量在逻辑层 logic 中使用，尽量不要再控制器中直接使用model。\r\n	&lt;/li&gt;\r\n	&lt;li&gt;\r\n		数据验证尽量写在验证层（validate）中，供逻辑层调用，尽量不要在控制器中进行数据验证。\r\n	&lt;/li&gt;\r\n	&lt;li&gt;\r\n		支付|短信 等尽量封装为服务便于后续扩展，图标选择|省市县联动 等尽量封装为插件便于后续复用。\r\n	&lt;/li&gt;\r\n	&lt;li&gt;\r\n		API接口尽量根据APP界面实现组合接口，减少APP接口请求。\r\n	&lt;/li&gt;\r\n	&lt;li&gt;\r\n		其他文档中遗漏项，尽量参考OneBase编码与命名。\r\n	&lt;/li&gt;\r\n&lt;/ul&gt;', 0, 0, '', 1509762507, 1509763729, 1);
INSERT INTO `env_article` VALUES (26, 1, '目录结构', 7, 'OneBase目录结构', '&lt;img src=&quot;/upload/picture/20171206/e49c32fb18c336cf8706e81c704e6774.png&quot; alt=&quot;&quot; /&gt;&lt;br /&gt;', 0, 0, '', 1509762529, 1512538717, 1);
INSERT INTO `env_article` VALUES (27, 1, '首页介绍', 8, '后台登录与首页介绍', '&lt;h3 class=&quot;line&quot;&gt;\r\n	后台首页\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	安装完成以后输入 &lt;a href=&quot;http://xn--eqrt2g04jtsx/admin.php&quot;&gt;http://您的域名/admin.php&lt;/a&gt; 即可进入后台页面，若没有登录则会跳转登录页面。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/fcea4ef525c3d80d03acf8c94e4149f8_1920x1000.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	登录完成后即可进入后台首页\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/8f67981df66d26204af877e920d7e15a_1920x1002.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	后台分四个区域 顶部，左侧，内容，底部。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;strong&gt;顶部&lt;/strong&gt;：左侧为产品名称，旁边小图标可控制左侧是否展开，顶部右侧齿轮按钮可设置后台皮肤与布局，点击昵称区域可显示上次登录时间，时间下方左侧为 清空系统缓存按钮，右侧为退出系统按钮。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;strong&gt;左侧&lt;/strong&gt;：左侧为系统的菜单区域，左侧菜单为无限级菜单，后台的菜单管理中可控制左侧菜单与上面的图标和链接。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;strong&gt;内容&lt;/strong&gt;：内容区域分左右布局，左侧为系统信息，显示了系统的版本与依赖框架的版本包括运行环境，右侧为产品信息，值得注意的是右侧下方两项，缓存量与命中率只有后台开启自动缓存的情况下才会统计，缓存量是自动缓存的key数量，命中率为\r\n 查询次数与读取缓存次数计算出来的，比如  查询了 2次，第一次查询了数据库，第二次直接从缓存中读取，那么命中率为50%。&lt;br /&gt;\r\n系统信息与产品信息上方左侧为当前操作的标题信息，默认读取菜单名称，也可以控制器中使用 setTitle 方法设置，右侧为面包屑，可标识当前页面的位置结构。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;strong&gt;底部&lt;/strong&gt;：底部分左右布局，左侧为OneBase的版权信息，右侧为版本号，浮动在右下角的是TP5的调试信息，可在配置文件中关闭，研发阶段建议开启。\r\n&lt;/p&gt;', 0, 0, '', 1509792865, 1509792865, 1);
INSERT INTO `env_article` VALUES (28, 1, '会员管理', 8, '会员管理及无限级权限介绍', '&lt;h1 class=&quot;line&quot;&gt;\r\n	会员管理\r\n&lt;/h1&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	会员列表\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/98ae6e56979ef99082e34b3855c2d2b8_1920x1005.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	OneBase的会员列表是带继承关系的，超级管理员查看可看到所有的会员数据，上方有两个按钮，新增与导出，导出功能为演示系统导出功能的用法，数据列表中的操作按钮有授权与删除，授权可设置会员所在权限组，删除为软删除，需要彻底删除后面介绍回收站时会讲解。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;strong&gt;注意&lt;/strong&gt;：新增会员时表单中有一项 &ldquo;是否共享会员&rdquo;， 若选择共享会员自己的会员则会继承给添加的会员，添加的会员就可以在会员列表中查看到自己的会员数据，若不共享则添加的会员就没有权限查看自己的会员数据。\r\n&lt;/p&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	权限管理\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/ab02d0de03680b08ff9bf439608836e1_1903x945.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	权限管理点开默认为权限组列表页，可新增，删除，编辑 权限组信息。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;strong&gt;注意&lt;/strong&gt;：每个会员的权限组都是独立的，菜单授权功能也是带继承关系的，超级管理员拥有所有添加在菜单中的节点权限，比如：超级管理员添加\r\n 权限组 A， 并设置权限组A的菜单权限为 a1 a2 a3 a4 a5，然后添加一个会员 张三，将张三授权到权限组 A \r\n中，张三登录进来后，点击权限管理 是看不到 超级管理员的权限组信息的，张三此时可添加自己的权限组 B，然后给 B权限组设置 菜单权限，此时 \r\n张三可设置的菜单节点为 A 组 的最大权限 a1 a2 a3 a4 a5，那么 张三给B组的菜单权限设置为 a1 a2 a3权限， \r\n并添加李四进B组，李四 添加自己的权限组，可分配的最大权限即为 a1 a2 a3，OneBase的权限是可以这样无限的继承分配下去 ^_^。\r\n&lt;/p&gt;', 0, 0, '', 1509792935, 1509792935, 1);
INSERT INTO `env_article` VALUES (29, 1, '系统设置与配置管理', 8, '设置系统中需要使用的信息，在系统中通过 config 函数取值使用', '&lt;h1 class=&quot;line&quot; style=&quot;font-size:2.25em;font-family:&amp;quot;font-weight:200;color:rgba(0, 0, 0, 0.87);font-style:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	系统设置与配置管理\r\n&lt;/h1&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot; style=&quot;font-family:&amp;quot;font-weight:200;font-size:1.5em;color:rgba(0, 0, 0, 0.87);font-style:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	系统设置\r\n&lt;/h3&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/1bf57e33aa50f1a5ced8cb49638a20fa_1920x947.png&quot; alt=&quot;&quot; style=&quot;border:0px;&quot; /&gt; \r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	系统设置是设置系统中需要使用的字符串，数组，文本 等信息，在系统中通过 config 函数取值使用。\r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	OneBase 默认支持 数字，字符，文本，枚举，数组 5种配置类型，如有需要可自行扩展，后续手册中也会演示扩展配置类型的教程。\r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	系统设置值之前需要先添加系统配置，下面看下如何添加系统配置。\r\n&lt;/p&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot; style=&quot;font-family:&amp;quot;font-weight:200;font-size:1.5em;color:rgba(0, 0, 0, 0.87);font-style:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	配置列表与配置新增\r\n&lt;/h3&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/f993980d47992aee3b1bb7aafa079243_1917x945.png&quot; alt=&quot;&quot; style=&quot;border:0px;&quot; /&gt; \r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/2aa1a9ed50c0b7c1dbe093adaceb09a2_1918x943.png&quot; alt=&quot;&quot; style=&quot;border:0px;&quot; /&gt; \r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	&lt;strong&gt;注意&lt;/strong&gt;：系统设置与配置列表 上面的 基础，数据，系统，API 四项 也属于系统配置，在配置列表中是可以找到的，若需要添加新的配置分组可直接在系统设置中进行设置。\r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	下面咱们演示添加一个枚举与一个字符配置\r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	添加一个客服电话字符配置\r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/c6a21953d9548a2e588c25e02736454d_1920x730.png&quot; alt=&quot;&quot; style=&quot;border:0px;&quot; /&gt; \r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	添加一个语言枚举配置\r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/92d4f8fbeb0dadd88ddc5cbb325210f7_1919x811.png&quot; alt=&quot;&quot; style=&quot;border:0px;&quot; /&gt; \r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	添加了两个配置后，咱们来看一下系统设置。\r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/461df4a992ddd491056d49afc03a0fce_1917x820.png&quot; alt=&quot;&quot; style=&quot;border:0px;&quot; /&gt; \r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	发现多出了 两个设置选项，显示顺序可在添加配置时根据排序值控制，这里不再叙述。\r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	客服电话 是字符类型的配置，所以设置时 可以直接输入字符串值。\r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	枚举类型是单选择框只能选择一个值，因为咱们添加时配置值默认输入的是0，所以此时默认的是 PHP，默认选择值也就是 配置项 中 冒号 : 之前的内容，注意冒号是英文冒号，前后值不要包含空格，一个选项独占一行。\r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	下面咱们看看 在程序中如何使用\r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/e6c3550fc71329855a9f53f3165c78fc_722x599.png&quot; alt=&quot;&quot; style=&quot;border:0px;&quot; /&gt; \r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	在代码中咱们通过 config函数获取了 刚才的配置标识对应的值，下面看下输出结果。\r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/b28fb82d6ec4f7cf59e5c13754431310_692x111.png&quot; alt=&quot;&quot; style=&quot;border:0px;&quot; /&gt; \r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	输出了 刚才配置的客服电话 与 语言选项，若咱们在设置中将 客服电话修改为 18521353332 将 语言选项设置为 C#，那么 输出结果将变成 18521353332 与 2 。\r\n&lt;/p&gt;\r\n&lt;p style=&quot;color:rgba(0, 0, 0, 0.87);font-family:&amp;quot;font-size:15.96px;font-style:normal;font-weight:normal;text-align:start;text-indent:0px;background-color:#FFFFFF;&quot;&gt;\r\n	^_^。 理解了吧，是不是很简单。 至于OneBase默认自带的配置 后续章节会介绍蛤~\r\n&lt;/p&gt;', 0, 0, '', 1509966353, 1509966399, 1);
INSERT INTO `env_article` VALUES (30, 1, '菜单管理', 8, 'OneBase 后台菜单是无限级的，意味着您的后台菜单可以无限制的往下层添加', '&lt;h1 class=&quot;line&quot;&gt;\r\n	菜单管理\r\n&lt;/h1&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	菜单列表\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/cae5ec29ba13bd71a1db0aaab597481c_1919x942.png&quot; alt=&quot;&quot; /&gt; \r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	OneBase 后台菜单是无限级的，意味着您的后台菜单可以无限制的往下层添加。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	后台查看下级菜单可点击菜单名称或右侧子菜单按钮，此处使用的是递归遍历，所以点进去后模板与外层模板是一样的。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	初学者添加后台菜单建议参考OneBase现有的菜单数据添加。\r\n&lt;/p&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	菜单添加\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/8e68f8eec7b630965f564095edf30820_1905x666.png&quot; alt=&quot;&quot; /&gt; \r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	菜单名称是用于后台显示的和用户识别的，排序值是控制菜单后台显示顺序的（同级有效），链接是指点击菜单后跳转的页面语法（控制器/方法），上级菜单是指当前添加菜单属于某个菜单下级，是否隐藏是控制是否出现在后台菜单中的（隐藏菜单也会进行权限验证），图标是后台菜单名称前面的小图标，此处小图标选择已经封装成了插件需要使用小图标选择时参考菜单添加与编辑这里，小图标库也可以进行扩展（参考\r\n font-awesome）。\r\n&lt;/p&gt;', 0, 0, '', 1510137834, 1510137842, 1);
INSERT INTO `env_article` VALUES (31, 1, '系统回收站', 8, 'OneBase 的回收站不是其他产品那种 某个表（如：订单或文章）的回收站喔，而是整个系统所有数据的回收站喔~', '&lt;h1 class=&quot;line&quot;&gt;\r\n	系统回收站\r\n&lt;/h1&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	回收站\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/1025ac572b017963b83ad26b9c6cb517_1914x699.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	OneBase 的回收站不是其他产品那种 某个表（如：订单或文章）的回收站喔，而是整个系统所有数据的回收站喔~\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	下面咱们介绍一下回收站列表页面，上图中 第一列是 数据模型名称，第二列是 数据模型路径，第三列是指 此模型下面被删除数据的数量，第四列是操作列，点击数据可查看此模型被删除的数据。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	小伙伴们看到这里有列表 但是没有新增是不是很好奇数据从哪里来的丫 ^_^。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/058e92152bfb5296e58bf16c663fdb96_1918x783.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	就是这里。。系统设置里面的系统分组中有个回收站配置，key为模型名称，值为显示列。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	意思就是 冒号前面是 模型的名称 如：用户模型（Member），冒号后面是 回收站数据 页面中显示的名称。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	腻害吧，在这里配置完成后 咱们的回收站就会自动显示对应的模型，查看被删除的数据，还可以还原和彻底干掉喔~\r\n&lt;/p&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	回收站数据\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/ee37aaf33b7b5080c2fcfe7a6365a1de_1918x698.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	比如上图中就是点击菜单模型旁边的数据看到的页面，里面这些数据 都是被删除的数据，点击彻底删除就可以彻底的让Ta消失。。再也找不回来了。所以要慎重(⊙o⊙)&hellip; ，点击恢复正常 可以 把删除状态恢复为正常数据状态，在菜单管理中就可以看到啦。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	系统回收站就介绍到这里咯，还有疑问可加入QQ交流群：477824874 交流蛤~期待您的光临。\r\n&lt;/p&gt;', 0, 0, '', 1510218109, 1510218109, 1);
INSERT INTO `env_article` VALUES (32, 1, '服务管理', 8, 'OneBase 已经集成了 支付服务和云存储服务，OneBase 追求的不是服务有多少，插件有多少，而是给开发者们一套可扩展性强，适合用来二次研发的架构', '&lt;h1 class=&quot;line&quot;&gt;\r\n	服务管理\r\n&lt;/h1&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	系统服务列表\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/05df6205da557c801dd1d061d27317a9_1917x650.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	图中可以看到OneBase 已经集成了 支付服务和云存储服务，OneBase \r\n追求的不是服务有多少，插件有多少，而是给开发者们一套可扩展性强，适合用来二次研发的架构，所以OneBase 自带的服务、驱动、插件 \r\n主要是起一个引导作用，实际研发中根据实际情况分析，然后进行服务、驱动、插件、函数 等封装。\r\n&lt;/p&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	服务驱动列表\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/75855cf08e4d06f5b94ac91fd278cc97_1915x679.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	点开支付服务右侧的驱动，可以看到已经存在支付宝、微信支付、易宝支付 的驱动，由此处就可以看到 想扩展其他支付驱动很方便，至于服务和驱动 如果进行编码及研发，可参考后续章节的服务研发及使用。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/46d13fa1b8d41e0f5596932434a78ad4_1915x731.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/68456ee3cee2ebedb4a9b86a571ccdc1_1915x736.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	上图为 点开 微信驱动安装与支付宝驱动安装的效果，细心的小伙伴会发现 浏览器上的URL并没有变化，而是参数在变化。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	此处使用了多态性的设计，使不同的驱动安装 展示不同的表单录入项，至于需要录入的录入项则是由驱动研发时进行控制的。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	这里只是介绍，具体研发及扩展 请阅读后续章节蛤。^_^。\r\n&lt;/p&gt;', 0, 0, '', 1510307288, 1510307288, 1);
INSERT INTO `env_article` VALUES (33, 1, '插件管理', 8, 'OneBase 可以自己扩展插件哦', '&lt;h1 class=&quot;line&quot;&gt;\r\n	插件管理\r\n&lt;/h1&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	钩子列表\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/232758b9b204a053cd07634fa33a47ce_1918x703.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	插件列表\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/b7406939a59699f894e653fe95eeaf17_1920x737.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	上图为 咱们的插件列表，右侧按钮 有 安装 与 卸载，但是每次只会出现一个，未安装状态下出现的是安装按钮，安装状态下出现的是卸载按钮。\r\n&lt;/p&gt;', 0, 0, '', 1510393207, 1510393207, 1);
INSERT INTO `env_article` VALUES (34, 1, '文章管理', 8, 'OneBase 文章管理可谓简单粗暴', '&lt;h1 class=&quot;line&quot;&gt;\r\n	文章管理\r\n&lt;/h1&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	文章分类列表\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/93e990d2063204f7171aaaee1e8cb319_1915x568.png&quot; alt=&quot;&quot; /&gt; \r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	文章是很常见的功能模块，也是一套系统经常会操作的功能，所以必须要简单易用。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	OneBase 考虑到文章编辑人员可能存在使用上的障碍，所以默认使用了最常见的结构，一级文章分类，此处抛弃了 无限级分类的文章架构，因为实际情况下运营人员常常要求很简单，不希望常用功能过于复杂难于理解。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	当然也不排除有些项目的需求从架构上 就必须要求 多级分类，所以此处谈下 扩展文章分类的做法，OneBase扩展多级分类建议从文章分类上 向上扩展，比如添加文章分类上 加一项顶级分类选择。\r\n&lt;/p&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	文章列表\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/e03831ec9865bfa3520b59ff68025fec_1913x688.png&quot; alt=&quot;&quot; /&gt; \r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/800dd3be11a94330050a5cb1f3575512_1903x940.png&quot; alt=&quot;&quot; /&gt; \r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	上图为文章列表与文章编辑， 可以看到列表页和编辑页有些数据是咱们OneBase前端没有看到的数据，OneBase \r\n是一套研发应用解决方案，文章上的 附件，单图上传，多图上传 等 包括其他模块没有用到的一些功能存在是为了展示研发及使用上的技巧，所以 \r\n作为OneBase的使用者，是需要具备二次研发能力的。\r\n&lt;/p&gt;', 0, 0, '', 1510393374, 1510393406, 1);
INSERT INTO `env_article` VALUES (35, 1, '接口管理', 8, '接口管理看完后再也不用和APP研发工程师撕逼啦~自己去看文档吧，哈哈', '&lt;h1 class=&quot;line&quot;&gt;\r\n	接口管理\r\n&lt;/h1&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	接口列表\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	接口分组管理这里就不在叙述，就是为了给接口归类。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/5f5267b6d4fee4a47c9f7d8e29e88ecc_1919x738.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	上图为接口列表页，左上角有两个按钮，一个是新增接口，一个是接口文档跳转按钮。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	数据列表中 第1列为 接口名称，第2列为接口分组，第3列为接口请求类型，OneBase默认统一POST类型，当然需要其他类型如GET \r\n可自行扩展，第4列为接口地址也就是 \r\n（控制器/方法），第5列是接口目前的状态，接口状态中的选项在系统设置的API栏目下可进行配置，第6列为研发者，研发者成员也在系统设置的API栏目下配置，后面两列为接口排序与操作，接口排序为同级有效。\r\n&lt;/p&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	接口新增\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/c425bef34644d08f110f9e10e3a794e1_1900x945.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	^_^。  虽然表单数据数据有点多，但是不要怕蛤，咱们来一个一个讲解。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	咱们按从左往右，从上往下进行编号讲解，比如 1 2 3 4 对应的是 接口名称，接口排序值，请求地址，请求类型。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	1：API接口名称，就是用来看滴。。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	2：接口排序值，用来进行接口显示排序，这些都很好理解啦。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	3：请求地址，接口访问地址格式（控制器/方法）。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	4：请求类型，默认为POST，需要其他类型可自己扩展。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	5：是否为分页接口，意思就是这个接口是否需要分页功能，如果需要分页功能可传递相关参数，如：list_rows 每页显示的数据量，page 查询的页码。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	6：研发者，此接口的研发人员，选项中的可选值可在系统设置的API分组下进行配置。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	7：请求数据，意思就是执行此接口是否需要带请求参数，默认为否不带请求数据，此处的请求数据控制的为接口所依赖的请求参数，大家可以打开 &lt;a href=&quot;/api.php&quot;&gt;https://onebase.org/api.php&lt;/a&gt; 看到里面这些接口 下面有个测试接口功能，此处测试接口功能的表单就是根据这里请求数据设置自动生成的，Token与分页参数是不受此处控制的。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	8：响应数据，意思就是接口执行成功后返回的数据，默认为否不带返回数据，为是 则可添加接口返回的数据，当然也会有特殊数据 如 分页数据及后面将介绍的数据签名 等。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	9：接口分组，这个就不介绍啦。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	10：接口状态，这个也飘过吧。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	11：接口响应示例，这个是用来给接口调用者看的，方便接口调用者可一眼看清数据结构，提升团队研发效率。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	12：接口简介，用来看滴。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	13：是否验证用户令牌：user_token， 用来做身份验证滴，比如 \r\n文章列表接口，所有的访问者不需要登录也可以看到，就设置为否，这样接口调用就不需要带user_token，若 为需要身份验证的接口，如 \r\n订单列表，某个会员只能查看自己的订单，就需要用到user_token啦，所以 像 订单管理，个人中心等 这些接口是需要带 \r\nuser_token的。user_token 是调用登录接口后返回的，所以若终端想调用需要身份验证的接口，则需要 先调用登录接口后将接口中返回的\r\n user_token 保存下来，在后续接口调用过程中使用。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	14：是否响应数据签名：data_sign，此处是用于做数据安全验证的，比如咱们服务器给终端返回了数据，但是 \r\n终端那边怎么知道真滴是咱们返回的呢。。此时 data_sign 就派上用场啦。 返回的数据中带上了 data_sign \r\n字段，终端根据服务器返回的数据进行与服务器端相同的算法，计算出 终端的  data_sign，然后两端的  data_sign \r\n进行比对，若一模一样，则说明 数据是一模一样滴，这样就很安全啦，别人想改也不行，嘿嘿。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	15：是否验证请求数据签名：data_sign，原理是一样滴，意思就是 终端像接口提交数据时，咱们服务器端也得知道提交的数据是否安全，所以\r\n 咱们也要根据提交上来的数据 生成 \r\ndata_sign，与提交数据中带的data_sign，进行比对，不一样的话就不执行操作，接口返回数据签名不对，一样的话就放行。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	16：这个是备用的。。担心服务端人员太腻害，研发出来的接口实在是用言语无法表达。。就可以用富文本进行图文描述。。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	好啦，输入选项介绍完了，咱们看下登录接口的编辑数据页面，看看是咋输入滴。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/b66298b92545f3cc1b2c22d886a68f4f_1900x947.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	后台接口管理功能就介绍到这里，更深一步将在接口研发中讲解。\r\n&lt;/p&gt;', 0, 0, '', 1510646369, 1510646369, 1);
INSERT INTO `env_article` VALUES (36, 1, '优化维护-SEO管理', 8, 'OneBase中的SEO信息可是支持变量滴~', '&lt;h1 class=&quot;line&quot;&gt;\r\n	SEO管理\r\n&lt;/h1&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	SEO管理列表\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/4065235f0baa9f04351aa5dfda0a7590_1920x562.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	上图为SEO管理数据列表，可以看到标题和关键词里面有变量，OneBase中的这些变量可不是固定的喔~\r\n&lt;/p&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	SEO变量\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	至于新增和编辑这里就不在叙述啦~太简单咯，咱们直接看看SEO中的这些变量是从哪里来滴。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/6f2c5cf3484b2768324f2409ca84accb_1915x786.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	咱们点开首页的SEO配置信息编辑页面，看到里面用到这些变量，{$category_name}，{$article_title}，{$article_describe}\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	这些变量是从哪里来的？ 请看下图\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/a805e5dee7706276a304787f2ee31194_1031x930.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	细心的观众能看出来，都是 assign 方法中的变量，如果 assign 不知道是干啥的。。那么请移步至ThinkPHP5的手册 看完再来蛤。。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	SEO中的变量支持 所有在控制器中 assign 给模板赋值的变量，这意味着您想添加或减少很简单。。前提是您是开发者。当然，开发者开发完成后建议把此处所支持的变量录入到 可用变量 的输入框中 方便 非开发者知道可支持的有哪些变量蛤。\r\n&lt;/p&gt;', 0, 0, '', 1512096686, 1512096686, 1);
INSERT INTO `env_article` VALUES (37, 1, '优化维护-数据库', 8, '此处可以备份和还原数据库', '&lt;h1 class=&quot;line&quot;&gt;\r\n	数据库\r\n&lt;/h1&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	数据备份\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/fca84a3b960b8d65dfe2896bab3de32d_1912x873.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	上图是数据备份页面，列表中是数据库表信息，点击左上角的按钮备份数据，可实现数据库的备份，旁边的 优化和修复是执行的MySql内置的优化与修复，如需了解请自行搜索蛤。\r\n&lt;/p&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	数据还原\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/a939e0e84d1a25952e619e7beaff76ad_1916x788.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	上图是数据还原的界面，列表中为之前备份的记录，点击右侧的还原可还原到当时备份的数据库，若系统已经上线此功能要慎重使用。\r\n&lt;/p&gt;', 0, 0, '', 1512096775, 1512096775, 1);
INSERT INTO `env_article` VALUES (38, 1, '优化维护-文件清理', 8, '自动清理系统辣鸡文件和辣鸡数据，维护系统健康', '&lt;h1 class=&quot;line&quot;&gt;\r\n	文件清理\r\n&lt;/h1&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	文件清理列表\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/2cbbad1d7df01f67406b189a057e4a2a_1918x609.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	点击文件清理后发现没有数据，说明系统很健康喔~木有辣鸡文件需要清理，下面咱们人工制造两个无用的图片试试。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/d42b3147c268615b37e5275c57cc5344_561x798.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	上图中咱们 制造了 辣鸡1 和 辣鸡2，再来看看后台。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/ded6f545da29c4ddada686a061e93568_1917x764.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	发现辣鸡了。。腻害吧。嘿嘿。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	然后咱们点击开始清理，然后就会自动干掉 系统中没有引用的文件，这里不光是干掉没有使用的辣鸡文件哦，还隐式的干掉了 数据库中记录的文件记录但是在文件中又不存在的，是双向检索蛤。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	那么问题来了， 系统怎么知道咱们哪些需要检索为辣鸡数据 哪些不需要检索呢？\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/0e48380b13dda40e59223ed21ab18d05_1918x845.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	图上就是配置检索字段的地方啦。: 冒号前面为 模型名称，后面为 需要检索的字段名称，但是 \r\n冒号前面的模型前咋还有下划线呢？下划线是用来区分key标识的，因为 如果没有下划线前面的 0 和 1 系统就没办法知道 这两个 key \r\n有啥区别，就理解成了 只有 1个key ， 就会造成系统清理的时候 有遗漏蛤，所以 需要添加清理配置列就参考此处喔。\r\n&lt;/p&gt;', 0, 0, '', 1512096869, 1512096869, 1);
INSERT INTO `env_article` VALUES (39, 1, '优化维护-行为日志', 8, '后台操作行为一目了然', '&lt;h3 class=&quot;line&quot;&gt;\r\n	行为日志列表\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/ace534fc77ad7137c1eb21c2679d287b_1917x855.png&quot; alt=&quot;&quot; /&gt; \r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	图上是系统的行为日志，此处的行为日志是指后台的操作行为记录，不涉及其他模块，后台研发过程中需要记录行为日志则使用  action_log 函数记录，清空与删除日志此处就不说啦。\r\n&lt;/p&gt;', 0, 0, '', 1512471084, 1512471100, 1);
INSERT INTO `env_article` VALUES (40, 1, '优化维护-执行记录', 8, '监控系统执行记录，让系统随时处于最佳状态', '&lt;h1 class=&quot;line&quot;&gt;\r\n	执行记录\r\n&lt;/h1&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	全局范围\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/5cbb0f2cb8e55ef6593668299a67022a_1916x732.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;hr /&gt;\r\n&lt;h3 class=&quot;line&quot;&gt;\r\n	接口范围\r\n&lt;/h3&gt;\r\n&lt;p&gt;\r\n	&lt;img src=&quot;https://box.kancloud.cn/10f2ec0dfb638c81b70016e7359c51ac_1914x725.png&quot; alt=&quot;&quot; /&gt;\r\n&lt;/p&gt;\r\n&lt;hr /&gt;\r\n&lt;p&gt;\r\n	这功能就有点腻害啦，是压轴滴蛤。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	咱们第一张图是 全局范围，意思就是 咱们整套系统的任何模块所有的操作记录。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	第二张图是 接口范围，意思就是 咱们接口模块所有的执行操作记录。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	至于数据列表上面的列就不介绍啦~相信能来到这里的小伙伴都可以看懂喔。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	看到全局范围 1200多页。。。会不会影响系统速度呢？\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	看看咱们执行记录的流程就知道咯\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	1.访问系统 -&amp;gt; 2.记录文件 -&amp;gt; 3.后台手动批量入库 -&amp;gt;  4.干掉已入库文件记录\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	清空日志是指软删除咱们全局范围中所有的数据库记录，全局范围包含了接口范围喔~\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	之前就说过咯，咱们所有的数据删除都是软删除，想要彻底干掉就去回收站介绍里面看看蛤。\r\n&lt;/p&gt;\r\n&lt;p&gt;\r\n	咱们后台功能介绍就到此为止咯，相信童鞋们已经看到OneBase的腻害之处了吧，下面咱们来看看如何研发后台功能吧。 ^_^。\r\n&lt;/p&gt;', 0, 0, '', 1512471194, 1512471194, 1);

-- ----------------------------
-- Table structure for env_article_category
-- ----------------------------
DROP TABLE IF EXISTS `env_article_category`;
CREATE TABLE `env_article_category`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '分类名称',
  `describe` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '描述',
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '数据状态',
  `icon` char(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '分类图标',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_name`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '分类表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of env_article_category
-- ----------------------------
INSERT INTO `env_article_category` VALUES (7, '基础', '基础内容', 1509620712, 1509620712, 1, 'fa-street-view');
INSERT INTO `env_article_category` VALUES (8, '后台介绍', '后台功能介绍', 1509792822, 1509792822, 1, 'fa-user');

-- ----------------------------
-- Table structure for env_auth_group
-- ----------------------------
DROP TABLE IF EXISTS `env_auth_group`;
CREATE TABLE `env_auth_group`  (
  `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户组id,自增主键',
  `module` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '用户组所属模块',
  `name` char(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '用户组名称',
  `describe` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '描述信息',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '用户组状态：为1正常，为0禁用,-1为删除',
  `rules` varchar(1000) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '用户组拥有的规则id，多个规则 , 隔开',
  `member_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '权限组表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of env_auth_group
-- ----------------------------
INSERT INTO `env_auth_group` VALUES (1, '', '客服', '客服', 1, '68,75,98,124,125,127,208', 1, 1541263387, 1541261199);

-- ----------------------------
-- Table structure for env_auth_group_access
-- ----------------------------
DROP TABLE IF EXISTS `env_auth_group_access`;
CREATE TABLE `env_auth_group_access`  (
  `member_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户id',
  `group_id` mediumint(8) UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户组id',
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户组授权表' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for env_blogroll
-- ----------------------------
DROP TABLE IF EXISTS `env_blogroll`;
CREATE TABLE `env_blogroll`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` char(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '链接名称',
  `img_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '链接图片封面',
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '链接地址',
  `describe` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '描述',
  `sort` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '数据状态',
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '友情链接表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for env_config
-- ----------------------------
DROP TABLE IF EXISTS `env_config`;
CREATE TABLE `env_config`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '配置ID',
  `name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '配置名称',
  `type` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '配置类型',
  `title` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '配置标题',
  `group` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '配置分组',
  `extra` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '配置选项',
  `describe` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '配置说明',
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态',
  `value` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '配置值',
  `sort` smallint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_name`(`name`) USING BTREE,
  INDEX `type`(`type`) USING BTREE,
  INDEX `group`(`group`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 77 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_config
-- ----------------------------
INSERT INTO `env_config` VALUES (1, 'seo_title', 1, '网站标题', 1, '', '网站标题前台显示标题，优先级低于SEO模块', 1378898976, 1512555314, 1, 'OneBase免费开源架构', 3);
INSERT INTO `env_config` VALUES (2, 'seo_description', 2, '网站描述', 1, '', '网站搜索引擎描述，优先级低于SEO模块', 1378898976, 1512555314, 1, 'OneBase|ThinkPHP5', 100);
INSERT INTO `env_config` VALUES (3, 'seo_keywords', 2, '网站关键字', 1, '', '网站搜索引擎关键字，优先级低于SEO模块', 1378898976, 1512555314, 1, 'OneBase|ThinkPHP5', 99);
INSERT INTO `env_config` VALUES (9, 'config_type_list', 3, '配置类型列表', 3, '', '主要用于数据解析和页面表单的生成', 1378898976, 1512982406, 1, '0:数字\r\n1:字符\r\n2:文本\r\n3:数组\r\n4:枚举\r\n5:图片\r\n6:文件\r\n7:富文本\r\n8:单选\r\n9:多选\r\n10:日期\r\n11:时间\r\n12:颜色', 100);
INSERT INTO `env_config` VALUES (20, 'config_group_list', 3, '配置分组', 3, '', '配置分组', 1379228036, 1512982406, 1, '1:基础\r\n2:数据\r\n3:系统\r\n4:API', 100);
INSERT INTO `env_config` VALUES (25, 'list_rows', 0, '每页数据记录数', 2, '', '数据每页显示记录数', 1379503896, 1507197630, 1, '10', 10);
INSERT INTO `env_config` VALUES (29, 'data_backup_part_size', 0, '数据库备份卷大小', 2, '', '该值用于限制压缩后的分卷最大长度。单位：B', 1381482488, 1507197630, 1, '52428800', 7);
INSERT INTO `env_config` VALUES (30, 'data_backup_compress', 4, '数据库备份文件是否启用压缩', 2, '0:不压缩\r\n1:启用压缩', '压缩备份文件需要PHP环境支持gzopen,gzwrite函数', 1381713345, 1507197630, 1, '1', 9);
INSERT INTO `env_config` VALUES (31, 'data_backup_compress_level', 4, '数据库备份文件压缩级别', 2, '1:普通\r\n4:一般\r\n9:最高', '数据库备份文件的压缩级别，该配置在开启压缩时生效', 1381713408, 1507197630, 1, '9', 10);
INSERT INTO `env_config` VALUES (33, 'allow_url', 3, '不受权限验证的url', 3, '', '', 1386644047, 1512982406, 1, '0:file/pictureupload\r\n1:addon/execute', 100);
INSERT INTO `env_config` VALUES (43, 'empty_list_describe', 1, '数据列表为空时的描述信息', 2, '', '', 1492278127, 1507197630, 1, 'aOh! 暂时还没有数据~', 0);
INSERT INTO `env_config` VALUES (44, 'trash_config', 3, '回收站配置', 3, '', 'key为模型名称，值为显示列。', 1492312698, 1512982406, 1, 'Config:name\r\nAuthGroup:name\r\nMember:nickname\r\nMenu:name\r\nArticle:name\r\nArticleCategory:name\r\nAddon:name\r\nPicture:name\r\nFile:name\r\nActionLog:describe\r\nApi:name\r\nApiGroup:name\r\nBlogroll:name\r\nExeLog:exe_url\r\nSeo:name', 0);
INSERT INTO `env_config` VALUES (49, 'static_domain', 1, '静态资源域名', 1, '', '若静态资源为本地资源则此项为空，若为外部资源则为存放静态资源的域名', 1502430387, 1512555314, 1, '', 0);
INSERT INTO `env_config` VALUES (52, 'team_developer', 3, '研发团队人员', 4, '', '', 1504236453, 1510894595, 1, '0:Bigotry\r\n1:扫地僧', 0);
INSERT INTO `env_config` VALUES (53, 'api_status_option', 3, 'API接口状态', 4, '', '', 1504242433, 1510894595, 1, '0:待研发\r\n1:研发中\r\n2:测试中\r\n3:已完成', 0);
INSERT INTO `env_config` VALUES (54, 'api_data_type_option', 3, 'API数据类型', 4, '', '', 1504328208, 1510894595, 1, '0:字符\r\n1:文本\r\n2:数组\r\n3:文件', 0);
INSERT INTO `env_config` VALUES (55, 'frontend_theme', 1, '前端主题', 1, '', '', 1504762360, 1512555314, 1, 'default', 0);
INSERT INTO `env_config` VALUES (56, 'api_domain', 1, 'API部署域名', 4, '', '', 1504779094, 1510894595, 1, 'https://demo.onebase.org', 0);
INSERT INTO `env_config` VALUES (57, 'api_key', 1, 'API加密KEY', 4, '', '泄露后API将存在安全隐患', 1505302112, 1510894595, 1, 'l2V|gfZp{8`;jzR~6Y1_', 0);
INSERT INTO `env_config` VALUES (58, 'loading_icon', 4, '页面Loading图标设置', 1, '1:图标1\r\n2:图标2\r\n3:图标3\r\n4:图标4\r\n5:图标5\r\n6:图标6\r\n7:图标7', '页面Loading图标支持7种图标切换', 1505377202, 1512983062, 1, '7', 80);
INSERT INTO `env_config` VALUES (59, 'sys_file_field', 3, '文件字段配置', 3, '', 'key为模型名，值为文件列名。', 1505799386, 1512982406, 1, '0_article:file_id', 0);
INSERT INTO `env_config` VALUES (60, 'sys_picture_field', 3, '图片字段配置', 3, '', 'key为模型名，值为图片列名。', 1506315422, 1512982406, 1, '0_article:cover_id\r\n1_article:img_ids', 0);
INSERT INTO `env_config` VALUES (61, 'jwt_key', 1, 'JWT加密KEY', 4, '', '', 1506748805, 1510894595, 1, 'l2V|DSFXXXgfZp{8`;FjzR~6Y1_', 0);
INSERT INTO `env_config` VALUES (64, 'is_write_exe_log', 4, '是否写入执行记录', 3, '0:否\r\n1:是', '', 1510544340, 1512982406, 1, '0', 101);
INSERT INTO `env_config` VALUES (65, 'admin_allow_ip', 3, '超级管理员登录IP', 3, '', '后台超级管理员登录IP限制，其他角色不受限。', 1510995580, 1512982406, 1, '0:27.22.112.250', 0);
INSERT INTO `env_config` VALUES (66, 'pjax_mode', 8, 'PJAX模式', 3, '0:否\r\n1:是', '若为PJAX模式则浏览器不会刷新，若为常规模式则为AJAX+刷新', 1512370397, 1512982406, 1, '1', 120);
INSERT INTO `env_config` VALUES (67, 'web_logo', 5, '网站Logo', 1, '', '网站Logo图片', 1532803811, 1532803839, 1, '', 0);
INSERT INTO `env_config` VALUES (68, 'web_ico', 5, '网站标题缩图', 1, '', '网站标题缩图', 1532804032, 1532804032, 1, '', 0);
INSERT INTO `env_config` VALUES (69, 'defaul_background', 5, '默认背景图', 1, '', '默认背景图', 1532804104, 1532804104, 1, '/upload/upfile/day_160322/201603222016164260.jpg', 0);
INSERT INTO `env_config` VALUES (70, 'reg_ban', 3, '注册名黑名单', 1, '', '注册名黑名单', 1532804204, 1532804204, 1, 'qq|q|系统管理员|管理员|adminadmin|管理', 0);
INSERT INTO `env_config` VALUES (71, 'msg_ban', 3, '聊天信息过滤', 1, '', '', 1532804317, 1532804317, 1, '黑平台|返佣|日返|高返佣|头寸|打包|手续费|刷单|套利|黑公司|私聊|群|加群|返佣|代理|代客操盘|违规操作', 0);
INSERT INTO `env_config` VALUES (72, 'reg_audit', 0, '注册审核', 1, '0:不审核 1:审核', '注册审核 ', 1532804418, 1532804418, 1, '0', 0);
INSERT INTO `env_config` VALUES (73, 'login_notice', 0, '要求登入的提示', 1, '0:不提示 1:提示\r\n', '要求登入的提示', 1532804806, 1532804806, 1, '1', 0);
INSERT INTO `env_config` VALUES (74, 'anaysis', 1, '统计分析代码', 1, 'js 代码', '统计分析代码', 1532805993, 1532806013, 1, '', 0);
INSERT INTO `env_config` VALUES (75, 'web_copyright', 1, '网站版权宣告', 1, '', '网站版权宣告', 1532806204, 1532806204, 1, '&amp;copy;2018 秋名山老司机版权所有。', 0);
INSERT INTO `env_config` VALUES (76, 'chat_server', 1, '聊天伺服器', 1, '', '聊天伺服器', 1532806314, 1532806314, 1, '154.85.193.133:9707', 0);

-- ----------------------------
-- Table structure for env_contend
-- ----------------------------
DROP TABLE IF EXISTS `env_contend`;
CREATE TABLE `env_contend`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `env_id` int(10) UNSIGNED NULL DEFAULT 0,
  `balance_game` decimal(15, 4) NULL DEFAULT NULL COMMENT '游戏分数',
  `balance_env` decimal(15, 4) NULL DEFAULT 0.0000 COMMENT '红包分数',
  `user_id` int(10) UNSIGNED NULL DEFAULT 0,
  `nickname` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `avatar_url` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `state` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '结果狀態 stand等待中 split分裂 mine地雷 done完成',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for env_contend_mine
-- ----------------------------
DROP TABLE IF EXISTS `env_contend_mine`;
CREATE TABLE `env_contend_mine`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `envelope_id` int(10) UNSIGNED NULL DEFAULT 0,
  `score` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '抢得分数',
  `balance` decimal(15, 4) NULL DEFAULT 0.0000 COMMENT '游戏输赢分数, 开始为负(押金)',
  `user_id` int(10) UNSIGNED NULL DEFAULT 0,
  `nickname` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `avatar_url` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `state` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '结果狀態 stand等待中 split分裂 mine地雷 done完成',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 68 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_contend_mine
-- ----------------------------
INSERT INTO `env_contend_mine` VALUES (1, 6, 0.0000, 0.0000, 1, 'clara', NULL, 'stand', 1, 1534276885, 0);
INSERT INTO `env_contend_mine` VALUES (2, 6, 1.0000, 0.0000, 1, 'clara', NULL, 'done', 1, 1534276966, 1534276966);
INSERT INTO `env_contend_mine` VALUES (3, 6, 1.0000, 0.0000, 1, 'clara', NULL, 'done', 1, 1534326893, 1534326893);
INSERT INTO `env_contend_mine` VALUES (4, 6, 1.0000, 0.0000, 1, 'clara', NULL, 'done', 1, 1534327194, 1534327194);
INSERT INTO `env_contend_mine` VALUES (5, 14, 0.0000, 0.0000, 1, 'clara', NULL, 'split', 1, 1534327203, 1534327203);
INSERT INTO `env_contend_mine` VALUES (6, 15, 0.5900, 0.0000, 1, 'clara', NULL, 'done', 1, 1534347268, 1534347268);
INSERT INTO `env_contend_mine` VALUES (7, 15, 1.5600, 0.0000, 1, 'clara', NULL, 'done', 1, 1534347283, 1534347283);
INSERT INTO `env_contend_mine` VALUES (8, 6, 1.8000, 0.0000, 1, 'clara', NULL, 'done', 1, 1534348393, 1534348393);
INSERT INTO `env_contend_mine` VALUES (9, 6, 1.7500, 0.0000, 1, 'clara', NULL, 'done', 1, 1534348420, 1534348420);
INSERT INTO `env_contend_mine` VALUES (10, 6, 0.9700, 0.0000, 1, 'clara', NULL, 'done', 1, 1534348467, 1534348467);
INSERT INTO `env_contend_mine` VALUES (11, 6, 0.8100, 0.0000, 1, 'clara', NULL, 'done', 1, 1534348474, 1534348474);
INSERT INTO `env_contend_mine` VALUES (12, 6, 0.2100, 0.0000, 1, 'clara', NULL, 'done', 1, 1534348491, 1534348491);
INSERT INTO `env_contend_mine` VALUES (13, 6, 0.9600, 0.0000, 1, 'clara', NULL, 'split', 1, 1534349001, 1534349001);
INSERT INTO `env_contend_mine` VALUES (14, 7, 1.5600, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349152, 1534349152);
INSERT INTO `env_contend_mine` VALUES (15, 7, 0.1700, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349163, 1534349163);
INSERT INTO `env_contend_mine` VALUES (16, 7, 0.6900, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349170, 1534349170);
INSERT INTO `env_contend_mine` VALUES (17, 7, 1.1500, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349225, 1534349225);
INSERT INTO `env_contend_mine` VALUES (18, 7, 0.5700, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349234, 1534349234);
INSERT INTO `env_contend_mine` VALUES (19, 7, 0.0400, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349242, 1534349242);
INSERT INTO `env_contend_mine` VALUES (20, 7, 1.0700, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349249, 1534349249);
INSERT INTO `env_contend_mine` VALUES (21, 7, 0.1000, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349282, 1534349282);
INSERT INTO `env_contend_mine` VALUES (22, 7, 0.1000, 0.0000, 1, 'clara', NULL, 'split', 1, 1534349604, 1534349604);
INSERT INTO `env_contend_mine` VALUES (23, 8, 0.2800, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349826, 1534349826);
INSERT INTO `env_contend_mine` VALUES (24, 7, 4.0500, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349833, 1534349833);
INSERT INTO `env_contend_mine` VALUES (25, 8, 0.1600, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349851, 1534349851);
INSERT INTO `env_contend_mine` VALUES (26, 8, 0.6200, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349862, 1534349862);
INSERT INTO `env_contend_mine` VALUES (27, 8, 0.3200, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349867, 1534349867);
INSERT INTO `env_contend_mine` VALUES (28, 8, 1.0500, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349872, 1534349872);
INSERT INTO `env_contend_mine` VALUES (29, 8, 1.7400, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349876, 1534349876);
INSERT INTO `env_contend_mine` VALUES (30, 8, 0.9800, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349881, 1534349881);
INSERT INTO `env_contend_mine` VALUES (31, 8, 1.6600, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349891, 1534349891);
INSERT INTO `env_contend_mine` VALUES (32, 8, 1.9700, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349895, 1534349895);
INSERT INTO `env_contend_mine` VALUES (33, 8, 0.7200, 0.0000, 1, 'clara', NULL, 'done', 1, 1534349900, 1534349900);
INSERT INTO `env_contend_mine` VALUES (34, 9, 5.4800, 0.0000, 1, 'clara', NULL, 'done', 1, 1534350645, 1534350645);
INSERT INTO `env_contend_mine` VALUES (35, 9, 17.1700, 0.0000, 1, 'clara', NULL, 'done', 1, 1534350653, 1534350653);
INSERT INTO `env_contend_mine` VALUES (36, 9, 6.8500, 0.0000, 1, 'clara', NULL, 'done', 1, 1534350663, 1534350663);
INSERT INTO `env_contend_mine` VALUES (37, 9, 4.3500, 0.0000, 1, 'clara', NULL, 'done', 1, 1534350669, 1534350669);
INSERT INTO `env_contend_mine` VALUES (38, 9, 3.1100, 0.0000, 1, 'clara', NULL, 'done', 1, 1534350676, 1534350676);
INSERT INTO `env_contend_mine` VALUES (39, 9, 4.4400, 0.0000, 1, 'clara', NULL, 'done', 1, 1534350682, 1534350682);
INSERT INTO `env_contend_mine` VALUES (40, 9, 19.6700, 0.0000, 1, 'clara', NULL, 'done', 1, 1534350690, 1534350690);
INSERT INTO `env_contend_mine` VALUES (41, 9, 2.5600, 0.0000, 1, 'clara', NULL, 'done', 1, 1534350700, 1534350700);
INSERT INTO `env_contend_mine` VALUES (42, 9, 11.9100, 0.0000, 1, 'clara', NULL, 'done', 1, 1534350734, 1534350734);
INSERT INTO `env_contend_mine` VALUES (43, 9, 19.4600, 0.0000, 1, 'clara', NULL, 'done', 1, 1534350739, 1534350739);
INSERT INTO `env_contend_mine` VALUES (44, 10, 1.2600, 0.0000, 1, 'clara', NULL, 'done', 1, 1534351026, 1534351026);
INSERT INTO `env_contend_mine` VALUES (45, 10, 0.0600, 0.0000, 1, 'clara', NULL, 'done', 1, 1534351046, 1534351046);
INSERT INTO `env_contend_mine` VALUES (46, 10, 0.1200, 0.0000, 1, 'clara', NULL, 'done', 1, 1534351061, 1534351061);
INSERT INTO `env_contend_mine` VALUES (47, 10, 1.3900, 0.0000, 1, 'clara', NULL, 'done', 1, 1534351066, 1534351066);
INSERT INTO `env_contend_mine` VALUES (48, 10, 0.5500, 0.0000, 1, 'clara', NULL, 'done', 1, 1534351092, 1534351092);
INSERT INTO `env_contend_mine` VALUES (49, 10, 2.1000, 0.0000, 1, 'clara', NULL, 'split', 1, 1534351097, 1534351097);
INSERT INTO `env_contend_mine` VALUES (50, 10, 0.2300, 0.0000, 1, 'clara', NULL, 'done', 1, 1534351122, 1534351122);
INSERT INTO `env_contend_mine` VALUES (51, 10, 0.5000, 0.0000, 1, 'clara', NULL, 'split', 1, 1534351368, 1534351368);
INSERT INTO `env_contend_mine` VALUES (52, 10, 3.2700, 0.0000, 1, 'clara', NULL, 'done', 1, 1534351375, 1534351375);
INSERT INTO `env_contend_mine` VALUES (53, 10, 0.0200, 0.0000, 1, 'clara', NULL, 'done', 1, 1534351382, 1534351382);
INSERT INTO `env_contend_mine` VALUES (54, 11, 0.5200, 0.0000, 1, 'clara', '/upload/20180731/507bf25d6cfcd000c78a8789cf6911f4.gif', 'done', 1, 1534351388, 1534351388);
INSERT INTO `env_contend_mine` VALUES (55, 11, 1.9000, 0.0000, 1, 'clara', '/upload/20180731/507bf25d6cfcd000c78a8789cf6911f4.gif', 'split', 1, 1534351395, 1534351395);
INSERT INTO `env_contend_mine` VALUES (56, 11, 1.5100, 0.0000, 1, 'clara', '/upload/20180731/507bf25d6cfcd000c78a8789cf6911f4.gif', 'done', 1, 1534351400, 1534351400);
INSERT INTO `env_contend_mine` VALUES (57, 11, 0.4100, 0.0000, 1, 'clara', '/upload/20180731/507bf25d6cfcd000c78a8789cf6911f4.gif', 'done', 1, 1534351405, 1534351405);
INSERT INTO `env_contend_mine` VALUES (58, 11, 0.9800, 0.0000, 1, 'clara', '/upload/20180731/507bf25d6cfcd000c78a8789cf6911f4.gif', 'mine', 1, 1534351410, 1534351410);
INSERT INTO `env_contend_mine` VALUES (59, 11, 1.4500, 0.0000, 1, 'clara', '/upload/20180731/507bf25d6cfcd000c78a8789cf6911f4.gif', 'done', 1, 1534410642, 1534410642);
INSERT INTO `env_contend_mine` VALUES (60, 12, 1.1800, 0.0000, 1, 'clara', '/upload/20180731/507bf25d6cfcd000c78a8789cf6911f4.gif', 'done', 1, 1534419116, 1534419116);
INSERT INTO `env_contend_mine` VALUES (61, 12, 0.8600, 0.0000, 1, 'clara', '/upload/20180731/507bf25d6cfcd000c78a8789cf6911f4.gif', 'done', 1, 1534419258, 1534419258);
INSERT INTO `env_contend_mine` VALUES (62, 12, 1.3500, 0.0000, 1, 'clara', '/upload/20180731/507bf25d6cfcd000c78a8789cf6911f4.gif', 'done', 1, 1534419348, 1534419348);
INSERT INTO `env_contend_mine` VALUES (63, 12, 0.3900, 0.0000, 1, 'clara', '/upload/20180731/507bf25d6cfcd000c78a8789cf6911f4.gif', 'done', 1, 1534419778, 1534419778);
INSERT INTO `env_contend_mine` VALUES (64, 12, 0.8900, 0.0000, 1, 'clara', '/upload/20180731/507bf25d6cfcd000c78a8789cf6911f4.gif', 'done', 1, 1534419798, 1534419798);
INSERT INTO `env_contend_mine` VALUES (65, 13, 1.7100, 0.0000, 1, 'clara', '/upload/20180731/507bf25d6cfcd000c78a8789cf6911f4.gif', 'stand', 1, 1534955222, 0);
INSERT INTO `env_contend_mine` VALUES (66, 14, 1.1900, 0.0000, 1, 'clara', '/upload/20180731/507bf25d6cfcd000c78a8789cf6911f4.gif', 'stand', 1, 1534955289, 0);
INSERT INTO `env_contend_mine` VALUES (67, 13, 0.2100, 0.0000, 1, 'clara', '/upload/20180731/507bf25d6cfcd000c78a8789cf6911f4.gif', 'stand', 1, 1534960463, 0);

-- ----------------------------
-- Table structure for env_driver
-- ----------------------------
DROP TABLE IF EXISTS `env_driver`;
CREATE TABLE `env_driver`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `service_name` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '服务标识',
  `driver_name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '驱动标识',
  `config` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '配置',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态',
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '安装时间',
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '插件表' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for env_envelope
-- ----------------------------
DROP TABLE IF EXISTS `env_envelope`;
CREATE TABLE `env_envelope`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED NULL DEFAULT 0,
  `user_sn` varchar(36) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `room_id` int(11) UNSIGNED NULL DEFAULT 0,
  `amount` int(11) UNSIGNED NULL DEFAULT 0,
  `env_uuid` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `is_voucher` tinyint(10) UNSIGNED NULL DEFAULT 0 COMMENT '是否允许使用免費券',
  `game_type` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT 'mine地雷 niu牛牛 gang二八杠 versus對戰',
  `init_score` decimal(10, 2) UNSIGNED NULL DEFAULT 0.00 COMMENT '初始分數',
  `init_size` tinyint(10) UNSIGNED NULL DEFAULT 0 COMMENT '初始紅包數量',
  `remain_score` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '剩餘分數',
  `remain_size` tinyint(10) UNSIGNED NULL DEFAULT 0 COMMENT '剩餘紅包數量',
  `mine_mark` varchar(2) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '地雷數字',
  `split_mark` varchar(2) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '裂變數字',
  `tax` float(10, 4) NULL DEFAULT 0.0010,
  `tax_base` float(10, 4) UNSIGNED NULL DEFAULT 0.0000,
  `tax_1` float(10, 4) UNSIGNED NULL DEFAULT 0.0000,
  `tax_2` float(10, 4) UNSIGNED NULL DEFAULT 0.0000,
  `tax_3` float(10, 4) UNSIGNED NULL DEFAULT 0.0000,
  `end_ts` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '完成时间',
  `msg` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '紅包訊息',
  `state` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '红包状态 stand done ',
  `status` tinyint(3) UNSIGNED NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `env_uuid`(`env_uuid`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for env_envelope_pay_order
-- ----------------------------
DROP TABLE IF EXISTS `env_envelope_pay_order`;
CREATE TABLE `env_envelope_pay_order`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `pay_order_uid` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '系统订单号',
  `order_uid` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '订单唯一号',
  `user_sn` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `amount` float(8, 4) NULL DEFAULT NULL COMMENT '订单金额',
  `pay_amount` float(8, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '实际交易金额',
  `order_status` tinyint(3) UNSIGNED NULL DEFAULT 1 COMMENT '0已取消 1下单 2完成支付',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Table structure for env_exe_log
-- ----------------------------
DROP TABLE IF EXISTS `env_exe_log`;
CREATE TABLE `env_exe_log`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键自增',
  `ip` char(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT 'IP地址',
  `exe_url` varchar(2000) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '执行URL',
  `exe_time` float(10, 6) UNSIGNED NOT NULL DEFAULT 0.000000 COMMENT '执行时间 单位 秒',
  `exe_memory` char(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '内存占用KB',
  `exe_os` char(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '操作系统',
  `source_url` varchar(2000) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '来源URL',
  `session_id` char(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT 'session_id',
  `browser` char(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '浏览器',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态',
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `login_id` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '执行者ID',
  `type` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '类型  0 ： 应用范围 ， 1：API 范围 ',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '执行记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for env_file
-- ----------------------------
DROP TABLE IF EXISTS `env_file`;
CREATE TABLE `env_file`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '文件ID',
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '原始文件名',
  `path` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '保存名称',
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '远程地址',
  `sha1` char(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '文件 sha1编码',
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '上传时间',
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '文件表' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for env_game_module
-- ----------------------------
DROP TABLE IF EXISTS `env_game_module`;
CREATE TABLE `env_game_module`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `game_type` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `is_work` tinyint(3) UNSIGNED NULL DEFAULT 0 COMMENT '群主是否可开',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of env_game_module
-- ----------------------------
INSERT INTO `env_game_module` VALUES (1, '扫雷', 'mine', 1, 1, 0, 0);
INSERT INTO `env_game_module` VALUES (2, '牛牛', 'niu', 0, 1, 0, 0);
INSERT INTO `env_game_module` VALUES (3, '二八杠', 'gang', 1, 1, 0, 0);
INSERT INTO `env_game_module` VALUES (4, '对战', 'versus', 0, 1, 0, 0);

-- ----------------------------
-- Table structure for env_game_setting
-- ----------------------------
DROP TABLE IF EXISTS `env_game_setting`;
CREATE TABLE `env_game_setting`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `room_id` int(11) UNSIGNED NULL DEFAULT 0 COMMENT '房间 id',
  `title` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '选项标题',
  `amount` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '10,100,1000' COMMENT '红包金额 三个以逗号分开',
  `game_type` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'mine地雷 niu牛牛 gang二八杠 versus對戰',
  `tax` float(10, 4) UNSIGNED NULL DEFAULT 0.0500 COMMENT '抽水',
  `tax_base` float(10, 4) UNSIGNED NULL DEFAULT 0.0150,
  `tax_1` float(10, 4) UNSIGNED NULL DEFAULT 0.0100 COMMENT '一级',
  `tax_2` float(10, 4) UNSIGNED NULL DEFAULT 0.0100 COMMENT '二级',
  `tax_3` float(10, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '三级',
  `size` tinyint(3) UNSIGNED NULL DEFAULT 0 COMMENT '紅包個數',
  `is_work` tinyint(3) UNSIGNED NULL DEFAULT 0 COMMENT '是否开放',
  `status` tinyint(4) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 121 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_game_setting
-- ----------------------------
INSERT INTO `env_game_setting` VALUES (1, 1, '扫雷', '50,100,1000', 'mine', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 10, 1, 1, 0, 1540971667);
INSERT INTO `env_game_setting` VALUES (2, 1, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0100, 0.0000, 0.0000, NULL, 4, 0, 1, 0, 1540565368);
INSERT INTO `env_game_setting` VALUES (3, 1, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0100, 0.0000, 0.0000, NULL, 4, 0, 1, 0, 1540565373);
INSERT INTO `env_game_setting` VALUES (4, 1, '对战', '10,100,1000', 'versus', 0.0500, 0.0100, 0.0000, 0.0000, NULL, 3, 0, 1, 0, 1540565371);
INSERT INTO `env_game_setting` VALUES (5, 2, '扫雷', '100,1000,10000', 'mine', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 10, 1, 1, 0, 1540971676);
INSERT INTO `env_game_setting` VALUES (6, 3, '扫雷', '100,100,100', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 15, 1, 1, 0, 1540973026);
INSERT INTO `env_game_setting` VALUES (7, 3, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0100, 0.0000, 0.0000, NULL, 0, 0, 1, 1540572572, 0);
INSERT INTO `env_game_setting` VALUES (8, 3, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0100, 0.0000, 0.0000, NULL, 0, 0, 1, 1540572572, 0);
INSERT INTO `env_game_setting` VALUES (9, 3, '对战', '10,100,1000', 'versus', 0.0500, 0.0100, 0.0000, 0.0000, NULL, 0, 0, 1, 1540572572, 0);
INSERT INTO `env_game_setting` VALUES (10, 4, '扫雷', '10,50,100', 'mine', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 10, 1, 1, 1540572921, 1540972713);
INSERT INTO `env_game_setting` VALUES (11, 4, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0100, 0.0000, 0.0000, NULL, 0, 0, 1, 1540572921, 0);
INSERT INTO `env_game_setting` VALUES (12, 4, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0100, 0.0000, 0.0000, NULL, 0, 0, 1, 1540572921, 0);
INSERT INTO `env_game_setting` VALUES (13, 4, '对战', '10,100,1000', 'versus', 0.0500, 0.0100, 0.0000, 0.0000, NULL, 0, 0, 1, 1540572921, 0);
INSERT INTO `env_game_setting` VALUES (14, 5, '扫雷', '100,100,100', 'mine', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1540574713, 1542865897);
INSERT INTO `env_game_setting` VALUES (15, 5, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0100, 0.0000, 0.0000, NULL, 0, 0, 1, 1540574713, 1540974018);
INSERT INTO `env_game_setting` VALUES (16, 5, '二八杠', '50,100,100', 'gang', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 4, 1, 1, 1540574713, 1542945668);
INSERT INTO `env_game_setting` VALUES (17, 5, '对战', '10,100,1000', 'versus', 0.0500, 0.0100, 0.0000, 0.0000, NULL, 0, 0, 1, 1540574713, 1540654728);
INSERT INTO `env_game_setting` VALUES (18, 6, '扫雷', '10,50,50', 'mine', 0.0500, 0.0100, 0.0000, 0.0000, 0.0000, 5, 1, 1, 1540658844, 1541248093);
INSERT INTO `env_game_setting` VALUES (19, 6, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0100, 0.0000, 0.0000, 0.0000, 4, 0, 1, 1540658844, 1541248855);
INSERT INTO `env_game_setting` VALUES (20, 6, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0100, 0.0000, 0.0000, NULL, 0, 0, 1, 1540658844, 0);
INSERT INTO `env_game_setting` VALUES (21, 6, '对战', '10,100,1000', 'versus', 0.0500, 0.0100, 0.0000, 0.0000, NULL, 0, 0, 1, 1540658844, 1541051990);
INSERT INTO `env_game_setting` VALUES (22, 2, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1540971568, 0);
INSERT INTO `env_game_setting` VALUES (23, 2, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1540971568, 0);
INSERT INTO `env_game_setting` VALUES (24, 2, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1540971568, 0);
INSERT INTO `env_game_setting` VALUES (33, 8, '扫雷', '10,100,1000', 'mine', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541249236, 1541249301);
INSERT INTO `env_game_setting` VALUES (25, 7, '扫雷', '100,1000,5000', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1541134604, 1541134636);
INSERT INTO `env_game_setting` VALUES (26, 7, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541134604, 0);
INSERT INTO `env_game_setting` VALUES (27, 7, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541134604, 0);
INSERT INTO `env_game_setting` VALUES (28, 7, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541134604, 0);
INSERT INTO `env_game_setting` VALUES (29, 9, '扫雷', '10,100,1000', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1541249089, 1541249269);
INSERT INTO `env_game_setting` VALUES (30, 9, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541249089, 1541249107);
INSERT INTO `env_game_setting` VALUES (31, 9, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541249089, 0);
INSERT INTO `env_game_setting` VALUES (32, 9, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541249089, 0);
INSERT INTO `env_game_setting` VALUES (34, 8, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541249236, 0);
INSERT INTO `env_game_setting` VALUES (35, 8, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541249236, 0);
INSERT INTO `env_game_setting` VALUES (36, 8, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541249236, 0);
INSERT INTO `env_game_setting` VALUES (37, 11, '扫雷', '10,50,100', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1541434509, 1542338750);
INSERT INTO `env_game_setting` VALUES (38, 11, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541434509, 0);
INSERT INTO `env_game_setting` VALUES (39, 11, '二八杠', '50,100,100', 'gang', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 4, 1, 1, 1541434509, 1542893763);
INSERT INTO `env_game_setting` VALUES (40, 11, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541434509, 0);
INSERT INTO `env_game_setting` VALUES (41, 12, '扫雷', '10,50,100', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1541494516, 1541495289);
INSERT INTO `env_game_setting` VALUES (42, 12, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541494516, 0);
INSERT INTO `env_game_setting` VALUES (43, 12, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541494516, 0);
INSERT INTO `env_game_setting` VALUES (44, 12, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541494516, 0);
INSERT INTO `env_game_setting` VALUES (45, 13, '扫雷', '10,50,100', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1541501342, 1541508261);
INSERT INTO `env_game_setting` VALUES (46, 13, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541501342, 0);
INSERT INTO `env_game_setting` VALUES (47, 13, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541501342, 0);
INSERT INTO `env_game_setting` VALUES (48, 13, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541501342, 0);
INSERT INTO `env_game_setting` VALUES (49, 14, '扫雷', '10,100,1000', 'mine', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1541505862, 1541577698);
INSERT INTO `env_game_setting` VALUES (50, 14, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541505862, 0);
INSERT INTO `env_game_setting` VALUES (51, 14, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541505862, 0);
INSERT INTO `env_game_setting` VALUES (52, 14, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541505862, 0);
INSERT INTO `env_game_setting` VALUES (53, 15, '扫雷', '10,100,1000', 'mine', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1541508592, 1544429354);
INSERT INTO `env_game_setting` VALUES (54, 15, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541508592, 1541515733);
INSERT INTO `env_game_setting` VALUES (55, 15, '二八杠', '10,50,100', 'gang', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 4, 1, 1, 1541508592, 1544429379);
INSERT INTO `env_game_setting` VALUES (56, 15, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541508592, 1541515737);
INSERT INTO `env_game_setting` VALUES (57, 16, '扫雷', '10,50,100', 'mine', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 10, 1, 1, 1541666793, 1541667101);
INSERT INTO `env_game_setting` VALUES (58, 16, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541666793, 0);
INSERT INTO `env_game_setting` VALUES (59, 16, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541666793, 0);
INSERT INTO `env_game_setting` VALUES (60, 16, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541666793, 0);
INSERT INTO `env_game_setting` VALUES (61, 17, '扫雷', '10,50,100', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1541765903, 1544668333);
INSERT INTO `env_game_setting` VALUES (62, 17, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 4, 0, 1, 1541765903, 1544668132);
INSERT INTO `env_game_setting` VALUES (63, 17, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 4, 0, 1, 1541765903, 1544668339);
INSERT INTO `env_game_setting` VALUES (64, 17, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1541765903, 0);
INSERT INTO `env_game_setting` VALUES (65, 18, '扫雷', '10,100,1000', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1542917121, 1543232311);
INSERT INTO `env_game_setting` VALUES (66, 18, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 4, 0, 1, 1542917121, 1543237779);
INSERT INTO `env_game_setting` VALUES (67, 18, '二八杠', '10,100,1000', 'gang', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 4, 1, 1, 1542917121, 1542958379);
INSERT INTO `env_game_setting` VALUES (68, 18, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1542917121, 0);
INSERT INTO `env_game_setting` VALUES (69, 20, '扫雷', '10,100,1000', 'mine', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1543388489, 1543388718);
INSERT INTO `env_game_setting` VALUES (70, 20, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1543388489, 0);
INSERT INTO `env_game_setting` VALUES (71, 20, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1543388489, 0);
INSERT INTO `env_game_setting` VALUES (72, 20, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1543388489, 0);
INSERT INTO `env_game_setting` VALUES (73, 21, '扫雷', '10,100,1000', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1543577618, 1543582912);
INSERT INTO `env_game_setting` VALUES (74, 21, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1543577618, 0);
INSERT INTO `env_game_setting` VALUES (75, 21, '二八杠', '10,100,1000', 'gang', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 4, 1, 1, 1543577618, 1543578613);
INSERT INTO `env_game_setting` VALUES (76, 21, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1543577618, 0);
INSERT INTO `env_game_setting` VALUES (77, 22, '扫雷', '10,50,100', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1544430675, 1544431182);
INSERT INTO `env_game_setting` VALUES (78, 22, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1544430675, 0);
INSERT INTO `env_game_setting` VALUES (79, 22, '二八杠', '10,100,1000', 'gang', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 4, 1, 1, 1544430675, 1544431217);
INSERT INTO `env_game_setting` VALUES (80, 22, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1544430675, 0);
INSERT INTO `env_game_setting` VALUES (81, 23, '扫雷', '10,100,1000', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1544670732, 1544683304);
INSERT INTO `env_game_setting` VALUES (82, 23, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1544670732, 0);
INSERT INTO `env_game_setting` VALUES (83, 23, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1544670732, 0);
INSERT INTO `env_game_setting` VALUES (84, 23, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1544670732, 0);
INSERT INTO `env_game_setting` VALUES (85, 24, '扫雷', '10,100,1000', 'mine', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1544683364, 1544683485);
INSERT INTO `env_game_setting` VALUES (86, 24, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1544683364, 0);
INSERT INTO `env_game_setting` VALUES (87, 24, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1544683364, 0);
INSERT INTO `env_game_setting` VALUES (88, 24, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1544683364, 0);
INSERT INTO `env_game_setting` VALUES (89, 26, '扫雷', '10,50,50', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1544758319, 1544758651);
INSERT INTO `env_game_setting` VALUES (90, 26, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1544758319, 0);
INSERT INTO `env_game_setting` VALUES (91, 26, '二八杠', '10,50,50', 'gang', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 4, 1, 1, 1544758319, 1544758659);
INSERT INTO `env_game_setting` VALUES (92, 26, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1544758319, 0);
INSERT INTO `env_game_setting` VALUES (93, 25, '扫雷', '10,10,10', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1544758414, 1544758563);
INSERT INTO `env_game_setting` VALUES (94, 25, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1544758414, 0);
INSERT INTO `env_game_setting` VALUES (95, 25, '二八杠', '10,10,10', 'gang', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 4, 1, 1, 1544758414, 1544758577);
INSERT INTO `env_game_setting` VALUES (96, 25, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1544758414, 0);
INSERT INTO `env_game_setting` VALUES (97, 27, '扫雷', '100,100,100', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1544862014, 1544862109);
INSERT INTO `env_game_setting` VALUES (98, 27, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1544862014, 0);
INSERT INTO `env_game_setting` VALUES (99, 27, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1544862014, 0);
INSERT INTO `env_game_setting` VALUES (100, 27, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1544862014, 0);
INSERT INTO `env_game_setting` VALUES (101, 28, '扫雷', '10,50,100', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1545103441, 1545585489);
INSERT INTO `env_game_setting` VALUES (102, 28, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1545103441, 0);
INSERT INTO `env_game_setting` VALUES (103, 28, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1545103441, 0);
INSERT INTO `env_game_setting` VALUES (104, 28, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1545103441, 0);
INSERT INTO `env_game_setting` VALUES (105, 29, '扫雷', '10,10,10', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1546148135, 1546148632);
INSERT INTO `env_game_setting` VALUES (106, 29, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1546148135, 0);
INSERT INTO `env_game_setting` VALUES (107, 29, '二八杠', '10,10,10', 'gang', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 4, 1, 1, 1546148135, 1546148642);
INSERT INTO `env_game_setting` VALUES (108, 29, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1546148135, 0);
INSERT INTO `env_game_setting` VALUES (109, 31, '扫雷', '100,100,100', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1546148431, 1546148485);
INSERT INTO `env_game_setting` VALUES (110, 31, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1546148431, 0);
INSERT INTO `env_game_setting` VALUES (111, 31, '二八杠', '100,100,100', 'gang', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 4, 1, 1, 1546148431, 1546148502);
INSERT INTO `env_game_setting` VALUES (112, 31, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1546148431, 0);
INSERT INTO `env_game_setting` VALUES (113, 30, '扫雷', '50,50,50', 'mine', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 7, 1, 1, 1546148521, 1546148560);
INSERT INTO `env_game_setting` VALUES (114, 30, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1546148521, 0);
INSERT INTO `env_game_setting` VALUES (115, 30, '二八杠', '50,50,50', 'gang', 0.0600, 0.0200, 0.0100, 0.0100, 0.0000, 4, 1, 1, 1546148521, 1546148600);
INSERT INTO `env_game_setting` VALUES (116, 30, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1546148521, 0);
INSERT INTO `env_game_setting` VALUES (117, 32, '扫雷', '10,100,1000', 'mine', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1725369172, 0);
INSERT INTO `env_game_setting` VALUES (118, 32, '牛牛', '10,100,1000', 'niu', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1725369172, 0);
INSERT INTO `env_game_setting` VALUES (119, 32, '二八杠', '10,100,1000', 'gang', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1725369172, 0);
INSERT INTO `env_game_setting` VALUES (120, 32, '对战', '10,100,1000', 'versus', 0.0500, 0.0150, 0.0100, 0.0100, 0.0000, 0, 0, 1, 1725369172, 0);

-- ----------------------------
-- Table structure for env_hook
-- ----------------------------
DROP TABLE IF EXISTS `env_hook`;
CREATE TABLE `env_hook`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '钩子名称',
  `describe` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '描述',
  `addon_list` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '钩子挂载的插件 \'，\'分割',
  `status` tinyint(1) UNSIGNED NOT NULL DEFAULT 1,
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 39 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '钩子表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of env_hook
-- ----------------------------
INSERT INTO `env_hook` VALUES (36, 'File', '文件上传钩子', 'File', 1, 0, 0);
INSERT INTO `env_hook` VALUES (37, 'Icon', '图标选择钩子', 'Icon', 1, 0, 0);
INSERT INTO `env_hook` VALUES (38, 'ArticleEditor', '富文本编辑器', 'Editor', 1, 0, 0);

-- ----------------------------
-- Table structure for env_member
-- ----------------------------
DROP TABLE IF EXISTS `env_member`;
CREATE TABLE `env_member`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `nickname` char(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '昵称',
  `username` char(16) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '用户名',
  `password` char(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '密码',
  `email` char(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '用户邮箱',
  `mobile` char(15) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '用户手机',
  `update_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '注册时间',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '用户状态',
  `leader_id` int(10) UNSIGNED NOT NULL DEFAULT 1 COMMENT '上级会员ID',
  `is_share_member` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否共享会员',
  `is_inside` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否为后台使用者',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '会员表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of env_member
-- ----------------------------
INSERT INTO `env_member` VALUES (1, 'clara', 'clara', '30ead4fa2622c00d42c861e3dcf51a0a', 'baricebard@hotmail.com', '18555550710', 1544675214, 1529588072, 1, 0, 0, 1);

-- ----------------------------
-- Table structure for env_menu
-- ----------------------------
DROP TABLE IF EXISTS `env_menu`;
CREATE TABLE `env_menu`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '文档ID',
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '菜单名称',
  `pid` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '上级分类ID',
  `sort` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序（同级有效）',
  `module` char(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '模块',
  `url` char(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '链接地址',
  `is_hide` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否隐藏',
  `icon` char(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '图标',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态',
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 209 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '菜单表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of env_menu
-- ----------------------------
INSERT INTO `env_menu` VALUES (1, '系统首页', 0, 1, 'admin', 'index/index', 0, 'fa-home', 1, 1520506753, 0);
INSERT INTO `env_menu` VALUES (16, '会员管理', 0, 3, 'admin', 'member/index', 0, 'fa-users', 1, 1520506753, 0);
INSERT INTO `env_menu` VALUES (17, '会员列表', 16, 1, 'admin', 'member/memberlist', 0, 'fa-list', 1, 1495272875, 0);
INSERT INTO `env_menu` VALUES (18, '会员添加', 16, 2, 'admin', 'member/memberadd', 0, 'fa-user-plus', 1, 1520505510, 0);
INSERT INTO `env_menu` VALUES (27, '权限管理', 16, 3, 'admin', 'auth/grouplist', 0, 'fa-key', 1, 1520505512, 0);
INSERT INTO `env_menu` VALUES (32, '权限组编辑', 27, 0, 'admin', 'auth/groupedit', 1, '', 1, 1492002620, 0);
INSERT INTO `env_menu` VALUES (34, '授权', 27, 0, 'admin', 'auth_manager/group', 1, '', 1, 0, 0);
INSERT INTO `env_menu` VALUES (35, '菜单授权', 27, 0, 'admin', 'auth/menuauth', 1, '', 1, 1492095653, 0);
INSERT INTO `env_menu` VALUES (36, '会员授权', 27, 0, 'admin', 'auth_manager/memberaccess', 1, '', 1, 0, 0);
INSERT INTO `env_menu` VALUES (68, '系统管理', 0, 2, 'admin', 'config/group', 0, 'fa-wrench', 1, 1520506753, 0);
INSERT INTO `env_menu` VALUES (69, '系统设置', 68, 3, 'admin', 'config/setting', 0, 'fa-cogs', 1, 1520505460, 0);
INSERT INTO `env_menu` VALUES (70, '配置管理', 68, 2, 'admin', 'config/index', 0, 'fa-cog', 1, 1520505457, 0);
INSERT INTO `env_menu` VALUES (71, '配置编辑', 70, 0, 'admin', 'config/configedit', 1, '', 1, 1491674180, 0);
INSERT INTO `env_menu` VALUES (72, '配置删除', 70, 0, 'admin', 'config/configDel', 1, '', 1, 1491674201, 0);
INSERT INTO `env_menu` VALUES (73, '配置添加', 70, 0, 'admin', 'config/configadd', 0, 'fa-plus', 1, 1491666947, 0);
INSERT INTO `env_menu` VALUES (75, '菜单管理', 68, 1, 'admin', 'menu/index', 0, 'fa-th-large', 1, 1520505453, 0);
INSERT INTO `env_menu` VALUES (98, '菜单编辑', 75, 0, 'admin', 'menu/menuedit', 1, '', 1, 1512459021, 0);
INSERT INTO `env_menu` VALUES (108, '修改密码', 17, 0, 'admin', 'user/update_password', 1, '', 1, 0, 0);
INSERT INTO `env_menu` VALUES (109, '修改昵称', 17, 0, 'admin', 'user/update_nickname', 1, '', 1, 1491578211, 0);
INSERT INTO `env_menu` VALUES (124, '菜单列表', 75, 0, 'admin', 'menu/menulist', 0, 'fa-list', 1, 1491318271, 0);
INSERT INTO `env_menu` VALUES (125, '菜单添加', 75, 0, 'admin', 'menu/menuadd', 0, 'fa-plus', 1, 1491318307, 0);
INSERT INTO `env_menu` VALUES (126, '配置列表', 70, 0, 'admin', 'config/configlist', 0, 'fa-list', 1, 1491666890, 1491666890);
INSERT INTO `env_menu` VALUES (127, '菜单状态', 75, 0, 'admin', 'menu/setstatus', 1, '', 1, 1520506673, 1491674128);
INSERT INTO `env_menu` VALUES (128, '权限组添加', 27, 0, 'admin', 'auth/groupadd', 1, '', 1, 1492002635, 1492002635);
INSERT INTO `env_menu` VALUES (134, '授权', 17, 0, 'admin', 'member/memberauth', 1, '', 1, 1492238568, 1492101426);
INSERT INTO `env_menu` VALUES (135, '回收站', 68, 4, 'admin', 'trash/trashlist', 0, ' fa-recycle', 1, 1520505468, 1492311462);
INSERT INTO `env_menu` VALUES (136, '回收站数据', 135, 0, 'admin', 'trash/trashdatalist', 1, 'fa-database', 1, 1492319477, 1492319392);
INSERT INTO `env_menu` VALUES (140, '服务管理', 68, 5, 'admin', 'service/servicelist', 0, 'fa-server', 1, 1520505473, 1492352972);
INSERT INTO `env_menu` VALUES (141, '插件管理', 68, 6, 'admin', 'addon/index', 0, 'fa-puzzle-piece', 1, 1520505475, 1492427605);
INSERT INTO `env_menu` VALUES (142, '钩子列表', 141, 0, 'admin', 'addon/hooklist', 0, 'fa-anchor', 1, 1492427665, 1492427665);
INSERT INTO `env_menu` VALUES (143, '插件列表', 141, 0, 'admin', 'addon/addonlist', 0, 'fa-list', 1, 1492428116, 1492427838);
INSERT INTO `env_menu` VALUES (144, '文章管理', 0, 4, 'admin', 'article/index', 0, 'fa-edit', 1, 1520506753, 1492480187);
INSERT INTO `env_menu` VALUES (145, '文章列表', 144, 0, 'admin', 'article/articlelist', 0, 'fa-list', 1, 1492480245, 1492480245);
INSERT INTO `env_menu` VALUES (146, '文章分类', 144, 0, 'admin', 'article/articlecategorylist', 0, 'fa-list', 1, 1492480359, 1492480342);
INSERT INTO `env_menu` VALUES (147, '文章分类编辑', 146, 0, 'admin', 'article/articlecategoryedit', 1, '', 1, 1492485294, 1492485294);
INSERT INTO `env_menu` VALUES (148, '分类添加', 144, 0, 'admin', 'article/articlecategoryadd', 0, 'fa-plus', 1, 1492486590, 1492486576);
INSERT INTO `env_menu` VALUES (149, '文章添加', 144, 0, 'admin', 'article/articleadd', 0, 'fa-plus', 1, 1492518453, 1492518453);
INSERT INTO `env_menu` VALUES (150, '文章编辑', 145, 0, 'admin', 'article/articleedit', 1, '', 1, 1492879589, 1492879589);
INSERT INTO `env_menu` VALUES (151, '插件安装', 143, 0, 'admin', 'addon/addoninstall', 1, '', 1, 1492879763, 1492879763);
INSERT INTO `env_menu` VALUES (152, '插件卸载', 143, 0, 'admin', 'addon/addonuninstall', 1, '', 1, 1492879789, 1492879789);
INSERT INTO `env_menu` VALUES (153, '文章删除', 145, 0, 'admin', 'article/articledel', 1, '', 1, 1492879960, 1492879960);
INSERT INTO `env_menu` VALUES (154, '文章分类删除', 146, 0, 'admin', 'article/articlecategorydel', 1, '', 1, 1492879995, 1492879995);
INSERT INTO `env_menu` VALUES (156, '驱动安装', 140, 0, 'admin', 'service/driverinstall', 1, '', 1, 1502267009, 1502267009);
INSERT INTO `env_menu` VALUES (157, '接口管理', 0, 5, 'admin', 'api/index', 0, 'fa fa-book', 1, 1520506753, 1504000434);
INSERT INTO `env_menu` VALUES (158, '分组管理', 157, 0, 'admin', 'api/apigrouplist', 0, 'fa fa-fw fa-th-list', 1, 1504000977, 1504000723);
INSERT INTO `env_menu` VALUES (159, '分组添加', 157, 0, 'admin', 'api/apigroupadd', 0, 'fa fa-fw fa-plus', 1, 1504004646, 1504004646);
INSERT INTO `env_menu` VALUES (160, '分组编辑', 157, 0, 'admin', 'api/apigroupedit', 1, '', 1, 1504004710, 1504004710);
INSERT INTO `env_menu` VALUES (161, '分组删除', 157, 0, 'admin', 'api/apigroupdel', 1, '', 1, 1504004732, 1504004732);
INSERT INTO `env_menu` VALUES (162, '接口列表', 157, 0, 'admin', 'api/apilist', 0, 'fa fa-fw fa-th-list', 1, 1504172326, 1504172326);
INSERT INTO `env_menu` VALUES (163, '接口添加', 157, 0, 'admin', 'api/apiadd', 0, 'fa fa-fw fa-plus', 1, 1504172352, 1504172352);
INSERT INTO `env_menu` VALUES (164, '接口编辑', 157, 0, 'admin', 'api/apiedit', 1, '', 1, 1504172414, 1504172414);
INSERT INTO `env_menu` VALUES (165, '接口删除', 157, 0, 'admin', 'api/apidel', 1, '', 1, 1504172435, 1504172435);
INSERT INTO `env_menu` VALUES (166, '优化维护', 0, 6, 'admin', 'maintain/index', 0, 'fa-legal', 1, 1520506753, 1505387256);
INSERT INTO `env_menu` VALUES (167, 'SEO管理', 166, 0, 'admin', 'seo/seolist', 0, 'fa-list', 1, 1506309608, 1505387303);
INSERT INTO `env_menu` VALUES (168, '数据库', 166, 0, 'admin', 'maintain/database', 0, 'fa-database', 1, 1505539670, 1505539394);
INSERT INTO `env_menu` VALUES (169, '数据备份', 168, 0, 'admin', 'database/databackup', 0, 'fa-download', 1, 1506309900, 1505539428);
INSERT INTO `env_menu` VALUES (170, '数据还原', 168, 0, 'admin', 'database/datarestore', 0, 'fa-exchange', 1, 1506309911, 1505539492);
INSERT INTO `env_menu` VALUES (171, '文件清理', 166, 0, 'admin', 'fileclean/cleanlist', 0, 'fa-file', 1, 1506310152, 1505788517);
INSERT INTO `env_menu` VALUES (174, '行为日志', 166, 0, 'admin', 'log/loglist', 0, 'fa-street-view', 1, 1507201516, 1507200836);
INSERT INTO `env_menu` VALUES (176, '执行记录', 166, 0, 'admin', 'exelog/index', 0, 'fa-list-alt', 1, 1509433351, 1509433351);
INSERT INTO `env_menu` VALUES (177, '全局范围', 176, 0, 'admin', 'exelog/applist', 0, 'fa-tags', 1, 1509433570, 1509433570);
INSERT INTO `env_menu` VALUES (178, '接口范围', 176, 0, 'admin', 'exelog/apilist', 0, 'fa-tag', 1, 1509433591, 1509433591);
INSERT INTO `env_menu` VALUES (198, '统计分析', 0, 7, 'admin', 'statistic/index', 0, 'fa-connectdevelop', 1, 1520506758, 1512638014);
INSERT INTO `env_menu` VALUES (199, '权限等级', 198, 0, 'admin', 'statistic/membertree', 0, 'fa-users', 1, 1512638868, 1512638868);
INSERT INTO `env_menu` VALUES (200, '浏览器统计', 198, 0, 'admin', 'statistic/performerfacility', 0, 'fa-edge', 1, 1512727672, 1512727672);
INSERT INTO `env_menu` VALUES (201, '执行速度', 198, 0, 'admin', 'statistic/exespeed', 0, 'fa-fighter-jet', 1, 1512787226, 1512787226);
INSERT INTO `env_menu` VALUES (202, '会员增长', 198, 0, 'admin', 'statistic/membergrowth', 0, 'fa-line-chart', 1, 1512801997, 1512801997);
INSERT INTO `env_menu` VALUES (203, '友情链接', 68, 7, 'admin', 'blogroll/index', 0, 'fa-link', 1, 1520505723, 1520505717);
INSERT INTO `env_menu` VALUES (204, '链接列表', 203, 0, 'admin', 'blogroll/blogrolllist', 0, 'fa-th', 1, 1520505777, 1520505777);
INSERT INTO `env_menu` VALUES (205, '链接添加', 203, 0, 'admin', 'blogroll/blogrolladd', 0, 'fa-plus', 1, 1520505826, 1520505826);
INSERT INTO `env_menu` VALUES (206, '链接编辑', 203, 0, 'admin', 'blogroll/blogrolledit', 1, 'fa-edit', 1, 1520505863, 1520505863);
INSERT INTO `env_menu` VALUES (207, '链接删除', 203, 0, 'admin', 'blogroll/blogrolldel', 1, 'fa-minus', 1, 1520505889, 1520505889);
INSERT INTO `env_menu` VALUES (208, '菜单排序', 75, 0, 'admin', 'menu/setsort', 1, '', 1, 1520506696, 1520506696);

-- ----------------------------
-- Table structure for env_order
-- ----------------------------
DROP TABLE IF EXISTS `env_order`;
CREATE TABLE `env_order`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED NULL DEFAULT 0,
  `user_sn` varchar(24) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '用戶序號',
  `env_id` int(10) UNSIGNED NULL DEFAULT 0,
  `order_type` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '注單類型 envelope發 contend搶',
  `target_id` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '目標id',
  `game_type` varchar(8) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '游戏类型 mine地雷 niu牛牛 gang二八杠 versus对战',
  `order_ts` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '訂單時間',
  `amount` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '投注金額',
  `balance_game` decimal(15, 4) NULL DEFAULT 0.0000 COMMENT '遊戲輸贏',
  `balance_env` decimal(8, 4) NULL DEFAULT 0.0000 COMMENT '紅包輸贏',
  `state` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '狀態 stand準備 done已搶完',
  `report_ts` int(10) NULL DEFAULT NULL COMMENT '賬務時間',
  `note` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '注释',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for env_pay_agent_setting
-- ----------------------------
DROP TABLE IF EXISTS `env_pay_agent_setting`;
CREATE TABLE `env_pay_agent_setting`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `agent_id` bigint(20) UNSIGNED NULL DEFAULT 0,
  `channel_code` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `merchant_id` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `pwd` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `key` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `salt` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `fee` float(8, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '手续费',
  `fee_base` float(8, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '基本手续费',
  `fee_max` float(8, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '最高手续费',
  `is_work` tinyint(3) UNSIGNED NULL DEFAULT 1,
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 30 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_pay_agent_setting
-- ----------------------------
INSERT INTO `env_pay_agent_setting` VALUES (1, 4, 'zypay', 'aaa', '', 'bbb', '', 0.0210, 0.0000, 0.0000, 1, 1, 1543766794, 1544288486);
INSERT INTO `env_pay_agent_setting` VALUES (2, 26, 'zypay', '1786808', '', 'd1df6dcae17b59c6d2f1572691eb9695', '', 0.0250, 0.0000, 0.0000, 1, 1, 1543768744, 1544170073);
INSERT INTO `env_pay_agent_setting` VALUES (3, 27, 'zypay', '1786104', '', '1f381f074ea1f608fb7fc95c06c00c90', '', 0.0250, 0.0000, 0.0000, 1, 1, 1543936321, 1544527082);
INSERT INTO `env_pay_agent_setting` VALUES (4, 16, 'zypay', '', '', '', '', 0.0250, 0.0000, 0.0000, 1, 1, 1543986498, 0);
INSERT INTO `env_pay_agent_setting` VALUES (5, 28, 'zypay', '17874015', '', 'af90709eefcdf10ad650b2547387f5f0', '', 0.0250, 0.0000, 0.0000, 1, 1, 1544258150, 1544386778);
INSERT INTO `env_pay_agent_setting` VALUES (6, 30, 'zypay', '17873014', '', 'ef36f90843ac06481e02031f335c312f', '', 0.0210, 0.0000, 0.0000, 1, 1, 1544268540, 1544332842);
INSERT INTO `env_pay_agent_setting` VALUES (7, 9, 'zypay', '', '', '', '', 0.0250, 0.0000, 0.0000, 1, 1, 1544288459, 0);
INSERT INTO `env_pay_agent_setting` VALUES (8, 29, 'zypay', '17874015', '', 'af90709eefcdf10ad650b2547387f5f0', '', 0.0250, 0.0000, 0.0000, 1, 1, 1544376070, 1544386630);
INSERT INTO `env_pay_agent_setting` VALUES (9, 31, 'zypay', '', '', '', '', 0.0250, 0.0000, 0.0000, 1, 1, 1544436351, 0);
INSERT INTO `env_pay_agent_setting` VALUES (10, 12, 'zypay', '', '', '', '', 0.0250, 0.0000, 0.0000, 1, 1, 1544445772, 0);
INSERT INTO `env_pay_agent_setting` VALUES (11, 32, 'zypay', '17879016', '', '7c7a80df49e5e6586efd18eb687c6f45', '', 0.0300, 0.0000, 0.0000, 1, 1, 1544752364, 1544863550);
INSERT INTO `env_pay_agent_setting` VALUES (12, 33, 'zypay', '', '', '', '', 0.0250, 0.0000, 0.0000, 1, 1, 1545576377, 0);
INSERT INTO `env_pay_agent_setting` VALUES (13, 4, 'alterpay', '15461894', '', '7346267cf4394b5f7e916e832bc55a8e', '', 0.0040, 0.0000, 0.0000, 1, 1, 1546187376, 1546187382);
INSERT INTO `env_pay_agent_setting` VALUES (14, 30, 'alterpay', '15463930', '', '', '', 0.0040, 0.0000, 0.0000, 1, 1, 1546384703, 0);
INSERT INTO `env_pay_agent_setting` VALUES (15, 34, 'zypay', '15471934', '', '', '', 0.0250, 0.0000, 0.0000, 1, 1, 1547124628, 0);
INSERT INTO `env_pay_agent_setting` VALUES (16, 34, 'alterpay', '15471934', '', '', '', 0.0040, 0.0000, 0.0000, 1, 1, 1547124647, 0);
INSERT INTO `env_pay_agent_setting` VALUES (17, 25, 'alterpay', '15471925', '', '', '', 0.0040, 0.0000, 0.0000, 1, 1, 1547126742, 0);
INSERT INTO `env_pay_agent_setting` VALUES (18, 25, 'zypay', '15471925', '', '', '', 0.0250, 0.0000, 0.0000, 1, 1, 1547126746, 0);
INSERT INTO `env_pay_agent_setting` VALUES (19, 27, 'alterpay', '15471927', '', '', '', 0.0040, 0.0000, 0.0000, 1, 1, 1547131312, 0);
INSERT INTO `env_pay_agent_setting` VALUES (20, 32, 'alterpay', '15479932', '', '', '', 0.0040, 0.0000, 0.0000, 1, 1, 1547950156, 0);
INSERT INTO `env_pay_agent_setting` VALUES (21, 33, 'alterpay', '15529933', '', '', '', 0.0040, 0.0000, 0.0000, 1, 1, 1552966981, 0);
INSERT INTO `env_pay_agent_setting` VALUES (22, 31, 'alterpay', '15529931', '', '', '', 0.0040, 0.0000, 0.0000, 1, 1, 1552966989, 0);
INSERT INTO `env_pay_agent_setting` VALUES (23, 28, 'alterpay', '15529928', '', '', '', 0.0040, 0.0000, 0.0000, 1, 1, 1552966994, 0);
INSERT INTO `env_pay_agent_setting` VALUES (24, 26, 'alterpay', '15529926', '', '', '', 0.0040, 0.0000, 0.0000, 1, 1, 1552966996, 0);
INSERT INTO `env_pay_agent_setting` VALUES (25, 9, 'alterpay', '15530699', '', '', '', 0.0040, 0.0000, 0.0000, 1, 1, 1553066613, 0);
INSERT INTO `env_pay_agent_setting` VALUES (26, 10, 'alterpay', '15530910', '', '', '', 0.0040, 0.0000, 0.0000, 1, 1, 1553066619, 0);
INSERT INTO `env_pay_agent_setting` VALUES (27, 11, 'alterpay', '15530911', '', '', '', 0.0040, 0.0000, 0.0000, 1, 1, 1553066623, 0);
INSERT INTO `env_pay_agent_setting` VALUES (28, 1, 'zypay', '', '', '', '', 0.0250, 0.0000, 0.0000, 1, 1, 1725348933, 0);
INSERT INTO `env_pay_agent_setting` VALUES (29, 1, 'alterpay', '17253491', '', '', '', 0.0040, 0.0000, 0.0000, 1, 1, 1725348933, 0);

-- ----------------------------
-- Table structure for env_pay_channel
-- ----------------------------
DROP TABLE IF EXISTS `env_pay_channel`;
CREATE TABLE `env_pay_channel`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '代号',
  `fee_cost` float(12, 4) UNSIGNED NULL DEFAULT 0.0300 COMMENT '手续费成本',
  `fee_default` float(12, 4) UNSIGNED NULL DEFAULT NULL COMMENT '给代理商的手续费默认值',
  `amount_max` float(12, 4) UNSIGNED NULL DEFAULT NULL COMMENT '单笔上限',
  `amount_min` float(12, 4) UNSIGNED NULL DEFAULT NULL COMMENT '单笔下限',
  `return_url` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `notify_url` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `is_work` tinyint(3) UNSIGNED NULL DEFAULT 0 COMMENT '通道总开关',
  `order_table` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '订单栏位',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_pay_channel
-- ----------------------------
INSERT INTO `env_pay_channel` VALUES (1, 'zypay', 0.0160, 0.0250, 5000.0000, 0.0100, 'http://env.shang.asia/pay/ret', 'http://env.shang.asia/pay/notify/zypay', 1, NULL, 1, 0, 0);
INSERT INTO `env_pay_channel` VALUES (2, 'alterpay', 3.0000, 0.0040, 10000.0000, 3.0000, 'http://env.shang.asia/pay/ret', 'http://env.shang.asia/pay/notify/alterpay', 1, NULL, 1, 0, 0);

-- ----------------------------
-- Table structure for env_pay_notify_err
-- ----------------------------
DROP TABLE IF EXISTS `env_pay_notify_err`;
CREATE TABLE `env_pay_notify_err`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `channel_code` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '通道代号',
  `from_ip` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '来源 ip',
  `param` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '异步通知参数',
  `reason` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '记录原因',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for env_pay_order
-- ----------------------------
DROP TABLE IF EXISTS `env_pay_order`;
CREATE TABLE `env_pay_order`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_uid` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '订单对外 id',
  `agent_sn` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '代理商序号',
  `amount` decimal(12, 4) NULL DEFAULT NULL COMMENT '订单金额',
  `fee` decimal(12, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '手续费',
  `pay_type` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '支付类型 alipay wxpay',
  `order_type` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT 'deposit' COMMENT 'deposit withdraw',
  `order_status` tinyint(11) UNSIGNED NULL DEFAULT 1 COMMENT '0关闭 1下单 2支付未完成回调 3 支付+回调',
  `notify_url` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `return_url` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `client_ip` varchar(15) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '客户端IP',
  `merchant_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商户ID',
  `mer_order_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商户订单号',
  `mer_notify` tinyint(11) UNSIGNED NULL DEFAULT 0 COMMENT '通知次数',
  `mer_notify_time` int(11) UNSIGNED NULL DEFAULT 0 COMMENT '通知时间',
  `pay_amount` decimal(12, 4) NULL DEFAULT NULL COMMENT '实际支付金额',
  `bank_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `bank_account` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `bank_username` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `notify_feedback` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '异步通知商户的回复信息',
  `request_data` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '商户请求参数',
  `request_feedback` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '向支付请求时的回应',
  `notify_data` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '支付平台来的异步通知数据',
  `action_detail` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '操作者讯息',
  `action_time` int(11) UNSIGNED NULL DEFAULT 0 COMMENT '操作时间',
  `channel_code` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '通道名及关联订单表名',
  `channel_order_id` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '通道订单 id',
  `target_id` bigint(20) UNSIGNED NULL DEFAULT 0 COMMENT '关联订单ID',
  `status` tinyint(3) UNSIGNED NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `status_i`(`order_status`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for env_pay_report
-- ----------------------------
DROP TABLE IF EXISTS `env_pay_report`;
CREATE TABLE `env_pay_report`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `date_ts` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '报表日期',
  `agent_id` bigint(20) UNSIGNED NULL DEFAULT 0,
  `amount_success` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '成功金额',
  `amount_fail` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '失败金额',
  `count_success` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '成功单数',
  `count_fail` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '失败单数',
  `withdraw_amount` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000,
  `withdraw_count` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000,
  `status` tinyint(4) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 44 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of env_pay_report
-- ----------------------------
INSERT INTO `env_pay_report` VALUES (1, 1543766400, 26, 0.1000, 20.0200, 10, 4, 0.0000, 0.0000, 1, 1543777087, 1543920212);
INSERT INTO `env_pay_report` VALUES (2, 1543852800, 26, 0.2300, 0.0500, 23, 5, 0.0000, 0.0000, 1, 1543884662, 1543934742);
INSERT INTO `env_pay_report` VALUES (3, 1543852800, 27, 0.0100, 0.0000, 1, 0, 0.0000, 0.0000, 1, 1543937155, 1543937180);
INSERT INTO `env_pay_report` VALUES (4, 1543939200, 26, 30.3700, 0.0000, 40, 0, 0.0000, 0.0000, 1, 1543980031, 1544018533);
INSERT INTO `env_pay_report` VALUES (5, 1543939200, 27, 0.5600, 20.1400, 56, 16, 0.0000, 0.0000, 1, 1543981723, 1544169282);
INSERT INTO `env_pay_report` VALUES (6, 1544025600, 26, 0.9100, 0.0000, 91, 0, 0.0000, 0.0000, 1, 1544089467, 1544167747);
INSERT INTO `env_pay_report` VALUES (7, 1544112000, 26, 0.8200, 0.1800, 82, 18, 0.0000, 0.0000, 1, 1544112059, 1544290517);
INSERT INTO `env_pay_report` VALUES (8, 1544198400, 28, 790.5200, 0.0000, 64, 0, 0.0000, 0.0000, 1, 1544258288, 1544289490);
INSERT INTO `env_pay_report` VALUES (9, 1544284800, 30, 10.0000, 180.0000, 1, 6, 0.0000, 0.0000, 1, 1544339204, 1544339753);
INSERT INTO `env_pay_report` VALUES (10, 1544371200, 30, 17756.0000, 55398.0000, 33, 74, 0.0000, 0.0000, 1, 1544373574, 1544448496);
INSERT INTO `env_pay_report` VALUES (11, 1544371200, 26, 0.0000, 0.0300, 0, 3, 0.0000, 0.0000, 1, 1544375201, 1544414384);
INSERT INTO `env_pay_report` VALUES (12, 1544371200, 28, 0.2700, 0.5600, 27, 56, 0.0000, 0.0000, 1, 1544375355, 1544418258);
INSERT INTO `env_pay_report` VALUES (13, 1544371200, 27, 0.0000, 0.0200, 0, 2, 0.0000, 0.0000, 1, 1544422655, 1544422692);
INSERT INTO `env_pay_report` VALUES (14, 1544457600, 27, 0.0100, 0.0000, 1, 0, 0.0000, 0.0000, 1, 1544527455, 1544527540);
INSERT INTO `env_pay_report` VALUES (15, 1544544000, 27, 0.0400, 0.0600, 4, 6, 0.0000, 0.0000, 1, 1544616027, 1544626010);
INSERT INTO `env_pay_report` VALUES (16, 1544630400, 27, 0.0900, 0.0000, 9, 0, 0.0000, 0.0000, 1, 1544676097, 1544715721);
INSERT INTO `env_pay_report` VALUES (17, 1544630400, 30, 0.0000, 600.0000, 0, 5, 0.0000, 0.0000, 1, 1544705808, 1544705989);
INSERT INTO `env_pay_report` VALUES (18, 1544716800, 26, 0.0000, 0.0200, 0, 2, 0.0000, 0.0000, 1, 1544718204, 1544718255);
INSERT INTO `env_pay_report` VALUES (19, 1544716800, 27, 0.0600, 0.2200, 6, 22, 0.0000, 0.0000, 1, 1544718326, 1544798989);
INSERT INTO `env_pay_report` VALUES (20, 1544716800, 32, 1.0000, 30.0000, 1, 3, 0.0000, 0.0000, 1, 1544786241, 1544788892);
INSERT INTO `env_pay_report` VALUES (21, 1544803200, 27, 0.0700, 0.0000, 7, 0, 0.0000, 0.0000, 1, 1544808042, 1544856651);
INSERT INTO `env_pay_report` VALUES (22, 1544803200, 30, 52163.2900, 49264.3600, 153, 148, 0.0000, 0.0000, 1, 1544854352, 1544879837);
INSERT INTO `env_pay_report` VALUES (23, 1544803200, 32, 0.0000, 20.0000, 0, 2, 0.0000, 0.0000, 1, 1544858416, 1544859175);
INSERT INTO `env_pay_report` VALUES (24, 1544889600, 32, 0.0000, 10.0000, 0, 1, 0.0000, 0.0000, 1, 1544952647, 1544952647);
INSERT INTO `env_pay_report` VALUES (25, 1544976000, 30, 86691.6900, 53611.1700, 277, 123, 0.0000, 0.0000, 1, 1545021997, 1545044700);
INSERT INTO `env_pay_report` VALUES (26, 1544976000, 27, 0.0600, 0.0600, 6, 6, 0.0000, 0.0000, 1, 1545032488, 1545038759);
INSERT INTO `env_pay_report` VALUES (27, 1545062400, 27, 0.0000, 0.0100, 0, 1, 0.0000, 0.0000, 1, 1545065969, 1545065969);
INSERT INTO `env_pay_report` VALUES (28, 1545235200, 27, 0.0700, 0.0300, 7, 3, 0.0000, 0.0000, 1, 1545308598, 1545313735);
INSERT INTO `env_pay_report` VALUES (29, 1545235200, 32, 860.0000, 20860.0000, 12, 89, 0.0000, 0.0000, 1, 1545309572, 1545313977);
INSERT INTO `env_pay_report` VALUES (30, 1545321600, 27, 20.0000, 10.0500, 2, 6, 0.0000, 0.0000, 1, 1545363701, 1545390283);
INSERT INTO `env_pay_report` VALUES (31, 1545321600, 30, 105216.3000, 66627.7300, 319, 126, 0.0000, 0.0000, 1, 1545377815, 1545380706);
INSERT INTO `env_pay_report` VALUES (32, 1545494400, 30, 100242.4500, 80831.8300, 399, 456, 0.0000, 0.0000, 1, 1545559711, 1545566658);
INSERT INTO `env_pay_report` VALUES (33, 1545753600, 30, 121007.3500, 176576.5600, 263, 509, 0.0000, 0.0000, 1, 1545809370, 1545834643);
INSERT INTO `env_pay_report` VALUES (34, 1545840000, 27, 0.0000, 0.2500, 0, 25, 0.0000, 0.0000, 1, 1545898264, 1545921144);
INSERT INTO `env_pay_report` VALUES (35, 1545926400, 27, 0.0300, 0.0000, 3, 0, 0.0000, 0.0000, 1, 1545928463, 1545928943);
INSERT INTO `env_pay_report` VALUES (36, 1545926400, 30, 316556.4500, 529305.0500, 858, 1234, 0.0000, 0.0000, 1, 1545980439, 1546059610);
INSERT INTO `env_pay_report` VALUES (37, 1546012800, 30, 24228.1000, 55353.0000, 63, 146, 0.0000, 0.0000, 1, 1546067707, 1546069798);
INSERT INTO `env_pay_report` VALUES (38, 1546012800, 27, 0.0000, 0.0200, 0, 2, 0.0000, 0.0000, 1, 1546086021, 1546088092);
INSERT INTO `env_pay_report` VALUES (39, 1546099200, 27, 0.0100, 0.0200, 1, 2, 0.0000, 0.0000, 1, 1546105798, 1546105991);
INSERT INTO `env_pay_report` VALUES (40, 1546185600, 27, 0.0200, 0.0100, 2, 1, 0.0000, 0.0000, 1, 1546191135, 1546191282);
INSERT INTO `env_pay_report` VALUES (41, 1546272000, 27, 0.0400, 0.0000, 4, 0, 0.0000, 0.0000, 1, 1546325557, 1546325897);
INSERT INTO `env_pay_report` VALUES (42, 1546272000, 30, 1500.0000, 3370.0000, 5, 7, 0.0000, 0.0000, 1, 1546342473, 1546344874);
INSERT INTO `env_pay_report` VALUES (43, 1546444800, 30, 276122.7100, 130927.3800, 628, 268, 0.0000, 0.0000, 1, 1546499682, 1546520305);

-- ----------------------------
-- Table structure for env_picture
-- ----------------------------
DROP TABLE IF EXISTS `env_picture`;
CREATE TABLE `env_picture`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键id自增',
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '图片名称',
  `path` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '路径',
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '图片链接',
  `sha1` char(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '文件 sha1编码',
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '图片表' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for env_provider
-- ----------------------------
DROP TABLE IF EXISTS `env_provider`;
CREATE TABLE `env_provider`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '游戏代号',
  `driver` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '使用眍动',
  `order_model` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '注单模型',
  `user_model` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '账号模型',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_provider
-- ----------------------------
INSERT INTO `env_provider` VALUES (1, 'cq9', 'Cq9', 'OrderCq9', 'UserCq9', 1, 0, 0);
INSERT INTO `env_provider` VALUES (2, 'tcg', 'Tcg', 'OrderTcg', 'UserTcg', 1, 0, 0);
INSERT INTO `env_provider` VALUES (3, 'ag', 'TcgAg', 'OrderTcgAg', 'UserTcgAg', 1, 0, 0);
INSERT INTO `env_provider` VALUES (4, 's3s', 'TcgS3', 'OrderTcgS3', 'UserTcgS3', 1, 0, 0);
INSERT INTO `env_provider` VALUES (5, 'vr', 'Vr', 'OrderVr', 'UserVr', 0, 0, 0);
INSERT INTO `env_provider` VALUES (6, 'ky', 'BiKy', 'OrderBiKy', 'UserBiKy', 1, 0, 0);
INSERT INTO `env_provider` VALUES (7, 'allbet', 'BiAllbet', 'OrderBiAllbet', 'UserBiAllbet', 1, 0, 0);
INSERT INTO `env_provider` VALUES (8, 'env', 'Env', 'OrderEnv', 'UserEnv', 1, 0, 0);

-- ----------------------------
-- Table structure for env_report
-- ----------------------------
DROP TABLE IF EXISTS `env_report`;
CREATE TABLE `env_report`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `date_ts` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '報表日期',
  `report_sn` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '管理序号',
  `balance_env` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '红包输赢',
  `balance_game` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '游戏输赢',
  `voucher` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '暂无-免费券',
  `balance` decimal(15, 4) NULL DEFAULT 0.0000 COMMENT '暂无-输赢',
  `intro` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '暂无-推荐',
  `buy` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '暂无-买分',
  `sell` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '暂无-卖分',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 210 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_report
-- ----------------------------
INSERT INTO `env_report` VALUES (1, 1541088000, '00010002000300040001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1541130394, 1541130394);
INSERT INTO `env_report` VALUES (2, 1541088000, '00010002000300040008', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1541130544, 1541130544);
INSERT INTO `env_report` VALUES (3, 1541088000, '00010002000300080015', 0.0000, 0.0000, 0, 0.0000, 4, 0.0000, 0.0000, 1, 1541135157, 1541143678);
INSERT INTO `env_report` VALUES (4, 1541088000, '0001000200030008', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541139545, 1541147660);
INSERT INTO `env_report` VALUES (5, 1541088000, '00010002000300040004', 0.0000, 0.0000, 0, 0.0000, 3, 0.0000, 0.0000, 1, 1541140894, 1541141054);
INSERT INTO `env_report` VALUES (6, 1541174400, '0001000200030007', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541248031, 1541248222);
INSERT INTO `env_report` VALUES (7, 1541174400, '00010002', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541258625, 1541314575);
INSERT INTO `env_report` VALUES (8, 1541174400, '00010002000300040001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1541260756, 1541260756);
INSERT INTO `env_report` VALUES (9, 1540742400, '00010002', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541314575, 1541314575);
INSERT INTO `env_report` VALUES (10, 1540828800, '00010002', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541314575, 1541314575);
INSERT INTO `env_report` VALUES (11, 1540915200, '00010002', 0.0000, 11760.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541314575, 1541314575);
INSERT INTO `env_report` VALUES (12, 1541001600, '00010002', 20797.0112, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541314575, 1541314575);
INSERT INTO `env_report` VALUES (13, 1541088000, '00010002', 6957.4602, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541314575, 1541314575);
INSERT INTO `env_report` VALUES (14, 1541260800, '00010002', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541314575, 1541314575);
INSERT INTO `env_report` VALUES (15, 1541260800, '0001', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541323418, 1541345277);
INSERT INTO `env_report` VALUES (16, 1541001600, '0001', 20797.0112, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541323429, 1541323429);
INSERT INTO `env_report` VALUES (17, 1541088000, '0001', 6957.4602, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541323429, 1541323429);
INSERT INTO `env_report` VALUES (18, 1541174400, '0001', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541323429, 1541323429);
INSERT INTO `env_report` VALUES (19, 1540742400, '0001000200030004', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541340058, 1541668362);
INSERT INTO `env_report` VALUES (20, 1540828800, '0001000200030004', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541340058, 1541668362);
INSERT INTO `env_report` VALUES (21, 1540915200, '0001000200030004', 19317.9900, 299.5981, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541340058, 1541668362);
INSERT INTO `env_report` VALUES (22, 1541001600, '0001000200030004', 23776.2400, 346.4347, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541340058, 1541668362);
INSERT INTO `env_report` VALUES (23, 1541088000, '0001000200030004', 5242.0500, 86.2959, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541340058, 1541668362);
INSERT INTO `env_report` VALUES (24, 1541174400, '0001000200030004', 1520.1250, 91.9866, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541340058, 1541668362);
INSERT INTO `env_report` VALUES (25, 1541260800, '0001000200030004', 15907.7600, 128.3342, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541340058, 1541668362);
INSERT INTO `env_report` VALUES (26, 1541260800, '00010002000300040001', 0.0000, 0.0000, 0, 0.0000, 3, 0.0000, 0.0000, 1, 1541340864, 1541340993);
INSERT INTO `env_report` VALUES (27, 1541347200, '0001000200030004', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541353304, 1541668362);
INSERT INTO `env_report` VALUES (28, 1540828800, '000100020003', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541357564, 1541357564);
INSERT INTO `env_report` VALUES (29, 1540915200, '000100020003', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541357564, 1541357564);
INSERT INTO `env_report` VALUES (30, 1541001600, '000100020003', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541357564, 1541357564);
INSERT INTO `env_report` VALUES (31, 1541088000, '000100020003', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541357564, 1541357564);
INSERT INTO `env_report` VALUES (32, 1541174400, '000100020003', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541357564, 1541357564);
INSERT INTO `env_report` VALUES (33, 1541260800, '000100020003', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541357564, 1541357564);
INSERT INTO `env_report` VALUES (34, 1541347200, '000100020003', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541357564, 1541357564);
INSERT INTO `env_report` VALUES (35, 1541347200, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 2, 0.0000, 0.0000, 1, 1541426954, 1541427069);
INSERT INTO `env_report` VALUES (36, 1541347200, '00010002000300110025', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1541432124, 1541432124);
INSERT INTO `env_report` VALUES (37, 1541433600, '00010002000300100024', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1541434266, 1541434266);
INSERT INTO `env_report` VALUES (38, 1541433600, '00010002000300110025', 0.0000, 0.0000, 0, 0.0000, 3, 0.0000, 0.0000, 1, 1541475611, 1541496087);
INSERT INTO `env_report` VALUES (39, 1541433600, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 3, 0.0000, 0.0000, 1, 1541500681, 1541508780);
INSERT INTO `env_report` VALUES (40, 1541433600, '0001000200030012002b', 0.0000, 0.0000, 0, 0.0000, 10, 0.0000, 0.0000, 1, 1541500833, 1541518368);
INSERT INTO `env_report` VALUES (41, 1541433600, '0001000200030012', 542.8530, 6.8540, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541507714, 1541617095);
INSERT INTO `env_report` VALUES (42, 1541520000, '00010002000300120027', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1541523738, 1541523738);
INSERT INTO `env_report` VALUES (43, 1541520000, '0001000200030012', 573.9150, 7.8744, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541527440, 1541617095);
INSERT INTO `env_report` VALUES (44, 1541520000, '00010002000300110025', 0.0000, 0.0000, 0, 0.0000, 3, 0.0000, 0.0000, 1, 1541530701, 1541554512);
INSERT INTO `env_report` VALUES (45, 1541520000, '00010002000300120037', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1541569178, 1541569178);
INSERT INTO `env_report` VALUES (46, 1541520000, '000100020003000a001f', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1541577927, 1541577927);
INSERT INTO `env_report` VALUES (47, 1541520000, '0001000200030012003c', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1541581192, 1541581192);
INSERT INTO `env_report` VALUES (48, 1541001600, '0001000200030012', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541617095, 1541617095);
INSERT INTO `env_report` VALUES (49, 1541088000, '0001000200030012', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541617095, 1541617095);
INSERT INTO `env_report` VALUES (50, 1541174400, '0001000200030012', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541617095, 1541617095);
INSERT INTO `env_report` VALUES (51, 1541260800, '0001000200030012', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541617095, 1541617095);
INSERT INTO `env_report` VALUES (52, 1541347200, '0001000200030012', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541617095, 1541617095);
INSERT INTO `env_report` VALUES (53, 1541606400, '0001000200030012', 10.5280, 0.0876, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541617095, 1541617095);
INSERT INTO `env_report` VALUES (54, 1541606400, '00010002000300120037', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1541617493, 1541617493);
INSERT INTO `env_report` VALUES (55, 1541606400, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 2, 0.0000, 0.0000, 1, 1541662025, 1541665472);
INSERT INTO `env_report` VALUES (56, 1541606400, '0001000200030004', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541668341, 1541668362);
INSERT INTO `env_report` VALUES (57, 1540224000, '0001000200030004', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541668362, 1541668362);
INSERT INTO `env_report` VALUES (58, 1540310400, '0001000200030004', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541668362, 1541668362);
INSERT INTO `env_report` VALUES (59, 1540396800, '0001000200030004', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541668362, 1541668362);
INSERT INTO `env_report` VALUES (60, 1540483200, '0001000200030004', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541668362, 1541668362);
INSERT INTO `env_report` VALUES (61, 1540569600, '0001000200030004', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541668362, 1541668362);
INSERT INTO `env_report` VALUES (62, 1540656000, '0001000200030004', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541668362, 1541668362);
INSERT INTO `env_report` VALUES (63, 1541433600, '0001000200030004', 3.7600, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541668362, 1541668362);
INSERT INTO `env_report` VALUES (64, 1541520000, '0001000200030004', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541668362, 1541668362);
INSERT INTO `env_report` VALUES (65, 1541606400, NULL, 175.8460, 4.7652, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1541669290, 1541689302);
INSERT INTO `env_report` VALUES (66, 1541692800, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 2, 0.0000, 0.0000, 1, 1541742957, 1541743035);
INSERT INTO `env_report` VALUES (67, 1541692800, '000100020003000c0021', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1541754952, 1541754952);
INSERT INTO `env_report` VALUES (68, 1541779200, '000100020003000f0033', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1541825512, 1541825512);
INSERT INTO `env_report` VALUES (69, 1541779200, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1541860489, 1541860489);
INSERT INTO `env_report` VALUES (70, 1541865600, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1541925607, 1541925607);
INSERT INTO `env_report` VALUES (71, 1541865600, '000100020003000f0047', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1541925965, 1541925965);
INSERT INTO `env_report` VALUES (72, 1541952000, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1542026719, 1542026719);
INSERT INTO `env_report` VALUES (73, 1542038400, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 2, 0.0000, 0.0000, 1, 1542085140, 1542085198);
INSERT INTO `env_report` VALUES (74, 1542038400, '000100020003000f004b', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1542085246, 1542085246);
INSERT INTO `env_report` VALUES (75, 1542038400, '000100020003000f004a', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1542085301, 1542085301);
INSERT INTO `env_report` VALUES (76, 1542038400, '000100020003000f', 18.0480, 4.3396, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542086488, 1542086488);
INSERT INTO `env_report` VALUES (77, 1542124800, NULL, 1869.1560, 278.5799, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542183347, 1542278258);
INSERT INTO `env_report` VALUES (78, 1542211200, NULL, 103.8000, 4.2960, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278235, 1542278258);
INSERT INTO `env_report` VALUES (79, 1542297600, NULL, 8740.0890, 2437.5240, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278258, 1542552958);
INSERT INTO `env_report` VALUES (80, 1542384000, NULL, 18415.2610, 2068.9572, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278258, 1542552958);
INSERT INTO `env_report` VALUES (81, 1542470400, NULL, 17449.3170, 3365.0376, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278258, 1542561147);
INSERT INTO `env_report` VALUES (82, 1542556800, NULL, 4042.0000, 235.7800, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278258, 1542561147);
INSERT INTO `env_report` VALUES (83, 1542643200, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278258, 1542552958);
INSERT INTO `env_report` VALUES (84, 1542729600, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278258, 1542552958);
INSERT INTO `env_report` VALUES (85, 1542816000, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278258, 1542552958);
INSERT INTO `env_report` VALUES (86, 1542902400, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278258, 1542552958);
INSERT INTO `env_report` VALUES (87, 1542988800, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278258, 1542552958);
INSERT INTO `env_report` VALUES (88, 1543075200, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278258, 1542552958);
INSERT INTO `env_report` VALUES (89, 1543161600, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (90, 1543248000, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (91, 1543334400, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (92, 1543420800, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (93, 1543507200, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (94, 1543593600, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (95, 1543680000, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (96, 1543766400, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (97, 1543852800, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (98, 1543939200, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1543948058);
INSERT INTO `env_report` VALUES (99, 1544025600, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (100, 1544112000, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (101, 1544198400, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (102, 1544284800, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (103, 1544371200, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (104, 1544457600, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (105, 1544544000, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (106, 1544630400, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (107, 1544716800, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (108, 1544803200, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542278259, 1542552958);
INSERT INTO `env_report` VALUES (109, 1542211200, '0001000200030012002e', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1542278315, 1542278315);
INSERT INTO `env_report` VALUES (110, 1542297600, '0001000200030012002e', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1542369594, 1542369594);
INSERT INTO `env_report` VALUES (111, 1542384000, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1542398883, 1542398883);
INSERT INTO `env_report` VALUES (112, 1542470400, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1542471786, 1542471786);
INSERT INTO `env_report` VALUES (113, 1542470400, '000100020003000f004b', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1542475103, 1542475103);
INSERT INTO `env_report` VALUES (114, 1542470400, '0001000200030012004f', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1542530964, 1542530964);
INSERT INTO `env_report` VALUES (115, 1544889600, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542552958, 1542552958);
INSERT INTO `env_report` VALUES (116, 1544976000, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542552958, 1542552958);
INSERT INTO `env_report` VALUES (117, 1545062400, NULL, 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542552958, 1542552958);
INSERT INTO `env_report` VALUES (118, 1542556800, '0001000200030012002b', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1542611408, 1542611408);
INSERT INTO `env_report` VALUES (119, 1542643200, '000100020003000f', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542708522, 1542708522);
INSERT INTO `env_report` VALUES (120, 1542816000, '0001000200030004', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1542865936, 1542865936);
INSERT INTO `env_report` VALUES (121, 1542816000, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1542866576, 1542866576);
INSERT INTO `env_report` VALUES (122, 1542902400, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1542950512, 1542950512);
INSERT INTO `env_report` VALUES (123, 1543161600, '00010002000300100024', 0.0000, 0.0000, 0, 0.0000, 2, 0.0000, 0.0000, 1, 1543229390, 1543229843);
INSERT INTO `env_report` VALUES (124, 1543161600, '0001000200030012004f', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1543235154, 1543235154);
INSERT INTO `env_report` VALUES (125, 1543248000, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1543308122, 1543308122);
INSERT INTO `env_report` VALUES (126, 1543248000, '00010002000300100024', 0.0000, 0.0000, 0, 0.0000, 2, 0.0000, 0.0000, 1, 1543320839, 1543329035);
INSERT INTO `env_report` VALUES (127, 1543334400, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1543386493, 1543386493);
INSERT INTO `env_report` VALUES (128, 1543334400, '0001000200030018005d', 0.0000, 0.0000, 0, 0.0000, 5, 0.0000, 0.0000, 1, 1543388113, 1543391426);
INSERT INTO `env_report` VALUES (129, 1543420800, '000100020003', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1543433661, 1543433661);
INSERT INTO `env_report` VALUES (130, 1543507200, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1543576458, 1543576458);
INSERT INTO `env_report` VALUES (131, 1543507200, '00010002000300190063', 0.0000, 0.0000, 0, 0.0000, 2, 0.0000, 0.0000, 1, 1543578098, 1543583466);
INSERT INTO `env_report` VALUES (132, 1543593600, '00010002000300190063', 0.0000, 0.0000, 0, 0.0000, 8, 0.0000, 0.0000, 1, 1543596003, 1543673661);
INSERT INTO `env_report` VALUES (133, 1543593600, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1543667990, 1543667990);
INSERT INTO `env_report` VALUES (134, 1543593600, '0001000200030019', 12.0320, 0.0808, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1543678995, 1543679039);
INSERT INTO `env_report` VALUES (135, 1543766400, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1543768542, 1543768542);
INSERT INTO `env_report` VALUES (136, 1543766400, '00010002000300100024', 0.0000, 0.0000, 0, 0.0000, 2, 0.0000, 0.0000, 1, 1543779891, 1543797537);
INSERT INTO `env_report` VALUES (137, 1543766400, '000100020003001a006f', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1543840154, 1543840154);
INSERT INTO `env_report` VALUES (138, 1543766400, '00010002000300190063', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1543850811, 1543850811);
INSERT INTO `env_report` VALUES (139, 1543852800, '00010002000300100024', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1543856293, 1543856293);
INSERT INTO `env_report` VALUES (140, 1543852800, '000100020003001a006f', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1543931922, 1543931922);
INSERT INTO `env_report` VALUES (141, 1543852800, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1543936174, 1543936174);
INSERT INTO `env_report` VALUES (142, 1543939200, '00010002000300100024', 0.0000, 0.0000, 0, 0.0000, 2, 0.0000, 0.0000, 1, 1543988295, 1543988405);
INSERT INTO `env_report` VALUES (143, 1543939200, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1544005077, 1544005077);
INSERT INTO `env_report` VALUES (144, 1544025600, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 6, 0.0000, 0.0000, 1, 1544072766, 1544107248);
INSERT INTO `env_report` VALUES (145, 1544025600, '000100020003001a0075', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1544089063, 1544089063);
INSERT INTO `env_report` VALUES (146, 1544025600, '000100020003001a007b', 0.0000, 0.0000, 0, 0.0000, 3, 0.0000, 0.0000, 1, 1544108883, 1544109125);
INSERT INTO `env_report` VALUES (147, 1544112000, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1544166375, 1544166375);
INSERT INTO `env_report` VALUES (148, 1544198400, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1544257157, 1544257157);
INSERT INTO `env_report` VALUES (149, 1544198400, '000100020003001c0085', 0.0000, 0.0000, 0, 0.0000, 4, 0.0000, 0.0000, 1, 1544257872, 1544258036);
INSERT INTO `env_report` VALUES (150, 1544198400, '00010002000300190063', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1544278873, 1544278873);
INSERT INTO `env_report` VALUES (151, 1544371200, '00010002000300170055', 0.0000, 0.0000, 0, 0.0000, 2, 0.0000, 0.0000, 1, 1544414118, 1544414497);
INSERT INTO `env_report` VALUES (152, 1544371200, '000100020003001d0086', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1544415001, 1544415001);
INSERT INTO `env_report` VALUES (153, 1544371200, '0001000200030012002e', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1544429855, 1544429855);
INSERT INTO `env_report` VALUES (154, 1544371200, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1544430054, 1544430054);
INSERT INTO `env_report` VALUES (155, 1544544000, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1544602259, 1544602259);
INSERT INTO `env_report` VALUES (156, 1544630400, '000100020003000c0021', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1544682859, 1544682859);
INSERT INTO `env_report` VALUES (157, 1544716800, '000100020003000c0090', 0.0000, 0.0000, 0, 0.0000, 3, 0.0000, 0.0000, 1, 1544754275, 1544754421);
INSERT INTO `env_report` VALUES (158, 1544716800, '000100020003000c0021', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1544755648, 1544755648);
INSERT INTO `env_report` VALUES (159, 1544716800, '000100020003000c0044', 0.0000, 0.0000, 0, 0.0000, 4, 0.0000, 0.0000, 1, 1544756060, 1544757953);
INSERT INTO `env_report` VALUES (160, 1544716800, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1544758071, 1544758071);
INSERT INTO `env_report` VALUES (161, 1544803200, '000100020003000c0093', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1544861916, 1544861916);
INSERT INTO `env_report` VALUES (162, 1544803200, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1544880368, 1544889501);
INSERT INTO `env_report` VALUES (163, 1544976000, '000100020003000c0021', 0.0000, 0.0000, 0, 0.0000, 3, 0.0000, 0.0000, 1, 1545012617, 1545014943);
INSERT INTO `env_report` VALUES (164, 1544976000, '000100020003000f000e', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1545016949, 1545016949);
INSERT INTO `env_report` VALUES (165, 1544976000, '000100020003000c', 27.0720, 0.5580, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545048628, 1545048666);
INSERT INTO `env_report` VALUES (166, 1545235200, '0001000200030020', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545311199, 1545311919);
INSERT INTO `env_report` VALUES (167, 1545321600, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545416951, 1545432513);
INSERT INTO `env_report` VALUES (168, 1545408000, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432432, 1545432513);
INSERT INTO `env_report` VALUES (169, 1545235200, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545432513);
INSERT INTO `env_report` VALUES (170, 1545494400, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545585598);
INSERT INTO `env_report` VALUES (171, 1545580800, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545585572);
INSERT INTO `env_report` VALUES (172, 1545667200, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (173, 1545753600, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (174, 1545840000, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (175, 1545926400, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (176, 1546012800, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (177, 1546099200, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (178, 1546185600, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (179, 1546272000, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (180, 1546358400, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (181, 1546444800, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (182, 1546531200, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (183, 1546617600, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (184, 1546704000, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (185, 1546790400, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (186, 1546876800, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (187, 1546963200, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (188, 1547049600, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (189, 1547136000, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (190, 1547222400, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (191, 1547308800, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (192, 1547395200, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (193, 1547481600, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (194, 1547568000, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (195, 1547654400, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (196, 1547740800, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (197, 1547827200, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (198, 1547913600, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (199, 1548000000, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (200, 1548086400, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545432513, 1545584999);
INSERT INTO `env_report` VALUES (201, 1548172800, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545584999, 1545585521);
INSERT INTO `env_report` VALUES (202, 1548259200, '000100020003001e', 0.0000, 0.0000, 0, 0.0000, 0, 0.0000, 0.0000, 1, 1545584999, 1545584999);
INSERT INTO `env_report` VALUES (203, 1545580800, '000100020003000c0091', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1545585087, 1545585087);
INSERT INTO `env_report` VALUES (204, 1545580800, '000100020003000c009f', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1545585163, 1545585163);
INSERT INTO `env_report` VALUES (205, 1545580800, '000100020003000c00a0', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1545585225, 1545585225);
INSERT INTO `env_report` VALUES (206, 1545580800, '000100020003000c00a1', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1545585637, 1545585637);
INSERT INTO `env_report` VALUES (207, 1545580800, '000100020003000c00a2', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1545585718, 1545585718);
INSERT INTO `env_report` VALUES (208, 1546012800, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1546094192, 1546094192);
INSERT INTO `env_report` VALUES (209, 1550505600, '000100020003000f0001', 0.0000, 0.0000, 0, 0.0000, 1, 0.0000, 0.0000, 1, 1550577298, 1550577298);

-- ----------------------------
-- Table structure for env_request_log
-- ----------------------------
DROP TABLE IF EXISTS `env_request_log`;
CREATE TABLE `env_request_log`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `req_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '请求ID',
  `site_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '网站ID',
  `provider_code` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '请求的游戏厂商',
  `action` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '请求的行为动作',
  `ret` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '回复明文',
  `data` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '请求密文',
  `req_url` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `req_id`(`req_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 70 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_request_log
-- ----------------------------
INSERT INTO `env_request_log` VALUES (1, '14252400ec894205824d5f147815cd0a', '14faf765dc90443ab6a961c5afddc65c', '', '', NULL, 'vYw7JR6AHI0E6A+UFH505bi7OJpk/SNam6nBx2IfNvmJw5l7BCx47IWFG0jLbHC/KnZGQ50WiZSf6M+afEX+2FSwFzYUJPrU87Sb1PScOS/1V+Nz8/qrXccALGxhKK6V', NULL, 1, 1538989148, 0);
INSERT INTO `env_request_log` VALUES (2, 'b77124acf6da4cd987b8629bf8bcda81', '14faf765dc90443ab6a961c5afddc65c', '', '', NULL, 'vYw7JR6AHI0E6A+UFH505bi7OJpk/SNam6nBx2IfNvmJw5l7BCx47IWFG0jLbHC/KnZGQ50WiZSf6M+afEX+2FSwFzYUJPrU87Sb1PScOS/1V+Nz8/qrXccALGxhKK6V', NULL, 1, 1538989197, 0);
INSERT INTO `env_request_log` VALUES (3, 'e4ae168b6e24421e9d13e00b661477c1', '14faf765dc90443ab6a961c5afddc65c', '', '', NULL, 'vYw7JR6AHI0E6A%2BUFH505bi7OJpk%2FSNam6nBx2IfNvmJw5l7BCx47IWFG0jLbHC%2FKnZGQ50WiZSf6M%2BafEX%2B2FSwFzYUJPrU87Sb1PScOS%2F1V%2BNz8%2FqrXccALGxhKK6V', NULL, 1, 1538989305, 0);
INSERT INTO `env_request_log` VALUES (4, 'f91272b547c040039f4f0f72abc5e2c8', '14faf765dc90443ab6a961c5afddc65c', '', '', NULL, 'vYw7JR6AHI0E6A%2BUFH505bi7OJpk%2FSNam6nBx2IfNvmJw5l7BCx47IWFG0jLbHC%2FKnZGQ50WiZSf6M%2BafEX%2B2FSwFzYUJPrU87Sb1PScOS%2F1V%2BNz8%2FqrXccALGxhKK6V', NULL, 1, 1538989324, 0);
INSERT INTO `env_request_log` VALUES (5, '6b98d67a58cd413780290f471989ff24', '14faf765dc90443ab6a961c5afddc65c', '', '', NULL, 'vYw7JR6AHI0E6A%2BUFH505bi7OJpk%2FSNam6nBx2IfNvmJw5l7BCx47IWFG0jLbHC%2FKnZGQ50WiZSf6M%2BafEX%2B2FSwFzYUJPrU87Sb1PScOS%2F1V%2BNz8%2FqrXccALGxhKK6V', NULL, 1, 1538989350, 0);
INSERT INTO `env_request_log` VALUES (6, 'edd42a10c1fd486087b32ac2ebc23a09', '14faf765dc90443ab6a961c5afddc65c', '', '', NULL, 'vYw7JR6AHI0E6A%2BUFH505bi7OJpk%2FSNam6nBx2IfNvmJw5l7BCx47IWFG0jLbHC%2FKnZGQ50WiZSf6M%2BafEX%2B2FSwFzYUJPrU87Sb1PScOS%2F1V%2BNz8%2FqrXccALGxhKK6V', NULL, 1, 1538989421, 0);
INSERT INTO `env_request_log` VALUES (7, 'a4f48e91fd9343ccaa36dce65c3d873d', '14faf765dc90443ab6a961c5afddc65c', '', '', NULL, 'vYw7JR6AHI0E6A%2BUFH505bi7OJpk%2FSNam6nBx2IfNvmJw5l7BCx47IWFG0jLbHC%2FKnZGQ50WiZSf6M%2BafEX%2B2FSwFzYUJPrU87Sb1PScOS%2F1V%2BNz8%2FqrXccALGxhKK6V', NULL, 1, 1538989437, 0);
INSERT INTO `env_request_log` VALUES (8, 'e9739fc12f234de8a7fb9d88fb58ceb7', '14faf765dc90443ab6a961c5afddc65c', '', '', NULL, 'vYw7JR6AHI0E6A%2BUFH505bi7OJpk%2FSNam6nBx2IfNvmJw5l7BCx47IWFG0jLbHC%2FKnZGQ50WiZSf6M%2BafEX%2B2FSwFzYUJPrU87Sb1PScOS%2F1V%2BNz8%2FqrXccALGxhKK6V', NULL, 1, 1538989490, 0);
INSERT INTO `env_request_log` VALUES (9, '1adda646ee1f43ecbca78dac20b4e5e4', '14faf765dc90443ab6a961c5afddc65c', '', '', NULL, 'vYw7JR6AHI0E6A%2BUFH505bi7OJpk%2FSNam6nBx2IfNvmJw5l7BCx47IWFG0jLbHC%2FKnZGQ50WiZSf6M%2BafEX%2B2FSwFzYUJPrU87Sb1PScOS%2F1V%2BNz8%2FqrXccALGxhKK6V', NULL, 1, 1538989610, 0);
INSERT INTO `env_request_log` VALUES (10, '144181b5a0234d4195706914a19bfbb0', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"-1\",\"msg\":\"Undefined index: reg_success_time,D:\\\\web\\\\envelope\\\\app\\\\v1\\\\logic\\\\Index.php,495\",\"req_id\":\"144181b5a0234d4195706914a19bfbb0\"}', 'wYF%2BX1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n%2FuXJaziv', NULL, 1, 1538989691, 1538989692);
INSERT INTO `env_request_log` VALUES (11, '28583f3a4d0e43f08db4e4b6f3fd8095', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"1\",\"msg\":\"registrar done.\",\"data\":{\"id\":7,\"login_id\":\"test01\",\"pwd\":\"123456\",\"nickname\":\"测试\",\"gender\":1,\"birth_ts\":0,\"reg_ts\":1538990263,\"state\":0,\"group_id\":1,\"avatar_url\":null,\"score\":\"905.9400\",\"share\":0,\"mail\":\"\",\"mobile\":\"\",\"wechat_id\":\"\",\"voucher_quota\":0,\"trade_quota\":70,\"count_voucher\":0,\"count_distribute\":90,\"count_contend\":72,\"count_intro\":0,\"count_buy\":0,\"count_sell\":0,\"env_msg\":\"大吉大利抢红包\",\"env_mine_mark\":\"10\",\"env_split_mark\":\"0\",\"status\":1,\"create_time\":1535166734,\"update_time\":1537255245}}', 'wYF%2BX1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n%2FuXJaziv', NULL, 1, 1538990263, 1538990263);
INSERT INTO `env_request_log` VALUES (12, '8baf870acad84a0980f4b6128215a28a', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"1\",\"msg\":\"registrar done.\",\"data\":{\"id\":7,\"login_id\":\"test01\",\"pwd\":\"123456\",\"nickname\":\"测试\",\"gender\":1,\"birth_ts\":0,\"reg_ts\":1538990444,\"state\":0,\"group_id\":1,\"avatar_url\":null,\"score\":\"905.9400\",\"share\":0,\"mail\":\"\",\"mobile\":\"\",\"wechat_id\":\"\",\"voucher_quota\":0,\"trade_quota\":70,\"count_voucher\":0,\"count_distribute\":90,\"count_contend\":72,\"count_intro\":0,\"count_buy\":0,\"count_sell\":0,\"env_msg\":\"大吉大利抢红包\",\"env_mine_mark\":\"10\",\"env_split_mark\":\"0\",\"status\":1,\"create_time\":1535166734,\"update_time\":1537255245}}', 'wYF%2BX1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n%2FuXJaziv', NULL, 1, 1538990444, 1538990444);
INSERT INTO `env_request_log` VALUES (13, 'ef07e1262a2c42c1bc27df8f69a82ffc', '14faf765dc90443ab6a961c5afddc65c', '', '', NULL, 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n/uXJaziv', NULL, 1, 1538990534, 0);
INSERT INTO `env_request_log` VALUES (14, '23509a2bce594487a08eb5305a28c10e', '14faf765dc90443ab6a961c5afddc65c', '', '', NULL, 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n/uXJaziv', NULL, 1, 1538990689, 0);
INSERT INTO `env_request_log` VALUES (15, '460686741e4849cb92234b6ac61f8e7f', '14faf765dc90443ab6a961c5afddc65c', '', '', NULL, 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n/uXJaziv', NULL, 1, 1538990724, 0);
INSERT INTO `env_request_log` VALUES (16, 'a07279ca496245d3b4832d9b96fffade', '14faf765dc90443ab6a961c5afddc65c', '', '', NULL, 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n/uXJaziv', NULL, 1, 1538990778, 0);
INSERT INTO `env_request_log` VALUES (17, '1077f139135e4c5588e8f7c647fb94e3', '14faf765dc90443ab6a961c5afddc65c', '', '', NULL, 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n/uXJaziv', NULL, 1, 1538990842, 0);
INSERT INTO `env_request_log` VALUES (18, 'e3df028b541f498ea381ba36942ff567', '14faf765dc90443ab6a961c5afddc65c', '', '', NULL, 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n/uXJaziv', NULL, 1, 1538990893, 0);
INSERT INTO `env_request_log` VALUES (19, '5a0071fe43604c38be245626ba603474', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"1\",\"msg\":\"registrar done.\",\"data\":{\"id\":7,\"login_id\":\"test01\",\"pwd\":\"123456\",\"nickname\":\"测试\",\"gender\":1,\"birth_ts\":0,\"reg_ts\":1538990958,\"state\":0,\"group_id\":1,\"avatar_url\":null,\"score\":\"905.9400\",\"share\":0,\"mail\":\"\",\"mobile\":\"\",\"wechat_id\":\"\",\"voucher_quota\":0,\"trade_quota\":70,\"count_voucher\":0,\"count_distribute\":90,\"count_contend\":72,\"count_intro\":0,\"count_buy\":0,\"count_sell\":0,\"env_msg\":\"大吉大利抢红包\",\"env_mine_mark\":\"10\",\"env_split_mark\":\"0\",\"status\":1,\"create_time\":1535166734,\"update_time\":1537255245}}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n/uXJaziv', NULL, 1, 1538990958, 1538990958);
INSERT INTO `env_request_log` VALUES (20, 'a13c269021e642c89fd5fbaba460c0e3', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"1\",\"msg\":\"registrar done.\",\"data\":{\"id\":7,\"login_id\":\"test01\",\"pwd\":\"123456\",\"nickname\":\"测试\",\"gender\":1,\"birth_ts\":0,\"reg_ts\":1538991031,\"state\":0,\"group_id\":1,\"avatar_url\":null,\"score\":\"905.9400\",\"share\":0,\"mail\":\"\",\"mobile\":\"\",\"wechat_id\":\"\",\"voucher_quota\":0,\"trade_quota\":70,\"count_voucher\":0,\"count_distribute\":90,\"count_contend\":72,\"count_intro\":0,\"count_buy\":0,\"count_sell\":0,\"env_msg\":\"大吉大利抢红包\",\"env_mine_mark\":\"10\",\"env_split_mark\":\"0\",\"status\":1,\"create_time\":1535166734,\"update_time\":1537255245}}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n/uXJaziv', NULL, 1, 1538991031, 1538991031);
INSERT INTO `env_request_log` VALUES (21, '649c2a05629f40e5b98958c4d3378812', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"1\",\"msg\":\"registrar done.\",\"data\":{\"id\":7,\"login_id\":\"test01\",\"pwd\":\"123456\",\"nickname\":\"测试\",\"gender\":1,\"birth_ts\":0,\"reg_ts\":1538991039,\"state\":0,\"group_id\":1,\"avatar_url\":null,\"score\":\"905.9400\",\"share\":0,\"mail\":\"\",\"mobile\":\"\",\"wechat_id\":\"\",\"voucher_quota\":0,\"trade_quota\":70,\"count_voucher\":0,\"count_distribute\":90,\"count_contend\":72,\"count_intro\":0,\"count_buy\":0,\"count_sell\":0,\"env_msg\":\"大吉大利抢红包\",\"env_mine_mark\":\"10\",\"env_split_mark\":\"0\",\"status\":1,\"create_time\":1535166734,\"update_time\":1537255245}}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n/uXJaziv', NULL, 1, 1538991038, 1538991039);
INSERT INTO `env_request_log` VALUES (22, 'f08753daf74d4d0699bb739ca5f5e583', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"1\",\"msg\":\"registrar done.\",\"data\":{\"id\":7,\"login_id\":\"test01\",\"pwd\":\"123456\",\"nickname\":\"测试\",\"gender\":1,\"birth_ts\":0,\"reg_ts\":1538991141,\"state\":0,\"group_id\":1,\"avatar_url\":null,\"score\":\"905.9400\",\"share\":0,\"mail\":\"\",\"mobile\":\"\",\"wechat_id\":\"\",\"voucher_quota\":0,\"trade_quota\":70,\"count_voucher\":0,\"count_distribute\":90,\"count_contend\":72,\"count_intro\":0,\"count_buy\":0,\"count_sell\":0,\"env_msg\":\"大吉大利抢红包\",\"env_mine_mark\":\"10\",\"env_split_mark\":\"0\",\"status\":1,\"create_time\":1535166734,\"update_time\":1537255245}}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n/uXJaziv', NULL, 1, 1538991141, 1538991141);
INSERT INTO `env_request_log` VALUES (23, '5aa43756b9b74051b8c6232c6991ccd4', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"1\",\"msg\":\"registrar done.\",\"data\":{\"id\":7,\"login_id\":\"test01\",\"pwd\":\"123456\",\"nickname\":\"测试\",\"gender\":1,\"birth_ts\":0,\"reg_ts\":1538991179,\"state\":0,\"group_id\":1,\"avatar_url\":null,\"score\":\"905.9400\",\"share\":0,\"mail\":\"\",\"mobile\":\"\",\"wechat_id\":\"\",\"voucher_quota\":0,\"trade_quota\":70,\"count_voucher\":0,\"count_distribute\":90,\"count_contend\":72,\"count_intro\":0,\"count_buy\":0,\"count_sell\":0,\"env_msg\":\"大吉大利抢红包\",\"env_mine_mark\":\"10\",\"env_split_mark\":\"0\",\"status\":1,\"create_time\":1535166734,\"update_time\":1537255245}}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n/uXJaziv', NULL, 1, 1538991179, 1538991179);
INSERT INTO `env_request_log` VALUES (24, '052fec804ed24b52bb13c15374262427', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"1\",\"msg\":\"registrar done.\",\"data\":{\"id\":7,\"login_id\":\"test01\",\"pwd\":\"123456\",\"nickname\":\"测试\",\"gender\":1,\"birth_ts\":0,\"reg_ts\":1538991208,\"state\":0,\"group_id\":1,\"avatar_url\":null,\"score\":\"905.9400\",\"share\":0,\"mail\":\"\",\"mobile\":\"\",\"wechat_id\":\"\",\"voucher_quota\":0,\"trade_quota\":70,\"count_voucher\":0,\"count_distribute\":90,\"count_contend\":72,\"count_intro\":0,\"count_buy\":0,\"count_sell\":0,\"env_msg\":\"大吉大利抢红包\",\"env_mine_mark\":\"10\",\"env_split_mark\":\"0\",\"status\":1,\"create_time\":1535166734,\"update_time\":1537255245}}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n/uXJaziv', NULL, 1, 1538991208, 1538991208);
INSERT INTO `env_request_log` VALUES (25, 'a2d17763563e4446bd8606cac47b83af', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"1\",\"msg\":\"registrar done.\",\"data\":{\"id\":7,\"login_id\":\"test01\",\"pwd\":\"123456\",\"nickname\":\"测试\",\"gender\":1,\"birth_ts\":0,\"reg_ts\":1538991355,\"state\":0,\"group_id\":1,\"avatar_url\":null,\"score\":\"905.9400\",\"share\":0,\"mail\":\"\",\"mobile\":\"\",\"wechat_id\":\"\",\"voucher_quota\":0,\"trade_quota\":70,\"count_voucher\":0,\"count_distribute\":90,\"count_contend\":72,\"count_intro\":0,\"count_buy\":0,\"count_sell\":0,\"env_msg\":\"大吉大利抢红包\",\"env_mine_mark\":\"10\",\"env_split_mark\":\"0\",\"status\":1,\"create_time\":1535166734,\"update_time\":1537255245}}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n/uXJaziv', NULL, 1, 1538991355, 1538991355);
INSERT INTO `env_request_log` VALUES (26, '5ae9a87e6fdf4f27916c21ceb6f72464', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"1\",\"msg\":\"registrar done.\",\"data\":{\"id\":7,\"login_id\":\"test01\",\"pwd\":\"123456\",\"nickname\":\"测试\",\"gender\":1,\"birth_ts\":0,\"reg_ts\":1538991383,\"state\":0,\"group_id\":1,\"avatar_url\":null,\"score\":\"905.9400\",\"share\":0,\"mail\":\"\",\"mobile\":\"\",\"wechat_id\":\"\",\"voucher_quota\":0,\"trade_quota\":70,\"count_voucher\":0,\"count_distribute\":90,\"count_contend\":72,\"count_intro\":0,\"count_buy\":0,\"count_sell\":0,\"env_msg\":\"大吉大利抢红包\",\"env_mine_mark\":\"10\",\"env_split_mark\":\"0\",\"status\":1,\"create_time\":1535166734,\"update_time\":1537255245}}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd81ioq7zLgVmp1n/uXJaziv', NULL, 1, 1538991382, 1538991383);
INSERT INTO `env_request_log` VALUES (27, '1842f11eeaa5455db28f212bc667aa7a', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"1\",\"msg\":\"registrar done.\",\"data\":{\"id\":7,\"login_id\":\"test01\",\"pwd\":\"123456\",\"nickname\":\"测试员一号\",\"gender\":1,\"birth_ts\":0,\"reg_ts\":1538991565,\"state\":0,\"group_id\":1,\"avatar_url\":null,\"score\":\"905.9400\",\"share\":0,\"mail\":\"\",\"mobile\":\"\",\"wechat_id\":\"\",\"voucher_quota\":0,\"trade_quota\":70,\"count_voucher\":0,\"count_distribute\":90,\"count_contend\":72,\"count_intro\":0,\"count_buy\":0,\"count_sell\":0,\"env_msg\":\"大吉大利抢红包\",\"env_mine_mark\":\"10\",\"env_split_mark\":\"0\",\"status\":1,\"create_time\":1535166734,\"update_time\":1537255245}}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd8ZhAbW6Qj6+5UKRh3kRD/yTrRABtYb8/1IP0Kdd404CA==', NULL, 1, 1538991565, 1538991565);
INSERT INTO `env_request_log` VALUES (28, '2df42f1380ad44c2b05a342b3e6e120f', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"1\",\"msg\":\"registrar done.\",\"data\":{\"id\":7,\"login_id\":\"test01\",\"pwd\":\"123456\",\"nickname\":\"测试员一号\",\"gender\":1,\"birth_ts\":0,\"reg_ts\":1538991613,\"state\":0,\"group_id\":1,\"avatar_url\":null,\"score\":\"905.9400\",\"share\":0,\"mail\":\"\",\"mobile\":\"\",\"wechat_id\":\"\",\"voucher_quota\":0,\"trade_quota\":70,\"count_voucher\":0,\"count_distribute\":90,\"count_contend\":72,\"count_intro\":0,\"count_buy\":0,\"count_sell\":0,\"env_msg\":\"大吉大利抢红包\",\"env_mine_mark\":\"10\",\"env_split_mark\":\"0\",\"status\":1,\"create_time\":1535166734,\"update_time\":1537255245}}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd8ZhAbW6Qj6+5UKRh3kRD/ylDteXEPnBOmhu1D5wp+K+Q==', NULL, 1, 1538991613, 1538991613);
INSERT INTO `env_request_log` VALUES (29, '34a5198279644581abd44de63c276760', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"1\",\"msg\":\"registrar done.\",\"data\":{\"id\":7,\"login_id\":\"test01\",\"pwd\":\"123456\",\"nickname\":\"测试员一号\",\"gender\":1,\"birth_ts\":0,\"reg_ts\":1538991672,\"state\":0,\"group_id\":1,\"avatar_url\":null,\"score\":\"905.9400\",\"share\":0,\"mail\":\"\",\"mobile\":\"\",\"wechat_id\":\"\",\"voucher_quota\":0,\"trade_quota\":70,\"count_voucher\":0,\"count_distribute\":90,\"count_contend\":72,\"count_intro\":0,\"count_buy\":0,\"count_sell\":0,\"env_msg\":\"大吉大利抢红包\",\"env_mine_mark\":\"10\",\"env_split_mark\":\"0\",\"status\":1,\"create_time\":1535166734,\"update_time\":1537255245}}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd8ZhAbW6Qj6+5UKRh3kRD/y+Gym+MffWuJyqFjw/YvBew==', NULL, 1, 1538991672, 1538991672);
INSERT INTO `env_request_log` VALUES (30, 'b33c31d489da4ca9aab0dab2da953357', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"1\",\"msg\":\"registrar done.\",\"data\":{\"id\":7,\"login_id\":\"test01\",\"pwd\":\"123456\",\"nickname\":\"测试员一号\",\"gender\":1,\"birth_ts\":0,\"reg_ts\":1538991803,\"state\":0,\"group_id\":1,\"avatar_url\":null,\"score\":\"905.9400\",\"share\":0,\"mail\":\"\",\"mobile\":\"\",\"wechat_id\":\"\",\"voucher_quota\":0,\"trade_quota\":70,\"count_voucher\":0,\"count_distribute\":90,\"count_contend\":72,\"count_intro\":0,\"count_buy\":0,\"count_sell\":0,\"env_msg\":\"大吉大利抢红包\",\"env_mine_mark\":\"10\",\"env_split_mark\":\"0\",\"status\":1,\"create_time\":1535166734,\"update_time\":1537255245}}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUl7paENtTyGt2NH0CCUcAkLvawrjkHSzQSIsjQrKuDc6X5W9lCVgWEEqyGbL2Dzd8ZhAbW6Qj6+5UKRh3kRD/ypZjfgnzSlGU8bxQF9Y4UAA==', NULL, 1, 1538991802, 1538991803);
INSERT INTO `env_request_log` VALUES (31, 'df46da02304c4aa0914673134fbae3da', '14faf765dc90443ab6a961c5afddc65c', '', 'getBalance', '{\"code\":\"1\",\"msg\":\"getBalance\",\"data\":{\"id\":7,\"login_id\":\"test01\",\"pwd\":\"123456\",\"nickname\":\"测试员一号\",\"gender\":1,\"birth_ts\":0,\"reg_ts\":1538991803,\"state\":0,\"group_id\":1,\"avatar_url\":null,\"score\":\"905.9400\",\"share\":0,\"mail\":\"\",\"mobile\":\"\",\"wechat_id\":\"\",\"voucher_quota\":0,\"trade_quota\":70,\"count_voucher\":0,\"count_distribute\":90,\"count_contend\":72,\"count_intro\":0,\"count_buy\":0,\"count_sell\":0,\"env_msg\":\"大吉大利抢红包\",\"env_mine_mark\":\"10\",\"env_split_mark\":\"0\",\"status\":1,\"create_time\":1535166734,\"update_time\":1538991802}}', 'Z8A/qN3emZ2kc4atiJ+1PhUaXy+BphD93ondFniD+RqCH2QwGd0v5OzOZzrS60Mf9hMb6rg4G6AgQjZ8SxKs1g==', NULL, 1, 1538999930, 1538999930);
INSERT INTO `env_request_log` VALUES (32, '7a095dacae0342048e3707cf465f5366', '14faf765dc90443ab6a961c5afddc65c', '', 'forward', '{\"code\":\"0\",\"msg\":\"forward\",\"data\":{\"type\":\"link\",\"url\":\"http:\\/\\/envelope.985z.com\\/envelope\\/forward?u=8cac9d03906b4cf98324c767c34582ee\"}}', 'sWVhiNWzUlETxwKkiVp7vkbEpeHqjIMFno3IsiIBrKlYh74V+F+qa0CSjY4w9j4Ke610Ke0IZuQC09QWdi/108WPnV0YFZXe1FxlhLctnZg=', NULL, 1, 1539001772, 1539001772);
INSERT INTO `env_request_log` VALUES (33, 'b6f022e783b64fc1ae40204d5113c717', '14faf765dc90443ab6a961c5afddc65c', '', 'forward', '{\"code\":\"0\",\"msg\":\"forward\",\"data\":{\"type\":\"link\",\"url\":\"http:\\/\\/envelope.985z.com\\/envelope\\/forward?u=ff9746b149194d5aa7ec26af68929b27\"}}', 'sWVhiNWzUlETxwKkiVp7vkbEpeHqjIMFno3IsiIBrKlYh74V+F+qa0CSjY4w9j4Ke610Ke0IZuQC09QWdi/104lYRMCszjmqpqLUd14NPhA=', NULL, 1, 1539002140, 1539002140);
INSERT INTO `env_request_log` VALUES (34, '3969b5ffae644eac973d7dae05eb687a', '14faf765dc90443ab6a961c5afddc65c', '', 'forward', '{\"code\":\"0\",\"msg\":\"forward\",\"data\":{\"type\":\"link\",\"url\":\"http:\\/\\/envelope.985z.com\\/envelope\\/forward?u=f42745870b4140e1b4aaad5bc50b6559\"}}', 'sWVhiNWzUlETxwKkiVp7vkbEpeHqjIMFno3IsiIBrKlYh74V+F+qa0CSjY4w9j4Ke610Ke0IZuQC09QWdi/10/e/jbkqN7CbsQF8W5xN5Ic=', NULL, 1, 1539002233, 1539002233);
INSERT INTO `env_request_log` VALUES (35, '3ae9c16a037743a6af9a7dcd3fa5bbf8', '14faf765dc90443ab6a961c5afddc65c', '', 'forward', '{\"code\":\"0\",\"msg\":\"forward\",\"data\":{\"type\":\"link\",\"url\":\"http:\\/\\/envelope.985z.com\\/envelope\\/forward?u=5fe86ab96e414c6096fc4f9b1db8ca0a\"}}', 'sWVhiNWzUlETxwKkiVp7vkbEpeHqjIMFno3IsiIBrKmCAaE1hbybR04GpNzXqt/nEqNse3mkR+3dmn//4XnUKDLU8JRhx2w+63yJohazw8M=', NULL, 1, 1539002391, 1539002391);
INSERT INTO `env_request_log` VALUES (36, '31b1de5fa3644738a592db0c7995ab1b', '14faf765dc90443ab6a961c5afddc65c', '', 'forward', '{\"code\":\"0\",\"msg\":\"forward\",\"data\":{\"type\":\"link\",\"url\":\"http:\\/\\/envelope.985z.com\\/envelope\\/forward?u=5608f01c18c3446eb2112be15943b454\"}}', 'sWVhiNWzUlETxwKkiVp7vkbEpeHqjIMFno3IsiIBrKmCAaE1hbybR04GpNzXqt/nEqNse3mkR+3dmn//4XnUKO9EuFn9dtN1xQJNz++Dn0A=', NULL, 1, 1539003092, 1539003093);
INSERT INTO `env_request_log` VALUES (37, '3a18d1c018cd434db5d24f6b22933189', '14faf765dc90443ab6a961c5afddc65c', '', 'forward', '{\"code\":\"0\",\"msg\":\"forward\",\"data\":{\"type\":\"link\",\"url\":\"http:\\/\\/envelope.985z.com\\/envelope\\/forward?u=8d69e5f224f5402ea341334cc18f48c5\"}}', 'sWVhiNWzUlETxwKkiVp7vkbEpeHqjIMFno3IsiIBrKmCAaE1hbybR04GpNzXqt/nEqNse3mkR+3dmn//4XnUKEbHRgLOVTXyHYqYY2P7FOI=', NULL, 1, 1539003248, 1539003248);
INSERT INTO `env_request_log` VALUES (38, 'c3ddefbbc92948d6bec11f9092c6563a', '14faf765dc90443ab6a961c5afddc65c', '', 'forward', '{\"code\":\"0\",\"msg\":\"forward\",\"data\":{\"type\":\"link\",\"url\":\"http:\\/\\/envelope.985z.com\\/envelope\\/forward?u=a5c2890366d24df7880e23066c7d802e\"}}', 'sWVhiNWzUlETxwKkiVp7vkbEpeHqjIMFno3IsiIBrKmCAaE1hbybR04GpNzXqt/nEqNse3mkR+3dmn//4XnUKIf65L2m4I0bsVI5EHfColU=', NULL, 1, 1539003441, 1539003441);
INSERT INTO `env_request_log` VALUES (39, '135a167825df4741ada4e261b10c6b13', '14faf765dc90443ab6a961c5afddc65c', '', 'forward', '{\"code\":\"0\",\"msg\":\"forward\",\"data\":{\"type\":\"link\",\"url\":\"http:\\/\\/envelope.985z.com\\/envelope\\/forward?u=a5c5a662e2ab47e6b45f86de3ff15173\"}}', 'sWVhiNWzUlETxwKkiVp7vkbEpeHqjIMFno3IsiIBrKmCAaE1hbybR04GpNzXqt/nEqNse3mkR+3dmn//4XnUKCwRHjSHBX/zygYP/hosUWs=', NULL, 1, 1539003489, 1539003490);
INSERT INTO `env_request_log` VALUES (40, '8883230fceea42d5972b37b9b4f7aece', '14faf765dc90443ab6a961c5afddc65c', '', 'forward', '{\"code\":\"0\",\"msg\":\"forward\",\"data\":{\"type\":\"link\",\"url\":\"http:\\/\\/envelope.985z.com\\/envelope\\/forward?u=080e5b6d1fa64a59805bc4867a5f3794\"}}', 'sWVhiNWzUlETxwKkiVp7vkbEpeHqjIMFno3IsiIBrKmCAaE1hbybR04GpNzXqt/nEqNse3mkR+3dmn//4XnUKJZsZCj872xB+Y7t+SsYydY=', NULL, 1, 1539003553, 1539003553);
INSERT INTO `env_request_log` VALUES (41, 'c65367cd3a2e411597915597d034ff71', '14faf765dc90443ab6a961c5afddc65c', '', 'forward', '{\"code\":\"0\",\"msg\":\"forward\",\"data\":{\"type\":\"link\",\"url\":\"http:\\/\\/envelope.985z.com\\/envelope\\/forward?u=b03fac5419be4e5ebe3c59c2add16bec\"}}', 'sWVhiNWzUlETxwKkiVp7vkbEpeHqjIMFno3IsiIBrKmCAaE1hbybR04GpNzXqt/nEqNse3mkR+3dmn//4XnUKKLAPdRA6MIC/1LQ4lVSEX0=', NULL, 1, 1539003639, 1539003640);
INSERT INTO `env_request_log` VALUES (42, 'df7fbaff2a5740f88f173e902c596db7', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"10004\",\"msg\":\"参数错误\"}', 'SblvmpF6qo2y44lmLmre8j13Q6v0nPG/9Qf1NBBsqmwF2cKv2aXJYag1O6+hxbTJriLPaLwy0g4K5lpmaVQJIVLJ+4u7QAGjUV0UCjVJeZXRHvoG1w4PztoAupJJEMdT', NULL, 1, 1539011297, 1539011297);
INSERT INTO `env_request_log` VALUES (43, '049a047da79b4e9d89b772435148995b', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"10024\",\"msg\":\"商户平台额度不足\"}', 'SblvmpF6qo2y44lmLmre8j13Q6v0nPG/9Qf1NBBsqmwF2cKv2aXJYag1O6+hxbTJ32jzQZla7i9/DJLu/o5g3vsI7cNBQxwrHmjYtUileNlaHOTtHOdYaFDoN32d+73f0fHJSxGMXNWtFctl595Jnw==', NULL, 1, 1539011403, 1539011403);
INSERT INTO `env_request_log` VALUES (44, '6b26bc2b19734473a177a7d17ac75430', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"-1\",\"msg\":\"class not exists:app\\\\common\\\\model\\\\Transfer,D:\\\\web\\\\envelope\\\\thinkphp\\\\library\\\\think\\\\Loader.php,457\",\"req_id\":\"6b26bc2b19734473a177a7d17ac75430\"}', 'SblvmpF6qo2y44lmLmre8j13Q6v0nPG/9Qf1NBBsqmwF2cKv2aXJYag1O6+hxbTJ32jzQZla7i9/DJLu/o5g3pCca3Phaa21ANNSv/AqgmupcKk+NwtOONnlXhDpjKf/V9WnPkrAJ7EPNnCQvOyaeA==', NULL, 1, 1539011423, 1539011423);
INSERT INTO `env_request_log` VALUES (45, '2bb19ba211d44511910382c9911caec8', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"0\",\"msg\":\"transfer in\",\"data\":{\"login_id\":\"test01\",\"score\":996.44000000000005}}', 'SblvmpF6qo2y44lmLmre8j13Q6v0nPG/9Qf1NBBsqmwF2cKv2aXJYag1O6+hxbTJ32jzQZla7i9/DJLu/o5g3v2Hg7l4SRWkM8tp05juuajuE0dP3qP2T3qoRG+gNv+BKCQUc6tmLG08cL/5/WYHGA==', NULL, 1, 1539011472, 1539011473);
INSERT INTO `env_request_log` VALUES (46, 'f3ad4667b55c4e9fbd37816bafc00077', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"0\",\"msg\":\"transfer in\",\"data\":{\"login_id\":\"test01\",\"score\":996.44000000000005}}', 'SblvmpF6qo2y44lmLmre8j13Q6v0nPG/9Qf1NBBsqmwF2cKv2aXJYag1O6+hxbTJ32jzQZla7i9/DJLu/o5g3mietfm3lbCQBXbnXiEYiwMSmpgq11irixZ5Yt76N2YWT+H+zQCscMcwD86wLIlCqQ==', NULL, 1, 1539011479, 1539011479);
INSERT INTO `env_request_log` VALUES (47, '65a09b46c9b045d291ad7585bdd149ae', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"0\",\"msg\":\"transfer in\",\"data\":{\"login_id\":\"test01\",\"score\":996.44000000000005}}', 'SblvmpF6qo2y44lmLmre8j13Q6v0nPG/9Qf1NBBsqmwF2cKv2aXJYag1O6+hxbTJ32jzQZla7i9/DJLu/o5g3nvQRTQirt0iBeT8r3ETi0UnQq5LFlFvfpp/GGG4OtD8JJEqXhhmE1ADv3Ja/BVojw==', NULL, 1, 1539011490, 1539011490);
INSERT INTO `env_request_log` VALUES (48, 'a063881fa34141c2ad3ebc56419481f9', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"0\",\"msg\":\"transfer in\",\"data\":{\"login_id\":\"test01\",\"score\":996.44000000000005}}', 'SblvmpF6qo2y44lmLmre8j13Q6v0nPG/9Qf1NBBsqmwF2cKv2aXJYag1O6+hxbTJ32jzQZla7i9/DJLu/o5g3uAgrj10Wq+K+tG4RtP1nNr5Oemn88IcoZtQRs4L9SYakBVfOvFKwZW+VSS5cuwnjw==', NULL, 1, 1539011749, 1539011749);
INSERT INTO `env_request_log` VALUES (49, '92d1c2fe36624fe99fe6fc702f01b836', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"0\",\"msg\":\"transfer in\",\"data\":{\"login_id\":\"test01\",\"score\":996.44000000000005}}', 'SblvmpF6qo2y44lmLmre8j13Q6v0nPG/9Qf1NBBsqmwF2cKv2aXJYag1O6+hxbTJ32jzQZla7i9/DJLu/o5g3t7hmr1qxCNCR5j6mgBD24p7e1VySxV3VIytEieOKWdLXuM3e/yWx/I2HWU3o8U4tw==', NULL, 1, 1539011899, 1539011899);
INSERT INTO `env_request_log` VALUES (50, '369f252c6a6343bc98f4a990894b35c3', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"0\",\"msg\":\"transfer in\",\"data\":{\"login_id\":\"test01\",\"score\":996.44000000000005}}', 'SblvmpF6qo2y44lmLmre8j13Q6v0nPG/9Qf1NBBsqmwF2cKv2aXJYag1O6+hxbTJ32jzQZla7i9/DJLu/o5g3vOKy5Ee5GBIVwjzjLGLR+9r7ffMzqa8y321IQ5XDxOcRsihb/PvuubEfY87Gdz+kw==', NULL, 1, 1539012507, 1539012508);
INSERT INTO `env_request_log` VALUES (51, '7f890875cd5e4f8eafe0a67875267a7d', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"0\",\"msg\":\"transfer all\",\"data\":{\"login_id\":\"test01\",\"score\":0}}', 'SblvmpF6qo2y44lmLmre8j13Q6v0nPG/9Qf1NBBsqmwF2cKv2aXJYag1O6+hxbTJ32jzQZla7i9/DJLu/o5g3tcwNkGKFMnwW8cMUJTp6kE61NNmg8rGNXvQS69/2yHeuT8dr3aGl6r9xbhe1Q6EBA==', NULL, 1, 1539012595, 1539012595);
INSERT INTO `env_request_log` VALUES (52, '7a61c8f46782450192c2ca359fdcc59c', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"0\",\"msg\":\"transfer in\",\"data\":{\"login_id\":\"test01\",\"score\":100}}', 'SblvmpF6qo2y44lmLmre8j13Q6v0nPG/9Qf1NBBsqmwF2cKv2aXJYag1O6+hxbTJ32jzQZla7i9/DJLu/o5g3r7oNT1fhW7p0UUgL01+TW/mEWQGYAqCTow9Wf9ERbphk+EX6ZBurPm8vA3T3Ahsxg==', NULL, 1, 1539012977, 1539012978);
INSERT INTO `env_request_log` VALUES (53, '1111d9e523ab47d1a4ea502e7236388a', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"0\",\"msg\":\"transfer in\",\"data\":{\"login_id\":\"test01\",\"score\":200}}', 'SblvmpF6qo2y44lmLmre8j13Q6v0nPG/9Qf1NBBsqmwF2cKv2aXJYag1O6+hxbTJ32jzQZla7i9/DJLu/o5g3k6ynK5NMpEsRJ7f2YHii6HKisXnQMZIiDxnN2yOm3i2g8cfExX49DN1xB8SSc3sFQ==', NULL, 1, 1539012980, 1539012981);
INSERT INTO `env_request_log` VALUES (54, '8fbf5538ab444c0ca66928b3a652ed4f', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"10004\",\"msg\":\"参数错误\"}', 'SblvmpF6qo2y44lmLmre8hmUbWiu2rlb2IKXMEaP7EEwcSF8vL6RLuttrHakQv0KKx1RONrRNmHHXxqbEMfH1SUpo740cB55gM5ePGzLNOVGCECycwWtAMiNknrM60YjUOX3nqLvrjdWBclqlELBdg==', NULL, 1, 1539013038, 1539013038);
INSERT INTO `env_request_log` VALUES (55, 'f16e992740b74ac9b44d9ed58487cb91', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"0\",\"msg\":\"transfer all\",\"data\":{\"login_id\":\"test01\",\"score\":0}}', 'SblvmpF6qo2y44lmLmre8lvbEknoYrgFx0RXdXl9ALnPJ8iYjwMfDdfEHPial9oXHRPy/Ppy5/uTv3/WzZlydly3znwOBfWe2SvZj+plZjEd51ezKwY2sYd1LGue6wfgbar3Psmn6YTiK21AcWTfEQ==', NULL, 1, 1539013055, 1539013056);
INSERT INTO `env_request_log` VALUES (56, '78190b2ebb35499e930c30e41f63d66c', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"0\",\"msg\":\"transfer in\",\"data\":{\"login_id\":\"test01\",\"score\":100}}', 'SblvmpF6qo2y44lmLmre8lvbEknoYrgFx0RXdXl9ALnPJ8iYjwMfDdfEHPial9oXHRPy/Ppy5/uTv3/WzZlydkncIW/wyxW1uRDj6YCgOAwcu2+47cbdD3YongWVA+WMsNqkAeuwFAc6d90BuNA2SQ==', NULL, 1, 1539013175, 1539013175);
INSERT INTO `env_request_log` VALUES (57, '377dbf15301446b4bd12f45fdf6696d7', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"0\",\"msg\":\"transfer in\",\"data\":{\"login_id\":\"test01\",\"score\":200}}', 'SblvmpF6qo2y44lmLmre8lvbEknoYrgFx0RXdXl9ALnPJ8iYjwMfDdfEHPial9oXHRPy/Ppy5/uTv3/WzZlydn0JYfTZZPxAkmLMsUvTqWBuKp50xp+LUP9S8Mg6nUSYvLLZ7V4/NsrKAjOsOExOgw==', NULL, 1, 1539013177, 1539013177);
INSERT INTO `env_request_log` VALUES (58, 'a3c1dbbf7dbc4497a08739ab7792c55d', '14faf765dc90443ab6a961c5afddc65c', '', 'readyTransfer', '{\"code\":\"10024\",\"msg\":\"商户平台额度不足\"}', '5kiC5AIMzVuIUJj95jiBBfCesnkLifp5X9Oo1eSlJdEGsKWA0SFgt38kUEg5CbG12nrGkRstAGum9d6QRPFlJ8F7CSnL1WSb0AKH5jaypBQ=', NULL, 1, 1539013765, 1539013765);
INSERT INTO `env_request_log` VALUES (59, 'a8d5e87109c54781ae6057f897c700b2', '14faf765dc90443ab6a961c5afddc65c', '', 'readyTransfer', '{\"code\":\"0\",\"msg\":\"readyTransfer\",\"data\":\"success\"}', '5kiC5AIMzVuIUJj95jiBBfCesnkLifp5X9Oo1eSlJdHtelrBlo1x5sk6vg90ckimGTUViIwSXoCBIzShZQYxIaBTxZQCLNY46J5ULApQvpY=', NULL, 1, 1539013779, 1539013779);
INSERT INTO `env_request_log` VALUES (60, 'd941a2e7a24b4a5c975644d62bc6b20b', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"10031\",\"msg\":\"账号格式错误\"}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vUSY/qxp5u3eHCbP/ma76Z1qYdGqzV3IAtfelzJWTtSHon3AoBeLC+S36bNK4mEB8fyDZhHjYdMrhY3NJlH6oASc7H0VbeNop0rDpn8YpaJcg==', NULL, 1, 1539018130, 1539018130);
INSERT INTO `env_request_log` VALUES (61, 'e0269cdfeef34facae7d61e1985f842e', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"-1\",\"msg\":\"Undefined index: sn,D:\\\\web\\\\envelope\\\\app\\\\v1\\\\logic\\\\Index.php,471\",\"req_id\":\"e0269cdfeef34facae7d61e1985f842e\"}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vVTAgs4ZZ6TP8Or1/nmTHZBM6XEVHz4EkCbkUW55bAZu92W7ggLpcTg4dXSxXzaoIPIkwH9YvFOu9wGxlJcsOVEzFlxLIZFI7e9EQMLiR6O0A==', NULL, 1, 1539018165, 1539018165);
INSERT INTO `env_request_log` VALUES (62, '5e53ea0c87e94ed1ba11819bc98d6669', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"0\",\"msg\":\"registrar done.\",\"data\":{\"site_sn\":\"000300030003\",\"login_id\":\"tst1test02\",\"pwd\":\"123456\",\"nickname\":\"测试员二号\",\"score\":0,\"reg_ts\":1539018227}}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vVTAgs4ZZ6TP8Or1/nmTHZBM6XEVHz4EkCbkUW55bAZu92W7ggLpcTg4dXSxXzaoIPIkwH9YvFOu9wGxlJcsOVElnCBXPObn7ZsiI4yUSManw==', NULL, 1, 1539018227, 1539018227);
INSERT INTO `env_request_log` VALUES (63, 'bec56afbb44e4936877d74648a2d3df0', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"0\",\"msg\":\"此账号已存在\"}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vVTAgs4ZZ6TP8Or1/nmTHZBM6XEVHz4EkCbkUW55bAZu92W7ggLpcTg4dXSxXzaoIPIkwH9YvFOu9wGxlJcsOVEEcwJemKH1eKzZ7nDho73kQ==', NULL, 1, 1539070173, 1539070173);
INSERT INTO `env_request_log` VALUES (64, 'a90ecfb6ac1640d9aeeee7c40ec3fba3', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"0\",\"msg\":\"registrar done.\",\"data\":{\"login_id\":\"tst1test03\",\"pwd\":\"123456\",\"nickname\":\"测试员二号\",\"score\":0,\"reg_ts\":1539070198,\"id\":\"9\",\"user_sn\":\"0003000300030009\"}}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vXQICPyTvK7hahCwp3PswnbPyIBc59BxXGGV3T8kmkNKVkrfP6Ly18Sg0e2skDi6jb5lwwxaIy6aErrvfHrB08Vi34yVmfAbikZRyojY6TRJA==', NULL, 1, 1539070198, 1539070198);
INSERT INTO `env_request_log` VALUES (65, '9ae40bb6e2a545df9ceb66aafa3bba12', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"0\",\"msg\":\"registrar done.\",\"data\":{\"login_id\":\"tst1test02\",\"pwd\":\"123456\",\"nickname\":\"测试员二号\",\"score\":0,\"reg_ts\":1539070385,\"id\":\"10\",\"user_sn\":\"000300030003000a\"}}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vVTAgs4ZZ6TP8Or1/nmTHZBM6XEVHz4EkCbkUW55bAZu92W7ggLpcTg4dXSxXzaoIPIkwH9YvFOu9wGxlJcsOVEwou5GWdvwVO4ok7fw2J5DA==', NULL, 1, 1539070385, 1539070385);
INSERT INTO `env_request_log` VALUES (66, '759e184edc6b4d078513209450ef3ac1', '14faf765dc90443ab6a961c5afddc65c', '', 'registrar', '{\"code\":\"0\",\"msg\":\"registrar done.\",\"data\":{\"login_id\":\"tst1test03\",\"pwd\":\"123456\",\"site_id\":3,\"nickname\":\"测试员二号\",\"score\":0,\"reg_ts\":1539070573,\"id\":\"11\",\"user_sn\":\"000300030003000b\"}}', 'wYF+X1aktuhfx4EQIKjrMASj4vqMAdnLd3x2LDtm0vXQICPyTvK7hahCwp3PswnbPyIBc59BxXGGV3T8kmkNKVkrfP6Ly18Sg0e2skDi6jb5lwwxaIy6aErrvfHrB08VesuxaGUz44OtNCPS38T20Q==', NULL, 1, 1539070573, 1539070573);
INSERT INTO `env_request_log` VALUES (67, '28e484aadb0b492e86d3972071aa2c97', '14faf765dc90443ab6a961c5afddc65c', '', 'forward', '{\"code\":\"0\",\"msg\":\"forward\",\"data\":{\"type\":\"link\",\"url\":\"http:\\/\\/envelope.985z.com\\/envelope\\/forward?u=041e286b72204a478b5a6dba0cca767f\"}}', 'sWVhiNWzUlETxwKkiVp7vkbEpeHqjIMFno3IsiIBrKmCAaE1hbybR04GpNzXqt/nyAi3A1lYDhrjf4oG+UqFxyxrT+Lq2SFuxvP03xFn1Zc=', NULL, 1, 1539348875, 1539348875);
INSERT INTO `env_request_log` VALUES (68, 'fb0a000d021640c284e62b32a7b46e8a', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"0\",\"msg\":\"transfer in\",\"data\":{\"login_id\":\"test01\",\"score\":197.06}}', 'SblvmpF6qo2y44lmLmre8lvbEknoYrgFx0RXdXl9ALnPJ8iYjwMfDdfEHPial9oXHRPy/Ppy5/uTv3/WzZlyduY7KfFOxdGYCTQfsmSwKlGlgFSvp8T2ZSlTmR/CE+19RvgWRDPx1mItN0D+dd1gDw==', NULL, 1, 1539589756, 1539589757);
INSERT INTO `env_request_log` VALUES (69, '988862f146f34b24a10e4d855ab7e82d', '14faf765dc90443ab6a961c5afddc65c', '', 'transfer', '{\"code\":\"0\",\"msg\":\"transfer in\",\"data\":{\"login_id\":\"tst1test02\",\"score\":104.19}}', 'SblvmpF6qo2y44lmLmre8lvbEknoYrgFx0RXdXl9ALnJYYP+NDJFRx9DFhfU2WAtC2tcLwQo1DmsmNmmjfraQfLcFRD6Ur31NW996X9FjzqtMYB07yrRl3rYsSTNkgzWTqNbF5uHxTPtO8FyVjcHsQ==', NULL, 1, 1539589821, 1539589822);

-- ----------------------------
-- Table structure for env_reward_config
-- ----------------------------
DROP TABLE IF EXISTS `env_reward_config`;
CREATE TABLE `env_reward_config`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `link_type` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `reward` float unsigned NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_reward_config
-- ----------------------------
INSERT INTO `env_reward_config` VALUES (1, 'up1', 0.003);
INSERT INTO `env_reward_config` VALUES (2, 'up2', 0.001);
INSERT INTO `env_reward_config` VALUES (3, 'up3', 0.002);
INSERT INTO `env_reward_config` VALUES (4, 'agent', 0.002);
INSERT INTO `env_reward_config` VALUES (5, 'general', 0.003);
INSERT INTO `env_reward_config` VALUES (6, 'shareholder', 0.002);
INSERT INTO `env_reward_config` VALUES (7, 'initial', 0.003);
INSERT INTO `env_reward_config` VALUES (8, 'company', 0.01);

-- ----------------------------
-- Table structure for env_room
-- ----------------------------
DROP TABLE IF EXISTS `env_room`;
CREATE TABLE `env_room`  (
  `id` bigint(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `env_amount` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '红包金额',
  `room_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `title` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '房间标题',
  `description` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '房间说明',
  `pic_url` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '图片',
  `tax` float(10, 4) UNSIGNED NULL DEFAULT 0.0500,
  `is_voucher` tinyint(3) UNSIGNED NULL DEFAULT 0 COMMENT '是否能用免费券',
  `switch_action` tinyint(10) UNSIGNED NULL DEFAULT 1 COMMENT '房间行为开关, 不影响进入',
  `agent_id` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '房主 id',
  `room_card` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '房卡(密码)',
  `total_count` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '红包数',
  `game_type` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '遊戲類型',
  `total_amount` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '总金额',
  `is_work` tinyint(3) UNSIGNED NULL DEFAULT 1,
  `expire_ts` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '到期时间',
  `status` tinyint(4) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `room_id`(`room_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 33 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '房间设置-红包相关' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_room
-- ----------------------------
INSERT INTO `env_room` VALUES (1, '1,2,3', '29526ade6d294798b7a4fbfe6c338ae6', '新手练手房', '新手专用红包区', '/upload/room/1_pic_url_1540650887.gif', 0.0000, 0, 1, 4, '', 0, '0', 0.0000, 0, 0, 1, 0, 1540972476);
INSERT INTO `env_room` VALUES (2, '1,2,3', 'ad7503af498442ccbc37a637bd19cb93', '进阶班', '欢迎大家进入新房间', '/template/envelope/mobile/img/room_logo.png', 0.0000, 0, 1, 4, '123456', 0, '0', 0.0000, 0, 0, 1, 1529861804, 1540972474);
INSERT INTO `env_room` VALUES (3, '1,2,3', '54d40781e8b746069ff6adad87ffcb2f', '试算', '试算', '/upload/room/3_pic_url_1541249314.jpeg', 0.0000, 0, 1, 4, '123456', 0, '0', 0.0000, 0, 0, 1, 1529862863, 1541257156);
INSERT INTO `env_room` VALUES (4, NULL, '34b32e36c77d4966a8cda2d1c75d101c', '试算', ' 试算', '/upload/room/4_pic_url_1541249235.jpeg', 0.0500, 0, 1, 4, '', 0, '0', 0.0000, 0, 0, 1, 1540572809, 1541257158);
INSERT INTO `env_room` VALUES (5, NULL, '682a88eba040485ca706bdd9fc35cee8', '试算  ', '试算', '/upload/room/5_pic_url_1541249171.jpeg', 0.0500, 0, 1, 4, '', 0, '0', 0.0000, 1, 0, 1, 1540574693, 1541249186);
INSERT INTO `env_room` VALUES (6, NULL, '14ed4ef955944430b6bba9064500fb56', '3939889', '3939889', '/upload/room/6_pic_url_1540658824.jpeg', 0.0500, 0, 1, 6, '', 0, '0', 0.0000, 1, 0, 1, 1540658738, 1541053429);
INSERT INTO `env_room` VALUES (10, NULL, 'ab86f411a833476a9bab405b7f77c17e', '罗步', '一个', NULL, 0.0500, 0, 1, 7, '', 0, '0', 0.0000, 1, 0, 1, 1541249510, 1541249554);
INSERT INTO `env_room` VALUES (7, NULL, 'c7b8e5bd35064540a8a2303cea892ed4', 'sop新群', '抢大得大抢小得小', '/upload/room/7_pic_url_1541134591.jpeg', 0.0500, 0, 1, 8, '', 0, '0', 0.0000, 1, 0, 1, 1541134531, 0);
INSERT INTO `env_room` VALUES (8, NULL, '7ef88a0f6dc740a1bbb71e7566958679', '大老', '没说明', NULL, 0.0500, 0, 1, 6, '', 0, '0', 0.0000, 1, 0, 1, 1541248975, 1541248983);
INSERT INTO `env_room` VALUES (9, NULL, 'eaa5a4e0044b404ba63a9eb1275753e3', '1112', '4111', NULL, 0.0500, 0, 1, 7, '', 0, '0', 0.0000, 1, 0, 1, 1541249059, 0);
INSERT INTO `env_room` VALUES (11, NULL, '932e09c630414d4ab376e11201faa12b', '大肥仔', '555555', NULL, 0.0500, 0, 1, 15, '', 0, '0', 0.0000, 1, 0, 1, 1541434487, 1541499515);
INSERT INTO `env_room` VALUES (12, NULL, '927b4e7276484ead9225a2b451a675ee', '10，50，100', '恭喜发财', NULL, 0.0500, 0, 1, 17, '', 0, '0', 0.0000, 1, 0, 1, 1541494502, 1541495236);
INSERT INTO `env_room` VALUES (13, NULL, 'cae984663e534b98b7b32ec596753020', '大家乐', '新注册的充1千送100', NULL, 0.0500, 0, 1, 18, '', 0, '0', 0.0000, 1, 0, 1, 1541501330, 1541527110);
INSERT INTO `env_room` VALUES (14, NULL, '19c7a2618040468fb2e854e6e69307d6', '10', '10', NULL, 0.0500, 0, 1, 10, '', 0, '0', 0.0000, 1, 0, 1, 1541505833, 0);
INSERT INTO `env_room` VALUES (15, NULL, '117ac30060b5481e85c3c2f78d4f5d0d', '英雄汇', '新注册的充1千送1百', NULL, 0.0500, 0, 1, 18, '', 0, '0', 0.0000, 1, 0, 1, 1541508556, 1541527005);
INSERT INTO `env_room` VALUES (16, NULL, 'b34f043e120c4e6ea4bd12f302a14a25', 'q q q q', 'q q q q', NULL, 0.0500, 0, 1, 20, '', 0, '0', 0.0000, 1, 0, 1, 1541666777, 1541666789);
INSERT INTO `env_room` VALUES (17, NULL, 'a0b958e01fcf4bf8ad205febaefbe748', '休闲娱乐场-底分10分', '新注册用户免费送100', '/upload/room/17_pic_url_1544670389.jpeg', 0.0500, 0, 1, 12, '', 0, '0', 0.0000, 0, 0, 1, 1541765803, 1545100832);
INSERT INTO `env_room` VALUES (18, NULL, 'ffecf0e1e5434567a5595465edf9f512', '搶到爽爽不用上班了', '搶的到就給你，搶不到就是我的', NULL, 0.0500, 0, 1, 16, '', 0, '0', 0.0000, 1, 0, 1, 1542917069, 1543313359);
INSERT INTO `env_room` VALUES (19, NULL, 'ccbb073fed4b4d1dba85368c873e7f3f', '快快来抢啊！', '快来抢小妹的红包', NULL, 0.0500, 0, 1, 16, '', 0, '0', 0.0000, 0, 0, 1, 1543313382, 1544067146);
INSERT INTO `env_room` VALUES (20, NULL, '9b70f3e0580e4cb9b2f0948c2cc2f59c', '一一一', '50', NULL, 0.0500, 0, 1, 24, '', 0, '0', 0.0000, 1, 0, 1, 1543387942, 1543388832);
INSERT INTO `env_room` VALUES (21, NULL, 'ffea41c21b474ced8955f6705223d925', '520', '88', NULL, 0.0500, 0, 1, 25, '', 0, '0', 0.0000, 1, 0, 1, 1543577571, 1543582022);
INSERT INTO `env_room` VALUES (22, NULL, '01afe45474e649059cc6ae55f87ca38f', '胖胖1', '10元房', NULL, 0.0500, 0, 1, 31, '', 0, '0', 0.0000, 1, 0, 1, 1544430340, 0);
INSERT INTO `env_room` VALUES (23, NULL, 'aa1169f4d72b48a7836347834d446827', '激情澎湃场-底分50分(上庄最低3000分）', '充值1000送100', '/upload/room/23_pic_url_1544670377.jpeg', 0.0500, 0, 1, 12, '', 0, '0', 0.0000, 0, 0, 1, 1544669382, 1545100831);
INSERT INTO `env_room` VALUES (24, NULL, '5565dbc55aea4d879addb4560c4a7d52', '123', '456', NULL, 0.0500, 0, 1, 12, '', 0, '0', 0.0000, 0, 0, 1, 1544683327, 1545100834);
INSERT INTO `env_room` VALUES (25, NULL, 'df2a1315bcbb4c6a9e6615bc1dd3cd55', '10元包专房', '只有10元包', NULL, 0.0500, 0, 1, 33, '', 0, '0', 0.0000, 1, 0, 1, 1544758286, 0);
INSERT INTO `env_room` VALUES (26, NULL, '7997985753d140a4b66da82c5f1a64f5', '10元50元', '10元50元包', NULL, 0.0500, 0, 1, 33, '', 0, '0', 0.0000, 1, 0, 1, 1544758314, 0);
INSERT INTO `env_room` VALUES (27, NULL, 'ec45ee4224504ab1971999927f701820', 'cheshi', '123', NULL, 0.0500, 0, 1, 12, '', 0, '0', 0.0000, 0, 0, 1, 1544861995, 1545103310);
INSERT INTO `env_room` VALUES (28, NULL, '702a41aad7e84bada0de95d732fb4814', '777888', '5522', NULL, 0.0500, 0, 1, 12, '', 0, '0', 0.0000, 1, 0, 1, 1545103436, 0);
INSERT INTO `env_room` VALUES (29, NULL, '01ced7f4fb584be4a2515382ee2acba2', '10块', '客来松', NULL, 0.0500, 0, 1, 34, '', 0, '0', 0.0000, 1, 0, 1, 1546094735, 0);
INSERT INTO `env_room` VALUES (30, NULL, '268a50d205bb4f2db1c05d5877e26e0f', '50块', '客来爽', NULL, 0.0500, 0, 1, 34, '', 0, '0', 0.0000, 1, 0, 1, 1546148315, 0);
INSERT INTO `env_room` VALUES (31, NULL, '1fa0a978c9c94731a5929cb023555613', '100块', '客来赢', NULL, 0.0500, 0, 1, 34, '', 0, '0', 0.0000, 1, 0, 1, 1546148426, 0);
INSERT INTO `env_room` VALUES (32, NULL, 'c3648d35fa7b4508a0b52114130a977a', '紅包群1', '測試紅包群1', NULL, 0.0500, 0, 1, 1, '', 0, '0', 0.0000, 1, 0, 1, 1725349490, 0);

-- ----------------------------
-- Table structure for env_room_bot
-- ----------------------------
DROP TABLE IF EXISTS `env_room_bot`;
CREATE TABLE `env_room_bot`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nickname` varchar(50) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `group_id` tinyint(2) UNSIGNED NOT NULL DEFAULT 1,
  `room_sn` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `gender` tinyint(1) UNSIGNED NOT NULL DEFAULT 1,
  `avatar_url` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `online_start` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `online_end` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `reg_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `week` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '1,2,3,4,5',
  `status` tinyint(4) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `shangxian`(`online_start`) USING BTREE,
  INDEX `xiaxian`(`online_end`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1153 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_room_bot
-- ----------------------------
INSERT INTO `env_room_bot` VALUES (1, '一路彩虹', 1, 6001, 0, NULL, 29410, 73800, 1450870491, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (2, '财富到', 1, 6001, 1, NULL, 11100, 86399, 1450861780, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (3, '小板凳', 1, 6001, 1, NULL, 36000, 86399, 1450935562, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (4, '将军你好', 1, 6001, 1, NULL, 54000, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (5, '黄昏', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (6, '悲伤述说微笑', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (7, '纽扣', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (8, '停顿的约定', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (9, '骨子里的温柔', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (10, '留下微笑', 1, 0, 1, NULL, 72000, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (11, '未来的天空', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (12, '爱上你。不停顿', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (13, '原野', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (14, '阿宽', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (15, '从未止步', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (16, '堕落', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (17, '爱的华尔兹', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (18, '奋斗黑眼圈', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (19, '非洲难民你信不信', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (20, '故曰。', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (21, '为改变儿改变', 1, 6002, 1, NULL, 0, 86399, 1490778652, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (22, '天窗', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (23, '大学纷飞', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (24, '伤口撒盐', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (25, 'nuoyun', 1, 6002, 1, NULL, 0, 86399, 1495440241, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (26, '明天的日子今天准备', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (27, '摩登', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (28, '迷茫的青年', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (29, '默默', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (30, '没有你不行', 1, 6001, 1, NULL, 0, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (31, '没有剌的刺猬', 1, 6001, 1, NULL, 81005, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (32, '我自己想保护自己', 1, 6001, 1, NULL, 85082, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (33, '缘来是你', 1, 6001, 1, NULL, 56098, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (34, '执念', 1, 6001, 1, NULL, 48739, 86399, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (35, '逢场作戏', 1, 6001, 1, NULL, 51540, 85020, 1450949825, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (36, '流泪的美人鱼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (37, '麦麦开饭了', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (38, '流浪的法师', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (39, '没人如花', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (40, '闷嘴鱼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (41, '难得糊涂', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (42, '你不是我你不懂', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (43, '七步', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (44, '铅笔绘画的思念', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (45, '限量吧盟主', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (46, '傻傻的傻瓜', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (47, '顺发', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (48, '谁渲染了他的寂寞', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (49, '他的计划', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (50, '糖', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (51, '完蛋了', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (52, '天空不在蓝', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (53, '下一站等我', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (54, '伤心1999', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (55, '幸福的拾荒者', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (56, '血色古剑', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (57, '信', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (58, '阳', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (59, '酱油打打', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (60, '职场人生', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (61, '真永远', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (62, '湛蓝', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (63, '詹姆斯', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (64, '庄稼人家的孩子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (65, 'shine', 1, 6001, 1, NULL, 63660, 86399, 1453107650, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (66, '真的爱你', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (67, '好年华', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (68, '大海', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (69, '黄金法则', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (70, '花季', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (71, '似水流年', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (72, '十字街', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (73, '回眸一笑', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (74, '空白世界', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (75, '花荣', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (76, '怪咖', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (77, '地狱天堂', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (78, '那只是舆论', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (79, '半边天', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (80, '半指', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (81, '温柔沙', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (82, '海市蜃楼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (83, '信我就赚钱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (84, '大结局', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (85, '敲健写伤', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (86, '素颜', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (87, '霸气', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (88, '伊斯兰真主', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (89, '想拥有吗', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (90, '谁的王', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (91, '矜持', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (92, '为了谁', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (93, '哭泣', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (94, '小傻瓜', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (95, '凹凸曼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (96, '代表月', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (97, '亮消灭你', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (98, '忘记你是我', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (99, '最好的结果', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (100, '那些回忆', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (101, '白巧克', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (102, '对你的情', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (103, '无人替代', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (104, '男王', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (105, '笑着哭最', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (106, '幸福', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (107, '玉皇大帝', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (108, '甜言蜜语', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (109, '天荒地老', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (110, '让我快窒息', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (111, '无法自拔', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (112, '甜甜圈', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (113, '线人', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (114, '非主流', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (115, '耀眼的小伙', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (116, '背影狠落', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (117, '影子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (118, '谎言', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (119, '繁花落幕', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (120, '格式化过去', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (121, '老司机', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (122, '着永远的梦', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (123, '敌敌畏', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (124, '寂寞好了', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (125, '庸人自扰', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (126, '单身汉', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (127, '柔情', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (128, '牵强', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (129, '小绅士', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (130, '伤要继续', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (131, '我憧憬的', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (132, '并不是这样', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (133, '乱思绪', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (134, '期待', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (135, '这才真的可笑', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (136, '在爱里面真', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (137, '心都不能给', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (138, '学着洒脱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (139, '曾经', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (140, '不离', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (141, '配角', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (142, '空洞', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (143, '阿凡达', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (144, '隐忍', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (145, '是你么', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (146, '爱你的我', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (147, '情殇', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (148, '犹稽', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (149, '90后男人', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (150, '烟染暖', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (151, '幻想不可', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (152, '能的事情', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (153, '泡泡', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (154, '闪图燃', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (155, '一只香烟', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (156, '燃到指间', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (157, '只是我从', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (158, '没抽离过', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (159, '她彻夜未眠', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (160, '窒息的鱼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (161, '慢慢习惯', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (162, '残缺脉络', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (163, '低调', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (164, '冬天', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (165, 'Angel', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (166, '纠结', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (167, '那美好', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (168, '太温柔', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (169, '随意就好', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (170, '带刺', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (171, '褪色的回忆', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (172, '少年', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (173, '空白', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (174, '在等待', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (175, '优雅', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (176, '安子寒', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (177, '兔斯基', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (178, '两个人的痛', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (179, '黛玛', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (180, '虚伪的年代', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (181, '颓废', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (182, '拼命小青年', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (183, '非主牛', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (184, '雨过天晴', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (185, '裸胸男', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (186, '悲剧', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (187, '演绎', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (188, '听天由命', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (189, '空虚', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (190, '行者', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (191, '高姿态', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (192, '优雅姐。', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (193, '哥的高贵', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (194, '回首往事', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (195, '轻小雨', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (196, '雨中阳', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (197, '不要爱上我', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (198, '剧终', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (199, '野狐禅', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (200, '大太阳', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (201, 'DREAM', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (202, '怪怪', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (203, '阿斗', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (204, '无所谓', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (205, '枫叶', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (206, '可可乐乐', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (207, '刻骨铭心', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (208, '心安', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (209, '小王爷', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (210, '泡沫', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (211, 'Capslock', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (212, '情兽', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (213, '方舟子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (214, '疯子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (215, '井然有序', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (216, '客串', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (217, '浪漫红唇', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (218, '恋上猫的鱼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (219, '落叶', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (220, '落笔', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (221, '魔先生', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (222, '陌上花开', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (223, '若我遇见你', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (224, '流逝', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (225, '水星剑小贩', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (226, '糖果', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (227, '悟意', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (228, '相濡以沫', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (229, '幽默人生', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (230, '折翼天使', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (231, '止于终老', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (232, '自由飞翔', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (233, '阿木君', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (234, '静女棋书', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (235, '阳光奶茶', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (236, '闭关修炼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (237, '厚积薄发', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (238, '右手不弃', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (239, '小天', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (240, '糨糊', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (241, '自由人', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (242, '安仔', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (243, '闲庭信步', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (244, '安子夕阳', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (245, 'MR li', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (246, '神采飞扬', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (247, '沉睡的鱼儿', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (248, '臭美小王子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (249, '小糊涂仙', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (250, '仅剩的追忆', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (251, '水墨荷花', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (252, '新月摘星', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (253, '为你而来', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (254, '玩不起', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (255, '嘻嘻', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (256, '大当家', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (257, '查乐轩轩', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (258, '王的女人', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (259, 'SUN', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (260, '五月', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (261, '花开终需落', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (262, '漂流瓶', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (263, '纠结人生', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (264, '麦兜', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (265, '董太太', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (266, '火星人', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (267, '风雨无阻', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (268, '魔法师', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (269, '绿叶', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (270, '从前有座山', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (271, '小人物', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (272, '毛毛虫', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (273, '勿忘我', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (274, '三生醉', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (275, '美美的幸福', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (276, '时光安然', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (277, '乐乐', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (278, '车窗内', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (279, '顽石', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (280, '都别烦', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (281, '笨小孩', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (282, '素素', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (283, 'Nono', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (284, '逆流的鱼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (285, '棉花糖', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (286, '时间忘了', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (287, '夜行人', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (288, '一如既往', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (289, '欲望暴走', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (290, '执着', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (291, '游戏人生', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (292, '苍海', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (293, '藏海于心', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (294, '哈喽', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (295, '涵养', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (296, '加菲', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (297, '曲终人散', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (298, '太阳', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (299, '天使的眼泪', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (300, 'ENDING', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (301, '现实太假', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (302, '我爱猪猪猪', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (303, '情歌', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (304, '蓝心', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (305, '孤影', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (306, '简单的幸福', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (307, '双双', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (308, '四年太猖狂', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (309, '岁月不待人', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (310, '微微', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (311, '我们都一样', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (312, '香茶', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (313, '向日葵的微笑', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (314, '小贝', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (315, '小马邪风', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (316, '星星知我心', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (317, '丫丫', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (318, '一个人', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (319, '一夜凄凉', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (320, '吻你的额头', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (321, '瘾君子', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (322, '花开花落', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (323, '黎明', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (324, '长歌行', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (325, '木木', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (326, '手抖了一下', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (327, '秃头', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (328, '尘埃', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (329, '柔柔', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (330, '飞翔的魅力', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (331, '蓝色咖啡', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (332, '花絮', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (333, '天生一对', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (334, '半夏微凉', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (335, '格子控', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (336, '清华北大', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (337, '我的梦', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (338, '黑色幽默', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (339, '白色婚纱哦', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (340, '伤我你不佩', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (341, '也许', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (342, '习惯晴天', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (343, '执子之手', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (344, '晨光', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (345, '思念', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (346, '大雨治水', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (347, '缠绵', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (348, '3秒的情谊', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (349, '枫叶的追求', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (350, '橡皮搽不掉', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (351, '猜不透', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (352, '六毛', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (353, '鼓励自己', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (354, '花痴一个', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (355, 'SKY', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (356, '只有你', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (357, 'Crisp', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (358, '22号秋叶', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (359, '柚子', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (360, 'Sking', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (361, 'Autumn', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (362, '迷失', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (363, '下一站', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (364, '百善孝为先', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (365, '半梦半醒', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (366, '宝贝', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (367, '豹纹男', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (368, '备胎', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (369, '奔跑的狼', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (370, '变色龙', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (371, '波板糖', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (372, '冰儿', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (373, '彩云飘飘', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (374, '超哥', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (375, '炒个蛋炒饭', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (376, '超级大红豆', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (377, '超逸绝尘', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (378, '扯淡', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (379, '沉沦', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (380, '陈大爷', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (381, '沉鱼落雁', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (382, '橙子', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (383, '海洋', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (384, '道法自然', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (385, '飞扬', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (386, '大熊猫', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (387, '风势', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (388, '过去现在未来', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (389, '海贼', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (390, '黑夜不在黑', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (391, '想你的夜', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (392, '10年', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (393, '橘子红了', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (394, '涓涓溪水', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (395, '倔强的问候', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (396, '开心就好', 1, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (397, '慷慨哦', 0, 6002, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (400, '麦鬼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (401, '灵子小姐', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (402, '流浪诗人', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (403, '没没没心情', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (404, '梦想', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (405, '迷糊', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (406, '米虫', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (407, '随意随心', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (408, '美妞', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (409, '坦然', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (410, '桃子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (411, '天空', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (412, '天涯', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (413, '东东', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (414, '图图听话', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (415, '万里云', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (416, '为自己奋斗', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (417, '我想', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (418, '我要长高长大', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (419, '英姿飒爽', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (420, '影都', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (421, '永远在身边', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (422, '娱乐路人', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (423, '愿望', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (424, '月牙儿', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (425, '郁闷的悲伤', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (426, '无情的温柔', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (427, '张先生', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (428, '西欧', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (429, '逆势而上', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (430, '猪小佳', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (431, '主色调', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (432, '最美好的童年', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (433, '少年萌笑', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (434, '天使的微笑', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (435, '晨子太阳', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (436, '春意', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (437, '入戏太深', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (438, '将心比心', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (439, '缺席', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (440, '预习', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (441, '成败人生', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (442, '公主', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (443, '初见', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (444, '永不放弃自己', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (445, '没心没肝', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (446, '小K', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (447, '板栗', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (448, '历史已过', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (449, '在回首', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (450, '你是大混蛋', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (451, '夏天的风', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (452, '你记不记得', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (453, '那年夏天', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (454, '等待', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (455, '甜蜜蜜', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (456, '永生不变', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (457, '真心对真心', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (458, '在这个冬天', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (459, '糊里糊涂', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (460, '这样就好', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (461, '夜深人静', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (462, '喂你还好不', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (463, 'Baby', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (464, '芭比娃娃', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (465, '木头不懂爱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (466, '慵懒小时光', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (467, '傻呗', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (468, '独爱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (469, '碧瑶花开', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (470, '走自己的路', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (471, '小米', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (472, '爱谁谁', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (473, '冰雪', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (474, '奉还给你', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (475, '风信子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (476, '海晨子心', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (477, '命中无你', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (478, '平陵之爱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (479, '小齐齐', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (480, '做人真麻烦', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (481, '幸福在继续', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (482, '讲不出再见', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (483, '小强打不死', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (484, '故曰', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (485, '天很真', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (486, '我心孤独', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (487, '午夜追风', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (488, '萧然', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (489, '需要你', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (490, '水里的鱼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (491, '芝麻开门', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (492, '契约', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (493, '断桥', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (494, '泥猴', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (495, '邂逅', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (496, '离别渲染', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (497, '风的追求', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (498, '新新小姐', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (499, '淡忘', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (500, '不回头', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (501, '懒懒的阳光', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (502, '水果', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (503, '余生', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (504, '快乐男声', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (505, '前世界', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (506, '孜然', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (507, '铁血青春', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (508, '半条子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (509, '如光的日子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (510, '爱情像已尘封', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (511, '一阵风', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (512, '给你全部的爱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (513, '汉堡男孩', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (514, '独守那份寂寞', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (515, '啊哩', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (516, '爱在那一天', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (517, '八福临门', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (518, '艾菲', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (519, '爱恨纠结', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (520, '日久见人心', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (521, '爱后悔', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (522, '白杨树', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (523, '一杯茶', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (524, '奔跑的小鸡', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (525, '别瞎闹', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (526, '冰清玉洁', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (527, '不放弃', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (528, '不过如此', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (529, '财富自由', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (530, '不在乎的在乎', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (531, '残月', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (532, '成长就是这样', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (533, '超级大行星', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (534, '楚楚', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (535, '春天在哪里', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (536, '吹吹风', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (537, '慈心', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (538, '大猫', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (539, '大毛驴', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (540, '单单的忧伤', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (541, '大度看世界', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (542, '淡定', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (543, '淡忘了就好', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (544, '德式满', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (545, '淡雅', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (546, '灯光下的雨', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (547, '等待的幸福', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (548, '电影散场', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (549, '独舞人生', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (550, '独一无二', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (551, '多年以后', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (552, '凡世沉沦', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (553, '发哥', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (554, '放飞梦想', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (555, '放下咖啡', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (556, '丁丁', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (557, '二货', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (558, '奋斗', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (559, '奋斗小青年', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (560, '疯狂的猩猩', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (561, '锋芒毕露', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (562, '芙蓉啊', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (563, '浮生若水', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (564, '改变从心开始', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (565, '感觉', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (566, '隔壁悬崖', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (567, '隔夜茶', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (568, '果然', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (569, '行走蜗牛', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (570, '百事通', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (571, '草原', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (572, '我想去西藏', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (573, '好山好水', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (574, '艰难岁月', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (575, '简爱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (576, '佳佳佳佳', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (577, '睫毛弯弯', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (578, '终于等到你', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (579, '都在长大', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (580, '流失青春', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (581, '盼盼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (582, '朋友', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (583, '人生如梦', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (584, '人生百态', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (585, '让梦想起航', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (586, '过客', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (587, '平淡小生活', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (588, '琪琪', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (589, '仁兄啊', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (590, '沙之海', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (591, '傻得可以', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (592, '卡哇伊', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (593, '顺其自然', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (594, '我发誓', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (595, '我就是我', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (596, '忘忧草', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (597, '北极星', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (598, '我心飞扬', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (599, '微微风尚', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (600, '天一', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (601, '原来的我', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (602, '矮子不爱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (603, '爱过就好', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (604, '消失', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (605, '湘水', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (606, '有哈有哈', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (607, '一米阳光', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (608, '一人一行', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (609, '我想崛起', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (610, '一路向北', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (611, '夜游', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (612, '意境', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (613, '有生之年', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (614, '长空萧月', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (615, '爱的灵魂', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (616, '格式化', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (617, '鹏程天下', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (618, '不依不舍', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (619, '多啦A梦', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (620, '漫漫', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (621, '灿烂人生', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (622, '雪的天下', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (623, '简简单单', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (624, '晴天', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (625, '安夏', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (626, '三生', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (627, '冬意浓', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (628, '梦里知多少', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (629, '梦醒时分', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (630, '玉麒麟', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (631, '努力奋斗', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (632, '嗨。你好', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (633, '永不磨灭', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (634, '烽火连天', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (635, '心随风动', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (636, '低调做人', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (637, '爱在春天', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (638, '牵手追叙', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (639, '草莓牛奶', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (640, '码头', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (641, '萌猫猫', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (642, '蓦然回首', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (643, '静安沉恒', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (644, '牛熊天下', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (645, '天下之大', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (646, '大头人', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (647, '冰雨时代', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (648, '春风得意', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (649, '辛酸', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (650, '刺痛', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (651, '说好不分开', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (652, '爱你依旧', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (653, '厨师王子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (654, '好哥们', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (655, '快乐至上', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (656, '米奇', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (657, '5月的风', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (658, '小星', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (659, '蠢蠢欲动', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (660, '唯一的疼爱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (661, '小鱼儿', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (662, '从心开始', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (663, '借的范', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (664, '北极企鹅', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (665, '生活馆', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (666, '大自然', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (667, '朵朵', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (668, '24乔', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (669, '墨鱼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (670, '男人不难', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (671, '螃蟹', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (672, '曲曲', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (673, '若相惜', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (674, '水晶公主', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (675, '十指相扣', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (676, '所长嫁到', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (677, '时光', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (678, 'TING', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (679, '山上的春天', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (680, '他说', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (681, 'TOMORROW', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (682, '青春', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (683, '雷电', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (684, '舞动奇迹', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (685, '戏里戏外', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (686, '想念', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (687, '逍遥', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (688, '小白兔', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (689, '小凡', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (690, '切克闹', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (691, '一切只为你', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (692, '一鸣', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (693, '只在乎你', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (694, '猪猪先生', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (695, '转身遇见', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (696, '小芋头', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (697, '院长', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (698, '默然', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (699, '不够成熟', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (700, '红茶', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (701, '最佳听众', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (702, '向甜品投降', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (703, '星城', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (704, '信命不认命', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (705, '正在加载', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (706, '牵手约定', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (707, '回首不见变', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (708, '懵懂', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (709, '无限人生', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (710, '小猪', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (711, '百事可乐', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (712, '春暖花开', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (713, '老鼠的世界', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (714, '单调的我', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (715, '单薄一切', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (716, '肥沃的土狼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (717, '奋斗的男人', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (718, '风情月冷', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (719, '概念', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (720, '叶子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (721, '风清月冷', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (722, '风筝', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (723, '灰太狼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (724, '继续青春', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (725, '镜中人', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (726, '咖啡', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (727, 'KEN', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (728, 'KISSj', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (729, '假如没有', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (730, '卡卡', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (731, '客观', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (732, '快到碗里来', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (733, '天天见', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (734, '因为爱情', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (735, 'LILY', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (736, 'LINDA', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (737, '来自星星的你', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (738, '懒洋洋', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (739, '狼哥', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (740, '老k', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (741, '浪漫雪花', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (742, '乐淘淘', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (743, '冷冻的冰', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (744, '李白', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (745, '稳稳的幸福', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (746, '莉莉', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (747, '零点寂寞', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (748, '美人鱼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (749, '流云', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (750, '流浪汉', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (751, '路漫漫', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (752, 'ME TOO', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (753, 'MUM', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (754, '灵之舞', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (755, '舞蹈人生', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (756, '梅子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (757, '魅力天使', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (758, '蒙蒙', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (759, '苗苗', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (760, '蘑菇姐', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (761, '柠檬', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (762, '绿茶', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (763, '平常心', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (764, '蒲公英', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (765, '千里马', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (766, '巧克力', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (767, '勤奋的小青年', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (768, '秋天的风景', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (769, '如意', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (770, '盟主', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (771, '傻瓜', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (772, '踏雪寻梅', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (773, '糖糖', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (774, '坦诚', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (775, '涛哥', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (776, '陶快乐', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (777, '天天', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (778, '田田', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (779, '兔仔', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (780, '无言以对', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (781, '万马奔腾', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (782, '蓝天', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (783, '乡村黑夜', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (784, '相见恨晚', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (785, '潇洒走一回', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (786, '献媚', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (787, '小小鸟', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (788, '拾荒者', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (789, '扬帆起航', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (790, '夜色', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (791, '一刻钟', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (792, '叶梦', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (793, '夜很黑', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (794, '燕尾蝶', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (795, '打酱油', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (796, '雨夜', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (797, '缘分', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (798, '悦己', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (799, '云朵', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (800, '招财进宝', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (801, '张豆豆', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (802, '简约', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (803, '我要做庄稼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (804, '追梦者', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (805, '紫色心情', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (806, '转身离开', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (807, '潜力', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (808, '千里之外', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (809, '雪碧', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (810, '将军', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (811, '乖宝宝', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (812, '今生今世', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (813, '江左盟', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (814, '小情绪', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (815, '小骨', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (816, '梦中人', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (817, '小鬼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (818, '炎炎', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (819, '小新哥哥', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (820, '改变', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (821, '米兰', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (822, '无语', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (823, '冷暖自知', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (824, '别对我说ん', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (825, '也许，深爱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (826, '风华正茂亦如此', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (827, '谁肯谢幕繁华', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (828, '生于二十一世纪', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (829, '前不凸后不翘', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (830, '为何我不会懂、', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (831, '雨过天晴、', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (832, '裸胸，男', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (833, '羞涩的色。', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (834, '每天都会想你', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (835, '君灬残殇', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (836, '作妖呢，', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (837, '想象一下未来', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (838, '一场、悲剧。', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (839, '＿没有如果', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (840, '寂寞嫖客', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (841, '风雨雕花楼', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (842, '猥琐高傲', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (843, '罪莎', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (844, '浅浅的└回忆', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (845, '淡淡的┒思绪', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (846, '停止吧我的心', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (847, '暧昧小动作', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (848, '_坚★强', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (849, '或许太留恋.', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (850, '开始初始化', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (851, '对你只有想要', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (852, '苦涩占据内心', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (853, '别猜我心思', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (854, '时间旅行者', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (855, '你微笑时很美', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (856, '听那陶翠的歌声', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (857, '为你我可以抛弃所有', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (858, '海绵宝宝的の微笑', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (859, '俄是小傻瓜', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (860, '海绵离不开水。', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (861, '姐叫姿态', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (862, '回首遗忘瞬间', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (863, '克拉辣', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (864, '星星淌糖', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (865, 'COCO小矮', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (866, '赤~墨', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (867, '哈拉XIAO孩', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (868, '孑孓殇情', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (869, '大大大太阳', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (870, '周游列国', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (871, '呆头呆脑', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (872, '简简单单才是美', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (873, '亚洲', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (874, '退隐江湖，只求安逸', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (875, '轻扬嘴角', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (876, '雨恁王爷', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (877, '执着-当初誓言', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (878, 'Toby', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (879, '龙爷', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (880, '人生的目标最终就会实现', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (881, '午夜，醉情歌', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (882, '7仔王子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (883, 'KONG M', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (884, '听雨声', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (885, '旋律', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (886, '欲火重生（一哥）', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (887, '淡淡的海水', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (888, '愚爱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (889, 'Amor 小情兽', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (890, '看清所以看轻', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (891, '时间去哪儿了', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (892, '菠萝派', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (893, '不奢求', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (894, '穿拖鞋逛街', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (895, '方舟', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (896, 'Alan', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (897, '未来孩子他爹', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (898, '握着心说胃痛', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (899, '一只手颠覆世界', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (900, '樱花飘落一地', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (901, 'SUPER MAN', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (902, '走向阳光', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (903, '妮子爱笑', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (904, '8888H', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (905, '梦想家、稳稳', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (906, '仅有一颗心', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (907, '搁浅你的爱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (908, '小糊涂蛋', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (909, 'SAY bye', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (910, '别说。玩不起', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (911, 'BECAUSE OF u', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (912, '秀逗魔法师', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (913, '鹿', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (914, '心。', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (915, '努力成为汉子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (916, '小小人', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (917, '若本。', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (918, '平凡平淡平安', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (919, '一个人的生活', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (920, '正儿八经小青年', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (921, '有叮当', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (922, '呆呆小子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (923, '雾里看花', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (924, '开开心心，快快乐乐', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (925, '夏天的味道', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (926, '北极星的泪', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (927, '娜娜。', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (928, '梦幻幸福', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (929, '任性是我的态度', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (930, '三生醉红颜', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (931, '第27个字母', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (932, '直觉告诉我', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (933, '姑娘入我梦里', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (934, '幻想着一切', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (935, '我们的青春', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (936, '看雪的孩子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (937, '不多不少', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (938, '养乐不多', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (939, '商', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (940, '用行动来说爱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (941, '红颜无罪', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (942, '樱花路', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (943, '越过彼此', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (944, '冷月孤寂', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (945, '裙摆女王', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (946, '爱喝可乐的猫', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (947, '东北一棵树', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (948, '一米晴空', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (949, '那夜的樱花', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (950, '你用你温柔的笑', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (951, '女王天下', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (952, '我有我的模范', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (953, '我是太阳', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (954, 'WHO ARE U', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (955, '开始懂得', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (956, '断了的铉', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (957, '疯疯癫癫一个人', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (958, '静', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (959, '旅行的意义', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (960, '每天靠近梦想', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (961, '某天某时的某个黎明', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (962, '气质小南', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (963, '我的坚强我自己懂', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (964, '一个人一座城', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (965, '你的新我的心', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (966, '似水年华', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (967, '一个纯真的变态', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (968, '我们领本本', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (969, '奔放的荷尔蒙', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (970, '十一月', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (971, '岁月催人老', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (972, '定格在这一刻', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (973, '前缘划过', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (974, 'Xiaoshagua', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (975, '7个柚子多少钱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (976, '爱的下一站', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (977, '不二私学', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (978, '不堪回首', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (979, '不懂爱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (980, '不是大小姐', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (981, '不忘初心', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (982, '不逊', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (983, '丑的想整容', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (984, '弹琴是我独特的气质', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (985, '非洲大熊猫', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (986, '每个人都是幸福的', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (987, '那谁咱们恋爱吧', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (988, '牛奶不加糖', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (989, '农夫三圈', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (990, '努力才幸福', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (991, '暖暖的摩卡', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (992, '胖点的很自豪', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (993, '平安是福', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (994, '骑单车的小伙儿', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (995, '骑车逛超市】', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (996, '琴声悠悠', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (997, '亲爱的我爱你', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (998, '清水', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (999, '请叫我聪明人', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1000, '人本', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1001, '若即若离', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1002, '若水', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1003, '三毛令', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1004, '纱帽', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1005, '傻帽', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1006, '上善若水', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1007, '舍不得', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1008, '风度', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1009, '同你一起老', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1010, '圣经', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1011, '十三月', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1012, '使命', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1013, '世态炎凉我还是我', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1014, '谁明浪子子女', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1015, '太阳当空照', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1016, '谈什么别谈感情', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1017, '八戒', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1018, '桃子同学', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1019, '听你说情话', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1020, '我不乖我很坏', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1021, '我该相信谁', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1022, '我们的年代', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1023, '我是深海溺水', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1024, '赠我空欢喜一场', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1025, '雪', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1026, '骑蜗牛游世界', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1027, '洪福齐天', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1028, '未完待续', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1029, '天色倒影大海', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1030, '杭', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1031, '不敢奢望', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1032, '单纯的我', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1033, '彼岸花开', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1034, '飞龙在天', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1035, '洋洋的。、、', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1036, '完美品味', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1037, '出来混迟早得还', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1038, '我们一起成长', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1039, '可以不可以', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1040, '想牵你的手', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1041, '分开后的朋友', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1042, '时光机', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1043, '妖娆的丑小鸭', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1044, '不是天鹅。想变天鹅', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1045, '葡萄爱不爱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1046, '万物之间', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1047, '小啊欠打打', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1048, '怒放的生命', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1049, '虚假的承诺', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1050, '至尊红颜', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1051, '莫斯科没有眼泪', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1052, '脆弱的鼻子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1053, '单身久了会发疯', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1054, '独一无2', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1055, '给我一个微笑', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1056, '故事写到这', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1057, '国产的娃特坚强', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1058, '海带麻麻', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1059, '过了好久都会记得', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1060, '开错季节的玫瑰', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1061, '卡拉', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1062, '记忆的过客', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1063, '老底子', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1064, '理所当然', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1065, '玲珑心', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1066, '向日葵', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1067, '路', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1068, '乱了的年轻的心', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1069, '马上奋斗', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1070, '梦想未来', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1071, '走出懵懂', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1072, '咪咪', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1073, '抹茶想', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1074, '生活在继续', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1075, '张小贱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1076, '浪里淘金', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1077, '始终不够', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1078, '无聊的人生', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1079, '小星星想唱给你听', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1080, '黑你的优乐美', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1081, '顺势而行', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1082, '心碎', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1083, '你我一起幸福', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1084, '我吃不起茶叶蛋', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1085, '一秒决定成败', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1086, '无风的下雨天', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1087, '真情之恋', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1088, '留不住的他', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1089, '握不住的沙', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1090, '努力奋斗的菜鸟', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1091, '金玉良言', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1092, '呆猫', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1093, '两分钟', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1094, '再给我一分钟时间', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1095, '他说我想孤独患者', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1096, '涛', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1097, '我一直都在', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1098, '打豆豆', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1099, '如果没有如果', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1100, '哭是因为坚强不下去', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1101, '逆境更助成长', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1102, '女孩不哭', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1103, '青涩的微笑', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1104, '让我陪在你身边', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1105, '笑笑就好', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1106, '请叫我大叔', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1107, '表情出卖了你', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1108, '我一定是疯了', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1109, '爷爷我横看北京', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1110, '半夜唱曲', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1111, '展望未来', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1112, '野龙', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1113, '伤城', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1114, '霸占你的一生', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1115, '打不死蟑螂', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1116, '急速幻想', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1117, '渴望', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1118, '静若寒冰', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1119, '快乐888', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1120, '路要自己走', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1121, '聆听沉寂已久的心情', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1122, '快乐小小苏', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1123, 'MISS', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1124, '迷人小酒窝', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1125, '静静的温柔', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1126, '明朗', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1127, '陪你到世界的终结', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1128, '平安洪福', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1129, '青春无悔', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1130, '晴天娃娃', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1131, '穷不穷你自己知道', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1133, '一叶落知天下秋', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1134, '永恒的承诺', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1135, '有点小清新', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1136, '我想大声告诉你', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1137, '娟', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1138, '守得云开见月明', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1139, '正儿八经的恋爱', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1140, '啊猪', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1141, '爱你的每一时间', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1142, '救赎', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1143, '我记得我爱过', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1144, '咖啡加糖', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1145, '凯', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1146, '快乐天天见', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1147, '伤', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1149, '零', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1150, '抓不住的流沙', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1151, '雪碧有点味', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);
INSERT INTO `env_room_bot` VALUES (1152, '优柔若伤', 1, 6001, 1, NULL, 0, 86399, 1464530070, '1,2,3,4,5,6,7', 1, 0, 0);

-- ----------------------------
-- Table structure for env_room_carousel
-- ----------------------------
DROP TABLE IF EXISTS `env_room_carousel`;
CREATE TABLE `env_room_carousel`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `room_sn` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '房间号',
  `state` tinyint(3) UNSIGNED NULL DEFAULT 1 COMMENT '是否显示轮播讯息',
  `content` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '内容 json数组',
  `interval` int(10) UNSIGNED NULL DEFAULT 300 COMMENT '显示时间间隔秒',
  `method` tinyint(3) UNSIGNED NULL DEFAULT 3 COMMENT '显示方式',
  `status` tinyint(4) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `roomid`(`room_sn`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 44 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '輪播訊息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_room_carousel
-- ----------------------------
INSERT INTO `env_room_carousel` VALUES (1, 6001, 1, '[\"欢迎进入老司机狼友群，在这里没有任何束缚。您可以畅言您的六合心水，时时彩计划。祝您玩的愉快！\",\"注册可以领红包哦~\",\"更多聊天室尽在聊天群\",\"秋名山展示网 chat.shang.asia\"]', 180, 1, 1, 0, 0);
INSERT INTO `env_room_carousel` VALUES (2, 6002, 1, '[\"直播间直播间欢迎你\"]', 180, 3, 1, 0, 0);

-- ----------------------------
-- Table structure for env_room_chat
-- ----------------------------
DROP TABLE IF EXISTS `env_room_chat`;
CREATE TABLE `env_room_chat`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `room_sn` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '房間號 sn',
  `user_group_id` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '用戶組號 group_id',
  `user_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '' COMMENT '發話用戶 id 含遊客',
  `user_nickname` varchar(32) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '' COMMENT '發話用戶名稱',
  `target_user_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '' COMMENT '受話用戶 id 含遊客及全體',
  `target_user_nickname` varchar(32) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '' COMMENT '受話用戶名稱',
  `private` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT 'flase' COMMENT '私聊標記',
  `style` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '發話樣式',
  `msg` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '內容',
  `mtime` int(11) UNSIGNED NULL DEFAULT 0 COMMENT '?發話時間',
  `type` tinyint(1) UNSIGNED NULL DEFAULT 0 COMMENT '0公話 4私聊',
  `ip` varchar(32) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '',
  `state` tinyint(1) UNSIGNED NULL DEFAULT 0 COMMENT '审该標記 0完成 1待审',
  `device` varchar(32) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '' COMMENT '裝置類型 ios android',
  `msgid` varchar(32) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '' COMMENT 'uuid',
  `status` tinyint(4) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `type`(`type`) USING BTREE,
  INDEX `state`(`state`) USING BTREE,
  INDEX `uid`(`user_id`) USING BTREE,
  INDEX `tuid`(`target_user_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 11218 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_room_chat
-- ----------------------------
INSERT INTO `env_room_chat` VALUES (10658, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告', 1503546532, 2, '192.168.0.101', 1, '', '6b0b7e59', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10659, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告置顶公告', 1503546566, 2, '192.168.0.101', 1, '', '2e6ee7f8', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10660, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '置顶公告1', 1503555438, 2, '192.168.0.101', 1, '', 'ab6f7f3a', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10661, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '置顶公告1 置顶公告2 置顶公告3 置顶公告4 置顶公告5 置顶公告6 置顶公告7 置顶公告8 置顶公告9 置顶公告10 置顶公告11 置顶公告11 置顶公告13', 1503555506, 2, '192.168.0.101', 0, '', 'c0c4d29d', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10849, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '欢迎来到时时彩彩票计划交流直播室', 1504006266, 2, '60.216.218.112', 0, '', '6a49d26a', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10850, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '欢迎来到时时彩彩票计划交流直播室', 1504006275, 3, '60.216.218.112', 0, '', '624121e9', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10851, 6001, 0, 'x095F7CE4', '游客095F7CE4', 'ALL', '大家', 'false', '', '123', 1504339192, 0, '223.146.14.251', 0, '', 'f7195010', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10852, 6001, 0, 'x095F7CE4', '游客095F7CE4', 'ALL', '大家', 'false', '', '&lt;img src=&quot;/room/face/pic/angrya_thumb.gif&quot; onresizestart=&quot;return false&quot; contenteditable=&quot;false&quot;&gt;', 1504339479, 0, '223.146.14.251', 0, '', 'c77fa44f', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10853, 6001, 0, 'x095F7CE4', '游客095F7CE4', 'ALL', '大家', 'false', '', '123', 1504339676, 0, '223.146.14.251', 0, '', 'a2f75e9d', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10854, 6001, 0, 'x095F7CE4', '游客095F7CE4', 'ALL', '大家', 'false', '', '123123', 1504339882, 0, '223.146.14.251', 0, '', '393fd870', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10855, 6001, 0, 'x095F7CE4', '游客095F7CE4', 'ALL', '大家', 'false', '', '123', 1504339914, 0, '223.146.14.251', 0, '', '3ef32ea5', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10856, 6001, 0, 'x095F7CE4', '游客095F7CE4', 'ALL', '大家', 'false', '', '222', 1504339933, 0, '223.146.14.251', 0, '', '732e63a3', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10857, 6001, 0, 'x095F7CE4', '游客095F7CE4', 'ALL', '大家', 'false', '', '123', 1504339975, 0, '223.146.14.251', 0, '', '33ab8de2', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10858, 6001, 4, 'plan', '机器人', 'ALL', '大家', 'false', '1504340036', '北京PK拾<br />==============================<br />320-322期 聚盈冠军【05 07 08 09】322期 中<br />323-325期 聚盈冠军【01 06 07 08】323期 中<br />324-326期 聚盈冠军【02 05 07 09】325期 等开<br />------------------------------<br />320-322期 聚盈亚军大小【大】322期 挂<br />323-325期 聚盈亚军大小【小】323期 中<br />324-326期 聚盈亚军大小【大】325期 等开<br />------------------------------<br />321-323期 聚盈季军单双【双】3121期 中<br />322-324期 聚盈季军单双【单】322期 中<br />323-325期 聚盈季军单双【双】325期 等开<br />==============================<br />第 634324 期开奖号码：04 01 03 06 05 08 02 09 10 07<br />==============================<br />善意提醒：小心参考，理性投资<br />发布时间：2017-08-14 22:27:22<br />', 1504340040, 0, '223.146.14.251', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10859, 6001, 4, 'plan', '机器人', 'ALL', '大家', 'false', '1504340090', '1', 1504340093, 0, '223.146.14.251', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10863, 6001, 1, '3452', 'xiao10000', 'ALL', '大家', 'false', 'font-size:13px;', '123/11', 1506407836, 0, '183.251.91.185', 0, 'ios', '25c69070', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10864, 6001, 1, '3452', 'xiao10000', 'ALL', '大家', 'false', 'font-size:13px;', '12543/5673/10', 1506407859, 0, '183.251.91.185', 0, 'ios', 'bb97584c', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10865, 6001, 0, 'x093F045B', '游客093F045B', 'ALL', '大家', 'false', '', '123', 1506450399, 0, '115.216.98.47', 0, '', 'f9afa454', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10866, 6001, 0, 'x093E4BC9', '游客093E4BC9', 'ALL', '大家', 'false', '', '春树暮云', 1506522668, 0, '171.15.62.237', 0, '', '379a85f4', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10867, 6001, 0, 'x093E4BC9', '游客093E4BC9', 'ALL', '大家', 'false', '', '魂牵梦萦', 1506522683, 0, '171.15.62.237', 0, '', '13076a2c', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10868, 6001, 0, 'x09DA4CAB', '游客09DA4CAB', 'ALL', '大家', 'false', '', '啊', 1506559381, 0, '1.197.45.62', 0, '', '15e89363', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10869, 6001, 0, 'x0946A161', '游客0946A161', 'ALL', '大家', 'false', 'font-size:13px;', '你好', 1506596549, 0, '202.137.156.95', 0, 'android', 'a38868dc', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10870, 6001, 0, 'x092B64BD', '游客092B64BD', 'ALL', '大家', 'false', 'font-size:13px;', '8737。ㄛ', 1506598321, 0, '180.217.230.117', 0, 'ios', '406eba46', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10862, 6001, 1, '3452', 'xiao10000', 'ALL', '大家', 'false', 'font-size:13px;', '????', 1506397428, 0, '183.251.91.185', 0, 'ios', '7bc37a56', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10871, 6001, 0, 'x092B64BD', '游客092B64BD', 'ALL', '大家', 'false', 'font-size:13px;', 'Djdxixjcjc', 1506598365, 0, '180.217.230.117', 0, 'ios', '21bcfdd0', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10872, 6001, 0, 'x093917C7', '游客093917C7', 'ALL', '大家', 'false', 'font-size:13px;', '??', 1506612243, 0, '101.139.185.167', 0, 'ios', '62d260ae', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10873, 92851609, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '111', 1516772737, 0, '0.0.0.0', 0, '', 'ca0605ad', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10874, 92851609, 0, 'x0173B77D', '游客0173B77D', 'ALL', '大家', 'false', '', '1111', 1516772749, 0, '0.0.0.0', 0, '', '00469fb2', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10875, 6001, 0, 'x0173B77D', '游客0173B77D', 'ALL', '大家', 'false', '', '11111', 1516772759, 0, '0.0.0.0', 0, '', '694d3ef0', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10876, 92851609, 0, 'x0173B77D', '游客0173B77D', 'ALL', '大家', 'false', '', '22222', 1516772768, 0, '0.0.0.0', 0, '', '76e1df21', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10877, 6001, 0, 'x0173B77D', '游客0173B77D', 'ALL', '大家', 'false', '', '&lt;img src=&quot;/room/face/pic/zhh_thumb.gif&quot; onresizestart=&quot;return false&quot; contenteditable=&quot;false&quot;&gt;', 1516776788, 0, '0.0.0.0', 0, '', '573cc4b1', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10878, 6001, 0, 'x0173B77D', '游客0173B77D', 'ALL', 'ALL', 'false', 'appsend', '&lt;img src=&quot;/room/face/colorbar/zs.gif&quot;&gt;', 1516776794, 0, '0.0.0.0', 0, '', '92e3ab88', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10879, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '壹捌捌直播室演示站欢迎您', 1516781379, 0, '0.0.0.0', 0, '', '71e03eeb', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10880, 6001, 1, '3454', '壹捌捌源码网', 'ALL', '大家', 'false', '', '111', 1516949283, 0, '0.0.0.0', 0, '', '2a705643', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10881, 6001, 1, '3454', '壹捌捌源码网', 'Sendredbag', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;content-detail&quot; moneygiftid=&quot;112&quot;&gt;&lt;div class=&quot;redbag-top&quot; title=&quot;恭喜发财,大吉大利！&quot; adminname=&quot;&quot; isrobot=&quot;0&quot; &gt;&lt;div class=&quot;fl&quot;&gt;&lt;img src=&quot;/template/room/images/hongbao.png&quot; style=&quot;margin-top: 3px;&quot;&gt;&lt;/div&gt;&lt;div class=&quot;fl ml10&quot; style=&quot;color:#fff;&quot;&gt;&lt;p style=&quot;font-weight:bold;margin-bottom:4px;color:#f30;font-size:14px;&quot;&gt;恭喜发财,大吉大利！&lt;/p&gt;领取红包&lt;/div&gt;&lt;/div&gt;&lt;div style=&quot;padding:3px 10px;&quot;&gt;直播室红包&lt;/div&gt;&lt;/div&gt;', 1516949531, 0, '0.0.0.0', 0, '', '96ef8c93', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10882, 6001, 1, '3454', '壹捌捌源码网', 'hongbao', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;message-wrap&quot;&gt;&lt;div class=&quot;redbag-info1&quot;&gt;&lt;p style=&quot;color:#333;&quot;&gt;壹捌捌源码网 领取了 &lt;span style=&quot;color:red;&quot;&gt;壹捌捌源码网&lt;/span&gt; 的红包获得 &lt;span style=&quot;color:red;&quot;&gt;5.99元&lt;/span&gt;&lt;/p&gt;&lt;/div&gt;&lt;div class=&quot;clear&quot;&gt;&lt;/div&gt;&lt;/div&gt;', 1516949533, 0, '0.0.0.0', 0, '', '883a0a86', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10883, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '111', 1517014844, 0, '0.0.0.0', 0, '', '826d78f8', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10884, 6001, 1, '3454', '壹捌捌源码网', 'ALL', '大家', 'false', '', '2222', 1517014876, 0, '0.0.0.0', 0, '', '1cddada9', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10885, 6001, 1, '3454', '壹捌捌源码网', 'ALL', '大家', 'false', '', '3333', 1517014888, 0, '0.0.0.0', 0, '', '7b5ce12a', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10886, 6001, 1, '3454', '壹捌捌源码网', 'ALL', '大家', 'false', '', '111111111111111', 1517014895, 0, '0.0.0.0', 0, '', '2f7fbbc3', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10887, 6001, 1, '3454', '壹捌捌源码网', 'ALL', '大家', 'false', '', '11', 1517015062, 0, '0.0.0.0', 0, '', 'f2262f54', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10888, 6001, 1, '3454', '壹捌捌源码网', 'ALL', '大家', 'false', '', '1', 1517027032, 0, '0.0.0.0', 0, '', 'fb28f77e', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10889, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '111', 1517027573, 0, '0.0.0.0', 0, '', 'c9416f67', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10890, 6001, 2, '1', '系统管理员', 'x_r1185', '悲伤述说微笑', 'false', '', '11', 1517030196, 0, '0.0.0.0', 0, '', 'd89ed078', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10891, 6001, 1, '3454', '壹捌捌源码网', 'ALL', '大家', 'false', '', '11', 1517030724, 0, '0.0.0.0', 0, '', '836bdc02', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10892, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '111', 1517030739, 0, '0.0.0.0', 0, '', 'bf54a2d6', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10893, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '11', 1517031064, 0, '0.0.0.0', 0, '', '638d37b0', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10894, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '11111', 1517031086, 0, '0.0.0.0', 0, '', '01938a6f', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10895, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '111', 1517031396, 0, '0.0.0.0', 1, '', '8fce1092', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10896, 6001, 1, '3454', '壹捌捌源码网', 'ALL', '大家', 'false', '', '11', 1517034553, 0, '0.0.0.0', 0, '', '14d15802', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10897, 6001, 1, '3454', '壹捌捌源码网', 'ALL', '大家', 'false', '', '2222', 1517034669, 0, '0.0.0.0', 0, '', '46508bb8', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10898, 6001, 2, '1', '系统管理员', 'x_r1180', '抓不住的流沙', 'false', '', '3333', 1517034676, 0, '0.0.0.0', 0, '', 'e5ac7562', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10899, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '111', 1517034798, 0, '0.0.0.0', 0, '', 'bf2e2bc1', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10900, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '1111', 1517035124, 0, '0.0.0.0', 0, '', 'efe0faa3', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10901, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '1111', 1517035127, 0, '0.0.0.0', 0, '', '61ab224c', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10902, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '2222', 1517035136, 0, '0.0.0.0', 0, '', '619502c5', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10903, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '22222', 1517035146, 0, '0.0.0.0', 0, '', '8ad12e8c', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10904, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '33333', 1517035183, 0, '0.0.0.0', 0, '', '58434ccf', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10905, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '3333333', 1517035207, 0, '0.0.0.0', 0, '', 'e7e9aa3d', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10906, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '444444', 1517035293, 0, '0.0.0.0', 0, '', '630c9e7c', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10907, 6001, 1, '3454', '壹捌捌源码网', 'ALL', '大家', 'false', '', '555555', 1517035323, 0, '0.0.0.0', 0, '', '32cd5d3e', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10908, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '66666', 1517035476, 0, '0.0.0.0', 0, '', '73e45969', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10909, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '7777', 1517035548, 0, '0.0.0.0', 0, '', '4c118a77', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10910, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '33333', 1517035585, 0, '0.0.0.0', 0, '', 'b460bc0d', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10911, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '1111', 1517035709, 0, '0.0.0.0', 0, '', 'fade6448', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10912, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '22222', 1517035951, 0, '0.0.0.0', 0, '', 'd9513543', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10913, 6001, 1, '3454', '壹捌捌源码网', 'x_r1184', '黄昏', 'false', '', '11', 1517037907, 0, '0.0.0.0', 0, '', '7610edca', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10914, 6001, 1, '3454', '壹捌捌源码网', 'x_r1181', '雪碧有点味', 'false', '', '22', 1517037943, 0, '0.0.0.0', 0, '', '7449b516', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10915, 6001, 1, '3454', '壹捌捌源码网', 'ALL', '大家', 'false', '', '11111', 1517038175, 0, '0.0.0.0', 0, '', 'd1fe763d', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10916, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '333', 1517038529, 0, '0.0.0.0', 0, '', 'a1062f0a', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10917, 6001, 0, 'x0134A1FB', '游客0134A1FB', 'ALL', '大家', 'false', 'font-size:13px;', '111', 1517042511, 0, '0.0.0.0', 0, 'android', '7b4bfb7f', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10918, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '555', 1521686464, 0, '0.0.0.0', 0, '', 'f45c9874', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10919, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', 'ooooo', 1521687587, 0, '0.0.0.0', 0, '', '0b82fb9d', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10920, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '8888', 1521687889, 0, '0.0.0.0', 0, '', 'cb2a054e', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10921, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '555', 1521688204, 0, '0.0.0.0', 0, '', '317b6433', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10922, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '66666', 1521688493, 0, '0.0.0.0', 0, '', '964f407e', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10923, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', 'iiiiiii', 1521688505, 0, '0.0.0.0', 0, '', 'da9b2d5b', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10924, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '666', 1521688552, 0, '0.0.0.0', 0, '', 'b7f3747e', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10925, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', 'yyyy', 1521689039, 0, '0.0.0.0', 0, '', '663ce05a', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10926, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '6666', 1521689098, 0, '0.0.0.0', 0, '', 'e96ee4ab', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10927, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '7777', 1521689145, 0, '0.0.0.0', 0, '', '96f0399e', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10928, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '6666', 1521689200, 0, '0.0.0.0', 0, '', '55c5251a', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10929, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', 'ooo', 1521689304, 0, '0.0.0.0', 0, '', '62f8079c', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10930, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '7777', 1521689421, 0, '0.0.0.0', 0, '', '753c8cff', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10931, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '8888', 1521689435, 0, '0.0.0.0', 0, '', 'cd4950b3', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10932, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '444', 1521689581, 0, '0.0.0.0', 0, '', '69892852', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10933, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '888', 1521689617, 0, '0.0.0.0', 0, '', 'ee3cb90e', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10934, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '999', 1521689640, 0, '0.0.0.0', 0, '', 'd35ddd2d', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10935, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', 'ooo', 1521689663, 0, '0.0.0.0', 0, '', '8e6fecff', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10936, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', 'uuu', 1521689730, 0, '0.0.0.0', 0, '', '061e7ef2', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10937, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '00', 1521689752, 0, '0.0.0.0', 0, '', 'd8d93eb9', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10938, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', 'pp', 1521689780, 0, '0.0.0.0', 0, '', 'e6d29f6a', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10939, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', 'ooo', 1521689810, 0, '0.0.0.0', 0, '', 'c18c1c07', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10940, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '888', 1521689942, 0, '0.0.0.0', 0, '', '4267844b', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10941, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '88', 1521690239, 0, '0.0.0.0', 0, '', '42b2340a', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10942, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '666', 1521690321, 0, '0.0.0.0', 0, '', '66c0b214', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10943, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '777', 1521690423, 0, '0.0.0.0', 0, '', '0688e9df', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10944, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '666', 1521690447, 0, '0.0.0.0', 0, '', 'eb3d5cf6', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10945, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', 'uu', 1521690592, 0, '0.0.0.0', 0, '', 'affb441b', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10946, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '666', 1521690710, 0, '0.0.0.0', 0, '', '1501985b', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10947, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '777', 1521690863, 0, '0.0.0.0', 0, '', 'ff19c43e', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10948, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '888', 1521691076, 0, '0.0.0.0', 0, '', 'bcd3e8b8', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10949, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '000', 1521695535, 0, '0.0.0.0', 0, '', 'e916e0dc', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10950, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '777', 1521696666, 0, '0.0.0.0', 0, '', '8962c6b3', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10951, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '666', 1521697167, 0, '0.0.0.0', 0, '', 'e5795e95', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10952, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '5555', 1521697544, 0, '0.0.0.0', 0, '', 'b33f3d78', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10953, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', 'ooo', 1521697865, 0, '0.0.0.0', 0, '', '3d240a54', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10954, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', '888', 1521697974, 0, '0.0.0.0', 0, '', '3df2ebc0', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10955, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', 'oo', 1521698033, 0, '0.0.0.0', 0, '', '844e5483', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10956, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', 'yyy', 1521698134, 0, '0.0.0.0', 0, '', 'ddfe8d5d', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10957, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', 'uu', 1521698153, 0, '0.0.0.0', 0, '', '89f8945a', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10958, 6001, 0, 'x01EFBAF5', '游客01EFBAF5', 'ALL', '大家', 'false', '', 'hhh', 1521698206, 0, '0.0.0.0', 0, '', '18030155', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10959, 6001, 1, '3454', '壹捌捌源码网', 'ALL', 'ALL', 'false', 'appsend', '&lt;img src=&quot;/room/face/pic/s1.gif&quot;&gt;&lt;img src=&quot;/room/face/pic/s1.gif&quot;&gt;&lt;img src=&quot;/room/face/pic/s6.gif&quot;&gt;&lt;img src=&quot;/room/face/pic/s6.gif&quot;&gt;&lt;img src=&quot;/room/face/pic/geili_thumb.gif&quot;&gt;&lt;img src=&quot;/room/face/pic/geili_thumb.gif&quot;&gt;&lt;img src=&quot;/room/face/pic/s0.gif&quot;&gt;&lt;img src=&quot;/room/face/pic/s0.gif&quot;&gt;', 1521698233, 0, '0.0.0.0', 0, '', 'de6e98e9', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10960, 6001, 1, '3454', '壹捌捌源码网', 'Sendredbag', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;content-detail&quot; moneygiftid=&quot;113&quot;&gt;&lt;div class=&quot;redbag-top&quot; title=&quot;恭喜发财,大吉大利！&quot; adminname=&quot;&quot; isrobot=&quot;0&quot; &gt;&lt;div class=&quot;fl&quot;&gt;&lt;img src=&quot;/images/hongbao.png&quot; style=&quot;margin-top: 3px;&quot;&gt;&lt;/div&gt;&lt;div class=&quot;fl ml10&quot; style=&quot;color:#fff;&quot;&gt;&lt;p style=&quot;font-weight:bold;margin-bottom:4px;color:#f30;font-size:14px;&quot;&gt;恭喜发财,大吉大利！&lt;/p&gt;领取红包&lt;/div&gt;&lt;/div&gt;&lt;div style=&quot;padding:3px 10px;&quot;&gt;直播室红包&lt;/div&gt;&lt;/div&gt;', 1521698266, 0, '0.0.0.0', 0, '', '59fe70a6', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10961, 6001, 1, '3454', '壹捌捌源码网', 'hongbao', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;message-wrap&quot;&gt;&lt;div class=&quot;redbag-info1&quot;&gt;&lt;p style=&quot;color:#333;&quot;&gt;壹捌捌源码网 领取了 &lt;span style=&quot;color:red;&quot;&gt;壹捌捌源码网&lt;/span&gt; 的红包获得 &lt;span style=&quot;color:red;&quot;&gt;2.2元&lt;/span&gt;&lt;/p&gt;&lt;/div&gt;&lt;div class=&quot;clear&quot;&gt;&lt;/div&gt;&lt;/div&gt;', 1521698269, 0, '0.0.0.0', 0, '', 'e48a7b08', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10962, 6001, 0, 'x0134A1FB', '游客0134A1FB', 'ALL', '大家', 'false', '', 'jjj', 1521698518, 0, '0.0.0.0', 0, '', '05dbfb6c', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10963, 6001, 0, 'x0134A1FB', '游客0134A1FB', 'ALL', '大家', 'false', 'font-size:13px;', 'yyy', 1521698684, 0, '0.0.0.0', 0, 'android', '817b6747', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10964, 6001, 1, '3454', '壹捌捌源码网', 'ALL', '大家', 'false', '', 'Uu', 1521698930, 0, '0.0.0.0', 0, '', '19ba52a1', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10965, 6001, 1, '3454', '壹捌捌源码网', 'ALL', '大家', 'false', '', '7777', 1521699463, 0, '0.0.0.0', 0, '', 'c3045a0c', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10966, 6001, 1, '3454', '壹捌捌源码网', 'ALL', '大家', 'false', '', 'UUu', 1521699596, 0, '0.0.0.0', 0, '', 'a5b946fa', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10967, 6001, 1, '3454', '壹捌捌源码网', 'ALL', '大家', 'false', '', '77', 1521700075, 0, '0.0.0.0', 0, '', '6d333086', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10968, 6001, 0, 'x067F712B', '游客067F712B', 'ALL', '大家', 'false', '', '123', 1528221276, 0, '114.33.111.36', 0, '', '38ebb6b3', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10969, 6001, 0, 'x0621F72E', '游客0621F72E', 'ALL', '大家', 'false', '', '88', 1528221308, 0, '114.33.111.36', 0, '', 'ec0d0320', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10970, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '11', 1528269335, 0, '115.198.251.133', 0, '', '2775398d', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10971, 6001, 0, 'x0621F72E', '游客0621F72E', 'ALL', '大家', 'false', '', '&lt;img src=&quot;/room/face/pic/sb_thumb.gif&quot; onresizestart=&quot;return false&quot; contenteditable=&quot;false&quot;&gt;', 1528302409, 0, '114.33.111.36', 0, '', 'c38af1ce', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10972, 6001, 2, '1', '系统管理员', 'Sendredbag', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;content-detail&quot; moneygiftid=&quot;114&quot;&gt;&lt;div class=&quot;redbag-top&quot; title=&quot;恭喜发财,大吉大利！&quot; adminname=&quot;&quot; isrobot=&quot;0&quot; &gt;&lt;div class=&quot;fl&quot;&gt;&lt;img src=&quot;/images/hongbao.png&quot; style=&quot;margin-top: 3px;&quot;&gt;&lt;/div&gt;&lt;div class=&quot;fl ml10&quot; style=&quot;color:#fff;&quot;&gt;&lt;p style=&quot;font-weight:bold;margin-bottom:4px;color:#f30;font-size:14px;&quot;&gt;恭喜发财,大吉大利！&lt;/p&gt;领取红包&lt;/div&gt;&lt;/div&gt;&lt;div style=&quot;padding:3px 10px;&quot;&gt;直播室红包&lt;/div&gt;&lt;/div&gt;', 1528359601, 0, '114.33.111.36', 0, '', '815a36c7', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10973, 6001, 2, '1', '系统管理员', 'hongbao', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;message-wrap&quot;&gt;&lt;div class=&quot;redbag-info1&quot;&gt;&lt;p style=&quot;color:#333;&quot;&gt;系统管理员 领取了 &lt;span style=&quot;color:red;&quot;&gt;系统管理员&lt;/span&gt; 的红包获得 &lt;span style=&quot;color:red;&quot;&gt;0.75元&lt;/span&gt;&lt;/p&gt;&lt;/div&gt;&lt;div class=&quot;clear&quot;&gt;&lt;/div&gt;&lt;/div&gt;', 1528359690, 0, '114.33.111.36', 0, '', '0f413289', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10974, 6001, 3, '3345', '计划-客服', 'ALL', '大家', 'false', '', '自已嚇自已', 1528445889, 0, '114.33.111.36', 0, '', 'c534db17', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10975, 6001, 0, 'x06769AFB', '游客06769AFB', 'ALL', '大家', 'false', '', '1', 1528449357, 0, '125.122.242.51', 0, '', 'ad00c884', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10976, 6001, 0, 'x06769AFB', '游客06769AFB', 'ALL', '大家', 'false', '', '123123123', 1528449764, 0, '125.122.242.51', 0, '', 'bedf2403', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10977, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '1', 1528450086, 0, '125.122.242.51', 0, '', 'bc17b642', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10978, 6001, 2, '1', '系统管理员', 'x_r1186', '纽扣', 'false', '', '1', 1528450094, 0, '125.122.242.51', 0, '', '4564bf79', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10979, 6001, 3, '3345', '计划-客服', 'hongbao', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;message-wrap&quot;&gt;&lt;div class=&quot;redbag-info1&quot;&gt;&lt;p style=&quot;color:#333;&quot;&gt;计划-客服 领取了 &lt;span style=&quot;color:red;&quot;&gt;系统管理员&lt;/span&gt; 的红包获得 &lt;span style=&quot;color:red;&quot;&gt;0.57元&lt;/span&gt;&lt;/p&gt;&lt;/div&gt;&lt;div class=&quot;clear&quot;&gt;&lt;/div&gt;&lt;/div&gt;', 1528450512, 0, '114.33.111.36', 0, '', 'dc552796', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10980, 6001, 0, 'x06769AFB', '游客06769AFB', 'ALL', '大家', 'false', '', '1', 1528451132, 0, '125.122.242.51', 0, '', '629cb85c', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10981, 6001, 0, 'x06769AFB', '游客06769AFB', 'ALL', '大家', 'false', '', '123123', 1528451188, 0, '125.122.242.51', 0, '', '5ee716af', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10982, 6001, 0, 'x06769AFB', '游客06769AFB', 'ALL', '大家', 'false', '', '2', 1528451307, 0, '125.122.242.51', 0, '', '6b27a0f6', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10983, 6001, 0, 'x06938E40', '游客06938E40', 'ALL', '大家', 'false', '', 'jjjjj', 1528451441, 0, '125.122.242.51', 0, '', '8576e7b1', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10984, 6001, 3, '3345', '计划-客服', 'x06938E40', '游客06938E40', 'true', '', '123', 1528451649, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10985, 6001, 3, '3345', '计划-客服', 'x068FBADD', '游客068FBADD', 'true', '', '123', 1528451659, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10986, 6001, 3, '3345', '计划-客服', 'x068FBADD', '游客068FBADD', 'true', '', '123', 1528451663, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10987, 6001, 3, '3345', '计划-客服', 'x06769AFB', '游客06769AFB', 'true', '', '123', 1528451666, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10988, 6001, 3, '3345', '计划-客服', 'ALL', '大家', 'false', '', '&lt;img src=&quot;/upload/upfile/day_180608/201806081804146083.gif&quot; style=&quot;width:88px;&quot; alt=&quot;点击看大图&quot; title=&quot;点击看大图&quot;&gt;', 1528452275, 0, '114.33.111.36', 0, '', '3b51019f', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10989, 6001, 0, 'x06769AFB', '游客06769AFB', 'ALL', '大家', 'false', '', '212', 1528452285, 0, '38.141.44.99', 0, '', '9bf6233b', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10990, 6001, 3, '3345', '计划-客服', 'ALL', '大家', 'false', '', '我看有 video 的資料夾 但沒看到怎麼上傳視頻', 1528452320, 0, '114.33.111.36', 0, '', 'e249f6cc', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10991, 6001, 3, '3345', '计划-客服', 'ALL', 'ALL', 'false', 'appsend', '&lt;img src=&quot;/room/face/colorbar/dyg.gif&quot;&gt;', 1528452339, 0, '114.33.111.36', 0, '', 'da46f747', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10992, 6001, 0, 'x06769AFB', '游客06769AFB', 'ALL', '大家', 'false', '', '123', 1528453517, 0, '125.122.242.51', 0, '', 'e1037c5e', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10993, 6001, 0, 'x06166E2A', '游客06166E2A', 'ALL', '大家', 'false', '', '111', 1528480392, 0, '6.6.6.6', 0, '', 'f7e8c8b2', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10994, 6001, 0, '3345', '计划-客服', 'ALL', '大家', 'false', '', '222', 1528482903, 0, '114.33.111.36', 0, '', '9ecccda8', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10995, 6001, 0, '3345', '计划-客服', 'ALL', '大家', 'false', '', '123123', 1528485476, 0, '114.33.111.36', 0, '', '817d18b5', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10996, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '123123', 1528485482, 0, '114.33.111.36', 0, '', 'd3dceec8', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10997, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '4324234', 1528485494, 0, '114.33.111.36', 0, '', '2baf002d', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10998, 6001, 0, '3345', '计划-客服', 'ALL', '大家', 'false', '', '77777', 1528485498, 0, '114.33.111.36', 0, '', 'b2750341', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (10999, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '77788', 1528485594, 0, '114.33.111.36', 0, '', '63a95fd2', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11000, 6001, 0, '3345', '计划-客服', 'ALL', '大家', 'false', '', '88899', 1528485599, 0, '114.33.111.36', 0, '', '15fe1e89', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11001, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '&amp;lt;img src=&quot;/room/face/colorbar/dyg.gif&quot;&amp;gt;', 1528485978, 0, '114.33.111.36', 0, '', '91d745a9', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11002, 6001, 3, '3345', '计划-客服', '1', '系统管理员', 'true', '', '2222&lt;div&gt;&lt;/div&gt;', 1528555440, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11003, 6001, 0, 'x06F3EDF8', '游客06F3EDF8', 'ALL', '大家', 'false', '', '13123', 1528557230, 0, '6.6.6.6', 0, '', 'd0085d1d', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11004, 6001, 0, 'x065B9AF4', '游客065B9AF4', 'ALL', '大家', 'false', 'font-size:13px;', '測試一下', 1528705201, 0, '1.200.62.25', 0, 'ios', '955828a7', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11005, 6001, 3, '3345', '计划-客服', 'ALL', '大家', 'false', 'font-size:13px;', '555', 1528869769, 0, '114.33.111.36', 0, 'android', '4a232e56', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11006, 6001, 3, '3345', '计划-客服', 'ALL', '大家', 'false', 'font-size:13px;', '&lt;img src=&quot;/upload/upfile/day_180613/201806131406019488.jpg&quot; class=&quot;chat-pic&quot;&gt;', 1528869972, 0, '114.33.111.36', 0, 'android', 'b841566d', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11007, 6001, 0, 'x06D4FD72', '游客06D4FD72', 'ALL', '大家', 'false', '', 'https://www.st88.com.tw', 1528874231, 0, '114.33.111.36', 0, '', '05346290', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11008, 6001, 0, 'x06D4FD72', '游客06D4FD72', 'ALL', '大家', 'false', '', '111', 1528874270, 0, '114.33.111.36', 0, '', 'fb80dce0', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11009, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', 'bbb', 1528874287, 3, '114.33.111.36', 0, '', 'cf2cb9ca', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11010, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', 'bbb', 1528874300, 3, '114.33.111.36', 0, '', '9136f54e', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11011, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', 'vvvv', 1528874308, 2, '114.33.111.36', 0, '', '539f748e', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11012, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '123123123', 1528874333, 3, '114.33.111.36', 0, '', '591849de', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11013, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', 'ccc', 1528874385, 3, '114.33.111.36', 0, '', '152c6924', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11014, 6001, 1, 'x_r1076', '浪里淘金', 'ALL', '大家', 'false', 'font-size:13px', '1', 1528874440, 0, '114.33.111.36', 0, '', '1588d1e2', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11015, 6001, 1, 'x_r1029', '天色倒影大海', 'ALL', '大家', 'false', 'font-size:13px', '2', 1528874441, 0, '114.33.111.36', 0, '', '496de979', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11016, 6001, 1, 'x_r1006', '上善若水', 'ALL', '大家', 'false', 'font-size:13px', '3', 1528874443, 0, '114.33.111.36', 0, '', '7272b757', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11017, 6001, 1, 'x_r913', '鹿', 'ALL', '大家', 'false', 'font-size:13px', '4', 1528874445, 0, '114.33.111.36', 0, '', '8ea193c6', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11018, 6001, 1, 'x_r996', '琴声悠悠', 'ALL', '大家', 'false', 'font-size:13px', '5', 1528874447, 0, '114.33.111.36', 0, '', '8904aa45', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11019, 6001, 1, 'x_r1052', '脆弱的鼻子', 'ALL', '大家', 'false', 'font-size:13px', '6', 1528874449, 0, '114.33.111.36', 0, '', '79ae80da', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11020, 6001, 1, 'x_r906', '仅有一颗心', 'ALL', '大家', 'false', 'font-size:13px', '7', 1528874451, 0, '114.33.111.36', 0, '', '31e3938c', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11021, 6001, 1, 'x_r1019', '听你说情话', 'ALL', '大家', 'false', 'font-size:13px', '8', 1528874453, 0, '114.33.111.36', 0, '', '0300ba5b', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11022, 6001, 1, 'x_r1138', '守得云开见月明', 'ALL', '大家', 'false', 'font-size:13px', '9', 1528874455, 0, '114.33.111.36', 0, '', 'e481cb04', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11023, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', 'dfgdfg', 1528874516, 0, '114.33.111.36', 0, '', '2ee0489e', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11024, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '1111', 1528874579, 0, '114.33.111.36', 0, '', '990b8de7', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11025, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '1111', 1528874592, 0, '114.33.111.36', 0, '', '0508093e', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11026, 6001, 0, 'x06D4FD72', '游客06D4FD72', 'ALL', '大家', 'false', '', '123', 1528874858, 0, '114.33.111.36', 0, '', 'bfbbd575', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11027, 6001, 0, 'x06D4FD72', '游客06D4FD72', 'ALL', '大家', 'false', '', '8888', 1528874875, 0, '114.33.111.36', 0, '', '53e917ab', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11028, 6001, 17, '3345', '计划-客服', 'ALL', '大家', 'false', '', 'bbb', 1529148818, 0, '114.33.111.36', 0, '', 'a0c2a685', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11029, 6001, 17, '3345', '计划-客服', 'ALL', '大家', 'false', '', '你是谁？', 1529148843, 0, '114.33.111.36', 0, '', '5339233c', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11030, 6001, 17, '3345', '计划-客服', 'ALL', '大家', 'false', '', '怎麽会有这个聊天室？', 1529148855, 0, '114.33.111.36', 0, '', '3cc1b125', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11031, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '不会吧？', 1529148890, 0, '114.33.111.36', 0, '', 'b6be712d', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11032, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '你们是谁？', 1529149417, 0, '114.33.111.36', 0, '', 'c5700010', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11033, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', 'QQ 开群聊一下吧 加我', 1529149432, 0, '114.33.111.36', 0, '', '3480d222', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11034, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '539354872', 1529149451, 0, '114.33.111.36', 0, '', 'b2e3d1fd', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11035, 6001, 1, '3455', 'ceshi', 'ALL', '大家', 'false', '', '123', 1529327393, 0, '114.33.111.36', 0, '', '9f81b178', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11036, 6001, 2, '1', '系统管理员', '3345', '计划-客服', 'false', '', '321', 1529390573, 0, '114.33.111.36', 0, '', 'ee8f7f35', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11037, 6001, 17, '3345', '计划-客服', 'ALL', '大家', 'false', 'font-size:13px;', '888', 1529390652, 0, '1.200.58.116', 1, 'ios', 'f0518167', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11038, 6001, 1, '3455', 'ceshi', 'ALL', '大家', 'false', '', '232423', 1529390694, 0, '114.33.111.36', 0, '', 'c06e2582', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11039, 6001, 2, '1', '系统管理员', '3455', 'ceshi', 'true', '', '123&lt;div&gt;&lt;/div&gt;', 1529390876, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11040, 6001, 2, '1', '系统管理员', '3455', 'ceshi', 'true', '', 'sdfsdf&lt;div&gt;&lt;/div&gt;', 1529390900, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11041, 6001, 2, '1', '系统管理员', '3345', '计划-客服', 'true', '', 'sdfsdf&lt;div&gt;&lt;/div&gt;', 1529390917, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11042, 6001, 1, '3345', '计划-客服', '3455', 'ceshi', 'true', '', '111&lt;div&gt;&lt;/div&gt;', 1529393680, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11043, 6001, 1, '3455', 'ceshi', '3345', '计划-客服', 'true', '', '222&lt;div&gt;&lt;/div&gt;', 1529393689, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11044, 6001, 1, '3455', 'ceshi', '3345', '计划-客服', 'true', '', '321&lt;div&gt;&lt;/div&gt;', 1529393758, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11045, 6001, 17, '3345', '计划-客服', 'ALL', '大家', 'false', 'font-size:13px;', '789', 1529393772, 0, '1.200.58.116', 0, 'ios', 'f2d71507', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11046, 6001, 1, '3455', 'ceshi', '3345', '计划-客服', 'true', '', '654&lt;div&gt;&lt;/div&gt;', 1529393812, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11047, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '123123', 1529488839, 0, '127.0.0.1', 0, '', '655b329e', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11048, 6001, 1, '3456', 'jasony', 'ALL', '大家', 'false', '', '11', 1529489570, 0, '127.0.0.1', 0, '', 'd7b596bf', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11049, 6001, 1, '3456', 'jasony', 'Sendredbag', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;content-detail&quot; moneygiftid=&quot;115&quot;&gt;&lt;div class=&quot;redbag-top&quot; title=&quot;恭喜发财,大吉大利！&quot; adminname=&quot;&quot; isrobot=&quot;0&quot; &gt;&lt;div class=&quot;fl&quot;&gt;&lt;img src=&quot;/images/hongbao.png&quot; style=&quot;margin-top: 3px;&quot;&gt;&lt;/div&gt;&lt;div class=&quot;fl ml10&quot; style=&quot;color:#fff;&quot;&gt;&lt;p style=&quot;font-weight:bold;margin-bottom:4px;color:#f30;font-size:14px;&quot;&gt;恭喜发财,大吉大利！&lt;/p&gt;领取红包&lt;/div&gt;&lt;/div&gt;&lt;div style=&quot;padding:3px 10px;&quot;&gt;直播室红包&lt;/div&gt;&lt;/div&gt;', 1529489802, 0, '127.0.0.1', 0, '', '28f1e84a', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11050, 6001, 1, '3456', 'jasony', 'hongbao', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;message-wrap&quot;&gt;&lt;div class=&quot;redbag-info1&quot;&gt;&lt;p style=&quot;color:#333;&quot;&gt;jasony 领取了 &lt;span style=&quot;color:red;&quot;&gt;jasony&lt;/span&gt; 的红包获得 &lt;span style=&quot;color:red;&quot;&gt;100元&lt;/span&gt;&lt;/p&gt;&lt;/div&gt;&lt;div class=&quot;clear&quot;&gt;&lt;/div&gt;&lt;/div&gt;', 1529489826, 0, '127.0.0.1', 0, '', '125585d5', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11051, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '123', 1529491013, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11052, 6001, 1, '3456', 'jasony', 'ALL', '大家', 'false', '', '111111', 1529491331, 0, '127.0.0.1', 0, '', '41d678a0', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11053, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '开发测试人员&lt;div&gt;&lt;/div&gt;', 1529491352, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11054, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '你谁阿&lt;div&gt;&lt;/div&gt;', 1529491355, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11055, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '你为什么会在我本地的程序里？&lt;div&gt;&lt;/div&gt;', 1529491389, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11056, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '我本地架设的程序你怎么在？&lt;div&gt;&lt;/div&gt;', 1529491399, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11057, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '你谁啊&lt;div&gt;&lt;/div&gt;', 1529491400, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11058, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '你怎么还是管理员？&lt;div&gt;&lt;/div&gt;', 1529491407, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11059, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '你谁？&lt;div&gt;&lt;/div&gt;', 1529491421, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11060, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '你是官方？&lt;div&gt;&lt;/div&gt;', 1529491506, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11061, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '你是访问的哪个域名？&lt;div&gt;&lt;/div&gt;', 1529491529, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11062, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '我是本地架设的程序&lt;div&gt;&lt;/div&gt;', 1529491557, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11063, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '后台通信服务器是默认共用的&lt;div&gt;&lt;/div&gt;', 1529491569, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11064, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '对我很奇怪&lt;div&gt;&lt;/div&gt;', 1529491578, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11065, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '你告诉我你是哪个域名进来的&lt;div&gt;&lt;/div&gt;', 1529491585, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11066, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '后台websocket服务器是官方的&lt;div&gt;&lt;/div&gt;', 1529491619, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11067, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '你们买的程序哪个服务器卖给你们了吗&lt;div&gt;&lt;/div&gt;', 1529491634, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11068, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '我这边是没有也就是说这程序不完整&lt;div&gt;&lt;/div&gt;', 1529491644, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11069, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '就是你卖你程序的人没把最重要的通信服务器程序卖给你&lt;div&gt;&lt;/div&gt;', 1529491670, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11070, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '怎么不是&lt;div&gt;&lt;/div&gt;', 1529491673, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11071, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '如果不是，我们为什么会串到一期&lt;div&gt;&lt;/div&gt;', 1529491681, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11072, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '一起&lt;div&gt;&lt;/div&gt;', 1529491683, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11073, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '你看看他卖不卖你&lt;div&gt;&lt;/div&gt;', 1529491698, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11074, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '问好了跟我说一下，我现在就是在分离他这个web服务器&lt;div&gt;&lt;/div&gt;', 1529491714, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11075, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '联系到了吗&lt;div&gt;&lt;/div&gt;', 1529491752, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11076, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '他卖你吗&lt;div&gt;&lt;/div&gt;', 1529491754, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11077, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '我接的单子&lt;div&gt;&lt;/div&gt;', 1529491767, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11078, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '就是该这个聊天室的后台服务协议&lt;div&gt;&lt;/div&gt;', 1529491776, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11079, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '他卖出去的所有程序&lt;div&gt;&lt;/div&gt;', 1529491787, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11080, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '都是共用的他自己的web聊天服务器&lt;div&gt;&lt;/div&gt;', 1529491798, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11081, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '对&lt;div&gt;&lt;/div&gt;', 1529491810, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11082, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '我服务器还是本地呢&lt;div&gt;&lt;/div&gt;', 1529491821, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11083, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '聊天服务器是人家的&lt;div&gt;&lt;/div&gt;', 1529491825, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11084, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '你有啥办法&lt;div&gt;&lt;/div&gt;', 1529491828, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11085, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '对&lt;div&gt;&lt;/div&gt;', 1529491840, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11086, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '就是卖了你个皮子&lt;div&gt;&lt;/div&gt;', 1529491845, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11087, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '核心都没给你&lt;div&gt;&lt;/div&gt;', 1529491850, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11088, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '老哥花了多少钱买这玩意？&lt;div&gt;&lt;/div&gt;', 1529491861, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11089, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '。。。&lt;div&gt;&lt;/div&gt;', 1529491882, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11090, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '没有那个核心服务 1块都不值&lt;div&gt;&lt;/div&gt;', 1529491894, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11091, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '程序还有后门的&lt;div&gt;&lt;/div&gt;', 1529491905, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11092, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '我都发现好多了&lt;div&gt;&lt;/div&gt;', 1529491912, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11093, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '你先问问他卖你多少钱&lt;div&gt;&lt;/div&gt;', 1529492013, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11094, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '那个后台服务&lt;div&gt;&lt;/div&gt;', 1529492016, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11095, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '很贱的&lt;div&gt;&lt;/div&gt;', 1529492021, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11096, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '&lt;img src=&quot;/upload/chatimg/day_180620/201806201853433080.png&quot; style=&quot;&quot;&gt;', 1529492029, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11097, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '我调了块1个星期了&lt;div&gt;&lt;/div&gt;', 1529492055, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11098, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '我本地的啊&lt;div&gt;&lt;/div&gt;', 1529492063, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11099, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '我吧他所有跟服务器通信的数据都拦截了&lt;div&gt;&lt;/div&gt;', 1529492072, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11100, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '傻了吧&lt;div&gt;&lt;/div&gt;', 1529492137, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11101, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '对&lt;div&gt;&lt;/div&gt;', 1529492139, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11102, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '服务器是通的&lt;div&gt;&lt;/div&gt;', 1529492144, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11103, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '聊天室也是通的&lt;div&gt;&lt;/div&gt;', 1529492153, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11104, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '你现在是进的6001这个房间吗&lt;div&gt;&lt;/div&gt;', 1529492157, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11105, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '我在公屏上打一句话你看看&lt;div&gt;&lt;/div&gt;', 1529492166, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11106, 6001, 1, '3456', 'jasony', 'ALL', '大家', 'false', '', '哈喽艾瑞巴蒂', 1529492174, 0, '127.0.0.1', 0, '', '3cc90ef4', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11107, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '喊到了吗&lt;div&gt;&lt;/div&gt;', 1529492178, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11108, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '看到了吗&lt;div&gt;&lt;/div&gt;', 1529492181, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11109, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '啥几把都是通的&lt;div&gt;&lt;/div&gt;', 1529492197, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11110, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '我也能当管理员进去&lt;div&gt;&lt;/div&gt;', 1529492211, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11111, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '稍等&lt;div&gt;&lt;/div&gt;', 1529492228, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11112, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '11111', 1529492257, 0, '127.0.0.1', 0, '', '3f340f8c', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11113, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '123123123', 1529492259, 0, '127.0.0.1', 0, '', '1a9796b1', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11114, 6001, 1, '3456', 'jasony', '1', '管理员', 'true', '', '看到没&lt;div&gt;&lt;/div&gt;', 1529492260, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11115, 6001, 1, '3456', 'jasony', '1', '系统管理员', 'true', '', '管理员进入&lt;div&gt;&lt;/div&gt;', 1529492262, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11116, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '看到没', 1529492267, 0, '127.0.0.1', 0, '', 'f5e3e260', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11117, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '老哥', 1529492269, 0, '127.0.0.1', 0, '', '49c0e1b9', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11118, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '你被挤掉了', 1529492275, 0, '127.0.0.1', 0, '', 'f1cbb5ce', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11119, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '看到没&lt;div&gt;&lt;/div&gt;', 1529492304, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11120, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '你被挤掉了&lt;div&gt;&lt;/div&gt;', 1529492306, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11121, 6001, 2, '1', '系统管理员', '3456', 'jasony', 'true', '', '可怕不&lt;div&gt;&lt;/div&gt;', 1529492319, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11122, 6001, 2, '1', '系统管理员', '3458', '有事找我', 'true', '', '可怕不&lt;div&gt;&lt;/div&gt;', 1529492341, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11123, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '可怕不&lt;div&gt;&lt;/div&gt;', 1529492352, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11124, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '我管理员退了&lt;div&gt;&lt;/div&gt;', 1529492363, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11125, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '焦心&lt;div&gt;&lt;/div&gt;', 1529492381, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11126, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '程序几千毛都没得用&lt;div&gt;&lt;/div&gt;', 1529492395, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11127, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '我光接这个单子开发重新分离开发这个后端缺失的这块就收了五千&lt;div&gt;&lt;/div&gt;', 1529492422, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11128, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '没有后端啥玩意都没用&lt;div&gt;&lt;/div&gt;', 1529492442, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11129, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '我这个客户不知道怎么跟卖程序的联系的&lt;div&gt;&lt;/div&gt;', 1529492458, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11130, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '反正最后选择花5千找我来做&lt;div&gt;&lt;/div&gt;', 1529492472, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11131, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '想必是买他的后端卖的比我开发的钱还贵&lt;div&gt;&lt;/div&gt;', 1529492492, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11132, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '我也很无奈&lt;div&gt;&lt;/div&gt;', 1529492503, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11133, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '我可能要放弃了&lt;div&gt;&lt;/div&gt;', 1529492519, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11134, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '程序嵌的太乱&lt;div&gt;&lt;/div&gt;', 1529492529, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11135, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '没办法&lt;div&gt;&lt;/div&gt;', 1529492533, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11136, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '就是不卖给你核心&lt;div&gt;&lt;/div&gt;', 1529492591, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11137, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '对啊&lt;div&gt;&lt;/div&gt;', 1529492593, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11138, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '个人&lt;div&gt;&lt;/div&gt;', 1529492689, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11139, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', 'PHP&lt;div&gt;&lt;/div&gt;', 1529492722, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11140, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '运维？&lt;div&gt;&lt;/div&gt;', 1529492767, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11141, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '也做&lt;div&gt;&lt;/div&gt;', 1529492782, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11142, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '不过开发做的多一点&lt;div&gt;&lt;/div&gt;', 1529492789, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11143, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'false', '', '游客你好', 1529492808, 0, '127.0.0.1', 0, '', '9795ab6a', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11144, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'false', '', '游客请出去吧', 1529492813, 0, '127.0.0.1', 0, '', '4350c402', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11145, 6001, 1, '3456', 'jasony', 'ALL', '大家', 'false', '', '游客你好', 1529492818, 0, '127.0.0.1', 0, '', 'a467e058', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11146, 6001, 1, '3456', 'jasony', 'ALL', '大家', 'false', '', '游客请出去吧', 1529492820, 0, '127.0.0.1', 0, '', 'd480b58f', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11147, 6001, 1, '3456', 'jasony', 'ALL', '大家', 'false', '', '哈哈', 1529492831, 0, '127.0.0.1', 0, '', '10cecba7', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11148, 6001, 1, '3456', 'jasony', 'ALL', '大家', 'false', '', '你也被骗了', 1529492833, 0, '127.0.0.1', 0, '', '9f8d4da4', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11149, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', 'qq781093733&lt;div&gt;&lt;/div&gt;', 1529492835, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11150, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '等我消息吧&lt;div&gt;&lt;/div&gt;', 1529492916, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11151, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '我如果改好了  便宜点卖你一份&lt;div&gt;&lt;/div&gt;', 1529492928, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11152, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '你很赚啦、&lt;div&gt;&lt;/div&gt;', 1529492949, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11153, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '我一份东西多卖一份&lt;div&gt;&lt;/div&gt;', 1529492962, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11154, 6001, 1, '3456', 'jasony', '3458', '有事找我', 'true', '', '&lt;img src=&quot;/room/face/pic/cza_thumb.gif&quot; onresizestart=&quot;return false&quot; contenteditable=&quot;false&quot;&gt;&lt;div&gt;&lt;/div&gt;', 1529492968, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11155, 6001, 2, '1', '系统管理员', '1', '系统管理员', 'true', '', '1', 1529552352, 4, '127.0.0.1', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11156, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '123456', 1529644907, 0, '114.33.111.36', 0, '', 'dff98ce4', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11157, 6001, 17, '3345', '计划-客服', 'ALL', '大家', 'false', '', '123456', 1529644940, 0, '114.33.111.36', 0, '', 'd7a27411', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11158, 6001, 17, '3345', '计划-客服', '3455', 'ceshi', 'true', '', 'aaa&lt;div&gt;&lt;/div&gt;', 1529645092, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11159, 6001, 1, '3455', 'ceshi', '3345', '计划-客服', 'true', '', 'bbb&lt;div&gt;&lt;/div&gt;', 1529645110, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11160, 6001, 17, '3345', '计划-客服', '3455', 'ceshi', 'true', '', 'ccc&lt;div&gt;&lt;/div&gt;', 1529645130, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11161, 6001, 1, '3455', 'ceshi', '3345', '计划-客服', 'true', '', '&lt;img src=&quot;/room/face/pic/tootha_thumb.gif&quot; onresizestart=&quot;return false&quot; contenteditable=&quot;false&quot;&gt;', 1529645187, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11162, 6001, 17, '3345', '计划-客服', 'ALL', 'ALL', 'false', 'appsend', '&lt;img src=&quot;/room/face/colorbar/dyg.gif&quot;&gt;', 1529645241, 0, '114.33.111.36', 0, '', '098771f5', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11163, 6001, 2, '1', '系统管理员', '3455', 'ceshi', 'false', '', '123', 1529645301, 0, '114.33.111.36', 0, '', '0f653343', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11164, 6001, 2, '1', '系统管理员', '3455', 'ceshi', 'false', '', 'bbb', 1529645341, 0, '114.33.111.36', 0, '', 'aa93b745', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11165, 6001, 17, '3345', '计划-客服', 'ALL', '大家', 'false', '', 'bb', 1529645347, 0, '114.33.111.36', 0, '', '439c2b61', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11166, 6001, 1, '3455', 'ceshi', 'ALL', '大家', 'false', '', '111', 1529645446, 0, '114.33.111.36', 0, '', '484e839f', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11167, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '222', 1529645774, 0, '127.0.0.1', 0, '', 'd3a5d33d', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11168, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', 'zzz', 1529645990, 0, '127.0.0.1', 0, '', '7370ddc5', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11169, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', 'bbb', 1529646317, 0, '127.0.0.1', 0, '', '84a19eb8', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11170, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', 'dsfsdfs', 1529646414, 0, '127.0.0.1', 0, '', 'a0cdad53', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11171, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', 'cccc', 1529646452, 0, '127.0.0.1', 0, '', '270ee7ec', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11172, 6001, 2, '1', '系统管理员', 'Sendredbag', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;content-detail&quot; moneygiftid=&quot;116&quot;&gt;&lt;div class=&quot;redbag-top&quot; title=&quot;恭喜发财!&quot; adminname=&quot;&quot; isrobot=&quot;0&quot; &gt;&lt;div class=&quot;fl&quot;&gt;&lt;img src=&quot;/images/hongbao.png&quot; style=&quot;margin-top: 3px;&quot;&gt;&lt;/div&gt;&lt;div class=&quot;fl ml10&quot; style=&quot;color:#fff;&quot;&gt;&lt;p style=&quot;font-weight:bold;margin-bottom:4px;color:#f30;font-size:14px;&quot;&gt;恭喜发财!&lt;/p&gt;领取红包&lt;/div&gt;&lt;/div&gt;&lt;div style=&quot;padding:3px 10px;&quot;&gt;直播室红包&lt;/div&gt;&lt;/div&gt;', 1532534562, 0, '114.33.111.36', 0, 'ios', '0b30b462', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11173, 6001, 2, '1', '系统管理员', 'hongbao', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;message-wrap&quot;&gt;&lt;div class=&quot;redbag-info1&quot;&gt;&lt;p style=&quot;color:#333;&quot;&gt;系统管理员 领取了 &lt;span style=&quot;color:red;&quot;&gt;系统管理员&lt;/span&gt; 的红包获得 &lt;span style=&quot;color:red;&quot;&gt;0.99元&lt;/span&gt;&lt;/p&gt;&lt;/div&gt;&lt;div class=&quot;clear&quot;&gt;&lt;/div&gt;&lt;/div&gt;', 1532534566, 0, '114.33.111.36', 0, 'undefined', 'dcc654fe', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11174, 6001, 2, '1', '系统管理员', 'Sendredbag', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;content-detail&quot; moneygiftid=&quot;117&quot;&gt;&lt;div class=&quot;redbag-top&quot; title=&quot;11&quot; adminname=&quot;&quot; isrobot=&quot;0&quot; &gt;&lt;div class=&quot;fl&quot;&gt;&lt;img src=&quot;/images/hongbao.png&quot; style=&quot;margin-top: 3px;&quot;&gt;&lt;/div&gt;&lt;div class=&quot;fl ml10&quot; style=&quot;color:#fff;&quot;&gt;&lt;p style=&quot;font-weight:bold;margin-bottom:4px;color:#f30;font-size:14px;&quot;&gt;11&lt;/p&gt;领取红包&lt;/div&gt;&lt;/div&gt;&lt;div style=&quot;padding:3px 10px;&quot;&gt;直播室红包&lt;/div&gt;&lt;/div&gt;', 1532534668, 0, '114.33.111.36', 0, 'ios', '6c10c09c', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11175, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', 'font-size:13px;', '&lt;img src=&quot;/upload/upfile/day_180726/201807260101534117.gif&quot; class=&quot;chat-pic&quot;&gt;', 1532538116, 0, '114.33.111.36', 0, 'ios', '4a50ecf1', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11176, 6001, 2, '1', '系统管理员', 'hongbao', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;message-wrap&quot;&gt;&lt;div class=&quot;redbag-info1&quot;&gt;&lt;p style=&quot;color:#333;&quot;&gt;系统管理员 领取了 &lt;span style=&quot;color:red;&quot;&gt;系统管理员&lt;/span&gt; 的红包获得 &lt;span style=&quot;color:red;&quot;&gt;0.83元&lt;/span&gt;&lt;/p&gt;&lt;/div&gt;&lt;div class=&quot;clear&quot;&gt;&lt;/div&gt;&lt;/div&gt;', 1532538233, 0, '114.33.111.36', 0, 'undefined', '89739e32', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11177, 6001, 1, '3455', 'ceshi', 'ALL', '大家', 'false', 'font-size:13px;', '试试看', 1532539471, 0, '114.33.111.36', 0, 'android', '4d8f489d', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11178, 6001, 1, '3455', 'ceshi', 'hongbao', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;message-wrap&quot;&gt;&lt;div class=&quot;redbag-info1&quot;&gt;&lt;p style=&quot;color:#333;&quot;&gt;ceshi 领取了 &lt;span style=&quot;color:red;&quot;&gt;系统管理员&lt;/span&gt; 的红包获得 &lt;span style=&quot;color:red;&quot;&gt;0.76元&lt;/span&gt;&lt;/p&gt;&lt;/div&gt;&lt;div class=&quot;clear&quot;&gt;&lt;/div&gt;&lt;/div&gt;', 1532539562, 0, '114.33.111.36', 0, 'undefined', '675f9fbe', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11179, 6001, 1, '3455', 'ceshi', 'hongbao', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;message-wrap&quot;&gt;&lt;div class=&quot;redbag-info1&quot;&gt;&lt;p style=&quot;color:#333;&quot;&gt;ceshi 领取了 &lt;span style=&quot;color:red;&quot;&gt;系统管理员&lt;/span&gt; 的红包获得 &lt;span style=&quot;color:red;&quot;&gt;0.54元&lt;/span&gt;&lt;/p&gt;&lt;/div&gt;&lt;div class=&quot;clear&quot;&gt;&lt;/div&gt;&lt;/div&gt;', 1532539582, 0, '114.33.111.36', 0, 'undefined', 'a6fab49d', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11180, 6001, 1, '3455', 'ceshi', 'ALL', '大家', 'false', 'font-size:13px;', '蛋糕的做法', 1532539682, 0, '114.33.111.36', 0, 'android', '0fcf6dae', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11181, 6001, 1, '3455', 'ceshi', 'ALL', '大家', 'false', 'font-size:13px;', '饭粒网', 1532539699, 0, '114.33.111.36', 0, 'android', 'e556208f', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11182, 6001, 1, '3455', 'ceshi', 'ALL', '大家', 'false', 'font-size:13px;', '记得当年东风旧', 1532539737, 0, '114.33.111.36', 0, 'android', 'daf7ca26', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11183, 6001, 17, '3345', '计划-客服', 'ALL', '大家', 'false', '', '123123123', 1532539792, 0, '114.33.111.36', 0, '', 'd7b22bcf', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11184, 6001, 17, '3345', '计划-客服', 'ALL', '大家', 'false', '', '12312313', 1532539825, 0, '114.33.111.36', 0, '', '7a7e5e38', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11185, 6001, 17, '3345', '计划-客服', 'ALL', '大家', 'false', '', '333333', 1532539830, 0, '114.33.111.36', 0, '', '03122440', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11186, 6001, 17, '3345', '计划-客服', 'ALL', '大家', 'false', '', '789789', 1532539858, 0, '114.33.111.36', 0, '', 'd10c8f7b', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11187, 6001, 1, '3455', 'ceshi', 'ALL', '大家', 'false', 'font-size:13px;', 'rrrrrrrrrrbbbbbbb4', 1532540019, 0, '114.33.111.36', 0, 'android', 'dd0a2a89', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11188, 6001, 17, '3345', '计划-客服', 'hongbao', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;message-wrap&quot;&gt;&lt;div class=&quot;redbag-info1&quot;&gt;&lt;p style=&quot;color:#333;&quot;&gt;计划-客服 领取了 &lt;span style=&quot;color:red;&quot;&gt;系统管理员&lt;/span&gt; 的红包获得 &lt;span style=&quot;color:red;&quot;&gt;1.2元&lt;/span&gt;&lt;/p&gt;&lt;/div&gt;&lt;div class=&quot;clear&quot;&gt;&lt;/div&gt;&lt;/div&gt;', 1532540101, 0, '114.33.111.36', 0, '', 'd28b9d06', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11189, 6001, 17, '3345', '计划-客服', 'hongbao', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;message-wrap&quot;&gt;&lt;div class=&quot;redbag-info1&quot;&gt;&lt;p style=&quot;color:#333;&quot;&gt;计划-客服 领取了 &lt;span style=&quot;color:red;&quot;&gt;系统管理员&lt;/span&gt; 的红包获得 &lt;span style=&quot;color:red;&quot;&gt;0.33元&lt;/span&gt;&lt;/p&gt;&lt;/div&gt;&lt;div class=&quot;clear&quot;&gt;&lt;/div&gt;&lt;/div&gt;', 1532540107, 0, '114.33.111.36', 0, '', '2b1e4f82', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11190, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', 'font-size:13px;', '&lt;img src=&quot;/upload/upfile/day_180726/201807260137407240.gif&quot; class=&quot;chat-pic&quot;&gt;', 1532540264, 0, '114.33.111.36', 0, 'android', '8fdbe66e', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11191, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', 'font-size:13px;', '575667567', 1532540284, 0, '114.33.111.36', 0, 'android', 'ff0a7d33', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11192, 6001, 1, '3455', 'ceshi', 'ALL', '大家', 'false', 'font-size:13px;', '&lt;img src=&quot;/upload/upfile/day_180726/201807260138565123.jpg&quot; class=&quot;chat-pic&quot;&gt;', 1532540347, 0, '114.33.111.36', 0, 'android', 'c248ee2a', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11193, 6001, 17, '3345', '计划-客服', 'ALL', 'ALL', 'false', 'appsend', '&lt;img src=&quot;/room/face/colorbar/dyg.gif&quot;&gt;', 1532541167, 0, '114.33.111.36', 0, '', '7ce82d02', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11194, 6001, 2, '1', '系统管理员', 'Sendredbag', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;content-detail&quot; moneygiftid=&quot;118&quot;&gt;&lt;div class=&quot;redbag-top&quot; title=&quot;许大功222&quot; adminname=&quot;&quot; isrobot=&quot;0&quot; &gt;&lt;div class=&quot;fl&quot;&gt;&lt;img src=&quot;/images/hongbao.png&quot; style=&quot;margin-top: 3px;&quot;&gt;&lt;/div&gt;&lt;div class=&quot;fl ml10&quot; style=&quot;color:#fff;&quot;&gt;&lt;p style=&quot;font-weight:bold;margin-bottom:4px;color:#f30;font-size:14px;&quot;&gt;许大功222&lt;/p&gt;领取红包&lt;/div&gt;&lt;/div&gt;&lt;div style=&quot;padding:3px 10px;&quot;&gt;直播室红包&lt;/div&gt;&lt;/div&gt;', 1532633825, 0, '114.33.111.36', 0, 'ios', 'abec886c', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11195, 6001, 2, '1', '系统管理员', 'hongbao', 'ALL', 'false', 'padding:0px;', '&lt;div class=&quot;message-wrap&quot;&gt;&lt;div class=&quot;redbag-info1&quot;&gt;&lt;p style=&quot;color:#333;&quot;&gt;系统管理员 领取了 &lt;span style=&quot;color:red;&quot;&gt;系统管理员&lt;/span&gt; 的红包获得 &lt;span style=&quot;color:red;&quot;&gt;0.96元&lt;/span&gt;&lt;/p&gt;&lt;/div&gt;&lt;div class=&quot;clear&quot;&gt;&lt;/div&gt;&lt;/div&gt;', 1532633842, 0, '114.33.111.36', 0, 'undefined', '5771e582', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11196, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', 'font-size:13px;', '&lt;img src=&quot;/upload/upfile/day_180730/201807302336274524.gif&quot; class=&quot;chat-pic&quot;&gt;', 1532964992, 0, '114.33.111.36', 0, 'ios', '9a8bf164', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11197, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', 'font-size:13px;', '&lt;img src=&quot;/upload/upfile/day_180731/201807310035427016.png&quot; class=&quot;chat-pic&quot;&gt;', 1532968591, 0, '114.33.111.36', 1, 'ios', 'c44c300e', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11198, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', 'font-size:13px;', '123', 1533055179, 0, '114.33.111.36', 0, 'ios', '126bae4a', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11199, 6001, 17, '3345', '计划-客服', 'ALL', '大家', 'false', 'font-size:13px;', '123', 1533066489, 0, '114.33.111.36', 0, 'ios', '568ff325', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11200, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', 'font-size:13px;', '123', 1533143642, 0, '114.33.111.36', 0, 'ios', '437c68da', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11201, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', 'font-size:13px;', '123123', 1533145898, 0, '114.33.111.36', 0, 'ios', 'e674e07f', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11202, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', 'font-size:13px;', '123123', 1533145900, 0, '114.33.111.36', 0, 'ios', '9eae4d08', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11203, 6001, 0, 'x061C828F', '游客061C828F', 'ALL', 'ALL', 'false', 'appsend', '&lt;img src=&quot;/room/face/colorbar/dyg.gif&quot;&gt;', 1533236558, 0, '114.33.111.36', 0, '', '6a526b8b', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11204, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', 'pppppppppp', 1533236785, 0, '114.33.111.36', 0, '', '30c99ea2', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11205, 6001, 2, '1', '系统管理员', 'ALL', 'ALL', 'false', 'appsend', '&lt;img src=&quot;/room/face/colorbar/zyg.gif&quot;&gt;', 1533236895, 0, '114.33.111.36', 0, '', '4e6e1f40', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11206, 6001, 17, '3345', '计划-客服', 'ALL', '大家', 'false', '', '123123', 1533237081, 0, '114.33.111.36', 0, '', '4f4b69f9', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11207, 6001, 2, '1', '系统管理员', '3345', '计划-客服', 'false', '', '090909&lt;div&gt;&lt;br&gt;&lt;/div&gt;', 1533237134, 0, '114.33.111.36', 0, '', 'ee904770', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11208, 6001, 2, '1', '系统管理员', '3345', '计划-客服', 'true', '', 'bbb&lt;div&gt;&lt;/div&gt;', 1533237206, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11209, 6001, 2, '1', '系统管理员', '3345', '计划-客服', 'true', '', '&lt;img src=&quot;/room/face/pic/nm_thumb.gif&quot; onresizestart=&quot;return false&quot; contenteditable=&quot;false&quot;&gt;', 1533237283, 4, '114.33.111.36', 0, '', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11210, 6001, 17, '3345', '计划-客服', '1', '系统管理员', 'true', 'font-size:13px;', '&lt;img src=&quot;/upload/upfile/day_180803/201808030315331511.ico&quot; class=&quot;chat-pic&quot;&gt;', 1533237335, 4, '114.33.111.36', 0, 'ios', '', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11211, 6001, 2, '1', '系统管理员', 'ALL', '大家', 'false', '', '999', 1533237471, 0, '114.33.111.36', 1, '', '5f7982cb', 1, 0, 0);
INSERT INTO `env_room_chat` VALUES (11212, 6001, 2, '1', 'clara', 'ALL', '大家', '0', '333', NULL, 1533545272, 0, '127.0.0.1', 0, 'ios', '24c126e85df94fba9c567efb42add4c5', 1, 1533545272, 0);
INSERT INTO `env_room_chat` VALUES (11213, 6001, 2, '1', 'clara', 'ALL', '大家', '0', 'font-size:13px;', '222', 1533545624, 0, '127.0.0.1', 0, 'ios', '5f94e052be124e6db5a6bc2aae467da3', 1, 1533545623, 0);
INSERT INTO `env_room_chat` VALUES (11214, 6001, 2, '1', 'clara', 'ALL', '大家', '0', 'font-size:13px;', '333', 1533546348, 0, '127.0.0.1', 0, 'ios', '228159258b7b490eab786709b7f95d17', 1, 1533546348, 0);
INSERT INTO `env_room_chat` VALUES (11215, 6001, 2, '1', 'clara', 'ALL', '大家', '0', 'font-size:13px;', 'aaa', 1533548097, 0, '127.0.0.1', 0, 'ios', 'b1d20a1354f544499fb8f20d29d73e04', 1, 1533548097, 0);
INSERT INTO `env_room_chat` VALUES (11216, 6001, 17, '2', 'clara1', 'ALL', '大家', '0', 'font-size:13px;', 'mmm', 1533549120, 0, '127.0.0.1', 0, 'android', '0a412aa2c8574a32afe7bea3ed4e96d6', 1, 1533549120, 0);
INSERT INTO `env_room_chat` VALUES (11217, 6001, 17, '2', 'clara1', 'ALL', '大家', '0', 'font-size:13px;', 'ttt%3Cdiv%3E%3Cbr%3E%3C%2Fdiv%3E', 1533549135, 0, '127.0.0.1', 0, 'android', '0d7ec98943684729b43f260cad739d17', 1, 1533549135, 0);

-- ----------------------------
-- Table structure for env_room_column
-- ----------------------------
DROP TABLE IF EXISTS `env_room_column`;
CREATE TABLE `env_room_column`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `url` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `target` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT '',
  `sort` tinyint(11) UNSIGNED NULL DEFAULT 0,
  `status` tinyint(1) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 8 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_room_column
-- ----------------------------
INSERT INTO `env_room_column` VALUES (2, '开奖', 'http://www.98ee.cc/apps/kaijiang/cplive.html', 'LocalWin', 4, 1, 0, 0);
INSERT INTO `env_room_column` VALUES (1, '投注', 'https://js76123.com/m/index.php?q=714', 'LocalWin', 1, 1, 0, 0);
INSERT INTO `env_room_column` VALUES (7, '直播', '/room/m/zhibo.php?rid=6001', 'LocalWin', 0, 1, 0, 0);

-- ----------------------------
-- Table structure for env_room_config
-- ----------------------------
DROP TABLE IF EXISTS `env_room_config`;
CREATE TABLE `env_room_config`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `room_sn` int(8) NOT NULL COMMENT '房间编号',
  `room_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT 'uuid',
  `admin_id` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '群主 login_id',
  `title` varchar(32) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '房间标题',
  `keywords` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '关键字',
  `description` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '房间描述',
  `pwd` varchar(32) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '房间密码',
  `state` tinyint(1) UNSIGNED NULL DEFAULT 1 COMMENT '房间状态 0关闭 1开启 2加密 3开启时间',
  `pic_logo` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT 'logo路行',
  `pic_ico` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '聊天室标签缩图路径',
  `pic_bg` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '背景图路径',
  `pic_login_notice` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '提示登入图片路径',
  `pic_cover` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '直播间封面',
  `env_amount` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '红包金额, 以逗号分开',
  `reg_ban` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '注册名过滤',
  `reg_audit` tinyint(1) UNSIGNED NULL DEFAULT 0 COMMENT '注册审核 0免审 1审核',
  `msg_ban` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '发言过滤词',
  `msg_block` tinyint(1) UNSIGNED NULL DEFAULT 0 COMMENT '是否禁言 ',
  `msg_audit` tinyint(1) UNSIGNED NULL DEFAULT 0 COMMENT '发言审核',
  `msg_log` tinyint(1) UNSIGNED NULL DEFAULT 1 COMMENT '聊天记录',
  `login_notice` tinyint(1) UNSIGNED NULL DEFAULT 1 COMMENT '未登入的话是否登入提示',
  `loginguest` tinyint(1) UNSIGNED NULL DEFAULT 1 COMMENT '是否允许游客登入 0不允许 1允许',
  `loginqq` tinyint(1) UNSIGNED NULL DEFAULT 1,
  `statics` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '统计代码',
  `copyright` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '版权宣告',
  `tserver` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '聊天服务器',
  `tserver_key` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `vserver` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '视频服务器',
  `livetype` smallint(6) NULL DEFAULT 0 COMMENT '直播视频源 0流媒体直播 1yy直播',
  `online` int(11) NULL DEFAULT 0 COMMENT '线上人数',
  `defvideo` varchar(32) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '?默认视频',
  `phonefp` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '手机直播代码',
  `yyfp` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT 'yy直播代码',
  `livefp` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL COMMENT '流媒体代码',
  `robots` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '机器人在线数量',
  `defkf` varchar(32) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '默认客服',
  `defvideonick` varchar(32) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '默认视频匿称',
  `tiyantime` int(5) UNSIGNED NOT NULL DEFAULT 300 COMMENT '游客体验时间',
  `msg_interval` int(5) UNSIGNED ZEROFILL NOT NULL DEFAULT 00005 COMMENT '发言间隔',
  `logintc` tinyint(1) UNSIGNED NULL DEFAULT 0 COMMENT '进入是否弹窗',
  `redbags` int(10) NULL DEFAULT NULL,
  `sysstart` int(10) NULL DEFAULT NULL COMMENT '开放时段',
  `sysend` int(10) NULL DEFAULT NULL COMMENT '结束时段',
  `banspeak` tinyint(1) NULL DEFAULT 0 COMMENT '0不禁言 1禁言 2全体禁言',
  `viewkefu` tinyint(1) NOT NULL DEFAULT 0 COMMENT '房间客服QQ 0调用助理QQ 1调用客服QQ',
  `end_time` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '房间到期时间',
  `autoplan` tinyint(3) UNSIGNED NULL DEFAULT 0 COMMENT '自动发送计划',
  `is_goldegg` tinyint(255) UNSIGNED NULL DEFAULT 1 COMMENT '是否开放敲金蛋',
  `is_voucher` tinyint(3) UNSIGNED NULL DEFAULT 0 COMMENT '是否使用免费券',
  `status` tinyint(255) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `room_sn`(`room_sn`) USING BTREE,
  INDEX `room_id`(`room_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 16 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci COMMENT = '房间设置-偏聊天室设置' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_room_config
-- ----------------------------
INSERT INTO `env_room_config` VALUES (15, 6001, '29526ade6d294798b7a4fbfe6c338ae6', 0, '秋名山车神聊天直播室', '秋名山车神聊天直播室', '2018最新php彩票聊天室直播室在线直播直播cp直播聊天源码计划聊天室可接计划，自动发送，可镶嵌手机版WAP投注框架，可接H 5视频直播，在线喊单，在线下注，与玩家互动，提高转化率，是一款非常不错的营销工具，在线源码销售客服qq:123456789', '1234', 1, '/upload/20180731/201806131435519900.png', '/upload/upfile/day_160316/201603161433526577.ico', '/upload/upfile/day_180124/201801241427034152.jpg', '/upload/upfile/day_180124/201801241429217005.png', '/upload/upfile/day_170829/201708291838035252.jpg', NULL, '', 0, NULL, 0, 0, 1, 1, 1, NULL, NULL, NULL, '127.0.0.1:39001', 'tK5XdrSbMe8o9aK4zHNT', NULL, 0, 0, NULL, NULL, NULL, NULL, '30', NULL, NULL, 300, 00000, 0, NULL, NULL, NULL, 0, 0, 0, 0, 1, 0, 1, 0, 0);

-- ----------------------------
-- Table structure for env_seo
-- ----------------------------
DROP TABLE IF EXISTS `env_seo`;
CREATE TABLE `env_seo`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键自增',
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '标题',
  `url` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '模块',
  `seo_title` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '标题',
  `seo_keywords` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '关键字',
  `seo_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '描述',
  `usable_val` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '可用变量',
  `sort` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '排序',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态',
  `create_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `update_time` int(11) UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 43 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'seo表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_seo
-- ----------------------------
INSERT INTO `env_seo` VALUES (40, '首页SEO信息', 'index/index/index', 'OneBase 开发架构{$category_name}{$article_title}', 'OneBase,PHP,{$category_name},{$article_title}', '一款基于ThinkPHP5研发的开源免费基础架构，基于OneBase可以快速的研发各类Web应用。{$article_describe}', '{$category_name}，{$article_title}，{$article_describe}', 0, 1, 1505445912, 1505470293);
INSERT INTO `env_seo` VALUES (41, 'OneBase-系统登录', 'index/index/login', 'OneBase', 'OneBase', 'OneBase', '', 0, 1, 1505538002, 1505538026);

-- ----------------------------
-- Table structure for env_site_info
-- ----------------------------
DROP TABLE IF EXISTS `env_site_info`;
CREATE TABLE `env_site_info`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `site_id` int(11) UNSIGNED NULL DEFAULT 0,
  `code` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '厂商代号',
  `prefix` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '前缀',
  `score` decimal(18, 4) UNSIGNED NULL DEFAULT 0.0000,
  `status` tinyint(4) NULL DEFAULT 1,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for env_task
-- ----------------------------
DROP TABLE IF EXISTS `env_task`;
CREATE TABLE `env_task`  (
  `task_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED NULL DEFAULT NULL COMMENT '用戶id',
  `config_id` int(10) UNSIGNED NULL DEFAULT NULL COMMENT '任務設置',
  `task_name` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '任務名稱',
  `require_type` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '需求類型',
  `require_amount` int(10) UNSIGNED NULL DEFAULT 99999 COMMENT '需求數量',
  `start_time` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '任務開始時間',
  `end_time` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '任務結束時間',
  `reward_type` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '獎勵分數類型',
  `reward_amount` int(10) UNSIGNED NULL DEFAULT 99999 COMMENT '獎勵數量',
  `done_time` int(10) UNSIGNED NULL DEFAULT NULL COMMENT '完成時間',
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '任務說明',
  PRIMARY KEY (`task_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for env_task_config
-- ----------------------------
DROP TABLE IF EXISTS `env_task_config`;
CREATE TABLE `env_task_config`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `task_name` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '任務名稱',
  `link_type` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '线奖金类型',
  `require_type` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '任務需求類型 contend_cnt搶次數 distrib_cnt發次數 contend_amt 搶金額 distrib_amt發金額',
  `amount` float(8, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '數量',
  `reward` float(8, 4) UNSIGNED NULL DEFAULT 0.0000,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for env_trade
-- ----------------------------
DROP TABLE IF EXISTS `env_trade`;
CREATE TABLE `env_trade`  (
  `trade_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `trade_type` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '交易類型',
  `score_type` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '分數類型',
  `quantity` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '數量',
  `price` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '預售金額',
  `msg` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '交易訊息',
  `state` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '交易狀態',
  `seller_id` int(11) UNSIGNED NULL DEFAULT 0 COMMENT '賣家 id',
  `seller_contact` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '賣家聯系方式',
  `buyer_id` int(11) UNSIGNED NULL DEFAULT 0 COMMENT '買家 id',
  `buyer_contact` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '買家聯系方式',
  `seller_confirm_time` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '賣家確認時間',
  `buyer_confirm_time` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '買家確認時間',
  `start_time` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '交易開始時間',
  `end_time` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '交易結束時間',
  PRIMARY KEY (`trade_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '交易表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for env_trans_log
-- ----------------------------
DROP TABLE IF EXISTS `env_trans_log`;
CREATE TABLE `env_trans_log`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户id',
  `credit_type` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '分数类型',
  `be_credit` decimal(15, 4) NULL DEFAULT NULL COMMENT '更动前',
  `af_credit` decimal(15, 4) NULL DEFAULT NULL COMMENT '更动後',
  `trans_type` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '交易类型 mine niu gang versus env',
  `record_type` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '表名',
  `record_id` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '目标id',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of env_trans_log
-- ----------------------------
INSERT INTO `env_trans_log` VALUES (1, 165, 'score', 1000.0000, 2000.0000, 'transfer', 'transfer', 1, 1, 1725350059, 0);
INSERT INTO `env_trans_log` VALUES (2, 165, 'score', 2000.0000, 3000.0000, 'transfer', 'transfer', 2, 1, 1725350160, 0);

-- ----------------------------
-- Table structure for env_trans_log_agent
-- ----------------------------
DROP TABLE IF EXISTS `env_trans_log_agent`;
CREATE TABLE `env_trans_log_agent`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `agent_id` int(11) NULL DEFAULT NULL,
  `credit_type` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `be_credit` decimal(15, 4) NULL DEFAULT NULL,
  `af_credit` decimal(15, 4) NULL DEFAULT NULL,
  `trans_type` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'mine niu gang versus transfer',
  `record_type` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'envelope contend transfer',
  `record_id` int(10) UNSIGNED NULL DEFAULT 0,
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Table structure for env_transfer
-- ----------------------------
DROP TABLE IF EXISTS `env_transfer`;
CREATE TABLE `env_transfer`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `source_type` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '转分来源类型 代理agent 网站site',
  `source_id` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '转分来源 id',
  `user_id` int(10) UNSIGNED NULL DEFAULT 0,
  `transfer_sn` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '本单唯一号',
  `type` varchar(3) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '转入in 转出out 全转 all',
  `ref_id` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '外站单号',
  `amount` float(8, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '金额',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of env_transfer
-- ----------------------------
INSERT INTO `env_transfer` VALUES (1, 'agent', 5, 165, '17253500601050077812569931776', 'in', '', 1000.0000, 1, 1725350059, 0);
INSERT INTO `env_transfer` VALUES (2, 'agent', 5, 165, '17253501601050078233048907776', 'in', '', 1000.0000, 1, 1725350160, 0);

-- ----------------------------
-- Table structure for env_transfer_agent
-- ----------------------------
DROP TABLE IF EXISTS `env_transfer_agent`;
CREATE TABLE `env_transfer_agent`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `source_type` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '转分来源类型 代理agent 网站site',
  `source_id` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '转分来源 id',
  `target_id` int(10) UNSIGNED NULL DEFAULT 0,
  `transfer_sn` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '本单唯一号',
  `type` varchar(3) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '转入in 转出out 全转 all',
  `ref_id` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '外站单号',
  `amount` float(8, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '金额',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Table structure for env_user
-- ----------------------------
DROP TABLE IF EXISTS `env_user`;
CREATE TABLE `env_user`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `login_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '登入账号',
  `pwd` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '登入密码',
  `token` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `agent_id` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '代理id',
  `user_sn` varchar(36) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '管理序號',
  `nickname` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '匿称',
  `gender` tinyint(3) UNSIGNED NULL DEFAULT 1 COMMENT '性别 0女 1男',
  `birth_ts` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '生日',
  `reg_ts` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '注册完成时间',
  `state` tinyint(3) UNSIGNED NULL DEFAULT 0 COMMENT '用户的聊天状态',
  `group_id` int(10) UNSIGNED NULL DEFAULT 1 COMMENT '身份群组 默认1会员',
  `avatar_url` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '头像地址',
  `score` decimal(15, 4) UNSIGNED NULL DEFAULT 0.0000 COMMENT '持分',
  `share` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '股票',
  `mail` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '电邮',
  `mobile` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '电话',
  `wechat_id` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '微信',
  `voucher_quota` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '免费券数量',
  `trade_quota` int(10) NULL DEFAULT 0 COMMENT '交易额-限制交易',
  `count_voucher` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '累计免费券用量',
  `count_distribute` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '累计红包数量',
  `count_contend` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '累计抢红包次数',
  `count_intro` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '累计介绍人数',
  `count_buy` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '累计买入总分',
  `count_sell` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '累计卖出总分',
  `env_msg` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '红包默认信息',
  `env_mine_mark` varchar(3) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '10' COMMENT '地雷数字1-9 10随机',
  `env_split_mark` varchar(3) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0',
  `ip` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '上次登入的 ip',
  `is_work` tinyint(3) UNSIGNED NULL DEFAULT 1 COMMENT '是否可用',
  `status` tinyint(4) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 166 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用戶表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_user
-- ----------------------------
INSERT INTO `env_user` VALUES (58, 'hr5448', 'zxczxc100', NULL, 17, '0001000200030011003a', '钱来我数', 1, 0, 1541541741, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.104.63.200', 1, 1, 1541541741, 1541541741);
INSERT INTO `env_user` VALUES (57, 'ww603', 'aall999', NULL, 17, '00010002000300110039', '1', 1, 0, 1541530701, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.104.65.208', 1, 1, 1541530701, 1541530701);
INSERT INTO `env_user` VALUES (56, 'kK', '123456', NULL, 18, '00010002000300120038', 'kk', 1, 0, 1541523738, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '27.154.190.126', 1, 1, 1541523738, 1541523738);
INSERT INTO `env_user` VALUES (55, '678999', '678999', NULL, 18, '00010002000300120037', '抢手', 1, 0, 1541518368, 0, 1, '/upload/User/55_avatar_url_1541518417.jpeg', 744.6170, 0, '', '', '', 0, 1480, 0, 1480, 916, 2, 0, 0, '大吉大利抢红包', '10', '0', '211.97.130.126', 1, 1, 1541518368, 1542942700);
INSERT INTO `env_user` VALUES (54, 'lsq0889', 'lsq13828311308', NULL, 18, '00010002000300120036', 'lsq0889', 1, 52675200, 1541515948, 0, 1, NULL, 547.0600, 0, '', '', '', 0, 570, 0, 570, 598, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.74.211.120', 1, 1, 1541515948, 1541618306);
INSERT INTO `env_user` VALUES (53, 'a1175', 'aa112233', NULL, 18, '00010002000300120035', 'K', 1, 0, 1541515718, 0, 1, NULL, 500.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '183.6.94.13', 1, 1, 1541515718, 1541516107);
INSERT INTO `env_user` VALUES (1, '3939889', '3939889', NULL, 15, '000100020003000f0001', '大肥仔', 1, 0, 1540313763, 0, 1, '/upload/User/8_avatar_url_1540824493.jpeg', 423754.5420, 0, '', '', '', 0, 170980, 0, 170980, 120522, 45, 0, 0, '大吉大利抢红包', '10', '0', '223.104.6.17', 1, 1, 1540313763, 1550577298);
INSERT INTO `env_user` VALUES (9, 'a112233', 'a112233', NULL, 15, '000100020003000f0009', '大美妞', 1, 0, 1540319486, 0, 1, '/upload/User/9_avatar_url_1541082112.jpeg', 81273.2200, 0, '', '', '', 0, 234490, 0, 234490, 217053, 1, 0, 0, '大吉大利抢红包', '10', '0', '140.243.29.239', 1, 1, 1540319486, 1542719523);
INSERT INTO `env_user` VALUES (46, '樂樂', '123456', NULL, 18, '0001000200030012002e', '樂樂樂', 1, 0, 1541500937, 0, 1, NULL, 201.3620, 0, '', '', '', 0, 1160, 0, 1160, 1121, 3, 0, 0, '大吉大利抢红包', '10', '0', '140.243.98.185', 1, 1, 1541500937, 1544429855);
INSERT INTO `env_user` VALUES (47, '15017159797', 'aa1111', NULL, 18, '0001000200030012002f', '大头', 1, 0, 1541501605, 0, 1, '/upload/User/47_avatar_url_1541513378.jpeg', 8.0500, 0, '', '', '', 0, 540, 0, 540, 123, 0, 0, 0, '大吉大利抢红包', '10', '0', '59.57.195.29', 1, 1, 1541501605, 1542003937);
INSERT INTO `env_user` VALUES (48, 'align', 'a123456', NULL, 18, '00010002000300120030', 'IG', 1, 0, 1541501768, 0, 1, NULL, 255.1200, 0, '', '', '', 0, 290, 0, 290, 202, 0, 0, 0, '大吉大利抢红包', '10', '0', '211.97.131.231', 1, 1, 1541501768, 1541655053);
INSERT INTO `env_user` VALUES (52, 'sky888', 'zhou1122', NULL, 18, '00010002000300120034', '笑看风云', 1, 0, 1541512526, 0, 1, NULL, 380.2000, 0, '', '', '', 0, 570, 0, 570, 258, 0, 0, 0, '大吉大利抢红包', '10', '0', '140.243.93.251', 1, 1, 1541512526, 1541671737);
INSERT INTO `env_user` VALUES (14, '778899', '778899', NULL, 15, '000100020003000f000e', '阿乐', 1, 0, 1540350503, 0, 1, '/upload/User/14_avatar_url_1540893248.jpeg', 55600.0000, 0, '', '', '', 0, 87880, 0, 87880, 110145, 3, 0, 0, '大吉大利抢红包', '10', '0', '211.97.129.154', 1, 1, 1540350503, 1545016949);
INSERT INTO `env_user` VALUES (51, '65100400', '123456', NULL, 15, '000100020003000f0033', '将军', 1, 0, 1541508780, 0, 1, '/upload/User/51_avatar_url_1542621933.jpeg', 60280.4000, 0, '', '', '', 0, 590, 0, 590, 668, 1, 0, 0, '大吉大利抢红包', '10', '0', '211.97.129.204', 1, 1, 1541508780, 1542622011);
INSERT INTO `env_user` VALUES (16, 'asdf1342', 'asdf1342', NULL, 15, '000100020003000f0010', 'Qq', 1, 0, 1540391712, 0, 1, NULL, 65554.5400, 0, '', '', '', 0, 7350, 0, 7350, 22093, 2, 0, 0, '大吉大利抢红包', '10', '0', '140.243.205.52', 1, 1, 1540391712, 1542621097);
INSERT INTO `env_user` VALUES (49, 'hk589', 'zx112233', NULL, 18, '00010002000300120031', '会长', 1, 0, 1541504229, 0, 1, NULL, 550.7200, 0, '', '', '', 0, 520, 0, 520, 400, 0, 0, 0, '大吉大利抢红包', '10', '0', '211.97.129.223', 1, 1, 1541504229, 1542190090);
INSERT INTO `env_user` VALUES (50, 'senior', 'zzohns', NULL, 27, '000100020003001b0032', '学长', 1, 0, 1541504789, 0, 1, '/upload/User/50_avatar_url_1541505319.gif', 8488.6800, 0, '', '', '', 0, 110, 0, 110, 522, 0, 0, 0, '大吉大利抢红包', '10', '0', '114.33.111.36', 1, 1, 1541504789, 1544715703);
INSERT INTO `env_user` VALUES (36, '西瓜太郎', '123456', NULL, 16, '00010002000300100024', '西瓜太郎', 1, 0, 1541426954, 0, 1, NULL, 66.3090, 0, '', '', '', 0, 210, 0, 210, 0, 10, 0, 0, '大吉大利抢红包', '10', '0', '172.104.123.232', 1, 1, 1541426954, 1543988406);
INSERT INTO `env_user` VALUES (37, '小财神', '123456', NULL, 17, '00010002000300110025', '小财神', 1, 0, 1541427069, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 7, 0, 0, '大吉大利抢红包', '10', '0', '172.104.101.185', 1, 1, 1541427069, 1541554512);
INSERT INTO `env_user` VALUES (38, '大赚', '123456', NULL, 17, '00010002000300110026', 'qq', 1, 0, 1541432124, 0, 1, '/upload/User/38_avatar_url_1541432385.jpeg', 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '211.97.130.126', 1, 1, 1541432124, 1541432124);
INSERT INTO `env_user` VALUES (39, '159999', '159999', NULL, 18, '00010002000300120027', '天壇大佛', 1, 0, 1541434266, 0, 1, NULL, 418.2500, 0, '', '', '', 0, 610, 0, 610, 652, 1, 0, 0, '大吉大利抢红包', '10', '0', '117.30.160.207', 1, 1, 1541434266, 1543499346);
INSERT INTO `env_user` VALUES (40, '小财神A', '123456', NULL, 17, '00010002000300110028', '小财神A', 1, 0, 1541475611, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '180.130.2.120', 1, 1, 1541475611, 1541587781);
INSERT INTO `env_user` VALUES (41, 'Xcy814028', 'xcy814028', NULL, 17, '00010002000300110029', '火', 1, 0, 1541486688, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '120.42.202.198', 1, 1, 1541486688, 1541486688);
INSERT INTO `env_user` VALUES (42, 'mk589', 'zx112233', NULL, 17, '0001000200030011002a', '努力', 1, 0, 1541496087, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '211.97.129.223', 1, 1, 1541496087, 1541496087);
INSERT INTO `env_user` VALUES (43, '乐抢会', '123456', NULL, 18, '0001000200030012002b', '乐抢会', 1, 0, 1541500681, 0, 1, '/upload/User/43_avatar_url_1541503529.jpeg', 833.3790, 0, '', '', '', 0, 490, 0, 490, 285, 11, 0, 0, '大吉大利抢红包', '10', '0', '211.97.130.126', 1, 1, 1541500681, 1543736286);
INSERT INTO `env_user` VALUES (44, '豪乐汇', '319888', NULL, 18, '0001000200030012002c', '豪乐汇', 1, 0, 1541500833, 0, 1, NULL, 2.6000, 0, '', '', '', 0, 470, 0, 470, 550, 0, 0, 0, '大吉大利抢红包', '10', '0', '14.204.0.188', 1, 1, 1541500833, 1542157026);
INSERT INTO `env_user` VALUES (45, '抢抢抢', '123456', NULL, 18, '0001000200030012002d', '抢死你', 1, 0, 1541500905, 0, 1, '/upload/User/45_avatar_url_1542865199.jpeg', 478.5900, 0, '', '', '', 0, 1600, 0, 1600, 1029, 0, 0, 0, '大吉大利抢红包', '10', '0', '172.104.91.232', 1, 1, 1541500905, 1542945755);
INSERT INTO `env_user` VALUES (35, 'F512', 'aa1111', NULL, 10, '000100020003000a0023', '大头', 1, 0, 1541406831, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.104.6.49', 1, 1, 1541406831, 1541426020);
INSERT INTO `env_user` VALUES (34, '512', 'aa1111', NULL, 10, '000100020003000a0022', '大头', 1, 0, 1541406681, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.104.6.49', 1, 1, 1541406681, 1541426030);
INSERT INTO `env_user` VALUES (30, '罗伯特', '123456', NULL, 9, '0001000200030009001e', '罗伯特', 1, 0, 1541260756, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '172.104.101.185', 1, 1, 1541260756, 1541341479);
INSERT INTO `env_user` VALUES (31, 'tongan1', '123456', NULL, 10, '000100020003000a001f', 'tongan1', 1, 0, 1541340864, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 1, 0, 0, '大吉大利抢红包', '10', '0', '172.104.70.238', 1, 1, 1541340864, 1542400757);
INSERT INTO `env_user` VALUES (32, 'cz6688', '123456', NULL, 11, '000100020003000b0020', 'cz6688', 1, 0, 1541340947, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '172.104.101.185', 1, 1, 1541340947, 1541341472);
INSERT INTO `env_user` VALUES (33, 'nan5566', '123456', NULL, 12, '000100020003000c0021', 'nan5566', 1, 0, 1541340993, 0, 1, '/upload/User/33_avatar_url_1544755099.png', 0.0000, 0, '', '', '', 0, 340, 0, 340, 155, 6, 0, 0, '大吉大利抢红包', '10', '0', '172.104.101.185', 1, 1, 1541340993, 1545586380);
INSERT INTO `env_user` VALUES (59, 'yhc', '123456', NULL, 17, '0001000200030011003b', '啊在', 1, 0, 1541554512, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '211.97.131.154', 1, 1, 1541554512, 1541554512);
INSERT INTO `env_user` VALUES (60, '槐花开了', '748333333', NULL, 18, '0001000200030012003c', '发', 1, 0, 1541569178, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 1, 0, 0, '大吉大利抢红包', '10', '0', '140.243.254.5', 1, 1, 1541569178, 1541581192);
INSERT INTO `env_user` VALUES (61, 'a123456', '123456', NULL, 10, '000100020003000a003d', 'h', 1, 0, 1541577927, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.104.6.53', 1, 1, 1541577927, 1541577927);
INSERT INTO `env_user` VALUES (62, 'zm123', '123456789', NULL, 18, '0001000200030012003e', '周华', 1, 0, 1541581192, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '124.228.103.191', 1, 1, 1541581192, 1541581192);
INSERT INTO `env_user` VALUES (63, 'hr5449', 'zxczxc100', NULL, 18, '0001000200030012003f', '数钱', 1, 0, 1541617493, 0, 1, NULL, 229.4300, 0, '', '', '', 0, 250, 0, 250, 904, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.104.63.200', 1, 1, 1541617493, 1542942700);
INSERT INTO `env_user` VALUES (64, 'har205918', 'har205918', NULL, 19, '00010002000300130040', 'har', 1, 0, 1541662025, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.104.6.120', 1, 1, 1541662025, 1541928207);
INSERT INTO `env_user` VALUES (65, '听说', 'lgh22222', NULL, 20, '00010002000300140041', '听说', 1, 0, 1541665472, 0, 1, NULL, 1000.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '117.136.75.107', 1, 1, 1541665472, 1541666624);
INSERT INTO `env_user` VALUES (66, '游乐园', '123456', NULL, 21, '00010002000300150042', '游乐园', 1, 0, 1541742957, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '172.104.101.185', 1, 1, 1541742957, 1541743325);
INSERT INTO `env_user` VALUES (67, '大地汇', '123456', NULL, 22, '00010002000300160043', '大地汇', 1, 0, 1541743035, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '172.104.101.185', 1, 1, 1541743035, 1541743329);
INSERT INTO `env_user` VALUES (68, 'zl5121314', 'zwj5121314', NULL, 12, '000100020003000c0044', '胖大海512', 1, 0, 1541754952, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 110, 0, 110, 444, 4, 0, 0, '大吉大利抢红包', '10', '0', '117.136.11.23', 1, 1, 1541754952, 1545106268);
INSERT INTO `env_user` VALUES (69, 'qr25839', '123456', NULL, 15, '000100020003000f0045', '满满', 1, 0, 1541825512, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '140.243.97.184', 1, 1, 1541825512, 1542460368);
INSERT INTO `env_user` VALUES (70, 'adg123123', 'aa123123', NULL, 15, '000100020003000f0046', '你好吵啊', 1, 0, 1541860489, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '218.86.95.71', 1, 1, 1541860489, 1542460366);
INSERT INTO `env_user` VALUES (71, 'ss1988', '5663989', NULL, 15, '000100020003000f0047', '呵呵', 1, 0, 1541925607, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 1, 0, 0, '大吉大利抢红包', '10', '0', '140.243.246.6', 1, 1, 1541925607, 1542460364);
INSERT INTO `env_user` VALUES (72, 'qr258369', 'qr258369', NULL, 15, '000100020003000f0048', '满满', 1, 0, 1541925965, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '140.243.31.165', 1, 1, 1541925965, 1542460361);
INSERT INTO `env_user` VALUES (79, 'daelim', '089898', NULL, 18, '0001000200030012004f', '画虎', 1, 0, 1542369594, 0, 1, NULL, 617.8000, 0, '', '', '', 0, 300, 0, 300, 449, 2, 0, 0, '大吉大利抢红包', '10', '0', '27.154.157.200', 1, 1, 1542369594, 1543736286);
INSERT INTO `env_user` VALUES (73, '666999', '666999', NULL, 15, '000100020003000f0049', 'gg', 1, 0, 1542026719, 0, 1, '/upload/User/73_avatar_url_1542621843.jpeg', 90197.3200, 0, '', '', '', 0, 3420, 0, 3420, 6679, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.104.6.56', 1, 1, 1542026719, 1542621965);
INSERT INTO `env_user` VALUES (74, '369369', '123456', NULL, 15, '000100020003000f004a', '11', 1, 0, 1542085140, 0, 1, '/upload/User/74_avatar_url_1542708641.jpeg', 66652.1320, 0, '', '', '', 0, 102180, 0, 102180, 78938, 1, 0, 0, '大吉大利抢红包', '10', '0', '59.57.166.59', 1, 1, 1542085140, 1543397435);
INSERT INTO `env_user` VALUES (75, '258258', '123456', NULL, 15, '000100020003000f004b', '12', 1, 0, 1542085198, 0, 1, '/upload/User/75_avatar_url_1542519951.jpeg', 97271.2100, 0, '', '', '', 0, 61330, 0, 61330, 83071, 2, 0, 0, '大吉大利抢红包', '10', '0', '178.128.169.233', 1, 1, 1542085198, 1542621961);
INSERT INTO `env_user` VALUES (76, '147147', '123456', NULL, 15, '000100020003000f004c', '21', 1, 0, 1542085246, 0, 1, '/upload/User/76_avatar_url_1542520333.png', 80763.1300, 0, '', '', '', 0, 61620, 0, 61620, 54139, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.104.6.37', 1, 1, 1542085246, 1542620492);
INSERT INTO `env_user` VALUES (77, '456456', '123456', NULL, 15, '000100020003000f004d', '22', 1, 0, 1542085301, 0, 1, '/upload/User/77_avatar_url_1542519868.jpeg', 68291.3600, 0, '', '', '', 0, 29710, 0, 29710, 56859, 0, 0, 0, '大吉大利抢红包', '10', '0', '211.97.131.123', 1, 1, 1542085301, 1542621815);
INSERT INTO `env_user` VALUES (78, '厦门 郑成功', '123456', NULL, 18, '0001000200030012004e', '编外警察', 1, 0, 1542278315, 0, 1, NULL, 403.6200, 0, '', '', '', 0, 430, 0, 430, 372, 0, 0, 0, '大吉大利抢红包', '10', '0', '58.18.243.251', 1, 1, 1542278315, 1542721068);
INSERT INTO `env_user` VALUES (80, 'aa9999', 'fwy9999', NULL, 15, '000100020003000f0050', '红钱汇', 1, 0, 1542398883, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '211.97.129.247', 1, 1, 1542398883, 1542550901);
INSERT INTO `env_user` VALUES (81, '逍遥游', 'Hxl1314520', NULL, 15, '000100020003000f0051', '樵夫', 1, 402274800, 1542471786, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '197.210.63.51', 1, 1, 1542471786, 1542472457);
INSERT INTO `env_user` VALUES (82, '789789', '123456', NULL, 15, '000100020003000f0052', '999', 1, 0, 1542475103, 0, 1, '/upload/User/82_avatar_url_1542591135.jpeg', 84994.1100, 0, '', '', '', 0, 47720, 0, 47720, 30632, 0, 0, 0, '大吉大利抢红包', '10', '0', '110.87.91.85', 1, 1, 1542475103, 1542719455);
INSERT INTO `env_user` VALUES (83, 'jc123', 'qq511461335', NULL, 18, '00010002000300120053', '坚持', 1, 0, 1542530964, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '27.152.130.143', 1, 1, 1542530964, 1542530964);
INSERT INTO `env_user` VALUES (84, '18050988880', '981870', NULL, 18, '00010002000300120054', 'cyy', 1, 0, 1542611408, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '140.243.180.234', 1, 1, 1542611408, 1542611408);
INSERT INTO `env_user` VALUES (85, '鱼儿', '123456', NULL, 23, '00010002000300170055', '鱼哥', 1, 0, 1542866576, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 2, 0, 0, '大吉大利抢红包', '10', '0', '211.97.129.92', 1, 1, 1542866576, 1544414497);
INSERT INTO `env_user` VALUES (86, 'qwe', '123', NULL, 15, '000100020003000f0056', '我在', 1, 0, 1542950512, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '117.136.7.101', 1, 1, 1542950512, 1542950512);
INSERT INTO `env_user` VALUES (87, 'Vicky', '123456', NULL, 16, '00010002000300100057', 'Vicky', 1, 0, 1543229390, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.104.63.42', 0, 1, 1543229390, 1544171193);
INSERT INTO `env_user` VALUES (88, '2571628074', 'gz1149716529', NULL, 16, '00010002000300100058', '狗子', 1, 0, 1543229843, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '113.26.85.171', 0, 1, 1543229843, 1544171201);
INSERT INTO `env_user` VALUES (89, '511461335', 'qq511461335', NULL, 18, '00010002000300120059', '冰哥', 1, 0, 1543235154, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '140.243.185.35', 1, 1, 1543235154, 1543235154);
INSERT INTO `env_user` VALUES (90, 'c528282', 'a123456', NULL, 15, '000100020003000f005a', '金', 1, 0, 1543308122, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '117.136.75.71', 1, 1, 1543308122, 1543308122);
INSERT INTO `env_user` VALUES (91, '霞霞', '12345678', NULL, 16, '0001000200030010005b', '小邋遢', 1, 0, 1543320839, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '112.97.63.11', 1, 1, 1543320839, 1543320839);
INSERT INTO `env_user` VALUES (92, '2416092154', 'wkw15361564655', NULL, 16, '0001000200030010005c', '我就是', 1, 0, 1543329035, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '116.25.190.77', 1, 1, 1543329035, 1543329219);
INSERT INTO `env_user` VALUES (93, 'motors001', '123456', NULL, 24, '0001000200030018005d', 'motors001', 1, 0, 1543386493, 0, 1, NULL, 990.5700, 0, '', '', '', 0, 10, 0, 10, 0, 5, 0, 0, '大吉大利抢红包', '10', '0', '59.57.167.140', 0, 1, 1543386493, 1543391426);
INSERT INTO `env_user` VALUES (94, 'cc528282', 'aa123456', NULL, 24, '0001000200030018005e', '鑫', 1, 0, 1543388113, 0, 1, NULL, 871.5400, 0, '', '', '', 0, 130, 0, 130, 2, 0, 0, 0, '大吉大利抢红包', '10', '0', '117.136.75.71', 0, 1, 1543388113, 1543508604);
INSERT INTO `env_user` VALUES (95, 'lu123', 'a123456', NULL, 24, '0001000200030018005f', '123', 1, 0, 1543388649, 0, 1, NULL, 993.8200, 0, '', '', '', 0, 10, 0, 10, 4, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.104.6.76', 0, 1, 1543388649, 1543390503);
INSERT INTO `env_user` VALUES (96, '123456', 'lxf123456', NULL, 24, '00010002000300180060', '新', 1, 725907600, 1543388692, 0, 1, NULL, 1000.3700, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.104.6.84', 0, 1, 1543388692, 1543389106);
INSERT INTO `env_user` VALUES (97, 'lu8899', 'a123456', NULL, 24, '00010002000300180061', '心', 1, 0, 1543389302, 0, 1, NULL, 1000.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.104.6.115', 0, 1, 1543389302, 1543389518);
INSERT INTO `env_user` VALUES (98, 'Cc123456', 'cc123', NULL, 24, '00010002000300180062', '玲', 1, 0, 1543391426, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '140.243.169.96', 1, 1, 1543391426, 1543391426);
INSERT INTO `env_user` VALUES (99, 'no1', '123456', NULL, 25, '00010002000300190063', 'no1', 1, 0, 1543576458, 0, 1, NULL, 1002.9300, 0, '', '', '', 0, 0, 0, 0, 0, 12, 0, 0, '大吉大利抢红包', '10', '0', '172.104.101.185', 1, 1, 1543576458, 1544278873);
INSERT INTO `env_user` VALUES (100, '12345566', '12345566', NULL, 25, '00010002000300190064', '高洪波', 1, 0, 1543578098, 0, 1, NULL, 13.1200, 0, '', '', '', 0, 30, 0, 30, 15, 0, 0, 0, '大吉大利抢红包', '10', '0', '130.105.63.113', 1, 1, 1543578098, 1544035194);
INSERT INTO `env_user` VALUES (101, 'lmt123', 'mt123456', NULL, 25, '00010002000300190065', '梦', 1, 0, 1543583466, 0, 1, NULL, 301.3900, 0, '', '', '', 0, 0, 0, 0, 1, 0, 0, 0, '大吉大利抢红包', '10', '0', '117.136.11.15', 1, 1, 1543583466, 1543587998);
INSERT INTO `env_user` VALUES (102, 'chang', 'qwe789', NULL, 25, '00010002000300190066', '啊常', 1, 0, 1543596003, 0, 1, NULL, 101.4200, 0, '', '', '', 0, 10, 0, 10, 2, 0, 0, 0, '大吉大利抢红包', '10', '0', '110.54.183.210', 1, 1, 1543596003, 1543652069);
INSERT INTO `env_user` VALUES (103, 'jiao01', '123456', NULL, 25, '00010002000300190067', '嘉', 1, 0, 1543600266, 0, 1, NULL, 101.2700, 0, '', '', '', 0, 0, 0, 0, 1, 0, 0, 0, '大吉大利抢红包', '10', '0', '130.105.63.113', 1, 1, 1543600266, 1543600991);
INSERT INTO `env_user` VALUES (104, 'yaotae', 'yao15816657851', NULL, 25, '00010002000300190068', 'yaotae', 1, 0, 1543637452, 0, 1, NULL, 100.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '120.230.108.119', 1, 1, 1543637452, 1543638228);
INSERT INTO `env_user` VALUES (105, '6205', '456321', NULL, 25, '00010002000300190069', '哥哥', 1, 0, 1543637740, 0, 1, NULL, 91.2000, 0, '', '', '', 0, 10, 0, 10, 1, 0, 0, 0, '大吉大利抢红包', '10', '0', '140.243.117.249', 1, 1, 1543637740, 1543640234);
INSERT INTO `env_user` VALUES (106, 'Jingts', 'qwe123', NULL, 25, '0001000200030019006a', 'You', 1, 0, 1543642033, 0, 1, NULL, 83.7300, 0, '', '', '', 0, 10, 0, 10, 4, 0, 0, 0, '大吉大利抢红包', '10', '0', '120.239.50.159', 1, 1, 1543642033, 1543642252);
INSERT INTO `env_user` VALUES (107, 'YY520', 'yy1212', NULL, 25, '0001000200030019006b', '丫丫', 1, 0, 1543642218, 0, 1, NULL, 93.9400, 0, '', '', '', 0, 10, 0, 10, 12, 0, 0, 0, '大吉大利抢红包', '10', '0', '175.43.10.131', 1, 1, 1543642218, 1543676261);
INSERT INTO `env_user` VALUES (108, 'xsjxiao', 'xsj950322', NULL, 25, '0001000200030019006c', 'Xsjxiao', 1, 0, 1543651813, 0, 1, NULL, 23.5100, 0, '', '', '', 0, 60, 0, 60, 15, 0, 0, 0, '大吉大利抢红包', '10', '0', '110.54.170.147', 1, 1, 1543651813, 1543714834);
INSERT INTO `env_user` VALUES (109, 'snabo1', '25871970', NULL, 27, '000100020003001b006d', 'Sna', 1, 0, 1543667990, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '103.242.57.41', 1, 1, 1543667990, 1544420994);
INSERT INTO `env_user` VALUES (110, 'amcm123', '123456', NULL, 25, '0001000200030019006e', '秘密', 1, 0, 1543673661, 0, 1, NULL, 78.8700, 0, '', '', '', 0, 10, 0, 10, 9, 0, 0, 0, '大吉大利抢红包', '10', '0', '110.54.214.136', 1, 1, 1543673661, 1543677937);
INSERT INTO `env_user` VALUES (111, 'superwilly', '123456', NULL, 26, '000100020003001a006f', 'uperwilly', 1, 0, 1543768542, 0, 1, NULL, 30.3600, 0, '', '', '', 0, 0, 0, 0, 0, 2, 0, 0, '大吉大利抢红包', '10', '0', '223.104.6.2', 1, 1, 1543768542, 1544606094);
INSERT INTO `env_user` VALUES (112, 'hhboos', 'hh1988610', NULL, 16, '00010002000300100070', '王者小宝', 1, 0, 1543779891, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '171.82.223.119', 1, 1, 1543779891, 1543779891);
INSERT INTO `env_user` VALUES (113, 'Vv168', 'Lbjnsy5@@@', NULL, 16, '00010002000300100071', '维', 1, 0, 1543797537, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.73.142.171', 1, 1, 1543797537, 1543797537);
INSERT INTO `env_user` VALUES (114, '大上海', '123456', NULL, 27, '000100020003001b0072', '大学生', 1, 0, 1543840154, 0, 1, NULL, 0.0100, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '140.243.173.151', 1, 1, 1543840154, 1544421064);
INSERT INTO `env_user` VALUES (115, 'liupeng123', '520zhe', NULL, 25, '00010002000300190073', 'pp', 1, 0, 1543850811, 0, 1, NULL, 94.0000, 0, '', '', '', 0, 100, 0, 100, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '117.136.88.31', 1, 1, 1543850811, 1544035194);
INSERT INTO `env_user` VALUES (116, '6212263602060446770', '616635294', NULL, 16, '00010002000300100074', '韦承鹏', 1, 0, 1543856293, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '112.96.70.94', 1, 1, 1543856293, 1543856293);
INSERT INTO `env_user` VALUES (117, '你大爷的', '123456', NULL, 27, '000100020003001b0075', '你大爷的', 1, 0, 1543931922, 0, 1, NULL, 0.2600, 0, '', '', '', 0, 0, 0, 0, 0, 1, 0, 0, '大吉大利抢红包', '10', '0', '117.28.103.116', 1, 1, 1543931922, 1544420957);
INSERT INTO `env_user` VALUES (118, '1314520', '123456', NULL, 27, '000100020003001b0076', '1314520', 1, 0, 1543936174, 0, 1, NULL, 0.5700, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.104.6.21', 1, 1, 1543936174, 1544169282);
INSERT INTO `env_user` VALUES (119, 'missakck', 'miss0225', NULL, 16, '00010002000300100077', '桃太郎', 1, 0, 1543988295, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.104.63.28', 1, 1, 1543988295, 1543988295);
INSERT INTO `env_user` VALUES (120, 'missak', 'miss0225', NULL, 16, '00010002000300100078', '桃太郎', 1, 0, 1543988405, 0, 1, NULL, 34.0700, 0, '', '', '', 0, 0, 0, 0, 4, 0, 0, 0, '大吉大利抢红包', '10', '0', '223.104.63.28', 1, 1, 1543988405, 1543988574);
INSERT INTO `env_user` VALUES (121, '隔壁老王', '123556', NULL, 15, '000100020003000f0079', '老王', 1, 0, 1544005077, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '140.243.162.226', 1, 1, 1544005077, 1544005077);
INSERT INTO `env_user` VALUES (122, 'hongbich1997', 'Hongbich1997', NULL, 15, '000100020003000f007a', 'Nana', 1, 0, 1544072766, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '171.233.103.62', 1, 1, 1544072766, 1544072766);
INSERT INTO `env_user` VALUES (123, '515106087', 'xiongbing', NULL, 27, '000100020003001b007b', 'abin', 1, 0, 1544089063, 0, 1, NULL, 0.5300, 0, '', '', '', 0, 0, 0, 0, 0, 3, 0, 0, '大吉大利抢红包', '10', '0', '211.97.128.99', 1, 1, 1544089063, 1544420948);
INSERT INTO `env_user` VALUES (124, 'Hongbich0309', 'hongbich1997', NULL, 15, '000100020003000f007c', '西瓜太郎', 1, 0, 1544094495, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '58.186.127.148', 1, 1, 1544094495, 1544094495);
INSERT INTO `env_user` VALUES (125, 'vicks', 'vicky', NULL, 15, '000100020003000f007d', 'missakck', 1, 0, 1544094695, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '117.136.40.229', 1, 1, 1544094695, 1544094695);
INSERT INTO `env_user` VALUES (126, 'yh2001812', 'yh001984', NULL, 15, '000100020003000f007e', 'YH', 1, 0, 1544106591, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '104.248.216.210', 1, 1, 1544106591, 1544106591);
INSERT INTO `env_user` VALUES (127, 'qxw12345', 'xu1234', NULL, 15, '000100020003000f007f', 'qxw1', 1, 0, 1544106733, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '104.248.216.210', 1, 1, 1544106733, 1544106733);
INSERT INTO `env_user` VALUES (128, 'yh001984', 'yh200812', NULL, 15, '000100020003000f0080', '玛戈壁', 1, 0, 1544107248, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '104.248.216.210', 1, 1, 1544107248, 1544107248);
INSERT INTO `env_user` VALUES (129, 'yh200812', 'yh001984', NULL, 27, '000100020003001b0081', '玛戈壁', 1, 0, 1544108883, 0, 1, NULL, 0.6200, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '211.20.153.141', 1, 1, 1544108883, 1544420940);
INSERT INTO `env_user` VALUES (130, 'r z 12345', 'xw1234', NULL, 27, '000100020003001b0082', 'QQ', 1, 0, 1544108893, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '211.20.153.141', 1, 1, 1544108893, 1544420937);
INSERT INTO `env_user` VALUES (131, 'ou12345', 'qxw12345', NULL, 27, '000100020003001b0083', '匹配', 1, 0, 1544109125, 0, 1, NULL, 0.5600, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '211.20.153.141', 1, 1, 1544109125, 1544420933);
INSERT INTO `env_user` VALUES (132, 'pp1472580', 'qwer123.', NULL, 27, '000100020003001b0084', 'qqwwee', 1, 0, 1544166375, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '183.24.164.117', 1, 1, 1544166374, 1544420920);
INSERT INTO `env_user` VALUES (133, '777888test', '123456', NULL, 27, '000100020003001b0085', '777888test', 1, 0, 1544257157, 0, 1, NULL, 0.2500, 0, '', '', '', 0, 0, 0, 0, 0, 4, 0, 0, '大吉大利抢红包', '10', '0', '211.97.131.20', 1, 1, 1544257157, 1546325897);
INSERT INTO `env_user` VALUES (134, '777888test11', '123456', NULL, 27, '000100020003001b0086', '777888test11', 1, 0, 1544257872, 0, 1, NULL, 180.5900, 0, '', '', '', 0, 0, 0, 0, 0, 1, 0, 0, '大吉大利抢红包', '10', '0', '46.101.10.56', 1, 1, 1544257872, 1546325681);
INSERT INTO `env_user` VALUES (135, 'xx 515106087', 'xiongbing', NULL, 27, '000100020003001b0087', '宾', 1, 0, 1544257883, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '117.136.75.85', 1, 1, 1544257883, 1544420902);
INSERT INTO `env_user` VALUES (136, 'wao12345', 'qxw12345', NULL, 27, '000100020003001b0088', 'Aq', 1, 0, 1544257970, 0, 1, NULL, 0.0900, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '61.216.166.151', 1, 1, 1544257970, 1544420898);
INSERT INTO `env_user` VALUES (137, 'aa515106087', '123456', NULL, 27, '000100020003001b0089', 'bingo ', 1, 0, 1544258036, 0, 1, NULL, 630.0600, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '117.136.75.85', 1, 1, 1544258036, 1544420892);
INSERT INTO `env_user` VALUES (138, 'qwe123asd', 'qwe123qwe', NULL, 25, '0001000200030019008a', '透', 1, 0, 1544278873, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '117.136.64.73', 1, 1, 1544278873, 1544278873);
INSERT INTO `env_user` VALUES (139, '200812', 'yh001984', NULL, 27, '000100020003001b008b', '', 1, 0, 1544414118, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '142.93.22.10', 1, 1, 1544414118, 1544420880);
INSERT INTO `env_user` VALUES (140, 'yc200812', 'yh001984', NULL, 27, '000100020003001b008c', '', 1, 0, 1544414497, 0, 1, NULL, 0.1800, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '142.93.22.10', 1, 1, 1544414497, 1544420874);
INSERT INTO `env_user` VALUES (141, 'xx515106087', '123456', NULL, 27, '000100020003001b008d', 'abing ', 1, 0, 1544415001, 0, 1, NULL, 0.0800, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '120.41.190.153', 1, 1, 1544415001, 1544623681);
INSERT INTO `env_user` VALUES (142, '胖胖红包', '123456', NULL, 31, '000100020003001f008e', '胖胖红包', 1, 0, 1544429855, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '27.154.175.167', 1, 1, 1544429855, 1544429874);
INSERT INTO `env_user` VALUES (143, 'akk111', '111akk', NULL, 15, '000100020003000f008f', '25335', 1, 0, 1544430054, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '140.243.204.7', 1, 1, 1544430054, 1544430054);
INSERT INTO `env_user` VALUES (144, '945875765', '945875765', NULL, 12, '000100020003000c0090', '皮球', 1, 0, 1544682859, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 900, 0, 900, 285, 3, 0, 0, '大吉大利抢红包', '10', '0', '211.97.131.247', 1, 1, 1544682859, 1545586410);
INSERT INTO `env_user` VALUES (145, '334455', '334455', NULL, 12, '000100020003000c0091', '小傻逼', 1, 0, 1544754275, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 200, 0, 200, 230, 1, 0, 0, '大吉大利抢红包', '10', '0', '211.97.129.219', 1, 1, 1544754275, 1545586404);
INSERT INTO `env_user` VALUES (146, '445566', '445566', NULL, 12, '000100020003000c0092', '二傻逼', 1, 0, 1544754336, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 300, 0, 300, 227, 0, 0, 0, '大吉大利抢红包', '10', '0', '211.97.129.219', 1, 1, 1544754336, 1545586397);
INSERT INTO `env_user` VALUES (147, '556677', '556677', NULL, 12, '000100020003000c0093', '三傻逼', 1, 0, 1544754421, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 400, 0, 400, 79, 1, 0, 0, '大吉大利抢红包', '10', '0', '211.97.129.219', 1, 1, 1544754421, 1545586389);
INSERT INTO `env_user` VALUES (148, '112233', '112233', NULL, 12, '000100020003000c0094', '比较变态', 1, 0, 1544755648, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 1, 0, 0, 0, '大吉大利抢红包', '10', '0', '140.243.215.38', 1, 1, 1544755648, 1544865588);
INSERT INTO `env_user` VALUES (149, 'sen520', 'zwj5121314', NULL, 12, '000100020003000c0095', '蜗牛', 1, 0, 1544756060, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 500, 0, 500, 220, 0, 0, 0, '大吉大利抢红包', '10', '0', '27.152.6.171', 1, 1, 1544756060, 1545106167);
INSERT INTO `env_user` VALUES (150, 'sen588', 'zwj5121314', NULL, 12, '000100020003000c0096', '蜗牛1', 1, 0, 1544757496, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 100, 0, 100, 293, 0, 0, 0, '大吉大利抢红包', '10', '0', '27.152.6.171', 1, 1, 1544757496, 1545106162);
INSERT INTO `env_user` VALUES (151, 'sen688', 'zwj5121314', NULL, 12, '000100020003000c0097', '蜗牛2', 1, 0, 1544757728, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 170, 0, 0, 0, '大吉大利抢红包', '10', '0', '27.152.6.171', 1, 1, 1544757728, 1545101797);
INSERT INTO `env_user` VALUES (152, 'sen788', 'zwj5121314', NULL, 12, '000100020003000c0098', '蜗牛3', 1, 0, 1544757953, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 100, 0, 100, 153, 0, 0, 0, '大吉大利抢红包', '10', '0', '27.152.6.171', 1, 1, 1544757953, 1545101792);
INSERT INTO `env_user` VALUES (153, '奇哥', '123456', NULL, 33, '00010002000300210099', '奇哥', 1, 0, 1544758071, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '59.61.10.67', 1, 1, 1544758071, 1544758195);
INSERT INTO `env_user` VALUES (154, '4188520', '666999', NULL, 12, '000100020003000c009a', '不将就', 1, 0, 1544861916, 0, 1, '/upload/User/154_avatar_url_1544862512.jpeg', 0.0000, 0, '', '', '', 0, 200, 0, 200, 156, 0, 0, 0, '大吉大利抢红包', '10', '0', '49.95.133.83', 1, 1, 1544861916, 1544865562);
INSERT INTO `env_user` VALUES (155, 'test', '123456', NULL, 12, '000100020003000c009b', '引发了', 1, 0, 1545012617, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 15, 0, 0, 0, '大吉大利抢红包', '10', '0', '27.152.6.171', 1, 1, 1545012617, 1545100483);
INSERT INTO `env_user` VALUES (156, '1234', '1234', NULL, 12, '000100020003000c009c', '咯哦', 1, 0, 1545014622, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 10, 0, 0, 0, '大吉大利抢红包', '10', '0', '27.152.6.171', 1, 1, 1545014622, 1545099922);
INSERT INTO `env_user` VALUES (157, '1235', '1235', NULL, 12, '000100020003000c009d', '科举', 1, 0, 1545014943, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 14, 0, 0, 0, '大吉大利抢红包', '10', '0', '27.152.6.171', 1, 1, 1545014943, 1545099911);
INSERT INTO `env_user` VALUES (158, '1255', '1255', NULL, 27, '000100020003001b009e', '困难', 1, 0, 1545016949, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '27.152.6.171', 1, 1, 1545016949, 1545032336);
INSERT INTO `env_user` VALUES (159, '12356', '12356', NULL, 12, '000100020003000c009f', '1', 1, 0, 1545585087, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 6, 1, 0, 0, '大吉大利抢红包', '10', '0', '211.97.131.39', 1, 1, 1545585087, 1545586421);
INSERT INTO `env_user` VALUES (160, '12357', '12357', NULL, 12, '000100020003000c00a0', '2', 1, 0, 1545585163, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 100, 0, 100, 5, 1, 0, 0, '大吉大利抢红包', '10', '0', '211.97.131.39', 1, 1, 1545585163, 1545586427);
INSERT INTO `env_user` VALUES (161, '12358', '12358', NULL, 12, '000100020003000c00a1', '3', 1, 0, 1545585225, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 100, 0, 100, 27, 1, 0, 0, '大吉大利抢红包', '10', '0', '211.97.131.39', 1, 1, 1545585225, 1545586434);
INSERT INTO `env_user` VALUES (162, '12359', '12359', NULL, 12, '000100020003000c00a2', '4', 1, 0, 1545585637, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 0, 0, 0, 1, 1, 0, 0, '大吉大利抢红包', '10', '0', '211.97.131.39', 1, 1, 1545585637, 1545586441);
INSERT INTO `env_user` VALUES (163, '12350', '12350', NULL, 12, '000100020003000c00a3', '5', 1, 0, 1545585718, 0, 1, NULL, 0.0000, 0, '', '', '', 0, 100, 0, 100, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '211.97.131.39', 1, 1, 1545585718, 1545997311);
INSERT INTO `env_user` VALUES (164, '老布布', '123456', NULL, 34, '000100020003002200a4', '小金刚', 1, 0, 1546094192, 0, 1, NULL, 1000.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '211.97.130.123', 1, 1, 1546094192, 1546148681);
INSERT INTO `env_user` VALUES (165, '56789', '56789', NULL, 15, '000100020003000f00a5', 'yyypiiij', 1, 0, 1550577298, 0, 1, NULL, 3000.0000, 0, '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, '大吉大利抢红包', '10', '0', '27.154.190.121', 1, 1, 1550577298, 1725369110);

-- ----------------------------
-- Table structure for env_user_action_log
-- ----------------------------
DROP TABLE IF EXISTS `env_user_action_log`;
CREATE TABLE `env_user_action_log`  (
  `id` bigint(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED NULL DEFAULT 0,
  `ip` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'ip',
  `action` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '行为',
  `value` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '行为数值',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 313 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_user_action_log
-- ----------------------------
INSERT INTO `env_user_action_log` VALUES (1, 111, '223.104.6.2', 'login', NULL, 1, 1543769237, 0);
INSERT INTO `env_user_action_log` VALUES (2, 111, '188.166.159.80', 'login', NULL, 1, 1543771193, 0);
INSERT INTO `env_user_action_log` VALUES (3, 50, '114.33.111.36', 'login', NULL, 1, 1543771289, 0);
INSERT INTO `env_user_action_log` VALUES (4, 111, '188.166.159.80', 'login', NULL, 1, 1543771601, 0);
INSERT INTO `env_user_action_log` VALUES (5, 111, '117.28.103.116', 'login', NULL, 1, 1543771872, 0);
INSERT INTO `env_user_action_log` VALUES (6, 111, '117.28.103.116', 'login', NULL, 1, 1543772264, 0);
INSERT INTO `env_user_action_log` VALUES (7, 50, '114.33.111.36', 'login', NULL, 1, 1543772833, 0);
INSERT INTO `env_user_action_log` VALUES (8, 111, '117.28.103.116', 'login', NULL, 1, 1543774929, 0);
INSERT INTO `env_user_action_log` VALUES (9, 111, '117.28.103.116', 'login', NULL, 1, 1543776543, 0);
INSERT INTO `env_user_action_log` VALUES (10, 111, '117.28.103.116', 'login', NULL, 1, 1543779179, 0);
INSERT INTO `env_user_action_log` VALUES (11, 36, '223.104.63.28', 'login', NULL, 1, 1543779700, 0);
INSERT INTO `env_user_action_log` VALUES (12, 111, '117.28.103.116', 'login', NULL, 1, 1543780533, 0);
INSERT INTO `env_user_action_log` VALUES (13, 111, '117.28.103.116', 'login', NULL, 1, 1543780968, 0);
INSERT INTO `env_user_action_log` VALUES (14, 112, '171.82.223.119', 'login', NULL, 1, 1543781593, 0);
INSERT INTO `env_user_action_log` VALUES (15, 36, '162.243.130.228', 'login', NULL, 1, 1543790037, 0);
INSERT INTO `env_user_action_log` VALUES (16, 111, '117.28.103.116', 'login', NULL, 1, 1543804466, 0);
INSERT INTO `env_user_action_log` VALUES (17, 111, '117.28.103.116', 'login', NULL, 1, 1543805155, 0);
INSERT INTO `env_user_action_log` VALUES (18, 105, '140.243.128.56', 'login', NULL, 1, 1543809161, 0);
INSERT INTO `env_user_action_log` VALUES (19, 79, '120.41.221.150', 'login', NULL, 1, 1543814084, 0);
INSERT INTO `env_user_action_log` VALUES (20, 46, '46.101.85.237', 'login', NULL, 1, 1543839812, 0);
INSERT INTO `env_user_action_log` VALUES (21, 111, '122.97.175.5', 'login', NULL, 1, 1543840061, 0);
INSERT INTO `env_user_action_log` VALUES (22, 114, '140.243.173.151', 'login', NULL, 1, 1543840239, 0);
INSERT INTO `env_user_action_log` VALUES (23, 80, '211.97.130.43', 'login', NULL, 1, 1543841498, 0);
INSERT INTO `env_user_action_log` VALUES (24, 112, '59.63.206.70', 'login', NULL, 1, 1543850835, 0);
INSERT INTO `env_user_action_log` VALUES (25, 36, '223.104.63.28', 'login', NULL, 1, 1543855336, 0);
INSERT INTO `env_user_action_log` VALUES (26, 36, '223.104.63.28', 'login', NULL, 1, 1543855751, 0);
INSERT INTO `env_user_action_log` VALUES (27, 111, '178.128.41.136', 'login', NULL, 1, 1543856146, 0);
INSERT INTO `env_user_action_log` VALUES (28, 111, '117.28.103.116', 'login', NULL, 1, 1543884454, 0);
INSERT INTO `env_user_action_log` VALUES (29, 111, '117.28.103.116', 'login', NULL, 1, 1543931773, 0);
INSERT INTO `env_user_action_log` VALUES (30, 117, '167.99.174.139', 'login', NULL, 1, 1543932719, 0);
INSERT INTO `env_user_action_log` VALUES (31, 117, '167.99.174.139', 'login', NULL, 1, 1543932834, 0);
INSERT INTO `env_user_action_log` VALUES (32, 118, '114.33.111.36', 'login', NULL, 1, 1543937109, 0);
INSERT INTO `env_user_action_log` VALUES (33, 111, '117.28.103.116', 'login', NULL, 1, 1543979972, 0);
INSERT INTO `env_user_action_log` VALUES (34, 111, '117.28.103.116', 'login', NULL, 1, 1543981118, 0);
INSERT INTO `env_user_action_log` VALUES (35, 118, '117.28.103.116', 'login', NULL, 1, 1543981494, 0);
INSERT INTO `env_user_action_log` VALUES (36, 118, '117.28.103.116', 'login', NULL, 1, 1543982138, 0);
INSERT INTO `env_user_action_log` VALUES (37, 118, '117.28.103.116', 'login', NULL, 1, 1543986440, 0);
INSERT INTO `env_user_action_log` VALUES (38, 36, '223.104.63.28', 'login', NULL, 1, 1543987746, 0);
INSERT INTO `env_user_action_log` VALUES (39, 118, '117.28.103.116', 'login', NULL, 1, 1543987866, 0);
INSERT INTO `env_user_action_log` VALUES (40, 111, '117.28.103.116', 'login', NULL, 1, 1543994745, 0);
INSERT INTO `env_user_action_log` VALUES (41, 117, '117.28.103.116', 'login', NULL, 1, 1543994817, 0);
INSERT INTO `env_user_action_log` VALUES (42, 118, '117.28.103.116', 'login', NULL, 1, 1543995149, 0);
INSERT INTO `env_user_action_log` VALUES (43, 117, '117.28.103.116', 'login', NULL, 1, 1543995248, 0);
INSERT INTO `env_user_action_log` VALUES (44, 111, '117.28.126.95', 'login', NULL, 1, 1544017264, 0);
INSERT INTO `env_user_action_log` VALUES (45, 111, '117.28.126.95', 'login', NULL, 1, 1544017462, 0);
INSERT INTO `env_user_action_log` VALUES (46, 100, '110.54.171.5', 'login', NULL, 1, 1544035135, 0);
INSERT INTO `env_user_action_log` VALUES (47, 122, '171.233.103.62', 'login', NULL, 1, 1544073533, 0);
INSERT INTO `env_user_action_log` VALUES (48, 117, '133.18.194.168', 'login', NULL, 1, 1544088990, 0);
INSERT INTO `env_user_action_log` VALUES (49, 123, '159.89.47.168', 'login', NULL, 1, 1544089367, 0);
INSERT INTO `env_user_action_log` VALUES (50, 123, '159.89.47.168', 'login', NULL, 1, 1544089578, 0);
INSERT INTO `env_user_action_log` VALUES (51, 122, '58.186.127.148', 'login', NULL, 1, 1544092514, 0);
INSERT INTO `env_user_action_log` VALUES (52, 36, '117.136.40.229', 'login', NULL, 1, 1544093220, 0);
INSERT INTO `env_user_action_log` VALUES (53, 36, '117.136.40.229', 'login', NULL, 1, 1544094412, 0);
INSERT INTO `env_user_action_log` VALUES (54, 125, '117.136.40.229', 'login', NULL, 1, 1544094868, 0);
INSERT INTO `env_user_action_log` VALUES (55, 36, '117.136.40.229', 'login', NULL, 1, 1544094963, 0);
INSERT INTO `env_user_action_log` VALUES (56, 119, '117.136.40.229', 'login', NULL, 1, 1544095349, 0);
INSERT INTO `env_user_action_log` VALUES (57, 125, '171.233.103.62', 'login', NULL, 1, 1544095415, 0);
INSERT INTO `env_user_action_log` VALUES (58, 120, '171.233.103.62', 'login', NULL, 1, 1544095584, 0);
INSERT INTO `env_user_action_log` VALUES (59, 120, '117.136.40.229', 'login', NULL, 1, 1544095982, 0);
INSERT INTO `env_user_action_log` VALUES (60, 127, '104.248.216.210', 'login', NULL, 1, 1544107205, 0);
INSERT INTO `env_user_action_log` VALUES (61, 128, '211.20.153.141', 'login', NULL, 1, 1544108783, 0);
INSERT INTO `env_user_action_log` VALUES (62, 131, '211.20.153.141', 'login', NULL, 1, 1544109310, 0);
INSERT INTO `env_user_action_log` VALUES (63, 111, '133.18.194.168', 'login', NULL, 1, 1544109400, 0);
INSERT INTO `env_user_action_log` VALUES (64, 131, '211.20.153.141', 'login', NULL, 1, 1544109745, 0);
INSERT INTO `env_user_action_log` VALUES (65, 129, '211.20.153.141', 'login', NULL, 1, 1544109853, 0);
INSERT INTO `env_user_action_log` VALUES (66, 131, '211.20.153.141', 'login', NULL, 1, 1544109913, 0);
INSERT INTO `env_user_action_log` VALUES (67, 129, '211.20.153.141', 'login', NULL, 1, 1544110851, 0);
INSERT INTO `env_user_action_log` VALUES (68, 129, '211.20.153.141', 'login', NULL, 1, 1544111100, 0);
INSERT INTO `env_user_action_log` VALUES (69, 131, '104.248.216.210', 'login', NULL, 1, 1544111332, 0);
INSERT INTO `env_user_action_log` VALUES (70, 129, '104.248.216.210', 'login', NULL, 1, 1544111384, 0);
INSERT INTO `env_user_action_log` VALUES (71, 129, '104.248.216.210', 'login', NULL, 1, 1544111533, 0);
INSERT INTO `env_user_action_log` VALUES (72, 131, '104.248.216.210', 'login', NULL, 1, 1544111653, 0);
INSERT INTO `env_user_action_log` VALUES (73, 131, '211.20.153.141', 'login', NULL, 1, 1544111866, 0);
INSERT INTO `env_user_action_log` VALUES (74, 129, '211.20.153.141', 'login', NULL, 1, 1544112044, 0);
INSERT INTO `env_user_action_log` VALUES (75, 131, '211.20.153.141', 'login', NULL, 1, 1544114106, 0);
INSERT INTO `env_user_action_log` VALUES (76, 129, '211.20.153.141', 'login', NULL, 1, 1544114148, 0);
INSERT INTO `env_user_action_log` VALUES (77, 123, '104.248.216.210', 'login', NULL, 1, 1544168417, 0);
INSERT INTO `env_user_action_log` VALUES (78, 129, '104.248.216.210', 'login', NULL, 1, 1544168422, 0);
INSERT INTO `env_user_action_log` VALUES (79, 131, '104.248.216.210', 'login', NULL, 1, 1544168473, 0);
INSERT INTO `env_user_action_log` VALUES (80, 131, '104.248.216.210', 'login', NULL, 1, 1544168707, 0);
INSERT INTO `env_user_action_log` VALUES (81, 111, '133.18.194.168', 'login', NULL, 1, 1544169137, 0);
INSERT INTO `env_user_action_log` VALUES (82, 118, '133.18.194.168', 'login', NULL, 1, 1544171203, 0);
INSERT INTO `env_user_action_log` VALUES (83, 111, '211.97.128.151', 'login', NULL, 1, 1544176064, 0);
INSERT INTO `env_user_action_log` VALUES (84, 129, '61.216.166.151', 'login', NULL, 1, 1544180679, 0);
INSERT INTO `env_user_action_log` VALUES (85, 131, '61.216.166.151', 'login', NULL, 1, 1544180695, 0);
INSERT INTO `env_user_action_log` VALUES (86, 129, '61.216.166.151', 'login', NULL, 1, 1544181373, 0);
INSERT INTO `env_user_action_log` VALUES (87, 129, '61.216.166.151', 'login', NULL, 1, 1544181554, 0);
INSERT INTO `env_user_action_log` VALUES (88, 131, '61.216.166.151', 'login', NULL, 1, 1544181629, 0);
INSERT INTO `env_user_action_log` VALUES (89, 131, '61.216.166.151', 'login', NULL, 1, 1544181733, 0);
INSERT INTO `env_user_action_log` VALUES (90, 129, '61.216.166.151', 'login', NULL, 1, 1544181885, 0);
INSERT INTO `env_user_action_log` VALUES (91, 131, '61.216.166.151', 'login', NULL, 1, 1544182028, 0);
INSERT INTO `env_user_action_log` VALUES (92, 131, '61.216.166.151', 'login', NULL, 1, 1544182721, 0);
INSERT INTO `env_user_action_log` VALUES (93, 132, '183.24.164.117', 'login', NULL, 1, 1544190152, 0);
INSERT INTO `env_user_action_log` VALUES (94, 39, '223.104.6.31', 'login', NULL, 1, 1544191785, 0);
INSERT INTO `env_user_action_log` VALUES (95, 134, '120.41.190.153', 'login', NULL, 1, 1544257957, 0);
INSERT INTO `env_user_action_log` VALUES (96, 136, '61.216.166.151', 'login', NULL, 1, 1544258004, 0);
INSERT INTO `env_user_action_log` VALUES (97, 136, '61.216.166.151', 'login', NULL, 1, 1544258043, 0);
INSERT INTO `env_user_action_log` VALUES (98, 137, '117.136.75.85', 'login', NULL, 1, 1544258105, 0);
INSERT INTO `env_user_action_log` VALUES (99, 136, '61.216.166.151', 'login', NULL, 1, 1544258764, 0);
INSERT INTO `env_user_action_log` VALUES (100, 100, '117.136.11.166', 'login', NULL, 1, 1544349605, 0);
INSERT INTO `env_user_action_log` VALUES (101, 50, '114.33.111.36', 'login', NULL, 1, 1544374744, 0);
INSERT INTO `env_user_action_log` VALUES (102, 111, '114.33.111.36', 'login', NULL, 1, 1544375188, 0);
INSERT INTO `env_user_action_log` VALUES (103, 133, '114.33.111.36', 'login', NULL, 1, 1544375346, 0);
INSERT INTO `env_user_action_log` VALUES (104, 133, '114.33.111.36', 'login', NULL, 1, 1544382287, 0);
INSERT INTO `env_user_action_log` VALUES (105, 134, '117.28.126.95', 'login', NULL, 1, 1544387398, 0);
INSERT INTO `env_user_action_log` VALUES (106, 134, '117.28.126.95', 'login', NULL, 1, 1544387928, 0);
INSERT INTO `env_user_action_log` VALUES (107, 133, '114.33.111.36', 'login', NULL, 1, 1544388568, 0);
INSERT INTO `env_user_action_log` VALUES (108, 134, '117.28.126.95', 'login', NULL, 1, 1544391490, 0);
INSERT INTO `env_user_action_log` VALUES (109, 133, '114.33.111.36', 'login', NULL, 1, 1544391537, 0);
INSERT INTO `env_user_action_log` VALUES (110, 129, '142.93.22.10', 'login', NULL, 1, 1544414184, 0);
INSERT INTO `env_user_action_log` VALUES (111, 129, '142.93.22.10', 'login', NULL, 1, 1544414335, 0);
INSERT INTO `env_user_action_log` VALUES (112, 140, '142.93.22.10', 'login', NULL, 1, 1544414573, 0);
INSERT INTO `env_user_action_log` VALUES (113, 134, '142.93.22.10', 'login', NULL, 1, 1544414886, 0);
INSERT INTO `env_user_action_log` VALUES (114, 140, '142.93.22.10', 'login', NULL, 1, 1544414944, 0);
INSERT INTO `env_user_action_log` VALUES (115, 140, '142.93.22.10', 'login', NULL, 1, 1544415273, 0);
INSERT INTO `env_user_action_log` VALUES (116, 141, '142.93.22.10', 'login', NULL, 1, 1544415373, 0);
INSERT INTO `env_user_action_log` VALUES (117, 134, '117.28.126.95', 'login', NULL, 1, 1544417702, 0);
INSERT INTO `env_user_action_log` VALUES (118, 134, '61.216.166.151', 'login', NULL, 1, 1544422619, 0);
INSERT INTO `env_user_action_log` VALUES (119, 46, '27.154.175.167', 'login', NULL, 1, 1544428989, 0);
INSERT INTO `env_user_action_log` VALUES (120, 14, '27.154.127.154', 'login', NULL, 1, 1544444004, 0);
INSERT INTO `env_user_action_log` VALUES (121, 14, '27.152.6.171', 'login', NULL, 1, 1544444831, 0);
INSERT INTO `env_user_action_log` VALUES (122, 14, '211.97.131.229', 'login', NULL, 1, 1544445507, 0);
INSERT INTO `env_user_action_log` VALUES (123, 33, '140.243.204.7', 'login', NULL, 1, 1544445625, 0);
INSERT INTO `env_user_action_log` VALUES (124, 33, '140.243.204.7', 'login', NULL, 1, 1544446399, 0);
INSERT INTO `env_user_action_log` VALUES (125, 14, '140.243.204.7', 'login', NULL, 1, 1544446775, 0);
INSERT INTO `env_user_action_log` VALUES (126, 14, '140.243.7.233', 'login', NULL, 1, 1544518180, 0);
INSERT INTO `env_user_action_log` VALUES (127, 134, '120.41.190.153', 'login', NULL, 1, 1544527421, 0);
INSERT INTO `env_user_action_log` VALUES (128, 14, '140.243.47.2', 'login', NULL, 1, 1544594152, 0);
INSERT INTO `env_user_action_log` VALUES (129, 111, '133.18.194.168', 'login', NULL, 1, 1544606003, 0);
INSERT INTO `env_user_action_log` VALUES (130, 134, '133.18.194.168', 'login', NULL, 1, 1544616016, 0);
INSERT INTO `env_user_action_log` VALUES (131, 133, '211.97.129.129', 'login', NULL, 1, 1544616017, 0);
INSERT INTO `env_user_action_log` VALUES (132, 133, '27.154.127.154', 'login', NULL, 1, 1544616172, 0);
INSERT INTO `env_user_action_log` VALUES (133, 141, '159.65.26.7', 'login', NULL, 1, 1544622773, 0);
INSERT INTO `env_user_action_log` VALUES (134, 141, '61.219.127.215', 'login', NULL, 1, 1544623247, 0);
INSERT INTO `env_user_action_log` VALUES (135, 134, '59.61.11.54', 'login', NULL, 1, 1544624207, 0);
INSERT INTO `env_user_action_log` VALUES (136, 134, '59.61.10.67', 'login', NULL, 1, 1544625997, 0);
INSERT INTO `env_user_action_log` VALUES (137, 33, '27.152.6.171', 'login', NULL, 1, 1544667663, 0);
INSERT INTO `env_user_action_log` VALUES (138, 33, '27.152.6.171', 'login', NULL, 1, 1544668926, 0);
INSERT INTO `env_user_action_log` VALUES (139, 33, '27.152.6.171', 'login', NULL, 1, 1544669051, 0);
INSERT INTO `env_user_action_log` VALUES (140, 33, '27.152.6.171', 'login', NULL, 1, 1544669064, 0);
INSERT INTO `env_user_action_log` VALUES (141, 33, '27.152.6.171', 'login', NULL, 1, 1544669089, 0);
INSERT INTO `env_user_action_log` VALUES (142, 33, '27.152.6.171', 'login', NULL, 1, 1544670486, 0);
INSERT INTO `env_user_action_log` VALUES (143, 134, '59.61.10.67', 'login', NULL, 1, 1544675310, 0);
INSERT INTO `env_user_action_log` VALUES (144, 14, '27.152.6.171', 'login', NULL, 1, 1544678413, 0);
INSERT INTO `env_user_action_log` VALUES (145, 79, '223.104.6.19', 'login', NULL, 1, 1544684703, 0);
INSERT INTO `env_user_action_log` VALUES (146, 68, '27.152.6.171', 'login', NULL, 1, 1544685277, 0);
INSERT INTO `env_user_action_log` VALUES (147, 33, '27.152.6.171', 'login', NULL, 1, 1544689265, 0);
INSERT INTO `env_user_action_log` VALUES (148, 134, '211.97.131.135', 'login', NULL, 1, 1544694736, 0);
INSERT INTO `env_user_action_log` VALUES (149, 50, '114.33.111.36', 'login', NULL, 1, 1544701123, 0);
INSERT INTO `env_user_action_log` VALUES (150, 68, '27.152.6.171', 'login', NULL, 1, 1544707654, 0);
INSERT INTO `env_user_action_log` VALUES (151, 111, '59.61.10.67', 'login', NULL, 1, 1544718084, 0);
INSERT INTO `env_user_action_log` VALUES (152, 134, '59.61.10.67', 'login', NULL, 1, 1544718316, 0);
INSERT INTO `env_user_action_log` VALUES (153, 50, '114.33.111.36', 'login', NULL, 1, 1544732438, 0);
INSERT INTO `env_user_action_log` VALUES (154, 33, '27.152.6.171', 'login', NULL, 1, 1544752834, 0);
INSERT INTO `env_user_action_log` VALUES (155, 144, '27.152.6.171', 'login', NULL, 1, 1544754203, 0);
INSERT INTO `env_user_action_log` VALUES (156, 133, '59.61.10.67', 'login', NULL, 1, 1544754955, 0);
INSERT INTO `env_user_action_log` VALUES (157, 68, '27.152.6.171', 'login', NULL, 1, 1544755117, 0);
INSERT INTO `env_user_action_log` VALUES (158, 145, '211.97.129.219', 'login', NULL, 1, 1544755174, 0);
INSERT INTO `env_user_action_log` VALUES (159, 146, '211.97.129.219', 'login', NULL, 1, 1544755309, 0);
INSERT INTO `env_user_action_log` VALUES (160, 145, '211.97.129.219', 'login', NULL, 1, 1544755429, 0);
INSERT INTO `env_user_action_log` VALUES (161, 134, '59.61.10.67', 'login', NULL, 1, 1544755449, 0);
INSERT INTO `env_user_action_log` VALUES (162, 144, '211.97.129.219', 'login', NULL, 1, 1544755536, 0);
INSERT INTO `env_user_action_log` VALUES (163, 68, '27.152.6.171', 'login', NULL, 1, 1544755718, 0);
INSERT INTO `env_user_action_log` VALUES (164, 68, '27.152.6.171', 'login', NULL, 1, 1544755738, 0);
INSERT INTO `env_user_action_log` VALUES (165, 68, '27.152.6.171', 'login', NULL, 1, 1544755781, 0);
INSERT INTO `env_user_action_log` VALUES (166, 149, '27.152.6.171', 'login', NULL, 1, 1544757306, 0);
INSERT INTO `env_user_action_log` VALUES (167, 145, '27.152.6.171', 'login', NULL, 1, 1544757455, 0);
INSERT INTO `env_user_action_log` VALUES (168, 146, '27.152.6.171', 'login', NULL, 1, 1544757519, 0);
INSERT INTO `env_user_action_log` VALUES (169, 147, '27.152.6.171', 'login', NULL, 1, 1544757581, 0);
INSERT INTO `env_user_action_log` VALUES (170, 68, '27.152.6.171', 'login', NULL, 1, 1544758153, 0);
INSERT INTO `env_user_action_log` VALUES (171, 148, '27.152.6.171', 'login', NULL, 1, 1544759367, 0);
INSERT INTO `env_user_action_log` VALUES (172, 33, '27.152.6.171', 'login', NULL, 1, 1544759818, 0);
INSERT INTO `env_user_action_log` VALUES (173, 149, '27.152.6.171', 'login', NULL, 1, 1544760613, 0);
INSERT INTO `env_user_action_log` VALUES (174, 133, '211.97.129.52', 'login', NULL, 1, 1544766275, 0);
INSERT INTO `env_user_action_log` VALUES (175, 133, '140.243.7.183', 'login', NULL, 1, 1544766813, 0);
INSERT INTO `env_user_action_log` VALUES (176, 134, '61.219.127.215', 'login', NULL, 1, 1544768304, 0);
INSERT INTO `env_user_action_log` VALUES (177, 50, '114.33.111.36', 'login', NULL, 1, 1544768386, 0);
INSERT INTO `env_user_action_log` VALUES (178, 133, '211.97.131.76', 'login', NULL, 1, 1544770783, 0);
INSERT INTO `env_user_action_log` VALUES (179, 33, '27.152.6.171', 'login', NULL, 1, 1544787875, 0);
INSERT INTO `env_user_action_log` VALUES (180, 144, '211.97.129.219', 'login', NULL, 1, 1544791838, 0);
INSERT INTO `env_user_action_log` VALUES (181, 133, '59.61.10.67', 'login', NULL, 1, 1544807928, 0);
INSERT INTO `env_user_action_log` VALUES (182, 133, '59.61.10.67', 'login', NULL, 1, 1544810003, 0);
INSERT INTO `env_user_action_log` VALUES (183, 133, '59.61.10.67', 'login', NULL, 1, 1544810311, 0);
INSERT INTO `env_user_action_log` VALUES (184, 133, '211.97.129.166', 'login', NULL, 1, 1544856600, 0);
INSERT INTO `env_user_action_log` VALUES (185, 144, '27.152.6.171', 'login', NULL, 1, 1544861241, 0);
INSERT INTO `env_user_action_log` VALUES (186, 68, '27.152.6.171', 'login', NULL, 1, 1544861502, 0);
INSERT INTO `env_user_action_log` VALUES (187, 145, '27.152.6.171', 'login', NULL, 1, 1544861713, 0);
INSERT INTO `env_user_action_log` VALUES (188, 149, '27.152.6.171', 'login', NULL, 1, 1544861742, 0);
INSERT INTO `env_user_action_log` VALUES (189, 146, '27.152.6.171', 'login', NULL, 1, 1544861766, 0);
INSERT INTO `env_user_action_log` VALUES (190, 150, '27.152.6.171', 'login', NULL, 1, 1544861800, 0);
INSERT INTO `env_user_action_log` VALUES (191, 147, '27.152.6.171', 'login', NULL, 1, 1544861810, 0);
INSERT INTO `env_user_action_log` VALUES (192, 151, '27.152.6.171', 'login', NULL, 1, 1544861864, 0);
INSERT INTO `env_user_action_log` VALUES (193, 152, '27.152.6.171', 'login', NULL, 1, 1544861899, 0);
INSERT INTO `env_user_action_log` VALUES (194, 149, '27.152.6.171', 'login', NULL, 1, 1544862264, 0);
INSERT INTO `env_user_action_log` VALUES (195, 33, '27.152.6.171', 'login', NULL, 1, 1544862366, 0);
INSERT INTO `env_user_action_log` VALUES (196, 145, '27.152.6.171', 'login', NULL, 1, 1544862445, 0);
INSERT INTO `env_user_action_log` VALUES (197, 144, '27.152.6.171', 'login', NULL, 1, 1544862555, 0);
INSERT INTO `env_user_action_log` VALUES (198, 154, '49.95.133.83', 'login', NULL, 1, 1544862562, 0);
INSERT INTO `env_user_action_log` VALUES (199, 145, '27.152.6.171', 'login', NULL, 1, 1544862612, 0);
INSERT INTO `env_user_action_log` VALUES (200, 146, '27.152.6.171', 'login', NULL, 1, 1544862678, 0);
INSERT INTO `env_user_action_log` VALUES (201, 144, '27.152.6.171', 'login', NULL, 1, 1544862886, 0);
INSERT INTO `env_user_action_log` VALUES (202, 68, '27.152.6.171', 'login', NULL, 1, 1544862993, 0);
INSERT INTO `env_user_action_log` VALUES (203, 145, '27.152.6.171', 'login', NULL, 1, 1544863067, 0);
INSERT INTO `env_user_action_log` VALUES (204, 149, '27.152.6.171', 'login', NULL, 1, 1544863136, 0);
INSERT INTO `env_user_action_log` VALUES (205, 150, '27.152.6.171', 'login', NULL, 1, 1544863239, 0);
INSERT INTO `env_user_action_log` VALUES (206, 150, '27.152.6.171', 'login', NULL, 1, 1544863256, 0);
INSERT INTO `env_user_action_log` VALUES (207, 151, '27.152.6.171', 'login', NULL, 1, 1544863468, 0);
INSERT INTO `env_user_action_log` VALUES (208, 144, '27.152.6.171', 'login', NULL, 1, 1544863541, 0);
INSERT INTO `env_user_action_log` VALUES (209, 152, '27.152.6.171', 'login', NULL, 1, 1544863656, 0);
INSERT INTO `env_user_action_log` VALUES (210, 68, '27.152.6.171', 'login', NULL, 1, 1544863904, 0);
INSERT INTO `env_user_action_log` VALUES (211, 149, '27.152.6.171', 'login', NULL, 1, 1544864466, 0);
INSERT INTO `env_user_action_log` VALUES (212, 154, '49.95.133.83', 'login', NULL, 1, 1544864916, 0);
INSERT INTO `env_user_action_log` VALUES (213, 68, '27.152.6.171', 'login', NULL, 1, 1544865472, 0);
INSERT INTO `env_user_action_log` VALUES (214, 151, '27.152.6.171', 'login', NULL, 1, 1544866740, 0);
INSERT INTO `env_user_action_log` VALUES (215, 144, '211.97.129.219', 'login', NULL, 1, 1544872022, 0);
INSERT INTO `env_user_action_log` VALUES (216, 144, '211.97.129.219', 'login', NULL, 1, 1544874835, 0);
INSERT INTO `env_user_action_log` VALUES (217, 144, '211.97.130.189', 'login', NULL, 1, 1544953601, 0);
INSERT INTO `env_user_action_log` VALUES (218, 144, '211.97.130.189', 'login', NULL, 1, 1544960899, 0);
INSERT INTO `env_user_action_log` VALUES (219, 33, '120.37.66.243', 'login', NULL, 1, 1544980224, 0);
INSERT INTO `env_user_action_log` VALUES (220, 33, '27.152.6.171', 'login', NULL, 1, 1545012414, 0);
INSERT INTO `env_user_action_log` VALUES (221, 155, '27.152.6.171', 'login', NULL, 1, 1545015216, 0);
INSERT INTO `env_user_action_log` VALUES (222, 68, '27.152.6.171', 'login', NULL, 1, 1545015259, 0);
INSERT INTO `env_user_action_log` VALUES (223, 149, '27.152.6.171', 'login', NULL, 1, 1545015445, 0);
INSERT INTO `env_user_action_log` VALUES (224, 150, '27.152.6.171', 'login', NULL, 1, 1545015568, 0);
INSERT INTO `env_user_action_log` VALUES (225, 150, '27.152.6.171', 'login', NULL, 1, 1545015592, 0);
INSERT INTO `env_user_action_log` VALUES (226, 151, '27.152.6.171', 'login', NULL, 1, 1545015826, 0);
INSERT INTO `env_user_action_log` VALUES (227, 14, '27.152.6.171', 'login', NULL, 1, 1545016767, 0);
INSERT INTO `env_user_action_log` VALUES (228, 133, '211.97.130.212', 'login', NULL, 1, 1545032451, 0);
INSERT INTO `env_user_action_log` VALUES (229, 144, '211.97.131.209', 'login', NULL, 1, 1545033248, 0);
INSERT INTO `env_user_action_log` VALUES (230, 50, '114.33.111.36', 'login', NULL, 1, 1545034492, 0);
INSERT INTO `env_user_action_log` VALUES (231, 68, '27.152.6.171', 'login', NULL, 1, 1545043231, 0);
INSERT INTO `env_user_action_log` VALUES (232, 33, '27.152.6.171', 'login', NULL, 1, 1545046587, 0);
INSERT INTO `env_user_action_log` VALUES (233, 50, '114.33.111.36', 'login', NULL, 1, 1545065891, 0);
INSERT INTO `env_user_action_log` VALUES (234, 144, '27.152.7.162', 'login', NULL, 1, 1545100854, 0);
INSERT INTO `env_user_action_log` VALUES (235, 145, '27.152.7.162', 'login', NULL, 1, 1545100912, 0);
INSERT INTO `env_user_action_log` VALUES (236, 146, '27.152.7.162', 'login', NULL, 1, 1545100968, 0);
INSERT INTO `env_user_action_log` VALUES (237, 147, '27.152.7.162', 'login', NULL, 1, 1545101029, 0);
INSERT INTO `env_user_action_log` VALUES (238, 149, '27.152.7.162', 'login', NULL, 1, 1545101176, 0);
INSERT INTO `env_user_action_log` VALUES (239, 150, '27.152.7.162', 'login', NULL, 1, 1545101313, 0);
INSERT INTO `env_user_action_log` VALUES (240, 151, '27.152.7.162', 'login', NULL, 1, 1545101381, 0);
INSERT INTO `env_user_action_log` VALUES (241, 152, '27.152.7.162', 'login', NULL, 1, 1545101456, 0);
INSERT INTO `env_user_action_log` VALUES (242, 68, '27.152.7.162', 'login', NULL, 1, 1545103697, 0);
INSERT INTO `env_user_action_log` VALUES (243, 33, '27.152.7.162', 'login', NULL, 1, 1545103817, 0);
INSERT INTO `env_user_action_log` VALUES (244, 146, '27.152.7.162', 'login', NULL, 1, 1545103950, 0);
INSERT INTO `env_user_action_log` VALUES (245, 149, '27.152.7.162', 'login', NULL, 1, 1545103964, 0);
INSERT INTO `env_user_action_log` VALUES (246, 145, '27.152.7.162', 'login', NULL, 1, 1545103980, 0);
INSERT INTO `env_user_action_log` VALUES (247, 150, '27.152.7.162', 'login', NULL, 1, 1545104013, 0);
INSERT INTO `env_user_action_log` VALUES (248, 144, '27.152.7.162', 'login', NULL, 1, 1545104045, 0);
INSERT INTO `env_user_action_log` VALUES (249, 144, '27.152.7.162', 'login', NULL, 1, 1545104061, 0);
INSERT INTO `env_user_action_log` VALUES (250, 145, '27.152.7.162', 'login', NULL, 1, 1545105593, 0);
INSERT INTO `env_user_action_log` VALUES (251, 146, '27.152.7.162', 'login', NULL, 1, 1545105625, 0);
INSERT INTO `env_user_action_log` VALUES (252, 147, '27.152.7.162', 'login', NULL, 1, 1545105677, 0);
INSERT INTO `env_user_action_log` VALUES (253, 145, '27.152.7.162', 'login', NULL, 1, 1545105711, 0);
INSERT INTO `env_user_action_log` VALUES (254, 149, '27.152.7.162', 'login', NULL, 1, 1545105745, 0);
INSERT INTO `env_user_action_log` VALUES (255, 144, '27.152.7.162', 'login', NULL, 1, 1545105755, 0);
INSERT INTO `env_user_action_log` VALUES (256, 68, '27.152.7.162', 'login', NULL, 1, 1545105872, 0);
INSERT INTO `env_user_action_log` VALUES (257, 149, '27.152.7.162', 'login', NULL, 1, 1545108770, 0);
INSERT INTO `env_user_action_log` VALUES (258, 68, '27.152.7.162', 'login', NULL, 1, 1545275640, 0);
INSERT INTO `env_user_action_log` VALUES (259, 45, '110.87.84.83', 'login', NULL, 1, 1545283582, 0);
INSERT INTO `env_user_action_log` VALUES (260, 33, '140.243.56.213', 'login', NULL, 1, 1545304144, 0);
INSERT INTO `env_user_action_log` VALUES (261, 133, '223.104.6.48', 'login', NULL, 1, 1545308504, 0);
INSERT INTO `env_user_action_log` VALUES (262, 134, '211.97.131.119', 'login', NULL, 1, 1545308713, 0);
INSERT INTO `env_user_action_log` VALUES (263, 133, '159.65.198.207', 'login', NULL, 1, 1545312042, 0);
INSERT INTO `env_user_action_log` VALUES (264, 133, '61.216.166.151', 'login', NULL, 1, 1545313485, 0);
INSERT INTO `env_user_action_log` VALUES (265, 134, '59.57.196.140', 'login', NULL, 1, 1545313635, 0);
INSERT INTO `env_user_action_log` VALUES (266, 134, '110.87.84.83', 'login', NULL, 1, 1545363670, 0);
INSERT INTO `env_user_action_log` VALUES (267, 134, '223.104.6.4', 'login', NULL, 1, 1545389133, 0);
INSERT INTO `env_user_action_log` VALUES (268, 133, '211.97.131.171', 'login', NULL, 1, 1545389708, 0);
INSERT INTO `env_user_action_log` VALUES (269, 133, '223.104.6.4', 'login', NULL, 1, 1545389982, 0);
INSERT INTO `env_user_action_log` VALUES (270, 133, '223.104.6.4', 'login', NULL, 1, 1545390008, 0);
INSERT INTO `env_user_action_log` VALUES (271, 133, '140.243.137.208', 'login', NULL, 1, 1545390211, 0);
INSERT INTO `env_user_action_log` VALUES (272, 39, '106.17.117.139', 'login', NULL, 1, 1545416188, 0);
INSERT INTO `env_user_action_log` VALUES (273, 39, '223.139.48.62', 'login', NULL, 1, 1545440852, 0);
INSERT INTO `env_user_action_log` VALUES (274, 36, '175.96.80.104', 'login', NULL, 1, 1545452654, 0);
INSERT INTO `env_user_action_log` VALUES (275, 144, '27.152.7.162', 'login', NULL, 1, 1545465493, 0);
INSERT INTO `env_user_action_log` VALUES (276, 36, '42.77.76.145', 'login', NULL, 1, 1545472746, 0);
INSERT INTO `env_user_action_log` VALUES (277, 33, '211.97.130.148', 'login', NULL, 1, 1545481095, 0);
INSERT INTO `env_user_action_log` VALUES (278, 144, '211.97.131.39', 'login', NULL, 1, 1545579508, 0);
INSERT INTO `env_user_action_log` VALUES (279, 145, '211.97.131.39', 'login', NULL, 1, 1545585016, 0);
INSERT INTO `env_user_action_log` VALUES (280, 161, '211.97.131.39', 'login', NULL, 1, 1545585570, 0);
INSERT INTO `env_user_action_log` VALUES (281, 163, '211.97.131.39', 'login', NULL, 1, 1545585865, 0);
INSERT INTO `env_user_action_log` VALUES (282, 161, '211.97.131.39', 'login', NULL, 1, 1545585903, 0);
INSERT INTO `env_user_action_log` VALUES (283, 160, '211.97.131.39', 'login', NULL, 1, 1545585949, 0);
INSERT INTO `env_user_action_log` VALUES (284, 161, '211.97.131.39', 'login', NULL, 1, 1545585994, 0);
INSERT INTO `env_user_action_log` VALUES (285, 162, '211.97.131.39', 'login', NULL, 1, 1545586032, 0);
INSERT INTO `env_user_action_log` VALUES (286, 159, '211.97.131.39', 'login', NULL, 1, 1545586138, 0);
INSERT INTO `env_user_action_log` VALUES (287, 145, '211.97.131.39', 'login', NULL, 1, 1545586180, 0);
INSERT INTO `env_user_action_log` VALUES (288, 146, '211.97.131.39', 'login', NULL, 1, 1545586218, 0);
INSERT INTO `env_user_action_log` VALUES (289, 147, '211.97.131.39', 'login', NULL, 1, 1545586251, 0);
INSERT INTO `env_user_action_log` VALUES (290, 144, '211.97.131.39', 'login', NULL, 1, 1545643697, 0);
INSERT INTO `env_user_action_log` VALUES (291, 144, '211.97.130.68', 'login', NULL, 1, 1545717839, 0);
INSERT INTO `env_user_action_log` VALUES (292, 68, '27.152.6.10', 'login', NULL, 1, 1545883839, 0);
INSERT INTO `env_user_action_log` VALUES (293, 50, '114.33.111.36', 'login', NULL, 1, 1545898193, 0);
INSERT INTO `env_user_action_log` VALUES (294, 50, '114.33.111.36', 'login', NULL, 1, 1545898230, 0);
INSERT INTO `env_user_action_log` VALUES (295, 68, '27.152.6.10', 'login', NULL, 1, 1545901339, 0);
INSERT INTO `env_user_action_log` VALUES (296, 133, '110.87.86.39', 'login', NULL, 1, 1545901817, 0);
INSERT INTO `env_user_action_log` VALUES (297, 134, '110.87.86.39', 'login', NULL, 1, 1545901888, 0);
INSERT INTO `env_user_action_log` VALUES (298, 133, '110.87.86.39', 'login', NULL, 1, 1545901994, 0);
INSERT INTO `env_user_action_log` VALUES (299, 134, '133.18.194.168', 'login', NULL, 1, 1545915006, 0);
INSERT INTO `env_user_action_log` VALUES (300, 134, '110.87.86.39', 'login', NULL, 1, 1545928427, 0);
INSERT INTO `env_user_action_log` VALUES (301, 134, '133.18.194.168', 'login', NULL, 1, 1545928855, 0);
INSERT INTO `env_user_action_log` VALUES (302, 133, '223.104.6.20', 'login', NULL, 1, 1546085774, 0);
INSERT INTO `env_user_action_log` VALUES (303, 133, '110.87.86.39', 'login', NULL, 1, 1546085953, 0);
INSERT INTO `env_user_action_log` VALUES (304, 133, '110.87.86.39', 'login', NULL, 1, 1546088054, 0);
INSERT INTO `env_user_action_log` VALUES (305, 164, '27.154.2.210', 'login', NULL, 1, 1546094540, 0);
INSERT INTO `env_user_action_log` VALUES (306, 50, '114.33.111.36', 'login', NULL, 1, 1546105773, 0);
INSERT INTO `env_user_action_log` VALUES (307, 134, '110.87.86.39', 'login', NULL, 1, 1546105908, 0);
INSERT INTO `env_user_action_log` VALUES (308, 134, '133.18.194.168', 'login', NULL, 1, 1546190952, 0);
INSERT INTO `env_user_action_log` VALUES (309, 134, '211.97.130.19', 'login', NULL, 1, 1546325514, 0);
INSERT INTO `env_user_action_log` VALUES (310, 133, '133.18.194.168', 'login', NULL, 1, 1546325808, 0);
INSERT INTO `env_user_action_log` VALUES (311, 50, '109.70.100.18', 'login', NULL, 1, 1548349525, 0);
INSERT INTO `env_user_action_log` VALUES (312, 1, '127.0.0.1', 'login', NULL, 1, 1725346400, 0);

-- ----------------------------
-- Table structure for env_user_card
-- ----------------------------
DROP TABLE IF EXISTS `env_user_card`;
CREATE TABLE `env_user_card`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED NULL DEFAULT 0,
  `room_id` int(10) UNSIGNED NULL DEFAULT 0,
  `pwd` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `score` decimal(15, 4) NULL DEFAULT NULL,
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Table structure for env_user_contact
-- ----------------------------
DROP TABLE IF EXISTS `env_user_contact`;
CREATE TABLE `env_user_contact`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED NULL DEFAULT 0,
  `mail` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `mobile` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `wechat` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 83 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of env_user_contact
-- ----------------------------
INSERT INTO `env_user_contact` VALUES (1, 1, '', '0928175310', 'badsenior', 1, 1535135849, 1540567210);
INSERT INTO `env_user_contact` VALUES (2, 7, '', '', '', 1, 1535166861, 0);
INSERT INTO `env_user_contact` VALUES (3, 2, '', '1234567890', 'wewe', 1, 1535175866, 1535175881);
INSERT INTO `env_user_contact` VALUES (4, 10, '', '', '', 1, 1539854765, 0);
INSERT INTO `env_user_contact` VALUES (5, 12, '', '', '', 1, 1539942243, 0);
INSERT INTO `env_user_contact` VALUES (6, 13, '', '', '', 1, 1539942545, 0);
INSERT INTO `env_user_contact` VALUES (7, 20, '', '', '', 1, 1540296058, 0);
INSERT INTO `env_user_contact` VALUES (8, 6, '', '', '', 1, 1540305032, 0);
INSERT INTO `env_user_contact` VALUES (9, 8, '', '13599916845', '3939889', 1, 1540313969, 1540809723);
INSERT INTO `env_user_contact` VALUES (10, 9, '', '', '', 1, 1540319847, 0);
INSERT INTO `env_user_contact` VALUES (11, 15, '', '', '', 1, 1540367845, 0);
INSERT INTO `env_user_contact` VALUES (12, 14, '', '', '', 1, 1540379744, 0);
INSERT INTO `env_user_contact` VALUES (13, 4, '', '', '', 1, 1540698022, 0);
INSERT INTO `env_user_contact` VALUES (14, 16, '', 'Tyy', 'Ftg', 1, 1540741700, 1540824483);
INSERT INTO `env_user_contact` VALUES (15, 5, '', '', '', 1, 1540971375, 0);
INSERT INTO `env_user_contact` VALUES (16, 3, '', '', '', 1, 1541065969, 0);
INSERT INTO `env_user_contact` VALUES (17, 22, '', '18528825252', 'sop339339', 1, 1541131296, 1541131344);
INSERT INTO `env_user_contact` VALUES (18, 21, '', '15808364499', 'sop00001', 1, 1541134006, 1541134049);
INSERT INTO `env_user_contact` VALUES (19, 25, '', '13866699988', 'sop334455', 1, 1541135988, 1541136028);
INSERT INTO `env_user_contact` VALUES (20, 24, '', '18522334488', 'sop223344', 1, 1541136191, 1541136280);
INSERT INTO `env_user_contact` VALUES (21, 23, '', '15911223355', 'sop112233', 1, 1541136424, 1541136452);
INSERT INTO `env_user_contact` VALUES (22, 32, '', '', '', 1, 1541389148, 0);
INSERT INTO `env_user_contact` VALUES (23, 38, '', '', '', 1, 1541432330, 0);
INSERT INTO `env_user_contact` VALUES (24, 41, '', '', '', 1, 1541486772, 0);
INSERT INTO `env_user_contact` VALUES (25, 42, '', '', '', 1, 1541496139, 0);
INSERT INTO `env_user_contact` VALUES (26, 43, '', '', '', 1, 1541503494, 0);
INSERT INTO `env_user_contact` VALUES (27, 47, '', '15017195797', '15017195797', 1, 1541503995, 1541504150);
INSERT INTO `env_user_contact` VALUES (28, 44, '', '', '', 1, 1541504919, 0);
INSERT INTO `env_user_contact` VALUES (29, 50, '', '', '', 1, 1541505179, 0);
INSERT INTO `env_user_contact` VALUES (30, 46, '', '123346789999', '4445566', 1, 1541505332, 1542273619);
INSERT INTO `env_user_contact` VALUES (31, 45, '', '', '', 1, 1541505451, 0);
INSERT INTO `env_user_contact` VALUES (32, 31, '', '', '', 1, 1541505592, 0);
INSERT INTO `env_user_contact` VALUES (33, 51, '', '', '', 1, 1541508788, 0);
INSERT INTO `env_user_contact` VALUES (34, 54, '', '13829090889', 'lsq02888', 1, 1541516151, 1541529641);
INSERT INTO `env_user_contact` VALUES (35, 53, '', '', '', 1, 1541516306, 0);
INSERT INTO `env_user_contact` VALUES (36, 55, '', '', '', 1, 1541518383, 0);
INSERT INTO `env_user_contact` VALUES (37, 58, '', '', '', 1, 1541541783, 0);
INSERT INTO `env_user_contact` VALUES (38, 52, '', '', '', 1, 1541574618, 0);
INSERT INTO `env_user_contact` VALUES (39, 61, '', '', '', 1, 1541578363, 0);
INSERT INTO `env_user_contact` VALUES (40, 65, '', '', '', 1, 1541665536, 0);
INSERT INTO `env_user_contact` VALUES (41, 33, '', '', '', 1, 1541753769, 0);
INSERT INTO `env_user_contact` VALUES (42, 66, '', '', '', 1, 1541811404, 0);
INSERT INTO `env_user_contact` VALUES (43, 39, '', '', '', 1, 1541952596, 0);
INSERT INTO `env_user_contact` VALUES (44, 75, '', '', '', 1, 1542085372, 0);
INSERT INTO `env_user_contact` VALUES (45, 74, '', '', '', 1, 1542085372, 0);
INSERT INTO `env_user_contact` VALUES (46, 78, '', '', '', 1, 1542280119, 0);
INSERT INTO `env_user_contact` VALUES (47, 79, '', '', '', 1, 1542369660, 0);
INSERT INTO `env_user_contact` VALUES (48, 80, '', '', '', 1, 1542398936, 0);
INSERT INTO `env_user_contact` VALUES (49, 81, '', '13532333361', 'hql0007', 1, 1542471810, 1542472457);
INSERT INTO `env_user_contact` VALUES (50, 77, '', '', '', 1, 1542519814, 0);
INSERT INTO `env_user_contact` VALUES (51, 76, '', '', '', 1, 1542519919, 0);
INSERT INTO `env_user_contact` VALUES (52, 83, '', '', '', 1, 1542530976, 0);
INSERT INTO `env_user_contact` VALUES (53, 82, '', '', '', 1, 1542547720, 0);
INSERT INTO `env_user_contact` VALUES (54, 84, '', '', '', 1, 1542611434, 0);
INSERT INTO `env_user_contact` VALUES (55, 73, '', '', '', 1, 1542621800, 0);
INSERT INTO `env_user_contact` VALUES (56, 36, '', '', '', 1, 1543227848, 0);
INSERT INTO `env_user_contact` VALUES (57, 87, '', '', '', 1, 1543229407, 0);
INSERT INTO `env_user_contact` VALUES (58, 90, '', '', '', 1, 1543309628, 0);
INSERT INTO `env_user_contact` VALUES (59, 91, '', '', '', 1, 1543321005, 0);
INSERT INTO `env_user_contact` VALUES (60, 92, '', '17818007494', 'w 13418833989', 1, 1543329076, 1543329219);
INSERT INTO `env_user_contact` VALUES (61, 93, '', '', '', 1, 1543387009, 0);
INSERT INTO `env_user_contact` VALUES (62, 94, '', '', '', 1, 1543388186, 0);
INSERT INTO `env_user_contact` VALUES (63, 96, '', '15960300995', '15960300995', 1, 1543388703, 1543388771);
INSERT INTO `env_user_contact` VALUES (64, 95, '', '', '', 1, 1543389066, 0);
INSERT INTO `env_user_contact` VALUES (65, 99, '', '', '', 1, 1543577967, 0);
INSERT INTO `env_user_contact` VALUES (66, 100, '', '', '', 1, 1543586561, 0);
INSERT INTO `env_user_contact` VALUES (67, 107, '', '', '', 1, 1543642233, 0);
INSERT INTO `env_user_contact` VALUES (68, 109, '', '', '', 1, 1543667996, 0);
INSERT INTO `env_user_contact` VALUES (69, 110, '', '', '', 1, 1543673750, 0);
INSERT INTO `env_user_contact` VALUES (70, 111, '', '18899236553', 'ffyuihg333', 1, 1543771880, 1544606094);
INSERT INTO `env_user_contact` VALUES (71, 112, '', '', '', 1, 1543779898, 0);
INSERT INTO `env_user_contact` VALUES (72, 113, '', '', '', 1, 1543797552, 0);
INSERT INTO `env_user_contact` VALUES (73, 115, '', '', '', 1, 1543850819, 0);
INSERT INTO `env_user_contact` VALUES (74, 122, '', '', '', 1, 1544072779, 0);
INSERT INTO `env_user_contact` VALUES (75, 119, '', '', '', 1, 1544095361, 0);
INSERT INTO `env_user_contact` VALUES (76, 120, '', '', '', 1, 1544095629, 0);
INSERT INTO `env_user_contact` VALUES (77, 132, '', '', '', 1, 1544190157, 0);
INSERT INTO `env_user_contact` VALUES (78, 68, '', '', '', 1, 1544755134, 0);
INSERT INTO `env_user_contact` VALUES (79, 148, '', '', '', 1, 1544755679, 0);
INSERT INTO `env_user_contact` VALUES (80, 153, '', '', '', 1, 1544758077, 0);
INSERT INTO `env_user_contact` VALUES (81, 154, '', '15862680829', '1824188520', 1, 1544861990, 1544862219);
INSERT INTO `env_user_contact` VALUES (82, 35, '', '', '', 1, 1725368004, 0);

-- ----------------------------
-- Table structure for env_user_group
-- ----------------------------
DROP TABLE IF EXISTS `env_user_group`;
CREATE TABLE `env_user_group`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(80) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `rules` text CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL,
  `sn` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `ico` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `type` int(11) NULL DEFAULT 0,
  `ov` int(11) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 20 CHARACTER SET = utf8 COLLATE = utf8_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_user_group
-- ----------------------------
INSERT INTO `env_user_group` VALUES (2, '管理', 'adminlogin,sys_set,sys_base,sys_ban,sys_automsg,sys_notice,sys_log,sys_chatlog,sys_prize,ip_blacklist,room_guanli,room_lists,room_kefu,room_adddel,apps_module,app_video,app_course,apps_vote,apps_rotate,apps_hongbao,create_luckcode,apps_tixian,tixian_list,tixian_handle,users_admin,users_robot,robot_list,robot_add,robot_del,robot_edit,users_my,ban_users,users_manage,users_list,users_add,users_del,users_edit,users_excel,set_user_group,users_tuiguang,users_group,app_admin,app_list,apps_hd,apps_wt,apps_jyts,apps_scpl,apps_files,apps_manage,tongji_reg,tongji_t,tongji_user,tongji_l,tongji_online,tongji_h,tongji_today,mobile_guanli,mobile_column,msg_send,msg_ptp,send_img,qt_admin,room_admin,rebots_msg,user_kick,user_info,user_info_gl,def_videosrc,msg_priv,msg_audit,ban_speak,msg_block,app_column,hd_view,hd_add,wt_add,wt_view,wt_re,jyts_view,jyts_add,scpl_view,scpl_add,files_view,files_add', '超级系统管理员', '/template/room/images/group_ico_admin.png', 0, 2);
INSERT INTO `env_user_group` VALUES (19, '游客', 'app_column,hd_view,wt_view,jyts_view', '未知访客', '/upload/upfile/day_160913/201609130045112319.png', 0, 0);
INSERT INTO `env_user_group` VALUES (1, '会员 ', 'msg_send,msg_ptp,send_img,qt_admin,msg_priv,hd_view,wt_add,wt_view,jyts_view,scpl_view', '注册用户', '/upload/upfile/day_160913/201609130046111729.png', 0, 1);
INSERT INTO `env_user_group` VALUES (3, '助理', 'adminlogin,sys_ban,users_admin,users_my,tongji_reg,msg_send,msg_ptp,send_img,room_admin,rebots_msg,user_kick,user_info,user_info_gl,msg_priv,msg_audit,msg_block,hd_view,wt_view,wt_re,jyts_view,scpl_view,files_view', '助理金融分析师', '/upload/upfile/day_150707/201507071205481781.png', 0, 3);
INSERT INTO `env_user_group` VALUES (4, '讲师', 'apps_wt,apps_scpl,apps_jyts,apps_hd,apps_files,adminlogin,wt_view,wt_re,user_kick,scpl_view,scpl_add,room_admin,msg_send,msg_block,msg_audit,jyts_view,jyts_add,hd_view,hd_add,files_view,files_add,def_videosrc', '高级金融分析师', '/upload/upfile/day_150707/201507071205573052.png', 0, 4);
INSERT INTO `env_user_group` VALUES (17, '房间管理员', 'adminlogin,sys_set,sys_ban,sys_automsg,sys_notice,sys_log,sys_chatlog,room_guanli,room_lists,room_kefu,apps_module,app_video,app_course,apps_vote,apps_rotate,apps_hongbao,apps_tixian,tixian_list,users_admin,users_robot,robot_list,robot_add,robot_del,robot_edit,users_my,users_manage,users_list,users_add,users_del,users_edit,set_user_group,users_tuiguang,app_admin,app_list,apps_hd,apps_wt,apps_jyts,apps_scpl,apps_files,tongji_reg,tongji_t,tongji_user,tongji_l,tongji_online,tongji_h,tongji_today,msg_send,msg_ptp,qt_admin,room_admin,rebots_msg,user_kick,user_info,user_info_gl,msg_priv,msg_audit,msg_block', '房间管理员', '/upload/upfile/day_170318/201703181622312949.png', 0, 1);

-- ----------------------------
-- Table structure for env_user_link
-- ----------------------------
DROP TABLE IF EXISTS `env_user_link`;
CREATE TABLE `env_user_link`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(11) UNSIGNED NULL DEFAULT 0,
  `intro_1` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '第一级推荐',
  `intro_1_name` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `intro_1_url` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `intro_2` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '第二级推荐',
  `intro_2_name` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `intro_2_url` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `intro_3` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '第三级推荐',
  `intro_3_name` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `intro_3_url` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `agent` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '代理商',
  `agent_name` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `general` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '总代',
  `general_name` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `shareholder` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '股东',
  `shareholder_name` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `initial` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '原始股东',
  `initial_name` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `company` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '公司',
  `company_name` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '',
  `status` tinyint(4) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 168 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of env_user_link
-- ----------------------------
INSERT INTO `env_user_link` VALUES (1, 1, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 0, 0);
INSERT INTO `env_user_link` VALUES (61, 59, 37, '小财神', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541554512, 0);
INSERT INTO `env_user_link` VALUES (60, 58, 37, '小财神', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541541741, 0);
INSERT INTO `env_user_link` VALUES (59, 57, 37, '小财神', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541530701, 0);
INSERT INTO `env_user_link` VALUES (57, 55, 43, '乐抢会', '/upload/User/43_avatar_url_1541503529.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541518368, 0);
INSERT INTO `env_user_link` VALUES (62, 60, 55, '抢手', '/upload/User/55_avatar_url_1541518417.jpeg', 43, '乐抢会', '/upload/User/43_avatar_url_1541503529.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541569178, 0);
INSERT INTO `env_user_link` VALUES (58, 56, 39, '天壇大佛', NULL, 36, '西瓜太郎', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541523738, 0);
INSERT INTO `env_user_link` VALUES (13, 9, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1540319486, 0);
INSERT INTO `env_user_link` VALUES (56, 54, 43, '乐抢会', '/upload/User/43_avatar_url_1541503529.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541515948, 0);
INSERT INTO `env_user_link` VALUES (55, 53, 43, '乐抢会', '/upload/User/43_avatar_url_1541503529.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541515718, 0);
INSERT INTO `env_user_link` VALUES (54, 52, 43, '乐抢会', '/upload/User/43_avatar_url_1541503529.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541512526, 0);
INSERT INTO `env_user_link` VALUES (53, 51, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541508780, 0);
INSERT INTO `env_user_link` VALUES (18, 14, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1540350503, 0);
INSERT INTO `env_user_link` VALUES (52, 50, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541504789, 0);
INSERT INTO `env_user_link` VALUES (51, 49, 43, '乐抢会', '/upload/User/43_avatar_url_1541503529.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541504229, 0);
INSERT INTO `env_user_link` VALUES (50, 48, 43, '乐抢会', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541501768, 0);
INSERT INTO `env_user_link` VALUES (49, 47, 43, '乐抢会', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541501605, 0);
INSERT INTO `env_user_link` VALUES (47, 45, 43, '乐抢会', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541500905, 0);
INSERT INTO `env_user_link` VALUES (48, 46, 43, '乐抢会', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541500937, 0);
INSERT INTO `env_user_link` VALUES (46, 44, 43, '乐抢会', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541500833, 0);
INSERT INTO `env_user_link` VALUES (45, 43, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541500681, 0);
INSERT INTO `env_user_link` VALUES (44, 42, 37, '小财神', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541496087, 0);
INSERT INTO `env_user_link` VALUES (43, 41, 37, '小财神', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541486688, 0);
INSERT INTO `env_user_link` VALUES (42, 40, 37, '小财神', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541475611, 0);
INSERT INTO `env_user_link` VALUES (40, 38, 37, '小财神', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541432124, 0);
INSERT INTO `env_user_link` VALUES (41, 39, 36, '西瓜太郎', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541434266, 0);
INSERT INTO `env_user_link` VALUES (39, 37, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541427069, 0);
INSERT INTO `env_user_link` VALUES (38, 36, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541426954, 0);
INSERT INTO `env_user_link` VALUES (34, 30, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541260756, 0);
INSERT INTO `env_user_link` VALUES (35, 31, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541340864, 0);
INSERT INTO `env_user_link` VALUES (36, 32, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541340947, 0);
INSERT INTO `env_user_link` VALUES (37, 33, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541340993, 0);
INSERT INTO `env_user_link` VALUES (63, 61, 31, 'tongan1', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541577927, 0);
INSERT INTO `env_user_link` VALUES (64, 62, 60, '发', NULL, 55, '抢手', '/upload/User/55_avatar_url_1541518417.jpeg', 43, '乐抢会', '/upload/User/43_avatar_url_1541503529.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541581192, 0);
INSERT INTO `env_user_link` VALUES (65, 63, 55, '抢手', '/upload/User/55_avatar_url_1541518417.jpeg', 43, '乐抢会', '/upload/User/43_avatar_url_1541503529.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541617493, 0);
INSERT INTO `env_user_link` VALUES (66, 64, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541662025, 0);
INSERT INTO `env_user_link` VALUES (67, 65, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541665472, 0);
INSERT INTO `env_user_link` VALUES (68, 66, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541742957, 0);
INSERT INTO `env_user_link` VALUES (69, 67, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541743035, 0);
INSERT INTO `env_user_link` VALUES (70, 68, 33, 'nan5566', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541754952, 0);
INSERT INTO `env_user_link` VALUES (71, 69, 51, '将军', '/upload/User/51_avatar_url_1541743950.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541825512, 0);
INSERT INTO `env_user_link` VALUES (72, 70, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541860489, 0);
INSERT INTO `env_user_link` VALUES (73, 71, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541925607, 0);
INSERT INTO `env_user_link` VALUES (74, 72, 71, '呵呵', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1541925965, 0);
INSERT INTO `env_user_link` VALUES (75, 73, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1542026719, 0);
INSERT INTO `env_user_link` VALUES (76, 74, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1542085140, 0);
INSERT INTO `env_user_link` VALUES (77, 75, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1542085198, 0);
INSERT INTO `env_user_link` VALUES (78, 76, 75, '12', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1542085246, 0);
INSERT INTO `env_user_link` VALUES (79, 77, 74, '11', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1542085301, 0);
INSERT INTO `env_user_link` VALUES (80, 78, 46, '樂樂樂', NULL, 43, '乐抢会', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1542278315, 0);
INSERT INTO `env_user_link` VALUES (81, 79, 46, '樂樂樂', NULL, 43, '乐抢会', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1542369594, 0);
INSERT INTO `env_user_link` VALUES (82, 80, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1542398883, 0);
INSERT INTO `env_user_link` VALUES (83, 81, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1542471786, 0);
INSERT INTO `env_user_link` VALUES (84, 82, 75, '12', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1542475103, 0);
INSERT INTO `env_user_link` VALUES (85, 83, 79, '画虎', NULL, 46, '樂樂樂', NULL, 43, '乐抢会', NULL, 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1542530964, 0);
INSERT INTO `env_user_link` VALUES (86, 84, 43, '乐抢会', '/upload/User/43_avatar_url_1541503529.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1542611408, 0);
INSERT INTO `env_user_link` VALUES (87, 85, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1542866576, 0);
INSERT INTO `env_user_link` VALUES (88, 86, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1542950512, 0);
INSERT INTO `env_user_link` VALUES (89, 87, 36, '西瓜太郎', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543229390, 0);
INSERT INTO `env_user_link` VALUES (90, 88, 36, '西瓜太郎', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543229843, 0);
INSERT INTO `env_user_link` VALUES (91, 89, 79, '画虎', NULL, 46, '樂樂樂', NULL, 43, '乐抢会', NULL, 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543235154, 0);
INSERT INTO `env_user_link` VALUES (92, 90, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543308122, 0);
INSERT INTO `env_user_link` VALUES (93, 91, 36, '西瓜太郎', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543320839, 0);
INSERT INTO `env_user_link` VALUES (94, 92, 36, '西瓜太郎', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543329035, 0);
INSERT INTO `env_user_link` VALUES (95, 93, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543386493, 0);
INSERT INTO `env_user_link` VALUES (96, 94, 93, 'motors001', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543388113, 0);
INSERT INTO `env_user_link` VALUES (97, 95, 93, 'motors001', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543388649, 0);
INSERT INTO `env_user_link` VALUES (98, 96, 93, 'motors001', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543388692, 0);
INSERT INTO `env_user_link` VALUES (99, 97, 93, 'motors001', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543389302, 0);
INSERT INTO `env_user_link` VALUES (100, 98, 93, 'motors001', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543391426, 0);
INSERT INTO `env_user_link` VALUES (101, 99, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543576458, 0);
INSERT INTO `env_user_link` VALUES (102, 100, 99, 'no1', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543578098, 0);
INSERT INTO `env_user_link` VALUES (103, 101, 99, 'no1', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543583466, 0);
INSERT INTO `env_user_link` VALUES (104, 102, 99, 'no1', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543596003, 0);
INSERT INTO `env_user_link` VALUES (105, 103, 99, 'no1', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543600266, 0);
INSERT INTO `env_user_link` VALUES (106, 104, 99, 'no1', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543637452, 0);
INSERT INTO `env_user_link` VALUES (107, 105, 99, 'no1', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543637740, 0);
INSERT INTO `env_user_link` VALUES (108, 106, 99, 'no1', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543642033, 0);
INSERT INTO `env_user_link` VALUES (109, 107, 99, 'no1', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543642218, 0);
INSERT INTO `env_user_link` VALUES (110, 108, 99, 'no1', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543651813, 0);
INSERT INTO `env_user_link` VALUES (111, 109, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543667990, 0);
INSERT INTO `env_user_link` VALUES (112, 110, 99, 'no1', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543673661, 0);
INSERT INTO `env_user_link` VALUES (113, 111, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543768542, 0);
INSERT INTO `env_user_link` VALUES (114, 112, 36, '西瓜太郎', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543779891, 0);
INSERT INTO `env_user_link` VALUES (115, 113, 36, '西瓜太郎', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543797537, 0);
INSERT INTO `env_user_link` VALUES (116, 114, 111, 'uperwilly', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543840154, 0);
INSERT INTO `env_user_link` VALUES (117, 115, 99, 'no1', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543850811, 0);
INSERT INTO `env_user_link` VALUES (118, 116, 36, '西瓜太郎', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543856293, 0);
INSERT INTO `env_user_link` VALUES (119, 117, 111, 'uperwilly', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543931922, 0);
INSERT INTO `env_user_link` VALUES (120, 118, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543936174, 0);
INSERT INTO `env_user_link` VALUES (121, 119, 36, '西瓜太郎', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543988295, 0);
INSERT INTO `env_user_link` VALUES (122, 120, 36, '西瓜太郎', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1543988405, 0);
INSERT INTO `env_user_link` VALUES (123, 121, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544005077, 0);
INSERT INTO `env_user_link` VALUES (124, 122, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544072766, 0);
INSERT INTO `env_user_link` VALUES (125, 123, 117, '你大爷的', NULL, 111, 'uperwilly', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544089063, 0);
INSERT INTO `env_user_link` VALUES (126, 124, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544094495, 0);
INSERT INTO `env_user_link` VALUES (127, 125, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544094695, 0);
INSERT INTO `env_user_link` VALUES (128, 126, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544106591, 0);
INSERT INTO `env_user_link` VALUES (129, 127, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544106733, 0);
INSERT INTO `env_user_link` VALUES (130, 128, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544107248, 0);
INSERT INTO `env_user_link` VALUES (131, 129, 123, 'abin', NULL, 117, '你大爷的', NULL, 111, 'uperwilly', NULL, 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544108883, 0);
INSERT INTO `env_user_link` VALUES (132, 130, 123, 'abin', NULL, 117, '你大爷的', NULL, 111, 'uperwilly', NULL, 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544108893, 0);
INSERT INTO `env_user_link` VALUES (133, 131, 123, 'abin', NULL, 117, '你大爷的', NULL, 111, 'uperwilly', NULL, 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544109125, 0);
INSERT INTO `env_user_link` VALUES (134, 132, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544166374, 0);
INSERT INTO `env_user_link` VALUES (135, 133, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544257157, 0);
INSERT INTO `env_user_link` VALUES (136, 134, 133, '777888test', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544257872, 0);
INSERT INTO `env_user_link` VALUES (137, 135, 133, '777888test', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544257883, 0);
INSERT INTO `env_user_link` VALUES (138, 136, 133, '777888test', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544257970, 0);
INSERT INTO `env_user_link` VALUES (139, 137, 133, '777888test', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544258036, 0);
INSERT INTO `env_user_link` VALUES (140, 138, 99, 'no1', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544278873, 0);
INSERT INTO `env_user_link` VALUES (141, 139, 85, '鱼哥', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544414118, 0);
INSERT INTO `env_user_link` VALUES (142, 140, 85, '鱼哥', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544414497, 0);
INSERT INTO `env_user_link` VALUES (143, 141, 134, '777888test11', NULL, 133, '777888test', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544415001, 0);
INSERT INTO `env_user_link` VALUES (144, 142, 46, '樂樂樂', NULL, 43, '乐抢会', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544429855, 0);
INSERT INTO `env_user_link` VALUES (145, 143, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544430054, 0);
INSERT INTO `env_user_link` VALUES (146, 144, 33, 'nan5566', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544682859, 0);
INSERT INTO `env_user_link` VALUES (147, 145, 144, '皮球', NULL, 33, 'nan5566', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544754275, 0);
INSERT INTO `env_user_link` VALUES (148, 146, 144, '皮球', NULL, 33, 'nan5566', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544754336, 0);
INSERT INTO `env_user_link` VALUES (149, 147, 144, '皮球', NULL, 33, 'nan5566', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544754421, 0);
INSERT INTO `env_user_link` VALUES (150, 148, 33, 'nan5566', '/upload/User/33_avatar_url_1544755099.png', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544755648, 0);
INSERT INTO `env_user_link` VALUES (151, 149, 68, '胖大海512', NULL, 33, 'nan5566', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544756060, 0);
INSERT INTO `env_user_link` VALUES (152, 150, 68, '胖大海512', NULL, 33, 'nan5566', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544757496, 0);
INSERT INTO `env_user_link` VALUES (153, 151, 68, '胖大海512', NULL, 33, 'nan5566', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544757728, 0);
INSERT INTO `env_user_link` VALUES (154, 152, 68, '胖大海512', NULL, 33, 'nan5566', NULL, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544757953, 0);
INSERT INTO `env_user_link` VALUES (155, 153, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544758071, 0);
INSERT INTO `env_user_link` VALUES (156, 154, 147, '三傻逼', NULL, 144, '皮球', NULL, 33, 'nan5566', NULL, 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1544861916, 0);
INSERT INTO `env_user_link` VALUES (157, 155, 33, 'nan5566', '/upload/User/33_avatar_url_1544755099.png', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1545012617, 0);
INSERT INTO `env_user_link` VALUES (158, 156, 33, 'nan5566', '/upload/User/33_avatar_url_1544755099.png', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1545014622, 0);
INSERT INTO `env_user_link` VALUES (159, 157, 33, 'nan5566', '/upload/User/33_avatar_url_1544755099.png', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1545014943, 0);
INSERT INTO `env_user_link` VALUES (160, 158, 14, '阿乐', '/upload/User/14_avatar_url_1540893248.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1545016949, 0);
INSERT INTO `env_user_link` VALUES (161, 159, 145, '小傻逼', NULL, 144, '皮球', NULL, 33, 'nan5566', NULL, 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1545585087, 0);
INSERT INTO `env_user_link` VALUES (162, 160, 159, '1', NULL, 145, '小傻逼', NULL, 144, '皮球', NULL, 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1545585163, 0);
INSERT INTO `env_user_link` VALUES (163, 161, 160, '2', NULL, 159, '1', NULL, 145, '小傻逼', NULL, 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1545585225, 0);
INSERT INTO `env_user_link` VALUES (164, 162, 161, '3', NULL, 160, '2', NULL, 159, '1', NULL, 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1545585637, 0);
INSERT INTO `env_user_link` VALUES (165, 163, 162, '4', NULL, 161, '3', NULL, 160, '2', NULL, 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1545585718, 0);
INSERT INTO `env_user_link` VALUES (166, 164, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1546094192, 0);
INSERT INTO `env_user_link` VALUES (167, 165, 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 1, '大肥仔', '/upload/User/8_avatar_url_1540824493.jpeg', 4, '代理pala', 3, '总代torro', 2, '股东mandy', 1, 'clara', 1, '公司clara', 1, 1550577298, 0);

-- ----------------------------
-- Table structure for env_user_token
-- ----------------------------
DROP TABLE IF EXISTS `env_user_token`;
CREATE TABLE `env_user_token`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NULL DEFAULT NULL,
  `token` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  `expired` int(255) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Table structure for wn_z_template_table
-- ----------------------------
DROP TABLE IF EXISTS `wn_z_template_table`;
CREATE TABLE `wn_z_template_table`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `status` tinyint(3) NULL DEFAULT 1,
  `create_time` int(10) UNSIGNED NULL DEFAULT 0,
  `update_time` int(10) UNSIGNED NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Fixed;

SET FOREIGN_KEY_CHECKS = 1;
