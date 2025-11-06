CREATE TABLE `env_user` (
	`id` INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,
	`login_id` VARCHAR(32) NULL DEFAULT '' COMMENT '登入账号' COLLATE 'utf8_general_ci',
	`pwd` VARCHAR(32) NULL DEFAULT '' COMMENT '登入密码' COLLATE 'utf8_general_ci',
	`token` VARCHAR(255) NULL DEFAULT '' COLLATE 'utf8_general_ci',
	`api_key` VARCHAR(255) NULL DEFAULT '' COLLATE 'utf8_general_ci',
	`agent_id` INT(10) UNSIGNED NULL DEFAULT '0' COMMENT '代理id',
	`user_sn` VARCHAR(36) NULL DEFAULT NULL COMMENT '管理序號' COLLATE 'utf8_general_ci',
	`nickname` VARCHAR(32) NULL DEFAULT '' COMMENT '匿称' COLLATE 'utf8_general_ci',
	`gender` TINYINT(3) UNSIGNED NULL DEFAULT '1' COMMENT '性别 0女 1男',
	`birth_ts` INT(10) UNSIGNED NULL DEFAULT '0' COMMENT '生日',
	`reg_ts` INT(10) UNSIGNED NULL DEFAULT '0' COMMENT '注册完成时间',
	`state` TINYINT(3) UNSIGNED NULL DEFAULT '0' COMMENT '用户的聊天状态',
	`group_id` INT(10) UNSIGNED NULL DEFAULT '1' COMMENT '身份群组 默认1会员',
	`avatar_url` TEXT NULL DEFAULT NULL COMMENT '头像地址' COLLATE 'utf8_general_ci',
	`score` DECIMAL(15,4) UNSIGNED NULL DEFAULT '0.0000' COMMENT '持分',
	`share` INT(10) UNSIGNED NULL DEFAULT '0' COMMENT '股票',
	`mail` VARCHAR(128) NULL DEFAULT '' COMMENT '电邮' COLLATE 'utf8_general_ci',
	`mobile` VARCHAR(32) NULL DEFAULT '' COMMENT '电话' COLLATE 'utf8_general_ci',
	`wechat_id` VARCHAR(50) NULL DEFAULT '' COMMENT '微信' COLLATE 'utf8_general_ci',
	`voucher_quota` INT(10) UNSIGNED NULL DEFAULT '0' COMMENT '免费券数量',
	`trade_quota` INT(10) NULL DEFAULT '0' COMMENT '交易额-限制交易',
	`count_voucher` INT(10) UNSIGNED NULL DEFAULT '0' COMMENT '累计免费券用量',
	`count_distribute` INT(10) UNSIGNED NULL DEFAULT '0' COMMENT '累计红包数量',
	`count_contend` INT(10) UNSIGNED NULL DEFAULT '0' COMMENT '累计抢红包次数',
	`count_intro` INT(10) UNSIGNED NULL DEFAULT '0' COMMENT '累计介绍人数',
	`count_buy` INT(10) UNSIGNED NULL DEFAULT '0' COMMENT '累计买入总分',
	`count_sell` INT(10) UNSIGNED NULL DEFAULT '0' COMMENT '累计卖出总分',
	`env_msg` TEXT NULL DEFAULT NULL COMMENT '红包默认信息' COLLATE 'utf8_general_ci',
	`env_mine_mark` VARCHAR(3) NULL DEFAULT '10' COMMENT '地雷数字1-9 10随机' COLLATE 'utf8_general_ci',
	`env_split_mark` VARCHAR(3) NULL DEFAULT '0' COLLATE 'utf8_general_ci',
	`ip` TEXT NULL DEFAULT NULL COMMENT '上次登入的 ip' COLLATE 'utf8_general_ci',
	`is_work` TINYINT(3) UNSIGNED NULL DEFAULT '1' COMMENT '是否可用',
	`status` TINYINT(4) NULL DEFAULT '1',
	`create_time` INT(10) UNSIGNED NULL DEFAULT '0',
	`update_time` INT(10) UNSIGNED NULL DEFAULT '0',
	PRIMARY KEY (`id`) USING BTREE
)
COMMENT='用戶表'
COLLATE='utf8_general_ci'
ENGINE=MyISAM
ROW_FORMAT=DYNAMIC
;
