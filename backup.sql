/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.6.22-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: cwspaces
-- ------------------------------------------------------
-- Server version	10.6.22-MariaDB-0ubuntu0.22.04.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `app_permission`
--

DROP TABLE IF EXISTS `app_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_permission` (
  `permission_id` char(36) NOT NULL DEFAULT uuid(),
  `permission_code` varchar(100) NOT NULL,
  `permission_name` varchar(255) NOT NULL,
  `permission_group` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`permission_id`),
  UNIQUE KEY `permission_code` (`permission_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_permission`
--

LOCK TABLES `app_permission` WRITE;
/*!40000 ALTER TABLE `app_permission` DISABLE KEYS */;
INSERT INTO `app_permission` VALUES ('4c684229-9d6b-11f0-8b05-ccf04eb295d2','DASHBOARD_VIEW','View Dashboard','dashboard','Access to main dashboard','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684724-9d6b-11f0-8b05-ccf04eb295d2','HOME_VIEW','View Home','home','Access to home page','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684862-9d6b-11f0-8b05-ccf04eb295d2','USERS_VIEW','View Users','users','View user list','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c6848e4-9d6b-11f0-8b05-ccf04eb295d2','USERS_CREATE','Create Users','users','Create new users','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684960-9d6b-11f0-8b05-ccf04eb295d2','USERS_EDIT','Edit Users','users','Edit existing users','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c6849cf-9d6b-11f0-8b05-ccf04eb295d2','USERS_DELETE','Delete Users','users','Delete users','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684a3a-9d6b-11f0-8b05-ccf04eb295d2','USERS_MANAGE_ROLES','Manage User Roles','users','Assign roles to users','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684aaa-9d6b-11f0-8b05-ccf04eb295d2','ONBOARD_VIEW','View Onboarding','onboard','Access to onboarding page','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684b1b-9d6b-11f0-8b05-ccf04eb295d2','ONBOARD_MANAGE','Manage Onboarding','onboard','Manage vendor onboarding','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684b82-9d6b-11f0-8b05-ccf04eb295d2','BOOKINGS_VIEW','View Bookings','bookings','View all bookings','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684be5-9d6b-11f0-8b05-ccf04eb295d2','BOOKINGS_CREATE','Create Bookings','bookings','Create new bookings','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684c4a-9d6b-11f0-8b05-ccf04eb295d2','BOOKINGS_EDIT','Edit Bookings','bookings','Modify bookings','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684caf-9d6b-11f0-8b05-ccf04eb295d2','BOOKINGS_CANCEL','Cancel Bookings','bookings','Cancel any booking','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684d14-9d6b-11f0-8b05-ccf04eb295d2','BOOKINGS_APPROVE','Approve Bookings','bookings','Approve pending bookings','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684d78-9d6b-11f0-8b05-ccf04eb295d2','PARTICIPANTS_VIEW','View Participants','participants','View meeting participants','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684deb-9d6b-11f0-8b05-ccf04eb295d2','PARTICIPANTS_MANAGE','Manage Participants','participants','Add/remove participants','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684e5b-9d6b-11f0-8b05-ccf04eb295d2','COMPANIES_VIEW','View Companies','companies','View company list','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684ec8-9d6b-11f0-8b05-ccf04eb295d2','COMPANIES_MANAGE','Manage Companies','companies','Create/edit companies','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684f2d-9d6b-11f0-8b05-ccf04eb295d2','VENUES_VIEW','View Venues','venues','View venue list','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684f8e-9d6b-11f0-8b05-ccf04eb295d2','VENUES_CREATE','Create Venues','venues','Create new venues','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c684ff3-9d6b-11f0-8b05-ccf04eb295d2','VENUES_EDIT','Edit Venues','venues','Edit venue details','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c685059-9d6b-11f0-8b05-ccf04eb295d2','VENUES_DELETE','Delete Venues','venues','Delete venues','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c6850be-9d6b-11f0-8b05-ccf04eb295d2','VENUES_MANAGE_OWNED','Manage Owned Venues','venues','Manage personally owned venues','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c685130-9d6b-11f0-8b05-ccf04eb295d2','SPACES_VIEW','View Spaces','spaces','View space list','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c685195-9d6b-11f0-8b05-ccf04eb295d2','SPACES_CREATE','Create Spaces','spaces','Create new spaces','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c6851fb-9d6b-11f0-8b05-ccf04eb295d2','SPACES_EDIT','Edit Spaces','spaces','Edit space details','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c6853d0-9d6b-11f0-8b05-ccf04eb295d2','SPACES_DELETE','Delete Spaces','spaces','Delete spaces','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c68543d-9d6b-11f0-8b05-ccf04eb295d2','SPACES_MANAGE_OWNED','Manage Owned Spaces','spaces','Manage personally owned spaces','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c6854b8-9d6b-11f0-8b05-ccf04eb295d2','VENUE_TYPES_VIEW','View Venue Types','config','View venue type list','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c685528-9d6b-11f0-8b05-ccf04eb295d2','VENUE_TYPES_MANAGE','Manage Venue Types','config','Manage venue types','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c685594-9d6b-11f0-8b05-ccf04eb295d2','SPACE_TYPES_VIEW','View Space Types','config','View space type list','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c6855fd-9d6b-11f0-8b05-ccf04eb295d2','SPACE_TYPES_MANAGE','Manage Space Types','config','Manage space types','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c685665-9d6b-11f0-8b05-ccf04eb295d2','PAYMENTS_VIEW','View Payments','payments','View payment list','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c6856e8-9d6b-11f0-8b05-ccf04eb295d2','PAYMENTS_PROCESS','Process Payments','payments','Process manual payments','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c68575f-9d6b-11f0-8b05-ccf04eb295d2','PAYMENTS_REFUND','Issue Refunds','payments','Process refunds','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c6857d9-9d6b-11f0-8b05-ccf04eb295d2','PAYMENTS_VERIFY','Verify Payments','payments','Verify payment status','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c685843-9d6b-11f0-8b05-ccf04eb295d2','PAYMENT_STATUS_VIEW','View Payment Status','config','View payment status types','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c6858ac-9d6b-11f0-8b05-ccf04eb295d2','PAYMENT_STATUS_MANAGE','Manage Payment Status','config','Manage payment status types','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c685941-9d6b-11f0-8b05-ccf04eb295d2','PAYMENT_METHODS_VIEW','View Payment Methods','config','View payment methods','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c6859da-9d6b-11f0-8b05-ccf04eb295d2','PAYMENT_METHODS_MANAGE','Manage Payment Methods','config','Manage payment methods','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c685a53-9d6b-11f0-8b05-ccf04eb295d2','PAYMENT_LOGS_VIEW','View Payment Logs','payments','View payment audit logs','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c685abc-9d6b-11f0-8b05-ccf04eb295d2','USER_TYPES_VIEW','View User Types','config','View user type list','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c685b2b-9d6b-11f0-8b05-ccf04eb295d2','USER_TYPES_MANAGE','Manage User Types','config','Manage user types','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c685b93-9d6b-11f0-8b05-ccf04eb295d2','SUBSCRIPTION_PLANS_VIEW','View Subscription Plans','config','View subscription plans','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c685c06-9d6b-11f0-8b05-ccf04eb295d2','SUBSCRIPTION_PLANS_MANAGE','Manage Subscription Plans','config','Manage subscription plans','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c685c97-9d6b-11f0-8b05-ccf04eb295d2','USER_LOGS_VIEW','View User Logs','logs','View user activity logs','2025-09-29 22:34:21','2025-09-30 13:54:27'),('4c685d3a-9d6b-11f0-8b05-ccf04eb295d2','SYSTEM_LOGS_VIEW','View System Logs','logs','View system logs','2025-09-29 22:34:21','2025-09-30 13:54:27'),('c11ab6a9-9d6f-11f0-8b05-ccf04eb295d2','ROLES_VIEW','View Roles','roles','View role list and details','2025-09-29 23:06:15','2025-09-30 13:54:27'),('c11abb70-9d6f-11f0-8b05-ccf04eb295d2','ROLES_CREATE','Create Roles','roles','Create new roles','2025-09-29 23:06:15','2025-09-30 13:54:27'),('c11abbfa-9d6f-11f0-8b05-ccf04eb295d2','ROLES_EDIT','Edit Roles','roles','Modify existing roles','2025-09-29 23:06:15','2025-09-30 13:54:27'),('c11abc5f-9d6f-11f0-8b05-ccf04eb295d2','ROLES_DELETE','Delete Roles','roles','Delete roles','2025-09-29 23:06:15','2025-09-30 13:54:27'),('c11abcc8-9d6f-11f0-8b05-ccf04eb295d2','ROLES_MANAGE_PERMISSIONS','Manage Role Permissions','roles','Assign permissions to roles','2025-09-29 23:06:15','2025-09-30 13:54:27'),('c11abda5-9d6f-11f0-8b05-ccf04eb295d2','PERMISSIONS_VIEW','View Permissions','roles','View permission list','2025-09-29 23:06:15','2025-09-30 13:54:27'),('c11abe10-9d6f-11f0-8b05-ccf04eb295d2','USER_ROLES_MANAGE','Manage User Roles','users','Assign roles to users','2025-09-29 23:06:15','2025-09-30 13:54:27');
/*!40000 ALTER TABLE `app_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_role`
--

DROP TABLE IF EXISTS `app_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_role` (
  `role_id` char(36) NOT NULL DEFAULT uuid(),
  `role_code` varchar(100) NOT NULL,
  `role_name` varchar(255) NOT NULL,
  `role_description` text DEFAULT NULL,
  `user_type_code` varchar(50) NOT NULL,
  `is_system_role` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `role_code` (`role_code`),
  KEY `user_type_code` (`user_type_code`),
  CONSTRAINT `app_role_ibfk_1` FOREIGN KEY (`user_type_code`) REFERENCES `lu_user_type` (`user_type_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_role`
--

LOCK TABLES `app_role` WRITE;
/*!40000 ALTER TABLE `app_role` DISABLE KEYS */;
INSERT INTO `app_role` VALUES ('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','SUPER_ADMIN','Super Administrator','Full system access with all permissions','SUPER_ADMIN',1,'2025-09-29 22:34:20','2025-09-29 22:34:20'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','ADMIN_FULL','Full Administrator','Full administrative access','ADMIN',1,'2025-09-29 22:34:20','2025-09-29 22:34:20'),('4b8e1921-9d6b-11f0-8b05-ccf04eb295d2','ADMIN_LIMITED','Limited Administrator','Limited administrative access','ADMIN',0,'2025-09-29 22:34:20','2025-09-29 22:34:20'),('4b8e19de-9d6b-11f0-8b05-ccf04eb295d2','VENUE_OWNER_FULL','Venue Owner','Full access to owned venues and spaces','VENUE_OWNER',0,'2025-09-29 22:34:20','2025-09-29 22:34:20'),('4b8e1a84-9d6b-11f0-8b05-ccf04eb295d2','VENUE_MANAGER','Venue Manager','Manage assigned venues and spaces','VENUE_OWNER',0,'2025-09-29 22:34:20','2025-09-29 22:34:20'),('4b8e1b28-9d6b-11f0-8b05-ccf04eb295d2','SPACE_MANAGER_FULL','Space Manager','Full space management access','SPACE_MANAGER',0,'2025-09-29 22:34:20','2025-09-29 22:34:20'),('4b8e1bc0-9d6b-11f0-8b05-ccf04eb295d2','SPACE_OPERATOR','Space Operator','Limited space operations','SPACE_MANAGER',0,'2025-09-29 22:34:20','2025-09-29 22:34:20'),('4b8e1c58-9d6b-11f0-8b05-ccf04eb295d2','CUSTOMER_PREMIUM','Premium Customer','Premium booking features','CUSTOMER',0,'2025-09-29 22:34:20','2025-09-29 22:34:20'),('4b8e1cfa-9d6b-11f0-8b05-ccf04eb295d2','CUSTOMER_STANDARD','Standard Customer','Standard booking features','CUSTOMER',0,'2025-09-29 22:34:20','2025-09-29 22:34:20'),('4b8e1d95-9d6b-11f0-8b05-ccf04eb295d2','STAFF_SUPPORT','Support Staff','Customer support and basic operations','STAFF',0,'2025-09-29 22:34:20','2025-09-29 22:34:20'),('4b8e1e29-9d6b-11f0-8b05-ccf04eb295d2','STAFF_FINANCE','Finance Staff','Payment and financial operations','STAFF',0,'2025-09-29 22:34:20','2025-09-29 22:34:20');
/*!40000 ALTER TABLE `app_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_user`
--

DROP TABLE IF EXISTS `app_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_user` (
  `user_id` char(36) NOT NULL DEFAULT uuid(),
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone_number` varchar(50) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `user_type_code` varchar(50) NOT NULL,
  `preferred_language` varchar(50) DEFAULT NULL,
  `profile_picture_url` varchar(255) DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `account_status_code` varchar(50) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  KEY `user_type_code` (`user_type_code`),
  KEY `idx_app_user_status` (`account_status_code`),
  CONSTRAINT `app_user_ibfk_1` FOREIGN KEY (`user_type_code`) REFERENCES `lu_user_type` (`user_type_code`),
  CONSTRAINT `app_user_ibfk_2` FOREIGN KEY (`account_status_code`) REFERENCES `lu_account_status` (`account_status_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_user`
--

LOCK TABLES `app_user` WRITE;
/*!40000 ALTER TABLE `app_user` DISABLE KEYS */;
INSERT INTO `app_user` VALUES ('05f194a7-98b8-11f0-8a6c-cbe92d273dbc','Alice Smith','chepseron@gmail.com','0728140544','$2b$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Individual',NULL,NULL,'2025-10-22 18:24:22','Active','2025-09-23 23:00:58','2025-10-22 18:24:22');
/*!40000 ALTER TABLE `app_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking`
--

DROP TABLE IF EXISTS `booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking` (
  `booking_id` char(36) NOT NULL DEFAULT uuid(),
  `user_id` char(36) NOT NULL,
  `venue_id` char(36) NOT NULL,
  `space_id` char(36) DEFAULT NULL,
  `booking_start_time` datetime NOT NULL,
  `booking_end_time` datetime NOT NULL,
  `booking_status_code` varchar(50) NOT NULL,
  `total_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `payment_status_code` varchar(50) NOT NULL,
  `company_id` char(36) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `reservation_status` enum('pending','confirmed','checked_in','checked_out','cancelled','no_show') NOT NULL DEFAULT 'pending',
  `reservation_type` enum('hourly','daily','weekly','monthly') NOT NULL DEFAULT 'hourly',
  `reservation_duration` int(11) NOT NULL DEFAULT 1 COMMENT 'Duration in hours/days based on reservation_type',
  `guest_count` int(11) NOT NULL DEFAULT 1,
  `special_requests` text DEFAULT NULL,
  `check_in_time` datetime DEFAULT NULL,
  `check_out_time` datetime DEFAULT NULL,
  `cancellation_reason` text DEFAULT NULL,
  `cancellation_time` datetime DEFAULT NULL,
  PRIMARY KEY (`booking_id`),
  KEY `booking_status_code` (`booking_status_code`),
  KEY `payment_status_code` (`payment_status_code`),
  KEY `idx_booking_user` (`user_id`),
  KEY `idx_booking_venue` (`venue_id`,`booking_start_time`),
  KEY `idx_booking_space` (`space_id`),
  KEY `idx_booking_company` (`company_id`),
  KEY `idx_reservation_status` (`reservation_status`),
  KEY `idx_reservation_type` (`reservation_type`),
  KEY `idx_check_in_time` (`check_in_time`),
  KEY `idx_check_out_time` (`check_out_time`),
  CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`user_id`),
  CONSTRAINT `booking_ibfk_2` FOREIGN KEY (`venue_id`) REFERENCES `venue` (`venue_id`),
  CONSTRAINT `booking_ibfk_3` FOREIGN KEY (`space_id`) REFERENCES `space` (`space_id`),
  CONSTRAINT `booking_ibfk_4` FOREIGN KEY (`booking_status_code`) REFERENCES `lu_booking_status` (`booking_status_code`),
  CONSTRAINT `booking_ibfk_5` FOREIGN KEY (`payment_status_code`) REFERENCES `lu_payment_status` (`payment_status_code`),
  CONSTRAINT `booking_ibfk_6` FOREIGN KEY (`company_id`) REFERENCES `company` (`company_id`),
  CONSTRAINT `CONSTRAINT_1` CHECK (`booking_end_time` > `booking_start_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking`
--

LOCK TABLES `booking` WRITE;
/*!40000 ALTER TABLE `booking` DISABLE KEYS */;
INSERT INTO `booking` VALUES ('2d4c8227-9bb8-11f0-89ff-c9e316c39088','05f194a7-98b8-11f0-8a6c-cbe92d273dbc','ff90d9ba-9bb7-11f0-89ff-c9e316c39088','ff917149-9bb7-11f0-89ff-c9e316c39088','2025-09-27 18:39:38','2025-09-27 20:39:38','Confirmed',2000.00,'Pending','ff9017e3-9bb7-11f0-89ff-c9e316c39088','2025-09-27 18:39:38','2025-09-27 18:39:38','pending','hourly',1,1,NULL,NULL,NULL,NULL,NULL),('ff923901-9bb7-11f0-89ff-c9e316c39088','05f194a7-98b8-11f0-8a6c-cbe92d273dbc','ff90d9ba-9bb7-11f0-89ff-c9e316c39088','ff917149-9bb7-11f0-89ff-c9e316c39088','2025-09-27 18:38:22','2025-09-27 20:38:22','Confirmed',2000.00,'Pending','ff9017e3-9bb7-11f0-89ff-c9e316c39088','2025-09-27 18:38:22','2025-09-27 18:38:22','pending','hourly',1,1,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `booking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking_participant`
--

DROP TABLE IF EXISTS `booking_participant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking_participant` (
  `booking_participant_id` char(36) NOT NULL DEFAULT uuid(),
  `booking_id` char(36) NOT NULL,
  `user_id` char(36) DEFAULT NULL,
  `guest_email` varchar(255) DEFAULT NULL,
  `invited_flag` tinyint(1) DEFAULT 0,
  `checked_in_flag` tinyint(1) DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`booking_participant_id`),
  KEY `user_id` (`user_id`),
  KEY `idx_booking_participant_booking` (`booking_id`),
  CONSTRAINT `booking_participant_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`) ON DELETE CASCADE,
  CONSTRAINT `booking_participant_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking_participant`
--

LOCK TABLES `booking_participant` WRITE;
/*!40000 ALTER TABLE `booking_participant` DISABLE KEYS */;
INSERT INTO `booking_participant` VALUES ('2afd6457-9bb9-11f0-89ff-c9e316c39088','2d4c8227-9bb8-11f0-89ff-c9e316c39088','05f194a7-98b8-11f0-8a6c-cbe92d273dbc',NULL,0,1,'2025-09-27 18:46:44'),('32b539eb-9bb8-11f0-89ff-c9e316c39088','2d4c8227-9bb8-11f0-89ff-c9e316c39088','05f194a7-98b8-11f0-8a6c-cbe92d273dbc',NULL,1,0,'2025-09-27 18:39:48'),('97e52531-9bb8-11f0-89ff-c9e316c39088','2d4c8227-9bb8-11f0-89ff-c9e316c39088','05f194a7-98b8-11f0-8a6c-cbe92d273dbc',NULL,1,1,'2025-09-27 18:42:37');
/*!40000 ALTER TABLE `booking_participant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `company`
--

DROP TABLE IF EXISTS `company`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `company` (
  `company_id` char(36) NOT NULL DEFAULT uuid(),
  `company_name` varchar(255) NOT NULL,
  `subscription_plan_code` varchar(50) DEFAULT NULL,
  `billing_cycle_code` varchar(50) DEFAULT NULL,
  `active_flag` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by_user_id` char(36) DEFAULT NULL,
  PRIMARY KEY (`company_id`),
  KEY `subscription_plan_code` (`subscription_plan_code`),
  KEY `billing_cycle_code` (`billing_cycle_code`),
  KEY `created_by_user_id` (`created_by_user_id`),
  CONSTRAINT `company_ibfk_1` FOREIGN KEY (`subscription_plan_code`) REFERENCES `lu_subscription_plan` (`subscription_plan_code`),
  CONSTRAINT `company_ibfk_2` FOREIGN KEY (`billing_cycle_code`) REFERENCES `lu_billing_cycle` (`billing_cycle_code`),
  CONSTRAINT `company_ibfk_3` FOREIGN KEY (`created_by_user_id`) REFERENCES `app_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `company`
--

LOCK TABLES `company` WRITE;
/*!40000 ALTER TABLE `company` DISABLE KEYS */;
INSERT INTO `company` VALUES ('2afa3814-9bb9-11f0-89ff-c9e316c39088','Tech Innovations Ltd','Premium','Monthly',1,'2025-09-27 18:46:44','2025-09-27 18:46:44',NULL),('3d3caa31-9bb8-11f0-89ff-c9e316c39088','Tech Innovations Ltd','Premium','Monthly',1,'2025-09-27 18:40:05','2025-09-27 18:40:05',NULL),('f560c38e-98b7-11f0-8a6c-cbe92d273dbc','Acme Co.','Premium','Monthly',1,'2025-09-23 23:00:31','2025-09-23 23:00:31',NULL),('f560ca7b-98b7-11f0-8a6c-cbe92d273dbc','BlueTech Ltd.','Enterprise','Quarterly',1,'2025-09-23 23:00:31','2025-09-23 23:00:31',NULL),('f560cc26-98b7-11f0-8a6c-cbe92d273dbc','Startup Labs','Basic','Monthly',1,'2025-09-23 23:00:31','2025-09-23 23:00:31',NULL),('ff9017e3-9bb7-11f0-89ff-c9e316c39088','Tech Innovations Ltd','Premium','Monthly',1,'2025-09-27 18:38:22','2025-09-27 18:38:22',NULL);
/*!40000 ALTER TABLE `company` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoice`
--

DROP TABLE IF EXISTS `invoice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice` (
  `invoice_id` char(36) NOT NULL DEFAULT uuid(),
  `company_id` char(36) NOT NULL,
  `invoice_period_start` date NOT NULL,
  `invoice_period_end` date NOT NULL,
  `currency` char(3) NOT NULL,
  `subtotal_amount` decimal(12,2) NOT NULL,
  `tax_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(12,2) NOT NULL,
  `invoice_status` varchar(50) NOT NULL DEFAULT 'Draft',
  `issued_date` date DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`invoice_id`),
  KEY `company_id` (`company_id`),
  CONSTRAINT `invoice_ibfk_1` FOREIGN KEY (`company_id`) REFERENCES `company` (`company_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice`
--

LOCK TABLES `invoice` WRITE;
/*!40000 ALTER TABLE `invoice` DISABLE KEYS */;
INSERT INTO `invoice` VALUES ('ff94ac5d-9bb7-11f0-89ff-c9e316c39088','ff9017e3-9bb7-11f0-89ff-c9e316c39088','2025-09-01','2025-09-30','KES',2000.00,320.00,2320.00,'Draft','2025-09-25','2025-10-05','2025-09-27 18:38:22','2025-09-27 18:38:22');
/*!40000 ALTER TABLE `invoice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoice_booking_map`
--

DROP TABLE IF EXISTS `invoice_booking_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice_booking_map` (
  `invoice_id` char(36) NOT NULL,
  `booking_id` char(36) NOT NULL,
  PRIMARY KEY (`invoice_id`,`booking_id`),
  KEY `booking_id` (`booking_id`),
  CONSTRAINT `invoice_booking_map_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `invoice` (`invoice_id`) ON DELETE CASCADE,
  CONSTRAINT `invoice_booking_map_ibfk_2` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice_booking_map`
--

LOCK TABLES `invoice_booking_map` WRITE;
/*!40000 ALTER TABLE `invoice_booking_map` DISABLE KEYS */;
INSERT INTO `invoice_booking_map` VALUES ('ff94ac5d-9bb7-11f0-89ff-c9e316c39088','2d4c8227-9bb8-11f0-89ff-c9e316c39088'),('ff94ac5d-9bb7-11f0-89ff-c9e316c39088','ff923901-9bb7-11f0-89ff-c9e316c39088');
/*!40000 ALTER TABLE `invoice_booking_map` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lu_account_status`
--

DROP TABLE IF EXISTS `lu_account_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `lu_account_status` (
  `account_status_code` varchar(50) NOT NULL,
  `account_status_desc` varchar(255) NOT NULL,
  PRIMARY KEY (`account_status_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lu_account_status`
--

LOCK TABLES `lu_account_status` WRITE;
/*!40000 ALTER TABLE `lu_account_status` DISABLE KEYS */;
INSERT INTO `lu_account_status` VALUES ('Active','Active account'),('Deleted','Deleted account'),('Suspended','Suspended account');
/*!40000 ALTER TABLE `lu_account_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lu_billing_cycle`
--

DROP TABLE IF EXISTS `lu_billing_cycle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `lu_billing_cycle` (
  `billing_cycle_code` varchar(50) NOT NULL,
  `billing_cycle_desc` varchar(255) NOT NULL,
  PRIMARY KEY (`billing_cycle_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lu_billing_cycle`
--

LOCK TABLES `lu_billing_cycle` WRITE;
/*!40000 ALTER TABLE `lu_billing_cycle` DISABLE KEYS */;
INSERT INTO `lu_billing_cycle` VALUES ('Annual','Billed annually'),('Monthly','Billed monthly'),('Quarterly','Billed quarterly');
/*!40000 ALTER TABLE `lu_billing_cycle` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lu_booking_status`
--

DROP TABLE IF EXISTS `lu_booking_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `lu_booking_status` (
  `booking_status_code` varchar(50) NOT NULL,
  `booking_status_desc` varchar(255) NOT NULL,
  PRIMARY KEY (`booking_status_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lu_booking_status`
--

LOCK TABLES `lu_booking_status` WRITE;
/*!40000 ALTER TABLE `lu_booking_status` DISABLE KEYS */;
INSERT INTO `lu_booking_status` VALUES ('Cancelled','Cancelled'),('Completed','Completed'),('Confirmed','Confirmed'),('Pending','Awaiting confirmation');
/*!40000 ALTER TABLE `lu_booking_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lu_payment_method`
--

DROP TABLE IF EXISTS `lu_payment_method`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `lu_payment_method` (
  `payment_method_code` varchar(50) NOT NULL,
  `payment_method_desc` varchar(255) NOT NULL,
  PRIMARY KEY (`payment_method_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lu_payment_method`
--

LOCK TABLES `lu_payment_method` WRITE;
/*!40000 ALTER TABLE `lu_payment_method` DISABLE KEYS */;
INSERT INTO `lu_payment_method` VALUES ('Card','Credit/Debit Card'),('Mpesa','Mobile Money (Mpesa)'),('PayPal','PayPal');
/*!40000 ALTER TABLE `lu_payment_method` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lu_payment_status`
--

DROP TABLE IF EXISTS `lu_payment_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `lu_payment_status` (
  `payment_status_code` varchar(50) NOT NULL,
  `payment_status_desc` varchar(255) NOT NULL,
  PRIMARY KEY (`payment_status_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lu_payment_status`
--

LOCK TABLES `lu_payment_status` WRITE;
/*!40000 ALTER TABLE `lu_payment_status` DISABLE KEYS */;
INSERT INTO `lu_payment_status` VALUES ('Failed','Payment failed'),('Paid','Payment completed'),('Pending','Awaiting payment'),('Refunded','Payment refunded');
/*!40000 ALTER TABLE `lu_payment_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lu_perks`
--

DROP TABLE IF EXISTS `lu_perks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `lu_perks` (
  `perk_code` varchar(50) NOT NULL,
  `perk_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`perk_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lu_perks`
--

LOCK TABLES `lu_perks` WRITE;
/*!40000 ALTER TABLE `lu_perks` DISABLE KEYS */;
INSERT INTO `lu_perks` VALUES ('COFFEE','Unlimited Tea/Coffee/Water','Complimentary beverages','2025-09-28 18:31:24'),('DISCOUNT','Discounts on F&B','Food and beverage discounts','2025-09-28 18:31:24'),('GYM','Pool/Gym Access','Access to fitness facilities','2025-09-28 18:31:24'),('KITCHEN','Kitchen Access','Shared kitchen facilities','2025-09-28 18:31:24'),('LOCKER','Personal Lockers','Secure storage lockers','2025-09-28 18:31:24'),('MEETING_ROOM','Meeting Rooms','Access to meeting rooms','2025-09-28 18:31:24'),('PARKING','Free Parking','Complimentary parking space','2025-09-28 18:31:24'),('PLAY_AREA','Play Area','Children play area','2025-09-28 18:31:24'),('PRINTER','Printer Access','Printing and scanning facilities','2025-09-28 18:31:24'),('WIFI','Wi-Fi','High-speed wireless internet','2025-09-28 18:31:24');
/*!40000 ALTER TABLE `lu_perks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lu_space_type`
--

DROP TABLE IF EXISTS `lu_space_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `lu_space_type` (
  `space_type_code` varchar(50) NOT NULL,
  `space_type_desc` varchar(255) NOT NULL,
  PRIMARY KEY (`space_type_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lu_space_type`
--

LOCK TABLES `lu_space_type` WRITE;
/*!40000 ALTER TABLE `lu_space_type` DISABLE KEYS */;
INSERT INTO `lu_space_type` VALUES ('Boardroom','Boardroom or meeting room'),('PrivateRoom','Private room or office'),('SharedDesk','Shared desk or hotdesk');
/*!40000 ALTER TABLE `lu_space_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lu_subscription_plan`
--

DROP TABLE IF EXISTS `lu_subscription_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `lu_subscription_plan` (
  `subscription_plan_code` varchar(50) NOT NULL,
  `subscription_plan_desc` varchar(255) NOT NULL,
  PRIMARY KEY (`subscription_plan_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lu_subscription_plan`
--

LOCK TABLES `lu_subscription_plan` WRITE;
/*!40000 ALTER TABLE `lu_subscription_plan` DISABLE KEYS */;
INSERT INTO `lu_subscription_plan` VALUES ('Basic','Basic subscription'),('Enterprise','Enterprise subscription'),('Premium','Premium subscription');
/*!40000 ALTER TABLE `lu_subscription_plan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lu_user_type`
--

DROP TABLE IF EXISTS `lu_user_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `lu_user_type` (
  `user_type_code` varchar(50) NOT NULL,
  `user_type_desc` varchar(255) NOT NULL,
  PRIMARY KEY (`user_type_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lu_user_type`
--

LOCK TABLES `lu_user_type` WRITE;
/*!40000 ALTER TABLE `lu_user_type` DISABLE KEYS */;
INSERT INTO `lu_user_type` VALUES ('ADMIN','Administrator'),('CorporateAdmin','Corporate tenant admin'),('CorporateUser','Corporate employee'),('CUSTOMER','Customer'),('Individual','Public / freelancer user'),('PartnerAdmin','Venue/partner admin'),('SPACE_MANAGER','Space Manager'),('STAFF','Staff'),('SUPER_ADMIN','Super Administrator'),('VENUE_OWNER','Venue Owner');
/*!40000 ALTER TABLE `lu_user_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lu_venue_type`
--

DROP TABLE IF EXISTS `lu_venue_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `lu_venue_type` (
  `venue_type_code` varchar(50) NOT NULL,
  `venue_type_desc` varchar(255) NOT NULL,
  PRIMARY KEY (`venue_type_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lu_venue_type`
--

LOCK TABLES `lu_venue_type` WRITE;
/*!40000 ALTER TABLE `lu_venue_type` DISABLE KEYS */;
INSERT INTO `lu_venue_type` VALUES ('CoffeeShop','Coffee shop workspace'),('CoworkingHub','Dedicated coworking facility'),('Hotel','Hotel lobby/meeting workspace');
/*!40000 ALTER TABLE `lu_venue_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_items`
--

DROP TABLE IF EXISTS `menu_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `space_id` varchar(36) NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `item_description` text DEFAULT NULL,
  `item_type` enum('FOOD','DRINK','SNACK','BEVERAGE') NOT NULL,
  `category` varchar(100) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `currency` varchar(3) DEFAULT 'KES',
  `is_available` tinyint(1) DEFAULT 1,
  `image_url` varchar(500) DEFAULT NULL,
  `dietary_info` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`dietary_info`)),
  `preparation_time` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_space_id` (`space_id`),
  KEY `idx_item_type` (`item_type`),
  KEY `idx_category` (`category`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_items`
--

LOCK TABLES `menu_items` WRITE;
/*!40000 ALTER TABLE `menu_items` DISABLE KEYS */;
INSERT INTO `menu_items` VALUES (1,'39ea0b73-9ee9-11f0-8a10-cae41ad2d19e','Espresso','Rich and bold single shot espresso','DRINK','Coffee',120.00,'KES',1,NULL,'[\"vegan\", \"dairy-free\"]',NULL,'2025-10-09 17:23:20','2025-10-09 17:23:20'),(2,'39ea0b73-9ee9-11f0-8a10-cae41ad2d19e','Cappuccino','Classic cappuccino with steamed milk','DRINK','Coffee',180.00,'KES',1,NULL,'[\"vegetarian\"]',NULL,'2025-10-09 17:23:20','2025-10-09 17:23:20'),(3,'39ea0b73-9ee9-11f0-8a10-cae41ad2d19e','Croissant','Buttery French croissant','FOOD','Pastries',150.00,'KES',1,NULL,'[\"vegetarian\"]',NULL,'2025-10-09 17:23:20','2025-10-09 17:23:20'),(4,'39ea1777-9ee9-11f0-8a10-cae41ad2d19e','Green Tea','Premium Japanese green tea','DRINK','Tea',100.00,'KES',1,NULL,'[\"vegan\", \"gluten-free\"]',NULL,'2025-10-09 17:23:20','2025-10-09 17:23:20'),(5,'39ea1777-9ee9-11f0-8a10-cae41ad2d19e','Club Sandwich','Triple-decker club sandwich','FOOD','Sandwiches',450.00,'KES',1,NULL,'[]',NULL,'2025-10-09 17:23:20','2025-10-09 17:23:20');
/*!40000 ALTER TABLE `menu_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `payment_id` char(36) NOT NULL DEFAULT uuid(),
  `booking_id` char(36) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `currency` char(3) NOT NULL,
  `payment_method_code` varchar(50) NOT NULL,
  `transaction_ref` varchar(255) DEFAULT NULL,
  `payment_timestamp` datetime NOT NULL DEFAULT current_timestamp(),
  `status_code` varchar(50) NOT NULL,
  `gateway_payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`gateway_payload`)),
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`payment_id`),
  KEY `payment_method_code` (`payment_method_code`),
  KEY `status_code` (`status_code`),
  KEY `idx_payment_booking` (`booking_id`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`) ON DELETE CASCADE,
  CONSTRAINT `payment_ibfk_2` FOREIGN KEY (`payment_method_code`) REFERENCES `lu_payment_method` (`payment_method_code`),
  CONSTRAINT `payment_ibfk_3` FOREIGN KEY (`status_code`) REFERENCES `lu_payment_status` (`payment_status_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES ('2afdd9c8-9bb9-11f0-89ff-c9e316c39088','2d4c8227-9bb8-11f0-89ff-c9e316c39088',2000.00,'KES','Mpesa','MP123456789','2025-09-27 18:46:44','Paid',NULL,'2025-09-27 18:46:44'),('ff932c3e-9bb7-11f0-89ff-c9e316c39088','ff923901-9bb7-11f0-89ff-c9e316c39088',2000.00,'KES','Mpesa','MP123456789','2025-09-27 18:38:22','Paid',NULL,'2025-09-27 18:38:22');
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_audit_log`
--

DROP TABLE IF EXISTS `payment_audit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_audit_log` (
  `audit_id` char(36) NOT NULL DEFAULT uuid(),
  `payment_id` char(36) NOT NULL,
  `action_type` enum('CAPTURED','REFUNDED','FAILED') NOT NULL,
  `performed_by_user` char(36) DEFAULT NULL,
  `amount` decimal(12,2) NOT NULL,
  `reason` text DEFAULT NULL,
  `performed_at` datetime NOT NULL DEFAULT current_timestamp(),
  `snapshot_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`snapshot_json`)),
  PRIMARY KEY (`audit_id`),
  KEY `performed_by_user` (`performed_by_user`),
  KEY `idx_payment_audit_payment` (`payment_id`),
  CONSTRAINT `payment_audit_log_ibfk_1` FOREIGN KEY (`payment_id`) REFERENCES `payment` (`payment_id`) ON DELETE CASCADE,
  CONSTRAINT `payment_audit_log_ibfk_2` FOREIGN KEY (`performed_by_user`) REFERENCES `app_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_audit_log`
--

LOCK TABLES `payment_audit_log` WRITE;
/*!40000 ALTER TABLE `payment_audit_log` DISABLE KEYS */;
INSERT INTO `payment_audit_log` VALUES ('2afe7f5c-9bb9-11f0-89ff-c9e316c39088','2afdd9c8-9bb9-11f0-89ff-c9e316c39088','CAPTURED',NULL,2000.00,'Initial capture','2025-09-27 18:46:44','{\"gateway\": \"Safaricom\", \"status\": \"Success\"}'),('ff93ea45-9bb7-11f0-89ff-c9e316c39088','ff932c3e-9bb7-11f0-89ff-c9e316c39088','CAPTURED',NULL,2000.00,'Initial capture','2025-09-27 18:38:22','{\"gateway\": \"Safaricom\", \"status\": \"Success\"}');
/*!40000 ALTER TABLE `payment_audit_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation_extras`
--

DROP TABLE IF EXISTS `reservation_extras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation_extras` (
  `extra_id` char(36) NOT NULL DEFAULT uuid(),
  `booking_id` char(36) NOT NULL,
  `extra_type` varchar(100) NOT NULL COMMENT 'amenity, service, equipment',
  `extra_name` varchar(255) NOT NULL,
  `extra_description` text DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `unit_price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`extra_id`),
  KEY `idx_booking_id` (`booking_id`),
  KEY `idx_extra_type` (`extra_type`),
  CONSTRAINT `reservation_extras_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation_extras`
--

LOCK TABLES `reservation_extras` WRITE;
/*!40000 ALTER TABLE `reservation_extras` DISABLE KEYS */;
/*!40000 ALTER TABLE `reservation_extras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation_guests`
--

DROP TABLE IF EXISTS `reservation_guests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation_guests` (
  `guest_id` char(36) NOT NULL DEFAULT uuid(),
  `booking_id` char(36) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `id_type` varchar(50) DEFAULT NULL COMMENT 'passport, national_id, drivers_license',
  `id_number` varchar(100) DEFAULT NULL,
  `is_primary_guest` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`guest_id`),
  KEY `idx_booking_id` (`booking_id`),
  KEY `idx_primary_guest` (`is_primary_guest`),
  CONSTRAINT `reservation_guests_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation_guests`
--

LOCK TABLES `reservation_guests` WRITE;
/*!40000 ALTER TABLE `reservation_guests` DISABLE KEYS */;
/*!40000 ALTER TABLE `reservation_guests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation_notes`
--

DROP TABLE IF EXISTS `reservation_notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation_notes` (
  `note_id` char(36) NOT NULL DEFAULT uuid(),
  `booking_id` char(36) NOT NULL,
  `note_type` enum('internal','customer','system') NOT NULL DEFAULT 'internal',
  `note_text` text NOT NULL,
  `created_by` varchar(255) DEFAULT NULL COMMENT 'user_id or system',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`note_id`),
  KEY `idx_booking_id` (`booking_id`),
  KEY `idx_note_type` (`note_type`),
  KEY `idx_created_at` (`created_at`),
  CONSTRAINT `reservation_notes_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation_notes`
--

LOCK TABLES `reservation_notes` WRITE;
/*!40000 ALTER TABLE `reservation_notes` DISABLE KEYS */;
/*!40000 ALTER TABLE `reservation_notes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_permission`
--

DROP TABLE IF EXISTS `role_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_permission` (
  `role_id` char(36) NOT NULL,
  `permission_id` char(36) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`role_id`,`permission_id`),
  KEY `permission_id` (`permission_id`),
  CONSTRAINT `role_permission_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `app_role` (`role_id`) ON DELETE CASCADE,
  CONSTRAINT `role_permission_ibfk_2` FOREIGN KEY (`permission_id`) REFERENCES `app_permission` (`permission_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_permission`
--

LOCK TABLES `role_permission` WRITE;
/*!40000 ALTER TABLE `role_permission` DISABLE KEYS */;
INSERT INTO `role_permission` VALUES ('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684229-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684724-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684862-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c6848e4-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684960-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c6849cf-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684a3a-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684aaa-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684b1b-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684b82-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684be5-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684c4a-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684caf-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684d14-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684d78-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684deb-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684e5b-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684ec8-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684f2d-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684f8e-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c684ff3-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c685059-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c6850be-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c685130-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c685195-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c6851fb-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c6853d0-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c68543d-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c6854b8-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c685528-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c685594-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c6855fd-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c685665-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c6856e8-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c68575f-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c6857d9-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c685843-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c6858ac-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c685941-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c6859da-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c685a53-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c685abc-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c685b2b-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c685b93-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c685c06-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c685c97-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','4c685d3a-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','c11ab6a9-9d6f-11f0-8b05-ccf04eb295d2','2025-09-29 23:08:57'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','c11abb70-9d6f-11f0-8b05-ccf04eb295d2','2025-09-29 23:08:57'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','c11abbfa-9d6f-11f0-8b05-ccf04eb295d2','2025-09-29 23:08:57'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','c11abc5f-9d6f-11f0-8b05-ccf04eb295d2','2025-09-29 23:08:57'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','c11abcc8-9d6f-11f0-8b05-ccf04eb295d2','2025-09-29 23:08:57'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','c11abda5-9d6f-11f0-8b05-ccf04eb295d2','2025-09-29 23:08:57'),('4b8e11db-9d6b-11f0-8b05-ccf04eb295d2','c11abe10-9d6f-11f0-8b05-ccf04eb295d2','2025-09-29 23:08:57'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684229-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684724-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684862-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c6848e4-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684960-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c6849cf-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684aaa-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684b1b-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684b82-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684be5-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684c4a-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684caf-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684d14-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684d78-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684deb-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684e5b-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684ec8-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684f2d-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684f8e-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c684ff3-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c685059-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c6850be-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c685130-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c685195-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c6851fb-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c6853d0-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c68543d-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c6854b8-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c685528-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c685594-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c6855fd-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c685665-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c6856e8-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c68575f-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c6857d9-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c685843-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c6858ac-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c685941-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c6859da-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c685a53-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c685abc-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c685b2b-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c685b93-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c685c06-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c685c97-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','4c685d3a-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','c11ab6a9-9d6f-11f0-8b05-ccf04eb295d2','2025-09-29 23:08:57'),('4b8e17b8-9d6b-11f0-8b05-ccf04eb295d2','c11abda5-9d6f-11f0-8b05-ccf04eb295d2','2025-09-29 23:08:57'),('4b8e1921-9d6b-11f0-8b05-ccf04eb295d2','4c684229-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e1921-9d6b-11f0-8b05-ccf04eb295d2','4c684724-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e1921-9d6b-11f0-8b05-ccf04eb295d2','4c684862-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e1921-9d6b-11f0-8b05-ccf04eb295d2','4c684b82-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e1921-9d6b-11f0-8b05-ccf04eb295d2','4c684c4a-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e1921-9d6b-11f0-8b05-ccf04eb295d2','4c684d14-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e1921-9d6b-11f0-8b05-ccf04eb295d2','4c684d78-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e1921-9d6b-11f0-8b05-ccf04eb295d2','4c684deb-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e1921-9d6b-11f0-8b05-ccf04eb295d2','4c684f2d-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e1921-9d6b-11f0-8b05-ccf04eb295d2','4c685130-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e1921-9d6b-11f0-8b05-ccf04eb295d2','4c685665-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e1921-9d6b-11f0-8b05-ccf04eb295d2','4c6857d9-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e1921-9d6b-11f0-8b05-ccf04eb295d2','4c685c97-9d6b-11f0-8b05-ccf04eb295d2','2025-09-29 22:34:37'),('4b8e1921-9d6b-11f0-8b05-ccf04eb295d2','c11abe10-9d6f-11f0-8b05-ccf04eb295d2','2025-09-29 23:08:58');
/*!40000 ALTER TABLE `role_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `space`
--

DROP TABLE IF EXISTS `space`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `space` (
  `space_id` char(36) NOT NULL DEFAULT uuid(),
  `venue_id` char(36) NOT NULL,
  `space_name` varchar(255) NOT NULL,
  `capacity` int(11) NOT NULL CHECK (`capacity` >= 1),
  `hourly_rate` decimal(10,2) DEFAULT NULL,
  `daily_rate` decimal(10,2) DEFAULT NULL,
  `availability_status` varchar(50) NOT NULL DEFAULT 'Available',
  `space_amenities_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`space_amenities_json`)),
  `space_type_code` varchar(50) DEFAULT NULL,
  `thumbnail_url` varchar(500) DEFAULT NULL COMMENT 'Quick access thumbnail URL for the space',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `access_hours_start` time DEFAULT NULL,
  `access_hours_end` time DEFAULT NULL,
  PRIMARY KEY (`space_id`),
  KEY `space_type_code` (`space_type_code`),
  KEY `idx_space_venue` (`venue_id`),
  CONSTRAINT `space_ibfk_1` FOREIGN KEY (`venue_id`) REFERENCES `venue` (`venue_id`) ON DELETE CASCADE,
  CONSTRAINT `space_ibfk_2` FOREIGN KEY (`space_type_code`) REFERENCES `lu_space_type` (`space_type_code`),
  CONSTRAINT `valid_access_hours` CHECK (`access_hours_start` < `access_hours_end` or `access_hours_start` is null or `access_hours_end` is null)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `space`
--

LOCK TABLES `space` WRITE;
/*!40000 ALTER TABLE `space` DISABLE KEYS */;
INSERT INTO `space` VALUES ('39ea0b73-9ee9-11f0-8a10-cae41ad2d19e','a5be1cd6-9e35-11f0-8adc-ccee458df31b','Executive Suite',8,150.00,900.00,'Available',NULL,'Boardroom','https://images.unsplash.com/photo-1566665797739-1674de7a421a?w=400&h=300&fit=crop','2025-10-01 20:08:18','2025-10-01 17:08:18','07:00:00','19:00:00'),('39ea1777-9ee9-11f0-8a10-cae41ad2d19e','a5be2450-9e35-11f0-8adc-ccee458df31b','Premium Boardroom',12,200.00,1200.00,'Available',NULL,'Boardroom','https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400&h=300&fit=crop','2025-10-01 20:08:18','2025-10-01 17:08:18','06:00:00','22:00:00'),('39ea1a68-9ee9-11f0-8a10-cae41ad2d19e','a5be20c1-9e35-11f0-8adc-ccee458df31b','Creative Studio',6,120.00,700.00,'Available',NULL,'PrivateRoom','https://images.unsplash.com/photo-1497366811353-6870744d04b2?w=400&h=300&fit=crop','2025-10-01 20:08:18','2025-10-01 17:08:18','07:00:00','20:00:00'),('39ea1bb9-9ee9-11f0-8a10-cae41ad2d19e','a5be1fd5-9e35-11f0-8adc-ccee458df31b','Innovation Lab',15,180.00,1000.00,'Available',NULL,'Boardroom','https://images.unsplash.com/photo-1497366754035-f200968a6e72?w=400&h=300&fit=crop','2025-10-01 20:08:18','2025-10-01 17:08:18','08:00:00','20:00:00'),('39ea1cf7-9ee9-11f0-8a10-cae41ad2d19e','a5be147f-9e35-11f0-8adc-ccee458df31b','ArtCaffe Workspace',4,25.00,150.00,'Available',NULL,'SharedDesk','https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=400&h=300&fit=crop','2025-10-01 20:08:18','2025-10-01 17:08:18','06:30:00','21:00:00'),('39ea1ec5-9ee9-11f0-8a10-cae41ad2d19e','a5be1edc-9e35-11f0-8adc-ccee458df31b','Java Lounge',3,20.00,120.00,'Available',NULL,'SharedDesk','https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=400&h=300&fit=crop','2025-10-01 20:08:18','2025-10-01 17:08:18','07:00:00','20:00:00'),('39ea1ffc-9ee9-11f0-8a10-cae41ad2d19e','a5be21ac-9e35-11f0-8adc-ccee458df31b','Family Workspace',5,30.00,180.00,'Available',NULL,'PrivateRoom','https://images.unsplash.com/photo-1463797221720-6acba875d37f?w=400&h=300&fit=crop','2025-10-01 20:08:18','2025-10-01 17:08:18','06:00:00','19:00:00'),('39ea2114-9ee9-11f0-8a10-cae41ad2d19e','a5be2289-9e35-11f0-8adc-ccee458df31b','CBD Hot Desk',1,15.00,80.00,'Available',NULL,'SharedDesk','https://images.unsplash.com/photo-1497215728101-856f4ea42174?w=400&h=300&fit=crop','2025-10-01 20:08:18','2025-10-01 17:08:18','08:00:00','18:00:00'),('39ea2225-9ee9-11f0-8a10-cae41ad2d19e','a5be1cd6-9e35-11f0-8adc-ccee458df31b','Flex Desk',1,18.00,100.00,'Available',NULL,'SharedDesk','https://images.unsplash.com/photo-1524758631624-e2822e304c36?w=400&h=300&fit=crop','2025-10-01 20:08:18','2025-10-01 17:08:18','07:00:00','19:00:00'),('39ea239c-9ee9-11f0-8a10-cae41ad2d19e','a5be1fd5-9e35-11f0-8adc-ccee458df31b','Tech Hub Desk',1,20.00,110.00,'Available',NULL,'SharedDesk','https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=400&h=300&fit=crop','2025-10-01 20:08:18','2025-10-01 17:08:18','08:00:00','20:00:00'),('39ea2468-9ee9-11f0-8a10-cae41ad2d19e','a5be20c1-9e35-11f0-8adc-ccee458df31b','Karen Office',2,35.00,200.00,'Available',NULL,'PrivateRoom','https://images.unsplash.com/photo-1497366216548-37526070297c?w=400&h=300&fit=crop','2025-10-01 20:08:18','2025-10-01 17:08:18','07:00:00','20:00:00'),('39ea275f-9ee9-11f0-8a10-cae41ad2d19e','a5be2289-9e35-11f0-8adc-ccee458df31b','Business Lounge',4,45.00,250.00,'Available',NULL,'PrivateRoom','https://images.unsplash.com/photo-1564069114553-7215e1ff1890?w=400&h=300&fit=crop','2025-10-01 20:08:18','2025-10-01 17:08:18','08:00:00','18:00:00'),('b7609081-d214-4b9c-ac38-bc51e202b2bb','ff90d9ba-9bb7-11f0-89ff-c9e316c39088','Boardroom A',1,0.01,0.02,'AVAILABLE',NULL,'Boardroom','https://images.unsplash.com/photo-1571624436279-b272aff752b5','2025-09-28 19:56:04','2025-09-30 17:37:39','00:57:00','23:39:00'),('ff917149-9bb7-11f0-89ff-c9e316c39088','ff90d9ba-9bb7-11f0-89ff-c9e316c39088','Boardroom A',10,1000.00,7000.00,'Available',NULL,'Boardroom','https://images.unsplash.com/photo-1497366216548-37526070297c','2025-09-27 18:38:22','2025-09-30 17:32:32','08:00:00','18:00:00');
/*!40000 ALTER TABLE `space` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `space_image`
--

DROP TABLE IF EXISTS `space_image`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `space_image` (
  `image_id` char(36) NOT NULL DEFAULT uuid(),
  `space_id` char(36) NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `image_name` varchar(255) DEFAULT NULL,
  `image_type` enum('thumbnail','gallery','floor_plan','main') NOT NULL DEFAULT 'gallery',
  `display_order` int(11) NOT NULL DEFAULT 0,
  `alt_text` varchar(255) DEFAULT NULL,
  `uploaded_by` char(36) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`image_id`),
  KEY `idx_space_id` (`space_id`),
  KEY `idx_image_type` (`image_type`),
  KEY `idx_display_order` (`display_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `space_image`
--

LOCK TABLES `space_image` WRITE;
/*!40000 ALTER TABLE `space_image` DISABLE KEYS */;
INSERT INTO `space_image` VALUES ('285bab52-9e24-11f0-8adc-ccee458df31b','ff917149-9bb7-11f0-89ff-c9e316c39088','https://images.unsplash.com/photo-1497366811353-6870744d04b2','boardroom-main.jpg','main',1,'Professional boardroom with large conference table',NULL,'2025-09-30 20:37:38','2025-09-30 20:37:38'),('285bb128-9e24-11f0-8adc-ccee458df31b','ff917149-9bb7-11f0-89ff-c9e316c39088','https://images.unsplash.com/photo-1497366754035-f200968a6e72','boardroom-seating.jpg','gallery',2,'Comfortable executive seating',NULL,'2025-09-30 20:37:38','2025-09-30 20:37:38'),('285bb259-9e24-11f0-8adc-ccee458df31b','ff917149-9bb7-11f0-89ff-c9e316c39088','https://images.unsplash.com/photo-1505373877841-8d25f7d46678','boardroom-technology.jpg','gallery',3,'Advanced presentation technology',NULL,'2025-09-30 20:37:38','2025-09-30 20:37:38'),('285bb3d5-9e24-11f0-8adc-ccee458df31b','ff917149-9bb7-11f0-89ff-c9e316c39088','https://images.unsplash.com/photo-1497366216548-37526070297c','boardroom-thumb.jpg','thumbnail',0,'Boardroom overview',NULL,'2025-09-30 20:37:38','2025-09-30 20:37:38'),('285bb4a8-9e24-11f0-8adc-ccee458df31b','b7609081-d214-4b9c-ac38-bc51e202b2bb','https://images.unsplash.com/photo-1571624436279-b272aff752b5','executive-boardroom-main.jpg','main',1,'Executive boardroom with modern design',NULL,'2025-09-30 20:37:38','2025-09-30 20:37:38'),('285bb6a0-9e24-11f0-8adc-ccee458df31b','b7609081-d214-4b9c-ac38-bc51e202b2bb','https://images.unsplash.com/photo-1558618047-3c8c76ca7d13','boardroom-layout.jpg','gallery',2,'Spacious boardroom layout',NULL,'2025-09-30 20:37:38','2025-09-30 20:37:38'),('285bb7c5-9e24-11f0-8adc-ccee458df31b','b7609081-d214-4b9c-ac38-bc51e202b2bb','https://images.unsplash.com/photo-1560448204-603b3fc33ddc','boardroom-detail.jpg','gallery',3,'Boardroom interior details',NULL,'2025-09-30 20:37:38','2025-09-30 20:37:38'),('285bb8a1-9e24-11f0-8adc-ccee458df31b','b7609081-d214-4b9c-ac38-bc51e202b2bb','https://images.unsplash.com/photo-1571624436279-b272aff752b5','executive-thumb.jpg','thumbnail',0,'Executive boardroom thumbnail',NULL,'2025-09-30 20:37:38','2025-09-30 20:37:38'),('30e2716f-9e0c-11f0-8a8a-cbea3442b2b4','actual-uuid-1','https://example.com/spaces/conf-room-1/main.jpg','conference-room-main.jpg','main',1,'Modern conference room with large table',NULL,'2025-09-30 17:46:04','2025-09-30 17:46:04'),('30e278bc-9e0c-11f0-8a8a-cbea3442b2b4','actual-uuid-1','https://example.com/spaces/conf-room-1/view.jpg','conference-room-view.jpg','gallery',2,'Window view from conference room',NULL,'2025-09-30 17:46:04','2025-09-30 17:46:04'),('30e27a0b-9e0c-11f0-8a8a-cbea3442b2b4','actual-uuid-1','https://example.com/spaces/conf-room-1/floorplan.png','conference-room-floorplan.png','floor_plan',3,'Conference room floor plan',NULL,'2025-09-30 17:46:04','2025-09-30 17:46:04'),('30e27ac8-9e0c-11f0-8a8a-cbea3442b2b4','actual-uuid-1','https://example.com/spaces/conf-room-1/thumb.jpg','conference-room-thumb.jpg','thumbnail',0,'Conference room thumbnail',NULL,'2025-09-30 17:46:04','2025-09-30 17:46:04'),('30e27b80-9e0c-11f0-8a8a-cbea3442b2b4','actual-uuid-2','https://example.com/spaces/event-hall-1/main.jpg','event-hall-main.jpg','main',1,'Large event hall with stage',NULL,'2025-09-30 17:46:04','2025-09-30 17:46:04'),('30e27c2b-9e0c-11f0-8a8a-cbea3442b2b4','actual-uuid-2','https://example.com/spaces/event-hall-1/seating.jpg','event-hall-seating.jpg','gallery',2,'Event hall seating arrangement',NULL,'2025-09-30 17:46:04','2025-09-30 17:46:04'),('30e27cc3-9e0c-11f0-8a8a-cbea3442b2b4','actual-uuid-2','https://example.com/spaces/event-hall-1/thumb.jpg','event-hall-thumb.jpg','thumbnail',0,'Event hall thumbnail',NULL,'2025-09-30 17:46:04','2025-09-30 17:46:04'),('30e27d59-9e0c-11f0-8a8a-cbea3442b2b4','actual-uuid-3','https://example.com/spaces/coworking-1/main.jpg','coworking-main.jpg','main',1,'Bright coworking space with desks',NULL,'2025-09-30 17:46:04','2025-09-30 17:46:04'),('30e27df7-9e0c-11f0-8a8a-cbea3442b2b4','actual-uuid-3','https://example.com/spaces/coworking-1/breakout.jpg','coworking-breakout.jpg','gallery',2,'Breakout area in coworking space',NULL,'2025-09-30 17:46:04','2025-09-30 17:46:04'),('30e27e99-9e0c-11f0-8a8a-cbea3442b2b4','actual-uuid-3','https://example.com/spaces/coworking-1/floorplan.png','coworking-floorplan.png','floor_plan',3,'Coworking space layout',NULL,'2025-09-30 17:46:04','2025-09-30 17:46:04'),('96fa0f3d-9ee9-11f0-8a10-cae41ad2d19e','39ea0b73-9ee9-11f0-8a10-cae41ad2d19e','https://images.unsplash.com/photo-1566665797739-1674de7a421a?w=600&h=400&fit=crop','executive-suite-main.jpg','main',1,'Luxury executive suite with modern furniture',NULL,'2025-10-01 20:10:54','2025-10-01 20:10:54'),('96fa1a64-9ee9-11f0-8a10-cae41ad2d19e','39ea0b73-9ee9-11f0-8a10-cae41ad2d19e','https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=600&h=400&fit=crop','executive-suite-view.jpg','gallery',2,'Executive suite with city views',NULL,'2025-10-01 20:10:54','2025-10-01 20:10:54'),('96fa1d0e-9ee9-11f0-8a10-cae41ad2d19e','39ea1777-9ee9-11f0-8a10-cae41ad2d19e','https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=600&h=400&fit=crop','premium-boardroom-main.jpg','main',1,'Premium boardroom with conference setup',NULL,'2025-10-01 20:10:54','2025-10-01 20:10:54'),('96fa2004-9ee9-11f0-8a10-cae41ad2d19e','39ea1777-9ee9-11f0-8a10-cae41ad2d19e','https://images.unsplash.com/photo-1616594039964-ae9021a400a0?w=600&h=400&fit=crop','premium-boardroom-tech.jpg','gallery',2,'Advanced technology in boardroom',NULL,'2025-10-01 20:10:54','2025-10-01 20:10:54'),('96fa2232-9ee9-11f0-8a10-cae41ad2d19e','39ea1a68-9ee9-11f0-8a10-cae41ad2d19e','https://images.unsplash.com/photo-1497366811353-6870744d04b2?w=600&h=400&fit=crop','creative-studio-main.jpg','main',1,'Creative studio workspace',NULL,'2025-10-01 20:10:54','2025-10-01 20:10:54'),('96fa245c-9ee9-11f0-8a10-cae41ad2d19e','39ea1a68-9ee9-11f0-8a10-cae41ad2d19e','https://images.unsplash.com/photo-1552664730-d307ca884978?w=600&h=400&fit=crop','creative-studio-collab.jpg','gallery',2,'Collaboration area in creative studio',NULL,'2025-10-01 20:10:54','2025-10-01 20:10:54'),('96fa2730-9ee9-11f0-8a10-cae41ad2d19e','39ea1cf7-9ee9-11f0-8a10-cae41ad2d19e','https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=600&h=400&fit=crop','artcaffe-main.jpg','main',1,'Cozy café workspace at ArtCaffe',NULL,'2025-10-01 20:10:54','2025-10-01 20:10:54'),('96fa2942-9ee9-11f0-8a10-cae41ad2d19e','39ea1cf7-9ee9-11f0-8a10-cae41ad2d19e','https://images.unsplash.com/photo-1445116572660-236099ec97a0?w=600&h=400&fit=crop','artcaffe-outdoor.jpg','gallery',2,'Outdoor seating area',NULL,'2025-10-01 20:10:54','2025-10-01 20:10:54'),('IMG001','SPACE001','https://images.unsplash.com/photo-1497366216548-37526070297c?w=600&h=400&fit=crop',NULL,'main',1,'Creative Hub Karen main workspace',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG002','SPACE001','https://images.unsplash.com/photo-1497366811353-6870744d04b2?w=600&h=400&fit=crop',NULL,'gallery',2,'Creative Hub Karen meeting area',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG003','SPACE001','https://images.unsplash.com/photo-1568992688065-536aad8a12f6?w=600&h=400&fit=crop',NULL,'gallery',3,'Creative Hub Karen lounge area',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG004','SPACE002','https://images.unsplash.com/photo-1524758631624-e2822e304c36?w=600&h=400&fit=crop',NULL,'main',1,'Westlands Work Lounge modern workspace',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG005','SPACE002','https://images.unsplash.com/photo-1497366754035-f200968a6e72?w=600&h=400&fit=crop',NULL,'gallery',2,'Westlands Work Lounge private offices',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG006','SPACE003','https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=600&h=400&fit=crop',NULL,'main',1,'Kilimani Innovation Lab creative space',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG007','SPACE003','https://images.unsplash.com/photo-1552664730-d307ca884978?w=600&h=400&fit=crop',NULL,'gallery',2,'Kilimani Innovation Lab collaboration area',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG008','SPACE004','https://images.unsplash.com/photo-1497215728101-856f4ea42174?w=600&h=400&fit=crop',NULL,'main',1,'CBD Executive Suite premium workspace',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG009','SPACE004','https://images.unsplash.com/photo-1564069114553-7215e1ff1890?w=600&h=400&fit=crop',NULL,'gallery',2,'CBD Executive Suite conference room',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG010','SPACE005','https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=600&h=400&fit=crop',NULL,'main',1,'ArtCaffe Westlands cozy café setting',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG011','SPACE005','https://images.unsplash.com/photo-1445116572660-236099ec97a0?w=600&h=400&fit=crop',NULL,'gallery',2,'ArtCaffe Westlands outdoor seating',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG012','SPACE006','https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=600&h=400&fit=crop',NULL,'main',1,'Java Kilimani modern café interior',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG013','SPACE006','https://images.unsplash.com/photo-1512486130939-2c4f79935e4f?w=600&h=400&fit=crop',NULL,'gallery',2,'Java Kilimani workspace area',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG014','SPACE007','https://images.unsplash.com/photo-1463797221720-6acba875d37f?w=600&h=400&fit=crop',NULL,'main',1,'Lavington Coffee Hub rustic interior',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG015','SPACE007','https://images.unsplash.com/photo-1486312338219-ce68d2c6f44d?w=600&h=400&fit=crop',NULL,'gallery',2,'Lavington Coffee Hub family area',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG016','SPACE008','https://images.unsplash.com/photo-1566665797739-1674de7a421a?w=600&h=400&fit=crop',NULL,'main',1,'Serena Business Lounge luxury interior',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG017','SPACE008','https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=600&h=400&fit=crop',NULL,'gallery',2,'Serena Business Lounge pool area',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG018','SPACE009','https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=600&h=400&fit=crop',NULL,'main',1,'Kileleshwa Executive Lounge workspace',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG019','SPACE009','https://images.unsplash.com/photo-1616594039964-ae9021a400a0?w=600&h=400&fit=crop',NULL,'gallery',2,'Kileleshwa Executive Lounge meeting room',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG020','SPACE010','https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=600&h=400&fit=crop',NULL,'main',1,'CBD Quiet Study Zone library setting',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03'),('IMG021','SPACE010','https://images.unsplash.com/photo-1521587760476-6c12a4b040da?w=600&h=400&fit=crop',NULL,'gallery',2,'CBD Quiet Study Zone reading area',NULL,'2025-09-30 22:32:03','2025-09-30 22:32:03');
/*!40000 ALTER TABLE `space_image` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `space_perks`
--

DROP TABLE IF EXISTS `space_perks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `space_perks` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `space_id` varchar(36) NOT NULL,
  `perk_code` varchar(50) NOT NULL,
  `menu_item_id` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_space_perk` (`space_id`,`perk_code`)
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `space_perks`
--

LOCK TABLES `space_perks` WRITE;
/*!40000 ALTER TABLE `space_perks` DISABLE KEYS */;
INSERT INTO `space_perks` VALUES (1,'39ea0b73-9ee9-11f0-8a10-cae41ad2d19e','COFFEE',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(2,'39ea0b73-9ee9-11f0-8a10-cae41ad2d19e','GYM',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(3,'39ea0b73-9ee9-11f0-8a10-cae41ad2d19e','MEETING_ROOM',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(4,'39ea0b73-9ee9-11f0-8a10-cae41ad2d19e','PARKING',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(5,'39ea0b73-9ee9-11f0-8a10-cae41ad2d19e','PRINTER',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(6,'39ea0b73-9ee9-11f0-8a10-cae41ad2d19e','WIFI',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(7,'39ea1777-9ee9-11f0-8a10-cae41ad2d19e','COFFEE',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(8,'39ea1777-9ee9-11f0-8a10-cae41ad2d19e','GYM',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(9,'39ea1777-9ee9-11f0-8a10-cae41ad2d19e','MEETING_ROOM',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(10,'39ea1777-9ee9-11f0-8a10-cae41ad2d19e','PARKING',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(11,'39ea1777-9ee9-11f0-8a10-cae41ad2d19e','PRINTER',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(12,'39ea1777-9ee9-11f0-8a10-cae41ad2d19e','WIFI',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(13,'39ea1a68-9ee9-11f0-8a10-cae41ad2d19e','COFFEE',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(14,'39ea1a68-9ee9-11f0-8a10-cae41ad2d19e','MEETING_ROOM',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(15,'39ea1a68-9ee9-11f0-8a10-cae41ad2d19e','PARKING',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(16,'39ea1a68-9ee9-11f0-8a10-cae41ad2d19e','WIFI',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(17,'39ea1bb9-9ee9-11f0-8a10-cae41ad2d19e','COFFEE',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(18,'39ea1bb9-9ee9-11f0-8a10-cae41ad2d19e','MEETING_ROOM',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(19,'39ea1bb9-9ee9-11f0-8a10-cae41ad2d19e','PARKING',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(20,'39ea1bb9-9ee9-11f0-8a10-cae41ad2d19e','PRINTER',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(21,'39ea1bb9-9ee9-11f0-8a10-cae41ad2d19e','WIFI',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(22,'39ea1cf7-9ee9-11f0-8a10-cae41ad2d19e','COFFEE',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(23,'39ea1cf7-9ee9-11f0-8a10-cae41ad2d19e','PARKING',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(24,'39ea1cf7-9ee9-11f0-8a10-cae41ad2d19e','WIFI',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(25,'39ea1ec5-9ee9-11f0-8a10-cae41ad2d19e','COFFEE',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(26,'39ea1ec5-9ee9-11f0-8a10-cae41ad2d19e','PARKING',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(27,'39ea1ec5-9ee9-11f0-8a10-cae41ad2d19e','WIFI',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(28,'39ea1ffc-9ee9-11f0-8a10-cae41ad2d19e','COFFEE',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(29,'39ea1ffc-9ee9-11f0-8a10-cae41ad2d19e','PARKING',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(30,'39ea1ffc-9ee9-11f0-8a10-cae41ad2d19e','PLAY_AREA',NULL,NULL,'2025-10-01 17:10:33','2025-10-09 17:22:48'),(31,'39ea1ffc-9ee9-11f0-8a10-cae41ad2d19e','WIFI',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(32,'39ea2114-9ee9-11f0-8a10-cae41ad2d19e','COFFEE',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(33,'39ea2114-9ee9-11f0-8a10-cae41ad2d19e','PARKING',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(34,'39ea2114-9ee9-11f0-8a10-cae41ad2d19e','WIFI',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(35,'39ea2225-9ee9-11f0-8a10-cae41ad2d19e','COFFEE',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(36,'39ea2225-9ee9-11f0-8a10-cae41ad2d19e','PARKING',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(37,'39ea2225-9ee9-11f0-8a10-cae41ad2d19e','WIFI',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(38,'39ea239c-9ee9-11f0-8a10-cae41ad2d19e','COFFEE',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(39,'39ea239c-9ee9-11f0-8a10-cae41ad2d19e','PARKING',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(40,'39ea239c-9ee9-11f0-8a10-cae41ad2d19e','PRINTER',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(41,'39ea239c-9ee9-11f0-8a10-cae41ad2d19e','WIFI',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(42,'39ea2468-9ee9-11f0-8a10-cae41ad2d19e','COFFEE',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(43,'39ea2468-9ee9-11f0-8a10-cae41ad2d19e','PARKING',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(44,'39ea2468-9ee9-11f0-8a10-cae41ad2d19e','WIFI',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(45,'39ea275f-9ee9-11f0-8a10-cae41ad2d19e','COFFEE',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(46,'39ea275f-9ee9-11f0-8a10-cae41ad2d19e','MEETING_ROOM',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(47,'39ea275f-9ee9-11f0-8a10-cae41ad2d19e','PARKING',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(48,'39ea275f-9ee9-11f0-8a10-cae41ad2d19e','PRINTER',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(49,'39ea275f-9ee9-11f0-8a10-cae41ad2d19e','WIFI',NULL,NULL,'2025-10-01 17:10:32','2025-10-09 17:22:48'),(50,'b7609081-d214-4b9c-ac38-bc51e202b2bb','COFFEE',NULL,NULL,'2025-09-29 16:47:32','2025-10-09 17:22:48'),(51,'b7609081-d214-4b9c-ac38-bc51e202b2bb','MEETING_ROOM',NULL,NULL,'2025-09-29 16:47:32','2025-10-09 17:22:48'),(52,'b7609081-d214-4b9c-ac38-bc51e202b2bb','PARKING',NULL,NULL,'2025-09-29 16:47:32','2025-10-09 17:22:48'),(53,'b7609081-d214-4b9c-ac38-bc51e202b2bb','PRINTER',NULL,NULL,'2025-09-29 16:47:32','2025-10-09 17:22:48'),(54,'b7609081-d214-4b9c-ac38-bc51e202b2bb','WIFI',NULL,NULL,'2025-09-29 16:47:32','2025-10-09 17:22:48'),(55,'ff917149-9bb7-11f0-89ff-c9e316c39088','COFFEE',NULL,NULL,'2025-09-29 16:47:32','2025-10-09 17:22:48'),(56,'ff917149-9bb7-11f0-89ff-c9e316c39088','DISCOUNT',NULL,NULL,'2025-09-29 16:47:32','2025-10-09 17:22:48'),(57,'ff917149-9bb7-11f0-89ff-c9e316c39088','LOCKER',NULL,NULL,'2025-09-29 16:47:32','2025-10-09 17:22:48'),(58,'ff917149-9bb7-11f0-89ff-c9e316c39088','MEETING_ROOM',NULL,NULL,'2025-09-29 16:47:32','2025-10-09 17:22:48'),(59,'ff917149-9bb7-11f0-89ff-c9e316c39088','WIFI',NULL,NULL,'2025-09-29 16:47:32','2025-10-09 17:22:48');
/*!40000 ALTER TABLE `space_perks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_activity_log`
--

DROP TABLE IF EXISTS `user_activity_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_activity_log` (
  `activity_id` char(36) NOT NULL DEFAULT uuid(),
  `user_id` char(36) NOT NULL,
  `activity_type` varchar(100) NOT NULL,
  `activity_desc` text DEFAULT NULL,
  `related_entity` char(36) DEFAULT NULL,
  `entity_type` varchar(100) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `activity_time` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`activity_id`),
  KEY `idx_user_activity_user` (`user_id`),
  CONSTRAINT `user_activity_log_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_activity_log`
--

LOCK TABLES `user_activity_log` WRITE;
/*!40000 ALTER TABLE `user_activity_log` DISABLE KEYS */;
INSERT INTO `user_activity_log` VALUES ('00d0ba7d-9bb8-11f0-89ff-c9e316c39088','05f194a7-98b8-11f0-8a6c-cbe92d273dbc','BOOKING_CREATED','Created a booking for Boardroom A',NULL,NULL,'192.168.1.10','Mozilla/5.0','2025-09-27 18:38:24'),('2bb82e08-9bb9-11f0-89ff-c9e316c39088','05f194a7-98b8-11f0-8a6c-cbe92d273dbc','BOOKING_CREATED','Created a booking for Boardroom A',NULL,NULL,'192.168.1.10','Mozilla/5.0','2025-09-27 18:46:45');
/*!40000 ALTER TABLE `user_activity_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_role`
--

DROP TABLE IF EXISTS `user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_role` (
  `user_id` char(36) NOT NULL,
  `role_id` char(36) NOT NULL,
  `assigned_at` datetime NOT NULL DEFAULT current_timestamp(),
  `assigned_by` char(36) DEFAULT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `role_id` (`role_id`),
  KEY `assigned_by` (`assigned_by`),
  CONSTRAINT `user_role_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `user_role_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `app_role` (`role_id`) ON DELETE CASCADE,
  CONSTRAINT `user_role_ibfk_3` FOREIGN KEY (`assigned_by`) REFERENCES `app_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_role`
--

LOCK TABLES `user_role` WRITE;
/*!40000 ALTER TABLE `user_role` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venue`
--

DROP TABLE IF EXISTS `venue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `venue` (
  `venue_id` char(36) NOT NULL DEFAULT uuid(),
  `venue_name` varchar(255) NOT NULL,
  `venue_type_code` varchar(50) NOT NULL,
  `owner_user_id` char(36) DEFAULT NULL,
  `address` varchar(255) NOT NULL,
  `city` varchar(100) NOT NULL,
  `country_code` char(2) NOT NULL,
  `latitude` decimal(9,6) NOT NULL,
  `longitude` decimal(9,6) NOT NULL,
  `wifi_speed_mbps` int(11) DEFAULT NULL,
  `amenities_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`amenities_json`)),
  `operating_hours_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`operating_hours_json`)),
  `pricing_model` varchar(100) NOT NULL,
  `active_flag` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`venue_id`),
  KEY `owner_user_id` (`owner_user_id`),
  KEY `idx_venue_type` (`venue_type_code`),
  KEY `idx_venue_geo` (`latitude`,`longitude`),
  KEY `idx_venue_active` (`active_flag`),
  CONSTRAINT `venue_ibfk_1` FOREIGN KEY (`venue_type_code`) REFERENCES `lu_venue_type` (`venue_type_code`),
  CONSTRAINT `venue_ibfk_2` FOREIGN KEY (`owner_user_id`) REFERENCES `app_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venue`
--

LOCK TABLES `venue` WRITE;
/*!40000 ALTER TABLE `venue` DISABLE KEYS */;
INSERT INTO `venue` VALUES ('01462545-98b8-11f0-8a6c-cbe92d273dbc','Central Hub','CoworkingHub',NULL,'123 Main Street','Nairobi','KE',-1.292100,36.821900,100,'{\"coffee\": true, \"parking\": true}','{\"mon-fri\": \"08:00-20:00\", \"sat\": \"09:00-17:00\"}','Hourly/Daily',1,'2025-09-23 23:00:51','2025-09-23 23:00:51'),('01462ea8-98b8-11f0-8a6c-cbe92d273dbc','Seaside Workspaces','Hotel',NULL,'456 Ocean Drive','Mombasa','KE',-4.043500,39.668200,50,'{\"pool\": true, \"wifi\": true}','{\"mon-sun\": \"07:00-22:00\"}','Hourly/Daily',1,'2025-09-23 23:00:51','2025-09-23 23:00:51'),('0146315f-98b8-11f0-8a6c-cbe92d273dbc','Downtown Collective','CoffeeShop',NULL,'789 Market Street','Nairobi','KE',-1.290000,36.820000,30,'{\"snacks\": true, \"wifi\": true}','{\"mon-fri\": \"08:00-18:00\"}','Hourly/Daily',1,'2025-09-23 23:00:51','2025-09-23 23:00:51'),('2afbcc76-9bb9-11f0-89ff-c9e316c39088','Nairobi Hub','CoworkingHub',NULL,'123 Westlands Rd','Nairobi','KE',-1.283330,36.816670,NULL,NULL,'{\"Mon-Fri\": \"08:00-18:00\", \"Sat\": \"09:00-14:00\"}','Hourly',1,'2025-09-27 18:46:44','2025-09-27 18:46:44'),('43a078fe-9bb8-11f0-89ff-c9e316c39088','Nairobi Hub','CoworkingHub',NULL,'123 Westlands Rd','Nairobi','KE',-1.283330,36.816670,NULL,NULL,'{\"Mon-Fri\": \"08:00-18:00\", \"Sat\": \"09:00-14:00\"}','Hourly',1,'2025-09-27 18:40:16','2025-09-27 18:40:16'),('a5be147f-9e35-11f0-8adc-ccee458df31b','ArtCaffe Westlands','CoffeeShop',NULL,'Westlands Mall, 2nd Floor','Nairobi','KE',-1.267300,36.806400,75,'{\"coffee\": true, \"wifi\": true, \"snacks\": true}','{\"mon-sun\": \"06:30-21:00\"}','Hourly/Daily',1,'2025-09-30 22:42:49','2025-09-30 22:42:49'),('a5be1cd6-9e35-11f0-8adc-ccee458df31b','Nairobi Garage','CoworkingHub',NULL,'Senteu Plaza, Galana Road','Nairobi','KE',-1.269200,36.807600,100,'{\"coffee\": true, \"wifi\": true, \"meeting_rooms\": true}','{\"mon-fri\": \"07:00-19:00\", \"sat\": \"09:00-16:00\"}','Hourly/Daily/Monthly',1,'2025-09-30 22:42:49','2025-09-30 22:42:49'),('a5be1edc-9e35-11f0-8adc-ccee458df31b','Java Kilimani','CoffeeShop',NULL,'Yaya Centre, Argwings Kodhek Road','Nairobi','KE',-1.292800,36.792300,50,'{\"coffee\": true, \"wifi\": true, \"parking\": true}','{\"mon-sun\": \"07:00-20:00\"}','Hourly/Daily',1,'2025-09-30 22:42:49','2025-09-30 22:42:49'),('a5be1fd5-9e35-11f0-8adc-ccee458df31b','iHub Nairobi','CoworkingHub',NULL,'Senteu Plaza, 4th Floor','Nairobi','KE',-1.292500,36.791800,150,'{\"coffee\": true, \"wifi\": true, \"events\": true}','{\"mon-fri\": \"08:00-20:00\"}','Hourly/Daily',1,'2025-09-30 22:42:49','2025-09-30 22:42:49'),('a5be20c1-9e35-11f0-8adc-ccee458df31b','The Hub Karen','CoworkingHub',NULL,'Karen Shopping Centre','Nairobi','KE',-1.319400,36.708600,80,'{\"coffee\": true, \"wifi\": true, \"gym\": true}','{\"mon-fri\": \"07:00-20:00\", \"sat\": \"08:00-17:00\"}','Hourly/Daily/Monthly',1,'2025-09-30 22:42:49','2025-09-30 22:42:49'),('a5be21ac-9e35-11f0-8adc-ccee458df31b','Lavington Coffee Hub','CoffeeShop',NULL,'James Gichuru Road','Nairobi','KE',-1.268900,36.793400,60,'{\"coffee\": true, \"wifi\": true, \"play_area\": true}','{\"mon-sun\": \"06:00-19:00\"}','Hourly/Daily',1,'2025-09-30 22:42:49','2025-09-30 22:42:49'),('a5be2289-9e35-11f0-8adc-ccee458df31b','CBD Business Lounge','CoworkingHub',NULL,'Koinange Street, Uchumi House','Nairobi','KE',-1.284700,36.821100,90,'{\"coffee\": true, \"wifi\": true, \"printing\": true}','{\"mon-fri\": \"08:00-18:00\"}','Hourly/Daily',1,'2025-09-30 22:42:49','2025-09-30 22:42:49'),('a5be235f-9e35-11f0-8adc-ccee458df31b','Serena Hotel Lounge','Hotel',NULL,'Processional Way','Nairobi','KE',-1.270800,36.812200,120,'{\"coffee\": true, \"wifi\": true, \"pool\": true, \"gym\": true}','{\"mon-sun\": \"05:00-23:00\"}','Hourly/Daily',1,'2025-09-30 22:42:49','2025-09-30 22:42:49'),('a5be2450-9e35-11f0-8adc-ccee458df31b','Radisson Blu Workspace','Hotel',NULL,'Elgon Road, Upper Hill','Nairobi','KE',-1.293600,36.805300,100,'{\"coffee\": true, \"wifi\": true, \"restaurant\": true}','{\"mon-sun\": \"06:00-22:00\"}','Hourly/Daily',1,'2025-09-30 22:42:49','2025-09-30 22:42:49'),('fb082074-98b7-11f0-8a6c-cbe92d273dbc','Central Hub','CoworkingHub',NULL,'123 Main Street','Nairobi','KE',-1.292100,36.821900,100,'{\"coffee\": true, \"parking\": true}','{\"mon-fri\": \"08:00-20:00\", \"sat\": \"09:00-17:00\"}','Hourly/Daily',1,'2025-09-23 23:00:40','2025-09-23 23:00:40'),('fb082b99-98b7-11f0-8a6c-cbe92d273dbc','Seaside Workspaces','Hotel',NULL,'456 Ocean Drive','Mombasa','KE',-4.043500,39.668200,50,'{\"pool\": true, \"wifi\": true}','{\"mon-sun\": \"07:00-22:00\"}','Hourly/Daily',1,'2025-09-23 23:00:40','2025-09-23 23:00:40'),('ff90d9ba-9bb7-11f0-89ff-c9e316c39088','Nairobi Hub','CoworkingHub',NULL,'123 Westlands Rd','Nairobi','KE',-1.283330,36.816670,NULL,NULL,'{\"Mon-Fri\": \"08:00-18:00\", \"Sat\": \"09:00-14:00\"}','Hourly',1,'2025-09-27 18:38:22','2025-09-27 18:38:22');
/*!40000 ALTER TABLE `venue` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-25 19:35:38
