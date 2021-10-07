SET FOREIGN_KEY_CHECKS=0;
ALTER TABLE `ims_account` ADD COLUMN `endtime`  int(10) UNSIGNED NOT NULL AFTER `isdeleted`;
ALTER TABLE `ims_account_wxapp` ADD COLUMN `appdomain`  varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL AFTER `name`;
ALTER TABLE `ims_article_notice` ADD COLUMN `style`  varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL AFTER `click`;
ALTER TABLE `ims_core_attachment` ADD COLUMN `module_upload_dir`  varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL AFTER `createtime`;
ALTER TABLE `ims_modules_bindings` MODIFY COLUMN `do`  varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL AFTER `title`;
ALTER TABLE `ims_rule` ADD COLUMN `reply_type`  tinyint(1) NOT NULL AFTER `containtype`;
CREATE TABLE `ims_site_store_create_account` (
`id`  int(10) NOT NULL AUTO_INCREMENT ,
`uid`  int(10) NOT NULL ,
`uniacid`  int(10) NOT NULL ,
`type`  tinyint(4) NOT NULL ,
PRIMARY KEY (`id`)
)
ENGINE=MyISAM
DEFAULT CHARACTER SET=utf8 COLLATE=utf8_general_ci
CHECKSUM=0
ROW_FORMAT=Fixed
DELAY_KEY_WRITE=0
;
ALTER TABLE `ims_site_store_goods` ADD COLUMN `module_group`  int(10) NOT NULL AFTER `description`;
ALTER TABLE `ims_site_store_goods` ADD COLUMN `api_num`  int(10) NOT NULL AFTER `module_group`;
ALTER TABLE `ims_site_store_order` ADD COLUMN `endtime`  int(15) NOT NULL AFTER `uniacid`;
ALTER TABLE `ims_site_store_order` ADD COLUMN `wxapp`  int(15) NOT NULL AFTER `endtime`;
ALTER TABLE `ims_uni_settings` ADD COLUMN `statistics`  varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL AFTER `menuset`;
ALTER TABLE `ims_uni_settings` ADD COLUMN `bind_domain`  varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL AFTER `statistics`;
ALTER TABLE `ims_users` ADD COLUMN `register_type`  tinyint(3) NOT NULL AFTER `endtime`;
ALTER TABLE `ims_users` ADD COLUMN `openid`  varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL AFTER `register_type`;
ALTER TABLE `ims_users_profile` ADD COLUMN `is_send_mobile_status`  tinyint(3) NOT NULL AFTER `workerid`;
ALTER TABLE `ims_users_profile` ADD COLUMN `send_expire_status`  tinyint(3) NOT NULL AFTER `is_send_mobile_status`;
ALTER TABLE `ims_wechat_attachment` ADD COLUMN `module_upload_dir`  varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL AFTER `createtime`;
SET FOREIGN_KEY_CHECKS=1;