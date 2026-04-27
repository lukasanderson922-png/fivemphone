local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1
L0_1 = {}
L1_1 = [[
    CREATE TABLE IF NOT EXISTS `okokphone_backups` (
  `owner` varchar(255) NOT NULL,
  `avatar` mediumtext NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone_number` varchar(10) NOT NULL,
  `wallpaper` varchar(255) NOT NULL,
  `ringtone` varchar(255) NOT NULL,
  `notification_sound` varchar(255) NOT NULL,
  `lockscreen` varchar(255) NOT NULL,
  `homescreen` longtext NOT NULL,
  `gallery` longtext NOT NULL,
  `albums` longtext NOT NULL,
  `contacts` longtext NOT NULL,
  `notes` longtext NOT NULL,
  `settings` longtext NOT NULL,
  `flashlight_color` mediumtext NOT NULL,
  `last_location` mediumtext DEFAULT NULL,
  `clock` longtext DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `storage` longtext DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT curtime(),
  PRIMARY KEY (`owner`),
  KEY `phone_number` (`phone_number`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
]]
L2_1 = [[
CREATE TABLE IF NOT EXISTS `okokphone_blocklist` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `blocker_number` varchar(10) NOT NULL,
  `blocked_number` varchar(10) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `blocker_number_blocked_number` (`blocker_number`,`blocked_number`),
  KEY `blocker_number` (`blocker_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L3_1 = [[
CREATE TABLE IF NOT EXISTS `okokphone_call_logs` (
  `id` varchar(36) NOT NULL DEFAULT '0',
  `caller` varchar(255) NOT NULL,
  `caller_imei` varchar(255) NOT NULL,
  `receiver` varchar(255) NOT NULL,
  `receiver_imei` varchar(255) DEFAULT NULL,
  `type` varchar(50) NOT NULL DEFAULT '0',
  `duration` int(11) NOT NULL DEFAULT 0,
  `timestamp` datetime(3) NOT NULL,
  `caller_history` tinyint(4) NOT NULL,
  `receiver_history` tinyint(4) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id` (`id`),
  KEY `caller` (`caller`),
  KEY `receiver` (`receiver`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L4_1 = [[
CREATE TABLE IF NOT EXISTS `okokphone_chats` (
  `app` varchar(100) NOT NULL,
  `id` varchar(36) NOT NULL,
  `author` longtext NOT NULL,
  `last_message` text NOT NULL,
  `timestamp` datetime(3) NOT NULL,
  `participants` longtext DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id` (`id`),
  KEY `app` (`app`),
  KEY `author` (`author`(768))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L5_1 = [[
CREATE TABLE IF NOT EXISTS `okokphone_chat_messages` (
  `app` varchar(50) NOT NULL DEFAULT '',
  `id` varchar(36) NOT NULL,
  `chat_id` varchar(36) NOT NULL,
  `author` longtext NOT NULL,
  `text` text NOT NULL,
  `media_src` varchar(512) DEFAULT NULL,
  `media_type` varchar(10) DEFAULT NULL,
  `audio` varchar(512) DEFAULT NULL,
  `gps` text DEFAULT NULL,
  `timestamp` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `app` (`app`),
  KEY `id` (`id`),
  KEY `chat_id` (`chat_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L6_1 = [[
CREATE TABLE IF NOT EXISTS `okokphone_chat_participants` (
  `chat_id` varchar(36) NOT NULL,
  `phone_number` varchar(10) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  UNIQUE KEY `chat_id_phone_number` (`chat_id`,`phone_number`),
  KEY `chat_id` (`chat_id`),
  CONSTRAINT `chat_id` FOREIGN KEY (`chat_id`) REFERENCES `okokphone_chats` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L7_1 = [[
CREATE TABLE IF NOT EXISTS `okokphone_media` (
  `id` varchar(36) NOT NULL,
  `creator` varchar(255) DEFAULT NULL,
  `type` enum('image','video') NOT NULL,
  `src` varchar(512) NOT NULL DEFAULT '',
  `width` int(11) NOT NULL DEFAULT 0,
  `height` int(11) NOT NULL DEFAULT 0,
  `timestamp` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id` (`id`),
  KEY `type` (`type`),
  KEY `owner` (`creator`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L8_1 = [[
CREATE TABLE IF NOT EXISTS `okokphone_phones` (
  `imei` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `avatar` mediumtext NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone_number` varchar(10) NOT NULL,
  `pincode` varchar(10) NOT NULL,
  `wallpaper` varchar(255) NOT NULL,
  `ringtone` varchar(255) NOT NULL,
  `notification_sound` varchar(255) NOT NULL,
  `lockscreen` varchar(255) NOT NULL,
  `homescreen` longtext NOT NULL,
  `gallery` longtext NOT NULL,
  `albums` longtext NOT NULL,
  `contacts` longtext NOT NULL,
  `notes` longtext NOT NULL,
  `settings` longtext NOT NULL,
  `flashlight_color` mediumtext NOT NULL,
  `last_location` mediumtext DEFAULT NULL,
  `clock` longtext DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `storage` longtext DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`imei`),
  KEY `imei` (`imei`),
  KEY `owner` (`owner`),
  KEY `phone_number` (`phone_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L9_1 = [[
CREATE TABLE IF NOT EXISTS `okokphone_notifications` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `imei` varchar(255) NOT NULL,
  `app` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `img` text DEFAULT NULL,
  `type` varchar(20) DEFAULT NULL,
  `coords` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT curtime(),
  PRIMARY KEY (`id`),
  KEY `FK_okokphone_notifications_okokphone_phones` (`imei`),
  KEY `app` (`app`),
  CONSTRAINT `FK_okokphone_notifications_okokphone_phones` FOREIGN KEY (`imei`) REFERENCES `okokphone_phones` (`imei`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L10_1 = [[
CREATE TABLE IF NOT EXISTS `okp_cupid_accounts` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `avatar` varchar(500) NOT NULL,
  `bio` text NOT NULL,
  `pictures` longtext NOT NULL,
  `gender` varchar(255) NOT NULL,
  `birthdate` date NOT NULL,
  `preference` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT curtime(),
  PRIMARY KEY (`user_id`),
  KEY `username` (`username`),
  KEY `preference` (`preference`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L11_1 = [[
CREATE TABLE IF NOT EXISTS `okp_cupid_likes` (
  `liker_id` int(11) NOT NULL,
  `liked_id` int(11) NOT NULL,
  `status` enum('liked','disliked') NOT NULL,
  `liked_at` datetime NOT NULL DEFAULT curtime(),
  PRIMARY KEY (`liker_id`,`liked_id`),
  KEY `liked_id` (`liked_id`),
  CONSTRAINT `okp_cupid_likes_ibfk_1` FOREIGN KEY (`liker_id`) REFERENCES `okp_cupid_accounts` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `okp_cupid_likes_ibfk_2` FOREIGN KEY (`liked_id`) REFERENCES `okp_cupid_accounts` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L12_1 = [[
CREATE TABLE IF NOT EXISTS `okp_cupid_matches` (
  `match_id` int(11) NOT NULL AUTO_INCREMENT,
  `user1_id` int(11) NOT NULL,
  `user2_id` int(11) NOT NULL,
  `last_message` varchar(255) NOT NULL DEFAULT '',
  `matched_at` datetime NOT NULL DEFAULT curtime(),
  PRIMARY KEY (`match_id`),
  UNIQUE KEY `user1_id` (`user1_id`,`user2_id`),
  KEY `user2_id` (`user2_id`),
  CONSTRAINT `okp_cupid_matches_ibfk_1` FOREIGN KEY (`user1_id`) REFERENCES `okp_cupid_accounts` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `okp_cupid_matches_ibfk_2` FOREIGN KEY (`user2_id`) REFERENCES `okp_cupid_accounts` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `CONSTRAINT_1` CHECK (`user1_id` < `user2_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L13_1 = [[
CREATE TABLE IF NOT EXISTS `okp_darknet_accounts` (
  `id` varchar(36) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `avatar` varchar(255) NOT NULL,
  `chats` longtext NOT NULL,
  `created_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id` (`id`),
  KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L14_1 = [[
CREATE TABLE IF NOT EXISTS `okp_darknet_chats` (
  `id` varchar(36) NOT NULL,
  `author` varchar(255) NOT NULL,
  `partner` varchar(255) NOT NULL,
  `created_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id` (`id`),
  KEY `partner` (`partner`),
  KEY `creator` (`author`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L15_1 = [[
CREATE TABLE IF NOT EXISTS `okp_darknet_listings` (
  `id` varchar(36) NOT NULL,
  `author` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `thumbnail` mediumtext NOT NULL,
  `created_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L16_1 = [[
CREATE TABLE IF NOT EXISTS `okp_email_accounts` (
  `address` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT curtime(),
  PRIMARY KEY (`address`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L17_1 = [[
CREATE TABLE IF NOT EXISTS `okp_email_emails` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sender` varchar(255) NOT NULL,
  `recipients` longtext NOT NULL,
  `subject` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `actions` longtext NOT NULL,
  `created_at` datetime NOT NULL DEFAULT curtime(3),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L18_1 = [[
CREATE TABLE IF NOT EXISTS `okp_email_recipients` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `email_id` int(11) NOT NULL,
  `recipient_email` varchar(255) NOT NULL,
  `read` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `FK__okp_email_emails` (`email_id`),
  KEY `recipient_email` (`recipient_email`),
  CONSTRAINT `FK__okp_email_emails` FOREIGN KEY (`email_id`) REFERENCES `okp_email_emails` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L19_1 = [[
CREATE TABLE IF NOT EXISTS `okp_marketplace_ads` (
  `id` varchar(36) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `price` int(11) NOT NULL DEFAULT 0,
  `img` varchar(255) NOT NULL DEFAULT '0',
  `phone_number` varchar(255) NOT NULL DEFAULT 0,
  `creator` varchar(255) NOT NULL DEFAULT '',
  `expiration` datetime(3) NOT NULL,
  `created_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id` (`id`),
  KEY `creator` (`creator`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L20_1 = [[
CREATE TABLE IF NOT EXISTS `okp_news_articles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `featured` tinyint(1) NOT NULL,
  `important` tinyint(1) NOT NULL,
  `title` varchar(500) NOT NULL,
  `body` text NOT NULL,
  `author` varchar(255) NOT NULL DEFAULT '',
  `created_at` datetime NOT NULL DEFAULT curtime(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L21_1 = [[
CREATE TABLE IF NOT EXISTS `okp_racing_stats` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `char_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `elo` int(10) unsigned NOT NULL DEFAULT 0,
  `earnings` int(10) unsigned NOT NULL DEFAULT 0,
  `races` int(10) unsigned NOT NULL DEFAULT 0,
  `wins` int(10) unsigned NOT NULL DEFAULT 0,
  `losses` int(10) unsigned NOT NULL DEFAULT 0,
  `pending_balance` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `elo` (`elo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
]]
L22_1 = [[
CREATE TABLE IF NOT EXISTS `okp_racing_races` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `type` enum('public','private') NOT NULL,
  `entry_fee` int(10) unsigned NOT NULL DEFAULT 0,
  `zone_name` varchar(255) NOT NULL,
  `winner_id` int(10) unsigned NOT NULL,
  `prize` int(10) unsigned NOT NULL,
  `winning_time` int(10) unsigned NOT NULL,
  `created_at` datetime NOT NULL DEFAULT curdate(),
  PRIMARY KEY (`id`),
  KEY `user_fk` (`winner_id`),
  KEY `created_at` (`created_at`),
  KEY `type` (`type`),
  CONSTRAINT `user_fk` FOREIGN KEY (`winner_id`) REFERENCES `okp_racing_stats` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
]]
L23_1 = [[
CREATE TABLE IF NOT EXISTS `okp_racing_participants` (
  `raceId` int(11) unsigned NOT NULL,
  `userId` int(11) unsigned NOT NULL,
  `time` int(11) unsigned DEFAULT NULL,
  UNIQUE KEY `race_participant` (`raceId`,`userId`),
  KEY `raceId` (`raceId`),
  KEY `user_foreign_key` (`userId`),
  CONSTRAINT `race_foreign_key` FOREIGN KEY (`raceId`) REFERENCES `okp_racing_races` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `user_foreign_key` FOREIGN KEY (`userId`) REFERENCES `okp_racing_stats` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
]]
L24_1 = [[
CREATE TABLE IF NOT EXISTS `okp_racing_routes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `zone_name` varchar(255) NOT NULL,
  `checkpoints` longtext NOT NULL,
  `creator_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `creator_id` (`creator_id`),
  CONSTRAINT `creator_id` FOREIGN KEY (`creator_id`) REFERENCES `okp_racing_stats` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
]]
L25_1 = [[
CREATE TABLE IF NOT EXISTS `okp_v_accounts` (
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `verified` tinyint(1) DEFAULT 0,
  `moderator` tinyint(1) DEFAULT 0,
  `avatar` varchar(255) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `bio` varchar(150) DEFAULT NULL,
  `background` varchar(255) DEFAULT NULL,
  `following` longtext NOT NULL,
  `followers` longtext NOT NULL,
  `creator_license` varchar(255) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL,
  PRIMARY KEY (`username`),
  KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L26_1 = [[
CREATE TABLE IF NOT EXISTS `okp_v_chats` (
  `id` varchar(36) NOT NULL,
  `author` varchar(255) NOT NULL,
  `partner` varchar(255) NOT NULL,
  `created_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L27_1 = [[
CREATE TABLE IF NOT EXISTS `okp_v_comments` (
  `id` varchar(36) NOT NULL,
  `post_id` varchar(36) NOT NULL,
  `author` varchar(255) NOT NULL,
  `text` varchar(255) NOT NULL,
  `likes` longtext NOT NULL,
  `media` longtext DEFAULT NULL,
  `created_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id` (`id`),
  KEY `post_id` (`post_id`),
  KEY `author` (`author`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L28_1 = [[
CREATE TABLE IF NOT EXISTS `okp_v_posts` (
  `id` varchar(36) NOT NULL DEFAULT '',
  `author` varchar(255) NOT NULL,
  `text` varchar(255) NOT NULL,
  `likes` longtext NOT NULL,
  `comments` int(10) unsigned NOT NULL,
  `tags` longtext NOT NULL,
  `media` longtext DEFAULT NULL,
  `timestamp` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id` (`id`),
  KEY `author` (`author`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L29_1 = [[
CREATE TABLE IF NOT EXISTS `okp_v_shorts` (
  `id` varchar(36) NOT NULL,
  `author` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `likes` longtext NOT NULL,
  `comments` int(11) NOT NULL,
  `src` mediumtext NOT NULL,
  `created_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L30_1 = [[
CREATE TABLE IF NOT EXISTS `okp_v_stories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `media_src` text NOT NULL,
  `media_type` varchar(50) NOT NULL,
  `caption` varchar(255) DEFAULT NULL,
  `metadata` longtext DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT curtime(),
  `expires_at` datetime NOT NULL DEFAULT curtime(),
  PRIMARY KEY (`id`),
  KEY `username` (`username`),
  CONSTRAINT `FK_okp_v_stories_okp_v_accounts` FOREIGN KEY (`username`) REFERENCES `okp_v_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L31_1 = [[
CREATE TABLE IF NOT EXISTS `okp_work_job_applications` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `job` varchar(255) NOT NULL,
  `status` enum('pending','rejected','approved') NOT NULL DEFAULT 'pending',
  `author` varchar(255) NOT NULL,
  `author_char_id` varchar(255) NOT NULL,
  `author_phone_number` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT curtime(),
  PRIMARY KEY (`id`),
  KEY `status` (`status`),
  KEY `job` (`job`),
  KEY `author_char_id` (`author_char_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L32_1 = [[
CREATE TABLE IF NOT EXISTS `okp_work_news` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `job_name` varchar(255) NOT NULL,
  `featured` tinyint(4) NOT NULL,
  `author` varchar(255) NOT NULL,
  `creator_license` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT curtime(),
  PRIMARY KEY (`id`),
  KEY `job_name` (`job_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L33_1 = [[
CREATE TABLE IF NOT EXISTS `luxucex_accounts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `char_id` varchar(255) NOT NULL,
  `balance` bigint(20) NOT NULL DEFAULT 0,
  `crypto` longtext NOT NULL,
  `address` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `player` (`char_id`) USING BTREE,
  UNIQUE KEY `address` (`address`),
  KEY `char_id` (`char_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L34_1 = [[
CREATE TABLE IF NOT EXISTS `luxucex_market_transactions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `identifier` varchar(100) NOT NULL,
  `type` enum('buy','sell') NOT NULL,
  `coin` varchar(50) NOT NULL,
  `amount` decimal(20,8) unsigned NOT NULL,
  `price` decimal(20,8) unsigned NOT NULL,
  `created_at` datetime NOT NULL DEFAULT curtime(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L35_1 = [[
CREATE TABLE IF NOT EXISTS `luxucex_positions` (
  `code` char(36) NOT NULL,
  `pair` varchar(100) NOT NULL,
  `type` varchar(100) NOT NULL,
  `contract_quantity` varchar(100) NOT NULL,
  `entry` float NOT NULL,
  `leverage` int(11) NOT NULL,
  `allocated_margin` float NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `liquidation` float DEFAULT NULL,
  `owner` varchar(100) NOT NULL,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L36_1 = [[
CREATE TABLE IF NOT EXISTS `luxucex_tradinghistory` (
  `key` int(11) NOT NULL AUTO_INCREMENT,
  `pair` varchar(100) NOT NULL,
  `entry` varchar(100) DEFAULT NULL,
  `margin` varchar(100) NOT NULL,
  `leverage` varchar(100) NOT NULL,
  `size` varchar(100) NOT NULL,
  `type` varchar(100) NOT NULL,
  `close` varchar(100) DEFAULT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `action` varchar(100) NOT NULL,
  `pnl` varchar(100) DEFAULT NULL,
  `owner` varchar(100) NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L37_1 = [[
CREATE TABLE IF NOT EXISTS `luxucex_transfers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `sender` varchar(255) NOT NULL,
  `receiver` varchar(255) NOT NULL,
  `coin` varchar(255) NOT NULL,
  `amount` decimal(20,8) unsigned NOT NULL,
  `created_at` datetime NOT NULL DEFAULT curtime(),
  PRIMARY KEY (`id`),
  KEY `FK_luxucex_transfers_luxucex_accounts` (`sender`),
  KEY `FK_luxucex_transfers_luxucex_accounts_2` (`receiver`),
  CONSTRAINT `FK_luxucex_transfers_luxucex_accounts` FOREIGN KEY (`sender`) REFERENCES `luxucex_accounts` (`address`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_luxucex_transfers_luxucex_accounts_2` FOREIGN KEY (`receiver`) REFERENCES `luxucex_accounts` (`address`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L38_1 = [[
CREATE TRIGGER IF NOT EXISTS okp_v_comments_decrement
AFTER DELETE ON okp_v_comments
FOR EACH ROW
BEGIN
   UPDATE okp_v_posts SET comments = comments - 1 WHERE id = OLD.post_id;
END
]]
L39_1 = [[

CREATE TRIGGER IF NOT EXISTS okp_v_comments_increment
AFTER INSERT ON okp_v_comments
FOR EACH ROW
BEGIN
   UPDATE okp_v_posts SET comments = comments + 1 WHERE id = NEW.post_id;
END
]]
L0_1[1] = L1_1
L0_1[2] = L2_1
L0_1[3] = L3_1
L0_1[4] = L4_1
L0_1[5] = L5_1
L0_1[6] = L6_1
L0_1[7] = L7_1
L0_1[8] = L8_1
L0_1[9] = L9_1
L0_1[10] = L10_1
L0_1[11] = L11_1
L0_1[12] = L12_1
L0_1[13] = L13_1
L0_1[14] = L14_1
L0_1[15] = L15_1
L0_1[16] = L16_1
L0_1[17] = L17_1
L0_1[18] = L18_1
L0_1[19] = L19_1
L0_1[20] = L20_1
L0_1[21] = L21_1
L0_1[22] = L22_1
L0_1[23] = L23_1
L0_1[24] = L24_1
L0_1[25] = L25_1
L0_1[26] = L26_1
L0_1[27] = L27_1
L0_1[28] = L28_1
L0_1[29] = L29_1
L0_1[30] = L30_1
L0_1[31] = L31_1
L0_1[32] = L32_1
L0_1[33] = L33_1
L0_1[34] = L34_1
L0_1[35] = L35_1
L0_1[36] = L36_1
L0_1[37] = L37_1
L0_1[38] = L38_1
L0_1[39] = L39_1
L1_1 = promise
L2_1 = L1_1
L1_1 = L1_1.new
L1_1 = L1_1(L2_1)
L2_1 = MySQL
L2_1 = L2_1.ready
function L3_1()
  local L0_2, L1_2, L2_2
  L0_2 = pcall
  function L1_2()
    local L0_3, L1_3
    L0_3 = MySQL
    L0_3 = L0_3.scalar
    L0_3 = L0_3.await
    L1_3 = "SELECT 1 FROM okokphone_phones"
    L0_3(L1_3)
    L0_3 = MySQL
    L0_3 = L0_3.scalar
    L0_3 = L0_3.await
    L1_3 = "SELECT 1 FROM okokphone_backups"
    L0_3(L1_3)
  end
  L0_2 = L0_2(L1_2)
  if not L0_2 then
    L1_2 = MySQL
    L1_2 = L1_2.transaction
    L1_2 = L1_2.await
    L2_2 = L0_1
    L1_2(L2_2)
  end
  L1_2 = L1_1
  L2_2 = L1_2
  L1_2 = L1_2.resolve
  L1_2(L2_2)

-- Ensure 'participants' column exists in okokphone_chats
Citizen.CreateThread(function()
  MySQL.query('SHOW COLUMNS FROM `okokphone_chats` LIKE "participants"', {}, function(result)
    if not result or #result == 0 then
      print("[okokPhone] Adding missing 'participants' column to okokphone_chats table...")
      MySQL.query('ALTER TABLE `okokphone_chats` ADD COLUMN `participants` longtext DEFAULT NULL', {}, function(alterResult)
        print("[okokPhone] 'participants' column added to okokphone_chats table.")
      end)
    end
  end)
end)
end
L2_1(L3_1)
L2_1 = {}
L3_1 = MySQL
function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = table
  L1_2 = L1_2.insert
  L2_2 = L2_1
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L3_1.ready = L4_1
L3_1 = Citizen
L3_1 = L3_1.Await
L4_1 = L1_1
L3_1(L4_1)
L3_1 = ipairs
L4_1 = L2_1
L3_1, L4_1, L5_1, L6_1 = L3_1(L4_1)
for L7_1, L8_1 in L3_1, L4_1, L5_1, L6_1 do
  L9_1 = L8_1
  L9_1()
end
L3_1 = MySQL
function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2
  L1_2()
end
L3_1.ready = L4_1
L3_1 = Config
L3_1 = L3_1.InstallDB_Command
if L3_1 then
  L3_1 = RegisterCommand
  L4_1 = "okokphone_installdb"
  function L5_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = print
    L1_2 = "Installing database..."
    L0_2(L1_2)
    L0_2 = MySQL
    L0_2 = L0_2.transaction
    L0_2 = L0_2.await
    L1_2 = L0_1
    L0_2(L1_2)
    L0_2 = Ok
    L0_2 = L0_2.print
    L0_2 = L0_2.info
    L1_2 = "Database installed successfully."
    L0_2(L1_2)
    L0_2 = print
    L1_2 = "Stopping "
    L2_2 = GetCurrentResourceName
    L2_2 = L2_2()
    L3_2 = "..."
    L1_2 = L1_2 .. L2_2 .. L3_2
    L0_2(L1_2)
    L0_2 = StopResource
    L1_2 = GetCurrentResourceName
    L1_2, L2_2, L3_2 = L1_2()
    L0_2(L1_2, L2_2, L3_2)
  end
  L6_1 = true
  L3_1(L4_1, L5_1, L6_1)
end
