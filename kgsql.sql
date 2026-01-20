-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Jan 13, 2026 at 02:50 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kg`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `admin_id` int(10) UNSIGNED NOT NULL,
  `admin_name` varchar(255) NOT NULL,
  `admin_email` varchar(255) NOT NULL,
  `admin_phone` varchar(11) NOT NULL,
  `admin_username` varchar(255) NOT NULL,
  `admin_password` varchar(255) NOT NULL,
  `creator_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`admin_id`, `admin_name`, `admin_email`, `admin_phone`, `admin_username`, `admin_password`, `creator_id`, `created_at`) VALUES
(1, 'Admin Demo', 'admin@demo.com', '0123456789', 'admin', 'admin123', NULL, '2025-12-17 09:17:04'),
(2, 'ali', 'ali@gmail.com', '01234567890', 'ali', '$2y$10$TTXWQK30DUWjg09NsXRfpujstmNMlslaedCa8fBIOHp3D7M7CNxO.', NULL, '2025-12-16 17:21:47');

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `announcement_id` int(10) UNSIGNED NOT NULL,
  `admin_id` int(10) UNSIGNED NOT NULL,
  `announcement_title` varchar(255) NOT NULL,
  `announcement_content` text NOT NULL,
  `announcement_category` enum('training','marketplace','system','community','promotion') NOT NULL,
  `target_group` enum('all','sellers','buyers','admin') NOT NULL,
  `status` enum('active','expired','archived','draft') DEFAULT 'active',
  `is_important` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `expiry_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`announcement_id`, `admin_id`, `announcement_title`, `announcement_content`, `announcement_category`, `target_group`, `status`, `is_important`, `created_at`, `updated_at`, `expiry_date`) VALUES
(2, 1, 'System Maintenance Notice', 'The system will be temporarily unavailable on Friday, 15th March 2024 from 10:00 PM to 2:00 AM for scheduled maintenance.', 'system', 'all', 'active', 1, '2026-01-01 02:15:13', '2026-01-07 22:58:01', '2024-03-20'),
(3, 1, 'Digital Marketing Training', 'Learn how to sell your products online effectively. Date: 25th March 2024, Time: 2:00 PM, Venue: Community Hall.', 'training', 'sellers', 'expired', 0, '2026-01-01 02:15:13', '2026-01-07 22:58:54', '2024-03-30'),
(5, 1, 'Community Clean-up Day', 'Join us for community clean-up this Saturday. All residents are welcome!', 'community', 'all', 'active', 0, '2026-01-01 02:15:13', '2026-01-01 02:15:13', '2024-03-25'),
(6, 1, 'New Marketplace Features', 'We have added new features to the marketplace. Check them out!', 'marketplace', 'all', 'active', 0, '2026-01-01 02:15:13', '2026-01-07 22:57:49', NULL),
(7, 2, 'Digital Marketing Training Registration Closing Soon', 'This is a reminder for all Kampung Sena sellers and residents to register for the Digital Marketing Training Program.\r\n📌 Registration will close soon, so please make sure to submit your registration before the deadline.\r\nTraining Details:\r\n📅 Date: 15 January 2026\r\n⏰ Time: 9.00 AM – 12.00 PM\r\n📍 Venue: Kampung Sena Community Hall\r\nDon’t miss this opportunity to enhance your business skills and improve your online sales.\r\nThank you.', 'training', 'all', 'active', 1, '2026-01-07 23:01:04', '2026-01-07 23:01:04', '2026-01-15');

-- --------------------------------------------------------

--
-- Table structure for table `announcement_views`
--

CREATE TABLE `announcement_views` (
  `view_id` int(10) UNSIGNED NOT NULL,
  `announcement_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `user_type` enum('admin','seller','customer') NOT NULL,
  `viewed_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `announcement_views`
--

INSERT INTO `announcement_views` (`view_id`, `announcement_id`, `user_id`, `user_type`, `viewed_at`) VALUES
(1, 2, 0, '', '2026-01-01 02:41:15'),
(3, 5, 2, 'admin', '2026-01-05 23:50:38'),
(4, 3, 2, 'admin', '2026-01-06 21:07:33'),
(5, 2, 3, 'seller', '2026-01-07 15:39:13'),
(6, 3, 3, 'seller', '2026-01-07 15:39:26'),
(7, 5, 3, 'seller', '2026-01-07 15:39:28'),
(8, 7, 10, 'seller', '2026-01-07 23:02:04'),
(9, 2, 10, 'seller', '2026-01-07 23:02:09'),
(10, 5, 10, 'seller', '2026-01-07 23:02:11'),
(11, 7, 3, 'seller', '2026-01-07 23:57:58');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `cart_id` int(10) UNSIGNED NOT NULL,
  `resident_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `category_id` int(10) UNSIGNED NOT NULL,
  `category_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`category_id`, `category_name`) VALUES
(1, 'Frozen Food'),
(2, 'Local Snacks'),
(3, 'Fresh Produce'),
(4, 'Tailoring Services'),
(5, 'Handicrafts'),
(6, 'Homestay Services');

-- --------------------------------------------------------

--
-- Table structure for table `financial_assistance`
--

CREATE TABLE `financial_assistance` (
  `assistance_id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `agency` varchar(255) DEFAULT NULL,
  `agency_contact` text DEFAULT NULL,
  `amount` varchar(100) DEFAULT NULL,
  `eligibility` text DEFAULT NULL,
  `application_period` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `poster` varchar(255) DEFAULT NULL,
  `status` enum('Active','Archived') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `financial_assistance`
--

INSERT INTO `financial_assistance` (`assistance_id`, `title`, `category`, `agency`, `agency_contact`, `amount`, `eligibility`, `application_period`, `description`, `poster`, `status`, `created_at`) VALUES
(2, 'Micro Business Loan Program', 'Loan', 'TEKUN Nasional', 'tekunnasional@gmail.com', 'RM50,000', 'Malaysian citizens ,\r\nBusiness registered with SSM , \r\nCredit assessment required', 'November 2025 - January 2026', 'Low-interest loan to support small business cash flow.', 'uploads/1767164859_tekun.png', 'Active', '2025-12-31 07:07:39'),
(3, 'Startup Growth Grant 2025', 'Grant', 'MEDAC', 'medac@gmail.com', 'RM10,000', 'Malaysian citizens ,\r\nRegistered SME/startup ,\r\nBusiness < 5 years', 'Jan 2025 - Dec 2025', 'Financial grant to help startups expand operations and marketing.', 'uploads/1767164963_poster medac.png', 'Active', '2025-12-31 07:09:23'),
(4, 'Startup Support & Mentorship Program', 'Startup Support', 'MDEC', 'mdec@gmail.com', 'RM5,000 (or “Non-monetary support”)', 'Early-stage startups ,\r\nTech or digital-based businesses', 'Jan 2026 - March 2026', 'Program offering mentoring, training, and financial assistance for startups.', 'uploads/1767165275_startup.png', 'Active', '2025-12-31 07:14:35');

-- --------------------------------------------------------

--
-- Table structure for table `job_promotions`
--

CREATE TABLE `job_promotions` (
  `job_id` int(11) NOT NULL,
  `seller_id` int(10) UNSIGNED NOT NULL,
  `job_title` varchar(255) NOT NULL,
  `category` varchar(100) NOT NULL,
  `salary` varchar(100) DEFAULT NULL,
  `work_type` varchar(50) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `requirements` text DEFAULT NULL,
  `status` enum('Active','Closed') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `job_promotions`
--

INSERT INTO `job_promotions` (`job_id`, `seller_id`, `job_title`, `category`, `salary`, `work_type`, `location`, `description`, `requirements`, `status`, `created_at`) VALUES
(1, 3, 'Part-time Kitchen Helper', 'F&B', 'RM 10 / hour', 'Part-time', 'Kg Sena', 'We are looking for a part-time kitchen helper to assist with daily kitchen operations.\r\nResponsibilities include preparing ingredients, cleaning kitchen areas, washing dishes, and helping the chef when needed.\r\nTraining will be provided.', '– No prior experience required\r\n– Able to work in a team\r\n– Responsible and punctual\r\n– Willing to work on weekends\r\n– Malaysian citizen', 'Active', '2026-01-06 14:49:43'),
(2, 10, 'Tukang Jahit Manik', 'Others', '1700 per month', 'Contract', 'Tingkat 2, Street Kampung Sena', 'Mencari orang yang berkebolehan dalam menjahit manik', 'Ada pengalaman menjahit sekurangnya setahun', 'Active', '2026-01-07 09:37:35'),
(3, 11, 'Cleaner', 'Services', '35 / per bilik', 'Part-time', 'Tepi jalan Kampung Sena', 'Sapu homestay', 'Age 18-35, Penduduk Kampung Sena', 'Active', '2026-01-07 13:29:01');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(10) UNSIGNED NOT NULL,
  `resident_id` int(10) UNSIGNED NOT NULL,
  `seller_id` int(10) UNSIGNED NOT NULL,
  `order_date` date NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `payment_method` enum('fpx','ewallet','cod') NOT NULL,
  `order_status` enum('pending','processing','ready','completed','cancelled') DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `resident_id`, `seller_id`, `order_date`, `total_amount`, `payment_method`, `order_status`) VALUES
(1, 1, 3, '2025-12-16', 45.00, 'cod', 'completed'),
(2, 1, 3, '2025-12-16', 5.00, 'cod', 'completed'),
(3, 1, 3, '2026-01-06', 30.00, 'cod', 'cancelled'),
(4, 1, 3, '2026-01-07', 10.00, 'cod', 'completed'),
(5, 21, 3, '2026-01-07', 14.00, 'cod', 'pending'),
(6, 23, 10, '2026-01-07', 200.00, 'ewallet', 'completed'),
(7, 1, 12, '2026-01-08', 5.00, 'cod', 'pending'),
(8, 1, 10, '2026-01-08', 170.00, 'cod', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `order_product`
--

CREATE TABLE `order_product` (
  `order_product_id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `quantity` int(10) NOT NULL,
  `selling_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_product`
--

INSERT INTO `order_product` (`order_product_id`, `order_id`, `product_id`, `quantity`, `selling_price`) VALUES
(1, 1, 3, 9, 5.00),
(2, 2, 3, 1, 5.00),
(3, 3, 3, 3, 5.00),
(4, 3, 3, 3, 5.00),
(5, 4, 7, 1, 10.00),
(6, 5, 6, 1, 14.00),
(7, 6, 9, 1, 200.00),
(8, 7, 12, 1, 5.00),
(9, 8, 14, 1, 170.00);

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `product_id` int(10) UNSIGNED NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_description` text DEFAULT NULL,
  `product_image` varchar(255) DEFAULT NULL,
  `stock_quantity` int(11) NOT NULL,
  `product_price` decimal(10,2) NOT NULL,
  `seller_id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `product_status` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`product_id`, `product_name`, `product_description`, `product_image`, `stock_quantity`, `product_price`, `seller_id`, `category_id`, `product_status`, `created_at`) VALUES
(3, 'Product A', 'Frozen karipap', '1766758960_18093fc893137b70b4e6ea79efa8589b.jpeg', 0, 5.00, 3, 1, 'Out of Stock', '2026-01-06 17:23:33'),
(4, 'Karipap Pusing Frozen', 'Karipap pusing sejuk beku dengan inti berperisa dan kulit yang berlapis serta rangup selepas digoreng. Mudah disediakan dan sesuai untuk sarapan, minum petang, atau jualan kecil-kecilan. Dibekukan segar untuk mengekalkan rasa dan kualiti. Isi: 10 pcs / pek', '1767745871_(HQ Karipap Pahlawan) 10pcs Frozen Karipap Putar_Pusing Premium.jpg', 90, 15.00, 3, 1, 'Out of Stock', '2026-01-07 00:31:11'),
(5, 'Popia Sayur Frozen', 'Popia sayur rangup dengan inti sayuran segar. Sesuai untuk snek, majlis, atau jualan kecil-kecilan. Isi: 12pcs / pek', '1767746142_Involtini primavera - Ricetta di SiCucina_it.jpg', 25, 10.00, 3, 1, 'active', '2026-01-07 00:35:42'),
(6, 'Samosa Ayam Frozen', 'Samosa berinti ayam berperisa dengan kulit nipis dan rangup. Mudah digoreng dan sesuai untuk seisi keluarga. Isi: 10pcs / pek', '1767746235_Victoria Hudson (@herbed_fork) • Instagram photos and videos.jpg', 20, 14.00, 3, 1, 'active', '2026-01-07 00:37:15'),
(7, 'Cucur Udang Frozen', 'Cucur udang sejuk beku dengan isi udang dan sayuran. Rangup di luar dan lembut di dalam. Isi: 8pcs / pek', '1767746944_Donna Jos Sia.jpg', 25, 10.00, 3, 1, 'active', '2026-01-07 00:49:04'),
(8, 'Qhaleeda Kurung', 'Baju kurung design trending', '1767778469_Qhaleeda Kurung.jpg', 8, 150.00, 10, 4, 'active', '2026-01-07 09:34:29'),
(9, 'Ayana Kurung', 'Baju kurung design terkini pelbagai size', '1767778539_ -4.jpg', 7, 200.00, 10, 4, 'active', '2026-01-07 09:35:39'),
(10, 'Homestay 3 Bilik', 'Bilik luas khas untuk satu keluarga. Harga per malam', '1767792403_ -4.jpg', 3, 180.00, 11, 6, 'active', '2026-01-07 13:26:43'),
(11, 'Homestay 2 bilik', 'Sesuai untuk 3-4 orang ahli keluarga. Harga per malam', '1767792460_ -5.jpg', 4, 120.00, 11, 6, 'active', '2026-01-07 13:27:40'),
(12, 'Rempeyek Original', 'Rempeyek original homemade resepi turun temurun. ', '1767807342_Rempeyek.jpg', 30, 5.00, 12, 2, 'active', '2026-01-07 17:35:42'),
(14, 'Baju Kurung', 'Baju kurung cantik', '1767837548_8 Baju Adat Melayu Riau yang Unik dan Penuh Makna.jpg', 7, 170.00, 10, 4, 'active', '2026-01-08 01:59:08');

-- --------------------------------------------------------

--
-- Table structure for table `residents`
--

CREATE TABLE `residents` (
  `resident_id` int(10) UNSIGNED NOT NULL,
  `resident_name` varchar(255) NOT NULL,
  `resident_email` varchar(255) NOT NULL,
  `resident_phone` varchar(11) NOT NULL,
  `resident_address` varchar(255) DEFAULT NULL,
  `resident_username` varchar(255) NOT NULL,
  `resident_password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `residents`
--

INSERT INTO `residents` (`resident_id`, `resident_name`, `resident_email`, `resident_phone`, `resident_address`, `resident_username`, `resident_password`, `created_at`) VALUES
(1, 'tom', 'test@gmail.com', '0123456789', '123 Kampung Sena', 'tom', '$2y$10$OIGyoDr3ey0UMbSeOrSh6.Iq60ThsY5EJ5S8LR4WxgvdBf0ju1SxW', '2025-12-16 16:00:00'),
(2, 'Nurul Nabilah', 'nurul12@gmail.com', '01128457785', 'NO 31, Lorong Bunga Raya, Kampung Sena 01000 Kangar, Perlis', 'nurulnab', '$2y$10$kSB49QyQuJ4SVNBmfxcQg.vbU2HPd56hG1x4o/ctrxaMPsbaaAQpK', '2025-12-30 16:00:00'),
(3, 'Alia Batrisya', 'alia34@gmail.com', '01128457795', 'NO 45, Lorong Merpati, Kampung Sena 01000 Kangar, Perlis', 'aliabat', '$2y$10$FeYNzJCo/LKAibBpBsPD.ueUjLDI.cE1/5oFTtLIV8OLOz5DO1sdu', '2025-12-30 16:00:00'),
(4, 'Nur Irdina', 'irdina03@yahoo.com', '01284533441', 'NO 31, Lorong Bunga Raya, Kampung Sena 01000 Kangar, Perlis', 'irdina', '$2y$10$oxLk.JewAu29enqYx5Z/dudwKz.OfBJpwumvWxMtK.ZBZ.HtCktoe', '2026-01-04 16:00:00'),
(10, 'abu', 'abu@gmail.com', '01975746853', 'Jalan Bakau, 01000 Kangar, Perlis', 'abu', '$2y$10$LOTTskqa2kQeNONK7qOiVeT6bCgqewmEFlGzX7TBQXjIYH6TrQglW', '2025-12-17 16:00:00'),
(11, 'Aminah Amin', 'aminah67@mail.com', '01128466577', 'Kampung Sena', 'aminah', '$2y$10$tOPvmBbwRKRs2ZOhPcMtneFcT7x2.h4r68Mzfd.B2YNiBqP.Bt9ES', '2025-12-30 16:00:00'),
(18, 'siti', 'siti@gmail.com', '01128457777', 'sf', 'siti', '$2y$10$sO2r4.r0vRWLk8FbD297ieeOSkjYLJblFY0LAqiAV6vf63YGyRoeG', '2025-12-16 16:00:00'),
(20, 'Test Seller Two', 'testseller2@example.com', '0123456788', 'Kampung Sena, Perlis', 'newtestseller45802', '$2y$10$lstxt.nIfR9be2KtCe.ZYufjp6w3nHy2cL9ELmlRsdwl5GXHhobqq', '2026-01-06 16:00:00'),
(21, 'AMIN', 'amincute@gmail.com', '01121324532', 'Kampung Sena, Kangar', 'amincutie', '$2y$10$zJFjXZVBO7obG.sIlBcNGOqgbxbrZZECu1JTzMZSIUlURO2UohEGq', '2026-01-06 16:00:00'),
(22, 'syahirah', 'syirara@gmail.com', '0123122432', 'Tingkat 2, Street Kampung Sena', 'syirara', '$2y$10$Ycrz1gCsHr5x4oIrBSpEf.Cd4j5odOUn83BXA2UPR98lvQCo2KkBC', '2026-01-07 09:31:49'),
(23, 'Husnina', 'nina@gmail.com', '0187654321', 'Belakang UTC Kangar', 'nina22', '$2y$10$r8Rr4pvwpJAkjsow8GyJ9uR9M/ZZg7oBrOJC/xI3iug.7b58r5q9u', '2026-01-06 16:00:00'),
(24, 'Sharifah', 'sherry@gmail.com', '0198765432', 'Tepi Jalan Kampung Sena', 'sherry', '$2y$10$IbmgaThj6ypxG0M371R9vO9diciDdHWyp3Q52JHurzzjMEyh7r7cu', '2026-01-07 13:22:31'),
(25, 'Najwa', 'wawa@gmail.com', '01124335439', 'Kampung Sena, Kangar, Perlis', 'wawakiut', '$2y$10$IZTpv88dd7HVTEagMBtTVutAbZsWeeggwv2Hg4fKAP.Xn2xoK/2qm', '2026-01-07 17:29:43');

-- --------------------------------------------------------

--
-- Table structure for table `seller`
--

CREATE TABLE `seller` (
  `seller_id` int(10) UNSIGNED NOT NULL,
  `seller_name` varchar(255) NOT NULL,
  `seller_email` varchar(255) NOT NULL,
  `seller_phone` varchar(11) NOT NULL,
  `seller_username` varchar(255) NOT NULL,
  `seller_password` varchar(255) NOT NULL,
  `business_name` varchar(255) DEFAULT NULL,
  `business_category` varchar(255) DEFAULT NULL,
  `business_address` varchar(255) DEFAULT NULL,
  `operating_hours` varchar(255) DEFAULT NULL,
  `business_description` varchar(255) DEFAULT NULL,
  `verification_status` enum('pending','approved','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `seller`
--

INSERT INTO `seller` (`seller_id`, `seller_name`, `seller_email`, `seller_phone`, `seller_username`, `seller_password`, `business_name`, `business_category`, `business_address`, `operating_hours`, `business_description`, `verification_status`, `created_at`) VALUES
(3, 'siti', 'siti@gmail.com', '01128457777', 'siti', '$2y$10$sO2r4.r0vRWLk8FbD297ieeOSkjYLJblFY0LAqiAV6vf63YGyRoeG', 'a', 'b', 'sf', 'ade', 'dfg', 'approved', '2025-12-16 16:00:00'),
(4, 'abu', 'abu@gmail.com', '01975746853', 'abu', '$2y$10$LOTTskqa2kQeNONK7qOiVeT6bCgqewmEFlGzX7TBQXjIYH6TrQglW', 'Abu Frozen Food', 'Food', 'Jalan Bakau, 01000 Kangar, Perlis', '9:00 a.m. - 9.00 p.m.', '........', 'approved', '2025-12-17 16:00:00'),
(5, 'Aminah Amin', 'aminah67@mail.com', '01128466577', 'aminah', '$2y$10$tOPvmBbwRKRs2ZOhPcMtneFcT7x2.h4r68Mzfd.B2YNiBqP.Bt9ES', 'V Fresh Fruity', 'Fresh Produce', 'Kampung Sena', '9:00 a.m. - 9.00 p.m.', 'V Fresh Fruity', 'approved', '2025-12-30 16:00:00'),
(10, 'syahirah', 'syirara@gmail.com', '0123122432', 'syirara', '$2y$10$Ycrz1gCsHr5x4oIrBSpEf.Cd4j5odOUn83BXA2UPR98lvQCo2KkBC', 'YaJahit', 'Tailoring Services', 'Tingkat 2, Street Kampung Sena', '9AM - 7PM, Monday - Friday ', 'Jahit Jahit', 'approved', '2026-01-07 09:31:49'),
(11, 'Sharifah', 'sherry@gmail.com', '0198765432', 'sherry', '$2y$10$IbmgaThj6ypxG0M371R9vO9diciDdHWyp3Q52JHurzzjMEyh7r7cu', 'Sena Homestay', 'Homestay Services', 'Tepi Jalan Kampung Sena', '9am - 9pm, Everyday', 'Homestay terbaik di Kangar', 'approved', '2026-01-07 13:22:31'),
(12, 'Najwa', 'wawa@gmail.com', '01124335439', 'wawakiut', '$2y$10$IZTpv88dd7HVTEagMBtTVutAbZsWeeggwv2Hg4fKAP.Xn2xoK/2qm', 'Wawa Local Bites', 'Local Snacks', 'Kampung Sena, Kangar, Perlis', '9.00 AM – 6.00 PM (Monday – Saturday)', 'Selling Homemade Local Snacks\r\n', 'approved', '2026-01-07 17:29:43');

-- --------------------------------------------------------

--
-- Table structure for table `system_notifications`
--

CREATE TABLE `system_notifications` (
  `notification_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `type` enum('system','order','training','promotion','warning') NOT NULL,
  `recipient_type` enum('all','admin','seller','customer') NOT NULL,
  `recipient_id` int(10) UNSIGNED DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_notifications`
--

INSERT INTO `system_notifications` (`notification_id`, `title`, `message`, `type`, `recipient_type`, `recipient_id`, `is_read`, `created_at`) VALUES
(1, 'New Announcement: Digital Marketing Training Registration Closing Soon', 'A new announcement has been published.', 'system', 'all', NULL, 0, '2026-01-07 23:01:04'),
(2, 'Congratulations! Excellence Award Eligibility', 'You have been identified as an eligible candidate for the SenaHub Community Excellence Award! Your high performance and Skill-Up badge have earned you this recognition. Please stay tuned for the official award ceremony details.', 'system', 'customer', 1, 0, '2026-01-08 00:29:09'),
(3, 'Congratulations! Excellence Award Eligibility', 'You have been identified as an eligible candidate for the SenaHub Community Excellence Award! Your high performance and Skill-Up badge have earned you this recognition. Please stay tuned for the official award ceremony details.', 'system', 'customer', 18, 0, '2026-01-08 00:30:58'),
(4, 'Congratulations! Excellence Award Eligibility', 'You have been identified as an eligible candidate for the SenaHub Community Excellence Award! Your high performance and Skill-Up badge have earned you this recognition. Please stay tuned for the official award ceremony details.', 'system', 'customer', 1, 0, '2026-01-08 01:01:51');

-- --------------------------------------------------------

--
-- Table structure for table `training`
--

CREATE TABLE `training` (
  `training_id` int(10) UNSIGNED NOT NULL,
  `admin_id` int(10) UNSIGNED NOT NULL,
  `training_title` varchar(255) NOT NULL,
  `organizer_agency` varchar(255) DEFAULT NULL,
  `training_description` varchar(255) DEFAULT NULL,
  `training_date` date DEFAULT NULL,
  `training_time` time DEFAULT NULL,
  `training_venue` varchar(255) DEFAULT NULL,
  `training_capacity` int(11) DEFAULT NULL,
  `target_audience` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `training`
--

INSERT INTO `training` (`training_id`, `admin_id`, `training_title`, `organizer_agency`, `training_description`, `training_date`, `training_time`, `training_venue`, `training_capacity`, `target_audience`, `created_at`) VALUES
(5, 1, 'Latihan Pemasaran Digital untuk Usahawan', 'MDEC', 'Latihan penggunaan media sosial dan platform e-dagang seperti Shopee, TikTok Shop dan Facebook untuk jualan.', '2025-03-22', '09:00:00', 'TBA', NULL, 'Usahawan online dan peniaga kecil', '2025-12-17 09:19:52'),
(6, 1, 'Bengkel Pengurusan Kewangan Perniagaan', 'SME Corp Malaysia', 'Memberi latihan pengurusan aliran tunai, rekod kewangan dan kawalan kos perniagaan.', '2026-04-05', '08:30:00', 'Dewan Serbaguna JPKK', NULL, 'Pemilik PKS dan usahawan sedia ada', '2025-12-17 19:30:42'),
(9, 1, 'Kursus Pembungkusan & Pelabelan Produk Makanan', 'FAMA', 'Latihan teknik pembungkusan, pelabelan dan pematuhan asas keselamatan makanan.', '2026-04-12', '09:00:00', 'Pusat Latihan FAMA Daerah', NULL, 'Usahawan makanan dan produk agro', '2025-12-17 19:45:02'),
(10, 1, 'Taklimat Pembiayaan & Bimbingan Usahawan', 'TEKUN Nasional', 'Penerangan skim pembiayaan TEKUN serta bimbingan pengurusan perniagaan mikro', '2025-12-17', '08:30:00', 'Bilik Mesyuarat Pejabat Daerah', NULL, 'Usahawan mikro dan peniaga kecil', '2025-12-17 21:32:33'),
(11, 1, 'Bengkel Penjenamaan & Identiti Produk', 'MARA', 'Memberi pendedahan tentang pembinaan jenama, logo, pembungkusan dan identiti produk untuk meningkatkan daya saing pasaran.', '2026-05-03', '09:30:00', 'TBA', NULL, 'Usahawan kecil dan sederhana', '2025-12-17 23:16:02'),
(12, 1, 'Bengkel Penjenamaan & Identiti Produk', 'MARA', 'Memberi pendedahan tentang pembinaan jenama, logo, pembungkusan dan identiti produk untuk meningkatkan daya saing pasaran.', '2026-05-03', '09:30:00', 'TBA', NULL, 'Usahawan kecil dan sederhana', '2025-12-17 23:19:36'),
(13, 1, 'Latihan Penggunaan Sistem POS & Rekod Jualan', 'MDEC', 'Latihan penggunaan sistem Point of Sale (POS) untuk merekod jualan, stok dan laporan perniagaan.', '2026-05-10', '09:00:00', 'TBA', NULL, 'Peniaga runcit dan usahawan mikro', '2025-12-17 23:21:07');

-- --------------------------------------------------------

--
-- Table structure for table `training_registration`
--

CREATE TABLE `training_registration` (
  `registration_id` int(10) UNSIGNED NOT NULL,
  `training_id` int(10) UNSIGNED NOT NULL,
  `seller_id` int(10) UNSIGNED DEFAULT NULL,
  `resident_id` int(10) UNSIGNED DEFAULT NULL,
  `registered_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `attendance_status` varchar(20) DEFAULT NULL,
  `certificate_file` varchar(255) DEFAULT NULL,
  `reflection` text DEFAULT NULL,
  `implementation_verified` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `training_registration`
--

INSERT INTO `training_registration` (`registration_id`, `training_id`, `seller_id`, `resident_id`, `registered_at`, `attendance_status`, `certificate_file`, `reflection`, `implementation_verified`) VALUES
(15, 6, NULL, 1, '2025-12-17 19:31:17', NULL, NULL, NULL, 0),
(16, 3, NULL, 1, '2025-12-17 20:16:15', NULL, NULL, NULL, 0),
(17, 5, NULL, 1, '2025-12-17 20:30:56', 'Hadir', NULL, NULL, 0),
(18, 10, NULL, 1, '2025-12-17 21:33:50', 'Hadir', 'certificate_18.pdf', NULL, 0),
(19, 9, NULL, 1, '2025-12-17 23:00:59', NULL, NULL, NULL, 0),
(20, 5, NULL, 2, '2026-01-06 18:39:05', 'Tidak Hadir', NULL, NULL, 0),
(21, 5, NULL, 18, '2026-01-06 19:31:10', 'Hadir', 'certificate_21.pdf', 'blablablagood', 0),
(22, 11, NULL, 18, '2026-01-07 01:17:56', NULL, NULL, NULL, 0),
(23, 11, NULL, 1, '2026-01-07 01:39:11', NULL, NULL, NULL, 0),
(24, 13, NULL, 21, '2026-01-07 09:04:30', NULL, NULL, NULL, 0),
(25, 11, NULL, 22, '2026-01-07 09:37:49', NULL, NULL, NULL, 0),
(26, 6, NULL, 23, '2026-01-07 13:14:40', NULL, NULL, NULL, 0),
(27, 9, NULL, 25, '2026-01-07 22:18:11', NULL, NULL, NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `training_request`
--

CREATE TABLE `training_request` (
  `request_id` int(11) NOT NULL,
  `resident_id` int(11) DEFAULT NULL,
  `request_title` varchar(255) DEFAULT NULL,
  `request_description` text DEFAULT NULL,
  `request_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `training_request`
--

INSERT INTO `training_request` (`request_id`, `resident_id`, `request_title`, `request_description`, `request_date`, `status`) VALUES
(1, 1, 'Bengkel Menjahit', 'blalalalala', '2025-12-19', 'Approved');

-- --------------------------------------------------------

--
-- Table structure for table `user_performance`
--

CREATE TABLE `user_performance` (
  `performance_id` int(11) NOT NULL,
  `resident_id` int(10) UNSIGNED NOT NULL,
  `seller_id` int(11) DEFAULT NULL,
  `total_points` int(11) DEFAULT 0,
  `training_points` int(11) DEFAULT 0,
  `sales_points` int(11) DEFAULT 0,
  `engagement_points` int(11) DEFAULT 0,
  `badges_json` text DEFAULT NULL,
  `last_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `implementation_points` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_performance`
--

INSERT INTO `user_performance` (`performance_id`, `resident_id`, `seller_id`, `total_points`, `training_points`, `sales_points`, `engagement_points`, `badges_json`, `last_updated`, `implementation_points`) VALUES
(1, 2, NULL, 15, 10, 0, 5, '[]', '2026-01-06 19:19:45', 0),
(2, 3, NULL, 0, 0, 0, 0, NULL, '2026-01-06 16:37:36', 0),
(3, 1, NULL, 105, 100, 0, 5, '[\"Skill-Up Participant\",\"Community Contributor\"]', '2026-01-07 01:39:33', 0),
(4, 4, NULL, 0, 0, 0, 0, NULL, '2026-01-06 16:37:36', 0),
(5, 10, NULL, 0, 0, 0, 0, NULL, '2026-01-06 17:59:42', 0),
(6, 11, NULL, 0, 0, 0, 0, NULL, '2026-01-06 17:59:42', 0),
(7, 18, NULL, 115, 55, 55, 5, '[\"Skill-Up Participant\",\"Active Seller\",\"Community Contributor\",\"Top Performing Seller\"]', '2026-01-08 02:55:08', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `admin_email` (`admin_email`),
  ADD UNIQUE KEY `admin_phone` (`admin_phone`),
  ADD UNIQUE KEY `admin_username` (`admin_username`),
  ADD KEY `fk_admin_creator` (`creator_id`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`announcement_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `announcement_views`
--
ALTER TABLE `announcement_views`
  ADD PRIMARY KEY (`view_id`),
  ADD KEY `announcement_id` (`announcement_id`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`cart_id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `financial_assistance`
--
ALTER TABLE `financial_assistance`
  ADD PRIMARY KEY (`assistance_id`);

--
-- Indexes for table `job_promotions`
--
ALTER TABLE `job_promotions`
  ADD PRIMARY KEY (`job_id`),
  ADD KEY `seller_id` (`seller_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `fk_order_resident` (`resident_id`),
  ADD KEY `fk_order_seller` (`seller_id`);

--
-- Indexes for table `order_product`
--
ALTER TABLE `order_product`
  ADD PRIMARY KEY (`order_product_id`),
  ADD KEY `fk_op_order` (`order_id`),
  ADD KEY `fk_op_product` (`product_id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `fk_product_seller` (`seller_id`),
  ADD KEY `fk_product_category` (`category_id`);

--
-- Indexes for table `residents`
--
ALTER TABLE `residents`
  ADD PRIMARY KEY (`resident_id`),
  ADD UNIQUE KEY `resident_email` (`resident_email`),
  ADD UNIQUE KEY `resident_phone` (`resident_phone`),
  ADD UNIQUE KEY `resident_username` (`resident_username`);

--
-- Indexes for table `seller`
--
ALTER TABLE `seller`
  ADD PRIMARY KEY (`seller_id`),
  ADD UNIQUE KEY `seller_email` (`seller_email`),
  ADD UNIQUE KEY `seller_phone` (`seller_phone`),
  ADD UNIQUE KEY `seller_username` (`seller_username`);

--
-- Indexes for table `system_notifications`
--
ALTER TABLE `system_notifications`
  ADD PRIMARY KEY (`notification_id`);

--
-- Indexes for table `training`
--
ALTER TABLE `training`
  ADD PRIMARY KEY (`training_id`),
  ADD KEY `fk_training_admin` (`admin_id`);

--
-- Indexes for table `training_registration`
--
ALTER TABLE `training_registration`
  ADD PRIMARY KEY (`registration_id`),
  ADD KEY `fk_tr_training` (`training_id`),
  ADD KEY `fk_tr_seller` (`seller_id`),
  ADD KEY `fk_tr_resident` (`resident_id`);

--
-- Indexes for table `training_request`
--
ALTER TABLE `training_request`
  ADD PRIMARY KEY (`request_id`);

--
-- Indexes for table `user_performance`
--
ALTER TABLE `user_performance`
  ADD PRIMARY KEY (`performance_id`),
  ADD KEY `resident_id` (`resident_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `admin_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `announcement_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `announcement_views`
--
ALTER TABLE `announcement_views`
  MODIFY `view_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `cart_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `category_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `financial_assistance`
--
ALTER TABLE `financial_assistance`
  MODIFY `assistance_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `job_promotions`
--
ALTER TABLE `job_promotions`
  MODIFY `job_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `order_product`
--
ALTER TABLE `order_product`
  MODIFY `order_product_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `product_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `residents`
--
ALTER TABLE `residents`
  MODIFY `resident_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `seller`
--
ALTER TABLE `seller`
  MODIFY `seller_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `system_notifications`
--
ALTER TABLE `system_notifications`
  MODIFY `notification_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `training`
--
ALTER TABLE `training`
  MODIFY `training_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `training_registration`
--
ALTER TABLE `training_registration`
  MODIFY `registration_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `training_request`
--
ALTER TABLE `training_request`
  MODIFY `request_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user_performance`
--
ALTER TABLE `user_performance`
  MODIFY `performance_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin`
--
ALTER TABLE `admin`
  ADD CONSTRAINT `fk_admin_creator` FOREIGN KEY (`creator_id`) REFERENCES `admin` (`admin_id`) ON DELETE SET NULL;

--
-- Constraints for table `announcements`
--
ALTER TABLE `announcements`
  ADD CONSTRAINT `announcements_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `admin` (`admin_id`);

--
-- Constraints for table `announcement_views`
--
ALTER TABLE `announcement_views`
  ADD CONSTRAINT `announcement_views_ibfk_1` FOREIGN KEY (`announcement_id`) REFERENCES `announcements` (`announcement_id`);

--
-- Constraints for table `job_promotions`
--
ALTER TABLE `job_promotions`
  ADD CONSTRAINT `job_promotions_ibfk_1` FOREIGN KEY (`seller_id`) REFERENCES `seller` (`seller_id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_order_resident` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`resident_id`),
  ADD CONSTRAINT `fk_order_seller` FOREIGN KEY (`seller_id`) REFERENCES `seller` (`seller_id`);

--
-- Constraints for table `order_product`
--
ALTER TABLE `order_product`
  ADD CONSTRAINT `fk_op_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `fk_op_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`);

--
-- Constraints for table `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `fk_product_category` FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`),
  ADD CONSTRAINT `fk_product_seller` FOREIGN KEY (`seller_id`) REFERENCES `seller` (`seller_id`);

--
-- Constraints for table `training`
--
ALTER TABLE `training`
  ADD CONSTRAINT `fk_training_admin` FOREIGN KEY (`admin_id`) REFERENCES `admin` (`admin_id`);

--
-- Constraints for table `user_performance`
--
ALTER TABLE `user_performance`
  ADD CONSTRAINT `user_performance_ibfk_1` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`resident_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
