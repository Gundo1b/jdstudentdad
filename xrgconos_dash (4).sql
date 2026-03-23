-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Mar 16, 2026 at 06:34 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.4.17

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `xrgconos_dash`
--

DELIMITER $$
--
-- Procedures
--
$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` int(11) NOT NULL,
  `target_type` enum('student','tutor') NOT NULL,
  `recipient_id` int(11) DEFAULT NULL,
  `subject` varchar(255) NOT NULL,
  `message_body` text NOT NULL,
  `created_by` varchar(120) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `classes`
--

CREATE TABLE `classes` (
  `id` int(11) NOT NULL,
  `class_name` varchar(100) NOT NULL,
  `grade_id` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `classes`
--

INSERT INTO `classes` (`id`, `class_name`, `grade_id`, `description`, `created_at`) VALUES
(9, 'IEB', NULL, 'Independent Examinations Board', '2026-03-04 08:02:10'),
(12, 'CAPS', NULL, NULL, '2026-03-16 07:52:02');

-- --------------------------------------------------------

--
-- Table structure for table `direct_messages`
--

CREATE TABLE `direct_messages` (
  `id` int(11) NOT NULL,
  `recipient_type` enum('tutor','student') NOT NULL,
  `recipient_id` int(11) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message_body` text NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fee_structures`
--

CREATE TABLE `fee_structures` (
  `id` int(11) NOT NULL,
  `structure_name` varchar(100) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `grade_id` int(11) DEFAULT NULL,
  `class_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `grades`
--

CREATE TABLE `grades` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `grades`
--

INSERT INTO `grades` (`id`, `name`, `description`, `created_at`) VALUES
(28, 'Grade 12', NULL, '2026-03-16 07:50:51'),
(29, 'Matric Upgrade', NULL, '2026-03-16 07:50:57'),
(30, 'Supplementary', NULL, '2026-03-16 07:51:01');

-- --------------------------------------------------------

--
-- Table structure for table `homework_tracking`
--

CREATE TABLE `homework_tracking` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `subject_id` int(11) DEFAULT NULL,
  `student_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `homework_details` text DEFAULT NULL,
  `extra_questions` text DEFAULT NULL,
  `assigned_date` date DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `status` enum('Assigned','Submitted','Reviewed','Overdue') NOT NULL DEFAULT 'Assigned',
  `score` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `homework_tracking`
--

INSERT INTO `homework_tracking` (`id`, `tutor_id`, `subject_id`, `student_id`, `title`, `homework_details`, `extra_questions`, `assigned_date`, `due_date`, `status`, `score`, `created_at`, `updated_at`) VALUES
(1, 4, 19, 23, 'Notes to the Balance Sheet and the balance sheet', 'Prepare fixed asset notes\r\nPrepare the statement of financial position\r\nPrepare the ordinary share capital', NULL, '2026-02-25', '2026-03-02', 'Overdue', NULL, '2026-02-25 12:54:22', '2026-03-03 09:25:13'),
(2, 4, 19, 46, 'Accounting Test 1', 'Prepare asset disposal account \r\nPrepare Cash flow statement\r\nUnderstanding different type of transactions:\r\nPrepared expenses \r\nIncome received in advance \r\nAcrrued income \r\nAcrrued expense \r\nCalculation of ratios', NULL, '2026-02-25', '2026-03-18', 'Reviewed', '39/64-61%', '2026-02-25 12:54:22', '2026-02-28 15:07:26'),
(3, 4, 19, 46, 'Inventory', 'Calculation of closing stock using the weighted average method and specific identification method.\r\nCalculating units stolen \r\nCalculating cost of sales using periodic and perpetual inventory system', NULL, '2026-02-25', '2026-02-28', 'Submitted', '88%', '2026-02-28 15:00:34', '2026-02-28 15:01:35');

-- --------------------------------------------------------

--
-- Table structure for table `learning_goals`
--

CREATE TABLE `learning_goals` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `goal_details` text DEFAULT NULL,
  `target_date` date DEFAULT NULL,
  `status` enum('Not Started','In Progress','Completed') NOT NULL DEFAULT 'Not Started',
  `progress_percent` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `login_accounts`
--

CREATE TABLE `login_accounts` (
  `id` int(11) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login_accounts`
--

INSERT INTO `login_accounts` (`id`, `email`, `password_hash`, `created_at`, `updated_at`) VALUES
(1, 'amogelang@jdtutoring.co.za', '$2y$10$16AFlJ8BeucBSD4woBM7We92R5metIsxTd99VlAi7bJeTKA6Ajme.', '2026-02-18 10:21:33', '2026-02-18 10:21:33'),
(2, 'amogelang1@jdtutoring.co.za', '$2y$10$RvOk5Fyp1o1vFE/f1jBdu.AsekWHfAN6yHhpTE/D11d7s1uORjtZC', '2026-02-18 12:22:28', '2026-02-18 12:22:28'),
(3, 'gundondou000@gmail.com', '$2y$10$e4xfFYmGVPcd4jYV8SZmQeZYhev1zWVcvoQStKfHi8suMnZP5768e', '2026-02-19 07:52:22', '2026-02-23 09:22:12'),
(4, 'omasamarake49@gmail.com', '$2y$10$27VhXaxeQDbMkcwIRqjtHOho.0gnBr/1hroHU5lRZSTbUXIxs2ry.', '2026-02-19 10:58:54', '2026-02-19 10:58:54'),
(5, 'nokuphiwa@jdtutoring.co.za', '$2y$10$TjhZUemISkVdd0p73oJJuOpbf/DGPrvkbrAJ6j4han..CJW.CVcQu', '2026-02-23 08:28:55', '2026-02-23 08:28:55'),
(6, 'kgothatso@jdtutoring.co.za', '$2y$10$tDBm63PSo8vi3T6T07r4FeSHf1/kkSf3kca3mADWkT3QpjyZR5F5S', '2026-02-23 08:34:40', '2026-02-23 08:34:40');

-- --------------------------------------------------------

--
-- Table structure for table `outstanding_balances`
--

CREATE TABLE `outstanding_balances` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `grade_id` int(11) DEFAULT NULL,
  `class_id` int(11) DEFAULT NULL,
  `total_due` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_paid` decimal(10,2) NOT NULL DEFAULT 0.00,
  `balance` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('Overdue','Due','Cleared') NOT NULL DEFAULT 'Due',
  `last_payment_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment_status`
--

CREATE TABLE `payment_status` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `grade_id` int(11) DEFAULT NULL,
  `class_id` int(11) DEFAULT NULL,
  `period_type` enum('Monthly','Term') NOT NULL,
  `period_label` varchar(50) NOT NULL,
  `amount_due` decimal(10,2) NOT NULL DEFAULT 0.00,
  `amount_paid` decimal(10,2) NOT NULL DEFAULT 0.00,
  `balance` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('Paid','Partial','Unpaid') NOT NULL DEFAULT 'Unpaid',
  `record_date` date NOT NULL DEFAULT curdate(),
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `programs`
--

CREATE TABLE `programs` (
  `id` int(11) NOT NULL,
  `program_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `programs`
--

INSERT INTO `programs` (`id`, `program_name`, `description`, `created_at`) VALUES
(1, 'Academic Support', 'General academic support and tutoring', '2026-01-24 15:41:06'),
(2, 'Exam Preparation', 'Focused exam preparation and revision', '2026-01-24 15:41:06'),
(3, 'Homework Help', 'Assistance with homework and assignments', '2026-01-24 15:41:06'),
(4, 'Full Tutoring', 'Comprehensive tutoring across all subjects', '2026-01-24 15:41:06'),
(5, 'Academic Support', 'General academic support and tutoring', '2026-01-24 15:47:36'),
(6, 'Exam Preparation', 'Focused exam preparation and revision', '2026-01-24 15:47:36'),
(7, 'Homework Help', 'Assistance with homework and assignments', '2026-01-24 15:47:36'),
(8, 'Full Tutoring', 'Comprehensive tutoring across all subjects', '2026-01-24 15:47:36'),
(9, 'Academic Support', 'General academic support and tutoring', '2026-03-04 08:02:10'),
(10, 'Exam Preparation', 'Focused exam preparation and revision', '2026-03-04 08:02:10'),
(11, 'Homework Help', 'Assistance with homework and assignments', '2026-03-04 08:02:10'),
(12, 'Full Tutoring', 'Comprehensive tutoring across all subjects', '2026-03-04 08:02:10');

-- --------------------------------------------------------

--
-- Table structure for table `progress_tracking`
--

CREATE TABLE `progress_tracking` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `academic_year` smallint(5) UNSIGNED NOT NULL,
  `january_marks` text DEFAULT NULL,
  `february_marks` text DEFAULT NULL,
  `march_marks` text DEFAULT NULL,
  `april_marks` text DEFAULT NULL,
  `may_marks` text DEFAULT NULL,
  `june_marks` text DEFAULT NULL,
  `july_marks` text DEFAULT NULL,
  `august_marks` text DEFAULT NULL,
  `september_marks` text DEFAULT NULL,
  `october_marks` text DEFAULT NULL,
  `november_marks` text DEFAULT NULL,
  `december_marks` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `progress_tracking`
--

INSERT INTO `progress_tracking` (`id`, `tutor_id`, `student_id`, `subject_id`, `academic_year`, `january_marks`, `february_marks`, `march_marks`, `april_marks`, `may_marks`, `june_marks`, `july_marks`, `august_marks`, `september_marks`, `october_marks`, `november_marks`, `december_marks`, `created_at`, `updated_at`) VALUES
(1, 2, 10, 0, 2026, '[90,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '2026-02-19 11:01:05', '2026-02-19 11:01:05'),
(2, 2, 12, 0, 2026, '[50,65,12,69,50]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '2026-02-19 11:01:50', '2026-02-19 11:01:50'),
(3, 1, 10, 0, 2026, '[58,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '2026-02-19 11:05:46', '2026-02-19 11:05:46'),
(4, 3, 10, 0, 2026, '[11,22,33,99,66]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '[null,null,null,null,null]', '2026-02-23 08:38:38', '2026-02-23 08:38:38');

-- --------------------------------------------------------

--
-- Table structure for table `receipts`
--

CREATE TABLE `receipts` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `receipt_no` varchar(30) NOT NULL,
  `receipt_date` date NOT NULL,
  `amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `method` enum('Cash','Card','Transfer','Other') NOT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `gender` enum('Male','Female','Other') DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `physical_address` text DEFAULT NULL,
  `home_language` varchar(100) DEFAULT NULL,
  `program` varchar(100) DEFAULT NULL,
  `registration_type` varchar(100) DEFAULT NULL,
  `grade_id` int(11) DEFAULT NULL,
  `class_id` int(11) DEFAULT NULL,
  `learning_mode` enum('Face to Face','Online','Home Tutoring') DEFAULT NULL,
  `school_name` varchar(200) DEFAULT NULL,
  `latest_results_file` varchar(255) DEFAULT NULL,
  `id_document_file` varchar(255) DEFAULT NULL,
  `kin1_name` varchar(100) DEFAULT NULL,
  `kin1_surname` varchar(100) DEFAULT NULL,
  `kin1_personal_contact` varchar(50) DEFAULT NULL,
  `kin1_work_contact` varchar(50) DEFAULT NULL,
  `kin1_email` varchar(150) DEFAULT NULL,
  `kin1_physical_address` text DEFAULT NULL,
  `kin1_relation` varchar(100) DEFAULT NULL,
  `kin1_occupation` varchar(100) DEFAULT NULL,
  `kin1_home_language` varchar(100) DEFAULT NULL,
  `kin2_name` varchar(100) DEFAULT NULL,
  `kin2_surname` varchar(100) DEFAULT NULL,
  `kin2_personal_contact` varchar(50) DEFAULT NULL,
  `kin2_work_contact` varchar(50) DEFAULT NULL,
  `kin2_email` varchar(150) DEFAULT NULL,
  `kin2_physical_address` text DEFAULT NULL,
  `kin2_relation` varchar(100) DEFAULT NULL,
  `kin2_occupation` varchar(100) DEFAULT NULL,
  `kin2_home_language` varchar(100) DEFAULT NULL,
  `referral_source` varchar(100) DEFAULT NULL,
  `referral_other` varchar(255) DEFAULT NULL,
  `additional_notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `first_name`, `last_name`, `gender`, `date_of_birth`, `phone`, `email`, `physical_address`, `home_language`, `program`, `registration_type`, `grade_id`, `class_id`, `learning_mode`, `school_name`, `latest_results_file`, `id_document_file`, `kin1_name`, `kin1_surname`, `kin1_personal_contact`, `kin1_work_contact`, `kin1_email`, `kin1_physical_address`, `kin1_relation`, `kin1_occupation`, `kin1_home_language`, `kin2_name`, `kin2_surname`, `kin2_personal_contact`, `kin2_work_contact`, `kin2_email`, `kin2_physical_address`, `kin2_relation`, `kin2_occupation`, `kin2_home_language`, `referral_source`, `referral_other`, `additional_notes`, `created_at`, `updated_at`) VALUES
(8, 'Nsuku Tsakelo Zinhle', 'Nkanyani', 'Female', '2007-12-02', '0614974255', 'zinhletsakelo@gmail.com', 'Hex river lifestyle estate \r\nArnoldstad road \r\n0299', 'Xitsonga', 'Exam Preparation', NULL, NULL, NULL, 'Online', 'Fields college', NULL, 'id_1770317740_6984e7ac22bb2.pdf', 'Tsakane', 'Nkanyani', '0659938292', NULL, 'Tsakane.patience@icloud.com', 'Hex river lifestyle estate \r\n0299 \r\nArnoldstad road', 'Mothers', 'Sales Consultant', 'Xitsonga', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Other', 'TikTok', NULL, '2026-02-05 18:55:40', '2026-02-05 18:55:40'),
(9, 'Merriam', 'Muntazer', 'Female', '2006-10-02', '0849692468', 'Merryfatima02@gmail.com', '1126 Zone 20 \r\nGa- rankuwa \r\nPretoria \r\n0208', 'English', 'Exam Preparation', NULL, NULL, NULL, 'Online', 'Laudium secondary school', 'results_1770352063_69856dbf73d32.pdf', 'id_1770352063_69856dbf74530.pdf', 'Emily', 'Muntazer', '0765048627', '0765048627', 'Emilymuntazer310@gmail.com', '1126 Zone 20 \r\nGa-Rankuwa \r\nPretoria \r\n0208', 'Mother', 'Cleaner', 'English', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Other', 'Tiktok', NULL, '2026-02-06 04:27:43', '2026-02-06 04:27:43'),
(10, 'Junior', 'Ndlovu', 'Male', '2007-12-21', '0674064230', 'Juniorndlovu485@gmail.com', '6 Sycamore street Ext 2 Johannesburg south Kibler park', 'English', 'Academic Support', NULL, NULL, NULL, 'Face to Face', 'Kibler Park Secondary school', NULL, NULL, 'Philani', 'Ndlovu', '0610134703', NULL, 'Philanindlovu485@gmail.com', '6 Sycamore street Ext 2 Johannesburg south Kibler park', 'Father', 'Club General Manager', 'English', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Other', 'Tiktok', NULL, '2026-02-06 12:17:40', '2026-02-06 12:17:40'),
(12, 'Kamogelo', 'Malema', 'Female', '2005-02-23', '0682202713', 'malemakamogelo821@gmail.com', '2291 Klipgat New Stand', 'Setswana', 'Full Tutoring', NULL, NULL, NULL, 'Face to Face', 'Hebron Technical and Commercial high', 'results_1770395685_698618251038c.pdf', 'id_1770395685_6986182510546.pdf', 'Mary', 'Malema', '0760367054', NULL, 'malemakamogelo821@gmail.com', '2291 Klipgat New Stand', 'Mother', 'Checkers hyper clerk', 'Setswana', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Google', NULL, NULL, '2026-02-06 16:34:45', '2026-02-06 16:34:45'),
(13, 'Toko', 'Makina', 'Female', '2006-08-04', '0834056048', 'tokotshepisho@gmail.com', '49 Schenti Crescent Street', 'Sepedi', 'Exam Preparation', NULL, NULL, NULL, 'Online', 'Hoerskool Noorderland', 'results_1770398715_698623fb26f86.pdf', 'id_1770398715_698623fb27823.pdf', 'Daniel', 'Makina', '0728459090', NULL, 'manganemakina@gmail.com', '49 Schenti Crescent Street', 'Father', 'Police Officer', 'Sepedi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Google', NULL, NULL, '2026-02-06 17:25:15', '2026-02-06 17:25:15'),
(14, 'Lindokuhle Meron', 'Mbethe', 'Female', '2006-08-23', '0791141905', 'thandolwethumbethe@gmail.com', 'Sakhile street \r\nStand no 1088\r\nSiyathuthuka \r\nBelfast \r\nMpumalanga \r\n1102', 'Isizulu', 'Full Tutoring', NULL, NULL, NULL, 'Face to Face', 'Belfast Academy', 'results_1770408493_69864a2d2df65.jpg', 'id_1770408493_69864a2d2e311.jpg', 'Ntombifuthi', 'Masango', '0727132222', NULL, 'masangontombi77@gmail.com', 'Sakhile street \r\nStand no 1088\r\nSiyathuthuka \r\nBelfast \r\nMpumalanga \r\n1102', 'Mother', 'Cashier', 'Isizulu', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Friend or Family', NULL, NULL, '2026-02-06 20:08:13', '2026-02-06 20:08:13'),
(15, 'Nelisiwe Reginah', 'Sikhakhane', 'Female', '2006-01-26', '+274156313', 'reggysikhakhane23@gmail.com', '3079 Sebenzisa drive, Kagiso 2,1755', 'IsiZulu', 'Exam Preparation', NULL, NULL, NULL, 'Online', 'Madiba Secondary School', NULL, NULL, 'Jabulile', 'Sikhakhane', '0724156313', NULL, 'reggysikhakhane23@gmail.com', '3079 Sebenzisa drive Kagiso 2', 'Mother', 'General Worker department of education', 'Isizulu', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Other', 'Tiktok', 'Hello I chose exam preparation as the was no option for registration I already have a tutor I just need assistance with being registered for Nov exams that\'s all .', '2026-02-12 11:41:23', '2026-02-12 11:41:23'),
(16, 'Nelisiwe Reginah', 'Sikhakhane', 'Female', '2006-01-26', '+274156313', 'reggysikhakhane23@gmail.com', '3079 Sebenzisa drive', 'IsiZulu', 'Exam Preparation', NULL, NULL, NULL, 'Online', 'Madiba Secondary School', NULL, NULL, 'Jabulile', 'Sikhakhane', '0724156313', '0724156313', 'reggysikhakhane23@gmail.com', '3079 Sebenzisa drive, Kagiso 2,1754', 'Mother', 'General Worker department of education', 'Isizulu', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Google', NULL, 'Hello I am seeking assistance with being registered for Nov/dec examinations for Mathematics I already have a tutor and do not seek classes.', '2026-02-12 11:45:55', '2026-02-12 11:45:55'),
(17, 'Miranda', 'Zwane', 'Female', '2005-06-13', '0663975565', 'mirandazwane34@gmail.com', '21293 Tsamaya Road \r\nMamelodi East\r\nPretoria \r\n0122', 'Xitsonga', 'Exam Preparation', NULL, NULL, NULL, 'Face to Face', 'Jafta Mahlangu', 'results_1771360336_6994d050103e5.pdf', 'id_1771360336_6994d05010f72.pdf', 'Ester', 'Themba', '0714402354', NULL, 'esterthemba1@gmail.com', '21293 Tsamaya Road \r\nMamelodi East\r\nPretoria\r\n0122', 'Mother', 'Unemployed', 'Xitsonga', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Friend or Family', NULL, NULL, '2026-02-17 20:32:16', '2026-02-17 20:32:16'),
(18, 'Sinazo Aphelele Nomnotho', 'Mdletshe', 'Female', '2007-08-08', '0765335804', 'sinazomdletshe08@gmail.com', '505 spuy street', 'Isizulu', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Glen Austin House', NULL, NULL, 'Bongiwe Patience', 'Mdletshe', '0725623083', NULL, 'bongiwe2mdletshe@gmail.com', '13117 Jikeleza St Ivory Park', 'Mother', 'Teacher', 'Isizulu', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Google', NULL, 'Exam Only', '2026-02-24 11:43:51', '2026-02-24 11:43:51'),
(20, 'Ntokozo Angel', 'Sibiya', 'Female', '2001-10-09', '0637718962', 'tmnguni622@gmail.com', '241 Duiker Avenue\r\nClarette Complex\r\nZwartkop Centurion', 'Isizulu', 'Exam Preparation', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Royal Schools Queens Private', NULL, NULL, 'Thelma Nomthandazo', 'Mnguni', '0765256083', '0860002526', 'ndaz084@icloud.com', '48 Steriling Road\r\nKosmasda\r\ncenturion\r\n0157', 'Mother', 'Miway Insuarance', 'Isizulu', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Google', NULL, NULL, '2026-02-24 12:06:46', '2026-02-24 12:06:46'),
(21, 'Reitumetse Evette', 'Mashala', 'Male', '2007-07-19', '0695379985', 'evemashreitu@gmail.com', 'Hammanskraal, Kekana Gardens\r\nBlock F 1565', 'Sepedi', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Hillview High School', NULL, NULL, 'Phuti', 'Mashala', '0724074422', NULL, 'percymildford@gmail.com', 'Hammanskraal, Kekana Gardens\r\nBlock F 1565', 'Father', 'FADT', 'Sepedi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-02-24 12:34:22', '2026-02-24 12:34:22'),
(22, 'Boitumelo Venusa', 'Nhamango', 'Female', '2006-10-30', '0607230131', 'boitumelovenusa@gmail.com', '4828 Ext 4\r\nSoshanguve South\r\nPretoria\r\n0152', 'Sepedi', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Hillview High School', NULL, NULL, 'Veronica', 'Nhamango', '0623118086', NULL, 'boitumelovenusa@gmail.com', '4828 Ext 4\r\nSoshanguve South\r\nPretoria\r\n0152', 'Mother', 'N/A', 'Sepedi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-02-24 12:47:34', '2026-02-24 12:47:34'),
(23, 'Mxolisi', 'Nkosi', 'Male', '2004-08-24', '0826198503', 'mxolisinkosi984@gmail.com', '1276 Legodi Street\r\nEbony Park ext 2\r\nMidrand', 'Isizulu', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Hillview High School', NULL, NULL, 'Thobile Favourite', 'Nkwana', '0665235190', '0685566734', 'thobilefavourite11@gmail.com', '1276 Legodi Street\r\nEbony Park ext 2\r\nMindrand', 'Mother', 'N/A', 'Isizulu', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Friend or Family', NULL, NULL, '2026-02-24 13:03:14', '2026-02-24 13:03:14'),
(24, 'Qalaba', 'Lulutho', 'Female', '2006-08-20', '0631885034', 'luluthoqalaba6@gmail.com', 'M103 The Hangar\r\nBosbok Nook\r\nCenturion 0157', 'Isixhosa', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Pretoria Instuit of learning', NULL, NULL, 'Sandile', 'Qalaba', '082447246', '0124005082', 'sandileqalaba@gmail.com', 'M103 The Hangar\r\nBosbok Nook\r\nCenturion 0157', 'Father', 'SAPS', 'Isixhosa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Friend or Family', NULL, NULL, '2026-02-24 13:20:29', '2026-02-24 13:20:29'),
(25, 'Bokang', 'Matsebe', 'Female', '2007-09-08', '0790187803', 'matsebabokang@gmail.com', 'N/A', 'Sepedi', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Bopedi Bapedi Secondary', NULL, NULL, 'Gloria', 'Matseba', '0713346687', '0713346687', 'joycelethabo@gmail.com', 'N/A', 'Mother', 'Teacher', 'Sepedi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-02-25 06:31:13', '2026-02-25 06:31:13'),
(26, 'Goitsimang Koketso', 'Mofokeng', 'Female', '2006-11-29', '0656685257', 'goitsimangm228@gmail.com', '09 Paun Street\r\nTHE ORCHARDS\r\n0182', 'Sesotho', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Nkgopoleng Secondary Secondary', NULL, NULL, 'Boitumelo', 'Mofokeng', '0722795681', '0722795681', 'boitumelohmofokeng@gmail.com', '09 Paun Street\r\nTHE ORCHARDS\r\n0182', 'Aunt', 'Dept of mineral & petroleum resources', 'Sesotho', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-02-25 06:41:22', '2026-02-25 06:41:22'),
(27, 'Ingam Sagwati', 'Mangcothwa', 'Female', '2006-07-10', '0622566799', 'mangcotywaingam@gmail.com', '886 Auar Avenue\r\nLotus Gardens \r\nPretoria', 'Xhosa', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Lotus Secondary Secondary', NULL, NULL, 'Phumela', 'Mangcothwa', '0123536199', '0123536199', 'mangcotywap@saps.gov.za', '886 Auar Avenue\r\nLotus Gardens \r\nPretoria', 'Mother', 'SAPS', 'Xhosa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Other', 'Word of Mouth', NULL, '2026-02-25 06:57:56', '2026-02-25 06:57:56'),
(28, 'Lindeka Nomathemba', 'Rangaza', 'Female', '2002-03-28', '0659144456', 'lindekarangaza19@gmail.com', '6397 Maphisa Road\r\nPhahameng\r\n9323', 'IsiXhosa', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Hoerskool bloemfontein high school', NULL, NULL, 'Paulina', 'Rangaza', '0733567524', '0514342029', 'lungirangaza@gmail.com', '6397 Maphisa Road\r\nPhahameng\r\n9323', 'Mother', 'Teacher', 'IsiXhosa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Google', NULL, NULL, '2026-02-25 07:20:28', '2026-02-25 07:20:28'),
(29, 'Lindeka Nomathemba', 'Rangaza', 'Female', '2002-03-28', '0659144456', 'lindekarangaza19@gmail.com', '6397 Maphisa Road\r\nPhahameng\r\n9323', 'IsiXhosa', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Hoerskool bloemfontein high school', NULL, NULL, 'Paulina', 'Rangaza', '0733567524', '0514342029', 'lungirangaza@gmail.com', '6397 Maphisa Road\r\nPhahameng\r\n9323', 'Mother', 'Teacher', 'IsiXhosa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Google', NULL, NULL, '2026-02-25 07:24:46', '2026-02-25 07:24:46'),
(30, 'Lindokuhle Ntokozo', 'Mtsweni', 'Female', '2008-01-10', '0655394097', 'mtsweinonhlanhla832@gmail.com', '33 Kalkoen Street\r\nMonument Park Ext\r\nPretoria', 'IsiNdebele', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Hlonipho Secondary School', NULL, NULL, 'Nonhlanhla', 'Mtsweni', '0845969012', '0845969012', 'gugulethumtsweni49@gmail.com', '33 Kalkoen Street\r\nMonument Park Ext\r\nPretoria', 'Mother', 'N/A', 'Isindebele', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Google', NULL, NULL, '2026-02-25 07:36:01', '2026-02-25 07:36:01'),
(31, 'Lindokuhle Ntokozo', 'Mtsweni', 'Female', '2008-01-10', '0655394097', 'mtsweinonhlanhla832@gmail.com', '33 Kalkoen Street\r\nMonument Park Ext\r\nPretoria', 'IsiNdebele', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Hlonipho Secondary School', NULL, NULL, 'Nonhlanhla', 'Mtsweni', '0845969012', '0845969012', 'gugulethumtsweni49@gmail.com', '33 Kalkoen Street\r\nMonument Park Ext\r\nPretoria', 'Mother', 'N/A', 'Isindebele', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Google', NULL, NULL, '2026-02-25 07:47:11', '2026-02-25 07:47:11'),
(32, 'Naledi Abelinan', 'Lehutjo', 'Female', '2008-03-01', '0798723173', 'naledilehutjo57@gmail.com', '104 Kopereend Sreet\r\nDorandia\r\n0182', 'IsiNdebele', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Hoerskool Gerrit Maritz', NULL, NULL, 'Dilomong Maureen', 'Lehutjo', '0726006292', '0125494594', 'dilomanglehutjo@gmail.com', '104 Kopereend Sreet\r\nDorandia\r\n0182', 'Mother', 'N/A', 'Sesotho', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Friend or Family', NULL, NULL, '2026-02-25 08:02:35', '2026-02-25 08:02:35'),
(33, 'Lethabo Elizabeth', 'Tolo', 'Female', '2007-02-04', '0698695850', 'kelebogile.tolo@gmail.com', '14009 Molomo Street\r\nMamelodi East', 'Sotho', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Hoerskool Voortrekkerhoogte', NULL, NULL, 'Thabo Jan', 'Tolo', '0827572646', '0128037975', 'Thabojantolo@gmail.com', '14009 Molomo Street\r\nMamelodi East', 'Uncle', 'N/A', 'Sesotho', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Friend or Family', NULL, NULL, '2026-02-25 09:20:12', '2026-02-25 09:20:12'),
(34, 'Keamogetse Hunadi', 'Maleka', 'Female', '2007-04-29', '0670607691', 'keamogetsemaleka1@gmail.com', '16 Speleboom ave\r\namandasig\r\n0182', 'English', 'Academic Support', 'Supplementary', NULL, NULL, 'Face to Face', 'Daspoort Secondary', NULL, NULL, 'Ngwanabanna', 'Maleka', '0798838334', '0836444032', 'nnomaloy@gmail.com', '16 Speleboom ave\r\namandasig\r\n0182', 'Father', 'N/A', 'Sepedi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Google', NULL, NULL, '2026-02-25 09:41:24', '2026-02-25 09:41:24'),
(35, 'Thobile Favorite', 'Nkwana', 'Female', '1986-07-24', '0665235190', 'thobilefavouri11@gmail.com', '1276 legedi street Ebony park Ext2 Mindrand', 'sotho', 'Exam Preparation', 'Matric Amended', NULL, NULL, 'Online', 'n/a', NULL, NULL, 'noko zacharia', 'nkwana', '0766109644', NULL, 'noko.nkwana.nz@gmail.com', '1276 legedi street Ebony park Ext2 Mindrand', 'husband', 'na', 'sotho', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Friend or Family', NULL, NULL, '2026-02-25 09:49:43', '2026-02-25 09:49:43'),
(36, 'Potego Malota', 'Monoge', 'Male', '2005-06-02', '0725153683', 'potego0206@icloud.com', '2 Implala Road\r\nPylpunto 276 JR\r\nPretoria', 'English', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Makwetle Secondary', NULL, NULL, 'Sekweleti Alpheus', 'Phoku', '0839568088', '0839568088', 'alpheus.phoku@gmail.com', 'N/A', 'Father', 'miner', 'Sepedi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-02-25 09:51:18', '2026-02-25 09:51:18'),
(37, 'sharon', 'Manganye', 'Female', '2002-09-08', '0714691589', 'Sharonmanganye850@gmail.com', 'na', 'Tsonga', 'Exam Preparation', 'Matric Amended', NULL, NULL, 'Online', 'na', NULL, NULL, 'Minah', 'Mophuting', '0790799643', NULL, 'Sharonmanganye850@gmail.com', 'na', 'sister', 'na', 'tsonga', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Google', NULL, NULL, '2026-02-25 09:58:25', '2026-02-25 09:58:25'),
(38, 'Phumudzo Confidence', 'Mbave', 'Female', '2006-09-14', '0798490696', 'mbavephumudzo@gmail.com', '310 Wovie street\r\nPretoria Town Land', 'Tshivenda', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Mbilwi Secondary School', NULL, NULL, 'Rambela Ronald', 'Mbave', '0733330120', '0123589999', 'ronaldmbave85@gmail.com', '310 Wovie street\r\nPretoria Town Land', 'Father', 'City of tshwane', 'Tshivenda', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-02-25 11:03:45', '2026-02-25 11:03:45'),
(39, 'Skhanyiso Clive', 'Poolo', 'Male', '2006-01-10', '0631219909', 'skhanyisopoolo137@gmail.com', '8194 Mahatla st\r\nMabopane, Morula view\r\n0190', 'English', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Hoerskool Hercules', NULL, NULL, 'Daphney', 'Poolo', '0733468893', '0127205197', 'Daphney.poolo@gmail.com', '8194 Mahatla st\r\nMabopane, Morula view\r\n0190', 'Mother', 'Teacher', 'English', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-02-25 11:22:58', '2026-02-25 11:22:58'),
(40, 'Phathu', 'Sadiki', 'Male', '2006-08-24', '0683739303', 'phathusadiki70@gmail.com', '31 Marlotter Street\r\nThe Reedo\r\n0158', 'English', 'Full Tutoring', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'Uitsig High School', NULL, NULL, 'Victor', 'Sadiki', '0615877818', '0615877818', 'vimsadiki@gmail.com', '31 Marlotter Street\r\nThe Reedo\r\n0158', 'Father', 'N/A', 'English', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-02-25 12:27:24', '2026-02-25 12:27:24'),
(41, 'Takalani', 'Davhana', 'Female', '2007-09-16', '0768455631', 'rofhiwatakalani516@gmail.com', '124 Kestrel Ave, The Reeds, Centurion.', 'Tshivenda', 'Full Tutoring', 'Supplementary', NULL, NULL, 'Face to Face', 'Breber High School', NULL, NULL, 'Mathari', 'Davhana', '0764200571', '0764200571', 'matharidavhana@gmail.com', '124 Kestrel Ave, The Reeds, Centurion.', 'Mother', 'Health Care', 'Tsivenda', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Friend or Family', NULL, NULL, '2026-02-25 12:51:49', '2026-02-25 12:51:49'),
(42, 'Ledwaba', 'Bonolo', 'Female', '2007-09-01', '0829324142', 'bonolo610@gmail.com', '625 Joseph Bosman str, Silverton', 'English', 'Full Tutoring', 'Supplementary', NULL, NULL, 'Face to Face', 'Breber High School', NULL, NULL, 'Suzan', 'Ledwaba', '0842459717', '0123546755', 'suzan.ledwaba@gauteng.gov.za', '625 Joseph Bosman str, Silverton', 'Mother', 'Health Care', 'English', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Friend or Family', NULL, NULL, '2026-02-25 13:07:26', '2026-02-25 13:07:26'),
(43, 'Mpho', 'Letsoalo', 'Female', '2007-04-27', '0720312993', 'mpholetsoalo0@gmail.com', '56 Melville Avenue, Pierre\r\nVan Ryneveld, Centurion\r\n0157', 'English', 'Full Tutoring', 'Supplementary', NULL, NULL, 'Face to Face', 'Lyttelton Manor High School', NULL, NULL, 'Ntloalefu Julia', 'Letsoalo', '0834466149', '0834466149', 'julia.letsoalo@gauteng.gov.za', '56 Melville Avenue, Pierre\r\nVan Ryneveld, Centurion\r\n0157', 'Mother', 'Department of community safety', 'English', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-02-26 06:19:37', '2026-02-26 06:19:37'),
(44, 'Makau', 'Masemola', 'Female', '2007-07-13', '0765987734', 'masemolamakau07@gmail.com', '487 Koedoesner Avenue\r\nWaterkloof Ridge, Pretoria\r\n0187, South Africa', 'Sepedi', 'Full Tutoring', 'Supplementary', NULL, NULL, 'Face to Face', 'Rantobeng secondary School', NULL, NULL, 'Maite Faith', 'Masemola', '0795239295', '0641624371', 'maitemasemola@gmail.com', '487 Koedoesner Avenue\r\nWaterkloof Ridge, Pretoria\r\n0187, South Africa', 'Mother', 'Teacher', 'Sepedi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-02-26 06:28:00', '2026-02-26 06:28:00'),
(45, 'Zwivhuya', 'Mukwevho', 'Female', '2008-04-11', '0761808046', 'zwivhuya2008@gmail.com', 'none', 'Tshivenda', 'Full Tutoring', 'Supplementary', NULL, NULL, 'Face to Face', 'Hoerskool Longenhoven', NULL, NULL, 'Khathutshelo', 'Makhado', '0799230971', '0799230971', 'kmmdesigns@gmail.com', 'none', 'Mother', 'Designer', 'Tshivenda', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-02-26 06:44:24', '2026-02-26 06:44:24'),
(46, 'Lehlogonolo Jack', 'Tefu', 'Male', '2007-07-04', '0820862328', 'hlogitefu7@gmail.com', '0814 Don john street\r\nmonovoni\r\nsevilla Estate', 'Sepedi', 'Full Tutoring', 'Supplementary', NULL, NULL, 'Face to Face', 'Amity International school', NULL, NULL, 'Esther', 'Tefu', '082853902', '0799230971', 'kmmdesigns@gmail.com', '0814 Don john street\r\nmonovoni\r\nsevilla Estate', 'Mother', 'Designer', 'Tshivenda', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-02-26 07:49:48', '2026-02-26 07:59:35'),
(47, 'Andrea Makanaka', 'Mangwende', 'Female', '2007-03-18', '0671337199', 'mangwende@gmail.com', '121 Nutmeg Ave\r\nNewlands\r\nPretoria', 'N/A', 'Full Tutoring', 'Supplementary', NULL, NULL, 'Face to Face', 'Cornerstone College', NULL, NULL, 'Shupi Andrew', 'Mangwende', '0788332201', '0788838206', 'mangweshupai@gmail.com', '121 Nutmeg Ave\r\nNewlands\r\nPretoria', 'Father', 'Not applicable', 'Not Applicable', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-02-26 08:17:06', '2026-02-26 08:17:06'),
(48, 'Andrea Makanaka', 'Mangwende', 'Female', '2007-03-18', '0671337199', 'mangwende@gmail.com', '121 Nutmeg Ave\r\nNewlands\r\nPretoria', 'N/A', 'Full Tutoring', 'Supplementary', NULL, NULL, 'Face to Face', 'Cornerstone College', NULL, NULL, 'Shupi Andrew', 'Mangwende', '0788332201', '0788838206', 'mangweshupai@gmail.com', '121 Nutmeg Ave\r\nNewlands\r\nPretoria', 'Father', 'Not applicable', 'Not Applicable', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-02-26 08:22:46', '2026-02-26 08:22:46'),
(49, 'Karabo', 'Miners', 'Female', '2007-03-24', '0724951723', 'karabominers@gmail.com', 'Not applicable', 'English', 'Full Tutoring', 'Supplementary', NULL, NULL, 'Face to Face', 'Lyttelton Manor High School', NULL, NULL, 'Mamponeng', 'Miners', '0845276181', '0123552547', 'carominers@yahoo.com', 'Not Applicable', 'Mother', 'Army', 'English', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Friend or Family', NULL, NULL, '2026-02-26 08:32:36', '2026-02-26 08:32:36'),
(50, 'Oarabile Mokone', 'Mokone', 'Female', '2007-11-27', '0671997939', 'mokoneoarabile9@gmail.com', 'Arundo Estate\r\n21 Avignow\r\nCenturion 0157', 'English', 'Full Tutoring', 'Supplementary', NULL, NULL, 'Face to Face', 'Pretoria High school for girls', NULL, NULL, 'Samkeletswe Hapiness', 'Shabalala', '0674172829', '0829449071', 'lethoasanda@gmail.com', 'Arundo Estate\r\n21 Avignow\r\nCenturion 0157', 'Mother', 'Department of precidency', 'English', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Other', 'Word of Mouth', NULL, '2026-02-26 08:45:58', '2026-02-26 08:45:58'),
(51, 'Grace Fhulufelo', 'Mbarga', 'Female', '2008-02-07', '0822904157', 'graciembarga@gmail.com', '0054 Philresa\r\n504 Jorrisen street\r\nsunnyside, Pretoria\r\n0002', 'English', 'Full Tutoring', 'Supplementary', NULL, NULL, 'Face to Face', 'Pro Arte Alphen Park', NULL, NULL, 'fhulufelo Faith', 'Ramutsindela', '0766113926', '0766113926', 'framustindela@yahoo.co.za', '0054 Philresa\r\n504 Jorrisen street\r\nsunnyside, Pretoria\r\n0002', 'Mother', 'Not applicable', 'English', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-02-26 08:54:56', '2026-02-26 08:54:56'),
(52, 'Kenaleng', 'Maloka', 'Male', '2000-04-30', '0763803862', 'kenamaloka2@gmail.com', 'Pretoria', 'Sepedi', 'Full Tutoring', 'General', NULL, NULL, 'Face to Face', 'Northern Academy', NULL, NULL, 'Judas', 'Mashabela', '0763803862', '0120034506', 'sjdmashabela@gmail.com', 'Pretoria', 'Parent', 'Tutor', 'Sepedi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Other', 'TEST', NULL, '2026-03-03 15:43:02', '2026-03-03 15:58:48'),
(53, 'Judas', 'Mashabela', 'Male', '1992-03-04', '0763803862', 'sjdmashabela@gmail.com', 'Pretoria', 'Sepedi', 'Full Tutoring', 'General', NULL, NULL, 'Face to Face', 'N/A', NULL, NULL, 'Moeketsi', 'Marake', '234548936', '218231681', 'jdt@gmail.com', 'Pretoria', 'Fathern', 'Directior', 'Sepedi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Google', NULL, 'Pretroria', '2026-03-05 17:09:18', '2026-03-05 17:09:18'),
(54, 'Perseverance', 'Manhica', 'Female', '2007-06-09', '0636066236', 'p_manhica@icloud.com', 'Tsamaya Road', 'English', 'Full Tutoring', 'General', NULL, NULL, 'Face to Face', 'FH Ondendaal', NULL, NULL, 'Monyako Friedah', 'Manhica', '0784763364', '0128418396', 'friedahphakane79@gmail.com', 'xxx', 'Mother', 'xxx', 'xxxx', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Google', NULL, NULL, '2026-03-06 11:07:56', '2026-03-06 11:07:56'),
(55, 'Matsoma', 'Sefala', 'Female', '2008-11-05', '06361669', 'matsomagaesefala@gmail.com', 'Magalieskruin', 'English', 'Full Tutoring', 'General', NULL, NULL, 'Face to Face', 'Hoerskool FH Ondendaal', NULL, NULL, 'Adelide', 'Safala', '048530383630', '84778347389', 'xxxSDJPD@gmail.com', 'xxx', 'Mother', 'xxx', 'xxx', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Other', 'TIKTOK', 'xxX', '2026-03-06 13:29:51', '2026-03-06 13:29:51'),
(56, 'Lithokuhle Siyamtahanda', 'Shabalala', 'Female', '2007-02-10', '0662362696', 'siyaletho2@gmail.com', 'CENTURION', 'English', 'Full Tutoring', 'General', NULL, NULL, 'Face to Face', 'Pretoria High School for Girls', NULL, NULL, 'Samkelesiwe Hapiness', 'Shabalala', '0829449071', '0674172829', 'lethoa.asanda@gmail.com', 'Centurion', 'Mother', 'xxx', 'xxx', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Other', 'TikTok', NULL, '2026-03-07 11:54:12', '2026-03-07 11:54:12'),
(57, '70qkjcv4c', '5io98d', 'Other', '2026-03-08', '394558844210', 'r6167yy11@18hy2.com', '2hupby', 'u25qlw', NULL, 'General', NULL, NULL, 'Home Tutoring', '399qv1', 'results_1772973309_69ad6cfd9072f.php', 'id_1772973309_69ad6cfd9084c.php', 'p6re8u', '00f55d', '394558844210', '394558844210', '1ww5rtiw5@wchg1.com', 'n4bfzv', 'uljg3i', 'zvni6j', 'wlxq3x', 'd6jz0a', '3so5uo', '394558844210', '394558844210', 'hvoh2218l@vca3j.com', 'bakwvu', 'cjer31', '00q0sc', 'bmqqi6', 'Other', '4kn9a3', '5gxa0l', '2026-03-08 12:35:09', '2026-03-08 12:35:09'),
(58, 'rfug18ia9', '3752c1', 'Other', '2026-03-08', '947107492956', 'dvqnfu7rx@g399s.com', 'pdij0f', 'ww8x2a', NULL, 'General', NULL, NULL, 'Home Tutoring', 'heu142', 'results_1772973312_69ad6d00b3f80.phtml', 'id_1772973312_69ad6d00b406c.phtml', '8owkg7', 'oyoa4w', '947107492956', '947107492956', '5g3lii8zh@0k372.com', 'jm3nys', 'szra0g', 'igrhgx', '7jdybh', 'msc3ak', 'a9r9ko', '947107492956', '947107492956', 'wa5hnscw0@yyf8l.com', 'ut157d', 'e8zkhz', 'p9o8le', '7g3kv1', 'Other', 'v16tfv', 'pyrzjb', '2026-03-08 12:35:12', '2026-03-08 12:35:12'),
(59, 'xhgdflnpl', 'mr83ro', 'Other', '2026-03-08', '677327436113', '7bahkku3s@8tx0w.com', '6cy2ft', 'iv3k1z', NULL, 'General', NULL, NULL, 'Home Tutoring', '1bb6jw', 'results_1772973315_69ad6d03de570.jpg', 'id_1772973315_69ad6d03de6c4.jpg', 'yhme3r', '59qmqe', '677327436113', '677327436113', 'e5800jt4u@a6eld.com', 'o4mm56', 'f3n9bi', 'tvl5ve', 'vdoy3l', '9x9lu6', 'od4e5g', '677327436113', '677327436113', 'ugm9dxp2p@ctgsd.com', 'uhpck2', 'cgqr8d', 'f5z12n', 'vqpfbn', 'Other', '6nml4o', 'dh3jwb', '2026-03-08 12:35:15', '2026-03-08 12:35:15'),
(60, 'Nhlanhla', 'Sibanda', 'Male', '2006-12-24', '0747710155', 'nhlanhlasibande@gmail.com', '693 Section C\r\nMamelodi West\r\n0122', 'zulu', 'Academic Support', 'Matric Upgrade', NULL, NULL, 'Face to Face', 'CR.Swart', NULL, NULL, 'S.V', 'Sibande', '0725558201', '0725558201', 'nhlanhlasibande@gmail.com', '693 Section C\r\nMamelodi West\r\n0122', 'Father', 'N/A', 'Zulu', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'School', NULL, NULL, '2026-03-09 07:16:31', '2026-03-09 07:16:31'),
(61, 'Boikgantsho', 'Mashigoane', 'Female', '2008-02-19', '0713654642', 'kgantshoart@gmail.com', '70 Jan Coetzee street Jan Niemand Park', 'Sepedi', 'Full Tutoring', 'General', NULL, NULL, 'Face to Face', 'Hoerskool F H Odendaal', NULL, 'id_1773069940_69aee674d2893.pdf', 'Lebogang', 'Mashigoane', '0763211828', NULL, 'immaculatemashigoane@gmail.com', '70 Jan Coetzee street Jan Niemand Park', 'Mother', 'Nurse', 'Sepedi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Friend or Family', NULL, NULL, '2026-03-09 15:25:40', '2026-03-09 15:25:40'),
(62, 'Karabelo', 'Mbi', 'Female', '2006-02-17', '+27699527100', 'karabelombi@gmail.com', 'E11423 zone5 Thaba nchu', 'Karabelo Mbi', 'Full Tutoring', 'General', NULL, 9, 'Online', 'Moroka high school', NULL, NULL, 'Karabelo', 'Mbi', '0699527100', '0835821343', 'karabelombi@gmail.com', 'E11423 Thaba Nchu zone 5', 'Karabelo Mbi', 'Karabelo Mbi', 'Setswana', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Other', 'Tiktok', NULL, '2026-03-12 09:12:28', '2026-03-12 09:12:28'),
(63, 'Matsekoleng', 'Thembi', 'Female', '2006-09-05', '0727242741', 'matsekolengthembi@gmail.com', '38622 Ext 18\r\nMamelodi', 'Sepedi', 'Academic Support', 'Matric Upgrade', NULL, 9, 'Face to Face', 'Sepheu Moleke Secondary school', NULL, NULL, 'Raseekele Thuso', 'Matsekoleng', '0765450695', '0124434082', 'thuso19877@gmail.com', 'Mamelodi ext 8', 'Mother', 'N/A', 'Sepedi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-03-12 10:33:34', '2026-03-12 10:33:34'),
(64, 'Tholoana Kutluano', 'Koloti', 'Female', '2007-07-14', '0796942820', 'kutloanokoloti@gmail.com', '2 Iridium street\r\nsteelpark\r\nVereeneging', 'Sotho', 'Full Tutoring', 'Matric Upgrade', 29, 12, 'Face to Face', 'Sasolburg High School', NULL, NULL, 'Seabi Alitiah', 'Koloti', '0842510886', '0163702274', 'seabik77@gmail.com', '2 Iridium street\r\nsteelpark\r\nVereeneging', 'Mother', 'Correctional services', 'Sotho', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-03-16 08:05:23', '2026-03-16 08:05:23'),
(65, 'Paballo', 'Serobe', 'Female', '2007-06-07', '0797019249', 'paballoserobe@gmail.com', '2 Iridium street\r\nsteelpark\r\nVereeneging', 'Sotho', 'Full Tutoring', 'Matric Upgrade', 29, 12, 'Face to Face', 'Vaalpark High School', NULL, NULL, 'Mpai', 'Serobe', '0765619955', '0163702274', 'serobempaipaballo@gmail.com', '2 Iridium street\r\nsteelpark\r\nVereeneging', 'Mother', 'Correctional services', 'Sotho', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Facebook', NULL, NULL, '2026-03-16 08:12:29', '2026-03-16 08:12:29');

-- --------------------------------------------------------

--
-- Table structure for table `student_attendance`
--

CREATE TABLE `student_attendance` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `attendance_date` date NOT NULL,
  `status` enum('Present','Absent') NOT NULL DEFAULT 'Absent',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_fee_records`
--

CREATE TABLE `student_fee_records` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `period` varchar(100) NOT NULL,
  `amount_due` decimal(10,2) NOT NULL DEFAULT 0.00,
  `amount_paid` decimal(10,2) NOT NULL DEFAULT 0.00,
  `notes` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_subjects`
--

CREATE TABLE `student_subjects` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_subjects`
--

INSERT INTO `student_subjects` (`id`, `student_id`, `subject_id`) VALUES
(7, 8, 14),
(8, 8, 2),
(9, 9, 1),
(10, 10, 13),
(11, 10, 1),
(12, 10, 2),
(14, 12, 1),
(15, 12, 13),
(16, 13, 13),
(17, 13, 1),
(18, 14, 1),
(19, 14, 13),
(20, 15, 1),
(21, 16, 1),
(22, 17, 1),
(23, 17, 14),
(24, 17, 13),
(25, 18, 1),
(26, 18, 2),
(27, 18, 20),
(28, 18, 14),
(34, 20, 2),
(35, 20, 1),
(36, 20, 13),
(37, 20, 14),
(38, 20, 16),
(41, 22, 1),
(42, 23, 13),
(43, 23, 19),
(44, 24, 13),
(45, 24, 1),
(46, 24, 14),
(47, 21, 2),
(48, 21, 22),
(49, 25, 1),
(50, 25, 13),
(51, 26, 22),
(52, 26, 19),
(53, 26, 18),
(54, 26, 17),
(55, 27, 13),
(56, 27, 1),
(57, 27, 3),
(58, 28, 1),
(59, 28, 14),
(60, 28, 13),
(61, 29, 1),
(62, 29, 14),
(63, 29, 13),
(64, 30, 1),
(65, 30, 13),
(66, 31, 1),
(67, 31, 13),
(68, 32, 1),
(69, 33, 1),
(70, 33, 13),
(71, 34, 1),
(72, 34, 13),
(74, 36, 1),
(75, 35, 16),
(76, 35, 24),
(77, 37, 1),
(78, 37, 13),
(79, 37, 14),
(80, 38, 1),
(81, 38, 13),
(82, 39, 1),
(83, 39, 13),
(84, 40, 1),
(85, 40, 18),
(86, 41, 1),
(87, 41, 13),
(88, 42, 1),
(89, 42, 13),
(90, 43, 1),
(91, 43, 13),
(94, 45, 1),
(97, 46, 19),
(98, 46, 1),
(99, 47, 1),
(100, 47, 13),
(101, 48, 1),
(102, 48, 13),
(103, 49, 1),
(104, 49, 13),
(105, 50, 1),
(106, 50, 13),
(107, 51, 1),
(108, 51, 13),
(113, 52, 1),
(114, 52, 13),
(117, 53, 43),
(118, 53, 19),
(119, 53, 1),
(120, 53, 13),
(124, 44, 25),
(125, 44, 1),
(126, 44, 37),
(127, 44, 13),
(128, 54, 1),
(129, 55, 1),
(130, 55, 13),
(131, 56, 1),
(132, 56, 13),
(133, 60, 1),
(134, 61, 1),
(135, 61, 13),
(136, 62, 14),
(137, 62, 2),
(138, 62, 1),
(139, 62, 13),
(140, 63, 13),
(141, 64, 1),
(142, 64, 13),
(143, 65, 1),
(144, 65, 13);

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `id` int(11) NOT NULL,
  `subject_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`id`, `subject_name`, `description`, `created_at`) VALUES
(1, 'Mathematics', 'Mathematics subject', '2026-01-24 15:47:36'),
(2, 'English', 'English language and literature', '2026-01-24 15:47:36'),
(3, 'Afrikaans', 'Afrikaans language', '2026-01-24 15:47:36'),
(4, 'isiZulu', 'isiZulu language', '2026-01-24 15:47:36'),
(5, 'isiXhosa', 'isiXhosa language', '2026-01-24 15:47:36'),
(6, 'Sesotho', 'Sesotho language', '2026-01-24 15:47:36'),
(7, 'Setswana', 'Setswana language', '2026-01-24 15:47:36'),
(8, 'Sepedi', 'Sepedi language', '2026-01-24 15:47:36'),
(9, 'Tswana', 'Tswana language', '2026-01-24 15:47:36'),
(10, 'Xitsonga', 'Xitsonga language', '2026-01-24 15:47:36'),
(11, 'siSwati', 'siSwati language', '2026-01-24 15:47:36'),
(12, 'Ndebele', 'Ndebele language', '2026-01-24 15:47:36'),
(13, 'Physical Science', 'Physics and Chemistry', '2026-01-24 15:47:36'),
(14, 'Life Sciences', 'Biology', '2026-01-24 15:47:36'),
(15, 'Geography', 'Geography', '2026-01-24 15:47:36'),
(16, 'History', 'History', '2026-01-24 15:47:36'),
(17, 'Economics', 'Economics', '2026-01-24 15:47:36'),
(18, 'Business Studies', 'Business Studies', '2026-01-24 15:47:36'),
(19, 'Accounting', 'Accounting', '2026-01-24 15:47:36'),
(20, 'Physical Education', 'Physical Education', '2026-01-24 15:47:36'),
(21, 'Life Orientation', 'Life Orientation', '2026-01-24 15:47:36'),
(22, 'Mathematical Literacy', '', '2026-02-25 06:20:32'),
(23, 'Mathematical Literacy', '', '2026-02-25 07:05:14'),
(24, 'Religious Studies', 'Religious Studies', '2026-02-25 09:50:34'),
(25, 'Mathematics', 'Mathematics subject', '2026-03-04 08:02:10'),
(26, 'English', 'English language and literature', '2026-03-04 08:02:10'),
(27, 'Afrikaans', 'Afrikaans language', '2026-03-04 08:02:10'),
(28, 'isiZulu', 'isiZulu language', '2026-03-04 08:02:10'),
(29, 'isiXhosa', 'isiXhosa language', '2026-03-04 08:02:10'),
(30, 'Sesotho', 'Sesotho language', '2026-03-04 08:02:10'),
(31, 'Setswana', 'Setswana language', '2026-03-04 08:02:10'),
(32, 'Sepedi', 'Sepedi language', '2026-03-04 08:02:10'),
(33, 'Tswana', 'Tswana language', '2026-03-04 08:02:10'),
(34, 'Xitsonga', 'Xitsonga language', '2026-03-04 08:02:10'),
(35, 'siSwati', 'siSwati language', '2026-03-04 08:02:10'),
(36, 'Ndebele', 'Ndebele language', '2026-03-04 08:02:10'),
(37, 'Physical Science', 'Physics and Chemistry', '2026-03-04 08:02:10'),
(38, 'Life Sciences', 'Biology', '2026-03-04 08:02:10'),
(39, 'Geography', 'Geography', '2026-03-04 08:02:10'),
(40, 'History', 'History', '2026-03-04 08:02:10'),
(41, 'Economics', 'Economics', '2026-03-04 08:02:10'),
(42, 'Business Studies', 'Business Studies', '2026-03-04 08:02:10'),
(43, 'Accounting', 'Accounting', '2026-03-04 08:02:10'),
(44, 'Physical Education', 'Physical Education', '2026-03-04 08:02:10'),
(45, 'Life Orientation', 'Life Orientation', '2026-03-04 08:02:10');

-- --------------------------------------------------------

--
-- Table structure for table `teacher_attendance`
--

CREATE TABLE `teacher_attendance` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `attendance_date` date NOT NULL,
  `status` enum('Present','Absent') NOT NULL DEFAULT 'Absent',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `timetable`
--

CREATE TABLE `timetable` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `day_of_week` enum('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday') NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `timetable`
--

INSERT INTO `timetable` (`id`, `tutor_id`, `subject_id`, `day_of_week`, `start_time`, `end_time`, `created_at`) VALUES
(6, 3, 2, 'Monday', '10:30:00', '12:30:00', '2026-03-10 12:16:47'),
(7, 3, 2, 'Thursday', '13:00:00', '15:00:00', '2026-03-10 12:17:39'),
(10, 2, 38, 'Monday', '13:00:00', '15:00:00', '2026-03-10 12:23:37'),
(11, 2, 14, 'Thursday', '08:00:00', '10:00:00', '2026-03-10 12:26:02'),
(12, 2, 37, 'Monday', '10:30:00', '12:30:00', '2026-03-10 12:26:40'),
(13, 2, 37, 'Monday', '08:00:00', '10:00:00', '2026-03-10 12:27:08'),
(14, 2, 13, 'Wednesday', '10:30:00', '12:30:00', '2026-03-10 12:28:06'),
(15, 2, 13, 'Wednesday', '13:00:00', '15:00:00', '2026-03-10 12:29:11'),
(16, 1, 25, 'Monday', '13:00:00', '15:00:00', '2026-03-10 12:30:45'),
(17, 1, 25, 'Wednesday', '13:00:00', '15:00:00', '2026-03-10 12:31:36'),
(18, 1, 25, 'Tuesday', '08:00:00', '10:00:00', '2026-03-10 12:32:12'),
(19, 1, 1, 'Friday', '10:30:00', '12:30:00', '2026-03-10 12:33:06'),
(20, 6, 23, 'Wednesday', '08:00:00', '10:00:00', '2026-03-10 12:33:49'),
(21, 6, 23, 'Friday', '08:00:00', '10:00:00', '2026-03-10 12:34:15'),
(22, 2, 37, 'Saturday', '08:00:00', '10:00:00', '2026-03-10 12:36:45'),
(23, 1, 25, 'Saturday', '10:30:00', '12:30:00', '2026-03-10 12:37:21'),
(24, 5, 30, 'Wednesday', '13:00:00', '13:05:00', '2026-03-11 11:00:06');

-- --------------------------------------------------------

--
-- Table structure for table `tutors`
--

CREATE TABLE `tutors` (
  `id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `qualifications` text DEFAULT NULL,
  `experience_years` int(11) DEFAULT NULL,
  `specialization` varchar(255) DEFAULT NULL,
  `availability` text DEFAULT NULL,
  `hourly_rate` decimal(10,2) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tutors`
--

INSERT INTO `tutors` (`id`, `first_name`, `last_name`, `email`, `password_hash`, `phone`, `qualifications`, `experience_years`, `specialization`, `availability`, `hourly_rate`, `profile_image`, `created_at`, `updated_at`) VALUES
(1, 'Moeketsi', 'Marake', 'omasamarake49@gmail.com', NULL, '0727344266', NULL, NULL, NULL, NULL, NULL, NULL, '2026-02-16 12:46:16', '2026-02-16 12:46:16'),
(2, 'Amogelang', 'Mosako', 'amogelang1@jdtutoring.co.za', NULL, '0673799122', NULL, NULL, NULL, NULL, NULL, NULL, '2026-02-18 09:44:05', '2026-02-18 12:21:40'),
(3, 'Kgothatso', 'Mohlahlo', 'kgothatso@jdtutoring.co.za', NULL, '0699569963', NULL, NULL, NULL, NULL, NULL, NULL, '2026-02-18 09:52:52', '2026-02-23 08:28:59'),
(4, 'Nokuphiwa', 'Mthembu', 'nokuphiwa@jdtutoring.co.za', NULL, '0662040654', NULL, NULL, NULL, NULL, NULL, NULL, '2026-02-18 09:59:14', '2026-02-18 09:59:14'),
(5, 'gundo', 'g', 'gundondou000@gmail.com', NULL, '0822846496', NULL, NULL, NULL, NULL, NULL, NULL, '2026-02-19 07:51:19', '2026-02-19 07:51:19'),
(6, 'Judas ', 'Mashabela', 'sjdmashabela@gmail.com', NULL, '0763803862', NULL, NULL, NULL, NULL, NULL, NULL, '2026-03-03 10:13:56', '2026-03-03 10:13:56');

-- --------------------------------------------------------

--
-- Table structure for table `tutor_attendance_codes`
--

CREATE TABLE `tutor_attendance_codes` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `attendance_code` varchar(16) NOT NULL,
  `session_date` date NOT NULL,
  `expires_at` datetime DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tutor_attendance_submissions`
--

CREATE TABLE `tutor_attendance_submissions` (
  `id` int(11) NOT NULL,
  `code_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `submitted_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tutor_classes`
--

CREATE TABLE `tutor_classes` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tutor_document_shares`
--

CREATE TABLE `tutor_document_shares` (
  `id` int(11) NOT NULL,
  `document_id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `recipient_type` enum('student','admin') NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `shared_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tutor_feedback_surveys`
--

CREATE TABLE `tutor_feedback_surveys` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `student_email` varchar(150) DEFAULT NULL,
  `subject_id` int(11) DEFAULT NULL,
  `subject_name` varchar(100) DEFAULT NULL,
  `jd_rating` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `tutor_rating` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `tutor_open_feedback` text DEFAULT NULL,
  `q1_clarity` tinyint(3) UNSIGNED NOT NULL,
  `q2_understanding` tinyint(3) UNSIGNED NOT NULL,
  `q3_pacing` tinyint(3) UNSIGNED NOT NULL,
  `q4_engagement` tinyint(3) UNSIGNED NOT NULL,
  `q5_supportiveness` tinyint(3) UNSIGNED NOT NULL,
  `q6_confidence` tinyint(3) UNSIGNED NOT NULL,
  `q7_effectiveness` tinyint(3) UNSIGNED NOT NULL,
  `open_feedback` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `q1_preparation` tinyint(3) UNSIGNED NOT NULL DEFAULT 3,
  `q2_marks` tinyint(3) UNSIGNED NOT NULL DEFAULT 3,
  `q3_practice` tinyint(3) UNSIGNED NOT NULL DEFAULT 3,
  `q4_structure` tinyint(3) UNSIGNED NOT NULL DEFAULT 3,
  `q5_examples` tinyint(3) UNSIGNED NOT NULL DEFAULT 3,
  `q6_checking` tinyint(3) UNSIGNED NOT NULL DEFAULT 3,
  `q7_punctuality` tinyint(3) UNSIGNED NOT NULL DEFAULT 3,
  `q8_respect` tinyint(3) UNSIGNED NOT NULL DEFAULT 3,
  `q9_communication` tinyint(3) UNSIGNED NOT NULL DEFAULT 3,
  `q10_independent_learning` tinyint(3) UNSIGNED NOT NULL DEFAULT 3,
  `q11_motivation` tinyint(3) UNSIGNED NOT NULL DEFAULT 3
) ;

--
-- Dumping data for table `tutor_feedback_surveys`
--

INSERT INTO `tutor_feedback_surveys` (`id`, `tutor_id`, `student_id`, `student_email`, `subject_id`, `subject_name`, `jd_rating`, `tutor_rating`, `tutor_open_feedback`, `q1_clarity`, `q2_understanding`, `q3_pacing`, `q4_engagement`, `q5_supportiveness`, `q6_confidence`, `q7_effectiveness`, `open_feedback`, `created_at`, `q1_preparation`, `q2_marks`, `q3_practice`, `q4_structure`, `q5_examples`, `q6_checking`, `q7_punctuality`, `q8_respect`, `q9_communication`, `q10_independent_learning`, `q11_motivation`) VALUES
(20, 4, 53, 'sjdmashabela@gmail.com', NULL, 'Accounting', 5, 4, NULL, 3, 3, 2, 4, 3, 2, 4, NULL, '2026-03-05 17:57:41', 3, 3, 3, 3, 4, 2, 2, 3, 3, 1, 2),
(21, 6, 52, 'kenamaloka2@gmail.com', NULL, 'Mathematics', 2, 3, NULL, 3, 1, 4, 3, 4, 3, 1, NULL, '2026-03-05 17:58:50', 4, 4, 2, 4, 2, 3, 1, 4, 3, 1, 2),
(22, 6, 53, 'sjdmashabela@gmail.com', NULL, 'Mathematics', 5, 5, NULL, 5, 5, 3, 5, 5, 5, 5, NULL, '2026-03-05 20:20:33', 5, 5, 5, 5, 5, 5, 5, 5, 3, 5, 5),
(23, 1, 52, 'kenamaloka2@gmail.com', NULL, 'Physical Science', 5, 5, NULL, 5, 5, 3, 5, 2, 4, 2, NULL, '2026-03-05 20:27:25', 2, 3, 5, 3, 2, 4, 2, 1, 3, 3, 2),
(24, 1, 45, 'zwivhuya2008@gmail.com', NULL, 'Mathematics', 4, 4, 'We never finish all exercises in the workbook you gave us and sometimes the questions in there are super tricky.this is an odd suggestion but i was thinking why not give us the whole topic homework to do once you\'ve explained the topic.Especially on days like Wednesday since Saturday we write tests, we will have enough time to cover the HW then on Monday we can have an hour of just asking you questions that were slightly tricky from the WHOLE exercise.This way i also think we wont spend too much time on \'easy\' questions when we do corrections.Because I\'ve realized you give us very little homework at times but overall that\'s my only \'complaint\'????', 5, 5, 2, 5, 5, 4, 4, NULL, '2026-03-06 07:12:44', 4, 4, 4, 5, 5, 4, 5, 5, 3, 5, 5),
(25, 2, 49, 'karabominers@gmail.com', NULL, 'Physical Science', 3, 4, NULL, 3, 4, 4, 5, 5, 3, 3, NULL, '2026-03-06 07:35:15', 3, 3, 3, 2, 4, 3, 5, 4, 3, 3, 2),
(26, 1, 44, 'masemolamakau07@gmail.com', NULL, 'Mathematics', 4, 4, NULL, 4, 4, 3, 3, 3, 3, 3, NULL, '2026-03-06 07:35:56', 3, 4, 3, 4, 4, 3, 5, 4, 3, 4, 3),
(27, 2, 50, 'mokoneoarabile9@gmail.com', NULL, 'Physical Science', 4, 3, 'Amo needs to be more confident in his answers and teaching. As the learner, i shouldn\'t be questioning whether or not my understanding is correct if the teacher isn\'t confident in his own. He knows his work that i can 100% say, he just needs to be confident when explaining everything to us', 3, 4, 3, 3, 5, 4, 3, NULL, '2026-03-06 07:37:11', 3, 4, 3, 4, 4, 4, 5, 5, 3, 4, 3),
(28, 1, 49, 'karabominers@gmail.com', NULL, 'Mathematics', 3, 3, NULL, 4, 4, 5, 4, 4, 3, 3, NULL, '2026-03-06 07:37:14', 3, 3, 4, 2, 5, 3, 4, 4, 3, 3, 3),
(29, 1, 50, 'mokoneoarabile9@gmail.com', NULL, 'Mathematics', 4, 4, NULL, 5, 5, 4, 4, 3, 4, 4, NULL, '2026-03-06 07:41:25', 4, 5, 4, 5, 5, 4, 5, 4, 3, 4, 5),
(30, 1, 46, 'hlogitefu7@gmail.com', NULL, 'Mathematics', 5, 4, NULL, 5, 4, 4, 5, 5, 4, 4, NULL, '2026-03-06 10:19:45', 5, 4, 5, 5, 2, 4, 5, 5, 3, 5, 5),
(31, 4, 46, 'hlogitefu7@gmail.com', NULL, 'Accounting', 5, 4, NULL, 4, 5, 3, 5, 5, 5, 4, NULL, '2026-03-06 10:22:57', 5, 4, 5, 5, 1, 5, 5, 5, 3, 4, 5),
(32, 2, 42, 'bonolo610@gmail.com', NULL, 'Physical Science', 4, 4, 'Amo did this thing in the last lesson where he LIED to us about an answer and although a few of my peers don\'t agree, I absolutely loved it. He instantly took me out of this mindset that \"If Amo says it\'s x then the answer is x\". I got instantly more involved with the class and started interrogating every answer and every reason behind the answer even after his lesson. \r\n\r\nAlso I appreciate how he included extra information for the chemistry lessons, like the uses for organic compounds (which is something my teacher never taught me), but that\'s mainly because it\'s my favourite.\r\n\r\nAmo is quick to adapt his teaching style to fit the majority of the class.', 4, 3, 2, 5, 4, 2, 2, 'I appreciate the structure of the main tests a lot. All of the questions makes a student interrogate deeply if a student understands.', '2026-03-06 10:43:03', 2, 1, 2, 4, 5, 2, 5, 5, 3, 3, 4),
(33, 1, 42, 'bonolo610@gmail.com', NULL, 'Mathematics', 4, 4, 'Very helpful and attentive. \r\nCan be a bit dramatic with the whole \"WE DONT HAVE TIME\" thing but it\'s fine cus it\'s true.\r\nThe best thing about him is that once he explains something once, you get it for life. \r\n\r\nI\'m entirely confident in functions now. Like I can tackle any functions question.\r\n\r\nAlso Moeketsi does this thing where he wants us to *understand* the concepts behind the topic or question. Which I think is so very cool. I do wish he\'d give us the answer for it though.', 5, 5, 2, 4, 2, 4, 5, 'I appreciate the structure of the main tests a lot. All of the questions makes a student interrogate deeply if a student understands.', '2026-03-06 10:56:16', 4, 3, 4, 4, 3, 4, 5, 5, 3, 5, 5),
(34, 2, 44, 'masemolamakau07@gmail.com', NULL, 'Physical Science', 4, 4, NULL, 3, 4, 2, 4, 4, 4, 4, NULL, '2026-03-06 12:02:17', 4, 4, 3, 3, 4, 4, 5, 4, 3, 4, 3),
(35, 2, 34, 'keamogetsemaleka1@gmail.com', NULL, 'Physical Science', 5, 4, NULL, 4, 5, 2, 5, 4, 4, 4, NULL, '2026-03-06 12:19:08', 4, 4, 3, 4, 5, 4, 5, 5, 3, 3, 4),
(36, 1, 34, 'keamogetsemaleka1@gmail.com', NULL, 'Mathematics', 5, 5, NULL, 5, 5, 3, 5, 4, 3, 4, NULL, '2026-03-06 12:29:32', 4, 3, 4, 5, 5, 3, 5, 5, 3, 4, 3),
(37, 1, 54, 'p_manhica@icloud.com', NULL, 'Mathematics', 4, 4, NULL, 3, 4, 3, 5, 5, 4, 4, 'JD tutoring is okay I can’t complain . I’ve been enjoying class and I think and believe my marks will improve for my June results.', '2026-03-06 12:44:36', 4, 4, 5, 5, 5, 4, 5, 5, 3, 4, 5),
(38, 1, 43, 'mpholetsoalo0@gmail.com', NULL, 'Mathematics', 3, 3, 'Nah', 4, 4, 4, 5, 3, 3, 4, 'Okay ig', '2026-03-06 14:24:47', 4, 3, 4, 5, 4, 3, 5, 4, 3, 3, 4),
(39, 2, 43, 'mpholetsoalo0@gmail.com', NULL, 'Physical Science', 3, 3, NULL, 3, 3, 3, 5, 5, 3, 3, 'Okay', '2026-03-06 14:27:28', 3, 4, 3, 3, 3, 3, 3, 5, 3, 3, 4),
(40, 1, 55, 'matsomagaesefala@gmail.com', NULL, 'Mathematics', 4, 4, NULL, 4, 5, 4, 5, 3, 4, 3, NULL, '2026-03-06 14:39:10', 3, 4, 5, 5, 5, 4, 5, 5, 3, 4, 5),
(41, 2, 41, 'Rofhiwatakalani516@gmail.com', NULL, 'Physical Science', 2, 2, '1. The homework does not have a memo which makes it difficult for us to know what we got wrong and we waste time doing it in class\r\n2.how he structures his lesson ,it’s not in order .\r\n3.The test results comes after days of writing the test and the time they come we don’t have time to do corrections or ask questions based on the test', 3, 2, 2, 5, 3, 1, 2, '1. For people who are writing on the June the number of times we attend in a week is very short \r\n2.The tutors are always busy which makes it difficult for them to answer questions we ask', '2026-03-06 15:12:42', 3, 2, 5, 1, 3, 1, 5, 5, 3, 3, 1),
(42, 1, 41, 'Rofhiwatakalani516@gmail.com', NULL, 'Mathematics', 4, 4, '1.He makes it hard for us to ask questions because when you ask ,he will rant about how easy the thing is or how much time it took to do it.which makes us scared to ask questions even when the answer is wrong', 3, 2, 5, 4, 2, 2, 5, NULL, '2026-03-06 15:19:46', 3, 4, 5, 5, 2, 2, 5, 5, 3, 4, 4),
(43, 6, 47, 'mangwende@gmail.com', NULL, 'Mathematics', 3, 3, '-May come across as condescending\r\n-Realistic and transparent \r\n-Lacks compassion \r\n-Good tutor overall', 4, 5, 3, 2, 1, 4, 3, NULL, '2026-03-06 15:54:38', 3, 4, 4, 5, 4, 4, 4, 2, 3, 4, 1),
(44, 2, 47, 'mangwende@gmail.com', NULL, 'Physical Science', 3, 2, '-Has understanding of the subject -Lacks structure and organisation', 4, 3, 4, 4, 5, 2, 3, NULL, '2026-03-06 16:04:10', 3, 3, 4, 1, 3, 2, 3, 5, 3, 4, 1),
(45, 1, 56, 'siyaletho2@gmail.com', NULL, 'Mathematics', 3, 4, NULL, 5, 5, 3, 5, 5, 4, 5, NULL, '2026-03-07 12:13:31', 4, 3, 4, 5, 3, 4, 5, 4, 3, 5, 4),
(46, 2, 56, 'siyaletho2@gmail.com', NULL, 'Physical Science', 3, 2, NULL, 2, 3, 3, 3, 4, 2, 2, NULL, '2026-03-07 12:18:55', 1, 3, 1, 2, 3, 2, 3, 5, 3, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tutor_grades`
--

CREATE TABLE `tutor_grades` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `grade_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tutor_messages`
--

CREATE TABLE `tutor_messages` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `recipient_type` enum('student','admin') NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `message_subject` varchar(255) NOT NULL,
  `message_body` text NOT NULL,
  `sent_at` timestamp NULL DEFAULT current_timestamp(),
  `attachment_original_name` varchar(255) DEFAULT NULL,
  `attachment_stored_name` varchar(255) DEFAULT NULL,
  `attachment_path` varchar(500) DEFAULT NULL,
  `attachment_size` int(11) NOT NULL DEFAULT 0,
  `direction` enum('outbound','inbound') NOT NULL DEFAULT 'outbound',
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `read_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tutor_messages`
--

INSERT INTO `tutor_messages` (`id`, `tutor_id`, `recipient_type`, `student_id`, `message_subject`, `message_body`, `sent_at`, `attachment_original_name`, `attachment_stored_name`, `attachment_path`, `attachment_size`, `direction`, `is_read`, `read_at`) VALUES
(1, 5, 'admin', NULL, 'TEST', 'gegh', '2026-02-19 10:53:27', NULL, NULL, NULL, 0, 'outbound', 1, '2026-02-19 05:53:27'),
(2, 2, 'admin', NULL, 'Greetings', 'Hello Ngwanaka...akena matsebetsebe', '2026-02-19 10:59:35', NULL, NULL, NULL, 0, 'outbound', 1, '2026-02-19 05:59:35'),
(3, 1, 'admin', NULL, 'Mathematics', 'Please find the attached mathematics ATP.', '2026-02-19 11:01:35', '1.600 ATP 2023-24 Gr 12 Maths final (1).pdf', 'msg_1_1771498895_bbba0f7b2c30ebca.pdf', 'uploads/messages/msg_1_1771498895_bbba0f7b2c30ebca.pdf', 261502, 'outbound', 1, '2026-02-19 06:01:35'),
(4, 4, 'admin', NULL, 'Accounting', 'Please receive', '2026-02-23 08:31:36', 'Noku_tutoring timetable.pdf', 'msg_4_1771835496_8dc098312f5fba1d.pdf', 'uploads/messages/msg_4_1771835496_8dc098312f5fba1d.pdf', 383797, 'outbound', 1, '2026-02-23 03:31:36'),
(5, 4, 'admin', NULL, 'Re: Accounting', 'test', '2026-02-23 08:34:14', NULL, NULL, NULL, 0, 'inbound', 0, NULL),
(6, 3, 'admin', NULL, 'P', 'Morning', '2026-02-23 08:36:26', NULL, NULL, NULL, 0, 'outbound', 1, '2026-02-23 03:36:26'),
(7, 3, 'admin', NULL, 'Re: P', 'morning ngwanak', '2026-02-23 08:37:18', NULL, NULL, NULL, 0, 'inbound', 0, NULL);

--
-- Triggers `tutor_messages`
--
DELIMITER $$
CREATE TRIGGER `trg_tutor_messages_before_insert` BEFORE INSERT ON `tutor_messages` FOR EACH ROW BEGIN
  IF NEW.recipient_type = 'admin' THEN
    SET NEW.student_id = NULL;
  ELSEIF NEW.recipient_type = 'student' AND (NEW.student_id IS NULL OR NEW.student_id = 0) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'student_id is required when recipient_type is student';
  END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_tutor_messages_before_update` BEFORE UPDATE ON `tutor_messages` FOR EACH ROW BEGIN
  IF NEW.recipient_type = 'admin' THEN
    SET NEW.student_id = NULL;
  ELSEIF NEW.recipient_type = 'student' AND (NEW.student_id IS NULL OR NEW.student_id = 0) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'student_id is required when recipient_type is student';
  END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `tutor_message_templates`
--

CREATE TABLE `tutor_message_templates` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `template_name` varchar(120) NOT NULL,
  `template_subject` varchar(255) NOT NULL,
  `template_body` text NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tutor_notes`
--

CREATE TABLE `tutor_notes` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `note_body` text NOT NULL,
  `note_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tutor_notifications`
--

CREATE TABLE `tutor_notifications` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `notification_type` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tutor_notifications`
--

INSERT INTO `tutor_notifications` (`id`, `tutor_id`, `notification_type`, `title`, `body`, `is_read`, `created_at`) VALUES
(1, 4, 'homework_status', 'Homework Submitted', 'Lehlogonolo Jack Tefu: Inventory', 0, '2026-02-28 15:00:48'),
(2, 4, 'homework_status', 'Homework Reviewed', 'Lehlogonolo Jack Tefu: Inventory', 0, '2026-02-28 15:01:07'),
(3, 4, 'homework_status', 'Homework Submitted', 'Lehlogonolo Jack Tefu: Inventory', 0, '2026-02-28 15:01:35'),
(4, 4, 'homework_status', 'Homework Reviewed', 'Lehlogonolo Jack Tefu: Accounting Test 1', 0, '2026-02-28 15:07:26'),
(5, 4, 'homework_status', 'Homework Submitted', 'Goitsimang Koketso Mofokeng: Notes to the Balance Sheet and the balance sheet', 0, '2026-03-03 09:24:43');

-- --------------------------------------------------------

--
-- Table structure for table `tutor_ratings`
--

CREATE TABLE `tutor_ratings` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `student_name` varchar(150) NOT NULL,
  `student_email` varchar(150) DEFAULT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `review_text` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Table structure for table `tutor_session_history`
--

CREATE TABLE `tutor_session_history` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `topic` varchar(255) NOT NULL,
  `session_date` date NOT NULL,
  `is_completed` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tutor_session_history`
--

INSERT INTO `tutor_session_history` (`id`, `tutor_id`, `student_id`, `topic`, `session_date`, `is_completed`, `created_at`, `updated_at`) VALUES
(3, 4, 26, 'Statement Of the Financial Position', '2026-02-25', 1, '2026-02-25 12:48:42', '2026-02-25 12:48:42'),
(4, 4, 23, 'Statement Of the Financial Position', '2026-02-25', 1, '2026-02-25 12:48:42', '2026-02-25 12:48:42'),
(5, 4, 26, 'Notes to the Balance Sheet: Ordinary Share capital and retained income', '2026-02-23', 1, '2026-02-25 12:50:12', '2026-02-25 12:50:12');

-- --------------------------------------------------------

--
-- Table structure for table `tutor_sheets`
--

CREATE TABLE `tutor_sheets` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `student_name` varchar(255) DEFAULT NULL,
  `venue` varchar(255) DEFAULT NULL,
  `topic` varchar(255) NOT NULL,
  `subject_name` varchar(255) NOT NULL,
  `session_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `tasks` text NOT NULL,
  `challenges` text DEFAULT NULL,
  `overall_comments` text NOT NULL,
  `signature_name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tutor_sheets`
--

INSERT INTO `tutor_sheets` (`id`, `tutor_id`, `student_name`, `venue`, `topic`, `subject_name`, `session_date`, `start_time`, `end_time`, `tasks`, `challenges`, `overall_comments`, `signature_name`, `created_at`, `updated_at`) VALUES
(1, 5, 'Gundo', 'dd', 'dddd', 'Sesotho', '2026-03-11', '13:00:00', '13:05:00', 'dddddee', 'ededed', 'edededddede', 'edede', '2026-03-11 11:03:39', '2026-03-11 11:03:39'),
(2, 2, 'Amogelang', '5th Floor(518b)', 'Vertical Projectile motion', 'Physical Science', '2026-03-11', '13:00:00', '15:00:00', 'Classwork and Group Discussion', 'None', 'The group was engaging and also performed well in the tasks given', 'A Mosako', '2026-03-11 12:24:20', '2026-03-11 12:24:20'),
(3, 2, 'Amogelang', '5th Floor(518b)', 'Vertical Projectile motion', 'Physical Science', '2026-03-16', '08:00:00', '10:00:00', 'The students wrote a short test in the beginning and had to engage in doing the corrections', 'No challenges faced during class', 'Everyone was well behaved and participated in class', 'A Mosako', '2026-03-16 06:51:20', '2026-03-16 06:51:20'),
(4, 2, 'Amogelang', '7th Floor(709)', 'Chemical Equilibrium', 'Physical Science', '2026-03-16', '10:30:00', '12:30:00', 'We started off by completing Correction for the activity on Saturday and we started with Chemical Equilibrium', 'No challenges', 'The class was responsive and were active in the class', 'A Mosako', '2026-03-16 09:04:50', '2026-03-16 09:04:50'),
(5, 3, 'Kgothatso', '517', 'Literature', 'English', '2026-03-16', '10:30:00', '12:30:00', 'Literature', 'None', 'The student has no problems with literature.', 'K.M', '2026-03-16 10:31:17', '2026-03-16 10:31:17');

-- --------------------------------------------------------

--
-- Table structure for table `tutor_subjects`
--

CREATE TABLE `tutor_subjects` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tutor_subjects`
--

INSERT INTO `tutor_subjects` (`id`, `tutor_id`, `subject_id`) VALUES
(15, 4, 19),
(18, 2, 14),
(19, 2, 13),
(20, 5, 19),
(21, 5, 3),
(22, 5, 18),
(23, 5, 17),
(24, 5, 2),
(25, 5, 15),
(26, 5, 16),
(27, 5, 5),
(28, 5, 4),
(29, 5, 21),
(30, 5, 14),
(31, 5, 1),
(32, 5, 12),
(33, 5, 20),
(34, 5, 13),
(35, 5, 8),
(36, 5, 6),
(37, 5, 7),
(38, 5, 11),
(39, 5, 9),
(40, 5, 10),
(41, 3, 2),
(42, 6, 1),
(51, 1, 25),
(52, 1, 1),
(53, 1, 37),
(54, 1, 13);

-- --------------------------------------------------------

--
-- Table structure for table `tutor_uploaded_documents`
--

CREATE TABLE `tutor_uploaded_documents` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `document_title` varchar(255) NOT NULL,
  `original_filename` varchar(255) NOT NULL,
  `stored_filename` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_size` int(11) NOT NULL DEFAULT 0,
  `uploaded_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tutor_uploaded_documents`
--

INSERT INTO `tutor_uploaded_documents` (`id`, `tutor_id`, `student_id`, `document_title`, `original_filename`, `stored_filename`, `file_path`, `file_size`, `uploaded_at`) VALUES
(1, 4, NULL, 'Tutoring plan', 'November Accounting Program.pdf', 'doc_4_1772045381_b7e87d18f63fe50f.pdf', 'uploads/documents/doc_4_1772045381_b7e87d18f63fe50f.pdf', 399472, '2026-02-25 18:49:41');

-- --------------------------------------------------------

--
-- Table structure for table `tutor_users`
--

CREATE TABLE `tutor_users` (
  `id` int(11) NOT NULL,
  `tutor_id` int(11) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_target_type` (`target_type`),
  ADD KEY `idx_recipient_id` (`recipient_id`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `classes`
--
ALTER TABLE `classes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `grade_id` (`grade_id`);

--
-- Indexes for table `direct_messages`
--
ALTER TABLE `direct_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_recipient` (`recipient_type`,`recipient_id`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `fee_structures`
--
ALTER TABLE `fee_structures`
  ADD PRIMARY KEY (`id`),
  ADD KEY `grade_id` (`grade_id`),
  ADD KEY `class_id` (`class_id`);

--
-- Indexes for table `grades`
--
ALTER TABLE `grades`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `homework_tracking`
--
ALTER TABLE `homework_tracking`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_homework_tutor` (`tutor_id`),
  ADD KEY `idx_homework_student` (`student_id`),
  ADD KEY `idx_homework_subject` (`subject_id`);

--
-- Indexes for table `learning_goals`
--
ALTER TABLE `learning_goals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_learning_goals_tutor` (`tutor_id`),
  ADD KEY `idx_learning_goals_student` (`student_id`);

--
-- Indexes for table `login_accounts`
--
ALTER TABLE `login_accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_login_email` (`email`);

--
-- Indexes for table `outstanding_balances`
--
ALTER TABLE `outstanding_balances`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `grade_id` (`grade_id`),
  ADD KEY `class_id` (`class_id`);

--
-- Indexes for table `payment_status`
--
ALTER TABLE `payment_status`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `grade_id` (`grade_id`),
  ADD KEY `class_id` (`class_id`);

--
-- Indexes for table `programs`
--
ALTER TABLE `programs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `progress_tracking`
--
ALTER TABLE `progress_tracking`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_progress_tutor_subject_student_year` (`tutor_id`,`subject_id`,`student_id`,`academic_year`),
  ADD KEY `idx_progress_subject_id` (`subject_id`),
  ADD KEY `idx_progress_tutor_id` (`tutor_id`),
  ADD KEY `idx_progress_student_id` (`student_id`);

--
-- Indexes for table `receipts`
--
ALTER TABLE `receipts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_receipt_no` (`receipt_no`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD KEY `grade_id` (`grade_id`),
  ADD KEY `class_id` (`class_id`);

--
-- Indexes for table `student_attendance`
--
ALTER TABLE `student_attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_student_date` (`student_id`,`attendance_date`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `student_fee_records`
--
ALTER TABLE `student_fee_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_student_fee_records_student` (`student_id`);

--
-- Indexes for table `student_subjects`
--
ALTER TABLE `student_subjects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `subject_id` (`subject_id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `teacher_attendance`
--
ALTER TABLE `teacher_attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_tutor_date` (`tutor_id`,`attendance_date`),
  ADD KEY `tutor_id` (`tutor_id`);

--
-- Indexes for table `timetable`
--
ALTER TABLE `timetable`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tutor_id` (`tutor_id`),
  ADD KEY `subject_id` (`subject_id`);

--
-- Indexes for table `tutors`
--
ALTER TABLE `tutors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `tutor_attendance_codes`
--
ALTER TABLE `tutor_attendance_codes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_attendance_code` (`attendance_code`),
  ADD KEY `idx_attendance_codes_tutor_subject` (`tutor_id`,`subject_id`),
  ADD KEY `fk_attendance_codes_subject` (`subject_id`);

--
-- Indexes for table `tutor_attendance_submissions`
--
ALTER TABLE `tutor_attendance_submissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_attendance_submission` (`code_id`,`student_id`),
  ADD KEY `idx_attendance_submissions_student` (`student_id`);

--
-- Indexes for table `tutor_classes`
--
ALTER TABLE `tutor_classes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tutor_id` (`tutor_id`),
  ADD KEY `class_id` (`class_id`);

--
-- Indexes for table `tutor_document_shares`
--
ALTER TABLE `tutor_document_shares`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_document_shares_document` (`document_id`),
  ADD KEY `idx_document_shares_tutor` (`tutor_id`),
  ADD KEY `idx_document_shares_student` (`student_id`);

--
-- Indexes for table `tutor_feedback_surveys`
--
ALTER TABLE `tutor_feedback_surveys`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tutor_id` (`tutor_id`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_subject_id` (`subject_id`),
  ADD KEY `idx_student_id` (`student_id`);

--
-- Indexes for table `tutor_grades`
--
ALTER TABLE `tutor_grades`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tutor_id` (`tutor_id`),
  ADD KEY `grade_id` (`grade_id`);

--
-- Indexes for table `tutor_messages`
--
ALTER TABLE `tutor_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tutor_messages_tutor` (`tutor_id`),
  ADD KEY `idx_tutor_messages_student` (`student_id`);

--
-- Indexes for table `tutor_message_templates`
--
ALTER TABLE `tutor_message_templates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tutor_message_templates_tutor` (`tutor_id`);

--
-- Indexes for table `tutor_notes`
--
ALTER TABLE `tutor_notes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tutor_notes_tutor` (`tutor_id`),
  ADD KEY `idx_tutor_notes_student` (`student_id`);

--
-- Indexes for table `tutor_notifications`
--
ALTER TABLE `tutor_notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tutor_notifications_tutor` (`tutor_id`);

--
-- Indexes for table `tutor_ratings`
--
ALTER TABLE `tutor_ratings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tutor_id` (`tutor_id`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `tutor_session_history`
--
ALTER TABLE `tutor_session_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tutor_session_history_tutor` (`tutor_id`),
  ADD KEY `idx_tutor_session_history_student` (`student_id`);

--
-- Indexes for table `tutor_sheets`
--
ALTER TABLE `tutor_sheets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tutor_sheets_tutor` (`tutor_id`);

--
-- Indexes for table `tutor_subjects`
--
ALTER TABLE `tutor_subjects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tutor_id` (`tutor_id`),
  ADD KEY `subject_id` (`subject_id`);

--
-- Indexes for table `tutor_uploaded_documents`
--
ALTER TABLE `tutor_uploaded_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_uploaded_documents_tutor` (`tutor_id`),
  ADD KEY `idx_uploaded_documents_student` (`student_id`);

--
-- Indexes for table `tutor_users`
--
ALTER TABLE `tutor_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_tutor_id` (`tutor_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `classes`
--
ALTER TABLE `classes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `direct_messages`
--
ALTER TABLE `direct_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fee_structures`
--
ALTER TABLE `fee_structures`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `grades`
--
ALTER TABLE `grades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `homework_tracking`
--
ALTER TABLE `homework_tracking`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `learning_goals`
--
ALTER TABLE `learning_goals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `login_accounts`
--
ALTER TABLE `login_accounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `outstanding_balances`
--
ALTER TABLE `outstanding_balances`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payment_status`
--
ALTER TABLE `payment_status`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `programs`
--
ALTER TABLE `programs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `progress_tracking`
--
ALTER TABLE `progress_tracking`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `receipts`
--
ALTER TABLE `receipts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `student_attendance`
--
ALTER TABLE `student_attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_fee_records`
--
ALTER TABLE `student_fee_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_subjects`
--
ALTER TABLE `student_subjects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=145;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `teacher_attendance`
--
ALTER TABLE `teacher_attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `timetable`
--
ALTER TABLE `timetable`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `tutors`
--
ALTER TABLE `tutors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tutor_attendance_codes`
--
ALTER TABLE `tutor_attendance_codes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tutor_attendance_submissions`
--
ALTER TABLE `tutor_attendance_submissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tutor_classes`
--
ALTER TABLE `tutor_classes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tutor_document_shares`
--
ALTER TABLE `tutor_document_shares`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tutor_feedback_surveys`
--
ALTER TABLE `tutor_feedback_surveys`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tutor_grades`
--
ALTER TABLE `tutor_grades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `tutor_messages`
--
ALTER TABLE `tutor_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tutor_message_templates`
--
ALTER TABLE `tutor_message_templates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tutor_notes`
--
ALTER TABLE `tutor_notes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tutor_notifications`
--
ALTER TABLE `tutor_notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tutor_ratings`
--
ALTER TABLE `tutor_ratings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tutor_session_history`
--
ALTER TABLE `tutor_session_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tutor_sheets`
--
ALTER TABLE `tutor_sheets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tutor_subjects`
--
ALTER TABLE `tutor_subjects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `tutor_uploaded_documents`
--
ALTER TABLE `tutor_uploaded_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tutor_users`
--
ALTER TABLE `tutor_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `classes`
--
ALTER TABLE `classes`
  ADD CONSTRAINT `fk_class_grade` FOREIGN KEY (`grade_id`) REFERENCES `grades` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `fee_structures`
--
ALTER TABLE `fee_structures`
  ADD CONSTRAINT `fk_fee_structures_class` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_fee_structures_grade` FOREIGN KEY (`grade_id`) REFERENCES `grades` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `homework_tracking`
--
ALTER TABLE `homework_tracking`
  ADD CONSTRAINT `fk_homework_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_homework_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_homework_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `learning_goals`
--
ALTER TABLE `learning_goals`
  ADD CONSTRAINT `fk_learning_goals_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_learning_goals_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `outstanding_balances`
--
ALTER TABLE `outstanding_balances`
  ADD CONSTRAINT `fk_outstanding_balances_class` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_outstanding_balances_grade` FOREIGN KEY (`grade_id`) REFERENCES `grades` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_outstanding_balances_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payment_status`
--
ALTER TABLE `payment_status`
  ADD CONSTRAINT `fk_payment_status_class` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_payment_status_grade` FOREIGN KEY (`grade_id`) REFERENCES `grades` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_payment_status_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `progress_tracking`
--
ALTER TABLE `progress_tracking`
  ADD CONSTRAINT `fk_progress_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_progress_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `receipts`
--
ALTER TABLE `receipts`
  ADD CONSTRAINT `fk_receipts_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `fk_student_class` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_student_grade` FOREIGN KEY (`grade_id`) REFERENCES `grades` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `student_attendance`
--
ALTER TABLE `student_attendance`
  ADD CONSTRAINT `fk_student_attendance_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_fee_records`
--
ALTER TABLE `student_fee_records`
  ADD CONSTRAINT `fk_student_fee_records_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_subjects`
--
ALTER TABLE `student_subjects`
  ADD CONSTRAINT `fk_student_subjects_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_student_subjects_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `teacher_attendance`
--
ALTER TABLE `teacher_attendance`
  ADD CONSTRAINT `fk_teacher_attendance_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `timetable`
--
ALTER TABLE `timetable`
  ADD CONSTRAINT `fk_timetable_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_timetable_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tutor_attendance_codes`
--
ALTER TABLE `tutor_attendance_codes`
  ADD CONSTRAINT `fk_attendance_codes_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_attendance_codes_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tutor_attendance_submissions`
--
ALTER TABLE `tutor_attendance_submissions`
  ADD CONSTRAINT `fk_attendance_submissions_code` FOREIGN KEY (`code_id`) REFERENCES `tutor_attendance_codes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_attendance_submissions_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tutor_classes`
--
ALTER TABLE `tutor_classes`
  ADD CONSTRAINT `fk_tutor_classes_class` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_tutor_classes_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tutor_document_shares`
--
ALTER TABLE `tutor_document_shares`
  ADD CONSTRAINT `fk_document_shares_document` FOREIGN KEY (`document_id`) REFERENCES `tutor_uploaded_documents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_document_shares_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_document_shares_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tutor_feedback_surveys`
--
ALTER TABLE `tutor_feedback_surveys`
  ADD CONSTRAINT `fk_tutor_feedback_surveys_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tutor_grades`
--
ALTER TABLE `tutor_grades`
  ADD CONSTRAINT `fk_tutor_grades_grade` FOREIGN KEY (`grade_id`) REFERENCES `grades` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_tutor_grades_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tutor_messages`
--
ALTER TABLE `tutor_messages`
  ADD CONSTRAINT `fk_tutor_messages_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_tutor_messages_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tutor_message_templates`
--
ALTER TABLE `tutor_message_templates`
  ADD CONSTRAINT `fk_tutor_message_templates_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tutor_notes`
--
ALTER TABLE `tutor_notes`
  ADD CONSTRAINT `fk_tutor_notes_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_tutor_notes_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tutor_notifications`
--
ALTER TABLE `tutor_notifications`
  ADD CONSTRAINT `fk_tutor_notifications_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tutor_ratings`
--
ALTER TABLE `tutor_ratings`
  ADD CONSTRAINT `fk_tutor_ratings_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tutor_session_history`
--
ALTER TABLE `tutor_session_history`
  ADD CONSTRAINT `fk_tutor_session_history_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_tutor_session_history_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tutor_sheets`
--
ALTER TABLE `tutor_sheets`
  ADD CONSTRAINT `fk_tutor_sheets_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tutor_subjects`
--
ALTER TABLE `tutor_subjects`
  ADD CONSTRAINT `fk_tutor_subjects_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_tutor_subjects_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tutor_uploaded_documents`
--
ALTER TABLE `tutor_uploaded_documents`
  ADD CONSTRAINT `fk_uploaded_documents_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_uploaded_documents_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tutor_users`
--
ALTER TABLE `tutor_users`
  ADD CONSTRAINT `fk_tutor_users_tutor` FOREIGN KEY (`tutor_id`) REFERENCES `tutors` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
