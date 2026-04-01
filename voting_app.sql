/*
Navicat MySQL Data Transfer

Source Server         : localhost
Source Server Version : 50718
Source Host           : localhost:3306
Source Database       : voting_app

Target Server Type    : MYSQL
Target Server Version : 50718
File Encoding         : 65001

Date: 2026-04-01 19:32:55
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for `admin_users`
-- ----------------------------
DROP TABLE IF EXISTS `admin_users`;
CREATE TABLE `admin_users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of admin_users
-- ----------------------------
INSERT INTO `admin_users` VALUES ('2', 'admin', '$2y$10$HExHuR0chKwcMGtsc57hAuI0vZbkaxbAty3sqBMb4/zGU1PXzp3de');

-- ----------------------------
-- Table structure for `options`
-- ----------------------------
DROP TABLE IF EXISTS `options`;
CREATE TABLE `options` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `poll_id` int(11) DEFAULT NULL,
  `option_text` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of options
-- ----------------------------
INSERT INTO `options` VALUES ('1', '1', 'Ναι');
INSERT INTO `options` VALUES ('2', '1', 'Οχι');
INSERT INTO `options` VALUES ('3', '1', 'Μαλλον');
INSERT INTO `options` VALUES ('4', '1', 'Γιατι');
INSERT INTO `options` VALUES ('5', '2', 'yes');
INSERT INTO `options` VALUES ('6', '2', 'no');
INSERT INTO `options` VALUES ('7', '3', 'yes');
INSERT INTO `options` VALUES ('8', '3', 'no');
INSERT INTO `options` VALUES ('9', '4', 'tes');
INSERT INTO `options` VALUES ('10', '4', 'no');
INSERT INTO `options` VALUES ('11', '5', 'tes');
INSERT INTO `options` VALUES ('12', '5', 'no');
INSERT INTO `options` VALUES ('13', '6', 'yes');
INSERT INTO `options` VALUES ('14', '6', 'nooo');
INSERT INTO `options` VALUES ('15', '7', 'yesssss');
INSERT INTO `options` VALUES ('16', '7', 'no');

-- ----------------------------
-- Table structure for `polls`
-- ----------------------------
DROP TABLE IF EXISTS `polls`;
CREATE TABLE `polls` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `question` varchar(255) DEFAULT NULL,
  `is_open` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of polls
-- ----------------------------
INSERT INTO `polls` VALUES ('1', 'Test', '0', '2026-04-01 18:57:04');
INSERT INTO `polls` VALUES ('2', 'test2', '0', '2026-04-01 19:04:44');
INSERT INTO `polls` VALUES ('3', 'test3', '0', '2026-04-01 19:06:27');
INSERT INTO `polls` VALUES ('4', 'test5', '0', '2026-04-01 19:08:38');
INSERT INTO `polls` VALUES ('5', 'test6', '0', '2026-04-01 19:10:05');
INSERT INTO `polls` VALUES ('6', 'test7', '0', '2026-04-01 19:11:16');
INSERT INTO `polls` VALUES ('7', 'TEST9', '0', '2026-04-01 19:18:49');

-- ----------------------------
-- Table structure for `votes`
-- ----------------------------
DROP TABLE IF EXISTS `votes`;
CREATE TABLE `votes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `poll_id` int(11) DEFAULT NULL,
  `option_id` int(11) DEFAULT NULL,
  `ip_address` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of votes
-- ----------------------------
INSERT INTO `votes` VALUES ('1', '1', '1', '127.0.0.1', '2026-04-01 18:57:21');
INSERT INTO `votes` VALUES ('2', '1', '2', '::1', '2026-04-01 18:57:41');
INSERT INTO `votes` VALUES ('3', '2', '5', '127.0.0.1', '2026-04-01 19:04:51');
INSERT INTO `votes` VALUES ('4', '2', '6', '::1', '2026-04-01 19:04:56');
INSERT INTO `votes` VALUES ('5', '3', '7', '::1', '2026-04-01 19:06:41');
INSERT INTO `votes` VALUES ('6', '3', '7', '127.0.0.1', '2026-04-01 19:06:47');
INSERT INTO `votes` VALUES ('7', '4', '10', '::1', '2026-04-01 19:08:42');
INSERT INTO `votes` VALUES ('8', '5', '11', '127.0.0.1', '2026-04-01 19:10:31');
INSERT INTO `votes` VALUES ('9', '5', '12', '::1', '2026-04-01 19:10:44');
INSERT INTO `votes` VALUES ('10', '6', '14', '127.0.0.1', '2026-04-01 19:11:37');
INSERT INTO `votes` VALUES ('11', '7', '15', '127.0.0.1', '2026-04-01 19:18:53');
INSERT INTO `votes` VALUES ('12', '7', '16', '::1', '2026-04-01 19:18:57');
