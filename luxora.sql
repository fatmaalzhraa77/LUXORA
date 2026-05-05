-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 05, 2026 at 04:25 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `luxora`
--

-- --------------------------------------------------------

--
-- Table structure for table `albums`
--

CREATE TABLE `albums` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chat_messages`
--

CREATE TABLE `chat_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `message` text NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `is_bot` tinyint(1) NOT NULL DEFAULT 0,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chat_messages`
--

INSERT INTO `chat_messages` (`id`, `user_id`, `message`, `image_url`, `is_bot`, `timestamp`, `created_at`, `updated_at`) VALUES
(3, 5, 'فثسف', NULL, 0, '2026-02-17 01:50:53', '2026-02-16 23:50:53', '2026-02-16 23:50:53'),
(4, 5, 'This is a simulated response to: فثسف', NULL, 1, '2026-02-17 01:50:53', '2026-02-16 23:50:53', '2026-02-16 23:50:53'),
(5, 5, 'للللللل', NULL, 0, '2026-02-17 23:57:19', '2026-02-17 21:57:19', '2026-02-17 21:57:19'),
(6, 5, 'This is a simulated response to: للللللل', NULL, 1, '2026-02-17 23:57:19', '2026-02-17 21:57:19', '2026-02-17 21:57:19'),
(7, 6, 'y', NULL, 0, '2026-02-18 00:37:28', '2026-02-17 22:37:28', '2026-02-17 22:37:28'),
(8, 6, 'This is a simulated response to: y', NULL, 1, '2026-02-18 00:37:28', '2026-02-17 22:37:28', '2026-02-17 22:37:28'),
(9, 5, 'تت', NULL, 0, '2026-02-18 01:18:42', '2026-02-17 23:18:42', '2026-02-17 23:18:42'),
(10, 5, 'This is a simulated response to: تت', NULL, 1, '2026-02-18 01:18:42', '2026-02-17 23:18:42', '2026-02-17 23:18:42'),
(11, 5, 'فهعهعغ', NULL, 0, '2026-03-06 19:59:55', '2026-03-06 17:59:55', '2026-03-06 17:59:55'),
(12, 5, 'This is a simulated response to: فهعهعغ', NULL, 1, '2026-03-06 19:59:55', '2026-03-06 17:59:55', '2026-03-06 17:59:55'),
(13, 5, 'قفاقفاقفاقف', NULL, 0, '2026-03-06 19:59:57', '2026-03-06 17:59:57', '2026-03-06 17:59:57'),
(14, 5, 'This is a simulated response to: قفاقفاقفاقف', NULL, 1, '2026-03-06 19:59:57', '2026-03-06 17:59:57', '2026-03-06 17:59:57'),
(15, 5, 'يبلابلابلابلاب', NULL, 0, '2026-03-06 20:00:01', '2026-03-06 18:00:01', '2026-03-06 18:00:01'),
(16, 5, 'This is a simulated response to: يبلابلابلابلاب', NULL, 1, '2026-03-06 20:00:01', '2026-03-06 18:00:01', '2026-03-06 18:00:01'),
(17, 5, 'يبفلابلابال', NULL, 0, '2026-03-06 20:00:05', '2026-03-06 18:00:05', '2026-03-06 18:00:05'),
(18, 5, 'This is a simulated response to: يبفلابلابال', NULL, 1, '2026-03-06 20:00:05', '2026-03-06 18:00:05', '2026-03-06 18:00:05'),
(19, 5, 'سيبلسلبيليبليبليبليب', NULL, 0, '2026-03-06 20:07:32', '2026-03-06 18:07:32', '2026-03-06 18:07:32'),
(20, 5, 'This is a simulated response to: سيبلسلبيليبليبليبليب', NULL, 1, '2026-03-06 20:07:32', '2026-03-06 18:07:32', '2026-03-06 18:07:32'),
(21, 4, 'dfhdfdgf', NULL, 0, '2026-03-06 21:27:05', '2026-03-06 19:27:05', '2026-03-06 19:27:05'),
(22, 4, 'This is a simulated response to: dfhdfdgf', NULL, 1, '2026-03-06 21:27:05', '2026-03-06 19:27:05', '2026-03-06 19:27:05'),
(23, 5, 'ايه يجردل', NULL, 0, '2026-04-22 22:09:18', '2026-04-22 20:09:18', '2026-04-22 20:09:18'),
(24, 5, 'This is a simulated response to: ايه يجردل', NULL, 1, '2026-04-22 22:09:18', '2026-04-22 20:09:18', '2026-04-22 20:09:18'),
(25, 5, 'fgdgdfgdfgdfgdfgdf', NULL, 0, '2026-04-22 23:55:44', '2026-04-22 21:55:44', '2026-04-22 21:55:44'),
(26, 5, 'This is a simulated response to: fgdgdfgdfgdfgdfgdf', NULL, 1, '2026-04-22 23:55:44', '2026-04-22 21:55:44', '2026-04-22 21:55:44'),
(27, 5, 'dfgdfgdfg', NULL, 0, '2026-04-22 23:55:46', '2026-04-22 21:55:46', '2026-04-22 21:55:46'),
(28, 5, 'This is a simulated response to: dfgdfgdfg', NULL, 1, '2026-04-22 23:55:46', '2026-04-22 21:55:46', '2026-04-22 21:55:46'),
(29, 5, 'dfgdfgd', NULL, 0, '2026-04-22 23:55:53', '2026-04-22 21:55:53', '2026-04-22 21:55:53'),
(30, 5, 'This is a simulated response to: dfgdfgd', NULL, 1, '2026-04-22 23:55:53', '2026-04-22 21:55:53', '2026-04-22 21:55:53'),
(31, 5, 'fgfdgdfgdf', NULL, 0, '2026-04-22 23:55:59', '2026-04-22 21:55:59', '2026-04-22 21:55:59'),
(32, 5, 'This is a simulated response to: fgfdgdfgdf', NULL, 1, '2026-04-22 23:55:59', '2026-04-22 21:55:59', '2026-04-22 21:55:59'),
(33, 5, 'fgdfgdfg', NULL, 0, '2026-04-23 00:01:34', '2026-04-22 22:01:34', '2026-04-22 22:01:34'),
(34, 5, 'This is a simulated response to: fgdfgdfg', NULL, 1, '2026-04-23 00:01:34', '2026-04-22 22:01:34', '2026-04-22 22:01:34'),
(35, 5, 'sdfsdfsdf', NULL, 0, '2026-04-23 00:01:46', '2026-04-22 22:01:46', '2026-04-22 22:01:46'),
(36, 5, 'This is a simulated response to: sdfsdfsdf', NULL, 1, '2026-04-23 00:01:46', '2026-04-22 22:01:46', '2026-04-22 22:01:46'),
(37, 5, 'sfdgsgfdsgdf', NULL, 0, '2026-04-23 00:36:58', '2026-04-22 22:36:58', '2026-04-22 22:36:58'),
(38, 5, 'This is a simulated response to: sfdgsgfdsgdf', NULL, 1, '2026-04-23 00:36:58', '2026-04-22 22:36:58', '2026-04-22 22:36:58'),
(39, 5, 'sdfsdfsd', NULL, 0, '2026-05-02 20:50:02', '2026-05-02 17:50:02', '2026-05-02 17:50:02'),
(40, 5, 'This is a simulated response to: sdfsdfsd', NULL, 1, '2026-05-02 20:50:02', '2026-05-02 17:50:02', '2026-05-02 17:50:02');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `favorites`
--

CREATE TABLE `favorites` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `landmark_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `favorites`
--

INSERT INTO `favorites` (`id`, `user_id`, `landmark_id`, `created_at`, `updated_at`) VALUES
(14, 6, 4, '2026-02-17 22:37:51', '2026-02-17 22:37:51'),
(18, 5, 4, '2026-03-06 18:34:42', '2026-03-06 18:34:42'),
(19, 5, 5, '2026-03-06 18:42:23', '2026-03-06 18:42:23');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `landmarks`
--

CREATE TABLE `landmarks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `landmarks`
--

INSERT INTO `landmarks` (`id`, `name`, `description`, `location`, `latitude`, `longitude`, `image_url`, `created_at`, `updated_at`) VALUES
(4, 'Hatshepsut Temple', 'The Mortuary Temple of Hatshepsut is a mortuary temple built for the Eighteenth Dynasty pharaoh Hatshepsut. Located beneath the cliffs at Deir el-Bahari, it is one of the most architecturally unique temples in Egypt.', 'Deir el-Bahari, Luxor', 25.73820000, 32.60660000, 'https://images.unsplash.com/photo-1553913861-c0fddf2619ee?q=80&w=600', '2026-02-16 22:18:04', '2026-04-22 20:33:16'),
(5, 'Colossi of Memnon', 'The Colossi of Memnon are two massive stone statues of Pharaoh Amenhotep III, which have stood in the Theban Necropolis since 1350 BCE. Each statue is about 18 meters tall and weighs 720 tonnes.', 'West Bank, Luxor', 25.72060000, 32.61050000, 'https://images.unsplash.com/photo-1539650116574-8efeb43e2750?q=80&w=600', '2026-02-16 22:18:04', '2026-02-16 23:39:34'),
(6, 'Great Pyramids of Giza', 'The Great Pyramid of Giza is the oldest and largest of the three pyramids in the Giza pyramid complex. It is the oldest of the Seven Wonders of the Ancient World and the only one to remain largely intact.', 'Giza, Cairo', 29.97920000, 31.13420000, 'https://images.unsplash.com/photo-1572252009286-268acec5ca0a?q=80&w=600', '2026-02-16 22:18:04', '2026-02-16 23:39:34'),
(12, 'test', 'testetestetetasd a dfsdf sdfs fsd sd sdsdf sdf', NULL, 33.00000000, 44.00000000, '/storage/landmarks/KGvOzq4Ji7pmb7L1aXdVzS0dDS8vtyKBBNCfzQod.jpg', '2026-05-04 19:22:01', '2026-05-04 19:22:34');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_02_16_224029_create_landmarks_table', 1),
(5, '2026_02_16_224035_create_translations_table', 1),
(6, '2026_02_16_224037_create_albums_table', 1),
(7, '2026_02_16_224041_create_chat_messages_table', 1),
(8, '2026_02_16_224842_create_personal_access_tokens_table', 1),
(9, '2026_02_17_002019_create_favorites_table', 2),
(10, '2026_02_17_100000_add_role_to_users_table', 3),
(11, '2026_02_18_132000_alter_image_url_column_on_translations_table', 4),
(12, '2026_04_10_000001_add_avatar_to_users_table', 5),
(13, '2026_04_22_233040_add_image_url_to_chat_messages_table', 6);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('mostafarashidy.infosec@gmail.com', '885930', '2026-05-02 17:48:36');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(4, 'App\\Models\\User', 6, 'auth_token', '1f747ea52337643ce6fd719e5e95519ea48b731949c8f5dc5338babc18385978', '[\"*\"]', '2026-02-17 23:30:38', NULL, '2026-02-17 22:32:54', '2026-02-17 23:30:38'),
(24, 'App\\Models\\User', 12, 'auth_token', 'b1393ca82e374ae167789b23cd70aa933bc019ab878f287b9f5dca1b86b43e7c', '[\"*\"]', NULL, NULL, '2026-04-17 21:07:31', '2026-04-17 21:07:31'),
(27, 'App\\Models\\User', 5, 'auth_token', 'f403fb5ab68145a6ef68e839e15af5f28300d650c88c826376ee7e69fc421ea3', '[\"*\"]', NULL, NULL, '2026-04-17 21:57:34', '2026-04-17 21:57:34'),
(28, 'App\\Models\\User', 5, 'auth_token', 'b14788c96e1fdfe9086fb570325de0073020b02769ac4296070bfc2634255c32', '[\"*\"]', '2026-04-17 21:57:59', NULL, '2026-04-17 21:57:57', '2026-04-17 21:57:59'),
(30, 'App\\Models\\User', 5, 'auth_token', '83e219d5808a8c65f7b6a2557cadc328a6d43658e3171057b7a53b2f954bc1e9', '[\"*\"]', '2026-04-22 22:08:53', NULL, '2026-04-22 20:06:18', '2026-04-22 22:08:53'),
(35, 'App\\Models\\User', 5, 'auth_token', '2323403d13feacb0d8cf9d5b036cb31071956b09ad94a933d0ae6a57c78d677b', '[\"*\"]', '2026-04-22 23:26:16', NULL, '2026-04-22 22:19:16', '2026-04-22 23:26:16'),
(36, 'App\\Models\\User', 5, 'auth_token', '59724ae65dca8f3b6324f13af09aa344dc370fb178885e21fd0252637122d986', '[\"*\"]', '2026-04-22 23:26:50', NULL, '2026-04-22 22:49:27', '2026-04-22 23:26:50'),
(42, 'App\\Models\\User', 12, 'auth_token', '4842629fc97bff109dca864dc607fcaedc9b5fe2ae6c4d59d241f088d764c0e5', '[\"*\"]', '2026-05-04 14:10:08', NULL, '2026-05-04 14:06:00', '2026-05-04 14:10:08'),
(43, 'App\\Models\\User', 12, 'auth_token', '958caf3f943cd6e6da81a9776e94dceef30d5324ff178ce12a4bf6350367e1ec', '[\"*\"]', '2026-05-04 14:13:55', NULL, '2026-05-04 14:11:07', '2026-05-04 14:13:55'),
(46, 'App\\Models\\User', 5, 'auth_token', 'ea3e4c93cb86200fb587817148f6a14d0effc5ce612fc002f45f5fb276704828', '[\"*\"]', '2026-05-04 19:22:34', NULL, '2026-05-04 14:20:51', '2026-05-04 19:22:34'),
(47, 'App\\Models\\User', 5, 'auth_token', '3f9da5c91d80021820239bf351f4c2a6e4a714aa30992a18c0c59fd9926f1f42', '[\"*\"]', '2026-05-04 20:35:27', NULL, '2026-05-04 20:34:59', '2026-05-04 20:35:27'),
(48, 'App\\Models\\User', 5, 'auth_token', '1032a5c83a9b6ecb1d0df13c55cdfb4d159a0061e8457398287284c03127eb8c', '[\"*\"]', '2026-05-04 20:42:29', NULL, '2026-05-04 20:42:19', '2026-05-04 20:42:29'),
(49, 'App\\Models\\User', 5, 'auth_token', '10f4f62c137794ea067e105813e555d580fbf3ecbe66de332d9a1e4ebfedc062', '[\"*\"]', '2026-05-04 20:46:40', NULL, '2026-05-04 20:45:39', '2026-05-04 20:46:40'),
(50, 'App\\Models\\User', 5, 'auth_token', '323a3b839c41dc684dc4066d0e0dc5a74a854d17e8489404f980c40407718b9c', '[\"*\"]', '2026-05-04 20:49:43', NULL, '2026-05-04 20:49:10', '2026-05-04 20:49:43'),
(51, 'App\\Models\\User', 5, 'auth_token', '684770bb0b57e38c83ec97b7923200cddbaea5c4c9bfba67d8cefa9333013fcb', '[\"*\"]', '2026-05-04 20:54:33', NULL, '2026-05-04 20:53:38', '2026-05-04 20:54:33'),
(52, 'App\\Models\\User', 5, 'auth_token', '8dcc5f048606f506d6cc62f95fe24ce4c008c6cce79c6aea57359f4cc447e570', '[\"*\"]', '2026-05-04 20:59:23', NULL, '2026-05-04 20:58:49', '2026-05-04 20:59:23'),
(53, 'App\\Models\\User', 5, 'auth_token', '6c86d402a146ac818930fb1400ec32032f7bd14f13f69080755a30f362747388', '[\"*\"]', '2026-05-04 21:07:14', NULL, '2026-05-04 21:03:56', '2026-05-04 21:07:14'),
(54, 'App\\Models\\User', 5, 'auth_token', 'b3f1c2dafdb059b6d97a1dded65b5ab62b299f4f55931f0a3f1f5b76782943e9', '[\"*\"]', '2026-05-04 21:12:11', NULL, '2026-05-04 21:12:04', '2026-05-04 21:12:11'),
(55, 'App\\Models\\User', 5, 'auth_token', '680fb05060e4c5c1e2aaa6301db3cfe8ae18bbea0542eeefbd715ee8937e4f41', '[\"*\"]', '2026-05-04 21:19:09', NULL, '2026-05-04 21:18:00', '2026-05-04 21:19:09'),
(56, 'App\\Models\\User', 5, 'auth_token', '9a046a8252a506286c460e7b7024c4f426d292de822532ff875d0971799aa0c4', '[\"*\"]', '2026-05-04 21:28:28', NULL, '2026-05-04 21:28:27', '2026-05-04 21:28:28'),
(57, 'App\\Models\\User', 5, 'auth_token', 'bfff52756ac5f141d39c23474e2ddacd2e20041afae8365c3c086e43bbd4018c', '[\"*\"]', '2026-05-04 21:35:32', NULL, '2026-05-04 21:34:16', '2026-05-04 21:35:32'),
(58, 'App\\Models\\User', 5, 'auth_token', '1e3e46253b1e3c02c8c17f5884b90d357d10db07055ae5b613d56279185c4d55', '[\"*\"]', '2026-05-04 22:22:54', NULL, '2026-05-04 21:39:13', '2026-05-04 22:22:54'),
(59, 'App\\Models\\User', 5, 'auth_token', '4f01d8481b80bc26e68b0b671a1275350986a578042698a6a7e124dca0a085d5', '[\"*\"]', '2026-05-04 22:33:30', NULL, '2026-05-04 22:32:48', '2026-05-04 22:33:30'),
(61, 'App\\Models\\User', 5, 'auth_token', '376e30294bd792de0920fe7925ba454ce4c07207fed589d3a6ab8a8d817a5aa6', '[\"*\"]', '2026-05-04 22:44:51', NULL, '2026-05-04 22:37:38', '2026-05-04 22:44:51'),
(62, 'App\\Models\\User', 5, 'auth_token', '36d371030ac6b55f5137feb7f228d65da21aae3a82faadc4402b4edaad97a20e', '[\"*\"]', '2026-05-04 22:53:55', NULL, '2026-05-04 22:53:51', '2026-05-04 22:53:55'),
(63, 'App\\Models\\User', 5, 'auth_token', '22d6831b08335c854160408d807919e00d862339995ea3c78925b396326374ff', '[\"*\"]', '2026-05-04 23:07:41', NULL, '2026-05-04 23:07:06', '2026-05-04 23:07:41'),
(65, 'App\\Models\\User', 5, 'auth_token', 'e6078211cfb7dfc3b05c6958d29028a6801ad8210b92c74dfba912902ee8ce8a', '[\"*\"]', '2026-05-04 23:18:04', NULL, '2026-05-04 23:17:14', '2026-05-04 23:18:04'),
(66, 'App\\Models\\User', 5, 'auth_token', '4687339d69e7c27f22d6b55b44209a31bee03a6632627e0672ad9f2615eed8a4', '[\"*\"]', '2026-05-04 23:19:57', NULL, '2026-05-04 23:19:41', '2026-05-04 23:19:57');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('ABrXYGwxSaarzcpXDbOqgBC33sFOo2rPnkSOl5i9', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoicTVSMklLSG5Jb3RTeE50UGhFQ25EcGxFQ091ZnZaNVBjbGdFaTJwYSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1771285522),
('AIR1QJcASimVCEUR6UD18sl7xc5i3mWLkt6Q2RcL', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3ZWclBKWVZ6WnVuRk5CWVY5YU93M3FZQVdZejU0QUFlejdFUlVvZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1771368023),
('b24MYUlFQ78tev9x9hFUIaYEuH6BhdqukeccM1X8', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiMURacE05cEYwcWRwYzRJd3VMWXNpc3pzTUZSOWhhODMwMlZzb21rbyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1771285611),
('EY8M1IViDPYoSBbd9jX3IrwtS04liT6nqA8qENos', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibVJGcU82QTlrMHdGTVQ5SXdVNk5pODFzcnNGZEluWWZmMU82OVFoVSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1771284813),
('HaogSN672mAPqX4Y5vMfbXGRnuv4hrJ1d0IoX12z', NULL, '127.0.0.1', 'PostmanRuntime/7.51.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGxXMmhtQnRTWTFpcGhxWTUxMkxuelg5SE5wNG9udHR5OEZURjAyQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1776467595),
('rXtcVKOlWj8p2P8kuT1PkSmZN5Un4MYUWhq8mPLu', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoidWJ5WnRlU25mbGpqdHNLa1JyajdmazUzNmlWYndZQVZpSHk1aWZSZCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1771285726),
('SRvX0XPk5LamU932kMZ2HzxtHuPGLmf1q4KBONFt', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibXV5bUJaVnRzNGhPNTBaZ0V1eVFmNXlmSTcybjBSQ0QwUnc1Qk1rUCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1771285326),
('VzfUcVFcYBYYc1a1M6ajjAugrfGM4ETgunMhlXlx', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiYmtZUkt6d3hUNmdTNTR1VnJwOWlOVU9kaEdzMWZkTHhnZjRudlU0TiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1771285947),
('YkBaTSqucveKI5PnIobPEoyTGW56tEb4PW9spDfX', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibnZKcGpTS1YwWDM0UlpNYWxFV1l6QjZnUHNUUkFjbDYzdWczZDBlaiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1771285357);

-- --------------------------------------------------------

--
-- Table structure for table `translations`
--

CREATE TABLE `translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `image_url` longtext DEFAULT NULL,
  `translated_text` text NOT NULL,
  `original_text` text DEFAULT NULL,
  `confidence_score` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `translations`
--

INSERT INTO `translations` (`id`, `user_id`, `image_url`, `translated_text`, `original_text`, `confidence_score`, `created_at`, `updated_at`) VALUES
(11, 4, 'http://localhost:8000/storage/translations/qttF3SoHVIbLbeNndVWsxUCS3MlwyLHQSFdmnkwB.png', 'An offering which the king gives to Amun-Ra, lord of the thrones of the Two Lands.', 'Htp di nsw in Imn-Ra nb nswt tAwy', 0.91, '2026-03-06 19:24:27', '2026-03-06 19:24:27'),
(13, 5, 'http://10.0.2.2:8000/storage/translations/C4XOuVFVqWcQKtxpSGerWlDWdV6ccejfmPNXN4lJ.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-04-22 19:59:08', '2026-04-22 19:59:08'),
(14, 5, 'http://10.0.2.2:8000/storage/translations/hd5jUKCv6V3bLONeJU2w3DKZSpWvNTv6LAKQymYb.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-04-22 22:02:47', '2026-04-22 22:02:47'),
(15, 5, 'http://10.0.2.2:8000/storage/translations/EA5u6FLyDggSha3De3s0tw7lIrwxeDxoGNvKB3bK.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-04-22 22:37:37', '2026-04-22 22:37:37'),
(16, 5, 'http://10.0.2.2:8000/storage/translations/Tn0qaP2bhnZ5sRtHnyQqNNI6rlsBpxw90DwUFBNb.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-04-22 23:25:14', '2026-04-22 23:25:14'),
(17, 5, 'http://10.0.2.2:8000/storage/translations/nwHRNqdJwHKl4o1fwDbfiGffnBWKpVNMDJgYT7HC.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-05-04 20:35:28', '2026-05-04 20:35:28'),
(18, 5, 'http://10.0.2.2:8000/storage/translations/FKt9Ki0LUEjBRBnFHvUjDzyYewO0N8PFqOsJDsz8.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-05-04 20:42:29', '2026-05-04 20:42:29'),
(19, 5, 'http://10.0.2.2:8000/storage/translations/weJm93BRtA3Ar80X0ewx1AKzndkqq6C08SnPCfWC.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-05-04 20:45:48', '2026-05-04 20:45:48'),
(20, 5, 'http://10.0.2.2:8000/storage/translations/ncb3MkccdhuLGxsHb2z16tWRxYxMPdUOiVC0SAsa.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-05-04 20:46:40', '2026-05-04 20:46:40'),
(21, 5, 'http://10.0.2.2:8000/storage/translations/LsmNhfPQI8zATfXg8MdMVWIzU4KnvqwSnAJGqxFZ.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-05-04 20:49:16', '2026-05-04 20:49:16'),
(22, 5, 'http://10.0.2.2:8000/storage/translations/mMccxMHq06zmEeAhhMZt5GOHhXEsdWArJo3gQYQr.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-05-04 20:53:54', '2026-05-04 20:53:54'),
(23, 5, 'http://10.0.2.2:8000/storage/translations/vS6OqCcPWsNGTwKx9MGuAZprjtwRYsV2mvnA99He.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-05-04 20:59:09', '2026-05-04 20:59:09'),
(24, 5, 'http://10.0.2.2:8000/storage/translations/NSQXdmWAEvd3LS0rnlRS3mMc7h21Kee7E5h7UWv8.jpg', 'يبدو أن هذا نقش مصري قديم يصف تقدمة لإله في المعبد. يشير النص غالبًا إلى البركة والحماية والازدهار.', 'Source ancient text image scan.', NULL, '2026-05-04 20:59:15', '2026-05-04 20:59:15'),
(25, 5, 'http://10.0.2.2:8000/storage/translations/IoV5IDSiH3rXHTogeBtviXqW62XzhiCwl5r9u2Ty.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-05-04 20:59:23', '2026-05-04 20:59:23'),
(26, 5, 'http://10.0.2.2:8000/storage/translations/YuVAefYzMusMLMmCsBNm2wl8SFCZVISiFN81mW7J.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-05-04 21:04:02', '2026-05-04 21:04:02'),
(27, 5, 'http://10.0.2.2:8000/storage/translations/NLbTjWB0XUVIp2gwD5BrBsRqd2Nz0U5u83MBWK2z.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-05-04 21:04:20', '2026-05-04 21:04:20'),
(28, 5, 'http://10.0.2.2:8000/storage/translations/97wn7MbjIA4lXqdhIcOXrwTSayz8YtejM28vZ9L4.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-05-04 21:07:14', '2026-05-04 21:07:14'),
(29, 5, 'http://10.0.2.2:8000/storage/translations/ci2pVMvOgznBaqRSy1X1pLbF1g1c1Lka8STjz6AS.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-05-04 21:12:11', '2026-05-04 21:12:11'),
(30, 5, 'http://10.0.2.2:8000/storage/translations/YluobG6rubMqqqorqhNaq6ziVFpow6JKWXYX0uHb.jpg', 'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.', 'Source ancient text image scan.', NULL, '2026-05-04 21:18:12', '2026-05-04 21:18:12'),
(31, 5, 'http://10.0.2.2:8000/storage/translations/URf90PglMvICNRYhjfotZHNRLCYlvLwIqHw5Esaw.jpg', 'In these reliefs, Alexander the Great is depicted performing sacred rites before Amun-Ra, often in his ithyphallic form as Amun-Min. Alexander is typically shown offering incense, flowers, or libations, dressed in the traditional Egyptian royal regalia to symbolize his status as the (Son of Amun.) The deity stands as the recipient of these gifts, characterized by his tall double-plumed crown and a raised arm holding a flail. This interaction serves as a visual bridge between Macedonian rule and Egyptian religious tradition, portraying the foreign conqueror as a pious protector of the ancient faith.', 'Scan in English', 0, '2026-05-04 22:33:05', '2026-05-04 22:33:05'),
(32, 5, 'http://10.0.2.2:8000/storage/translations/7Km0djUx7qLwcpVr2I3byWW3u1BU7Pn2OSp7YRqa.jpg', 'In these reliefs, Alexander the Great is depicted performing sacred rites before Amun-Ra, often in his ithyphallic form as Amun-Min. Alexander is typically shown offering incense, flowers, or libations, dressed in the traditional Egyptian royal regalia to symbolize his status as the (Son of Amun.) The deity stands as the recipient of these gifts, characterized by his tall double-plumed crown and a raised arm holding a flail. This interaction serves as a visual bridge between Macedonian rule and Egyptian religious tradition, portraying the foreign conqueror as a pious protector of the ancient faith.', 'Scan in English', 0, '2026-05-04 22:36:47', '2026-05-04 22:36:47'),
(33, 5, 'http://10.0.2.2:8000/storage/translations/hB4wdOOVL2rszwuDDTEx8BQCwQnMoTiY8iLIX0Pt.jpg', 'The Sons of Ramesses scene is a grand, repetitive composition typically found on the exterior walls or pylons of temples like Luxor or the Ramesseum. It depicts a long procession of the Pharaoh\'s many sons, arranged in a strict, linear hierarchy based on their birth order. Each prince is shown in a standardized (walking) profile, wearing the Side-lock of Youth (a thick braid on the side of a shaven head) and holding a ceremonial fan or a scepter. Despite the uniform appearance of their bodies, each figure is individualized by a unique hieroglyphic inscription above or beside them, identifying them by name and title, such as the famous Prince Khaemwaset.', 'Scan in English', 0, '2026-05-04 22:37:04', '2026-05-04 22:37:04'),
(34, 5, 'http://10.0.2.2:8000/storage/translations/FhSyUz0OqGhVdgJ7AmXe4kO3ycoxhVRczv5UmmJZ.jpg', 'In these reliefs, Alexander the Great is depicted performing sacred rites before Amun-Ra, often in his ithyphallic form as Amun-Min. Alexander is typically shown offering incense, flowers, or libations, dressed in the traditional Egyptian royal regalia to symbolize his status as the (Son of Amun.) The deity stands as the recipient of these gifts, characterized by his tall double-plumed crown and a raised arm holding a flail. This interaction serves as a visual bridge between Macedonian rule and Egyptian religious tradition, portraying the foreign conqueror as a pious protector of the ancient faith.', 'Scan in English', 0, '2026-05-04 23:07:28', '2026-05-04 23:07:28'),
(35, 5, 'http://10.0.2.2:8000/storage/translations/3IMAUcuYRASy1WxN9Rc7HI4EK2Zmr903z3hgYPtJ.jpg', 'In these reliefs, Alexander the Great is depicted performing sacred rites before Amun-Ra, often in his ithyphallic form as Amun-Min. Alexander is typically shown offering incense, flowers, or libations, dressed in the traditional Egyptian royal regalia to symbolize his status as the (Son of Amun.) The deity stands as the recipient of these gifts, characterized by his tall double-plumed crown and a raised arm holding a flail. This interaction serves as a visual bridge between Macedonian rule and Egyptian religious tradition, portraying the foreign conqueror as a pious protector of the ancient faith.', 'Scan in English', 0, '2026-05-04 23:07:34', '2026-05-04 23:07:34'),
(36, 5, 'http://10.0.2.2:8000/storage/translations/vnrjHwnoxveKfkB51eBmheW4ukwbOtedq6qQi2Eo.jpg', 'في هذه النقوش، يُصور الإسكندر العظيم يؤدي الطقوس المقدسة أمام آمون-را، غالبًا في شكله الجسدي كآمون-مين. عادةً ما يُصور الإسكندر يقدم البخور أو الأزهار أو السكائب، مرتديًا الزي الملكي المصري التقليدي ليرمز إلى مركزه ك(ابن آمون). يقف الإله كمستقبل لهذه الهدايا، يتميز بتبوته الطويل ذي الرطوبتين المزدوجة وذراع مرتفع يحمل المضرب. يخدم هذا التفاعل كجسر بصري بين الحكم المقدوني والتقاليد الدينية المصرية، يصور الغازي الأجنبي كحامي توقد للديانة القديمة.', 'Scan in Arabic', 0, '2026-05-04 23:07:41', '2026-05-04 23:07:41'),
(37, 5, 'http://10.0.2.2:8000/storage/translations/eewvS6D0em1N0EvfJpY8mOjB4KVMtgWNl3NmthgT.jpg', 'The Sons of Ramesses scene is a grand, repetitive composition typically found on the exterior walls or pylons of temples like Luxor or the Ramesseum. It depicts a long procession of the Pharaoh\'s many sons, arranged in a strict, linear hierarchy based on their birth order. Each prince is shown in a standardized (walking) profile, wearing the Side-lock of Youth (a thick braid on the side of a shaven head) and holding a ceremonial fan or a scepter. Despite the uniform appearance of their bodies, each figure is individualized by a unique hieroglyphic inscription above or beside them, identifying them by name and title, such as the famous Prince Khaemwaset.', 'Scan in English', 0, '2026-05-04 23:14:31', '2026-05-04 23:14:31'),
(38, 5, 'http://10.0.2.2:8000/storage/translations/hnPtj6STMD6fYM5BmFwkjvnoB5yTJ4qqKmgKME74.jpg', 'In these reliefs, Alexander the Great is depicted performing sacred rites before Amun-Ra, often in his ithyphallic form as Amun-Min. Alexander is typically shown offering incense, flowers, or libations, dressed in the traditional Egyptian royal regalia to symbolize his status as the (Son of Amun.) The deity stands as the recipient of these gifts, characterized by his tall double-plumed crown and a raised arm holding a flail. This interaction serves as a visual bridge between Macedonian rule and Egyptian religious tradition, portraying the foreign conqueror as a pious protector of the ancient faith.', 'Scan in English', 0, '2026-05-04 23:15:26', '2026-05-04 23:15:26'),
(39, 5, 'http://10.0.2.2:8000/storage/translations/Bva0et4rGikVmPH8p0DTE8vNp8v4mZ9a7GfUOIWL.jpg', 'The Sons of Ramesses scene is a grand, repetitive composition typically found on the exterior walls or pylons of temples like Luxor or the Ramesseum. It depicts a long procession of the Pharaoh\'s many sons, arranged in a strict, linear hierarchy based on their birth order. Each prince is shown in a standardized (walking) profile, wearing the Side-lock of Youth (a thick braid on the side of a shaven head) and holding a ceremonial fan or a scepter. Despite the uniform appearance of their bodies, each figure is individualized by a unique hieroglyphic inscription above or beside them, identifying them by name and title, such as the famous Prince Khaemwaset.', 'Scan in English', 0, '2026-05-04 23:16:03', '2026-05-04 23:16:03'),
(40, 5, 'http://10.0.2.2:8000/storage/translations/mH3SVq6zlpTkoSBCdNXt9LJYbK0FxjCklJ5ITTJn.jpg', 'مشهد أبناء رمسيس هو تركيب عظيم ومتكرر يوجد عادةً على الجدران الخارجية أو الأعمدة للمعابد مثل الأقصر أو الرمسية. يصور موكب طويل لأبناء الفرعون العددين، مرتبين في هرمية خطية صارمة بناءً على ترتيب ولادتهم. يُصور كل أمير في مظهر جانبي (مشي) موحد، يرتدي قفل الشعر الجانبي للشباب (ضفيرة سميكة على جانب الرأس المحلوق) ويمسك مروحة طقسية أو صولجان. على الرغم من المظهر الموحد لأجسادهم، يتم تخصيص كل شخص بنقش هيروغليفي فريد فوقه أو بجانبه، يحددهم بالاسم واللقب، مثل الأمير الشهير خمواس.', 'Scan in Arabic', 0, '2026-05-04 23:16:36', '2026-05-04 23:16:36');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'user',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `nationality` varchar(100) DEFAULT NULL,
  `avatar` varchar(2048) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `role`, `email_verified_at`, `password`, `nationality`, `avatar`, `remember_token`, `created_at`, `updated_at`) VALUES
(4, 'Admin', 'admin@luxora.com', 'admin', NULL, '$2y$12$A9wVYc0BWvaVz44IVSyUQeeKAEfrwGSc2Or9C81vO4yYlmVeo2pFG', 'Egypt', 'avatars/xBxNRV6KDqdszW0BvZgNLIFeVI2IaZCyqFLiFzMK.jpg', NULL, '2026-02-16 23:39:34', '2026-04-10 19:46:22'),
(5, 'r4sh1dy', 'r4sh1dy@luxora.com', 'admin', NULL, '$2y$12$AKkTpCum/RNs4solxeyZveNMKNocUanbk7RGkvlTRg2Ig4mrVV7Su', 'Egyptian', 'avatars/kFfkY6mh5rdaRxvRLpZcHkb0DauazRKrlcJrk4oZ.jpg', 'nXkGe6Fwzrurzg6INIoyxi72tG4l1W12RjSZr3dlYK0YvPxcTcQjCue8bvKm', '2026-02-16 23:49:42', '2026-04-22 22:08:14'),
(6, 'test user', 'test@test.com', 'user', NULL, '$2y$12$nR/CI5tff5k3RbURUbwD6eX9h9KJMYks7UJsVGkP1GOp62ZIWlNvS', 'Egypt', NULL, NULL, '2026-02-17 22:31:43', '2026-02-17 22:32:51'),
(9, 'TTT', 'user@test.com', 'user', NULL, '$2y$12$9OwrU1swlpNn9uFB44vq0.sRjX3bSd1VBAfgi3BoKAwz4mMMa/uJ6', 'France', NULL, NULL, '2026-04-10 20:59:47', '2026-04-10 20:59:47'),
(12, 'tester', 'tester@sys.com', 'user', NULL, '$2y$12$xxct4gPbkGuzo.6AlH7WNOwLkcd8sYZGsVRigh4hyv3qo/2RPkxF6', NULL, NULL, NULL, '2026-04-17 21:07:31', '2026-04-17 21:07:31'),
(13, 'John Doe', 'john@example.com', 'user', NULL, '$2y$12$hSeQqySD2V/Q.vUZal0ele0UqCsB1vqMVmVeaqJ8Du4wmZ/EQnxou', 'Egyptian', NULL, '7szn3o9XB4aoPCCPSyqb3686PE3oqnauDG82TLequqHllCLh02wzOaMyIopC', '2026-04-17 21:08:21', '2026-05-04 14:21:05'),
(14, 'Mostafa Rashidy', 'mostafarashidy.infosec@gmail.com', 'admin', NULL, '$2y$12$YlKH8vyZVObwKdLhXiEaUO0G./1NPt95AJAfaoQe2GjqAFoKBEj/a', 'Egyptian', NULL, NULL, '2026-05-02 15:44:29', '2026-05-02 16:31:14');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `albums`
--
ALTER TABLE `albums`
  ADD PRIMARY KEY (`id`),
  ADD KEY `albums_user_id_foreign` (`user_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `chat_messages`
--
ALTER TABLE `chat_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chat_messages_user_id_foreign` (`user_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `favorites_user_id_landmark_id_unique` (`user_id`,`landmark_id`),
  ADD KEY `favorites_landmark_id_foreign` (`landmark_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `landmarks`
--
ALTER TABLE `landmarks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `translations`
--
ALTER TABLE `translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `translations_user_id_foreign` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `albums`
--
ALTER TABLE `albums`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `chat_messages`
--
ALTER TABLE `chat_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `favorites`
--
ALTER TABLE `favorites`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `landmarks`
--
ALTER TABLE `landmarks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `translations`
--
ALTER TABLE `translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `albums`
--
ALTER TABLE `albums`
  ADD CONSTRAINT `albums_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `chat_messages`
--
ALTER TABLE `chat_messages`
  ADD CONSTRAINT `chat_messages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_landmark_id_foreign` FOREIGN KEY (`landmark_id`) REFERENCES `landmarks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `favorites_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `translations`
--
ALTER TABLE `translations`
  ADD CONSTRAINT `translations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
