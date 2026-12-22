

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";




CREATE TABLE `activities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(80) NOT NULL,
  `category` varchar(80) DEFAULT NULL,
  `xp_reward` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `points_reward` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT json_object() CHECK (json_valid(`metadata`)),
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admin_announcements`
--

CREATE TABLE `admin_announcements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT json_array() CHECK (json_valid(`tags`)),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('draft','published','archived') NOT NULL DEFAULT 'published',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admin_audit_logs`
--

CREATE TABLE `admin_audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `admin_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(120) NOT NULL,
  `entity_type` varchar(120) NOT NULL,
  `entity_id` bigint(20) UNSIGNED DEFAULT NULL,
  `before_state` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`before_state`)),
  `after_state` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`after_state`)),
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `admin_audit_logs`
--

INSERT INTO `admin_audit_logs` (`id`, `admin_user_id`, `action`, `entity_type`, `entity_id`, `before_state`, `after_state`, `ip_address`, `created_at`) VALUES
(1, 11, 'review', 'india_pre_selection_application', 7, '{\"status\":\"pending\",\"review_note\":null,\"reviewed_at\":null,\"points_awarded\":0}', '{\"status\":\"approved\",\"review_note\":null,\"reviewed_by\":11,\"reviewed_at\":\"2026-08-25T07:18:14.623Z\"}', '::ffff:172.18.0.5', '2026-08-25 07:18:14'),
(2, 11, 'review', 'india_pre_selection_application', 2, '{\"status\":\"pending\",\"review_note\":null,\"reviewed_at\":null,\"points_awarded\":0}', '{\"status\":\"approved\",\"review_note\":null,\"reviewed_by\":11,\"reviewed_at\":\"2026-08-25T07:19:30.845Z\"}', '::ffff:172.18.0.5', '2026-08-25 07:19:30'),
(3, 11, 'review', 'india_pre_selection_application', 2, '{\"status\":\"approved\",\"review_note\":\"null\",\"reviewed_at\":\"2026-08-25T07:19:30.000Z\",\"points_awarded\":200}', '{\"status\":\"approved\",\"review_note\":\"null\",\"reviewed_by\":11,\"reviewed_at\":\"2026-08-25T07:19:40.384Z\"}', '::ffff:172.18.0.5', '2026-08-25 07:19:40'),
(4, 11, 'review', 'india_pre_selection_application', 1, '{\"status\":\"pending\",\"review_note\":null,\"reviewed_at\":null,\"points_awarded\":0}', '{\"status\":\"approved\",\"review_note\":null,\"reviewed_by\":11,\"reviewed_at\":\"2026-08-25T07:19:56.831Z\"}', '::ffff:172.18.0.5', '2026-08-25 07:19:56'),
(5, 11, 'review', 'india_pre_selection_application', 7, '{\"status\":\"approved\",\"review_note\":\"null\",\"reviewed_at\":\"2026-08-25T07:18:14.000Z\",\"points_awarded\":200}', '{\"status\":\"approved\",\"review_note\":\"null\",\"reviewed_by\":11,\"reviewed_at\":\"2026-08-25T10:54:33.580Z\"}', '::ffff:172.18.0.5', '2026-08-25 10:54:33'),
(6, 11, 'review', 'india_pre_selection_application', 7, '{\"status\":\"approved\",\"review_note\":\"null\",\"reviewed_at\":\"2026-08-25T10:54:33.000Z\",\"points_awarded\":200}', '{\"status\":\"approved\",\"review_note\":\"null\",\"reviewed_by\":11,\"reviewed_at\":\"2026-08-25T10:54:44.873Z\"}', '::ffff:172.18.0.5', '2026-08-25 10:54:44'),
(7, 11, 'review', 'india_pre_selection_application', 7, '{\"status\":\"approved\",\"review_note\":\"null\",\"reviewed_at\":\"2026-08-25T10:54:44.000Z\",\"points_awarded\":200}', '{\"status\":\"approved\",\"review_note\":\"null\",\"reviewed_by\":11,\"reviewed_at\":\"2026-08-25T10:56:33.338Z\"}', '::ffff:172.18.0.5', '2026-08-25 10:56:33'),
(8, 11, 'review', 'india_pre_selection_application', 7, '{\"status\":\"approved\",\"review_note\":\"null\",\"reviewed_at\":\"2026-08-25T10:56:33.000Z\",\"points_awarded\":200}', '{\"status\":\"approved\",\"review_note\":\"null\",\"reviewed_by\":11,\"reviewed_at\":\"2026-08-25T13:21:25.549Z\"}', '::ffff:172.18.0.5', '2026-08-25 13:21:25'),
(9, 57, 'review', 'india_pre_selection_application', 7, '{\"status\":\"approved\",\"review_note\":\"null\",\"reviewed_at\":\"2026-08-25T13:21:25.000Z\",\"points_awarded\":200}', '{\"status\":\"approved\",\"review_note\":\"null\",\"reviewed_by\":57,\"reviewed_at\":\"2026-08-27T04:45:57.939Z\"}', '::ffff:172.18.0.5', '2026-08-27 04:45:57'),
(10, 57, 'review', 'india_pre_selection_application', 9, '{\"status\":\"pending\",\"review_note\":null,\"reviewed_at\":null,\"points_awarded\":0}', '{\"status\":\"approved\",\"review_note\":null,\"reviewed_by\":57,\"reviewed_at\":\"2026-08-29T06:32:02.930Z\"}', '::ffff:172.18.0.5', '2026-08-29 06:32:02'),
(11, 57, 'review', 'india_pre_selection_application', 8, '{\"status\":\"pending\",\"review_note\":null,\"reviewed_at\":null,\"points_awarded\":0}', '{\"status\":\"approved\",\"review_note\":null,\"reviewed_by\":57,\"reviewed_at\":\"2026-08-29T06:32:10.719Z\"}', '::ffff:172.18.0.5', '2026-08-29 06:32:10'),
(12, 57, 'review', 'india_pre_selection_application', 11, '{\"status\":\"pending\",\"review_note\":null,\"reviewed_at\":null,\"points_awarded\":0}', '{\"status\":\"approved\",\"review_note\":null,\"reviewed_by\":57,\"reviewed_at\":\"2026-08-31T10:01:08.125Z\"}', '::ffff:172.18.0.5', '2026-08-31 10:01:08');

-- --------------------------------------------------------

--
-- Table structure for table `admin_sent_emails`
--

CREATE TABLE `admin_sent_emails` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `delivery_mode` enum('bulk','single') NOT NULL,
  `recipient_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `recipients_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`recipients_json`)),
  `recipient_names_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`recipient_names_json`)),
  `cc_addresses` text DEFAULT NULL,
  `subject` varchar(255) NOT NULL,
  `body` mediumtext NOT NULL,
  `status` enum('sent','failed') NOT NULL,
  `error_message` text DEFAULT NULL,
  `sent_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `admin_sent_emails`
--

INSERT INTO `admin_sent_emails` (`id`, `created_by`, `delivery_mode`, `recipient_count`, `recipients_json`, `recipient_names_json`, `cc_addresses`, `subject`, `body`, `status`, `error_message`, `sent_at`, `created_at`) VALUES
(4, 57, 'single', 1, '[\"albertwarepam1@gmail.com\"]', '[\"Warepam Albert\"]', 'taehwanlim@gmail.com, lkmallshop@gmail.com', 'Required Information – Itaewon World Music Festival India Pre-Selection', 'Dear Warepam Albert,\n\nThank you for your submission for the Itaewon World Music Festival 2026 – India Pre-Selection.\n\nWhile reviewing your submission, we noticed that your phone number was not provided in the submitted details.\n\nPlease note that the phone number is mandatory as part of the participant information and is required for further communication regarding the selection process.\n\nKindly reply to this email with your active contact number at the earliest so that we can complete your submission details.\n\nThank you for your cooperation.\n\nBest regards,\nK-CUBE India Team\nItaewon World Music Festival 2026 – India Pre-Selection', 'sent', NULL, '2026-08-31 07:40:56', '2026-08-31 07:40:56');

-- --------------------------------------------------------

--
-- Table structure for table `auth_identities`
--

CREATE TABLE `auth_identities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `provider` enum('password','google','phone_otp') NOT NULL,
  `provider_user_id` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `verified` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `auth_identities`
--

INSERT INTO `auth_identities` (`id`, `user_id`, `provider`, `provider_user_id`, `email`, `phone`, `verified`, `created_at`, `updated_at`) VALUES
(2, 6, 'password', 'koreanshop.in@gmail.com', 'koreanshop.in@gmail.com', NULL, 1, '2026-06-30 14:41:35', '2026-06-30 14:41:50'),
(3, 7, 'password', 'tabipao996@gmail.com', 'tabipao996@gmail.com', NULL, 1, '2026-07-01 04:17:13', '2026-07-01 04:17:38'),
(5, 9, 'password', 'akadumai682@gmail.com', 'akadumai682@gmail.com', NULL, 1, '2026-07-01 04:27:59', '2026-07-01 04:49:02'),
(7, 11, 'password', 'admin@kcube.local', 'admin@kcube.local', NULL, 1, '2026-07-01 10:06:10', '2026-07-01 10:06:10'),
(10, 14, 'password', 'dreambasketsf@gmail.com', 'dreambasketsf@gmail.com', NULL, 1, '2026-07-05 07:19:32', '2026-07-05 07:20:22'),
(20, 26, 'password', 'dachenangmo2000@gmail.com', 'dachenangmo2000@gmail.com', NULL, 1, '2026-08-12 04:30:56', '2026-08-12 04:53:12'),
(22, 28, 'password', 'padmachuskit74@gmail.com', 'padmachuskit74@gmail.com', NULL, 1, '2026-08-12 04:45:47', '2026-08-12 04:52:03'),
(23, 29, 'password', 'mlokeshwari78@gmail.com', 'mlokeshwari78@gmail.com', NULL, 1, '2026-08-13 05:54:10', '2026-08-13 05:55:05'),
(27, 33, 'password', 'thotdharshok@gmail.com', 'thotdharshok@gmail.com', NULL, 1, '2026-08-21 11:49:46', '2026-08-21 11:50:38'),
(28, 34, 'password', 'ashlaughty@gmail.com', 'ashlaughty@gmail.com', NULL, 1, '2026-08-21 12:54:21', '2026-08-21 12:54:43'),
(29, 35, 'password', 'khongsainengneivah597@gmail.com', 'khongsainengneivah597@gmail.com', NULL, 1, '2026-08-22 08:31:03', '2026-08-22 08:31:28'),
(30, 36, 'password', 'chinchoihoihaokip192@gmail.com', 'chinchoihoihaokip192@gmail.com', NULL, 1, '2026-08-24 07:41:30', '2026-08-24 07:41:56'),
(31, 37, 'password', 'kingkong9013006684@gmail.com', 'kingkong9013006684@gmail.com', NULL, 1, '2026-08-24 09:32:54', '2026-08-24 09:36:47'),
(32, 38, 'password', 'pandyaridham70@gmail.com', 'pandyaridham70@gmail.com', NULL, 1, '2026-08-24 09:48:38', '2026-08-24 09:49:23'),
(33, 39, 'password', 'albertwarepam9@gmail.com', 'albertwarepam9@gmail.com', NULL, 1, '2026-08-24 10:19:40', '2026-08-24 10:19:55'),
(34, 40, 'password', 'albertwarepam1@gmail.com', 'albertwarepam1@gmail.com', NULL, 1, '2026-08-24 10:23:09', '2026-08-24 10:23:21'),
(43, 49, 'password', 'somayarumthao93@gmail.com', 'somayarumthao93@gmail.com', NULL, 1, '2026-08-25 06:46:08', '2026-08-25 06:46:29'),
(44, 50, 'password', 'kulkarnisiyu@gmail.com', 'kulkarnisiyu@gmail.com', NULL, 1, '2026-08-25 12:25:22', '2026-08-25 12:25:54'),
(45, 51, 'password', 'harshini.kx07@gmail.com', 'harshini.kx07@gmail.com', NULL, 1, '2026-08-25 12:41:32', '2026-08-25 12:42:00'),
(46, 52, 'password', 'divyadivyachauhan924@gmail.com', 'divyadivyachauhan924@gmail.com', NULL, 0, '2026-08-25 13:07:51', '2026-08-25 13:07:51'),
(47, 53, 'password', 'kristiangami18@icloud.com', 'kristiangami18@icloud.com', NULL, 0, '2026-08-25 13:27:11', '2026-08-25 13:27:11'),
(48, 54, 'password', 'pranavbutale05@gmail.com', 'pranavbutale05@gmail.com', NULL, 1, '2026-08-25 15:34:53', '2026-08-25 15:35:58'),
(49, 55, 'password', 'dyuthib13@gmail.com', 'dyuthib13@gmail.com', NULL, 1, '2026-08-25 16:02:50', '2026-08-25 16:03:10'),
(50, 56, 'password', 'puhalsweta9876@gmail.com', 'puhalsweta9876@gmail.com', NULL, 0, '2026-08-26 09:38:32', '2026-08-26 09:38:32'),
(51, 57, 'password', 'kcubeadm@gmail.com', 'kcubeadm@gmail.com', NULL, 1, '2026-08-26 12:53:30', '2026-08-26 12:53:30'),
(52, 58, 'password', 'pushkarsolanki1888@gmail.com', 'pushkarsolanki1888@gmail.com', NULL, 1, '2026-08-28 17:03:54', '2026-08-28 17:05:34'),
(53, 59, 'password', 'boredandtired0mg@gmail.com', 'boredandtired0mg@gmail.com', NULL, 1, '2026-08-31 06:16:23', '2026-08-31 06:17:21'),
(54, 60, 'password', 'ppuriii.07@gmail.com', 'ppuriii.07@gmail.com', NULL, 1, '2026-08-31 17:38:57', '2026-08-31 17:39:42'),
(55, 61, 'password', 'malsawmkimigogoi@gmail.com', 'malsawmkimigogoi@gmail.com', NULL, 1, '2026-09-16 18:01:31', '2026-09-16 18:02:00'),
(56, 62, 'password', 'saniyafatima7043@gmail.com', 'saniyafatima7043@gmail.com', NULL, 1, '2026-09-17 11:47:07', '2026-09-17 11:48:15'),
(57, 63, 'password', 'sharshita92052@gmail.com', 'sharshita92052@gmail.com', NULL, 0, '2026-09-21 07:15:16', '2026-09-21 07:15:16'),
(58, 64, 'password', 'sonakshi00988@gmail.com', 'sonakshi00988@gmail.com', NULL, 0, '2026-09-21 07:19:08', '2026-09-21 07:19:08'),
(59, 65, 'password', 'ainakshi270@gmail.com', 'ainakshi270@gmail.com', NULL, 0, '2026-09-27 13:56:10', '2026-09-27 13:56:10'),
(60, 66, 'password', 'yameemajt@gmail.com', 'yameemajt@gmail.com', NULL, 0, '2026-11-04 12:44:37', '2026-11-04 12:44:37');

-- --------------------------------------------------------

--
-- Table structure for table `chapters`
--

CREATE TABLE `chapters` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(220) NOT NULL,
  `description` text DEFAULT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `country` varchar(100) NOT NULL,
  `leader_id` bigint(20) UNSIGNED DEFAULT NULL,
  `member_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `status` enum('pending','approved','archived') NOT NULL DEFAULT 'pending',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chapters_members`
--

CREATE TABLE `chapters_members` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `chapter_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `role` enum('leader','member') NOT NULL DEFAULT 'member',
  `joined_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cms_blocks`
--

CREATE TABLE `cms_blocks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `page_id` bigint(20) UNSIGNED NOT NULL,
  `block_key` varchar(120) NOT NULL,
  `block_type` enum('hero','rich_text','card_grid','faq','cta','form','reward_rule','seo_schema') NOT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `content_en` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT json_object() CHECK (json_valid(`content_en`)),
  `content_ko` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT json_object() CHECK (json_valid(`content_ko`)),
  `content_hi` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT json_object() CHECK (json_valid(`content_hi`)),
  `status` enum('draft','published','archived') NOT NULL DEFAULT 'published',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `cms_blocks`
--

INSERT INTO `cms_blocks` (`id`, `page_id`, `block_key`, `block_type`, `sort_order`, `content_en`, `content_ko`, `content_hi`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'static_detail_content', 'rich_text', 0, '{\"category\":\"activities\",\"slug\":\"k-pop-missions\",\"title\":{\"en\":\"K-Pop Missions\",\"ko\":\"K-Pop 미션\",\"hi\":\"के-पॉप मिशन\"},\"eyebrow\":{\"en\":\"Activities\",\"ko\":\"활동\",\"hi\":\"गतिविधियाँ\"},\"summary\":{\"en\":\"Simple K-Pop tasks, pre-selection, and singing video submissions that earn points.\",\"ko\":\"간단한 K-Pop 미션, 예선, 노래 영상 제출로 포인트를 적립합니다.\",\"hi\":\"Simple K-Pop tasks, pre-selection aur singing video submissions se points milte hain.\"},\"seo\":\"K-Pop missions, Korean music activities, fan quiz, K-CUBE points rewards\",\"points\":80,\"protectedAction\":true,\"bullets\":[{\"en\":\"Join the K-CUBE India Pre-Selection from this mission.\",\"ko\":\"이 미션에서 K-CUBE India 예선에 참여하세요.\",\"hi\":\"Is mission se K-CUBE India Pre-Selection join karein.\"},{\"en\":\"Submit your singing video daily or weekly for more points.\",\"ko\":\"매일 또는 주간으로 노래 영상을 제출하면 더 많은 포인트를 받을 수 있습니다.\",\"hi\":\"Daily ya weekly singing video submit karke more points earn karein.\"},{\"en\":\"Simple tasks keep the page easy for first-time users.\",\"ko\":\"처음 보는 사람도 이해하기 쉬운 구성입니다.\",\"hi\":\"Simple tasks page ko first-time users ke liye easy rakhte hain.\"}],\"sections\":[{\"title\":{\"en\":\"K-CUBE India Pre-Selection\",\"ko\":\"K-CUBE India Pre-Selection\",\"hi\":\"K-CUBE India Pre-Selection\"},\"content\":[{\"en\":\"India-level pre-selection for singers and musical artists heading toward Seoul.\",\"ko\":\"서울로 향하는 가수와 음악가를 위한 인도 예선입니다.\",\"hi\":\"India-level pre-selection for singers and musical artists heading toward Seoul.\"},{\"en\":\"Use this step to apply for the India stage and stay in the K-CUBE music journey.\",\"ko\":\"이 단계에서 인도 무대 지원을 진행하고 K-CUBE 음악 여정을 이어가세요.\",\"hi\":\"Use this step to apply for the India stage and stay in the K-CUBE music journey.\"}]},{\"title\":{\"en\":\"Submit Your Singing Video\",\"ko\":\"Submit Your Singing Video\",\"hi\":\"Submit Your Singing Video\"},\"content\":[{\"en\":\"Submit a short singing video daily or weekly for more points.\",\"ko\":\"짧은 노래 영상을 매일 또는 주간으로 제출하면 더 많은 포인트를 받을 수 있습니다.\",\"hi\":\"Daily ya weekly short singing video submit karke more points earn karein.\"},{\"en\":\"This keeps the mission active and gives creators a simple way to participate.\",\"ko\":\"이 미션은 크리에이터가 쉽게 참여할 수 있는 형태로 유지됩니다.\",\"hi\":\"Ye mission creators ke liye simple participation way deta hai.\"}]}]}', '{\"category\":\"activities\",\"slug\":\"k-pop-missions\",\"title\":{\"en\":\"K-Pop Missions\",\"ko\":\"K-Pop 미션\",\"hi\":\"के-पॉप मिशन\"},\"eyebrow\":{\"en\":\"Activities\",\"ko\":\"활동\",\"hi\":\"गतिविधियाँ\"},\"summary\":{\"en\":\"Simple K-Pop tasks, pre-selection, and singing video submissions that earn points.\",\"ko\":\"간단한 K-Pop 미션, 예선, 노래 영상 제출로 포인트를 적립합니다.\",\"hi\":\"Simple K-Pop tasks, pre-selection aur singing video submissions se points milte hain.\"},\"seo\":\"K-Pop missions, Korean music activities, fan quiz, K-CUBE points rewards\",\"points\":80,\"protectedAction\":true,\"bullets\":[{\"en\":\"Join the K-CUBE India Pre-Selection from this mission.\",\"ko\":\"이 미션에서 K-CUBE India 예선에 참여하세요.\",\"hi\":\"Is mission se K-CUBE India Pre-Selection join karein.\"},{\"en\":\"Submit your singing video daily or weekly for more points.\",\"ko\":\"매일 또는 주간으로 노래 영상을 제출하면 더 많은 포인트를 받을 수 있습니다.\",\"hi\":\"Daily ya weekly singing video submit karke more points earn karein.\"},{\"en\":\"Simple tasks keep the page easy for first-time users.\",\"ko\":\"처음 보는 사람도 이해하기 쉬운 구성입니다.\",\"hi\":\"Simple tasks page ko first-time users ke liye easy rakhte hain.\"}],\"sections\":[{\"title\":{\"en\":\"K-CUBE India Pre-Selection\",\"ko\":\"K-CUBE India Pre-Selection\",\"hi\":\"K-CUBE India Pre-Selection\"},\"content\":[{\"en\":\"India-level pre-selection for singers and musical artists heading toward Seoul.\",\"ko\":\"서울로 향하는 가수와 음악가를 위한 인도 예선입니다.\",\"hi\":\"India-level pre-selection for singers and musical artists heading toward Seoul.\"},{\"en\":\"Use this step to apply for the India stage and stay in the K-CUBE music journey.\",\"ko\":\"이 단계에서 인도 무대 지원을 진행하고 K-CUBE 음악 여정을 이어가세요.\",\"hi\":\"Use this step to apply for the India stage and stay in the K-CUBE music journey.\"}]},{\"title\":{\"en\":\"Submit Your Singing Video\",\"ko\":\"Submit Your Singing Video\",\"hi\":\"Submit Your Singing Video\"},\"content\":[{\"en\":\"Submit a short singing video daily or weekly for more points.\",\"ko\":\"짧은 노래 영상을 매일 또는 주간으로 제출하면 더 많은 포인트를 받을 수 있습니다.\",\"hi\":\"Daily ya weekly short singing video submit karke more points earn karein.\"},{\"en\":\"This keeps the mission active and gives creators a simple way to participate.\",\"ko\":\"이 미션은 크리에이터가 쉽게 참여할 수 있는 형태로 유지됩니다.\",\"hi\":\"Ye mission creators ke liye simple participation way deta hai.\"}]}]}', '{\"category\":\"activities\",\"slug\":\"k-pop-missions\",\"title\":{\"en\":\"K-Pop Missions\",\"ko\":\"K-Pop 미션\",\"hi\":\"के-पॉप मिशन\"},\"eyebrow\":{\"en\":\"Activities\",\"ko\":\"활동\",\"hi\":\"गतिविधियाँ\"},\"summary\":{\"en\":\"Simple K-Pop tasks, pre-selection, and singing video submissions that earn points.\",\"ko\":\"간단한 K-Pop 미션, 예선, 노래 영상 제출로 포인트를 적립합니다.\",\"hi\":\"Simple K-Pop tasks, pre-selection aur singing video submissions se points milte hain.\"},\"seo\":\"K-Pop missions, Korean music activities, fan quiz, K-CUBE points rewards\",\"points\":80,\"protectedAction\":true,\"bullets\":[{\"en\":\"Join the K-CUBE India Pre-Selection from this mission.\",\"ko\":\"이 미션에서 K-CUBE India 예선에 참여하세요.\",\"hi\":\"Is mission se K-CUBE India Pre-Selection join karein.\"},{\"en\":\"Submit your singing video daily or weekly for more points.\",\"ko\":\"매일 또는 주간으로 노래 영상을 제출하면 더 많은 포인트를 받을 수 있습니다.\",\"hi\":\"Daily ya weekly singing video submit karke more points earn karein.\"},{\"en\":\"Simple tasks keep the page easy for first-time users.\",\"ko\":\"처음 보는 사람도 이해하기 쉬운 구성입니다.\",\"hi\":\"Simple tasks page ko first-time users ke liye easy rakhte hain.\"}],\"sections\":[{\"title\":{\"en\":\"K-CUBE India Pre-Selection\",\"ko\":\"K-CUBE India Pre-Selection\",\"hi\":\"K-CUBE India Pre-Selection\"},\"content\":[{\"en\":\"India-level pre-selection for singers and musical artists heading toward Seoul.\",\"ko\":\"서울로 향하는 가수와 음악가를 위한 인도 예선입니다.\",\"hi\":\"India-level pre-selection for singers and musical artists heading toward Seoul.\"},{\"en\":\"Use this step to apply for the India stage and stay in the K-CUBE music journey.\",\"ko\":\"이 단계에서 인도 무대 지원을 진행하고 K-CUBE 음악 여정을 이어가세요.\",\"hi\":\"Use this step to apply for the India stage and stay in the K-CUBE music journey.\"}]},{\"title\":{\"en\":\"Submit Your Singing Video\",\"ko\":\"Submit Your Singing Video\",\"hi\":\"Submit Your Singing Video\"},\"content\":[{\"en\":\"Submit a short singing video daily or weekly for more points.\",\"ko\":\"짧은 노래 영상을 매일 또는 주간으로 제출하면 더 많은 포인트를 받을 수 있습니다.\",\"hi\":\"Daily ya weekly short singing video submit karke more points earn karein.\"},{\"en\":\"This keeps the mission active and gives creators a simple way to participate.\",\"ko\":\"이 미션은 크리에이터가 쉽게 참여할 수 있는 형태로 유지됩니다.\",\"hi\":\"Ye mission creators ke liye simple participation way deta hai.\"}]}]}', 'published', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(2, 2, 'static_detail_content', 'rich_text', 0, '{\"category\":\"activities\",\"slug\":\"k-dance-covers\",\"title\":{\"en\":\"K-Dance Covers\",\"ko\":\"K-Dance 커버\",\"hi\":\"के-डांस कवर\"},\"eyebrow\":{\"en\":\"Activities\",\"ko\":\"활동\",\"hi\":\"गतिविधियाँ\"},\"summary\":{\"en\":\"Dance cover uploads, workshops, and challenges for Korean culture lovers.\",\"ko\":\"한국 문화를 좋아하는 사람들을 위한 댄스 커버 업로드, 워크숍, 챌린지.\",\"hi\":\"कोरियाई संस्कृति प्रेमियों के लिए डांस कवर अपलोड, वर्कशॉप और चुनौतियाँ।\"},\"seo\":\"K-Dance cover challenge, Korean dance workshop, K-CUBE activities\",\"points\":150,\"protectedAction\":true,\"bullets\":[{\"en\":\"Upload a cover and apply for challenge review.\",\"ko\":\"커버 영상을 업로드하고 챌린지 심사를 신청하세요.\",\"hi\":\"कवर अपलोड करें और चुनौती समीक्षा के लिए आवेदन करें।\"},{\"en\":\"Earn bonus points for approved submissions.\",\"ko\":\"승인된 제출물에 보너스 포인트가 지급됩니다.\",\"hi\":\"स्वीकृत सबमिशन पर बोनस पॉइंट्स कमाएँ।\"},{\"en\":\"Great for social growth and creator campaigns.\",\"ko\":\"소셜 성장과 크리에이터 캠페인에 적합합니다.\",\"hi\":\"सोशल ग्रोथ और क्रिएटर कैंपेन के लिए बेहतरीन।\"}],\"sections\":[{\"title\":{\"en\":\"Dance cover journey\",\"ko\":\"댄스 커버 여정\",\"hi\":\"Dance cover journey\"},\"content\":[{\"en\":\"Record your K-Dance cover, upload it with a story, and connect to community workshops for feedback and visibility.\",\"ko\":\"K-Dance 커버를 녹화하여 스토리와 함께 업로드하고 피드백과 가시성을 위해 커뮤니티 워크숍에 연결하세요.\",\"hi\":\"K-Dance cover record karo, story ke saath upload karo aur community workshops se feedback lo.\"},{\"en\":\"This page is built for creators who want both cultural expression and tangible engagement rewards.\",\"ko\":\"이 페이지는 문화적 표현과 실질적인 참여 보상을 모두 원하는 크리에이터를 위해 만들어졌습니다.\",\"hi\":\"Ye page creators ke liye hai jo cultural expression aur engagement rewards dono chahte hain.\"}]},{\"title\":{\"en\":\"Why K-Dance matters\",\"ko\":\"왜 K-댄스가 중요한가\",\"hi\":\"Why K-Dance matters\"},\"content\":[{\"en\":\"Korean dance has become a global cultural connector; your covers help bring the movement into India’s digital creator ecosystem.\",\"ko\":\"한국 댄스는 글로벌 문화 연결자가 되었으며, 당신의 커버는 이 움직임을 인도의 디지털 크리에이터 생태계로 가져옵니다.\",\"hi\":\"Korean dance global cultural connector hai; aapke covers India creator ecosystem tak le jaate hain.\"},{\"en\":\"Approved submissions earn extra points, and high-performing covers can be highlighted in campaign showcases.\",\"ko\":\"승인된 제출물은 추가 포인트를 얻고, 성과가 좋은 커버는 캠페인 쇼케이스에 강조될 수 있습니다.\",\"hi\":\"Approved submissions extra points paate hain aur top covers showcase mein aa sakte hain.\"}]}]}', '{\"category\":\"activities\",\"slug\":\"k-dance-covers\",\"title\":{\"en\":\"K-Dance Covers\",\"ko\":\"K-Dance 커버\",\"hi\":\"के-डांस कवर\"},\"eyebrow\":{\"en\":\"Activities\",\"ko\":\"활동\",\"hi\":\"गतिविधियाँ\"},\"summary\":{\"en\":\"Dance cover uploads, workshops, and challenges for Korean culture lovers.\",\"ko\":\"한국 문화를 좋아하는 사람들을 위한 댄스 커버 업로드, 워크숍, 챌린지.\",\"hi\":\"कोरियाई संस्कृति प्रेमियों के लिए डांस कवर अपलोड, वर्कशॉप और चुनौतियाँ।\"},\"seo\":\"K-Dance cover challenge, Korean dance workshop, K-CUBE activities\",\"points\":150,\"protectedAction\":true,\"bullets\":[{\"en\":\"Upload a cover and apply for challenge review.\",\"ko\":\"커버 영상을 업로드하고 챌린지 심사를 신청하세요.\",\"hi\":\"कवर अपलोड करें और चुनौती समीक्षा के लिए आवेदन करें।\"},{\"en\":\"Earn bonus points for approved submissions.\",\"ko\":\"승인된 제출물에 보너스 포인트가 지급됩니다.\",\"hi\":\"स्वीकृत सबमिशन पर बोनस पॉइंट्स कमाएँ।\"},{\"en\":\"Great for social growth and creator campaigns.\",\"ko\":\"소셜 성장과 크리에이터 캠페인에 적합합니다.\",\"hi\":\"सोशल ग्रोथ और क्रिएटर कैंपेन के लिए बेहतरीन।\"}],\"sections\":[{\"title\":{\"en\":\"Dance cover journey\",\"ko\":\"댄스 커버 여정\",\"hi\":\"Dance cover journey\"},\"content\":[{\"en\":\"Record your K-Dance cover, upload it with a story, and connect to community workshops for feedback and visibility.\",\"ko\":\"K-Dance 커버를 녹화하여 스토리와 함께 업로드하고 피드백과 가시성을 위해 커뮤니티 워크숍에 연결하세요.\",\"hi\":\"K-Dance cover record karo, story ke saath upload karo aur community workshops se feedback lo.\"},{\"en\":\"This page is built for creators who want both cultural expression and tangible engagement rewards.\",\"ko\":\"이 페이지는 문화적 표현과 실질적인 참여 보상을 모두 원하는 크리에이터를 위해 만들어졌습니다.\",\"hi\":\"Ye page creators ke liye hai jo cultural expression aur engagement rewards dono chahte hain.\"}]},{\"title\":{\"en\":\"Why K-Dance matters\",\"ko\":\"왜 K-댄스가 중요한가\",\"hi\":\"Why K-Dance matters\"},\"content\":[{\"en\":\"Korean dance has become a global cultural connector; your covers help bring the movement into India’s digital creator ecosystem.\",\"ko\":\"한국 댄스는 글로벌 문화 연결자가 되었으며, 당신의 커버는 이 움직임을 인도의 디지털 크리에이터 생태계로 가져옵니다.\",\"hi\":\"Korean dance global cultural connector hai; aapke covers India creator ecosystem tak le jaate hain.\"},{\"en\":\"Approved submissions earn extra points, and high-performing covers can be highlighted in campaign showcases.\",\"ko\":\"승인된 제출물은 추가 포인트를 얻고, 성과가 좋은 커버는 캠페인 쇼케이스에 강조될 수 있습니다.\",\"hi\":\"Approved submissions extra points paate hain aur top covers showcase mein aa sakte hain.\"}]}]}', '{\"category\":\"activities\",\"slug\":\"k-dance-covers\",\"title\":{\"en\":\"K-Dance Covers\",\"ko\":\"K-Dance 커버\",\"hi\":\"के-डांस कवर\"},\"eyebrow\":{\"en\":\"Activities\",\"ko\":\"활동\",\"hi\":\"गतिविधियाँ\"},\"summary\":{\"en\":\"Dance cover uploads, workshops, and challenges for Korean culture lovers.\",\"ko\":\"한국 문화를 좋아하는 사람들을 위한 댄스 커버 업로드, 워크숍, 챌린지.\",\"hi\":\"कोरियाई संस्कृति प्रेमियों के लिए डांस कवर अपलोड, वर्कशॉप और चुनौतियाँ।\"},\"seo\":\"K-Dance cover challenge, Korean dance workshop, K-CUBE activities\",\"points\":150,\"protectedAction\":true,\"bullets\":[{\"en\":\"Upload a cover and apply for challenge review.\",\"ko\":\"커버 영상을 업로드하고 챌린지 심사를 신청하세요.\",\"hi\":\"कवर अपलोड करें और चुनौती समीक्षा के लिए आवेदन करें।\"},{\"en\":\"Earn bonus points for approved submissions.\",\"ko\":\"승인된 제출물에 보너스 포인트가 지급됩니다.\",\"hi\":\"स्वीकृत सबमिशन पर बोनस पॉइंट्स कमाएँ।\"},{\"en\":\"Great for social growth and creator campaigns.\",\"ko\":\"소셜 성장과 크리에이터 캠페인에 적합합니다.\",\"hi\":\"सोशल ग्रोथ और क्रिएटर कैंपेन के लिए बेहतरीन।\"}],\"sections\":[{\"title\":{\"en\":\"Dance cover journey\",\"ko\":\"댄스 커버 여정\",\"hi\":\"Dance cover journey\"},\"content\":[{\"en\":\"Record your K-Dance cover, upload it with a story, and connect to community workshops for feedback and visibility.\",\"ko\":\"K-Dance 커버를 녹화하여 스토리와 함께 업로드하고 피드백과 가시성을 위해 커뮤니티 워크숍에 연결하세요.\",\"hi\":\"K-Dance cover record karo, story ke saath upload karo aur community workshops se feedback lo.\"},{\"en\":\"This page is built for creators who want both cultural expression and tangible engagement rewards.\",\"ko\":\"이 페이지는 문화적 표현과 실질적인 참여 보상을 모두 원하는 크리에이터를 위해 만들어졌습니다.\",\"hi\":\"Ye page creators ke liye hai jo cultural expression aur engagement rewards dono chahte hain.\"}]},{\"title\":{\"en\":\"Why K-Dance matters\",\"ko\":\"왜 K-댄스가 중요한가\",\"hi\":\"Why K-Dance matters\"},\"content\":[{\"en\":\"Korean dance has become a global cultural connector; your covers help bring the movement into India’s digital creator ecosystem.\",\"ko\":\"한국 댄스는 글로벌 문화 연결자가 되었으며, 당신의 커버는 이 움직임을 인도의 디지털 크리에이터 생태계로 가져옵니다.\",\"hi\":\"Korean dance global cultural connector hai; aapke covers India creator ecosystem tak le jaate hain.\"},{\"en\":\"Approved submissions earn extra points, and high-performing covers can be highlighted in campaign showcases.\",\"ko\":\"승인된 제출물은 추가 포인트를 얻고, 성과가 좋은 커버는 캠페인 쇼케이스에 강조될 수 있습니다.\",\"hi\":\"Approved submissions extra points paate hain aur top covers showcase mein aa sakte hain.\"}]}]}', 'published', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(3, 3, 'static_detail_content', 'rich_text', 0, '{\"category\":\"activities\",\"slug\":\"k-drama-culture\",\"title\":{\"en\":\"K-Drama & Culture Tasks\",\"ko\":\"K-드라마와 문화 미션\",\"hi\":\"के-ड्रामा और संस्कृति कार्य\"},\"eyebrow\":{\"en\":\"Activities\",\"ko\":\"활동\",\"hi\":\"गतिविधियाँ\"},\"summary\":{\"en\":\"Drama quizzes, beauty, fashion, lifestyle, and Korean culture tasks.\",\"ko\":\"드라마 퀴즈, 뷰티, 패션, 라이프스타일, 한국 문화 미션.\",\"hi\":\"ड्रामा क्विज़, ब्यूटी, फैशन, लाइफस्टाइल और कोरियाई संस्कृति कार्य।\"},\"seo\":\"Korean drama quiz, K-culture activities, K-beauty fashion missions\",\"points\":90,\"protectedAction\":true,\"bullets\":[{\"en\":\"Take quizzes around Korean dramas and culture.\",\"ko\":\"한국 드라마와 문화 퀴즈를 풀어보세요.\",\"hi\":\"कोरियाई ड्रामा और संस्कृति पर क्विज़ लें।\"},{\"en\":\"Join beauty, fashion, and lifestyle campaigns.\",\"ko\":\"뷰티, 패션, 라이프스타일 캠페인에 참여하세요.\",\"hi\":\"ब्यूटी, फैशन और लाइफस्टाइल कैंपेन में शामिल हों।\"},{\"en\":\"Each verified task can add to the Korea trip score.\",\"ko\":\"검증된 미션은 한국 여행 점수에 반영됩니다.\",\"hi\":\"हर सत्यापित कार्य कोरिया यात्रा स्कोर में जुड़ सकता है।\"}],\"sections\":[{\"title\":{\"en\":\"Story-driven culture tasks\",\"ko\":\"스토리 중심 문화 미션\",\"hi\":\"Story-driven culture tasks\"},\"content\":[{\"en\":\"Explore questions, mini-challenges, and creative prompts drawn from K-Dramas, beauty trends, and lifestyle stories.\",\"ko\":\"K-드라마, 뷰티 트렌드, 라이프스타일 스토리에서 영감을 받은 질문, 미니 챌린지, 창의적인 프롬프트를 탐험하세요.\",\"hi\":\"Explore questions, mini-challenges aur creative prompts from K-Dramas, beauty, lifestyle.\"},{\"en\":\"Each task is built to help you learn Korean culture while earning verified engagement points.\",\"ko\":\"각 미션은 검증된 참여 포인트를 얻는 동안 한국 문화를 배우도록 설계되었습니다.\",\"hi\":\"Each task helps you learn Korean culture and earn verified engagement points.\"}]},{\"title\":{\"en\":\"Impact on your Korea trip\",\"ko\":\"한국 여행에 미치는 영향\",\"hi\":\"Impact on your Korea trip\"},\"content\":[{\"en\":\"Completing culture tasks strengthens your profile as a diverse participant in the K-CUBE ecosystem.\",\"ko\":\"문화 미션을 완료하면 K-CUBE 생태계에서 다양한 참여자로서 프로필이 강화됩니다.\",\"hi\":\"Culture tasks complete karke aapka profile K-CUBE mein strong hota hai.\"},{\"en\":\"Verified participation in arts, fashion, and drama can set you apart when administrators select finalists.\",\"ko\":\"예술, 패션, 드라마에서 검증된 참여는 관리자가 최종 후보를 선택할 때 차별화될 수 있습니다.\",\"hi\":\"Verified arts, fashion, drama participation aapko finalists mein alag banata hai.\"}]}]}', '{\"category\":\"activities\",\"slug\":\"k-drama-culture\",\"title\":{\"en\":\"K-Drama & Culture Tasks\",\"ko\":\"K-드라마와 문화 미션\",\"hi\":\"के-ड्रामा और संस्कृति कार्य\"},\"eyebrow\":{\"en\":\"Activities\",\"ko\":\"활동\",\"hi\":\"गतिविधियाँ\"},\"summary\":{\"en\":\"Drama quizzes, beauty, fashion, lifestyle, and Korean culture tasks.\",\"ko\":\"드라마 퀴즈, 뷰티, 패션, 라이프스타일, 한국 문화 미션.\",\"hi\":\"ड्रामा क्विज़, ब्यूटी, फैशन, लाइफस्टाइल और कोरियाई संस्कृति कार्य।\"},\"seo\":\"Korean drama quiz, K-culture activities, K-beauty fashion missions\",\"points\":90,\"protectedAction\":true,\"bullets\":[{\"en\":\"Take quizzes around Korean dramas and culture.\",\"ko\":\"한국 드라마와 문화 퀴즈를 풀어보세요.\",\"hi\":\"कोरियाई ड्रामा और संस्कृति पर क्विज़ लें।\"},{\"en\":\"Join beauty, fashion, and lifestyle campaigns.\",\"ko\":\"뷰티, 패션, 라이프스타일 캠페인에 참여하세요.\",\"hi\":\"ब्यूटी, फैशन और लाइफस्टाइल कैंपेन में शामिल हों।\"},{\"en\":\"Each verified task can add to the Korea trip score.\",\"ko\":\"검증된 미션은 한국 여행 점수에 반영됩니다.\",\"hi\":\"हर सत्यापित कार्य कोरिया यात्रा स्कोर में जुड़ सकता है।\"}],\"sections\":[{\"title\":{\"en\":\"Story-driven culture tasks\",\"ko\":\"스토리 중심 문화 미션\",\"hi\":\"Story-driven culture tasks\"},\"content\":[{\"en\":\"Explore questions, mini-challenges, and creative prompts drawn from K-Dramas, beauty trends, and lifestyle stories.\",\"ko\":\"K-드라마, 뷰티 트렌드, 라이프스타일 스토리에서 영감을 받은 질문, 미니 챌린지, 창의적인 프롬프트를 탐험하세요.\",\"hi\":\"Explore questions, mini-challenges aur creative prompts from K-Dramas, beauty, lifestyle.\"},{\"en\":\"Each task is built to help you learn Korean culture while earning verified engagement points.\",\"ko\":\"각 미션은 검증된 참여 포인트를 얻는 동안 한국 문화를 배우도록 설계되었습니다.\",\"hi\":\"Each task helps you learn Korean culture and earn verified engagement points.\"}]},{\"title\":{\"en\":\"Impact on your Korea trip\",\"ko\":\"한국 여행에 미치는 영향\",\"hi\":\"Impact on your Korea trip\"},\"content\":[{\"en\":\"Completing culture tasks strengthens your profile as a diverse participant in the K-CUBE ecosystem.\",\"ko\":\"문화 미션을 완료하면 K-CUBE 생태계에서 다양한 참여자로서 프로필이 강화됩니다.\",\"hi\":\"Culture tasks complete karke aapka profile K-CUBE mein strong hota hai.\"},{\"en\":\"Verified participation in arts, fashion, and drama can set you apart when administrators select finalists.\",\"ko\":\"예술, 패션, 드라마에서 검증된 참여는 관리자가 최종 후보를 선택할 때 차별화될 수 있습니다.\",\"hi\":\"Verified arts, fashion, drama participation aapko finalists mein alag banata hai.\"}]}]}', '{\"category\":\"activities\",\"slug\":\"k-drama-culture\",\"title\":{\"en\":\"K-Drama & Culture Tasks\",\"ko\":\"K-드라마와 문화 미션\",\"hi\":\"के-ड्रामा और संस्कृति कार्य\"},\"eyebrow\":{\"en\":\"Activities\",\"ko\":\"활동\",\"hi\":\"गतिविधियाँ\"},\"summary\":{\"en\":\"Drama quizzes, beauty, fashion, lifestyle, and Korean culture tasks.\",\"ko\":\"드라마 퀴즈, 뷰티, 패션, 라이프스타일, 한국 문화 미션.\",\"hi\":\"ड्रामा क्विज़, ब्यूटी, फैशन, लाइफस्टाइल और कोरियाई संस्कृति कार्य।\"},\"seo\":\"Korean drama quiz, K-culture activities, K-beauty fashion missions\",\"points\":90,\"protectedAction\":true,\"bullets\":[{\"en\":\"Take quizzes around Korean dramas and culture.\",\"ko\":\"한국 드라마와 문화 퀴즈를 풀어보세요.\",\"hi\":\"कोरियाई ड्रामा और संस्कृति पर क्विज़ लें।\"},{\"en\":\"Join beauty, fashion, and lifestyle campaigns.\",\"ko\":\"뷰티, 패션, 라이프스타일 캠페인에 참여하세요.\",\"hi\":\"ब्यूटी, फैशन और लाइफस्टाइल कैंपेन में शामिल हों।\"},{\"en\":\"Each verified task can add to the Korea trip score.\",\"ko\":\"검증된 미션은 한국 여행 점수에 반영됩니다.\",\"hi\":\"हर सत्यापित कार्य कोरिया यात्रा स्कोर में जुड़ सकता है।\"}],\"sections\":[{\"title\":{\"en\":\"Story-driven culture tasks\",\"ko\":\"스토리 중심 문화 미션\",\"hi\":\"Story-driven culture tasks\"},\"content\":[{\"en\":\"Explore questions, mini-challenges, and creative prompts drawn from K-Dramas, beauty trends, and lifestyle stories.\",\"ko\":\"K-드라마, 뷰티 트렌드, 라이프스타일 스토리에서 영감을 받은 질문, 미니 챌린지, 창의적인 프롬프트를 탐험하세요.\",\"hi\":\"Explore questions, mini-challenges aur creative prompts from K-Dramas, beauty, lifestyle.\"},{\"en\":\"Each task is built to help you learn Korean culture while earning verified engagement points.\",\"ko\":\"각 미션은 검증된 참여 포인트를 얻는 동안 한국 문화를 배우도록 설계되었습니다.\",\"hi\":\"Each task helps you learn Korean culture and earn verified engagement points.\"}]},{\"title\":{\"en\":\"Impact on your Korea trip\",\"ko\":\"한국 여행에 미치는 영향\",\"hi\":\"Impact on your Korea trip\"},\"content\":[{\"en\":\"Completing culture tasks strengthens your profile as a diverse participant in the K-CUBE ecosystem.\",\"ko\":\"문화 미션을 완료하면 K-CUBE 생태계에서 다양한 참여자로서 프로필이 강화됩니다.\",\"hi\":\"Culture tasks complete karke aapka profile K-CUBE mein strong hota hai.\"},{\"en\":\"Verified participation in arts, fashion, and drama can set you apart when administrators select finalists.\",\"ko\":\"예술, 패션, 드라마에서 검증된 참여는 관리자가 최종 후보를 선택할 때 차별화될 수 있습니다.\",\"hi\":\"Verified arts, fashion, drama participation aapko finalists mein alag banata hai.\"}]}]}', 'published', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(4, 4, 'static_detail_content', 'rich_text', 0, '{\"category\":\"learning\",\"slug\":\"beginner-korean\",\"title\":{\"en\":\"Beginner Korean Learning\",\"ko\":\"초급 한국어 학습\",\"hi\":\"शुरुआती कोरियाई भाषा सीखना\"},\"eyebrow\":{\"en\":\"Korean Learning\",\"ko\":\"한국어 학습\",\"hi\":\"कोरियाई भाषा सीखना\"},\"summary\":{\"en\":\"Start with Hangul, greetings, numbers, and survival Korean phrases.\",\"ko\":\"한글, 인사, 숫자, 기초 한국어 표현부터 시작하세요.\",\"hi\":\"हंगुल, अभिवादन, संख्याओं और ज़रूरी कोरियाई वाक्यों से शुरुआत करें।\"},\"seo\":\"Beginner Korean learning, Hangul lessons, Korean language course India\",\"points\":60,\"protectedAction\":true,\"bullets\":[{\"en\":\"Learn Hangul reading and pronunciation basics.\",\"ko\":\"한글 읽기와 발음 기초를 배웁니다.\",\"hi\":\"हंगुल पढ़ना और उच्चारण की मूल बातें सीखें।\"},{\"en\":\"Practice greetings, numbers, and daily phrases.\",\"ko\":\"인사, 숫자, 일상 표현을 연습합니다.\",\"hi\":\"अभिवादन, संख्याएँ और दैनिक वाक्यांशों का अभ्यास करें।\"},{\"en\":\"Finish lessons to earn learning points.\",\"ko\":\"수업을 완료하면 학습 포인트를 받습니다.\",\"hi\":\"लर्निंग पॉइंट्स कमाने के लिए लेसन पूरा करें।\"}],\"sections\":[{\"title\":{\"en\":\"Your first Korean steps\",\"ko\":\"처음 한국어 단계\",\"hi\":\"Your first Korean steps\"},\"content\":[{\"en\":\"Beginner Korean is focused on building confidence with Hangul, simple greetings, and everyday phrases used in Seoul and beyond.\",\"ko\":\"초급 한국어는 한글, 간단한 인사말, 서울과 그 너머에서 사용되는 일상 표현으로 자신감을 높이는 데 중점을 둡니다.\",\"hi\":\"Beginner Korean focuses on Hangul, simple greetings, and daily phrases used in Seoul and beyond.\"},{\"en\":\"The lessons layer vocabulary, pronunciation, and contextual phrases so you can use them in real conversations.\",\"ko\":\"이 수업은 단어, 발음 및 상황별 표현을 구성하여 실제 대화에서 사용할 수 있도록 합니다.\",\"hi\":\"Lessons layer vocabulary, pronunciation, and context so you can use them in real conversations.\"}]},{\"title\":{\"en\":\"Learning with points\",\"ko\":\"포인트와 함께 학습\",\"hi\":\"Learning with points\"},\"content\":[{\"en\":\"Complete the beginner path to earn learning points and show progress in the K-CUBE dashboard.\",\"ko\":\"초급 과정을 완료하면 학습 포인트를 얻고 K-CUBE 대시보드에서 진도를 확인할 수 있습니다.\",\"hi\":\"Complete the beginner path to earn points and show progress in the K-CUBE dashboard.\"},{\"en\":\"As you practice daily phrases, your streaks and rewards become a direct reflection of your study habit.\",\"ko\":\"일상 표현을 연습할수록 연속 학습과 보상이 학습 습관을 직접 반영합니다.\",\"hi\":\"Daily phrase practice makes your streaks and rewards a direct reflection of your habit.\"}]}]}', '{\"category\":\"learning\",\"slug\":\"beginner-korean\",\"title\":{\"en\":\"Beginner Korean Learning\",\"ko\":\"초급 한국어 학습\",\"hi\":\"शुरुआती कोरियाई भाषा सीखना\"},\"eyebrow\":{\"en\":\"Korean Learning\",\"ko\":\"한국어 학습\",\"hi\":\"कोरियाई भाषा सीखना\"},\"summary\":{\"en\":\"Start with Hangul, greetings, numbers, and survival Korean phrases.\",\"ko\":\"한글, 인사, 숫자, 기초 한국어 표현부터 시작하세요.\",\"hi\":\"हंगुल, अभिवादन, संख्याओं और ज़रूरी कोरियाई वाक्यों से शुरुआत करें।\"},\"seo\":\"Beginner Korean learning, Hangul lessons, Korean language course India\",\"points\":60,\"protectedAction\":true,\"bullets\":[{\"en\":\"Learn Hangul reading and pronunciation basics.\",\"ko\":\"한글 읽기와 발음 기초를 배웁니다.\",\"hi\":\"हंगुल पढ़ना और उच्चारण की मूल बातें सीखें।\"},{\"en\":\"Practice greetings, numbers, and daily phrases.\",\"ko\":\"인사, 숫자, 일상 표현을 연습합니다.\",\"hi\":\"अभिवादन, संख्याएँ और दैनिक वाक्यांशों का अभ्यास करें।\"},{\"en\":\"Finish lessons to earn learning points.\",\"ko\":\"수업을 완료하면 학습 포인트를 받습니다.\",\"hi\":\"लर्निंग पॉइंट्स कमाने के लिए लेसन पूरा करें।\"}],\"sections\":[{\"title\":{\"en\":\"Your first Korean steps\",\"ko\":\"처음 한국어 단계\",\"hi\":\"Your first Korean steps\"},\"content\":[{\"en\":\"Beginner Korean is focused on building confidence with Hangul, simple greetings, and everyday phrases used in Seoul and beyond.\",\"ko\":\"초급 한국어는 한글, 간단한 인사말, 서울과 그 너머에서 사용되는 일상 표현으로 자신감을 높이는 데 중점을 둡니다.\",\"hi\":\"Beginner Korean focuses on Hangul, simple greetings, and daily phrases used in Seoul and beyond.\"},{\"en\":\"The lessons layer vocabulary, pronunciation, and contextual phrases so you can use them in real conversations.\",\"ko\":\"이 수업은 단어, 발음 및 상황별 표현을 구성하여 실제 대화에서 사용할 수 있도록 합니다.\",\"hi\":\"Lessons layer vocabulary, pronunciation, and context so you can use them in real conversations.\"}]},{\"title\":{\"en\":\"Learning with points\",\"ko\":\"포인트와 함께 학습\",\"hi\":\"Learning with points\"},\"content\":[{\"en\":\"Complete the beginner path to earn learning points and show progress in the K-CUBE dashboard.\",\"ko\":\"초급 과정을 완료하면 학습 포인트를 얻고 K-CUBE 대시보드에서 진도를 확인할 수 있습니다.\",\"hi\":\"Complete the beginner path to earn points and show progress in the K-CUBE dashboard.\"},{\"en\":\"As you practice daily phrases, your streaks and rewards become a direct reflection of your study habit.\",\"ko\":\"일상 표현을 연습할수록 연속 학습과 보상이 학습 습관을 직접 반영합니다.\",\"hi\":\"Daily phrase practice makes your streaks and rewards a direct reflection of your habit.\"}]}]}', '{\"category\":\"learning\",\"slug\":\"beginner-korean\",\"title\":{\"en\":\"Beginner Korean Learning\",\"ko\":\"초급 한국어 학습\",\"hi\":\"शुरुआती कोरियाई भाषा सीखना\"},\"eyebrow\":{\"en\":\"Korean Learning\",\"ko\":\"한국어 학습\",\"hi\":\"कोरियाई भाषा सीखना\"},\"summary\":{\"en\":\"Start with Hangul, greetings, numbers, and survival Korean phrases.\",\"ko\":\"한글, 인사, 숫자, 기초 한국어 표현부터 시작하세요.\",\"hi\":\"हंगुल, अभिवादन, संख्याओं और ज़रूरी कोरियाई वाक्यों से शुरुआत करें।\"},\"seo\":\"Beginner Korean learning, Hangul lessons, Korean language course India\",\"points\":60,\"protectedAction\":true,\"bullets\":[{\"en\":\"Learn Hangul reading and pronunciation basics.\",\"ko\":\"한글 읽기와 발음 기초를 배웁니다.\",\"hi\":\"हंगुल पढ़ना और उच्चारण की मूल बातें सीखें।\"},{\"en\":\"Practice greetings, numbers, and daily phrases.\",\"ko\":\"인사, 숫자, 일상 표현을 연습합니다.\",\"hi\":\"अभिवादन, संख्याएँ और दैनिक वाक्यांशों का अभ्यास करें।\"},{\"en\":\"Finish lessons to earn learning points.\",\"ko\":\"수업을 완료하면 학습 포인트를 받습니다.\",\"hi\":\"लर्निंग पॉइंट्स कमाने के लिए लेसन पूरा करें।\"}],\"sections\":[{\"title\":{\"en\":\"Your first Korean steps\",\"ko\":\"처음 한국어 단계\",\"hi\":\"Your first Korean steps\"},\"content\":[{\"en\":\"Beginner Korean is focused on building confidence with Hangul, simple greetings, and everyday phrases used in Seoul and beyond.\",\"ko\":\"초급 한국어는 한글, 간단한 인사말, 서울과 그 너머에서 사용되는 일상 표현으로 자신감을 높이는 데 중점을 둡니다.\",\"hi\":\"Beginner Korean focuses on Hangul, simple greetings, and daily phrases used in Seoul and beyond.\"},{\"en\":\"The lessons layer vocabulary, pronunciation, and contextual phrases so you can use them in real conversations.\",\"ko\":\"이 수업은 단어, 발음 및 상황별 표현을 구성하여 실제 대화에서 사용할 수 있도록 합니다.\",\"hi\":\"Lessons layer vocabulary, pronunciation, and context so you can use them in real conversations.\"}]},{\"title\":{\"en\":\"Learning with points\",\"ko\":\"포인트와 함께 학습\",\"hi\":\"Learning with points\"},\"content\":[{\"en\":\"Complete the beginner path to earn learning points and show progress in the K-CUBE dashboard.\",\"ko\":\"초급 과정을 완료하면 학습 포인트를 얻고 K-CUBE 대시보드에서 진도를 확인할 수 있습니다.\",\"hi\":\"Complete the beginner path to earn points and show progress in the K-CUBE dashboard.\"},{\"en\":\"As you practice daily phrases, your streaks and rewards become a direct reflection of your study habit.\",\"ko\":\"일상 표현을 연습할수록 연속 학습과 보상이 학습 습관을 직접 반영합니다.\",\"hi\":\"Daily phrase practice makes your streaks and rewards a direct reflection of your habit.\"}]}]}', 'published', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(5, 5, 'static_detail_content', 'rich_text', 0, '{\"category\":\"learning\",\"slug\":\"vocabulary-streaks\",\"title\":{\"en\":\"Korean Vocabulary Streaks\",\"ko\":\"한국어 단어 연속 학습\",\"hi\":\"कोरियाई शब्दावली स्ट्रीक\"},\"eyebrow\":{\"en\":\"Korean Learning\",\"ko\":\"한국어 학습\",\"hi\":\"कोरियाई भाषा सीखना\"},\"summary\":{\"en\":\"Daily Korean word practice built for retention and rewards.\",\"ko\":\"유지율과 리워드를 위한 매일 한국어 단어 학습.\",\"hi\":\"निरंतरता और पुरस्कारों के लिए बनाया गया दैनिक कोरियाई शब्द अभ्यास।\"},\"seo\":\"Korean vocabulary practice, daily Korean words, language streak rewards\",\"points\":45,\"protectedAction\":true,\"bullets\":[{\"en\":\"Practice themed Korean word lists.\",\"ko\":\"주제별 한국어 단어를 연습합니다.\",\"hi\":\"विषय आधारित कोरियाई शब्द सूचियों का अभ्यास करें।\"},{\"en\":\"Build daily streaks for bonus points.\",\"ko\":\"매일 연속 학습으로 보너스 포인트를 받습니다.\",\"hi\":\"बोनस पॉइंट्स के लिए दैनिक स्ट्रीक बनाएँ।\"},{\"en\":\"Useful for Korean food, travel, and culture vocabulary.\",\"ko\":\"음식, 여행, 문화 단어 학습에 유용합니다.\",\"hi\":\"कोरियाई भोजन, यात्रा और संस्कृति शब्दावली के लिए उपयोगी।\"}],\"sections\":[{\"title\":{\"en\":\"Strengthen your vocabulary\",\"ko\":\"어휘력을 강화하세요\",\"hi\":\"Strengthen your vocabulary\"},\"content\":[{\"en\":\"Use daily word lists aimed at food, travel, culture, and common Korean expressions to build practical retention.\",\"ko\":\"음식, 여행, 문화 및 일반 한국어 표현을 대상으로 한 일일 단어 목록을 사용하여 실용적인 기억력을 높이세요.\",\"hi\":\"Use daily word lists for food, travel, culture, and common Korean expressions.\"},{\"en\":\"The streak system rewards consistency and makes small, frequent practice feel motivating every day.\",\"ko\":\"연속 학습 시스템은 일관성을 보상하여 작고 자주 하는 연습이 매일 동기를 부여하도록 합니다.\",\"hi\":\"The streak system rewards consistency and makes daily practice motivating.\"}]},{\"title\":{\"en\":\"From words to fluency\",\"ko\":\"단어에서 유창성으로\",\"hi\":\"From words to fluency\"},\"content\":[{\"en\":\"Each list is designed to help you recognize words in real Korean media, food menus, and travel conversations.\",\"ko\":\"각 목록은 실제 한국 미디어, 음식 메뉴 및 여행 대화에서 단어를 인식하는 데 도움이 되도록 설계되었습니다.\",\"hi\":\"Each list helps you recognize words in Korean media, menus, and travel conversations.\"},{\"en\":\"Earn points with every completed streak, then use them to unlock deeper learning challenges and rewards.\",\"ko\":\"완료된 연속 학습마다 포인트를 얻고, 이를 사용하여 더 깊은 학습 챌린지와 보상을 잠금 해제하세요.\",\"hi\":\"Earn points with each streak and unlock deeper learning challenges.\"}]}]}', '{\"category\":\"learning\",\"slug\":\"vocabulary-streaks\",\"title\":{\"en\":\"Korean Vocabulary Streaks\",\"ko\":\"한국어 단어 연속 학습\",\"hi\":\"कोरियाई शब्दावली स्ट्रीक\"},\"eyebrow\":{\"en\":\"Korean Learning\",\"ko\":\"한국어 학습\",\"hi\":\"कोरियाई भाषा सीखना\"},\"summary\":{\"en\":\"Daily Korean word practice built for retention and rewards.\",\"ko\":\"유지율과 리워드를 위한 매일 한국어 단어 학습.\",\"hi\":\"निरंतरता और पुरस्कारों के लिए बनाया गया दैनिक कोरियाई शब्द अभ्यास।\"},\"seo\":\"Korean vocabulary practice, daily Korean words, language streak rewards\",\"points\":45,\"protectedAction\":true,\"bullets\":[{\"en\":\"Practice themed Korean word lists.\",\"ko\":\"주제별 한국어 단어를 연습합니다.\",\"hi\":\"विषय आधारित कोरियाई शब्द सूचियों का अभ्यास करें।\"},{\"en\":\"Build daily streaks for bonus points.\",\"ko\":\"매일 연속 학습으로 보너스 포인트를 받습니다.\",\"hi\":\"बोनस पॉइंट्स के लिए दैनिक स्ट्रीक बनाएँ।\"},{\"en\":\"Useful for Korean food, travel, and culture vocabulary.\",\"ko\":\"음식, 여행, 문화 단어 학습에 유용합니다.\",\"hi\":\"कोरियाई भोजन, यात्रा और संस्कृति शब्दावली के लिए उपयोगी।\"}],\"sections\":[{\"title\":{\"en\":\"Strengthen your vocabulary\",\"ko\":\"어휘력을 강화하세요\",\"hi\":\"Strengthen your vocabulary\"},\"content\":[{\"en\":\"Use daily word lists aimed at food, travel, culture, and common Korean expressions to build practical retention.\",\"ko\":\"음식, 여행, 문화 및 일반 한국어 표현을 대상으로 한 일일 단어 목록을 사용하여 실용적인 기억력을 높이세요.\",\"hi\":\"Use daily word lists for food, travel, culture, and common Korean expressions.\"},{\"en\":\"The streak system rewards consistency and makes small, frequent practice feel motivating every day.\",\"ko\":\"연속 학습 시스템은 일관성을 보상하여 작고 자주 하는 연습이 매일 동기를 부여하도록 합니다.\",\"hi\":\"The streak system rewards consistency and makes daily practice motivating.\"}]},{\"title\":{\"en\":\"From words to fluency\",\"ko\":\"단어에서 유창성으로\",\"hi\":\"From words to fluency\"},\"content\":[{\"en\":\"Each list is designed to help you recognize words in real Korean media, food menus, and travel conversations.\",\"ko\":\"각 목록은 실제 한국 미디어, 음식 메뉴 및 여행 대화에서 단어를 인식하는 데 도움이 되도록 설계되었습니다.\",\"hi\":\"Each list helps you recognize words in Korean media, menus, and travel conversations.\"},{\"en\":\"Earn points with every completed streak, then use them to unlock deeper learning challenges and rewards.\",\"ko\":\"완료된 연속 학습마다 포인트를 얻고, 이를 사용하여 더 깊은 학습 챌린지와 보상을 잠금 해제하세요.\",\"hi\":\"Earn points with each streak and unlock deeper learning challenges.\"}]}]}', '{\"category\":\"learning\",\"slug\":\"vocabulary-streaks\",\"title\":{\"en\":\"Korean Vocabulary Streaks\",\"ko\":\"한국어 단어 연속 학습\",\"hi\":\"कोरियाई शब्दावली स्ट्रीक\"},\"eyebrow\":{\"en\":\"Korean Learning\",\"ko\":\"한국어 학습\",\"hi\":\"कोरियाई भाषा सीखना\"},\"summary\":{\"en\":\"Daily Korean word practice built for retention and rewards.\",\"ko\":\"유지율과 리워드를 위한 매일 한국어 단어 학습.\",\"hi\":\"निरंतरता और पुरस्कारों के लिए बनाया गया दैनिक कोरियाई शब्द अभ्यास।\"},\"seo\":\"Korean vocabulary practice, daily Korean words, language streak rewards\",\"points\":45,\"protectedAction\":true,\"bullets\":[{\"en\":\"Practice themed Korean word lists.\",\"ko\":\"주제별 한국어 단어를 연습합니다.\",\"hi\":\"विषय आधारित कोरियाई शब्द सूचियों का अभ्यास करें।\"},{\"en\":\"Build daily streaks for bonus points.\",\"ko\":\"매일 연속 학습으로 보너스 포인트를 받습니다.\",\"hi\":\"बोनस पॉइंट्स के लिए दैनिक स्ट्रीक बनाएँ।\"},{\"en\":\"Useful for Korean food, travel, and culture vocabulary.\",\"ko\":\"음식, 여행, 문화 단어 학습에 유용합니다.\",\"hi\":\"कोरियाई भोजन, यात्रा और संस्कृति शब्दावली के लिए उपयोगी।\"}],\"sections\":[{\"title\":{\"en\":\"Strengthen your vocabulary\",\"ko\":\"어휘력을 강화하세요\",\"hi\":\"Strengthen your vocabulary\"},\"content\":[{\"en\":\"Use daily word lists aimed at food, travel, culture, and common Korean expressions to build practical retention.\",\"ko\":\"음식, 여행, 문화 및 일반 한국어 표현을 대상으로 한 일일 단어 목록을 사용하여 실용적인 기억력을 높이세요.\",\"hi\":\"Use daily word lists for food, travel, culture, and common Korean expressions.\"},{\"en\":\"The streak system rewards consistency and makes small, frequent practice feel motivating every day.\",\"ko\":\"연속 학습 시스템은 일관성을 보상하여 작고 자주 하는 연습이 매일 동기를 부여하도록 합니다.\",\"hi\":\"The streak system rewards consistency and makes daily practice motivating.\"}]},{\"title\":{\"en\":\"From words to fluency\",\"ko\":\"단어에서 유창성으로\",\"hi\":\"From words to fluency\"},\"content\":[{\"en\":\"Each list is designed to help you recognize words in real Korean media, food menus, and travel conversations.\",\"ko\":\"각 목록은 실제 한국 미디어, 음식 메뉴 및 여행 대화에서 단어를 인식하는 데 도움이 되도록 설계되었습니다.\",\"hi\":\"Each list helps you recognize words in Korean media, menus, and travel conversations.\"},{\"en\":\"Earn points with every completed streak, then use them to unlock deeper learning challenges and rewards.\",\"ko\":\"완료된 연속 학습마다 포인트를 얻고, 이를 사용하여 더 깊은 학습 챌린지와 보상을 잠금 해제하세요.\",\"hi\":\"Earn points with each streak and unlock deeper learning challenges.\"}]}]}', 'published', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(6, 6, 'static_detail_content', 'rich_text', 0, '{\"category\":\"learning\",\"slug\":\"speaking-practice\",\"title\":{\"en\":\"Korean Speaking Practice\",\"ko\":\"한국어 말하기 연습\",\"hi\":\"कोरियाई बोलने का अभ्यास\"},\"eyebrow\":{\"en\":\"Korean Learning\",\"ko\":\"한국어 학습\",\"hi\":\"कोरियाई भाषा सीखना\"},\"summary\":{\"en\":\"Pronunciation, conversation prompts, and speaking challenges.\",\"ko\":\"발음, 회화 프롬프트, 말하기 챌린지.\",\"hi\":\"उच्चारण, बातचीत संकेत और बोलने की चुनौतियाँ।\"},\"seo\":\"Korean speaking practice, Korean pronunciation, conversation lessons\",\"points\":70,\"protectedAction\":true,\"bullets\":[{\"en\":\"Practice short Korean conversation scripts.\",\"ko\":\"짧은 한국어 회화 스크립트를 연습합니다.\",\"hi\":\"छोटे कोरियाई बातचीत स्क्रिप्ट का अभ्यास करें।\"},{\"en\":\"Submit speaking attempts for review workflows.\",\"ko\":\"말하기 시도를 제출하여 리뷰를 받을 수 있습니다.\",\"hi\":\"समीक्षा वर्कफ़्लो के लिए बोलने के प्रयास जमा करें।\"},{\"en\":\"Speaking progress can unlock premium rewards.\",\"ko\":\"말하기 진도는 프리미엄 리워드를 열 수 있습니다.\",\"hi\":\"बोलने की प्रगति प्रीमियम पुरस्कार खोल सकती है।\"}],\"sections\":[{\"title\":{\"en\":\"Speak Korean with confidence\",\"ko\":\"자신감을 가지고 한국어 말하기\",\"hi\":\"Speak Korean with confidence\"},\"content\":[{\"en\":\"Practice sample dialogues, pronunciation drills, and scenario prompts tailored to everyday conversations.\",\"ko\":\"일상 대화에 맞춘 샘플 대화, 발음 연습, 상황별 프롬프트를 연습하세요.\",\"hi\":\"Practice sample dialogues, pronunciation drills, and scenario prompts.\"},{\"en\":\"This module helps you move from memorized phrases to natural, confident speaking in short exchanges.\",\"ko\":\"이 모듈은 암기된 문구에서 짧은 대화에서 자연스럽고 자신있는 말하기로 이동하도록 도와줍니다.\",\"hi\":\"Move from memorized phrases to natural, confident speaking in short exchanges.\"}]},{\"title\":{\"en\":\"Review and reward\",\"ko\":\"리뷰와 보상\",\"hi\":\"Review and reward\"},\"content\":[{\"en\":\"Submit your speaking attempts for review, earn points for verified practice, and track progress in a growth-focused learning loop.\",\"ko\":\"말하기 시도를 리뷰에 제출하고 검증된 연습에 대해 포인트를 얻으며 성장 중심 학습 루프에서 진행 상황을 추적하세요.\",\"hi\":\"Submit speaking attempts for review, earn points, and track progress.\"},{\"en\":\"Speaking practice is a high-value activity in K-CUBE, designed to build useful Korean confidence fast.\",\"ko\":\"말하기 연습은 K-CUBE에서 높은 가치 활동으로, 빠르게 유용한 한국어 자신감을 쌓도록 설계되었습니다.\",\"hi\":\"Speaking practice is a high-value K-CUBE activity for fast confidence building.\"}]}]}', '{\"category\":\"learning\",\"slug\":\"speaking-practice\",\"title\":{\"en\":\"Korean Speaking Practice\",\"ko\":\"한국어 말하기 연습\",\"hi\":\"कोरियाई बोलने का अभ्यास\"},\"eyebrow\":{\"en\":\"Korean Learning\",\"ko\":\"한국어 학습\",\"hi\":\"कोरियाई भाषा सीखना\"},\"summary\":{\"en\":\"Pronunciation, conversation prompts, and speaking challenges.\",\"ko\":\"발음, 회화 프롬프트, 말하기 챌린지.\",\"hi\":\"उच्चारण, बातचीत संकेत और बोलने की चुनौतियाँ।\"},\"seo\":\"Korean speaking practice, Korean pronunciation, conversation lessons\",\"points\":70,\"protectedAction\":true,\"bullets\":[{\"en\":\"Practice short Korean conversation scripts.\",\"ko\":\"짧은 한국어 회화 스크립트를 연습합니다.\",\"hi\":\"छोटे कोरियाई बातचीत स्क्रिप्ट का अभ्यास करें।\"},{\"en\":\"Submit speaking attempts for review workflows.\",\"ko\":\"말하기 시도를 제출하여 리뷰를 받을 수 있습니다.\",\"hi\":\"समीक्षा वर्कफ़्लो के लिए बोलने के प्रयास जमा करें।\"},{\"en\":\"Speaking progress can unlock premium rewards.\",\"ko\":\"말하기 진도는 프리미엄 리워드를 열 수 있습니다.\",\"hi\":\"बोलने की प्रगति प्रीमियम पुरस्कार खोल सकती है।\"}],\"sections\":[{\"title\":{\"en\":\"Speak Korean with confidence\",\"ko\":\"자신감을 가지고 한국어 말하기\",\"hi\":\"Speak Korean with confidence\"},\"content\":[{\"en\":\"Practice sample dialogues, pronunciation drills, and scenario prompts tailored to everyday conversations.\",\"ko\":\"일상 대화에 맞춘 샘플 대화, 발음 연습, 상황별 프롬프트를 연습하세요.\",\"hi\":\"Practice sample dialogues, pronunciation drills, and scenario prompts.\"},{\"en\":\"This module helps you move from memorized phrases to natural, confident speaking in short exchanges.\",\"ko\":\"이 모듈은 암기된 문구에서 짧은 대화에서 자연스럽고 자신있는 말하기로 이동하도록 도와줍니다.\",\"hi\":\"Move from memorized phrases to natural, confident speaking in short exchanges.\"}]},{\"title\":{\"en\":\"Review and reward\",\"ko\":\"리뷰와 보상\",\"hi\":\"Review and reward\"},\"content\":[{\"en\":\"Submit your speaking attempts for review, earn points for verified practice, and track progress in a growth-focused learning loop.\",\"ko\":\"말하기 시도를 리뷰에 제출하고 검증된 연습에 대해 포인트를 얻으며 성장 중심 학습 루프에서 진행 상황을 추적하세요.\",\"hi\":\"Submit speaking attempts for review, earn points, and track progress.\"},{\"en\":\"Speaking practice is a high-value activity in K-CUBE, designed to build useful Korean confidence fast.\",\"ko\":\"말하기 연습은 K-CUBE에서 높은 가치 활동으로, 빠르게 유용한 한국어 자신감을 쌓도록 설계되었습니다.\",\"hi\":\"Speaking practice is a high-value K-CUBE activity for fast confidence building.\"}]}]}', '{\"category\":\"learning\",\"slug\":\"speaking-practice\",\"title\":{\"en\":\"Korean Speaking Practice\",\"ko\":\"한국어 말하기 연습\",\"hi\":\"कोरियाई बोलने का अभ्यास\"},\"eyebrow\":{\"en\":\"Korean Learning\",\"ko\":\"한국어 학습\",\"hi\":\"कोरियाई भाषा सीखना\"},\"summary\":{\"en\":\"Pronunciation, conversation prompts, and speaking challenges.\",\"ko\":\"발음, 회화 프롬프트, 말하기 챌린지.\",\"hi\":\"उच्चारण, बातचीत संकेत और बोलने की चुनौतियाँ।\"},\"seo\":\"Korean speaking practice, Korean pronunciation, conversation lessons\",\"points\":70,\"protectedAction\":true,\"bullets\":[{\"en\":\"Practice short Korean conversation scripts.\",\"ko\":\"짧은 한국어 회화 스크립트를 연습합니다.\",\"hi\":\"छोटे कोरियाई बातचीत स्क्रिप्ट का अभ्यास करें।\"},{\"en\":\"Submit speaking attempts for review workflows.\",\"ko\":\"말하기 시도를 제출하여 리뷰를 받을 수 있습니다.\",\"hi\":\"समीक्षा वर्कफ़्लो के लिए बोलने के प्रयास जमा करें।\"},{\"en\":\"Speaking progress can unlock premium rewards.\",\"ko\":\"말하기 진도는 프리미엄 리워드를 열 수 있습니다.\",\"hi\":\"बोलने की प्रगति प्रीमियम पुरस्कार खोल सकती है।\"}],\"sections\":[{\"title\":{\"en\":\"Speak Korean with confidence\",\"ko\":\"자신감을 가지고 한국어 말하기\",\"hi\":\"Speak Korean with confidence\"},\"content\":[{\"en\":\"Practice sample dialogues, pronunciation drills, and scenario prompts tailored to everyday conversations.\",\"ko\":\"일상 대화에 맞춘 샘플 대화, 발음 연습, 상황별 프롬프트를 연습하세요.\",\"hi\":\"Practice sample dialogues, pronunciation drills, and scenario prompts.\"},{\"en\":\"This module helps you move from memorized phrases to natural, confident speaking in short exchanges.\",\"ko\":\"이 모듈은 암기된 문구에서 짧은 대화에서 자연스럽고 자신있는 말하기로 이동하도록 도와줍니다.\",\"hi\":\"Move from memorized phrases to natural, confident speaking in short exchanges.\"}]},{\"title\":{\"en\":\"Review and reward\",\"ko\":\"리뷰와 보상\",\"hi\":\"Review and reward\"},\"content\":[{\"en\":\"Submit your speaking attempts for review, earn points for verified practice, and track progress in a growth-focused learning loop.\",\"ko\":\"말하기 시도를 리뷰에 제출하고 검증된 연습에 대해 포인트를 얻으며 성장 중심 학습 루프에서 진행 상황을 추적하세요.\",\"hi\":\"Submit speaking attempts for review, earn points, and track progress.\"},{\"en\":\"Speaking practice is a high-value activity in K-CUBE, designed to build useful Korean confidence fast.\",\"ko\":\"말하기 연습은 K-CUBE에서 높은 가치 활동으로, 빠르게 유용한 한국어 자신감을 쌓도록 설계되었습니다.\",\"hi\":\"Speaking practice is a high-value K-CUBE activity for fast confidence building.\"}]}]}', 'published', '2026-08-26 07:49:46', '2026-08-26 07:49:46');
INSERT INTO `cms_blocks` (`id`, `page_id`, `block_key`, `block_type`, `sort_order`, `content_en`, `content_ko`, `content_hi`, `status`, `created_at`, `updated_at`) VALUES
(7, 7, 'static_detail_content', 'rich_text', 0, '{\"category\":\"learning\",\"slug\":\"class-content\",\"title\":{\"en\":\"Korean Class Content\",\"ko\":\"한국 수업 콘텐츠\",\"hi\":\"Korean Class Content\"},\"eyebrow\":{\"en\":\"Korean Learning\",\"ko\":\"한국어 학습\",\"hi\":\"कोरियाई भाषा सीखना\"},\"summary\":{\"en\":\"Structured Korean class content for learners and point rewards.\",\"ko\":\"학습자와 포인트 보상을 위한 구조화된 한국어 수업 콘텐츠입니다.\",\"hi\":\"Structured Korean class content with lesson rewards.\"},\"seo\":\"Korean class content, Korean lessons, language class page\",\"points\":65,\"protectedAction\":true,\"bullets\":[{\"en\":\"Access structured class content and lesson modules.\",\"ko\":\"구조화된 수업 콘텐츠와 레슨 모듈에 액세스하세요.\",\"hi\":\"Access structured class content and lesson modules.\"},{\"en\":\"Practice curated vocabulary, grammar, and culture sections.\",\"ko\":\"선별된 어휘, 문법, 문화 섹션을 연습하세요.\",\"hi\":\"Practice curated vocabulary, grammar, and culture sections.\"},{\"en\":\"Earn points for lesson completion and review sessions.\",\"ko\":\"수업 완료 및 리뷰 세션에 대해 포인트를 얻으세요.\",\"hi\":\"Earn points for lesson completion and review sessions.\"}],\"sections\":[{\"title\":{\"en\":\"Classroom learning experience\",\"ko\":\"클래스 학습 경험\",\"hi\":\"Classroom learning experience\"},\"content\":[{\"en\":\"Explore curated class content with lesson units, examples, and cultural notes.\",\"ko\":\"수업 단원, 예제 및 문화 노트를 포함한 선별된 수업 콘텐츠를 탐색하세요.\",\"hi\":\"Explore curated class content with lesson units, examples, and cultural notes.\"},{\"en\":\"Each class is built to help learners improve Korean reading, listening, and speaking skills.\",\"ko\":\"각 수업은 학습자가 한국어 읽기, 듣기, 말하기 능력을 향상하도록 설계되었습니다.\",\"hi\":\"Each class is built to help learners improve Korean reading, listening, and speaking skills.\"}]},{\"title\":{\"en\":\"Class content with points\",\"ko\":\"포인트가 있는 수업 콘텐츠\",\"hi\":\"Class content with points\"},\"content\":[{\"en\":\"Complete lessons and quizzes to earn verified learning points and track progress.\",\"ko\":\"수업과 퀴즈를 완료하여 검증된 학습 포인트를 획득하고 진도를 추적하세요.\",\"hi\":\"Complete lessons and quizzes to earn verified learning points and track progress.\"},{\"en\":\"This page helps learners turn structured content into real progress and rewards.\",\"ko\":\"이 페이지는 학습자가 구조화된 콘텐츠를 실제 진전과 보상으로 전환하도록 돕습니다.\",\"hi\":\"This page helps learners turn structured content into real progress and rewards.\"}]}]}', '{\"category\":\"learning\",\"slug\":\"class-content\",\"title\":{\"en\":\"Korean Class Content\",\"ko\":\"한국 수업 콘텐츠\",\"hi\":\"Korean Class Content\"},\"eyebrow\":{\"en\":\"Korean Learning\",\"ko\":\"한국어 학습\",\"hi\":\"कोरियाई भाषा सीखना\"},\"summary\":{\"en\":\"Structured Korean class content for learners and point rewards.\",\"ko\":\"학습자와 포인트 보상을 위한 구조화된 한국어 수업 콘텐츠입니다.\",\"hi\":\"Structured Korean class content with lesson rewards.\"},\"seo\":\"Korean class content, Korean lessons, language class page\",\"points\":65,\"protectedAction\":true,\"bullets\":[{\"en\":\"Access structured class content and lesson modules.\",\"ko\":\"구조화된 수업 콘텐츠와 레슨 모듈에 액세스하세요.\",\"hi\":\"Access structured class content and lesson modules.\"},{\"en\":\"Practice curated vocabulary, grammar, and culture sections.\",\"ko\":\"선별된 어휘, 문법, 문화 섹션을 연습하세요.\",\"hi\":\"Practice curated vocabulary, grammar, and culture sections.\"},{\"en\":\"Earn points for lesson completion and review sessions.\",\"ko\":\"수업 완료 및 리뷰 세션에 대해 포인트를 얻으세요.\",\"hi\":\"Earn points for lesson completion and review sessions.\"}],\"sections\":[{\"title\":{\"en\":\"Classroom learning experience\",\"ko\":\"클래스 학습 경험\",\"hi\":\"Classroom learning experience\"},\"content\":[{\"en\":\"Explore curated class content with lesson units, examples, and cultural notes.\",\"ko\":\"수업 단원, 예제 및 문화 노트를 포함한 선별된 수업 콘텐츠를 탐색하세요.\",\"hi\":\"Explore curated class content with lesson units, examples, and cultural notes.\"},{\"en\":\"Each class is built to help learners improve Korean reading, listening, and speaking skills.\",\"ko\":\"각 수업은 학습자가 한국어 읽기, 듣기, 말하기 능력을 향상하도록 설계되었습니다.\",\"hi\":\"Each class is built to help learners improve Korean reading, listening, and speaking skills.\"}]},{\"title\":{\"en\":\"Class content with points\",\"ko\":\"포인트가 있는 수업 콘텐츠\",\"hi\":\"Class content with points\"},\"content\":[{\"en\":\"Complete lessons and quizzes to earn verified learning points and track progress.\",\"ko\":\"수업과 퀴즈를 완료하여 검증된 학습 포인트를 획득하고 진도를 추적하세요.\",\"hi\":\"Complete lessons and quizzes to earn verified learning points and track progress.\"},{\"en\":\"This page helps learners turn structured content into real progress and rewards.\",\"ko\":\"이 페이지는 학습자가 구조화된 콘텐츠를 실제 진전과 보상으로 전환하도록 돕습니다.\",\"hi\":\"This page helps learners turn structured content into real progress and rewards.\"}]}]}', '{\"category\":\"learning\",\"slug\":\"class-content\",\"title\":{\"en\":\"Korean Class Content\",\"ko\":\"한국 수업 콘텐츠\",\"hi\":\"Korean Class Content\"},\"eyebrow\":{\"en\":\"Korean Learning\",\"ko\":\"한국어 학습\",\"hi\":\"कोरियाई भाषा सीखना\"},\"summary\":{\"en\":\"Structured Korean class content for learners and point rewards.\",\"ko\":\"학습자와 포인트 보상을 위한 구조화된 한국어 수업 콘텐츠입니다.\",\"hi\":\"Structured Korean class content with lesson rewards.\"},\"seo\":\"Korean class content, Korean lessons, language class page\",\"points\":65,\"protectedAction\":true,\"bullets\":[{\"en\":\"Access structured class content and lesson modules.\",\"ko\":\"구조화된 수업 콘텐츠와 레슨 모듈에 액세스하세요.\",\"hi\":\"Access structured class content and lesson modules.\"},{\"en\":\"Practice curated vocabulary, grammar, and culture sections.\",\"ko\":\"선별된 어휘, 문법, 문화 섹션을 연습하세요.\",\"hi\":\"Practice curated vocabulary, grammar, and culture sections.\"},{\"en\":\"Earn points for lesson completion and review sessions.\",\"ko\":\"수업 완료 및 리뷰 세션에 대해 포인트를 얻으세요.\",\"hi\":\"Earn points for lesson completion and review sessions.\"}],\"sections\":[{\"title\":{\"en\":\"Classroom learning experience\",\"ko\":\"클래스 학습 경험\",\"hi\":\"Classroom learning experience\"},\"content\":[{\"en\":\"Explore curated class content with lesson units, examples, and cultural notes.\",\"ko\":\"수업 단원, 예제 및 문화 노트를 포함한 선별된 수업 콘텐츠를 탐색하세요.\",\"hi\":\"Explore curated class content with lesson units, examples, and cultural notes.\"},{\"en\":\"Each class is built to help learners improve Korean reading, listening, and speaking skills.\",\"ko\":\"각 수업은 학습자가 한국어 읽기, 듣기, 말하기 능력을 향상하도록 설계되었습니다.\",\"hi\":\"Each class is built to help learners improve Korean reading, listening, and speaking skills.\"}]},{\"title\":{\"en\":\"Class content with points\",\"ko\":\"포인트가 있는 수업 콘텐츠\",\"hi\":\"Class content with points\"},\"content\":[{\"en\":\"Complete lessons and quizzes to earn verified learning points and track progress.\",\"ko\":\"수업과 퀴즈를 완료하여 검증된 학습 포인트를 획득하고 진도를 추적하세요.\",\"hi\":\"Complete lessons and quizzes to earn verified learning points and track progress.\"},{\"en\":\"This page helps learners turn structured content into real progress and rewards.\",\"ko\":\"이 페이지는 학습자가 구조화된 콘텐츠를 실제 진전과 보상으로 전환하도록 돕습니다.\",\"hi\":\"This page helps learners turn structured content into real progress and rewards.\"}]}]}', 'published', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(8, 8, 'static_detail_content', 'rich_text', 0, '{\"category\":\"kfood\",\"slug\":\"korean-recipes\",\"title\":{\"en\":\"Korean Recipes\",\"ko\":\"한국 음식 레시피\",\"hi\":\"कोरियाई रेसिपी\"},\"eyebrow\":{\"en\":\"K-Food\",\"ko\":\"K-푸드\",\"hi\":\"के-फूड\"},\"summary\":{\"en\":\"Recipe stories for bibimbap, tteokbokki, ramyeon, kimchi, sauces, and snacks.\",\"ko\":\"비빔밥, 떡볶이, 라면, 김치, 소스, 스낵 레시피 이야기.\",\"hi\":\"बिबिम्बाप, ट्टेओकबोक्की, राम्योन, किमची, सॉस और स्नैक्स की रेसिपी कहानियाँ।\"},\"seo\":\"Korean recipes India, K-Food recipes, buy Korean ingredients online\",\"points\":40,\"protectedAction\":true,\"bullets\":[{\"en\":\"Save recipes and discover ingredients.\",\"ko\":\"레시피를 저장하고 재료를 발견하세요.\",\"hi\":\"रेसिपी सेव करें और सामग्री खोजें।\"},{\"en\":\"Connect recipe intent to K-CUBE shop purchases.\",\"ko\":\"레시피 관심을 K-CUBE shop 구매로 연결합니다.\",\"hi\":\"रेसिपी रुचि को K-CUBE शॉप खरीदारी से जोड़ें।\"},{\"en\":\"Food content can rank for Korean recipe search.\",\"ko\":\"음식 콘텐츠는 한국 레시피 검색에 적합합니다.\",\"hi\":\"फूड कंटेंट कोरियाई रेसिपी खोज में रैंक कर सकता है।\"}],\"sections\":[{\"title\":{\"en\":\"Cook Korean classics\",\"ko\":\"한국 클래식 요리하기\",\"hi\":\"Cook Korean classics\"},\"content\":[{\"en\":\"Follow step-by-step recipe stories for bibimbap, tteokbokki, ramyeon, kimchi, and more to bring Korean flavor into your kitchen.\",\"ko\":\"비빔밥, 떡볶이, 라면, 김치 등 한국의 맛을 주방으로 가져오는 단계별 레시피 이야기를 따라 하세요.\",\"hi\":\"Follow recipe stories for bibimbap, tteokbokki, ramyeon, kimchi, and more.\"},{\"en\":\"Each recipe includes cultural background, ingredient notes, and easy adaptation tips for Indian kitchens.\",\"ko\":\"각 레시피에는 문화적 배경, 재료 노트 및 인도 주방에 맞춘 쉬운 적응 팁이 포함되어 있습니다.\",\"hi\":\"Each recipe includes cultural background, ingredient notes, and adaptation tips for Indian kitchens.\"}]},{\"title\":{\"en\":\"From taste to purchase\",\"ko\":\"맛에서 구매까지\",\"hi\":\"From taste to purchase\"},\"content\":[{\"en\":\"Discover how recipe interest can connect to K-CUBE shop product journeys, making it easier to source ingredients and shop Korean food items.\",\"ko\":\"레시피 관심이 K-CUBE shop 제품 여정과 어떻게 연결되어 한국 식재료를 쉽게 구매할 수 있는지 알아보세요.\",\"hi\":\"Discover how recipe interest connects to K-CUBE shop and shopping for Korean ingredients.\"},{\"en\":\"This page is designed to turn culinary curiosity into action, with food stories that support discovery and commerce.\",\"ko\":\"이 페이지는 발견과 상거래를 지원하는 음식 이야기를 통해 요리적 호기심을 행동으로 전환하도록 설계되었습니다.\",\"hi\":\"This page turns culinary curiosity into action with food stories that support discovery and commerce.\"}]}]}', '{\"category\":\"kfood\",\"slug\":\"korean-recipes\",\"title\":{\"en\":\"Korean Recipes\",\"ko\":\"한국 음식 레시피\",\"hi\":\"कोरियाई रेसिपी\"},\"eyebrow\":{\"en\":\"K-Food\",\"ko\":\"K-푸드\",\"hi\":\"के-फूड\"},\"summary\":{\"en\":\"Recipe stories for bibimbap, tteokbokki, ramyeon, kimchi, sauces, and snacks.\",\"ko\":\"비빔밥, 떡볶이, 라면, 김치, 소스, 스낵 레시피 이야기.\",\"hi\":\"बिबिम्बाप, ट्टेओकबोक्की, राम्योन, किमची, सॉस और स्नैक्स की रेसिपी कहानियाँ।\"},\"seo\":\"Korean recipes India, K-Food recipes, buy Korean ingredients online\",\"points\":40,\"protectedAction\":true,\"bullets\":[{\"en\":\"Save recipes and discover ingredients.\",\"ko\":\"레시피를 저장하고 재료를 발견하세요.\",\"hi\":\"रेसिपी सेव करें और सामग्री खोजें।\"},{\"en\":\"Connect recipe intent to K-CUBE shop purchases.\",\"ko\":\"레시피 관심을 K-CUBE shop 구매로 연결합니다.\",\"hi\":\"रेसिपी रुचि को K-CUBE शॉप खरीदारी से जोड़ें।\"},{\"en\":\"Food content can rank for Korean recipe search.\",\"ko\":\"음식 콘텐츠는 한국 레시피 검색에 적합합니다.\",\"hi\":\"फूड कंटेंट कोरियाई रेसिपी खोज में रैंक कर सकता है।\"}],\"sections\":[{\"title\":{\"en\":\"Cook Korean classics\",\"ko\":\"한국 클래식 요리하기\",\"hi\":\"Cook Korean classics\"},\"content\":[{\"en\":\"Follow step-by-step recipe stories for bibimbap, tteokbokki, ramyeon, kimchi, and more to bring Korean flavor into your kitchen.\",\"ko\":\"비빔밥, 떡볶이, 라면, 김치 등 한국의 맛을 주방으로 가져오는 단계별 레시피 이야기를 따라 하세요.\",\"hi\":\"Follow recipe stories for bibimbap, tteokbokki, ramyeon, kimchi, and more.\"},{\"en\":\"Each recipe includes cultural background, ingredient notes, and easy adaptation tips for Indian kitchens.\",\"ko\":\"각 레시피에는 문화적 배경, 재료 노트 및 인도 주방에 맞춘 쉬운 적응 팁이 포함되어 있습니다.\",\"hi\":\"Each recipe includes cultural background, ingredient notes, and adaptation tips for Indian kitchens.\"}]},{\"title\":{\"en\":\"From taste to purchase\",\"ko\":\"맛에서 구매까지\",\"hi\":\"From taste to purchase\"},\"content\":[{\"en\":\"Discover how recipe interest can connect to K-CUBE shop product journeys, making it easier to source ingredients and shop Korean food items.\",\"ko\":\"레시피 관심이 K-CUBE shop 제품 여정과 어떻게 연결되어 한국 식재료를 쉽게 구매할 수 있는지 알아보세요.\",\"hi\":\"Discover how recipe interest connects to K-CUBE shop and shopping for Korean ingredients.\"},{\"en\":\"This page is designed to turn culinary curiosity into action, with food stories that support discovery and commerce.\",\"ko\":\"이 페이지는 발견과 상거래를 지원하는 음식 이야기를 통해 요리적 호기심을 행동으로 전환하도록 설계되었습니다.\",\"hi\":\"This page turns culinary curiosity into action with food stories that support discovery and commerce.\"}]}]}', '{\"category\":\"kfood\",\"slug\":\"korean-recipes\",\"title\":{\"en\":\"Korean Recipes\",\"ko\":\"한국 음식 레시피\",\"hi\":\"कोरियाई रेसिपी\"},\"eyebrow\":{\"en\":\"K-Food\",\"ko\":\"K-푸드\",\"hi\":\"के-फूड\"},\"summary\":{\"en\":\"Recipe stories for bibimbap, tteokbokki, ramyeon, kimchi, sauces, and snacks.\",\"ko\":\"비빔밥, 떡볶이, 라면, 김치, 소스, 스낵 레시피 이야기.\",\"hi\":\"बिबिम्बाप, ट्टेओकबोक्की, राम्योन, किमची, सॉस और स्नैक्स की रेसिपी कहानियाँ।\"},\"seo\":\"Korean recipes India, K-Food recipes, buy Korean ingredients online\",\"points\":40,\"protectedAction\":true,\"bullets\":[{\"en\":\"Save recipes and discover ingredients.\",\"ko\":\"레시피를 저장하고 재료를 발견하세요.\",\"hi\":\"रेसिपी सेव करें और सामग्री खोजें।\"},{\"en\":\"Connect recipe intent to K-CUBE shop purchases.\",\"ko\":\"레시피 관심을 K-CUBE shop 구매로 연결합니다.\",\"hi\":\"रेसिपी रुचि को K-CUBE शॉप खरीदारी से जोड़ें।\"},{\"en\":\"Food content can rank for Korean recipe search.\",\"ko\":\"음식 콘텐츠는 한국 레시피 검색에 적합합니다.\",\"hi\":\"फूड कंटेंट कोरियाई रेसिपी खोज में रैंक कर सकता है।\"}],\"sections\":[{\"title\":{\"en\":\"Cook Korean classics\",\"ko\":\"한국 클래식 요리하기\",\"hi\":\"Cook Korean classics\"},\"content\":[{\"en\":\"Follow step-by-step recipe stories for bibimbap, tteokbokki, ramyeon, kimchi, and more to bring Korean flavor into your kitchen.\",\"ko\":\"비빔밥, 떡볶이, 라면, 김치 등 한국의 맛을 주방으로 가져오는 단계별 레시피 이야기를 따라 하세요.\",\"hi\":\"Follow recipe stories for bibimbap, tteokbokki, ramyeon, kimchi, and more.\"},{\"en\":\"Each recipe includes cultural background, ingredient notes, and easy adaptation tips for Indian kitchens.\",\"ko\":\"각 레시피에는 문화적 배경, 재료 노트 및 인도 주방에 맞춘 쉬운 적응 팁이 포함되어 있습니다.\",\"hi\":\"Each recipe includes cultural background, ingredient notes, and adaptation tips for Indian kitchens.\"}]},{\"title\":{\"en\":\"From taste to purchase\",\"ko\":\"맛에서 구매까지\",\"hi\":\"From taste to purchase\"},\"content\":[{\"en\":\"Discover how recipe interest can connect to K-CUBE shop product journeys, making it easier to source ingredients and shop Korean food items.\",\"ko\":\"레시피 관심이 K-CUBE shop 제품 여정과 어떻게 연결되어 한국 식재료를 쉽게 구매할 수 있는지 알아보세요.\",\"hi\":\"Discover how recipe interest connects to K-CUBE shop and shopping for Korean ingredients.\"},{\"en\":\"This page is designed to turn culinary curiosity into action, with food stories that support discovery and commerce.\",\"ko\":\"이 페이지는 발견과 상거래를 지원하는 음식 이야기를 통해 요리적 호기심을 행동으로 전환하도록 설계되었습니다.\",\"hi\":\"This page turns culinary curiosity into action with food stories that support discovery and commerce.\"}]}]}', 'published', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(9, 9, 'static_detail_content', 'rich_text', 0, '{\"category\":\"kfood\",\"slug\":\"food-missions\",\"title\":{\"en\":\"K-Food Missions\",\"ko\":\"K-Food 미션\",\"hi\":\"के-फूड मिशन\"},\"eyebrow\":{\"en\":\"K-Food\",\"ko\":\"K-푸드\",\"hi\":\"के-फूड\"},\"summary\":{\"en\":\"Cook, review, share, and earn points through Korean food discovery.\",\"ko\":\"요리, 리뷰, 공유로 한국 음식 발견 포인트를 받으세요.\",\"hi\":\"कोरियाई भोजन खोजते हुए पकाएँ, समीक्षा करें, साझा करें और पॉइंट्स कमाएँ।\"},\"seo\":\"Korean food missions, K-Food rewards, Korean ingredients India\",\"points\":55,\"protectedAction\":true,\"bullets\":[{\"en\":\"Share recipe attempts and product reviews.\",\"ko\":\"레시피 시도와 상품 리뷰를 공유하세요.\",\"hi\":\"रेसिपी प्रयास और उत्पाद समीक्षाएँ साझा करें।\"},{\"en\":\"Reward users who move from content to commerce.\",\"ko\":\"콘텐츠에서 커머스로 이동하는 사용자를 보상합니다.\",\"hi\":\"कंटेंट से कॉमर्स की ओर बढ़ने वाले उपयोगकर्ताओं को पुरस्कार दें।\"},{\"en\":\"Track K-CUBE shop click intent for admin insights.\",\"ko\":\"K-CUBE shop 클릭 의도를 관리자 인사이트로 추적합니다.\",\"hi\":\"एडमिन इनसाइट्स के लिए K-CUBE शॉप क्लिक रुचि ट्रैक करें।\"}],\"sections\":[{\"title\":{\"en\":\"Your food discovery mission\",\"ko\":\"음식 발견 미션\",\"hi\":\"Your food discovery mission\"},\"content\":[{\"en\":\"Explore Korean dishes, review recipes, and share your taste journey with the K-CUBE community.\",\"ko\":\"한국 요리를 탐험하고 레시피를 리뷰하며 K-CUBE 커뮤니티와 맛 여정을 공유하세요.\",\"hi\":\"Explore Korean dishes, review recipes, and share your taste journey.\"},{\"en\":\"This mission connects content and commerce by encouraging cooking experiments and thoughtful feedback.\",\"ko\":\"이 미션은 요리 실험과 신중한 피드백을 권장하여 콘텐츠와 커머스를 연결합니다.\",\"hi\":\"This mission connects content and commerce through cooking experiments and feedback.\"}]},{\"title\":{\"en\":\"Points and product intent\",\"ko\":\"포인트 및 상품 의도\",\"hi\":\"Points and product intent\"},\"content\":[{\"en\":\"When you engage with K-Food content, your interest is captured as intent that can help shape future promotions and partnerships.\",\"ko\":\"K-Food 콘텐츠에 참여하면 관심이 의도로 포착되어 향후 프로모션 및 파트너십에 도움이 될 수 있습니다.\",\"hi\":\"Your K-Food engagement is captured as intent for future promotions and partnerships.\"},{\"en\":\"Verified reviews and active participation earn rewards while also improving the K-Food discovery experience for other users.\",\"ko\":\"검증된 리뷰와 적극적인 참여는 보상을 받는 동시에 다른 사용자를 위한 K-Food 발견 경험을 향상시킵니다.\",\"hi\":\"Verified reviews and participation earn rewards and enhance discovery for everyone.\"}]}]}', '{\"category\":\"kfood\",\"slug\":\"food-missions\",\"title\":{\"en\":\"K-Food Missions\",\"ko\":\"K-Food 미션\",\"hi\":\"के-फूड मिशन\"},\"eyebrow\":{\"en\":\"K-Food\",\"ko\":\"K-푸드\",\"hi\":\"के-फूड\"},\"summary\":{\"en\":\"Cook, review, share, and earn points through Korean food discovery.\",\"ko\":\"요리, 리뷰, 공유로 한국 음식 발견 포인트를 받으세요.\",\"hi\":\"कोरियाई भोजन खोजते हुए पकाएँ, समीक्षा करें, साझा करें और पॉइंट्स कमाएँ।\"},\"seo\":\"Korean food missions, K-Food rewards, Korean ingredients India\",\"points\":55,\"protectedAction\":true,\"bullets\":[{\"en\":\"Share recipe attempts and product reviews.\",\"ko\":\"레시피 시도와 상품 리뷰를 공유하세요.\",\"hi\":\"रेसिपी प्रयास और उत्पाद समीक्षाएँ साझा करें।\"},{\"en\":\"Reward users who move from content to commerce.\",\"ko\":\"콘텐츠에서 커머스로 이동하는 사용자를 보상합니다.\",\"hi\":\"कंटेंट से कॉमर्स की ओर बढ़ने वाले उपयोगकर्ताओं को पुरस्कार दें।\"},{\"en\":\"Track K-CUBE shop click intent for admin insights.\",\"ko\":\"K-CUBE shop 클릭 의도를 관리자 인사이트로 추적합니다.\",\"hi\":\"एडमिन इनसाइट्स के लिए K-CUBE शॉप क्लिक रुचि ट्रैक करें।\"}],\"sections\":[{\"title\":{\"en\":\"Your food discovery mission\",\"ko\":\"음식 발견 미션\",\"hi\":\"Your food discovery mission\"},\"content\":[{\"en\":\"Explore Korean dishes, review recipes, and share your taste journey with the K-CUBE community.\",\"ko\":\"한국 요리를 탐험하고 레시피를 리뷰하며 K-CUBE 커뮤니티와 맛 여정을 공유하세요.\",\"hi\":\"Explore Korean dishes, review recipes, and share your taste journey.\"},{\"en\":\"This mission connects content and commerce by encouraging cooking experiments and thoughtful feedback.\",\"ko\":\"이 미션은 요리 실험과 신중한 피드백을 권장하여 콘텐츠와 커머스를 연결합니다.\",\"hi\":\"This mission connects content and commerce through cooking experiments and feedback.\"}]},{\"title\":{\"en\":\"Points and product intent\",\"ko\":\"포인트 및 상품 의도\",\"hi\":\"Points and product intent\"},\"content\":[{\"en\":\"When you engage with K-Food content, your interest is captured as intent that can help shape future promotions and partnerships.\",\"ko\":\"K-Food 콘텐츠에 참여하면 관심이 의도로 포착되어 향후 프로모션 및 파트너십에 도움이 될 수 있습니다.\",\"hi\":\"Your K-Food engagement is captured as intent for future promotions and partnerships.\"},{\"en\":\"Verified reviews and active participation earn rewards while also improving the K-Food discovery experience for other users.\",\"ko\":\"검증된 리뷰와 적극적인 참여는 보상을 받는 동시에 다른 사용자를 위한 K-Food 발견 경험을 향상시킵니다.\",\"hi\":\"Verified reviews and participation earn rewards and enhance discovery for everyone.\"}]}]}', '{\"category\":\"kfood\",\"slug\":\"food-missions\",\"title\":{\"en\":\"K-Food Missions\",\"ko\":\"K-Food 미션\",\"hi\":\"के-फूड मिशन\"},\"eyebrow\":{\"en\":\"K-Food\",\"ko\":\"K-푸드\",\"hi\":\"के-फूड\"},\"summary\":{\"en\":\"Cook, review, share, and earn points through Korean food discovery.\",\"ko\":\"요리, 리뷰, 공유로 한국 음식 발견 포인트를 받으세요.\",\"hi\":\"कोरियाई भोजन खोजते हुए पकाएँ, समीक्षा करें, साझा करें और पॉइंट्स कमाएँ।\"},\"seo\":\"Korean food missions, K-Food rewards, Korean ingredients India\",\"points\":55,\"protectedAction\":true,\"bullets\":[{\"en\":\"Share recipe attempts and product reviews.\",\"ko\":\"레시피 시도와 상품 리뷰를 공유하세요.\",\"hi\":\"रेसिपी प्रयास और उत्पाद समीक्षाएँ साझा करें।\"},{\"en\":\"Reward users who move from content to commerce.\",\"ko\":\"콘텐츠에서 커머스로 이동하는 사용자를 보상합니다.\",\"hi\":\"कंटेंट से कॉमर्स की ओर बढ़ने वाले उपयोगकर्ताओं को पुरस्कार दें।\"},{\"en\":\"Track K-CUBE shop click intent for admin insights.\",\"ko\":\"K-CUBE shop 클릭 의도를 관리자 인사이트로 추적합니다.\",\"hi\":\"एडमिन इनसाइट्स के लिए K-CUBE शॉप क्लिक रुचि ट्रैक करें।\"}],\"sections\":[{\"title\":{\"en\":\"Your food discovery mission\",\"ko\":\"음식 발견 미션\",\"hi\":\"Your food discovery mission\"},\"content\":[{\"en\":\"Explore Korean dishes, review recipes, and share your taste journey with the K-CUBE community.\",\"ko\":\"한국 요리를 탐험하고 레시피를 리뷰하며 K-CUBE 커뮤니티와 맛 여정을 공유하세요.\",\"hi\":\"Explore Korean dishes, review recipes, and share your taste journey.\"},{\"en\":\"This mission connects content and commerce by encouraging cooking experiments and thoughtful feedback.\",\"ko\":\"이 미션은 요리 실험과 신중한 피드백을 권장하여 콘텐츠와 커머스를 연결합니다.\",\"hi\":\"This mission connects content and commerce through cooking experiments and feedback.\"}]},{\"title\":{\"en\":\"Points and product intent\",\"ko\":\"포인트 및 상품 의도\",\"hi\":\"Points and product intent\"},\"content\":[{\"en\":\"When you engage with K-Food content, your interest is captured as intent that can help shape future promotions and partnerships.\",\"ko\":\"K-Food 콘텐츠에 참여하면 관심이 의도로 포착되어 향후 프로모션 및 파트너십에 도움이 될 수 있습니다.\",\"hi\":\"Your K-Food engagement is captured as intent for future promotions and partnerships.\"},{\"en\":\"Verified reviews and active participation earn rewards while also improving the K-Food discovery experience for other users.\",\"ko\":\"검증된 리뷰와 적극적인 참여는 보상을 받는 동시에 다른 사용자를 위한 K-Food 발견 경험을 향상시킵니다.\",\"hi\":\"Verified reviews and participation earn rewards and enhance discovery for everyone.\"}]}]}', 'published', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(10, 10, 'static_detail_content', 'rich_text', 0, '{\"category\":\"rewards\",\"slug\":\"points-system\",\"title\":{\"en\":\"K-CUBE Points System\",\"ko\":\"K-CUBE 포인트 시스템\",\"hi\":\"के-क्यूब पॉइंट्स सिस्टम\"},\"eyebrow\":{\"en\":\"Rewards\",\"ko\":\"리워드\",\"hi\":\"पुरस्कार\"},\"summary\":{\"en\":\"Welcome bonus, activity points, learning streaks, food missions, events, referrals, and redemption.\",\"ko\":\"웰컴 보너스, 활동 포인트, 학습 연속, 음식 미션, 이벤트, 추천, 교환.\",\"hi\":\"वेलकम बोनस, गतिविधि पॉइंट्स, लर्निंग स्ट्रीक, फूड मिशन, इवेंट्स, रेफरल और रिडेम्पशन।\"},\"seo\":\"K-CUBE points system, Korean culture rewards, loyalty points\",\"bullets\":[{\"en\":\"Users earn only after verified actions.\",\"ko\":\"검증된 행동 후에만 포인트를 받습니다.\",\"hi\":\"उपयोगकर्ता केवल सत्यापित एक्शन के बाद ही पॉइंट्स कमाते हैं।\"},{\"en\":\"Sign-out hides user wallet and private activity data.\",\"ko\":\"로그아웃하면 지갑과 개인 활동 데이터가 숨겨집니다.\",\"hi\":\"साइन आउट करने पर उपयोगकर्ता वॉलेट और निजी गतिविधि डेटा छिप जाता है।\"},{\"en\":\"Point history should be stored in backend ledger tables.\",\"ko\":\"포인트 기록은 백엔드 원장 테이블에 저장되어야 합니다.\",\"hi\":\"पॉइंट इतिहास बैकएंड लेजर टेबल में संग्रहित होना चाहिए।\"}],\"sections\":[{\"title\":{\"en\":\"How K-CUBE points work\",\"ko\":\"K-CUBE 포인트 작동 방식\",\"hi\":\"How K-CUBE points work\"},\"content\":[{\"en\":\"Points are awarded for verified activities across learning, culture, food, and events, with extra value for high-quality contributions.\",\"ko\":\"포인트는 학습, 문화, 음식, 이벤트 전반의 검증된 활동에 대해 부여되며, 고품질 기여에 대해 추가 가치를 제공합니다.\",\"hi\":\"Points are awarded for verified activities in learning, culture, food, and events.\"},{\"en\":\"The system is built to reward consistency and make every meaningful action count toward the Korea trip.\",\"ko\":\"이 시스템은 일관성을 보상하고 의미 있는 모든 행동이 한국 여행을 향해 기여하도록 설계되었습니다.\",\"hi\":\"The system rewards consistency and makes every meaningful action count toward the Korea trip.\"}]},{\"title\":{\"en\":\"Qualification and redemption\",\"ko\":\"자격 및 교환\",\"hi\":\"Qualification and redemption\"},\"content\":[{\"en\":\"Use points to monitor progress, unlock reward milestones, and understand which activities are most valuable for your journey.\",\"ko\":\"포인트를 사용하여 진행 상황을 모니터링하고 리워드 이정표를 잠금 해제하며 여정에서 가장 가치 있는 활동을 이해하세요.\",\"hi\":\"Use points to monitor progress and unlock rewards milestones.\"},{\"en\":\"The K-CUBE wallet is a live reflection of your verified efforts; logging in reveals your private balance and reward status.\",\"ko\":\"K-CUBE 지갑은 검증된 노력을 실시간으로 반영합니다. 로그인하면 개인 잔액과 보상 상태가 표시됩니다.\",\"hi\":\"Your K-CUBE wallet reflects verified effort and reveals balance and reward status when logged in.\"}]}]}', '{\"category\":\"rewards\",\"slug\":\"points-system\",\"title\":{\"en\":\"K-CUBE Points System\",\"ko\":\"K-CUBE 포인트 시스템\",\"hi\":\"के-क्यूब पॉइंट्स सिस्टम\"},\"eyebrow\":{\"en\":\"Rewards\",\"ko\":\"리워드\",\"hi\":\"पुरस्कार\"},\"summary\":{\"en\":\"Welcome bonus, activity points, learning streaks, food missions, events, referrals, and redemption.\",\"ko\":\"웰컴 보너스, 활동 포인트, 학습 연속, 음식 미션, 이벤트, 추천, 교환.\",\"hi\":\"वेलकम बोनस, गतिविधि पॉइंट्स, लर्निंग स्ट्रीक, फूड मिशन, इवेंट्स, रेफरल और रिडेम्पशन।\"},\"seo\":\"K-CUBE points system, Korean culture rewards, loyalty points\",\"bullets\":[{\"en\":\"Users earn only after verified actions.\",\"ko\":\"검증된 행동 후에만 포인트를 받습니다.\",\"hi\":\"उपयोगकर्ता केवल सत्यापित एक्शन के बाद ही पॉइंट्स कमाते हैं।\"},{\"en\":\"Sign-out hides user wallet and private activity data.\",\"ko\":\"로그아웃하면 지갑과 개인 활동 데이터가 숨겨집니다.\",\"hi\":\"साइन आउट करने पर उपयोगकर्ता वॉलेट और निजी गतिविधि डेटा छिप जाता है।\"},{\"en\":\"Point history should be stored in backend ledger tables.\",\"ko\":\"포인트 기록은 백엔드 원장 테이블에 저장되어야 합니다.\",\"hi\":\"पॉइंट इतिहास बैकएंड लेजर टेबल में संग्रहित होना चाहिए।\"}],\"sections\":[{\"title\":{\"en\":\"How K-CUBE points work\",\"ko\":\"K-CUBE 포인트 작동 방식\",\"hi\":\"How K-CUBE points work\"},\"content\":[{\"en\":\"Points are awarded for verified activities across learning, culture, food, and events, with extra value for high-quality contributions.\",\"ko\":\"포인트는 학습, 문화, 음식, 이벤트 전반의 검증된 활동에 대해 부여되며, 고품질 기여에 대해 추가 가치를 제공합니다.\",\"hi\":\"Points are awarded for verified activities in learning, culture, food, and events.\"},{\"en\":\"The system is built to reward consistency and make every meaningful action count toward the Korea trip.\",\"ko\":\"이 시스템은 일관성을 보상하고 의미 있는 모든 행동이 한국 여행을 향해 기여하도록 설계되었습니다.\",\"hi\":\"The system rewards consistency and makes every meaningful action count toward the Korea trip.\"}]},{\"title\":{\"en\":\"Qualification and redemption\",\"ko\":\"자격 및 교환\",\"hi\":\"Qualification and redemption\"},\"content\":[{\"en\":\"Use points to monitor progress, unlock reward milestones, and understand which activities are most valuable for your journey.\",\"ko\":\"포인트를 사용하여 진행 상황을 모니터링하고 리워드 이정표를 잠금 해제하며 여정에서 가장 가치 있는 활동을 이해하세요.\",\"hi\":\"Use points to monitor progress and unlock rewards milestones.\"},{\"en\":\"The K-CUBE wallet is a live reflection of your verified efforts; logging in reveals your private balance and reward status.\",\"ko\":\"K-CUBE 지갑은 검증된 노력을 실시간으로 반영합니다. 로그인하면 개인 잔액과 보상 상태가 표시됩니다.\",\"hi\":\"Your K-CUBE wallet reflects verified effort and reveals balance and reward status when logged in.\"}]}]}', '{\"category\":\"rewards\",\"slug\":\"points-system\",\"title\":{\"en\":\"K-CUBE Points System\",\"ko\":\"K-CUBE 포인트 시스템\",\"hi\":\"के-क्यूब पॉइंट्स सिस्टम\"},\"eyebrow\":{\"en\":\"Rewards\",\"ko\":\"리워드\",\"hi\":\"पुरस्कार\"},\"summary\":{\"en\":\"Welcome bonus, activity points, learning streaks, food missions, events, referrals, and redemption.\",\"ko\":\"웰컴 보너스, 활동 포인트, 학습 연속, 음식 미션, 이벤트, 추천, 교환.\",\"hi\":\"वेलकम बोनस, गतिविधि पॉइंट्स, लर्निंग स्ट्रीक, फूड मिशन, इवेंट्स, रेफरल और रिडेम्पशन।\"},\"seo\":\"K-CUBE points system, Korean culture rewards, loyalty points\",\"bullets\":[{\"en\":\"Users earn only after verified actions.\",\"ko\":\"검증된 행동 후에만 포인트를 받습니다.\",\"hi\":\"उपयोगकर्ता केवल सत्यापित एक्शन के बाद ही पॉइंट्स कमाते हैं।\"},{\"en\":\"Sign-out hides user wallet and private activity data.\",\"ko\":\"로그아웃하면 지갑과 개인 활동 데이터가 숨겨집니다.\",\"hi\":\"साइन आउट करने पर उपयोगकर्ता वॉलेट और निजी गतिविधि डेटा छिप जाता है।\"},{\"en\":\"Point history should be stored in backend ledger tables.\",\"ko\":\"포인트 기록은 백엔드 원장 테이블에 저장되어야 합니다.\",\"hi\":\"पॉइंट इतिहास बैकएंड लेजर टेबल में संग्रहित होना चाहिए।\"}],\"sections\":[{\"title\":{\"en\":\"How K-CUBE points work\",\"ko\":\"K-CUBE 포인트 작동 방식\",\"hi\":\"How K-CUBE points work\"},\"content\":[{\"en\":\"Points are awarded for verified activities across learning, culture, food, and events, with extra value for high-quality contributions.\",\"ko\":\"포인트는 학습, 문화, 음식, 이벤트 전반의 검증된 활동에 대해 부여되며, 고품질 기여에 대해 추가 가치를 제공합니다.\",\"hi\":\"Points are awarded for verified activities in learning, culture, food, and events.\"},{\"en\":\"The system is built to reward consistency and make every meaningful action count toward the Korea trip.\",\"ko\":\"이 시스템은 일관성을 보상하고 의미 있는 모든 행동이 한국 여행을 향해 기여하도록 설계되었습니다.\",\"hi\":\"The system rewards consistency and makes every meaningful action count toward the Korea trip.\"}]},{\"title\":{\"en\":\"Qualification and redemption\",\"ko\":\"자격 및 교환\",\"hi\":\"Qualification and redemption\"},\"content\":[{\"en\":\"Use points to monitor progress, unlock reward milestones, and understand which activities are most valuable for your journey.\",\"ko\":\"포인트를 사용하여 진행 상황을 모니터링하고 리워드 이정표를 잠금 해제하며 여정에서 가장 가치 있는 활동을 이해하세요.\",\"hi\":\"Use points to monitor progress and unlock rewards milestones.\"},{\"en\":\"The K-CUBE wallet is a live reflection of your verified efforts; logging in reveals your private balance and reward status.\",\"ko\":\"K-CUBE 지갑은 검증된 노력을 실시간으로 반영합니다. 로그인하면 개인 잔액과 보상 상태가 표시됩니다.\",\"hi\":\"Your K-CUBE wallet reflects verified effort and reveals balance and reward status when logged in.\"}]}]}', 'published', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(11, 11, 'static_detail_content', 'rich_text', 0, '{\"category\":\"events\",\"slug\":\"culture-workshops\",\"title\":{\"en\":\"Korean Culture Workshops\",\"ko\":\"한국 문화 워크숍\",\"hi\":\"कोरियाई संस्कृति वर्कशॉप\"},\"eyebrow\":{\"en\":\"Events\",\"ko\":\"이벤트\",\"hi\":\"इवेंट्स\"},\"summary\":{\"en\":\"Language, food, dance, K-Pop, K-Drama, and culture events with RSVP points.\",\"ko\":\"언어, 음식, 댄스, K-Pop, K-드라마, 문화 이벤트와 RSVP 포인트.\",\"hi\":\"भाषा, भोजन, डांस, के-पॉप, के-ड्रामा और संस्कृति इवेंट्स RSVP पॉइंट्स के साथ।\"},\"seo\":\"Korean culture events India, Korean workshops, K-CUBE events\",\"points\":100,\"protectedAction\":true,\"bullets\":[{\"en\":\"RSVP to events and earn verified participation points.\",\"ko\":\"이벤트 RSVP 후 검증된 참여 포인트를 받습니다.\",\"hi\":\"इवेंट्स के लिए RSVP करें और सत्यापित भागीदारी पॉइंट्स कमाएँ।\"},{\"en\":\"Events create repeat engagement moments.\",\"ko\":\"이벤트는 반복 참여 순간을 만듭니다.\",\"hi\":\"इवेंट्स दोबारा जुड़ने के अवसर बनाते हैं।\"},{\"en\":\"Admin can publish event content from CMS.\",\"ko\":\"관리자는 CMS에서 이벤트 콘텐츠를 게시할 수 있습니다.\",\"hi\":\"एडमिन CMS से इवेंट कंटेंट प्रकाशित कर सकता है।\"}],\"sections\":[{\"title\":{\"en\":\"Live culture events\",\"ko\":\"라이브 문화 이벤트\",\"hi\":\"Live culture events\"},\"content\":[{\"en\":\"Reserve your spot for workshops and meetups that spotlight language, dance, food, and K-Drama culture.\",\"ko\":\"언어, 춤, 음식, K-드라마 문화를 조명하는 워크숍과 밋업을 예약하세요.\",\"hi\":\"Reserve your spot for workshops and meetups showcasing language, dance, food, and K-Drama.\"},{\"en\":\"Every RSVP is a verified action that builds momentum in the community and moves you closer to reward milestones.\",\"ko\":\"모든 RSVP는 커뮤니티에서 모멘텀을 쌓고 보상 이정표에 더 가까워지는 검증된 행동입니다.\",\"hi\":\"Every RSVP is a verified action that builds momentum and brings you closer to rewards.\"}]},{\"title\":{\"en\":\"Community and discovery\",\"ko\":\"커뮤니티와 발견\",\"hi\":\"Community and discovery\"},\"content\":[{\"en\":\"Events create repeated engagement opportunities across culture, food, and entertainment, encouraging users to return and explore more.\",\"ko\":\"이벤트는 문화, 음식, 엔터테인먼트 전반에서 반복 참여 기회를 만들어 사용자가 더 많이 돌아오고 탐험하도록 합니다.\",\"hi\":\"Events create repeated engagement across culture, food, and entertainment.\"},{\"en\":\"Admin-approved event content can also be published from the CMS, giving the best experiences more visibility.\",\"ko\":\"관리자 승인 이벤트 콘텐츠는 CMS에서 게시될 수 있어 최상의 경험이 더 많은 가시성을 얻을 수 있습니다.\",\"hi\":\"Admin-approved event content can be published from the CMS to give top experiences more visibility.\"}]}]}', '{\"category\":\"events\",\"slug\":\"culture-workshops\",\"title\":{\"en\":\"Korean Culture Workshops\",\"ko\":\"한국 문화 워크숍\",\"hi\":\"कोरियाई संस्कृति वर्कशॉप\"},\"eyebrow\":{\"en\":\"Events\",\"ko\":\"이벤트\",\"hi\":\"इवेंट्स\"},\"summary\":{\"en\":\"Language, food, dance, K-Pop, K-Drama, and culture events with RSVP points.\",\"ko\":\"언어, 음식, 댄스, K-Pop, K-드라마, 문화 이벤트와 RSVP 포인트.\",\"hi\":\"भाषा, भोजन, डांस, के-पॉप, के-ड्रामा और संस्कृति इवेंट्स RSVP पॉइंट्स के साथ।\"},\"seo\":\"Korean culture events India, Korean workshops, K-CUBE events\",\"points\":100,\"protectedAction\":true,\"bullets\":[{\"en\":\"RSVP to events and earn verified participation points.\",\"ko\":\"이벤트 RSVP 후 검증된 참여 포인트를 받습니다.\",\"hi\":\"इवेंट्स के लिए RSVP करें और सत्यापित भागीदारी पॉइंट्स कमाएँ।\"},{\"en\":\"Events create repeat engagement moments.\",\"ko\":\"이벤트는 반복 참여 순간을 만듭니다.\",\"hi\":\"इवेंट्स दोबारा जुड़ने के अवसर बनाते हैं।\"},{\"en\":\"Admin can publish event content from CMS.\",\"ko\":\"관리자는 CMS에서 이벤트 콘텐츠를 게시할 수 있습니다.\",\"hi\":\"एडमिन CMS से इवेंट कंटेंट प्रकाशित कर सकता है।\"}],\"sections\":[{\"title\":{\"en\":\"Live culture events\",\"ko\":\"라이브 문화 이벤트\",\"hi\":\"Live culture events\"},\"content\":[{\"en\":\"Reserve your spot for workshops and meetups that spotlight language, dance, food, and K-Drama culture.\",\"ko\":\"언어, 춤, 음식, K-드라마 문화를 조명하는 워크숍과 밋업을 예약하세요.\",\"hi\":\"Reserve your spot for workshops and meetups showcasing language, dance, food, and K-Drama.\"},{\"en\":\"Every RSVP is a verified action that builds momentum in the community and moves you closer to reward milestones.\",\"ko\":\"모든 RSVP는 커뮤니티에서 모멘텀을 쌓고 보상 이정표에 더 가까워지는 검증된 행동입니다.\",\"hi\":\"Every RSVP is a verified action that builds momentum and brings you closer to rewards.\"}]},{\"title\":{\"en\":\"Community and discovery\",\"ko\":\"커뮤니티와 발견\",\"hi\":\"Community and discovery\"},\"content\":[{\"en\":\"Events create repeated engagement opportunities across culture, food, and entertainment, encouraging users to return and explore more.\",\"ko\":\"이벤트는 문화, 음식, 엔터테인먼트 전반에서 반복 참여 기회를 만들어 사용자가 더 많이 돌아오고 탐험하도록 합니다.\",\"hi\":\"Events create repeated engagement across culture, food, and entertainment.\"},{\"en\":\"Admin-approved event content can also be published from the CMS, giving the best experiences more visibility.\",\"ko\":\"관리자 승인 이벤트 콘텐츠는 CMS에서 게시될 수 있어 최상의 경험이 더 많은 가시성을 얻을 수 있습니다.\",\"hi\":\"Admin-approved event content can be published from the CMS to give top experiences more visibility.\"}]}]}', '{\"category\":\"events\",\"slug\":\"culture-workshops\",\"title\":{\"en\":\"Korean Culture Workshops\",\"ko\":\"한국 문화 워크숍\",\"hi\":\"कोरियाई संस्कृति वर्कशॉप\"},\"eyebrow\":{\"en\":\"Events\",\"ko\":\"이벤트\",\"hi\":\"इवेंट्स\"},\"summary\":{\"en\":\"Language, food, dance, K-Pop, K-Drama, and culture events with RSVP points.\",\"ko\":\"언어, 음식, 댄스, K-Pop, K-드라마, 문화 이벤트와 RSVP 포인트.\",\"hi\":\"भाषा, भोजन, डांस, के-पॉप, के-ड्रामा और संस्कृति इवेंट्स RSVP पॉइंट्स के साथ।\"},\"seo\":\"Korean culture events India, Korean workshops, K-CUBE events\",\"points\":100,\"protectedAction\":true,\"bullets\":[{\"en\":\"RSVP to events and earn verified participation points.\",\"ko\":\"이벤트 RSVP 후 검증된 참여 포인트를 받습니다.\",\"hi\":\"इवेंट्स के लिए RSVP करें और सत्यापित भागीदारी पॉइंट्स कमाएँ।\"},{\"en\":\"Events create repeat engagement moments.\",\"ko\":\"이벤트는 반복 참여 순간을 만듭니다.\",\"hi\":\"इवेंट्स दोबारा जुड़ने के अवसर बनाते हैं।\"},{\"en\":\"Admin can publish event content from CMS.\",\"ko\":\"관리자는 CMS에서 이벤트 콘텐츠를 게시할 수 있습니다.\",\"hi\":\"एडमिन CMS से इवेंट कंटेंट प्रकाशित कर सकता है।\"}],\"sections\":[{\"title\":{\"en\":\"Live culture events\",\"ko\":\"라이브 문화 이벤트\",\"hi\":\"Live culture events\"},\"content\":[{\"en\":\"Reserve your spot for workshops and meetups that spotlight language, dance, food, and K-Drama culture.\",\"ko\":\"언어, 춤, 음식, K-드라마 문화를 조명하는 워크숍과 밋업을 예약하세요.\",\"hi\":\"Reserve your spot for workshops and meetups showcasing language, dance, food, and K-Drama.\"},{\"en\":\"Every RSVP is a verified action that builds momentum in the community and moves you closer to reward milestones.\",\"ko\":\"모든 RSVP는 커뮤니티에서 모멘텀을 쌓고 보상 이정표에 더 가까워지는 검증된 행동입니다.\",\"hi\":\"Every RSVP is a verified action that builds momentum and brings you closer to rewards.\"}]},{\"title\":{\"en\":\"Community and discovery\",\"ko\":\"커뮤니티와 발견\",\"hi\":\"Community and discovery\"},\"content\":[{\"en\":\"Events create repeated engagement opportunities across culture, food, and entertainment, encouraging users to return and explore more.\",\"ko\":\"이벤트는 문화, 음식, 엔터테인먼트 전반에서 반복 참여 기회를 만들어 사용자가 더 많이 돌아오고 탐험하도록 합니다.\",\"hi\":\"Events create repeated engagement across culture, food, and entertainment.\"},{\"en\":\"Admin-approved event content can also be published from the CMS, giving the best experiences more visibility.\",\"ko\":\"관리자 승인 이벤트 콘텐츠는 CMS에서 게시될 수 있어 최상의 경험이 더 많은 가시성을 얻을 수 있습니다.\",\"hi\":\"Admin-approved event content can be published from the CMS to give top experiences more visibility.\"}]}]}', 'published', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(12, 12, 'static_detail_content', 'rich_text', 0, '{\"category\":\"events\",\"slug\":\"seoul-conference\",\"title\":{\"en\":\"Seoul Culture Conference\",\"ko\":\"서울 문화 콘퍼런스\",\"hi\":\"Seoul Culture Conference\"},\"eyebrow\":{\"en\":\"Events\",\"ko\":\"이벤트\",\"hi\":\"इवेंट्स\"},\"summary\":{\"en\":\"A hybrid conference exploring K-Drama, K-Pop, food, and Korean culture with RSVP rewards.\",\"ko\":\"K-Drama, K-Pop, 음식 및 한국 문화를 탐구하는 RSVP 보상 하이브리드 콘퍼런스입니다.\",\"hi\":\"A hybrid conference exploring K-Drama, K-Pop, food, and Korean culture with RSVP rewards.\"},\"seo\":\"Seoul conference event, Korean culture conference, RSVP points\",\"points\":120,\"protectedAction\":true,\"bullets\":[{\"en\":\"Attend a live Seoul conference with culture and performance sessions.\",\"ko\":\"문화와 공연 세션이 포함된 서울 라이브 콘퍼런스에 참여하세요.\",\"hi\":\"Attend a live Seoul conference with culture and performance sessions.\"},{\"en\":\"Engage with K-CUBE sessions on K-Pop, K-Drama, food, and language.\",\"ko\":\"K-Pop, K-Drama, 음식, 언어에 관한 K-CUBE 세션에 참여하세요.\",\"hi\":\"Engage with K-CUBE sessions on K-Pop, K-Drama, food, and language.\"},{\"en\":\"Earn RSVP and participation points for verified event attendance.\",\"ko\":\"검증된 이벤트 참석에 대해 RSVP 및 참여 포인트를 받으세요.\",\"hi\":\"Earn RSVP and participation points for verified event attendance.\"}],\"sections\":[{\"title\":{\"en\":\"Meet Korean culture in Seoul\",\"ko\":\"서울에서 한국 문화를 만나요\",\"hi\":\"Meet Korean culture in Seoul\"},\"content\":[{\"en\":\"Reserve your place for a conference that celebrates Korean entertainment, fashion, and food culture.\",\"ko\":\"한국의 엔터테인먼트, 패션 및 음식 문화를 기념하는 콘퍼런스에 자리를 예약하세요.\",\"hi\":\"Reserve your place for a conference that celebrates Korean entertainment, fashion, and food culture.\"},{\"en\":\"This event page highlights core sessions, speakers, and verified RSVP rewards for attendees.\",\"ko\":\"이 이벤트 페이지는 주요 세션, 연사 및 참석자를 위한 검증된 RSVP 보상을 강조합니다.\",\"hi\":\"This event page highlights core sessions, speakers, and verified RSVP rewards for attendees.\"}]},{\"title\":{\"en\":\"Verified event participation\",\"ko\":\"검증된 이벤트 참여\",\"hi\":\"Verified event participation\"},\"content\":[{\"en\":\"Join live sessions and earn points for your verified participation in culture, language, and food workshops.\",\"ko\":\"라이브 세션에 참여하고 문화, 언어, 음식 워크숍에서 검증된 참여에 대해 포인트를 받으세요.\",\"hi\":\"Join live sessions and earn points for verified participation in culture, language, and food workshops.\"},{\"en\":\"Seoul Conference content is built to showcase community engagement and measurable reward progress.\",\"ko\":\"서울 콘퍼런스 콘텐츠는 커뮤니티 참여와 측정 가능한 보상 진행을 보여주도록 설계되었습니다.\",\"hi\":\"Seoul Conference content is built to showcase community engagement and measurable reward progress.\"}]}]}', '{\"category\":\"events\",\"slug\":\"seoul-conference\",\"title\":{\"en\":\"Seoul Culture Conference\",\"ko\":\"서울 문화 콘퍼런스\",\"hi\":\"Seoul Culture Conference\"},\"eyebrow\":{\"en\":\"Events\",\"ko\":\"이벤트\",\"hi\":\"इवेंट्स\"},\"summary\":{\"en\":\"A hybrid conference exploring K-Drama, K-Pop, food, and Korean culture with RSVP rewards.\",\"ko\":\"K-Drama, K-Pop, 음식 및 한국 문화를 탐구하는 RSVP 보상 하이브리드 콘퍼런스입니다.\",\"hi\":\"A hybrid conference exploring K-Drama, K-Pop, food, and Korean culture with RSVP rewards.\"},\"seo\":\"Seoul conference event, Korean culture conference, RSVP points\",\"points\":120,\"protectedAction\":true,\"bullets\":[{\"en\":\"Attend a live Seoul conference with culture and performance sessions.\",\"ko\":\"문화와 공연 세션이 포함된 서울 라이브 콘퍼런스에 참여하세요.\",\"hi\":\"Attend a live Seoul conference with culture and performance sessions.\"},{\"en\":\"Engage with K-CUBE sessions on K-Pop, K-Drama, food, and language.\",\"ko\":\"K-Pop, K-Drama, 음식, 언어에 관한 K-CUBE 세션에 참여하세요.\",\"hi\":\"Engage with K-CUBE sessions on K-Pop, K-Drama, food, and language.\"},{\"en\":\"Earn RSVP and participation points for verified event attendance.\",\"ko\":\"검증된 이벤트 참석에 대해 RSVP 및 참여 포인트를 받으세요.\",\"hi\":\"Earn RSVP and participation points for verified event attendance.\"}],\"sections\":[{\"title\":{\"en\":\"Meet Korean culture in Seoul\",\"ko\":\"서울에서 한국 문화를 만나요\",\"hi\":\"Meet Korean culture in Seoul\"},\"content\":[{\"en\":\"Reserve your place for a conference that celebrates Korean entertainment, fashion, and food culture.\",\"ko\":\"한국의 엔터테인먼트, 패션 및 음식 문화를 기념하는 콘퍼런스에 자리를 예약하세요.\",\"hi\":\"Reserve your place for a conference that celebrates Korean entertainment, fashion, and food culture.\"},{\"en\":\"This event page highlights core sessions, speakers, and verified RSVP rewards for attendees.\",\"ko\":\"이 이벤트 페이지는 주요 세션, 연사 및 참석자를 위한 검증된 RSVP 보상을 강조합니다.\",\"hi\":\"This event page highlights core sessions, speakers, and verified RSVP rewards for attendees.\"}]},{\"title\":{\"en\":\"Verified event participation\",\"ko\":\"검증된 이벤트 참여\",\"hi\":\"Verified event participation\"},\"content\":[{\"en\":\"Join live sessions and earn points for your verified participation in culture, language, and food workshops.\",\"ko\":\"라이브 세션에 참여하고 문화, 언어, 음식 워크숍에서 검증된 참여에 대해 포인트를 받으세요.\",\"hi\":\"Join live sessions and earn points for verified participation in culture, language, and food workshops.\"},{\"en\":\"Seoul Conference content is built to showcase community engagement and measurable reward progress.\",\"ko\":\"서울 콘퍼런스 콘텐츠는 커뮤니티 참여와 측정 가능한 보상 진행을 보여주도록 설계되었습니다.\",\"hi\":\"Seoul Conference content is built to showcase community engagement and measurable reward progress.\"}]}]}', '{\"category\":\"events\",\"slug\":\"seoul-conference\",\"title\":{\"en\":\"Seoul Culture Conference\",\"ko\":\"서울 문화 콘퍼런스\",\"hi\":\"Seoul Culture Conference\"},\"eyebrow\":{\"en\":\"Events\",\"ko\":\"이벤트\",\"hi\":\"इवेंट्स\"},\"summary\":{\"en\":\"A hybrid conference exploring K-Drama, K-Pop, food, and Korean culture with RSVP rewards.\",\"ko\":\"K-Drama, K-Pop, 음식 및 한국 문화를 탐구하는 RSVP 보상 하이브리드 콘퍼런스입니다.\",\"hi\":\"A hybrid conference exploring K-Drama, K-Pop, food, and Korean culture with RSVP rewards.\"},\"seo\":\"Seoul conference event, Korean culture conference, RSVP points\",\"points\":120,\"protectedAction\":true,\"bullets\":[{\"en\":\"Attend a live Seoul conference with culture and performance sessions.\",\"ko\":\"문화와 공연 세션이 포함된 서울 라이브 콘퍼런스에 참여하세요.\",\"hi\":\"Attend a live Seoul conference with culture and performance sessions.\"},{\"en\":\"Engage with K-CUBE sessions on K-Pop, K-Drama, food, and language.\",\"ko\":\"K-Pop, K-Drama, 음식, 언어에 관한 K-CUBE 세션에 참여하세요.\",\"hi\":\"Engage with K-CUBE sessions on K-Pop, K-Drama, food, and language.\"},{\"en\":\"Earn RSVP and participation points for verified event attendance.\",\"ko\":\"검증된 이벤트 참석에 대해 RSVP 및 참여 포인트를 받으세요.\",\"hi\":\"Earn RSVP and participation points for verified event attendance.\"}],\"sections\":[{\"title\":{\"en\":\"Meet Korean culture in Seoul\",\"ko\":\"서울에서 한국 문화를 만나요\",\"hi\":\"Meet Korean culture in Seoul\"},\"content\":[{\"en\":\"Reserve your place for a conference that celebrates Korean entertainment, fashion, and food culture.\",\"ko\":\"한국의 엔터테인먼트, 패션 및 음식 문화를 기념하는 콘퍼런스에 자리를 예약하세요.\",\"hi\":\"Reserve your place for a conference that celebrates Korean entertainment, fashion, and food culture.\"},{\"en\":\"This event page highlights core sessions, speakers, and verified RSVP rewards for attendees.\",\"ko\":\"이 이벤트 페이지는 주요 세션, 연사 및 참석자를 위한 검증된 RSVP 보상을 강조합니다.\",\"hi\":\"This event page highlights core sessions, speakers, and verified RSVP rewards for attendees.\"}]},{\"title\":{\"en\":\"Verified event participation\",\"ko\":\"검증된 이벤트 참여\",\"hi\":\"Verified event participation\"},\"content\":[{\"en\":\"Join live sessions and earn points for your verified participation in culture, language, and food workshops.\",\"ko\":\"라이브 세션에 참여하고 문화, 언어, 음식 워크숍에서 검증된 참여에 대해 포인트를 받으세요.\",\"hi\":\"Join live sessions and earn points for verified participation in culture, language, and food workshops.\"},{\"en\":\"Seoul Conference content is built to showcase community engagement and measurable reward progress.\",\"ko\":\"서울 콘퍼런스 콘텐츠는 커뮤니티 참여와 측정 가능한 보상 진행을 보여주도록 설계되었습니다.\",\"hi\":\"Seoul Conference content is built to showcase community engagement and measurable reward progress.\"}]}]}', 'published', '2026-08-26 07:49:46', '2026-08-26 07:49:46');

-- --------------------------------------------------------

--
-- Table structure for table `cms_pages`
--

CREATE TABLE `cms_pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) NOT NULL,
  `page_type` enum('home','activity','learning','kfood','reward','event','about','trip','landing') NOT NULL,
  `title_en` varchar(255) NOT NULL,
  `title_ko` varchar(255) DEFAULT NULL,
  `title_hi` varchar(255) DEFAULT NULL,
  `seo_title` varchar(255) DEFAULT NULL,
  `seo_description` text DEFAULT NULL,
  `status` enum('draft','published','archived') NOT NULL DEFAULT 'draft',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `published_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `cms_pages`
--

INSERT INTO `cms_pages` (`id`, `slug`, `page_type`, `title_en`, `title_ko`, `title_hi`, `seo_title`, `seo_description`, `status`, `created_by`, `updated_by`, `published_at`, `created_at`, `updated_at`) VALUES
(1, 'k-pop-missions', 'activity', 'K-Pop Missions', 'K-Pop 미션', 'के-पॉप मिशन', 'K-Pop missions, Korean music activities, fan quiz, K-CUBE points rewards', 'Simple K-Pop tasks, pre-selection, and singing video submissions that earn points.', 'published', 11, 11, '2026-08-26 07:49:46', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(2, 'k-dance-covers', 'activity', 'K-Dance Covers', 'K-Dance 커버', 'के-डांस कवर', 'K-Dance cover challenge, Korean dance workshop, K-CUBE activities', 'Dance cover uploads, workshops, and challenges for Korean culture lovers.', 'published', 11, 11, '2026-08-26 07:49:46', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(3, 'k-drama-culture', 'activity', 'K-Drama & Culture Tasks', 'K-드라마와 문화 미션', 'के-ड्रामा और संस्कृति कार्य', 'Korean drama quiz, K-culture activities, K-beauty fashion missions', 'Drama quizzes, beauty, fashion, lifestyle, and Korean culture tasks.', 'published', 11, 11, '2026-08-26 07:49:46', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(4, 'beginner-korean', 'learning', 'Beginner Korean Learning', '초급 한국어 학습', 'शुरुआती कोरियाई भाषा सीखना', 'Beginner Korean learning, Hangul lessons, Korean language course India', 'Start with Hangul, greetings, numbers, and survival Korean phrases.', 'published', 11, 11, '2026-08-26 07:49:46', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(5, 'vocabulary-streaks', 'learning', 'Korean Vocabulary Streaks', '한국어 단어 연속 학습', 'कोरियाई शब्दावली स्ट्रीक', 'Korean vocabulary practice, daily Korean words, language streak rewards', 'Daily Korean word practice built for retention and rewards.', 'published', 11, 11, '2026-08-26 07:49:46', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(6, 'speaking-practice', 'learning', 'Korean Speaking Practice', '한국어 말하기 연습', 'कोरियाई बोलने का अभ्यास', 'Korean speaking practice, Korean pronunciation, conversation lessons', 'Pronunciation, conversation prompts, and speaking challenges.', 'published', 11, 11, '2026-08-26 07:49:46', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(7, 'class-content', 'learning', 'Korean Class Content', '한국 수업 콘텐츠', 'Korean Class Content', 'Korean class content, Korean lessons, language class page', 'Structured Korean class content for learners and point rewards.', 'published', 11, 11, '2026-08-26 07:49:46', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(8, 'korean-recipes', 'kfood', 'Korean Recipes', '한국 음식 레시피', 'कोरियाई रेसिपी', 'Korean recipes India, K-Food recipes, buy Korean ingredients online', 'Recipe stories for bibimbap, tteokbokki, ramyeon, kimchi, sauces, and snacks.', 'published', 11, 11, '2026-08-26 07:49:46', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(9, 'food-missions', 'kfood', 'K-Food Missions', 'K-Food 미션', 'के-फूड मिशन', 'Korean food missions, K-Food rewards, Korean ingredients India', 'Cook, review, share, and earn points through Korean food discovery.', 'published', 11, 11, '2026-08-26 07:49:46', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(10, 'points-system', 'reward', 'K-CUBE Points System', 'K-CUBE 포인트 시스템', 'के-क्यूब पॉइंट्स सिस्टम', 'K-CUBE points system, Korean culture rewards, loyalty points', 'Welcome bonus, activity points, learning streaks, food missions, events, referrals, and redemption.', 'published', 11, 11, '2026-08-26 07:49:46', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(11, 'culture-workshops', 'event', 'Korean Culture Workshops', '한국 문화 워크숍', 'कोरियाई संस्कृति वर्कशॉप', 'Korean culture events India, Korean workshops, K-CUBE events', 'Language, food, dance, K-Pop, K-Drama, and culture events with RSVP points.', 'published', 11, 11, '2026-08-26 07:49:46', '2026-08-26 07:49:46', '2026-08-26 07:49:46'),
(12, 'seoul-conference', 'event', 'Seoul Culture Conference', '서울 문화 콘퍼런스', 'Seoul Culture Conference', 'Seoul conference event, Korean culture conference, RSVP points', 'A hybrid conference exploring K-Drama, K-Pop, food, and Korean culture with RSVP rewards.', 'published', 11, 11, '2026-08-26 07:49:46', '2026-08-26 07:49:46', '2026-08-26 07:49:46');

-- --------------------------------------------------------

--
-- Table structure for table `content_uploads`
--

CREATE TABLE `content_uploads` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `category` enum('k_dance','k_song','k_drama','k_culture','k_food') NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `video_url` varchar(1024) NOT NULL,
  `thumbnail_url` varchar(1024) DEFAULT NULL,
  `status` enum('pending','approved','rejected','archived') NOT NULL DEFAULT 'pending',
  `points_reward` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `review_note` text DEFAULT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `content_uploads`
--

INSERT INTO `content_uploads` (`id`, `user_id`, `category`, `title`, `description`, `video_url`, `thumbnail_url`, `status`, `points_reward`, `review_note`, `reviewed_by`, `reviewed_at`, `created_at`, `updated_at`) VALUES
(1, 40, 'k_song', 'Audition video', 'My name is Albert Warepam, i currently live in Delhi ,  I am a student and also a singer songwriter , i love to sing different kinds of songs , i believe that music has no barrier and it can be heard and felt and performed by anyone around the world ! ', 'https://drive.google.com/drive/folders/15wDfGFTKdIlZUvZz6K4TQ14dOfgmFPNH', NULL, 'approved', 200, NULL, 11, '2026-08-25 16:52:52', '2026-08-24 10:38:57', '2026-08-25 16:52:52'),
(2, 55, 'k_dance', 'Bloody paradise - Enhypen ', 'This is a dance cover of a newly released Enhypen song called as bloody paradise', 'https://drive.google.com/file/d/1plJvR7fKoKw-nDpRN15-NVGawJDCMXR1/view?usp=drivesdk', NULL, 'approved', 50, NULL, 57, '2026-08-29 06:32:38', '2026-08-28 14:46:49', '2026-08-29 06:32:38');

-- --------------------------------------------------------

--
-- Table structure for table `email_verification_tokens`
--

CREATE TABLE `email_verification_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `token_hash` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `email_verification_tokens`
--

INSERT INTO `email_verification_tokens` (`id`, `user_id`, `token_hash`, `expires_at`, `used_at`, `created_at`) VALUES
(2, 6, '8a869e2291fdb4a5a124f0b0a9967eb05035fe776b235514202fa8b7a471a515', '2026-07-01 14:41:35', '2026-06-30 14:41:50', '2026-06-30 14:41:35'),
(3, 7, 'b3e3617040ca17c7ee3a9eef598cac0c602c28d22b7569877c87e3f2f9d2e5f2', '2026-07-02 04:17:13', '2026-07-01 04:17:38', '2026-07-01 04:17:13'),
(5, 9, '7cbd80819538b6cacfbd29b44ebbb270b7357faa9b6277e86f58267bcd2616ad', '2026-07-02 04:27:59', '2026-07-01 04:49:02', '2026-07-01 04:27:59'),
(9, 14, '1d4205c41b6cde26378163fe2b432fc07436d8dbd5b4c56c1a33af549ff78df8', '2026-07-06 07:19:32', '2026-07-05 07:20:22', '2026-07-05 07:19:32'),
(19, 26, 'bcf4ce4508c6b5c0106221390d9edb1f09d17b3ca9c9266eb9200b0c9435374e', '2026-08-13 04:30:56', '2026-08-12 04:53:12', '2026-08-12 04:30:56'),
(21, 28, '60a660846564afbf4c8a50b22a29e9086a17d6f1f37a13622a2237cb2118ed2a', '2026-08-13 04:45:47', '2026-08-12 04:52:03', '2026-08-12 04:45:47'),
(22, 29, '3365eb1e929c6610650a0560d1f6974609d820001a1d78a6bd96359a6fa66e5a', '2026-08-14 05:54:10', '2026-08-13 05:55:05', '2026-08-13 05:54:10'),
(26, 33, 'bac340f6822c99057cc05436d05d1a6d373318c9ecc5b46950ea656731468012', '2026-08-22 11:49:46', '2026-08-21 11:50:38', '2026-08-21 11:49:46'),
(27, 34, 'f6b4cfd29cf370d9cf6a1ff7559801348d4ca1f7ce6681d869420aff6353a1e7', '2026-08-22 12:54:21', '2026-08-21 12:54:43', '2026-08-21 12:54:21'),
(28, 35, 'b4ab249406666482f2673959b9c15d45f3b1345115b147e5568e1d070ee5b3ce', '2026-08-23 08:31:03', '2026-08-22 08:31:28', '2026-08-22 08:31:03'),
(29, 36, '2d25b5ec992a2b4ea539080f6efe188d4b1de49f5954d76f81bf651b3d38dd6b', '2026-08-25 07:41:30', '2026-08-24 07:41:56', '2026-08-24 07:41:30'),
(30, 37, '7984d5a69e7aa3c37104c2a77756524a8a25ab5a7e4661b8eb8f434cf49c787b', '2026-08-25 09:32:54', '2026-08-24 09:36:47', '2026-08-24 09:32:54'),
(31, 38, '98490cd8b203e09a4cf2f6cd08aa228462038f1e0a1cac8c9ca378c35f68e298', '2026-08-25 09:48:38', '2026-08-24 09:49:23', '2026-08-24 09:48:38'),
(32, 39, 'fd84f34d13a13d4dc6175662241ec699921ab5a39d281e9336db6cb22b9eb8e6', '2026-08-25 10:19:40', '2026-08-24 10:19:55', '2026-08-24 10:19:40'),
(33, 40, '2c32ab7e6f1faa2782c1366cf55a6c20f35913e0847c73b7003e706d70f3b75d', '2026-08-25 10:23:09', '2026-08-24 10:23:21', '2026-08-24 10:23:09'),
(42, 49, '95e1a2979b150efde4f64b94dda3267df10c370084497eee2659db5c9ed6796a', '2026-08-26 06:46:08', '2026-08-25 06:46:29', '2026-08-25 06:46:08'),
(43, 50, '6c83227e6f812e7e4a2d64951729230b58c8bdbfc3cc6736093cc7b7e9dee0f9', '2026-08-26 12:25:22', '2026-08-25 12:25:54', '2026-08-25 12:25:22'),
(44, 51, '0a95096fc3beb5699bea1c6a390ec5042f6eb10853376eb1961085a6e7075864', '2026-08-26 12:41:32', '2026-08-25 12:42:00', '2026-08-25 12:41:32'),
(45, 52, '0fb464d50abaa90bd1732c1e57b5ac0556aa0fbed3e215ff0db979be924b7692', '2026-08-26 13:07:51', NULL, '2026-08-25 13:07:51'),
(46, 53, '01a4bad191d14f5e131d73591256a20f2e0c0081a0e7b82599f0ce5cda7bdfe9', '2026-08-26 13:27:11', NULL, '2026-08-25 13:27:11'),
(47, 54, 'f7060ccdeb2ad195757792895ad77e5fd02367c08d4e8d3845cff451f1e00567', '2026-08-26 15:34:53', '2026-08-25 15:35:58', '2026-08-25 15:34:53'),
(48, 55, '87789a96f56ff4b67f5194135db6ff84c7ba78dd8363a00d30fca1da1127eff0', '2026-08-26 16:02:50', '2026-08-25 16:03:10', '2026-08-25 16:02:50'),
(49, 56, '8bd5cbeb0dd4b4b1caefa16a53407447bc1d403d94201cfa0ebaa97479d580c6', '2026-08-27 09:38:32', NULL, '2026-08-26 09:38:32'),
(50, 58, 'b83122430e3e35d98f295fcca53069c30533a49a1e4d75a7361c8615c71d8d96', '2026-08-29 17:03:54', '2026-08-28 17:05:34', '2026-08-28 17:03:54'),
(51, 59, '24a805db1f663b7c1cc52fe68be7f634a3c3bb000ee1711d29b9d31b58408588', '2026-09-01 06:16:23', '2026-08-31 06:17:21', '2026-08-31 06:16:23'),
(52, 60, '570d0cb0f04beff20d141d17ccad995077aa8f9787960ca982d6c6375c5348cf', '2026-09-01 17:38:57', '2026-08-31 17:39:42', '2026-08-31 17:38:57'),
(53, 61, '80107c397be4236f17ac65052c5cf44dc27e77f54d86da0a1ae680521dade89e', '2026-09-17 18:01:31', '2026-09-16 18:02:00', '2026-09-16 18:01:31'),
(54, 62, '2f51a5be22b1fd5e9cfb38f2e6e51e0c2ccd216ce2ea8f8158cbffc8eae73ca8', '2026-09-18 11:47:07', '2026-09-17 11:48:15', '2026-09-17 11:47:07'),
(55, 63, '3b21909dc8a18e6f3fee2de0af4b4982df6838a11a9392f90cbcb7f24592000f', '2026-09-22 07:15:16', NULL, '2026-09-21 07:15:16'),
(56, 64, 'dcbfa9c332405c6824116011910835445a73ecb46ed5737cda807aa449f00237', '2026-09-22 07:19:08', NULL, '2026-09-21 07:19:08'),
(57, 65, '991819acbbb62f9dce2379b9f92d932d539da8ca54b9255329f09426d78820ab', '2026-09-28 13:56:10', NULL, '2026-09-27 13:56:10'),
(58, 66, '4d2519802a91e288957b2ea0ad255dfcbd2498a381c87a7455e210ec172ca508', '2026-11-05 12:44:37', NULL, '2026-11-04 12:44:37');

-- --------------------------------------------------------

--
-- Table structure for table `engagement_events`
--

CREATE TABLE `engagement_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event_name` varchar(120) NOT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT json_object() CHECK (json_valid(`metadata`)),
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fraud_events`
--

CREATE TABLE `fraud_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event_type` varchar(100) NOT NULL,
  `source_ip` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT json_object() CHECK (json_valid(`details`)),
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `google_calendar_connections`
--

CREATE TABLE `google_calendar_connections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `provider` varchar(40) NOT NULL DEFAULT 'google',
  `calendar_id` varchar(255) NOT NULL,
  `calendar_name` varchar(255) DEFAULT NULL,
  `sync_mode` enum('admin_oauth','service_account') NOT NULL DEFAULT 'admin_oauth',
  `status` enum('active','disabled','error') NOT NULL DEFAULT 'active',
  `token_encrypted` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `google_calendar_sync_jobs`
--

CREATE TABLE `google_calendar_sync_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `event_id` bigint(20) UNSIGNED NOT NULL,
  `action` enum('upsert','cancel','delete') NOT NULL DEFAULT 'upsert',
  `status` enum('queued','running','completed','failed') NOT NULL DEFAULT 'queued',
  `attempts` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT json_object() CHECK (json_valid(`payload`)),
  `response_payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`response_payload`)),
  `error_message` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `india_pre_selection_applications`
--

CREATE TABLE `india_pre_selection_applications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(200) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `nationality` varchar(120) DEFAULT NULL,
  `current_city` varchar(120) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `performance_category` varchar(120) DEFAULT NULL,
  `biography` text DEFAULT NULL,
  `video_link` varchar(1024) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` enum('pending','submitted','reviewing','shortlisted','selected','approved','rejected','withdrawn') NOT NULL DEFAULT 'pending',
  `points_awarded` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `submitted_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `india_pre_selection_applications`
--

INSERT INTO `india_pre_selection_applications` (`id`, `user_id`, `full_name`, `email`, `phone`, `nationality`, `current_city`, `date_of_birth`, `performance_category`, `biography`, `video_link`, `message`, `status`, `points_awarded`, `submitted_at`, `updated_at`) VALUES
(1, 29, 'Lokeshwari M', 'mlokeshwari78@gmail.com', '9999089023', 'India', 'Delhi', '2003-07-13', 'Singer', 'I am a passionate singer who enjoys singing in multiple languages, including Tamil, English, Hindi, Korean, and Thai. I am continuously developing my vocal skills through regular practice and have recently started learning guitar. Although I do not have stage performance experience yet, I am eager to gain experience, learn from others, and grow as a performer. I enjoy expressing emotions through music and exploring different musical styles.', 'https://youtube.com/@logumelodies?si=IrSL4OnH1mbE3UP7', 'I am very excited about the opportunity to be part of K-CUBE. I am currently developing my singing and guitar skills and would love to gain more performance experience. I am open to learning, collaborating, and participating in future performances or activities. Thank you for giving aspiring performers an opportunity to showcase their talents.', 'approved', 200, '2026-08-13 07:10:59', '2026-08-25 07:19:56'),
(2, 34, 'Ashutosh', 'ashutoshkalyan82@gmail.com', '9910148747', 'India', 'New Delhi', '2002-03-06', 'Dancer', 'I\'ve Been Learning Dance for 4 years by myself by watching videos and tutorials', 'https://drive.google.com/file/d/1smYUCZOGwmyKaM23Y71NlIGR0_4ivREC/view?usp=drivesdk', NULL, 'approved', 200, '2026-08-22 03:58:18', '2026-08-25 07:19:40'),
(7, 49, 'Somaya Awungshi Rumthao', 'somayarumthao93@gmail.com', '+919233288140', 'India', 'Imphal', '1994-01-10', 'Singer', 'I’m a western Country singer from north east India. \nI’ve been performing for over 15 years across India. \nYouTube channel - Somaya Rumthao', 'https://drive.google.com/file/d/1z0Uxrg0plDjbQ4x4Kl7bIBofTnjPcPjN/view?usp=drivesdk', '', 'approved', 200, '2026-08-25 07:00:20', '2026-08-27 04:45:57'),
(8, 33, 'Thotdharsho Kasar', 'thotdharshok@gmail.com', '+8729842690', 'India', 'Ukhrul', '1992-09-03', 'Singer', 'A 34-year-old who loved singing from a very young age., I am mostly self-taught and i had no formal music lessons. I play the acoustic guitar and sing; my singing was mostly polished during my time in church leading small and big services during my youth. I have sung in both small crowds of 20 and large crowds of about a thousand. I have sung on some weddings too.', 'https://drive.google.com/file/d/1V8oh7LQVetWDrdl9KZ3l-F4oAvKsN6mJ/view?usp=drive_link', 'Solo artist', 'approved', 200, '2026-08-28 11:05:41', '2026-08-29 06:32:10'),
(9, 55, 'Dyuthi B', 'dyuthib13@gmail.com', '+918660199748', 'India', 'Banglore', '2006-12-10', 'Singer', 'Hello.\nMy name is Dyuthi\nSinging and dancing has been my passion since a very small age. \nCurrently i mainly sing and dance to kpop. They are my favourite style of performance. I do performan in a few events as well . Where I showcase my talent of singing and dancing to kpop songs. I think for me performaning on stage is when I am the happiest and if i even have the opportunity to perform in this music festival I will give my fullest.  I really love singing korean songs. Even though i don\'t know the language I can learn to sing. I can sing and dance together simuntaenously. I look forward for your review. Thank you so much for this opportunity', 'https://drive.google.com/file/d/1ZdEY7DP836xnbEdW_sEqpSTXDh7u_8q6/view?usp=drivesdk.%20%20%20%20%20https://drive.google.com/file/d/1CObvJmrodQ4UirGkcSYynRFpm2wgMrch/view?usp=drivesdk', 'I am available anytime . I will be singing solo.', 'approved', 200, '2026-08-28 14:40:57', '2026-08-29 06:32:02'),
(10, 35, 'Nengneivah khongsai', 'khongsainengneivah597@gmail.com', '+919863947335', 'India', 'Bengaluru', '2005-04-30', 'Other', 'I\'m from northeast india.i have 2 brother and 1 sister mom is still here but dad is  not,  my brother is farmer and sis and housewife and my lil brother in school.', 'https://drive.google.com/file/d/19tD0vSGotXmwTQOYvIt_1SIcSmZoqrDO/view?usp=drivesdk', 'Hope you guys are doing it again next year', 'pending', 0, '2026-08-29 19:17:57', '2026-08-29 19:17:57'),
(11, 51, 'K. Harshini', 'harshini.kx07@gmail.com', '+916304004176', 'India', 'Hyderabad', '2008-08-11', 'Singer', 'Hi, i\'m Harshini, a multidisciplinary creative with a strong interest in music, visual arts, storytelling and performance. I’m currently developing my voice and exploring singing alongside my other creative interests. I enjoy expressing emotions through music and performance, and I’m excited to learn, grow and share my creativity through this experience.', 'https://drive.google.com/file/d/10zAiRb8GJS5L37cYUAZo7tMezj0WNWS0/view?usp=drivesdk', 'It means a lot to have an opportunity like this as someone who is still improving and trying to gain exposure. I’m really excited to be a part of it and look forward to the results! And also Thank you for giving me the opportunity to participate in the K-CUBE India Pre-Selection!', 'approved', 200, '2026-08-30 16:45:59', '2026-08-31 10:01:08'),
(12, 60, 'Prakriti Puri', 'ppuriii.07@gmail.com', '+919899523962', 'India', 'New Delhi', '2005-10-03', 'Singer', 'I’m a trained Indian classical vocalist and passionate performer with experience in singing and stage performances. My style combines my classical foundation with my love for contemporary and K-pop music. I enjoy expressing emotions through music, experimenting with different styles, and connecting with audiences through my performances.', 'https://drive.google.com/file/d/1xvSc2WA8qolwB9jqJpi0f0AUrjor31TH/view?usp=drivesdk', '', 'pending', 0, '2026-08-31 17:57:55', '2026-08-31 17:57:55');

-- --------------------------------------------------------

--
-- Table structure for table `kfood_clicks`
--

CREATE TABLE `kfood_clicks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `item_slug` varchar(255) DEFAULT NULL,
  `action` varchar(100) DEFAULT NULL,
  `source` varchar(100) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `kfood_clicks`
--

INSERT INTO `kfood_clicks` (`id`, `user_id`, `item_slug`, `action`, `source`, `created_at`) VALUES
(1, 9, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-07-01 04:51:40'),
(2, 7, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-07-01 05:04:29'),
(3, 7, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-07-01 05:04:30'),
(4, 7, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-07-01 05:04:32'),
(5, 7, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-07-01 05:04:33'),
(6, 7, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-07-01 05:04:38'),
(7, 7, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-07-01 05:04:39'),
(8, 9, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-07-01 05:05:37'),
(9, NULL, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-07-03 10:16:05'),
(10, 14, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-07-05 07:21:52'),
(11, 29, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-08-13 05:56:19'),
(12, 35, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-08-22 08:32:24'),
(13, 50, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-08-25 12:26:48'),
(14, 51, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-08-25 12:44:04'),
(15, 11, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-08-25 16:39:08'),
(16, 51, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-08-26 10:07:29'),
(17, 51, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-09-01 03:38:01'),
(18, 62, 'korean-food-store', 'visit_kfood', 'dashboard', '2026-09-17 12:03:54');

-- --------------------------------------------------------

--
-- Table structure for table `kfood_fulfillments`
--

CREATE TABLE `kfood_fulfillments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payment_order_id` bigint(20) UNSIGNED NOT NULL,
  `fulfillment_status` enum('pending','packed','dispatched','in_transit','delivered','returned','cancelled') NOT NULL DEFAULT 'pending',
  `tracking_number` varchar(120) DEFAULT NULL,
  `carrier` varchar(120) DEFAULT NULL,
  `dispatch_method` varchar(120) DEFAULT NULL,
  `shipping_name` varchar(200) DEFAULT NULL,
  `shipping_phone` varchar(30) DEFAULT NULL,
  `shipping_address` text DEFAULT NULL,
  `shipped_at` datetime DEFAULT NULL,
  `delivered_at` datetime DEFAULT NULL,
  `courier_notes` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kfood_purchases`
--

CREATE TABLE `kfood_purchases` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` varchar(120) NOT NULL,
  `order_total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `coupon_code` varchar(80) DEFAULT NULL,
  `status` enum('pending_review','approved','rejected','reversed') NOT NULL DEFAULT 'pending_review',
  `points_reward` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `review_note` text DEFAULT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `kfood_purchases`
--

INSERT INTO `kfood_purchases` (`id`, `user_id`, `order_id`, `order_total`, `coupon_code`, `status`, `points_reward`, `review_note`, `reviewed_by`, `reviewed_at`, `created_at`, `updated_at`) VALUES
(1, 11, 'KCUBE-VID-1784278385539', 1499.00, 'KFOOD25', 'pending_review', 149, NULL, NULL, NULL, '2026-07-17 08:53:10', '2026-07-17 08:53:10'),
(2, 11, 'KCUBE-VID-1784278430106', 1499.00, 'KFOOD25', 'approved', 149, NULL, 11, '2026-07-17 08:54:04', '2026-07-17 08:53:55', '2026-07-17 08:54:04');

-- --------------------------------------------------------

--
-- Table structure for table `learning_course_orders`
--

CREATE TABLE `learning_course_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `course_id` varchar(160) NOT NULL,
  `course_title` varchar(255) NOT NULL,
  `track_slug` varchar(160) NOT NULL,
  `action` enum('cart','trial','purchase') NOT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `points_reward` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` enum('pending','confirmed','cancelled') NOT NULL DEFAULT 'pending',
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT json_object() CHECK (json_valid(`metadata`)),
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lessons`
--

CREATE TABLE `lessons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `level` enum('beginner','intermediate','advanced') NOT NULL DEFAULT 'beginner',
  `xp_reward` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `points_reward` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT json_array() CHECK (json_valid(`content`)),
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `lessons`
--

INSERT INTO `lessons` (`id`, `title`, `slug`, `description`, `level`, `xp_reward`, `points_reward`, `content`, `active`, `created_at`) VALUES
(1, 'Day 1: Hangul Vowels', 'day-1-hangul-vowels', 'Learn the core Korean vowels and complete a short recognition task.', 'beginner', 40, 40, '[\"ㅏ a\", \"ㅓ eo\", \"ㅗ o\", \"ㅜ u\", \"ㅡ eu\", \"ㅣ i\"]', 1, '2026-06-30 14:13:00'),
(2, 'Day 2: Hangul Consonants', 'day-2-hangul-consonants', 'Practice the first Korean consonants and sound matching.', 'beginner', 45, 45, '[\"ㄱ g/k\", \"ㄴ n\", \"ㄷ d/t\", \"ㄹ r/l\", \"ㅁ m\"]', 1, '2026-06-30 14:13:00'),
(3, 'Day 3: Greetings', 'day-3-korean-greetings', 'Use simple Korean greetings in everyday conversations.', 'beginner', 50, 50, '[\"안녕하세요\", \"감사합니다\", \"반갑습니다\"]', 1, '2026-06-30 14:13:00');

-- --------------------------------------------------------

--
-- Table structure for table `lesson_progress`
--

CREATE TABLE `lesson_progress` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `lesson_id` bigint(20) UNSIGNED NOT NULL,
  `completed` tinyint(1) NOT NULL DEFAULT 0,
  `accuracy` decimal(5,2) DEFAULT 0.00,
  `streak` int(10) UNSIGNED DEFAULT 0,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `lesson_progress`
--

INSERT INTO `lesson_progress` (`id`, `user_id`, `lesson_id`, `completed`, `accuracy`, `streak`, `updated_at`) VALUES
(1, 9, 1, 1, 100.00, 19, '2026-07-01 05:52:32'),
(16, 9, 2, 1, 167.00, 4, '2026-07-01 05:52:54'),
(19, 9, 3, 1, 267.00, 3, '2026-07-01 05:53:39'),
(21, 7, 1, 1, 100.00, 2, '2026-07-01 05:07:02'),
(23, 7, 3, 1, 100.00, 4, '2026-07-01 05:07:07'),
(33, 29, 1, 1, 100.00, 1, '2026-08-13 05:57:30'),
(34, 35, 3, 1, 100.00, 1, '2026-08-22 08:35:05'),
(35, 40, 1, 1, 100.00, 1, '2026-08-24 10:39:44'),
(36, 50, 1, 1, 100.00, 2, '2026-08-25 12:26:31'),
(38, 11, 1, 1, 100.00, 1, '2026-08-26 10:47:57');

-- --------------------------------------------------------

--
-- Table structure for table `manpower_applications`
--

CREATE TABLE `manpower_applications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `role_interest` varchar(100) NOT NULL,
  `experience` text NOT NULL,
  `status` varchar(24) NOT NULL DEFAULT 'submitted',
  `review_note` text DEFAULT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `otp_requests`
--

CREATE TABLE `otp_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `phone` varchar(30) NOT NULL,
  `otp_code` varchar(10) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `otp_requests`
--

INSERT INTO `otp_requests` (`id`, `user_id`, `phone`, `otp_code`, `expires_at`, `used`, `created_at`) VALUES
(1, NULL, '9891189651', '341076', '2026-06-30 14:41:08', 1, '2026-06-30 14:36:08'),
(2, NULL, '9366910084', '950672', '2026-07-01 04:37:12', 0, '2026-07-01 04:32:12'),
(3, NULL, '9366910084', '914526', '2026-07-01 04:37:14', 0, '2026-07-01 04:32:14'),
(4, NULL, '9891189651', '784832', '2026-07-03 10:22:11', 1, '2026-07-03 10:17:11'),
(5, NULL, '+919876543211', '466576', '2026-07-17 08:52:49', 0, '2026-07-17 08:47:49'),
(6, NULL, '+919876543211', '371806', '2026-07-17 08:55:04', 0, '2026-07-17 08:50:04'),
(7, NULL, '6005361564', '312526', '2026-08-04 09:12:25', 0, '2026-08-04 09:07:25'),
(8, NULL, '6005361564', '564742', '2026-08-04 09:13:19', 0, '2026-08-04 09:08:19'),
(9, NULL, '+916005361564', '140621', '2026-08-04 09:14:44', 0, '2026-08-04 09:09:44'),
(10, NULL, '+91 6005361564', '276935', '2026-08-04 09:16:02', 0, '2026-08-04 09:11:02'),
(11, NULL, '+91 6005361564', '944044', '2026-08-04 09:16:18', 0, '2026-08-04 09:11:18'),
(12, NULL, '+91 6005361564', '122880', '2026-08-04 09:16:42', 0, '2026-08-04 09:11:42'),
(13, NULL, '6005361564', '729878', '2026-08-04 09:25:20', 0, '2026-08-04 09:20:20'),
(14, NULL, '60096670207', '409489', '2026-08-04 10:10:51', 0, '2026-08-04 10:05:51'),
(15, NULL, '6009667207', '572713', '2026-08-04 10:11:08', 0, '2026-08-04 10:06:08'),
(16, NULL, '6009667207', '984939', '2026-08-04 10:11:19', 0, '2026-08-04 10:06:19'),
(17, NULL, '+91 6005361564', '152771', '2026-08-04 10:17:29', 0, '2026-08-04 10:12:29'),
(18, NULL, '9891189651', '477156', '2026-08-11 06:41:37', 1, '2026-08-11 06:36:37'),
(19, NULL, '9667859598', '300836', '2026-08-11 06:41:59', 1, '2026-08-11 06:36:59');

-- --------------------------------------------------------

--
-- Table structure for table `petpooja_order_events`
--

CREATE TABLE `petpooja_order_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `external_order_id` varchar(160) NOT NULL,
  `event_type` varchar(120) NOT NULL,
  `order_status` varchar(80) DEFAULT NULL,
  `order_total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `coupon_code` varchar(80) DEFAULT NULL,
  `customer_email` varchar(255) DEFAULT NULL,
  `customer_phone` varchar(30) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `raw_payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT json_object() CHECK (json_valid(`raw_payload`)),
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `platform_events`
--

CREATE TABLE `platform_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(80) NOT NULL DEFAULT 'k_culture',
  `starts_at` datetime NOT NULL,
  `ends_at` datetime NOT NULL,
  `timezone` varchar(80) NOT NULL DEFAULT 'Asia/Kolkata',
  `location_name` varchar(255) DEFAULT NULL,
  `location_address` text DEFAULT NULL,
  `online_meeting_url` varchar(1024) DEFAULT NULL,
  `capacity` int(10) UNSIGNED DEFAULT NULL,
  `points_reward` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` enum('draft','published','cancelled','archived') NOT NULL DEFAULT 'draft',
  `google_calendar_event_id` varchar(255) DEFAULT NULL,
  `google_calendar_html_link` varchar(1024) DEFAULT NULL,
  `sync_status` enum('not_requested','pending','synced','failed') NOT NULL DEFAULT 'not_requested',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `platform_events`
--

INSERT INTO `platform_events` (`id`, `title`, `slug`, `description`, `category`, `starts_at`, `ends_at`, `timezone`, `location_name`, `location_address`, `online_meeting_url`, `capacity`, `points_reward`, `status`, `google_calendar_event_id`, `google_calendar_html_link`, `sync_status`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'Free Korean Language & Culture Class — Week 1', 'korean-language-culture-class-2026-09-22', 'A free four-week Korean language and culture class for the K-CUBE community. Learn practical Korean and explore Korean culture in a friendly classroom setting.', 'korean_language', '2026-09-22 15:00:00', '2026-09-22 16:00:00', 'Asia/Kolkata', 'Korea Edge Cube - Gr', 'Plot 149, Sector 44 Rd, Gurugram, Haryana 122023', NULL, NULL, 100, 'published', NULL, NULL, 'not_requested', NULL, '2026-09-15 09:04:10', '2026-12-18 05:21:51'),
(2, 'Free Korean Language & Culture Class — Week 2', 'korean-language-culture-class-2026-09-29', 'A free four-week Korean language and culture class for the K-CUBE community. Learn practical Korean and explore Korean culture in a friendly classroom setting.', 'korean_language', '2026-09-29 15:00:00', '2026-09-29 16:00:00', 'Asia/Kolkata', 'Korea Edge Cube - Gr', 'Plot 149, Sector 44 Rd, Gurugram, Haryana 122023', NULL, NULL, 100, 'published', NULL, NULL, 'not_requested', NULL, '2026-09-15 09:04:10', '2026-12-18 05:21:51'),
(3, 'Free Korean Language & Culture Class — Week 3', 'korean-language-culture-class-2026-10-06', 'A free four-week Korean language and culture class for the K-CUBE community. Learn practical Korean and explore Korean culture in a friendly classroom setting.', 'korean_language', '2026-10-06 15:00:00', '2026-10-06 16:00:00', 'Asia/Kolkata', 'Korea Edge Cube - Gr', 'Plot 149, Sector 44 Rd, Gurugram, Haryana 122023', NULL, NULL, 100, 'published', NULL, NULL, 'not_requested', NULL, '2026-09-15 09:04:10', '2026-12-18 05:21:51'),
(4, 'Free Korean Language & Culture Class — Week 4', 'korean-language-culture-class-2026-10-13', 'A free four-week Korean language and culture class for the K-CUBE community. Learn practical Korean and explore Korean culture in a friendly classroom setting.', 'korean_language', '2026-10-13 15:00:00', '2026-10-13 16:00:00', 'Asia/Kolkata', 'Korea Edge Cube - Gr', 'Plot 149, Sector 44 Rd, Gurugram, Haryana 122023', NULL, NULL, 100, 'published', NULL, NULL, 'not_requested', NULL, '2026-09-15 09:04:10', '2026-12-18 05:21:51');

-- --------------------------------------------------------

--
-- Table structure for table `platform_event_rsvps`
--

CREATE TABLE `platform_event_rsvps` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `event_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('registered','cancelled','checked_in','no_show') NOT NULL DEFAULT 'registered',
  `checked_in_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `platform_event_rsvps`
--

INSERT INTO `platform_event_rsvps` (`id`, `event_id`, `user_id`, `status`, `checked_in_at`, `created_at`, `updated_at`) VALUES
(1, 1, 11, 'registered', NULL, '2026-09-15 09:12:55', '2026-09-15 09:13:58'),
(3, 2, 11, 'registered', NULL, '2026-09-15 09:29:36', '2026-09-15 09:29:36'),
(4, 1, 62, 'registered', NULL, '2026-09-17 12:00:10', '2026-09-17 12:00:10'),
(5, 2, 62, 'registered', NULL, '2026-09-17 12:00:12', '2026-09-17 12:00:12'),
(6, 3, 62, 'registered', NULL, '2026-09-17 12:00:13', '2026-09-17 12:00:13'),
(7, 4, 62, 'registered', NULL, '2026-09-17 12:00:14', '2026-09-17 12:00:14');

-- --------------------------------------------------------

--
-- Table structure for table `point_transactions`
--

CREATE TABLE `point_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `source_type` enum('welcome','activity','lesson','kfood','event','referral','admin_adjustment','redemption','trip_bonus') NOT NULL,
  `source_slug` varchar(255) DEFAULT NULL,
  `points_delta` int(11) NOT NULL,
  `balance_after` int(10) UNSIGNED NOT NULL,
  `status` enum('pending','approved','rejected','reversed') NOT NULL DEFAULT 'approved',
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT json_object() CHECK (json_valid(`metadata`)),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `point_transactions`
--

INSERT INTO `point_transactions` (`id`, `user_id`, `source_type`, `source_slug`, `points_delta`, `balance_after`, `status`, `metadata`, `created_by`, `created_at`) VALUES
(1, 6, 'welcome', 'welcome-bonus', 250, 250, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-06-30 14:41:50'),
(2, 7, 'welcome', 'welcome-bonus', 250, 250, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-07-01 04:17:38'),
(3, 9, 'welcome', 'welcome-bonus', 250, 250, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-07-01 04:49:02'),
(4, 9, 'lesson', 'lesson-day-1-hangul-vowels', 40, 290, 'approved', '{\"lesson_id\":1,\"accuracy\":100}', NULL, '2026-07-01 05:06:25'),
(5, 9, 'lesson', 'lesson-day-2-hangul-consonants', 45, 335, 'approved', '{\"lesson_id\":2,\"accuracy\":100}', NULL, '2026-07-01 05:06:37'),
(6, 9, 'lesson', 'lesson-day-3-korean-greetings', 50, 385, 'approved', '{\"lesson_id\":3,\"accuracy\":100}', NULL, '2026-07-01 05:06:37'),
(7, 7, 'lesson', 'lesson-day-1-hangul-vowels', 40, 290, 'approved', '{\"lesson_id\":1,\"accuracy\":100}', NULL, '2026-07-01 05:07:01'),
(8, 7, 'lesson', 'lesson-day-3-korean-greetings', 50, 340, 'approved', '{\"lesson_id\":3,\"accuracy\":100}', NULL, '2026-07-01 05:07:07'),
(11, 14, 'welcome', 'welcome-bonus', 250, 250, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-07-05 07:20:22'),
(12, 11, 'kfood', 'kfood-order-KCUBE-VID-1784278430106', 149, 149, 'approved', '{\"order_id\":\"KCUBE-VID-1784278430106\",\"order_total\":1499,\"review_note\":\"\"}', 11, '2026-07-17 08:54:04'),
(14, 28, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-12 04:52:03'),
(15, 26, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-12 04:53:12'),
(16, 29, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-13 05:55:05'),
(17, 29, 'lesson', 'lesson-day-1-hangul-vowels', 40, 140, 'approved', '{\"lesson_id\":1,\"accuracy\":100}', NULL, '2026-08-13 05:57:30'),
(18, 29, 'event', 'india-pre-selection-application', 130, 270, 'approved', '{\"application_id\":1,\"application_type\":\"india_pre_selection\",\"performance_category\":\"Singer\"}', 29, '2026-08-13 07:10:59'),
(21, 33, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-21 11:50:38'),
(22, 34, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-21 12:54:43'),
(23, 34, 'event', 'india-pre-selection-application', 200, 300, 'approved', '{\"application_id\":2,\"application_type\":\"india_pre_selection\",\"performance_category\":\"Dancer\"}', 34, '2026-08-22 03:58:18'),
(24, 35, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-22 08:31:28'),
(25, 35, 'lesson', 'lesson-day-3-korean-greetings', 50, 150, 'approved', '{\"lesson_id\":3,\"accuracy\":100}', NULL, '2026-08-22 08:35:05'),
(27, 36, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-24 07:41:56'),
(28, 11, 'event', 'india-pre-selection-application', 200, 349, 'approved', '{\"application_id\":4,\"application_type\":\"india_pre_selection\",\"performance_category\":\"Singer\"}', 11, '2026-08-24 08:51:13'),
(29, 37, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-24 09:36:47'),
(30, 38, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-24 09:49:23'),
(31, 39, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-24 10:19:55'),
(32, 40, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-24 10:23:21'),
(33, 40, 'lesson', 'lesson-day-1-hangul-vowels', 40, 140, 'approved', '{\"lesson_id\":1,\"accuracy\":100}', NULL, '2026-08-24 10:39:44'),
(37, 29, 'event', 'india-pre-selection-reversal-1', -130, 140, 'reversed', '{\"application_id\":1,\"reason\":\"Legacy Itaewon submission points were awarded before admin approval was required\"}', NULL, '2026-08-25 06:19:02'),
(38, 34, 'event', 'india-pre-selection-reversal-2', -200, 100, 'reversed', '{\"application_id\":2,\"reason\":\"Legacy Itaewon submission points were awarded before admin approval was required\"}', NULL, '2026-08-25 06:19:02'),
(40, 49, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-25 06:46:29'),
(41, 49, 'event', 'india-pre-selection-application-7', 200, 300, 'approved', '{\"application_id\":7,\"application_type\":\"india_pre_selection\",\"performance_category\":\"Singer\",\"review_note\":null}', 11, '2026-08-25 07:18:14'),
(42, 34, 'event', 'india-pre-selection-application-2', 200, 300, 'approved', '{\"application_id\":2,\"application_type\":\"india_pre_selection\",\"performance_category\":\"Dancer\",\"review_note\":null}', 11, '2026-08-25 07:19:30'),
(43, 29, 'event', 'india-pre-selection-application-1', 200, 340, 'approved', '{\"application_id\":1,\"application_type\":\"india_pre_selection\",\"performance_category\":\"Singer\",\"review_note\":null}', 11, '2026-08-25 07:19:56'),
(44, 40, 'activity', 'upload-1', 200, 340, 'approved', '{\"category\":\"k_song\",\"title\":\"Audition video\",\"review_note\":\"\"}', 11, '2026-08-25 09:45:11'),
(45, 50, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-25 12:25:54'),
(46, 50, 'lesson', 'lesson-day-1-hangul-vowels', 40, 140, 'approved', '{\"lesson_id\":1,\"accuracy\":100}', NULL, '2026-08-25 12:26:31'),
(47, 51, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-25 12:42:00'),
(48, 54, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-25 15:35:58'),
(49, 55, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-25 16:03:10'),
(50, 11, 'lesson', 'lesson-day-1-hangul-vowels', 40, 389, 'approved', '{\"lesson_id\":1,\"accuracy\":100}', NULL, '2026-08-26 10:47:57'),
(51, 58, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-28 17:05:34'),
(52, 55, 'event', 'india-pre-selection-application-9', 200, 300, 'approved', '{\"application_id\":9,\"application_type\":\"india_pre_selection\",\"performance_category\":\"Singer\",\"review_note\":null}', 57, '2026-08-29 06:32:02'),
(53, 33, 'event', 'india-pre-selection-application-8', 200, 300, 'approved', '{\"application_id\":8,\"application_type\":\"india_pre_selection\",\"performance_category\":\"Singer\",\"review_note\":null}', 57, '2026-08-29 06:32:10'),
(54, 55, 'activity', 'upload-2', 50, 350, 'approved', '{\"category\":\"k_dance\",\"title\":\"Bloody paradise - Enhypen \",\"review_note\":\"\"}', 57, '2026-08-29 06:32:38'),
(55, 59, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-31 06:17:21'),
(56, 51, 'referral', 'referral-59', 30, 130, 'approved', '{\"referrer_user_id\":51,\"referred_user_id\":59,\"referral_code\":\"HARU051F4C1\",\"bonus_points\":30}', NULL, '2026-08-31 06:17:21'),
(57, 51, 'event', 'india-pre-selection-application-11', 200, 330, 'approved', '{\"application_id\":11,\"application_type\":\"india_pre_selection\",\"performance_category\":\"Singer\",\"review_note\":null}', 57, '2026-08-31 10:01:08'),
(58, 60, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-08-31 17:39:42'),
(63, 60, 'admin_adjustment', 'admin-adjustment-1788759874997', 150, 250, 'approved', '{\"reason\":\"testing\"}', 11, '2026-09-07 05:44:35'),
(64, 60, 'admin_adjustment', 'admin-adjustment-1788759898448', 100, 350, 'approved', '{\"reason\":\"Manual admin adjustment\"}', 11, '2026-09-07 05:44:58'),
(65, 60, 'admin_adjustment', 'admin-adjustment-1788759909063', 100, 450, 'approved', '{\"reason\":\"Manual admin adjustment\"}', 11, '2026-09-07 05:45:09'),
(66, 61, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-09-16 18:02:00'),
(67, 62, 'welcome', 'welcome-bonus', 100, 100, 'approved', '{\"reason\":\"First registration welcome award\"}', NULL, '2026-09-17 11:48:15');

-- --------------------------------------------------------

--
-- Table structure for table `referrals`
--

CREATE TABLE `referrals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `referrer_user_id` bigint(20) UNSIGNED NOT NULL,
  `referred_user_id` bigint(20) UNSIGNED NOT NULL,
  `referral_code` varchar(50) NOT NULL,
  `status` enum('pending','qualified','rejected','reversed') NOT NULL DEFAULT 'pending',
  `referrer_points` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `referred_points` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `qualified_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `referrals`
--

INSERT INTO `referrals` (`id`, `referrer_user_id`, `referred_user_id`, `referral_code`, `status`, `referrer_points`, `referred_points`, `created_at`, `qualified_at`) VALUES
(1, 51, 59, 'HARU051F4C1', 'qualified', 30, 0, '2026-08-31 06:17:21', '2026-08-31 06:17:21');

-- --------------------------------------------------------

--
-- Table structure for table `rewards`
--

CREATE TABLE `rewards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `tier` enum('bronze','silver','gold','diamond') NOT NULL DEFAULT 'bronze',
  `cost_points` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `image_url` varchar(512) DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT json_object() CHECK (json_valid(`metadata`)),
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `search_history`
--

CREATE TABLE `search_history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `query` text NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `search_index`
--

CREATE TABLE `search_index` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `entity_type` varchar(100) NOT NULL,
  `entity_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT json_array() CHECK (json_valid(`tags`)),
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `session_logs`
--

CREATE TABLE `session_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `device` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `session_logs`
--

INSERT INTO `session_logs` (`id`, `user_id`, `ip_address`, `device`, `created_at`) VALUES
(1, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-30 14:41:57'),
(2, 9, '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 26_5_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/149.0.7827.137 Mobile/15E148 Safari/604.1', '2026-07-01 04:50:06'),
(3, 9, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-01 04:51:32'),
(4, 7, '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.5 Mobile/15E148 Safari/604.1', '2026-07-01 05:02:06'),
(5, 7, '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.5 Mobile/15E148 Safari/604.1', '2026-07-01 05:04:25'),
(6, 7, '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.5 Mobile/15E148 Safari/604.1', '2026-07-01 06:10:12'),
(9, 11, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-01 10:06:16'),
(10, 11, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-01 10:25:51'),
(11, 11, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-01 11:15:23'),
(12, 7, '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.5 Mobile/15E148 Safari/604.1', '2026-07-03 04:30:43'),
(14, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-03 09:59:40'),
(15, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-03 10:13:58'),
(17, 14, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-05 07:20:45'),
(19, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 06:32:16'),
(20, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-07 07:38:50'),
(21, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.7827.55 Safari/537.36', '2026-07-17 08:53:06'),
(22, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/149.0.7827.55 Safari/537.36', '2026-07-17 08:53:51'),
(24, 9, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 10:08:34'),
(25, 9, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', '2026-08-04 10:12:32'),
(26, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-10 11:47:42'),
(27, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-10 12:00:28'),
(28, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-10 12:08:50'),
(29, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-10 12:10:08'),
(30, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-10 12:10:45'),
(31, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-10 12:30:14'),
(32, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-10 12:38:09'),
(34, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-12 04:21:36'),
(35, 28, '::ffff:172.18.0.5', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_6 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.0 Mobile/15E148 Safari/604.1', '2026-08-12 04:52:18'),
(36, 28, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-12 04:52:30'),
(37, 26, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', '2026-08-12 04:53:30'),
(38, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-12 05:09:35'),
(39, 29, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', '2026-08-13 05:55:26'),
(40, 29, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', '2026-08-13 05:57:14'),
(41, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-13 09:43:13'),
(42, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-17 05:48:19'),
(43, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-17 06:03:29'),
(44, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-17 06:13:47'),
(45, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-17 06:28:19'),
(46, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-17 07:03:09'),
(47, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-17 08:23:20'),
(48, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (iPhone; CPU iPhone OS 26_6_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/151.0.7922.112 Mobile/15E148 Safari/604.1', '2026-08-17 13:07:36'),
(49, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-20 06:28:15'),
(50, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-20 06:28:28'),
(51, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-21 07:29:15'),
(55, 33, '::ffff:172.18.0.5', 'Mozilla/5.0 (iPhone; CPU iPhone OS 26_6_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/151.0.7922.112 Mobile/15E148 Safari/604.1', '2026-08-21 11:50:49'),
(56, 34, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-21 12:55:17'),
(57, 35, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-22 08:31:37'),
(58, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-24 05:08:29'),
(59, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-24 05:46:39'),
(60, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-24 05:47:05'),
(61, 36, '::ffff:172.18.0.5', 'Mozilla/5.0 (iPhone; CPU iPhone OS 26_5_2 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/151.0.7922.112 Mobile/15E148 Safari/604.1', '2026-08-24 07:42:42'),
(62, 37, '::ffff:172.18.0.5', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.2 Mobile/15E148 Safari/604.1', '2026-08-24 09:37:08'),
(63, 38, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Mobile Safari/537.36', '2026-08-24 09:50:22'),
(64, 39, '::ffff:172.18.0.5', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', '2026-08-24 10:20:38'),
(65, 40, '::ffff:172.18.0.5', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', '2026-08-24 10:23:44'),
(66, 40, '::ffff:172.18.0.5', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', '2026-08-24 10:24:32'),
(67, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-24 11:30:30'),
(68, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-24 11:49:30'),
(71, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-24 11:51:55'),
(73, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-24 12:26:36'),
(74, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-25 04:45:52'),
(77, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-25 04:51:37'),
(79, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-25 05:12:44'),
(80, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-25 05:18:25'),
(81, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-25 05:54:40'),
(83, 49, '::ffff:172.18.0.5', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.6 Mobile/15E148 Safari/604.1', '2026-08-25 06:47:19'),
(84, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-25 07:03:14'),
(85, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-25 07:17:31'),
(86, 50, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-25 12:26:05'),
(87, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', '2026-08-25 12:42:13'),
(88, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', '2026-08-25 12:43:55'),
(89, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', '2026-08-25 12:47:07'),
(90, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', '2026-08-25 12:47:16'),
(91, 54, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-25 15:36:20'),
(92, 55, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/30.0 Chrome/143.0.0.0 Mobile Safari/537.36', '2026-08-25 16:03:23'),
(93, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-25 16:48:54'),
(94, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-25 16:52:05'),
(95, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 04:25:29'),
(96, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 04:48:39'),
(97, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 08:04:04'),
(98, 36, '::ffff:172.18.0.5', 'Mozilla/5.0 (iPhone; CPU iPhone OS 26_5_2 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/151.0.7922.112 Mobile/15E148 Safari/604.1', '2026-08-26 09:29:43'),
(99, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 10:06:57'),
(100, 57, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 12:53:50'),
(101, 57, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 12:54:18'),
(102, 57, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 12:54:34'),
(103, 57, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-27 04:45:30'),
(104, 33, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-28 10:46:01'),
(105, 55, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/30.0 Chrome/143.0.0.0 Mobile Safari/537.36', '2026-08-28 14:34:05'),
(106, 58, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', '2026-08-28 17:05:48'),
(107, 57, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-29 08:31:02'),
(108, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-29 15:21:47'),
(109, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-30 04:38:39'),
(110, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-30 15:38:08'),
(111, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-30 16:22:06'),
(112, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-31 06:03:41'),
(113, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-31 06:15:05'),
(114, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-31 06:15:43'),
(115, 59, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-31 06:17:36'),
(116, 11, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-31 17:23:54'),
(117, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-31 17:36:32'),
(118, 60, '::ffff:172.18.0.5', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.6.1 Mobile/15E148 Safari/604.1', '2026-08-31 17:39:59'),
(119, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-09-01 03:33:29'),
(120, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-09-01 03:37:55'),
(121, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-09-01 03:40:56'),
(122, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-09-02 12:10:11'),
(123, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-03 05:22:18'),
(124, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-03 08:41:25'),
(125, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-03 09:10:40'),
(126, 49, '::ffff:172.18.0.5', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.6 Mobile/15E148 Safari/604.1', '2026-09-05 17:56:58'),
(127, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-07 07:01:56'),
(128, 51, '::ffff:172.18.0.5', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Mobile Safari/537.36', '2026-09-14 10:33:17'),
(129, 11, '::ffff:172.18.0.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', '2026-09-15 09:05:34'),
(130, 61, '223.233.72.214', 'Mozilla/5.0 (iPhone; CPU iPhone OS 26_5_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/153.0.8010.24 Mobile/15E148 Safari/604.1', '2026-09-16 18:02:15'),
(131, 11, '223.181.34.175', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', '2026-09-17 06:21:37'),
(132, 62, '223.190.81.145', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Mobile Safari/537.36', '2026-09-17 11:48:34'),
(133, 62, '223.190.81.145', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Mobile Safari/537.36', '2026-09-17 12:00:01'),
(134, 11, '223.181.33.197', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', '2026-09-18 05:12:11'),
(135, 51, '110.235.236.107', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Mobile Safari/537.36', '2026-09-29 05:33:43'),
(136, 51, '110.235.236.107', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Mobile Safari/537.36', '2026-09-29 05:34:47'),
(137, 11, '122.177.101.113', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', '2026-09-30 05:03:56'),
(138, 11, '106.219.166.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-18 16:59:41'),
(139, 11, '223.181.34.18', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-26 10:18:46'),
(140, 11, '223.181.33.95', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-17 09:44:21'),
(141, 11, '223.181.33.95', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-17 10:06:26');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(200) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `role` enum('admin','manager','member','guest') NOT NULL DEFAULT 'member',
  `category_access` enum('category_a','category_b','category_c') NOT NULL DEFAULT 'category_c',
  `admin_scope` varchar(64) DEFAULT NULL,
  `profile_image` varchar(512) DEFAULT NULL,
  `xp` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `points` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `level` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `badges` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT json_array() CHECK (json_valid(`badges`)),
  `streak` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `korea_score` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `city` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `country` varchar(100) DEFAULT 'India',
  `referral_code` varchar(50) NOT NULL,
  `referred_by` varchar(50) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `last_login` datetime DEFAULT NULL,
  `status` enum('active','suspended','pending','deleted') NOT NULL DEFAULT 'active',
  `digital_passport_id` varchar(100) GENERATED ALWAYS AS (concat('KCUBE-',lpad(`id`,8,'0'))) VIRTUAL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `username`, `email`, `phone`, `password_hash`, `google_id`, `role`, `category_access`, `admin_scope`, `profile_image`, `xp`, `points`, `level`, `badges`, `streak`, `korea_score`, `city`, `state`, `country`, `referral_code`, `referred_by`, `created_at`, `last_login`, `status`) VALUES
(6, 'korean', 'koreanshop', 'koreanshop.in@gmail.com', '9891189651', '$2b$12$Ba5ixEQT/97Vx.wWhAduleTd/4UnohjlrXbZNfZj4b4SpJbRKII72', NULL, 'member', 'category_c', NULL, NULL, 250, 250, 1, '[]', 0, 250, NULL, NULL, 'India', 'KOREANSHOPF0B641', NULL, '2026-06-30 14:41:35', NULL, 'active'),
(7, 'Tabi', 'Tabi KEC', 'tabipao996@gmail.com', NULL, '$2b$12$ivVaxKr2n0BS/xkCLMn4r.WP/XFS6DFEvD9ZRPXFalBrfzpmVkVC2', NULL, 'member', 'category_c', NULL, NULL, 340, 340, 1, '[]', 0, 340, NULL, NULL, 'India', 'TABIKECBB3D38', NULL, '2026-07-01 04:17:13', NULL, 'active'),
(9, 'Kavei', 'Kavei', 'akadumai682@gmail.com', NULL, '$2b$12$H49TL5A90v0LZEdLHEUP9uTVFCDxGWu7gElicirW41aDvQlmmfHpG', NULL, 'member', 'category_c', NULL, NULL, 385, 385, 1, '[]', 0, 385, NULL, NULL, 'India', 'KAVEIF4C55D', NULL, '2026-07-01 04:27:59', NULL, 'active'),
(11, 'K-CUBE Admin', 'admin', 'admin@kcube.local', '9810097323', '$2b$12$6iCqRAiIiov6zndYDe3cfeEsC4RweWIvpHEt1z0jCQ2LCzfXX8yCu', NULL, 'admin', 'category_c', 'super_admin', NULL, 389, 389, 1, '[]', 0, 389, 'New Delhi', 'Delhi ', 'India', 'KCUBEADMIN', NULL, '2026-07-01 10:06:10', NULL, 'active'),
(14, 'Dreambasket', 'Dreambasket', 'dreambasketsf@gmail.com', NULL, '$2b$12$crt.GGP4KgirVrqC5a15au64IumRSOYIir8.H2Wkk6DX24rQ6RVle', NULL, 'member', 'category_c', NULL, NULL, 250, 250, 1, '[]', 0, 250, NULL, NULL, 'India', 'DREAMBASKE96EF88', NULL, '2026-07-05 07:19:32', NULL, 'active'),
(26, 'Dachen Angmo', 'Dachen', 'dachenangmo2000@gmail.com', NULL, '$2b$12$Oa7AOmT.Z4jf3hFzGT.Ik.RTiCHipqYbxdCSqrxt9FKRQVg6uEkze', NULL, 'member', 'category_c', NULL, NULL, 100, 100, 1, '[]', 0, 100, NULL, NULL, 'India', 'DACHEN44F8B0', NULL, '2026-08-12 04:30:56', NULL, 'active'),
(28, 'Padma Chuskit', 'Pama', 'padmachuskit74@gmail.com', NULL, '$2b$12$cl.uYE9YgSIc2AT7iCrHFuksNcwdZ3HElVSX1wBwJRCQwKfUUlIqa', NULL, 'member', 'category_c', NULL, NULL, 100, 100, 1, '[]', 0, 100, NULL, NULL, 'India', 'PAMA6B3718', NULL, '2026-08-12 04:45:47', NULL, 'active'),
(29, 'Lokeshwari M', 'Logu', 'mlokeshwari78@gmail.com', NULL, '$2b$12$sTYlvEkjekJ.Z2eOYoJen.E/WZRcObPOfoXH21nJPd85z0aaNXxUe', NULL, 'member', 'category_c', NULL, NULL, 340, 340, 1, '[]', 0, 340, NULL, NULL, 'India', 'LOGU2C4B5D', NULL, '2026-08-13 05:54:10', NULL, 'active'),
(33, 'Thotdharsho Kasar', 'Kasar', 'thotdharshok@gmail.com', NULL, '$2b$12$a1OQ60wlvTJqdvsx5FRLr.EUX13Ygdrfx8/8qiHlg7DGM2WkRKqSa', NULL, 'member', 'category_c', NULL, NULL, 300, 300, 1, '[]', 0, 300, NULL, NULL, 'India', 'KASAR62C846', NULL, '2026-08-21 11:49:46', NULL, 'active'),
(34, 'Ashutosh', 'Ashlaughty', 'ashlaughty@gmail.com', NULL, '$2b$12$oqDZkbdjQzy8KaKFVmOOT.Y5HObs3s6.1GIyOv0jPAJ031eBMF2X6', NULL, 'member', 'category_c', NULL, NULL, 300, 300, 1, '[]', 0, 300, NULL, NULL, 'India', 'ASHLAUGHTY64CA92', NULL, '2026-08-21 12:54:21', NULL, 'active'),
(35, 'Nengneivah khongsai', 'Neng', 'khongsainengneivah597@gmail.com', NULL, '$2b$12$uHNy8Ht15JBHJpZdDXhpfOGBkwf9ClnnIouEufFpFZgRsBvGQhzTi', NULL, 'member', 'category_c', NULL, NULL, 150, 150, 1, '[]', 0, 150, NULL, NULL, 'India', 'NENG03066A', NULL, '2026-08-22 08:31:03', NULL, 'active'),
(36, 'Chinchoihoi Haokip', 'Choi Haokip', 'chinchoihoihaokip192@gmail.com', NULL, '$2b$12$NEMUvGU8YUzKVWqjFxyMHOSeVINnj67hBxPhM0p16V2Vui21rWE/G', NULL, 'member', 'category_c', NULL, NULL, 100, 100, 1, '[]', 0, 100, NULL, NULL, 'India', 'CHOIHAOKIPD9175A', NULL, '2026-08-24 07:41:30', NULL, 'active'),
(37, 'Vishal', 'Vvolcanic', 'kingkong9013006684@gmail.com', NULL, '$2b$12$odRPorumdM/kxoBQdH0TDe8c4B/lkHCuf6UpM4Q8Ghc7rYX743Rfe', NULL, 'member', 'category_c', NULL, NULL, 100, 100, 1, '[]', 0, 100, NULL, NULL, 'India', 'VVOLCANIC8B5CAA', NULL, '2026-08-24 09:32:54', NULL, 'active'),
(38, 'Ridham', 'Ridham', 'pandyaridham70@gmail.com', NULL, '$2b$12$lHtyvpft8xT71CJrqJiWYebSLkJMt7IlcpdV4S4Y6fbXAe6ahNXFK', NULL, 'member', 'category_c', NULL, NULL, 100, 100, 1, '[]', 0, 100, NULL, NULL, 'India', 'RIDHAM000940', NULL, '2026-08-24 09:48:38', NULL, 'active'),
(39, 'Warepam Albert', 'Albert', 'albertwarepam9@gmail.com', NULL, '$2b$12$SMAwiOP55VynkvStaqADluwNRyFQIb.ZH1k4Lk1lJ5ktwODJFKkvK', NULL, 'member', 'category_c', NULL, NULL, 100, 100, 1, '[]', 0, 100, NULL, NULL, 'India', 'ALBERT7541E4', NULL, '2026-08-24 10:19:40', NULL, 'active'),
(40, 'Warepam Albert', 'Alby', 'albertwarepam1@gmail.com', NULL, '$2b$12$R9FBRoXQjZJYUz9N623/meh3JGrqJPCsaW2..PnJay3XYwdCQg8RC', NULL, 'member', 'category_c', NULL, NULL, 340, 340, 1, '[]', 0, 340, NULL, NULL, 'India', 'ALBY9C5442', NULL, '2026-08-24 10:23:09', NULL, 'active'),
(49, 'Somaya Awungshi Rumthao', 'Som', 'somayarumthao93@gmail.com', '9233288140', '$2b$12$wkitGjYMyJu.ZW03QR8X3u9YzyaZRDm1gWAekJi1XkK7lPBbtDWlu', NULL, 'member', 'category_c', NULL, NULL, 300, 300, 1, '[]', 0, 300, 'Imphal', 'Manipur', 'India', 'SOM99B665', NULL, '2026-08-25 06:46:08', NULL, 'active'),
(50, 'Shruti kulkarni', 'Siyu', 'kulkarnisiyu@gmail.com', NULL, '$2b$12$Z3xoZAOJ.3t81ohN9rJY3OzdHcqICCq28eCvZC4IEc8x2Eux25pu2', NULL, 'member', 'category_c', NULL, NULL, 140, 140, 1, '[]', 0, 140, NULL, NULL, 'India', 'SIYU18C123', NULL, '2026-08-25 12:25:22', NULL, 'active'),
(51, 'Harshini', 'Haru_0', 'harshini.kx07@gmail.com', NULL, '$2b$12$G3bGbaH/R.dqWuJ25qQKdOgN.XtlLShvn4SQeMRMqOWlbzn66Dtoy', NULL, 'member', 'category_c', NULL, NULL, 330, 330, 1, '[]', 0, 330, NULL, NULL, 'India', 'HARU051F4C1', NULL, '2026-08-25 12:41:32', NULL, 'active'),
(52, 'Divya', 'divyadivyachauhan924@gmail.com', 'divyadivyachauhan924@gmail.com', NULL, '$2b$12$shGpZP6z5plb59LcvGvWLONn3uHF8lPI11o8GtZ/ypSjLwkr/BB0u', NULL, 'member', 'category_c', NULL, NULL, 0, 0, 1, '[]', 0, 0, NULL, NULL, 'India', 'DIVYADIVYABEADB5', NULL, '2026-08-25 13:07:51', NULL, 'pending'),
(53, 'Kristi Angami', 'Kristi Kennao', 'kristiangami18@icloud.com', NULL, '$2b$12$75PCbS2J6rrKHx5l29JnVOUXBliMTNXI9..0q48.SyNRjEfTzyDXO', NULL, 'member', 'category_c', NULL, NULL, 0, 0, 1, '[]', 0, 0, NULL, NULL, 'India', 'KRISTIKENN7778E6', NULL, '2026-08-25 13:27:11', NULL, 'pending'),
(54, 'PRANAV', 'Pranav.musiC', 'pranavbutale05@gmail.com', NULL, '$2b$12$PEebmdLSAkeN0Y1822wHgO46DhNhI6ueulLvSSF6WkYlnD9UQoQUW', NULL, 'member', 'category_c', NULL, NULL, 100, 100, 1, '[]', 0, 100, NULL, 'Delhi', 'India', 'PRANAVMUSIF9DBE0', NULL, '2026-08-25 15:34:53', NULL, 'active'),
(55, 'Dyuthi B', 'Dyuthi_b13', 'dyuthib13@gmail.com', '+91 8660199748', '$2b$12$i8I.l12inHhtB4w37CZY8O7DD.OxcCItlBiUYMoUVfrmkOVqKIA42', NULL, 'member', 'category_c', NULL, NULL, 350, 350, 1, '[]', 0, 350, 'banglore', 'India', 'India', 'DYUTHIB13CEDE75', NULL, '2026-08-25 16:02:50', NULL, 'active'),
(56, 'Shweta', 'Shwetakumari', 'puhalsweta9876@gmail.com', NULL, '$2b$12$JAC7lj.3zIja/wiZ4x5pbOf49WgHJvxIluhV.w6HnfbS2qjgilA/m', NULL, 'member', 'category_c', NULL, NULL, 0, 0, 1, '[]', 0, 0, NULL, 'Delhi', 'India', 'SHWETAKUMA8C6B6F', NULL, '2026-08-26 09:38:32', NULL, 'pending'),
(57, 'K-CUBE Admin', 'kcubeadm', 'kcubeadm@gmail.com', NULL, '$2b$12$RaQ/SSC97t9SCTTJRNKgB.g/0zRlJNaEOye9D6667PTtMqO49cSl.', NULL, 'admin', 'category_c', 'super_admin', NULL, 0, 0, 1, '[]', 0, 0, NULL, NULL, 'India', 'KCUBEADMCAA394', NULL, '2026-08-26 12:53:30', NULL, 'active'),
(58, 'Pushkar Solanki', 'Pushkar', 'pushkarsolanki1888@gmail.com', NULL, '$2b$12$eLDCTd21Y62cwcYG/TCdEOmgEyzEii3ybtTYSbM8ugjM.75XRMV7e', NULL, 'member', 'category_c', NULL, NULL, 100, 100, 1, '[]', 0, 100, 'New Delhi', 'Delhi', 'India', 'PUSHKARD114A8', NULL, '2026-08-28 17:03:54', NULL, 'active'),
(59, 'Izel', 'Izel_arcane_1', 'boredandtired0mg@gmail.com', NULL, '$2b$12$0lk4sADyYivTpAfNBNicQudiBudPQTpy2HNEuqVI2eEdWY5R5EBpq', NULL, 'member', 'category_c', NULL, NULL, 100, 100, 1, '[]', 0, 100, 'New Delhi', 'Delhi', 'India', 'IZELARCANEE72958', 'HARU051F4C1', '2026-08-31 06:16:23', NULL, 'active'),
(60, 'Prakriti Puri', 'ppuriii.07', 'ppuriii.07@gmail.com', '+919899523962', '$2b$12$9zN584zVv1m6AUy5Phkx2.motxvoZDZflCcgT2akLuQ.ClSPlsaZ.', NULL, 'member', 'category_c', NULL, NULL, 450, 450, 1, '[]', 0, 450, 'New Delhi', 'Delhi', 'India', 'PPURIII075BF697', NULL, '2026-08-31 17:38:57', NULL, 'active'),
(61, 'KIM G', 'malsawmkimigogoi@gmail.com', 'malsawmkimigogoi@gmail.com', '+918447123088', '$2b$12$gHNoZMrbVH3wtqClIILgxe28T66J8oKahXE0ZqrLWI2fJMRQYLpva', NULL, 'member', 'category_c', NULL, NULL, 100, 100, 1, '[]', 0, 100, NULL, NULL, 'India', 'MALSAWMKIMCA5BC0', NULL, '2026-09-16 18:01:31', NULL, 'active'),
(62, 'SANIYA FATIMA', 'saniya', 'saniyafatima7043@gmail.com', '+918448655148', '$2b$12$7jIG6gZHS0igrzyuzFt/rOWKqE7/0SscIRY9j2MabK7ls1lGt4Xk.', NULL, 'member', 'category_c', NULL, NULL, 100, 100, 1, '[]', 0, 100, NULL, NULL, 'India', 'SANIYA2748F5', NULL, '2026-09-17 11:47:07', NULL, 'active'),
(63, 'Harshita', 'Harshita', 'sharshita92052@gmail.com', '9643176983', '$2b$12$XXxyP2Wwuu027VgdIPkj4ebguKf6Z8k2g63SvKRjnRtRhoy60N0Fi', NULL, 'member', 'category_c', NULL, NULL, 0, 0, 1, '[]', 0, 0, NULL, NULL, 'India', 'HARSHITA101421', NULL, '2026-09-21 07:15:16', NULL, 'pending'),
(64, 'Harshita', 'Anita gupta', 'sonakshi00988@gmail.com', '9643176983', '$2b$12$Fw4ddjuafyk.5yrMfYtqlOQtkO5Q5FpJLgdjOZAzL3FYuX3YbSi5q', NULL, 'member', 'category_c', NULL, NULL, 0, 0, 1, '[]', 0, 0, NULL, NULL, 'India', 'ANITAGUPTA462949', NULL, '2026-09-21 07:19:08', NULL, 'pending'),
(65, 'Ainakshi Rai', 'Ainakshi Rai', 'ainakshi270@gmail.com', '+91-8303640255', '$2b$12$I7k4/YAevjgdMrVS5djOc.dKAGsnUfrBBCT0axHeszF87QNfbk.rK', NULL, 'member', 'category_c', NULL, NULL, 0, 0, 1, '[]', 0, 0, NULL, NULL, 'India', 'AINAKSHIRA69FF00', NULL, '2026-09-27 13:56:10', NULL, 'pending'),
(66, 'Yameema', 'yameemajt@gmail.com', 'yameemajt@gmail.com', '+918618164235', '$2b$12$KZR2OnivBKIAVuDagWRONe5Li7F56mIiCI4NYE4KWFFdI6TtaaZZi', NULL, 'member', 'category_c', NULL, NULL, 0, 0, 1, '[]', 0, 0, 'Sriperumbudur', 'Tamil Nadu', 'India', 'YAMEEMAJTG78660F', NULL, '2026-11-04 12:44:37', NULL, 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `user_learning_progress`
--

CREATE TABLE `user_learning_progress` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `track_id` bigint(20) UNSIGNED NOT NULL,
  `current_streak` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `best_streak` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `last_completed_at` datetime DEFAULT NULL,
  `last_session_id` bigint(20) UNSIGNED DEFAULT NULL,
  `total_sessions` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `total_correct` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `total_points` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_rewards`
--

CREATE TABLE `user_rewards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `reward_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('pending','claimed','redeemed','expired') NOT NULL DEFAULT 'pending',
  `earned_at` datetime NOT NULL DEFAULT current_timestamp(),
  `redeemed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activities`
--
ALTER TABLE `activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_activity_user` (`user_id`);

--
-- Indexes for table `admin_announcements`
--
ALTER TABLE `admin_announcements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_announcements_user` (`created_by`);

--
-- Indexes for table `admin_audit_logs`
--
ALTER TABLE `admin_audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_audit_admin` (`admin_user_id`),
  ADD KEY `idx_audit_entity` (`entity_type`,`entity_id`);

--
-- Indexes for table `admin_sent_emails`
--
ALTER TABLE `admin_sent_emails`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_admin_sent_emails_created_at` (`created_at`),
  ADD KEY `idx_admin_sent_emails_status` (`status`);

--
-- Indexes for table `auth_identities`
--
ALTER TABLE `auth_identities`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_identity_provider_user` (`provider`,`provider_user_id`),
  ADD KEY `idx_identity_user` (`user_id`);

--
-- Indexes for table `chapters`
--
ALTER TABLE `chapters`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_chapter_city` (`city`),
  ADD KEY `idx_chapter_state` (`state`),
  ADD KEY `idx_chapter_status` (`status`),
  ADD KEY `fk_chapter_leader` (`leader_id`);

--
-- Indexes for table `chapters_members`
--
ALTER TABLE `chapters_members`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_chapter_member` (`chapter_id`,`user_id`),
  ADD KEY `fk_chapter_member_user` (`user_id`);

--
-- Indexes for table `cms_blocks`
--
ALTER TABLE `cms_blocks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_cms_block_page` (`page_id`);

--
-- Indexes for table `cms_pages`
--
ALTER TABLE `cms_pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_cms_page_type` (`page_type`),
  ADD KEY `idx_cms_status` (`status`),
  ADD KEY `fk_cms_created_by` (`created_by`),
  ADD KEY `fk_cms_updated_by` (`updated_by`);

--
-- Indexes for table `content_uploads`
--
ALTER TABLE `content_uploads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_upload_user` (`user_id`),
  ADD KEY `idx_upload_status` (`status`),
  ADD KEY `idx_upload_category` (`category`),
  ADD KEY `fk_upload_reviewed_by` (`reviewed_by`);

--
-- Indexes for table `email_verification_tokens`
--
ALTER TABLE `email_verification_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_email_verification_token_hash` (`token_hash`),
  ADD KEY `idx_email_verification_user` (`user_id`);

--
-- Indexes for table `engagement_events`
--
ALTER TABLE `engagement_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_engagement_user` (`user_id`);

--
-- Indexes for table `fraud_events`
--
ALTER TABLE `fraud_events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `google_calendar_connections`
--
ALTER TABLE `google_calendar_connections`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_google_calendar` (`provider`,`calendar_id`),
  ADD KEY `fk_calendar_connection_created_by` (`created_by`);

--
-- Indexes for table `google_calendar_sync_jobs`
--
ALTER TABLE `google_calendar_sync_jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_calendar_jobs_status` (`status`,`created_at`),
  ADD KEY `fk_calendar_job_event` (`event_id`);

--
-- Indexes for table `india_pre_selection_applications`
--
ALTER TABLE `india_pre_selection_applications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_india_pre_selection_application_user` (`user_id`),
  ADD KEY `idx_india_pre_selection_application_status` (`status`);

--
-- Indexes for table `kfood_clicks`
--
ALTER TABLE `kfood_clicks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_kfood_user` (`user_id`);

--
-- Indexes for table `kfood_fulfillments`
--
ALTER TABLE `kfood_fulfillments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_kfood_fulfillment_payment_order` (`payment_order_id`),
  ADD KEY `idx_kfood_fulfillment_status` (`fulfillment_status`),
  ADD KEY `idx_kfood_fulfillment_payment_order` (`payment_order_id`);

--
-- Indexes for table `kfood_purchases`
--
ALTER TABLE `kfood_purchases`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_kfood_order` (`order_id`),
  ADD KEY `idx_kfood_purchase_user` (`user_id`),
  ADD KEY `idx_kfood_purchase_status` (`status`),
  ADD KEY `fk_kfood_purchase_reviewed_by` (`reviewed_by`);

--
-- Indexes for table `learning_course_orders`
--
ALTER TABLE `learning_course_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_learning_order_user` (`user_id`),
  ADD KEY `idx_learning_order_course` (`course_id`);

--
-- Indexes for table `lessons`
--
ALTER TABLE `lessons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `lesson_progress`
--
ALTER TABLE `lesson_progress`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_lesson_user` (`user_id`,`lesson_id`),
  ADD KEY `idx_lesson_progress_user` (`user_id`),
  ADD KEY `idx_lesson_progress_lesson` (`lesson_id`);

--
-- Indexes for table `manpower_applications`
--
ALTER TABLE `manpower_applications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_manpower_user` (`user_id`),
  ADD KEY `idx_manpower_status` (`status`);

--
-- Indexes for table `otp_requests`
--
ALTER TABLE `otp_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_otp_phone` (`phone`),
  ADD KEY `fk_otp_user` (`user_id`);

--
-- Indexes for table `petpooja_order_events`
--
ALTER TABLE `petpooja_order_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_petpooja_order` (`external_order_id`),
  ADD KEY `idx_petpooja_user` (`user_id`);

--
-- Indexes for table `platform_events`
--
ALTER TABLE `platform_events`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_platform_events_status_start` (`status`,`starts_at`),
  ADD KEY `fk_platform_event_created_by` (`created_by`);

--
-- Indexes for table `platform_event_rsvps`
--
ALTER TABLE `platform_event_rsvps`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_platform_event_user` (`event_id`,`user_id`),
  ADD KEY `idx_platform_event_rsvp_user` (`user_id`);

--
-- Indexes for table `point_transactions`
--
ALTER TABLE `point_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_point_user` (`user_id`),
  ADD KEY `idx_point_source` (`source_type`,`source_slug`),
  ADD KEY `fk_point_created_by` (`created_by`);

--
-- Indexes for table `referrals`
--
ALTER TABLE `referrals`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_referred_user` (`referred_user_id`),
  ADD KEY `idx_referrer_user` (`referrer_user_id`);

--
-- Indexes for table `rewards`
--
ALTER TABLE `rewards`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `search_history`
--
ALTER TABLE `search_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_search_history_user` (`user_id`);

--
-- Indexes for table `search_index`
--
ALTER TABLE `search_index`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_search_title` (`title`);

--
-- Indexes for table `session_logs`
--
ALTER TABLE `session_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_session_user` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `referral_code` (`referral_code`);

--
-- Indexes for table `user_learning_progress`
--
ALTER TABLE `user_learning_progress`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_learning_progress` (`user_id`,`track_id`),
  ADD KEY `idx_learning_progress_user` (`user_id`);

--
-- Indexes for table `user_rewards`
--
ALTER TABLE `user_rewards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_reward_user` (`user_id`),
  ADD KEY `idx_user_reward_reward` (`reward_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activities`
--
ALTER TABLE `activities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `admin_announcements`
--
ALTER TABLE `admin_announcements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `admin_audit_logs`
--
ALTER TABLE `admin_audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `admin_sent_emails`
--
ALTER TABLE `admin_sent_emails`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `auth_identities`
--
ALTER TABLE `auth_identities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `chapters`
--
ALTER TABLE `chapters`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `chapters_members`
--
ALTER TABLE `chapters_members`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cms_blocks`
--
ALTER TABLE `cms_blocks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `cms_pages`
--
ALTER TABLE `cms_pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `content_uploads`
--
ALTER TABLE `content_uploads`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `email_verification_tokens`
--
ALTER TABLE `email_verification_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT for table `engagement_events`
--
ALTER TABLE `engagement_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fraud_events`
--
ALTER TABLE `fraud_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `google_calendar_connections`
--
ALTER TABLE `google_calendar_connections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `google_calendar_sync_jobs`
--
ALTER TABLE `google_calendar_sync_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `india_pre_selection_applications`
--
ALTER TABLE `india_pre_selection_applications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `kfood_clicks`
--
ALTER TABLE `kfood_clicks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `kfood_fulfillments`
--
ALTER TABLE `kfood_fulfillments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kfood_purchases`
--
ALTER TABLE `kfood_purchases`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `learning_course_orders`
--
ALTER TABLE `learning_course_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lessons`
--
ALTER TABLE `lessons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `lesson_progress`
--
ALTER TABLE `lesson_progress`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `manpower_applications`
--
ALTER TABLE `manpower_applications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `otp_requests`
--
ALTER TABLE `otp_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `petpooja_order_events`
--
ALTER TABLE `petpooja_order_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `platform_events`
--
ALTER TABLE `platform_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1977;

--
-- AUTO_INCREMENT for table `platform_event_rsvps`
--
ALTER TABLE `platform_event_rsvps`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `point_transactions`
--
ALTER TABLE `point_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- AUTO_INCREMENT for table `referrals`
--
ALTER TABLE `referrals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `rewards`
--
ALTER TABLE `rewards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `search_history`
--
ALTER TABLE `search_history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `search_index`
--
ALTER TABLE `search_index`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `session_logs`
--
ALTER TABLE `session_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=142;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `user_learning_progress`
--
ALTER TABLE `user_learning_progress`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_rewards`
--
ALTER TABLE `user_rewards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activities`
--
ALTER TABLE `activities`
  ADD CONSTRAINT `fk_activity_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `admin_announcements`
--
ALTER TABLE `admin_announcements`
  ADD CONSTRAINT `fk_announcements_user` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `admin_audit_logs`
--
ALTER TABLE `admin_audit_logs`
  ADD CONSTRAINT `fk_audit_admin` FOREIGN KEY (`admin_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `auth_identities`
--
ALTER TABLE `auth_identities`
  ADD CONSTRAINT `fk_identity_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `chapters`
--
ALTER TABLE `chapters`
  ADD CONSTRAINT `fk_chapter_leader` FOREIGN KEY (`leader_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `chapters_members`
--
ALTER TABLE `chapters_members`
  ADD CONSTRAINT `fk_chapter_member_chapter` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_chapter_member_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cms_blocks`
--
ALTER TABLE `cms_blocks`
  ADD CONSTRAINT `fk_cms_block_page` FOREIGN KEY (`page_id`) REFERENCES `cms_pages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cms_pages`
--
ALTER TABLE `cms_pages`
  ADD CONSTRAINT `fk_cms_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_cms_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `content_uploads`
--
ALTER TABLE `content_uploads`
  ADD CONSTRAINT `fk_upload_reviewed_by` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_upload_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `email_verification_tokens`
--
ALTER TABLE `email_verification_tokens`
  ADD CONSTRAINT `fk_email_verification_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `engagement_events`
--
ALTER TABLE `engagement_events`
  ADD CONSTRAINT `fk_engagement_events_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `google_calendar_connections`
--
ALTER TABLE `google_calendar_connections`
  ADD CONSTRAINT `fk_calendar_connection_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `google_calendar_sync_jobs`
--
ALTER TABLE `google_calendar_sync_jobs`
  ADD CONSTRAINT `fk_calendar_job_event` FOREIGN KEY (`event_id`) REFERENCES `platform_events` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `india_pre_selection_applications`
--
ALTER TABLE `india_pre_selection_applications`
  ADD CONSTRAINT `fk_india_pre_selection_application_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `kfood_clicks`
--
ALTER TABLE `kfood_clicks`
  ADD CONSTRAINT `fk_kfood_clicks_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `kfood_purchases`
--
ALTER TABLE `kfood_purchases`
  ADD CONSTRAINT `fk_kfood_purchase_reviewed_by` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_kfood_purchase_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `learning_course_orders`
--
ALTER TABLE `learning_course_orders`
  ADD CONSTRAINT `fk_learning_course_order_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `lesson_progress`
--
ALTER TABLE `lesson_progress`
  ADD CONSTRAINT `fk_lesson_progress_lesson` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_lesson_progress_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `otp_requests`
--
ALTER TABLE `otp_requests`
  ADD CONSTRAINT `fk_otp_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `petpooja_order_events`
--
ALTER TABLE `petpooja_order_events`
  ADD CONSTRAINT `fk_petpooja_event_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `platform_events`
--
ALTER TABLE `platform_events`
  ADD CONSTRAINT `fk_platform_event_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `platform_event_rsvps`
--
ALTER TABLE `platform_event_rsvps`
  ADD CONSTRAINT `fk_platform_event_rsvp_event` FOREIGN KEY (`event_id`) REFERENCES `platform_events` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_platform_event_rsvp_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `point_transactions`
--
ALTER TABLE `point_transactions`
  ADD CONSTRAINT `fk_point_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_point_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `referrals`
--
ALTER TABLE `referrals`
  ADD CONSTRAINT `fk_referral_referred` FOREIGN KEY (`referred_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_referral_referrer` FOREIGN KEY (`referrer_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `search_history`
--
ALTER TABLE `search_history`
  ADD CONSTRAINT `fk_search_history_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `session_logs`
--
ALTER TABLE `session_logs`
  ADD CONSTRAINT `fk_session_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_rewards`
--
ALTER TABLE `user_rewards`
  ADD CONSTRAINT `fk_user_reward_reward` FOREIGN KEY (`reward_id`) REFERENCES `rewards` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_user_reward_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

