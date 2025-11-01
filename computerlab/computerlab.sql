-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 08, 2025 at 06:24 AM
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
-- Database: `computerlab`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add batch', 7, 'add_batch'),
(26, 'Can change batch', 7, 'change_batch'),
(27, 'Can delete batch', 7, 'delete_batch'),
(28, 'Can view batch', 7, 'view_batch'),
(29, 'Can add computer', 8, 'add_computer'),
(30, 'Can change computer', 8, 'change_computer'),
(31, 'Can delete computer', 8, 'delete_computer'),
(32, 'Can view computer', 8, 'view_computer'),
(33, 'Can add login', 9, 'add_login'),
(34, 'Can change login', 9, 'change_login'),
(35, 'Can delete login', 9, 'delete_login'),
(36, 'Can view login', 9, 'view_login'),
(37, 'Can add lab register', 10, 'add_labregister'),
(38, 'Can change lab register', 10, 'change_labregister'),
(39, 'Can delete lab register', 10, 'delete_labregister'),
(40, 'Can view lab register', 10, 'view_labregister'),
(41, 'Can add semester', 11, 'add_semester'),
(42, 'Can change semester', 11, 'change_semester'),
(43, 'Can delete semester', 11, 'delete_semester'),
(44, 'Can view semester', 11, 'view_semester'),
(45, 'Can add staff register', 12, 'add_staffregister'),
(46, 'Can change staff register', 12, 'change_staffregister'),
(47, 'Can delete staff register', 12, 'delete_staffregister'),
(48, 'Can view staff register', 12, 'view_staffregister'),
(49, 'Can add student register', 13, 'add_studentregister'),
(50, 'Can change student register', 13, 'change_studentregister'),
(51, 'Can delete student register', 13, 'delete_studentregister'),
(52, 'Can view student register', 13, 'view_studentregister'),
(53, 'Can add timeslot', 14, 'add_timeslot'),
(54, 'Can change timeslot', 14, 'change_timeslot'),
(55, 'Can delete timeslot', 14, 'delete_timeslot'),
(56, 'Can view timeslot', 14, 'view_timeslot'),
(57, 'Can add complaint', 15, 'add_complaint'),
(58, 'Can change complaint', 15, 'change_complaint'),
(59, 'Can delete complaint', 15, 'delete_complaint'),
(60, 'Can view complaint', 15, 'view_complaint'),
(61, 'Can add feedback', 16, 'add_feedback'),
(62, 'Can change feedback', 16, 'change_feedback'),
(63, 'Can delete feedback', 16, 'delete_feedback'),
(64, 'Can view feedback', 16, 'view_feedback');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$720000$db5gH0fCLr3GvV5MtLWhGt$CqiakJdwGiwO4lCXnBFMBKoBFr6EuLy7Gvtjj84NH30=', NULL, 1, 'admin', '', '', 'admin@gmail.com', 1, 1, '2025-03-25 07:29:10.720684');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'home', 'batch'),
(15, 'home', 'complaint'),
(8, 'home', 'computer'),
(16, 'home', 'feedback'),
(10, 'home', 'labregister'),
(9, 'home', 'login'),
(11, 'home', 'semester'),
(12, 'home', 'staffregister'),
(13, 'home', 'studentregister'),
(14, 'home', 'timeslot'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-03-25 07:26:50.082814'),
(2, 'auth', '0001_initial', '2025-03-25 07:26:50.989855'),
(3, 'admin', '0001_initial', '2025-03-25 07:26:51.156093'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-03-25 07:26:51.171728'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-03-25 07:26:51.187343'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-03-25 07:26:51.281095'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-03-25 07:26:51.375679'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-03-25 07:26:51.438169'),
(9, 'auth', '0004_alter_user_username_opts', '2025-03-25 07:26:51.453810'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-03-25 07:26:51.563161'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-03-25 07:26:51.578784'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-03-25 07:26:51.578784'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-03-25 07:26:51.610034'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-03-25 07:26:51.625666'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-03-25 07:26:51.641293'),
(16, 'auth', '0011_update_proxy_permissions', '2025-03-25 07:26:51.656907'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-03-25 07:26:51.672539'),
(18, 'home', '0001_initial', '2025-03-25 07:26:52.345097'),
(19, 'home', '0002_remove_timeslot_time_studentregister_batch_and_more', '2025-03-25 07:26:52.691133'),
(20, 'home', '0003_complaint_feedback', '2025-03-25 07:26:52.816130'),
(21, 'home', '0004_complaint_lab_assistant', '2025-03-25 07:26:52.925496'),
(22, 'sessions', '0001_initial', '2025-03-25 07:26:52.972370');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('7gcdxn2r5jdum9jxjwbflumprxl4oj46', 'eyJzdG5hbWUiOiJsdW5hMTIiLCJzbG9naWQiOjEsInN0YWZmX2lkIjoxfQ:1tyQ8p:W3hanpZTMJaF91kmuXiEmn4QMFrsSzNgtdz8Okm2pBo', '2025-04-12 06:58:03.352883'),
('h66cb9wk76sb0k7hpj16upraxm0neq7q', 'eyJzbmFtZSI6Im1lZ2hhMTIiLCJzbG9naWQiOjEwLCJzdHVkZW50X2lkIjo2fQ:1tx23f:szLwwkWJcaRWQL88bOtTemRG8PdpjwpvWso6ndcWZqk', '2025-04-08 11:02:59.045675'),
('np8p687xdel0ha7tmw9zqsamz1m3o0rj', 'eyJhbmFtZSI6ImFkbWluIiwic2xvZ2lkIjoxfQ:1u20Pc:umkd1EBJEJH707BmtdsGw5auSO6lGeSbNBpDz4YfisQ', '2025-04-22 04:18:12.809614');

-- --------------------------------------------------------

--
-- Table structure for table `home_batch`
--

CREATE TABLE `home_batch` (
  `batch_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `academic_year` varchar(9) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `home_batch`
--

INSERT INTO `home_batch` (`batch_id`, `name`, `academic_year`) VALUES
(1, 'BCA', '2022-2025'),
(2, 'MCA', '2023-2026'),
(3, 'Bcom', '2024-2026');

-- --------------------------------------------------------

--
-- Table structure for table `home_complaint`
--

CREATE TABLE `home_complaint` (
  `complaint_id` int(11) NOT NULL,
  `subject` varchar(100) NOT NULL,
  `complaint` longtext NOT NULL,
  `replay` longtext DEFAULT NULL,
  `lab_assistant_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `home_computer`
--

CREATE TABLE `home_computer` (
  `computer_id` int(11) NOT NULL,
  `brand` varchar(100) NOT NULL,
  `model_number` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `home_feedback`
--

CREATE TABLE `home_feedback` (
  `feedback_id` int(11) NOT NULL,
  `date` datetime(6) NOT NULL,
  `feedback` longtext DEFAULT NULL,
  `reply` longtext DEFAULT NULL,
  `student_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `home_labregister`
--

CREATE TABLE `home_labregister` (
  `assisstant_id` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `phone_number` bigint(20) DEFAULT NULL,
  `Email` varchar(50) NOT NULL,
  `Address` longtext NOT NULL,
  `login_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `home_labregister`
--

INSERT INTO `home_labregister` (`assisstant_id`, `Name`, `phone_number`, `Email`, `Address`, `login_id`) VALUES
(1, 'karthik', 8976453456, 'karthik12@gmail.com', 'pathanamthitta', 2);

-- --------------------------------------------------------

--
-- Table structure for table `home_login`
--

CREATE TABLE `home_login` (
  `login_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` longtext NOT NULL,
  `Usertype` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `home_login`
--

INSERT INTO `home_login` (`login_id`, `username`, `password`, `Usertype`) VALUES
(1, 'luna12', 'luna', 'Staff'),
(2, 'karthik12', 'karthik', 'LabAssisstant'),
(3, 'parvathy12', 'parvathy', 'Student'),
(4, 'malavika12', 'malavika', 'Student'),
(6, 'karthika12', 'pbkdf2_sha256$720000$ps7NcUr3yDCjmlwPdcNK7P$U2xDsmap6DDNOz40Znidy4iPzekOWPo1Qsj2JR9uwYA=', 'Student'),
(7, 'akku12', 'akku', 'Student'),
(8, 'kallu12', 'kallu', 'Student'),
(9, 'arathy12', 'arathy', 'Student'),
(10, 'megha12', 'megha', 'Student'),
(11, 'geethu12', 'geethu', 'Student'),
(12, 'rekha12', 'rekha', 'Staff');

-- --------------------------------------------------------

--
-- Table structure for table `home_semester`
--

CREATE TABLE `home_semester` (
  `semester_id` int(11) NOT NULL,
  `semester_number` int(11) NOT NULL,
  `batch_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `home_semester`
--

INSERT INTO `home_semester` (`semester_id`, `semester_number`, `batch_id`) VALUES
(1, 1, 1),
(2, 2, 1),
(3, 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `home_staffregister`
--

CREATE TABLE `home_staffregister` (
  `staff_id` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `phone_number` bigint(20) DEFAULT NULL,
  `Email` varchar(50) NOT NULL,
  `Address` longtext NOT NULL,
  `login_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `home_staffregister`
--

INSERT INTO `home_staffregister` (`staff_id`, `Name`, `phone_number`, `Email`, `Address`, `login_id`) VALUES
(2, 'Rekha', 8976459087, 'rekha@gmail.com', 'pandalam', 12);

-- --------------------------------------------------------

--
-- Table structure for table `home_studentregister`
--

CREATE TABLE `home_studentregister` (
  `student_id` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `phone_number` bigint(20) DEFAULT NULL,
  `Email` varchar(50) NOT NULL,
  `Address` longtext NOT NULL,
  `login_id` int(11) NOT NULL,
  `batch_id` int(11) DEFAULT NULL,
  `semester_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `home_studentregister`
--

INSERT INTO `home_studentregister` (`student_id`, `Name`, `phone_number`, `Email`, `Address`, `login_id`, `batch_id`, `semester_id`) VALUES
(5, 'arathy', 7025594426, 'arathy@gmail.com', 'thiruvalla', 9, 1, 1),
(6, 'megha', 9087564567, 'megha@gmail.com', 'pathanamthitta', 10, 2, 3),
(7, 'geethu', 9087653421, 'geethu@gmail.com', 'pandalam', 11, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `home_timeslot`
--

CREATE TABLE `home_timeslot` (
  `timeslot_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `status` varchar(10) NOT NULL,
  `batch_id` int(11) NOT NULL,
  `semester_id` int(11) NOT NULL,
  `end_time` time(6) DEFAULT NULL,
  `start_time` time(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `home_batch`
--
ALTER TABLE `home_batch`
  ADD PRIMARY KEY (`batch_id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `home_complaint`
--
ALTER TABLE `home_complaint`
  ADD PRIMARY KEY (`complaint_id`),
  ADD KEY `home_complaint_lab_assistant_id_b1d4d3c1_fk_home_labr` (`lab_assistant_id`);

--
-- Indexes for table `home_computer`
--
ALTER TABLE `home_computer`
  ADD PRIMARY KEY (`computer_id`);

--
-- Indexes for table `home_feedback`
--
ALTER TABLE `home_feedback`
  ADD PRIMARY KEY (`feedback_id`),
  ADD KEY `home_feedback_student_id_8e390691_fk_home_stud` (`student_id`);

--
-- Indexes for table `home_labregister`
--
ALTER TABLE `home_labregister`
  ADD PRIMARY KEY (`assisstant_id`),
  ADD KEY `home_labregister_login_id_36344b0f_fk_home_login_login_id` (`login_id`);

--
-- Indexes for table `home_login`
--
ALTER TABLE `home_login`
  ADD PRIMARY KEY (`login_id`);

--
-- Indexes for table `home_semester`
--
ALTER TABLE `home_semester`
  ADD PRIMARY KEY (`semester_id`),
  ADD KEY `home_semester_batch_id_0e3baf43_fk_home_batch_batch_id` (`batch_id`);

--
-- Indexes for table `home_staffregister`
--
ALTER TABLE `home_staffregister`
  ADD PRIMARY KEY (`staff_id`),
  ADD KEY `home_staffregister_login_id_5a00e46f_fk_home_login_login_id` (`login_id`);

--
-- Indexes for table `home_studentregister`
--
ALTER TABLE `home_studentregister`
  ADD PRIMARY KEY (`student_id`),
  ADD KEY `home_studentregister_login_id_a7a07262_fk_home_login_login_id` (`login_id`),
  ADD KEY `home_studentregister_batch_id_e36cc2c7_fk_home_batch_batch_id` (`batch_id`),
  ADD KEY `home_studentregister_semester_id_3553a815_fk_home_seme` (`semester_id`);

--
-- Indexes for table `home_timeslot`
--
ALTER TABLE `home_timeslot`
  ADD PRIMARY KEY (`timeslot_id`),
  ADD KEY `home_timeslot_batch_id_30952854_fk_home_batch_batch_id` (`batch_id`),
  ADD KEY `home_timeslot_semester_id_7e698a33_fk_home_semester_semester_id` (`semester_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `home_batch`
--
ALTER TABLE `home_batch`
  MODIFY `batch_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `home_complaint`
--
ALTER TABLE `home_complaint`
  MODIFY `complaint_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `home_computer`
--
ALTER TABLE `home_computer`
  MODIFY `computer_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `home_feedback`
--
ALTER TABLE `home_feedback`
  MODIFY `feedback_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `home_labregister`
--
ALTER TABLE `home_labregister`
  MODIFY `assisstant_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `home_login`
--
ALTER TABLE `home_login`
  MODIFY `login_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `home_semester`
--
ALTER TABLE `home_semester`
  MODIFY `semester_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `home_staffregister`
--
ALTER TABLE `home_staffregister`
  MODIFY `staff_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `home_studentregister`
--
ALTER TABLE `home_studentregister`
  MODIFY `student_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `home_timeslot`
--
ALTER TABLE `home_timeslot`
  MODIFY `timeslot_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `home_complaint`
--
ALTER TABLE `home_complaint`
  ADD CONSTRAINT `home_complaint_lab_assistant_id_b1d4d3c1_fk_home_labr` FOREIGN KEY (`lab_assistant_id`) REFERENCES `home_labregister` (`assisstant_id`);

--
-- Constraints for table `home_feedback`
--
ALTER TABLE `home_feedback`
  ADD CONSTRAINT `home_feedback_student_id_8e390691_fk_home_stud` FOREIGN KEY (`student_id`) REFERENCES `home_studentregister` (`student_id`);

--
-- Constraints for table `home_labregister`
--
ALTER TABLE `home_labregister`
  ADD CONSTRAINT `home_labregister_login_id_36344b0f_fk_home_login_login_id` FOREIGN KEY (`login_id`) REFERENCES `home_login` (`login_id`);

--
-- Constraints for table `home_semester`
--
ALTER TABLE `home_semester`
  ADD CONSTRAINT `home_semester_batch_id_0e3baf43_fk_home_batch_batch_id` FOREIGN KEY (`batch_id`) REFERENCES `home_batch` (`batch_id`);

--
-- Constraints for table `home_staffregister`
--
ALTER TABLE `home_staffregister`
  ADD CONSTRAINT `home_staffregister_login_id_5a00e46f_fk_home_login_login_id` FOREIGN KEY (`login_id`) REFERENCES `home_login` (`login_id`);

--
-- Constraints for table `home_studentregister`
--
ALTER TABLE `home_studentregister`
  ADD CONSTRAINT `home_studentregister_batch_id_e36cc2c7_fk_home_batch_batch_id` FOREIGN KEY (`batch_id`) REFERENCES `home_batch` (`batch_id`),
  ADD CONSTRAINT `home_studentregister_login_id_a7a07262_fk_home_login_login_id` FOREIGN KEY (`login_id`) REFERENCES `home_login` (`login_id`),
  ADD CONSTRAINT `home_studentregister_semester_id_3553a815_fk_home_seme` FOREIGN KEY (`semester_id`) REFERENCES `home_semester` (`semester_id`);

--
-- Constraints for table `home_timeslot`
--
ALTER TABLE `home_timeslot`
  ADD CONSTRAINT `home_timeslot_batch_id_30952854_fk_home_batch_batch_id` FOREIGN KEY (`batch_id`) REFERENCES `home_batch` (`batch_id`),
  ADD CONSTRAINT `home_timeslot_semester_id_7e698a33_fk_home_semester_semester_id` FOREIGN KEY (`semester_id`) REFERENCES `home_semester` (`semester_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
