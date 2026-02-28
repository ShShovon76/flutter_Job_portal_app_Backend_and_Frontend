/*
SQLyog Community v13.3.0 (64 bit)
MySQL - 8.0.43 : Database - job_portal
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`job_portal` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `job_portal`;

/*Table structure for table `admin_audit_logs` */

DROP TABLE IF EXISTS `admin_audit_logs`;

CREATE TABLE `admin_audit_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `action` varchar(255) NOT NULL,
  `details` varchar(2000) DEFAULT NULL,
  `ip_address` varchar(255) DEFAULT NULL,
  `timestamp` datetime(6) NOT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `admin_user_id` bigint DEFAULT NULL,
  `target_user_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKbtwshyurt1yhoxaa5bgptvy7y` (`admin_user_id`),
  KEY `FKoclfp10cp7or1pog3w1rd733j` (`target_user_id`),
  CONSTRAINT `FKbtwshyurt1yhoxaa5bgptvy7y` FOREIGN KEY (`admin_user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKoclfp10cp7or1pog3w1rd733j` FOREIGN KEY (`target_user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `admin_audit_logs` */

/*Table structure for table `application_status_history` */

DROP TABLE IF EXISTS `application_status_history`;

CREATE TABLE `application_status_history` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `changed_at` datetime(6) NOT NULL,
  `from_status` enum('APPLIED','INTERVIEW','OFFERED','REJECTED','SHORTLISTED','UNDER_REVIEW') NOT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `to_status` enum('APPLIED','INTERVIEW','OFFERED','REJECTED','SHORTLISTED','UNDER_REVIEW') NOT NULL,
  `application_id` bigint NOT NULL,
  `changed_by_user_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK282rofo5133li1xy4c87whkw7` (`application_id`),
  KEY `FKfb625atilolbfug9sqxe9xbt1` (`changed_by_user_id`),
  CONSTRAINT `FK282rofo5133li1xy4c87whkw7` FOREIGN KEY (`application_id`) REFERENCES `job_applications` (`id`),
  CONSTRAINT `FKfb625atilolbfug9sqxe9xbt1` FOREIGN KEY (`changed_by_user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `application_status_history` */

insert  into `application_status_history`(`id`,`changed_at`,`from_status`,`note`,`to_status`,`application_id`,`changed_by_user_id`) values 
(1,'2026-01-02 21:38:19.708395','APPLIED','Status updated','OFFERED',5,2),
(2,'2026-01-02 21:38:31.033359','APPLIED','Status updated','OFFERED',8,2);

/*Table structure for table `certifications` */

DROP TABLE IF EXISTS `certifications`;

CREATE TABLE `certifications` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `credential_url` varchar(255) DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `issue_date` date NOT NULL,
  `issuer` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `profile_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK1bix3gr19fmk28a60fg6ldiia` (`profile_id`),
  CONSTRAINT `FK1bix3gr19fmk28a60fg6ldiia` FOREIGN KEY (`profile_id`) REFERENCES `job_seeker_profiles` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `certifications` */

insert  into `certifications`(`id`,`credential_url`,`expiry_date`,`issue_date`,`issuer`,`title`,`profile_id`) values 
(1,'','2025-12-30','2025-12-18','hgggggggggggk','hgggggggggggg',1),
(2,'https://www.prothomalo.com/',NULL,'2026-02-22','gjjnmmjhh','ghjgf',3),
(3,'https://www.prothomalo.com/',NULL,'2026-02-04','fkfjfjfj','hdjdjdj',3);

/*Table structure for table `companies` */

DROP TABLE IF EXISTS `companies`;

CREATE TABLE `companies` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `about` varchar(4000) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `company_size` varchar(255) DEFAULT NULL,
  `cover_image_url` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `founded_year` int DEFAULT NULL,
  `industry` varchar(255) NOT NULL,
  `logo_url` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  `review_count` int DEFAULT NULL,
  `verified` bit(1) NOT NULL,
  `website` varchar(255) DEFAULT NULL,
  `owner_user_id` bigint NOT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK50ygfritln653mnfhxucoy8up` (`name`),
  KEY `FK7i9r2ajpffuvauxwy2iom40fa` (`owner_user_id`),
  CONSTRAINT `FK7i9r2ajpffuvauxwy2iom40fa` FOREIGN KEY (`owner_user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `companies` */

insert  into `companies`(`id`,`about`,`address`,`company_size`,`cover_image_url`,`email`,`founded_year`,`industry`,`logo_url`,`name`,`phone`,`rating`,`review_count`,`verified`,`website`,`owner_user_id`,`created_at`) values 
(1,'http://localhost:4200/employer/company-profile/editfgaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaafd','http://localhost:4200/employer/company-profile/edit','1000+','company-covers/69d9319f-4b93-4bbe-ab3e-078f275fb9f1.jpg','shovon@gmail.com',2020,'Not specified','company-logos/43172acd-0834-46cd-8763-274bb9c0e2e0.jpg','New Company','01677468117',0.0,0,'','http://localhost:4200/employer/company-profile/edit',2,'2025-12-20 20:52:22.775235'),
(2,NULL,NULL,NULL,NULL,NULL,NULL,'Not specified',NULL,'my company',NULL,0.0,0,'',NULL,4,'2025-12-24 02:25:20.829623'),
(3,'hxhchxhxhx',NULL,'51-200 employees','company-covers/b5300cf3-2d16-4fb9-a1a5-46ece5f15450.jpg','shovon@gmail.com',2020,'Not specified','company-logos/4422c5ea-bc60-4b48-9113-2a90b6acf236.png','Test Company',NULL,0.0,0,'',NULL,8,'2026-01-02 21:48:34.251581');

/*Table structure for table `company_reviews` */

DROP TABLE IF EXISTS `company_reviews`;

CREATE TABLE `company_reviews` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `comment` varchar(2000) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `rating` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `company_id` bigint NOT NULL,
  `reviewer_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKkpjxpw5kl37cad0twqje6cq63` (`company_id`),
  KEY `FKq3juqdv0r6uo37dpo2yw7t3n4` (`reviewer_id`),
  CONSTRAINT `FKkpjxpw5kl37cad0twqje6cq63` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`),
  CONSTRAINT `FKq3juqdv0r6uo37dpo2yw7t3n4` FOREIGN KEY (`reviewer_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `company_reviews` */

/*Table structure for table `conversations` */

DROP TABLE IF EXISTS `conversations`;

CREATE TABLE `conversations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `last_message` varchar(500) DEFAULT NULL,
  `last_updated` datetime(6) NOT NULL,
  `user1_id` bigint NOT NULL,
  `user2_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK1wksqcxengyd9lt6yi3ul0elp` (`user1_id`,`user2_id`),
  KEY `FKe7w0k1xem21pp85wxh5moodnk` (`user2_id`),
  CONSTRAINT `FK8wv0rmd8jb3cqcbyng15ubrmk` FOREIGN KEY (`user1_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKe7w0k1xem21pp85wxh5moodnk` FOREIGN KEY (`user2_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `conversations` */

/*Table structure for table `educations` */

DROP TABLE IF EXISTS `educations`;

CREATE TABLE `educations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `degree` varchar(255) NOT NULL,
  `end_date` date DEFAULT NULL,
  `grade` varchar(255) DEFAULT NULL,
  `institution` varchar(255) NOT NULL,
  `start_date` date NOT NULL,
  `profile_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK5b0jy9dhp16bhs9l4hassq9sh` (`profile_id`),
  CONSTRAINT `FK5b0jy9dhp16bhs9l4hassq9sh` FOREIGN KEY (`profile_id`) REFERENCES `job_seeker_profiles` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `educations` */

insert  into `educations`(`id`,`degree`,`end_date`,`grade`,`institution`,`start_date`,`profile_id`) values 
(3,'dsaaaa','2025-12-15','3.8/4','dsaaaaaaaaaaaaaa','2025-12-22',1),
(4,'bba',NULL,'3.56','jfjfffgh','2023-02-01',3);

/*Table structure for table `experiences` */

DROP TABLE IF EXISTS `experiences`;

CREATE TABLE `experiences` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `company_name` varchar(255) NOT NULL,
  `end_date` date DEFAULT NULL,
  `job_title` varchar(255) NOT NULL,
  `responsibilities` varchar(2000) DEFAULT NULL,
  `start_date` date NOT NULL,
  `profile_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK84xv2ua7llvrayqqm7thutv2k` (`profile_id`),
  CONSTRAINT `FK84xv2ua7llvrayqqm7thutv2k` FOREIGN KEY (`profile_id`) REFERENCES `job_seeker_profiles` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `experiences` */

insert  into `experiences`(`id`,`company_name`,`end_date`,`job_title`,`responsibilities`,`start_date`,`profile_id`) values 
(3,'dsfadssssssss','2025-12-17','dsaff','sdaaaaaaaaaaaaaaaaaaaaa','2025-12-16',1),
(4,'ddddddddbbbgjf','2026-01-23','fdssss','dddddd','2026-01-14',3),
(5,'cnfnf',NULL,'dhdhd','nfnfnfnfjfjfgh','2024-02-07',3);

/*Table structure for table `job_applications` */

DROP TABLE IF EXISTS `job_applications`;

CREATE TABLE `job_applications` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `applied_at` datetime(6) NOT NULL,
  `cover_letter` varchar(2000) DEFAULT NULL,
  `status` enum('APPLIED','CANCELLED','INTERVIEW','OFFERED','REJECTED','SHORTLISTED','UNDER_REVIEW') NOT NULL,
  `job_id` bigint NOT NULL,
  `job_seeker_id` bigint NOT NULL,
  `resume_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK2b7k4w1scxdgtg1j0pr9afa9b` (`job_id`,`job_seeker_id`),
  KEY `FKs5nv7tju4qt4vqnx4gkacae9j` (`job_seeker_id`),
  KEY `FKk4viovdwx74ekora09ddcu3h2` (`resume_id`),
  CONSTRAINT `FKk4viovdwx74ekora09ddcu3h2` FOREIGN KEY (`resume_id`) REFERENCES `resumes` (`id`),
  CONSTRAINT `FKqt4m3c9yiioi16kwsyjrl0cpl` FOREIGN KEY (`job_id`) REFERENCES `jobs` (`id`),
  CONSTRAINT `FKs5nv7tju4qt4vqnx4gkacae9j` FOREIGN KEY (`job_seeker_id`) REFERENCES `job_seeker_profiles` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `job_applications` */

insert  into `job_applications`(`id`,`applied_at`,`cover_letter`,`status`,`job_id`,`job_seeker_id`,`resume_id`) values 
(5,'2025-12-31 19:05:32.126215','uioioioioioioioioioioioioioioioioioioio','OFFERED',3,1,2),
(6,'2026-01-01 02:06:30.570374','hjjjjjjjjjjjjjjk','APPLIED',1,1,2),
(7,'2026-01-02 16:43:40.071835','sdddddddddddd','APPLIED',2,1,3),
(8,'2026-01-02 20:14:36.484222','dsaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','OFFERED',3,3,4),
(9,'2026-01-04 00:56:19.837167','rfffffffff','APPLIED',4,3,4),
(10,'2026-02-24 01:21:05.348016',NULL,'APPLIED',5,3,7);

/*Table structure for table `job_categories` */

DROP TABLE IF EXISTS `job_categories`;

CREATE TABLE `job_categories` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `description` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `icon` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKqyol2j6hcspl3raexk33q8067` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `job_categories` */

insert  into `job_categories`(`id`,`description`,`name`,`icon`) values 
(1,'Financial management, accounting, auditing, and related financial services','Accounting/Finance',NULL),
(2,'Banking services, financial institutions, credit facilities, and monetary services','Bank/Non-Bank Fin. Institution',NULL),
(3,'Logistics, procurement, inventory management, and supply chain operations','Supply Chain/Procurement',NULL),
(4,'Teaching, training, educational services, and skill development programs','Education/Training',NULL),
(5,'Engineering disciplines, architectural design, construction planning, and technical development','Engineer/Architects',NULL),
(6,'Apparel manufacturing, textile production, fashion design, and clothing industry','Garments/Textile',NULL),
(7,'Human resources management, organizational development, talent acquisition, and employee relations','HR/Org. Development',NULL),
(8,'General management, administration, office operations, and executive leadership','Gen Mgt/Admin',NULL),
(9,'Medical services, healthcare provision, patient care, and medical treatment','Healthcare/Medical',NULL),
(10,'Data processing, computer operations, information management, and clerical computing tasks','Data Entry/Computer Operator',NULL),
(11,'Mechanical repairs, technical maintenance, equipment servicing, and mechanical operations','Mechanic/Technician',NULL),
(12,'Nursing care, patient assistance, medical support, and healthcare services','Nurse',NULL),
(13,'Delivery services, courier operations, package distribution, and logistics delivery','Delivery Man',NULL),
(14,'Visual design, creative graphics, digital artwork, and design solutions','Graphic Designer',NULL),
(15,'Computer-aided design, technical drafting, engineering drawings, and CAD software operation','CAD Operator',NULL),
(16,'Plumbing services, pipe installation, water systems, and sanitary fittings','Plumber/Pipe fitting',NULL),
(17,'Construction work, masonry, building construction, and structural work','Mason/Construction worker',NULL),
(18,'Gardening services, landscaping, plant care, and horticultural maintenance','Gardener',NULL);

/*Table structure for table `job_seeker_portfolio_links` */

DROP TABLE IF EXISTS `job_seeker_portfolio_links`;

CREATE TABLE `job_seeker_portfolio_links` (
  `profile_id` bigint NOT NULL,
  `portfolio_link` varchar(255) DEFAULT NULL,
  KEY `FKbwee1d9a3u4uj8buisp0r0sfe` (`profile_id`),
  CONSTRAINT `FKbwee1d9a3u4uj8buisp0r0sfe` FOREIGN KEY (`profile_id`) REFERENCES `job_seeker_profiles` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `job_seeker_portfolio_links` */

insert  into `job_seeker_portfolio_links`(`profile_id`,`portfolio_link`) values 
(3,'https://www.prothomalo.com/sports/football/0i22xtt1mc');

/*Table structure for table `job_seeker_preferred_job_types` */

DROP TABLE IF EXISTS `job_seeker_preferred_job_types`;

CREATE TABLE `job_seeker_preferred_job_types` (
  `profile_id` bigint NOT NULL,
  `preferred_job_type` varchar(255) DEFAULT NULL,
  KEY `FK1la3d5yqunjk6eu6e79aoer6` (`profile_id`),
  CONSTRAINT `FK1la3d5yqunjk6eu6e79aoer6` FOREIGN KEY (`profile_id`) REFERENCES `job_seeker_profiles` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `job_seeker_preferred_job_types` */

insert  into `job_seeker_preferred_job_types`(`profile_id`,`preferred_job_type`) values 
(1,'FULL_TIME'),
(1,'CONTRACT'),
(1,'REMOTE'),
(3,'FULL_TIME'),
(3,'CONTRACT');

/*Table structure for table `job_seeker_preferred_locations` */

DROP TABLE IF EXISTS `job_seeker_preferred_locations`;

CREATE TABLE `job_seeker_preferred_locations` (
  `profile_id` bigint NOT NULL,
  `preferred_location` varchar(255) DEFAULT NULL,
  KEY `FK68sokl0f7iph5v8grob95swsw` (`profile_id`),
  CONSTRAINT `FK68sokl0f7iph5v8grob95swsw` FOREIGN KEY (`profile_id`) REFERENCES `job_seeker_profiles` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `job_seeker_preferred_locations` */

insert  into `job_seeker_preferred_locations`(`profile_id`,`preferred_location`) values 
(1,'dhaka'),
(3,'Dhaka');

/*Table structure for table `job_seeker_profiles` */

DROP TABLE IF EXISTS `job_seeker_profiles`;

CREATE TABLE `job_seeker_profiles` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `headline` varchar(255) DEFAULT NULL,
  `resume_url` varchar(255) DEFAULT NULL,
  `summary` varchar(2000) DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKjw8b2y7239cl4iyvsuxyaif2t` (`user_id`),
  CONSTRAINT `FKgd0gt3phhf6ecpqbaw4vlstey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `job_seeker_profiles` */

insert  into `job_seeker_profiles`(`id`,`headline`,`resume_url`,`summary`,`user_id`) values 
(1,'web developer',NULL,'adsggggggggggggggggggggggggggggggggggg',3),
(2,'',NULL,'',2),
(3,'web developer',NULL,'sdddddddddddddddddddddddddddbbbvccjgcncc',7);

/*Table structure for table `job_seeker_skills` */

DROP TABLE IF EXISTS `job_seeker_skills`;

CREATE TABLE `job_seeker_skills` (
  `profile_id` bigint NOT NULL,
  `skill` varchar(255) DEFAULT NULL,
  KEY `FKgkvklxijrs2g2qy6hxwq4d7u6` (`profile_id`),
  CONSTRAINT `FKgkvklxijrs2g2qy6hxwq4d7u6` FOREIGN KEY (`profile_id`) REFERENCES `job_seeker_profiles` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `job_seeker_skills` */

insert  into `job_seeker_skills`(`profile_id`,`skill`) values 
(1,'java'),
(3,'Flutter'),
(3,'JavaScript'),
(3,'Node.js');

/*Table structure for table `job_skills` */

DROP TABLE IF EXISTS `job_skills`;

CREATE TABLE `job_skills` (
  `job_id` bigint NOT NULL,
  `skill` varchar(255) DEFAULT NULL,
  KEY `FK1gb74tysr9vkypwivvvovxq1f` (`job_id`),
  CONSTRAINT `FK1gb74tysr9vkypwivvvovxq1f` FOREIGN KEY (`job_id`) REFERENCES `jobs` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `job_skills` */

insert  into `job_skills`(`job_id`,`skill`) values 
(1,'Angular'),
(1,'JavaScript'),
(2,'Communication'),
(2,'Problem Solving'),
(2,'Angular'),
(2,'Java'),
(3,'Communication'),
(3,'Problem Solving'),
(4,'Communication'),
(4,'Problem Solving'),
(4,'Scrum'),
(5,'Flutter'),
(5,'Dart');

/*Table structure for table `job_views` */

DROP TABLE IF EXISTS `job_views`;

CREATE TABLE `job_views` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(255) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `view_date` datetime(6) NOT NULL,
  `job_id` bigint NOT NULL,
  `viewer_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKl3gf7rso4wdfo6idwx7o6d2qd` (`job_id`,`viewer_id`,`view_date`),
  KEY `FKkv78mcp04ypp8wju9xk3c6mly` (`viewer_id`),
  CONSTRAINT `FKkqwc7e9tqsvrri4n1cy4oq3ov` FOREIGN KEY (`job_id`) REFERENCES `jobs` (`id`),
  CONSTRAINT `FKkv78mcp04ypp8wju9xk3c6mly` FOREIGN KEY (`viewer_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `job_views` */

insert  into `job_views`(`id`,`ip_address`,`user_agent`,`view_date`,`job_id`,`viewer_id`) values 
(1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-21 21:27:45.050132',2,NULL),
(2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-21 23:59:44.518460',1,NULL),
(3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-22 00:00:52.151408',2,NULL),
(4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-22 00:25:50.599850',1,NULL),
(5,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-24 12:31:17.046015',2,NULL),
(6,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-25 21:37:30.180725',3,NULL),
(7,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-26 23:31:00.852786',3,NULL),
(8,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-27 00:12:11.437370',3,NULL),
(9,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-27 23:03:45.380831',1,NULL),
(10,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-27 23:04:13.394139',2,NULL),
(11,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-28 00:53:09.728222',1,NULL),
(12,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-28 01:24:31.468566',3,NULL),
(13,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-28 12:52:22.242444',2,NULL),
(14,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-29 00:35:06.800802',3,NULL),
(15,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-29 00:35:29.239359',1,NULL),
(16,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-30 21:59:58.920632',3,NULL),
(17,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-31 00:45:28.698388',3,NULL),
(18,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-31 16:48:18.063594',1,NULL),
(19,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2025-12-31 19:06:21.173702',2,NULL),
(20,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2026-01-01 02:06:21.162283',1,NULL),
(21,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2026-01-01 22:43:55.150873',3,NULL),
(22,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2026-01-02 00:26:14.546985',3,NULL),
(23,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2026-01-02 16:43:04.711664',2,NULL),
(24,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2026-01-02 22:46:07.568005',4,NULL),
(25,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2026-01-03 21:42:14.905456',4,NULL),
(26,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2026-01-04 00:53:47.792907',4,NULL),
(27,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2026-01-04 02:22:51.872294',3,NULL),
(28,NULL,'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0','2026-01-05 00:02:36.319519',4,NULL),
(29,NULL,'flutter','2026-02-11 21:55:36.806700',4,8),
(30,NULL,'flutter','2026-02-11 21:56:28.508028',1,8),
(31,NULL,'flutter','2026-02-11 21:56:49.723153',2,8),
(32,NULL,'flutter','2026-02-11 22:49:27.061549',3,8),
(33,NULL,'flutter','2026-02-12 01:31:25.266110',5,8),
(34,NULL,'flutter','2026-02-12 01:31:34.125041',4,8),
(35,NULL,'flutter','2026-02-12 01:31:37.459489',2,8),
(36,NULL,'flutter','2026-02-12 01:36:17.378835',1,8),
(37,NULL,'Flutter App','2026-02-13 16:00:45.179186',5,NULL),
(38,NULL,'Flutter App','2026-02-13 16:17:16.569118',4,NULL),
(39,NULL,'Flutter App','2026-02-15 00:30:51.993364',4,NULL),
(40,NULL,'Flutter App','2026-02-15 00:31:11.578514',5,NULL),
(41,NULL,'Flutter App','2026-02-17 00:20:34.200055',5,NULL),
(42,NULL,'Flutter App','2026-02-17 02:29:23.151299',3,NULL),
(43,NULL,'Flutter App','2026-02-17 02:30:56.477210',1,NULL),
(44,NULL,'Flutter App','2026-02-18 03:30:28.798226',5,NULL),
(45,NULL,'Flutter App','2026-02-21 23:46:12.723481',5,NULL),
(46,NULL,'Flutter App','2026-02-22 01:59:37.638976',5,NULL),
(47,NULL,'Flutter App','2026-02-22 02:01:17.812526',3,NULL),
(48,NULL,'Flutter App','2026-02-22 02:20:55.389318',4,NULL),
(49,NULL,'Flutter App','2026-02-22 02:22:57.687587',2,NULL),
(50,NULL,'Flutter App','2026-02-23 17:28:29.460384',4,NULL),
(51,NULL,'Flutter App','2026-02-24 00:47:34.498274',4,NULL),
(52,NULL,'Flutter App','2026-02-24 00:47:47.620250',2,NULL),
(53,NULL,'Flutter App','2026-02-24 00:47:52.341019',5,NULL),
(54,NULL,'Flutter App','2026-02-24 01:58:46.546209',1,NULL);

/*Table structure for table `jobs` */

DROP TABLE IF EXISTS `jobs`;

CREATE TABLE `jobs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `deadline` date NOT NULL,
  `description` varchar(4000) NOT NULL,
  `experience_level` enum('DIRECTOR','ENTRY','EXECUTIVE','MID','SENIOR') NOT NULL,
  `job_type` enum('CONTRACT','FREELANCE','FULL_TIME','INTERNSHIP','PART_TIME','REMOTE') NOT NULL,
  `location` varchar(255) NOT NULL,
  `max_salary` double DEFAULT NULL,
  `min_salary` double DEFAULT NULL,
  `posted_at` datetime(6) NOT NULL,
  `remote_allowed` bit(1) NOT NULL,
  `salary_type` enum('HOURLY','WEEKLY','MONTHLY','YEARLY') DEFAULT NULL,
  `status` enum('ACTIVE','CLOSED','DRAFT') NOT NULL,
  `title` varchar(255) NOT NULL,
  `views_count` int NOT NULL,
  `category_id` bigint NOT NULL,
  `company_id` bigint NOT NULL,
  `employer_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK6ix1ytp71kdj9g3l6guhqk54d` (`category_id`),
  KEY `FKrtmqcrktb6s7xq8djbs2a2war` (`company_id`),
  KEY `FKl3otvetpyn3n8b83eqtrp5l7i` (`employer_id`),
  CONSTRAINT `FK6ix1ytp71kdj9g3l6guhqk54d` FOREIGN KEY (`category_id`) REFERENCES `job_categories` (`id`),
  CONSTRAINT `FKl3otvetpyn3n8b83eqtrp5l7i` FOREIGN KEY (`employer_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKrtmqcrktb6s7xq8djbs2a2war` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `jobs` */

insert  into `jobs`(`id`,`deadline`,`description`,`experience_level`,`job_type`,`location`,`max_salary`,`min_salary`,`posted_at`,`remote_allowed`,`salary_type`,`status`,`title`,`views_count`,`category_id`,`company_id`,`employer_id`) values 
(1,'2026-01-19','dfaaaaaaaaaaaaaaadfddddddddddddddddddddddddddsdddddddddddddddd','MID','FULL_TIME','Bangladesh',30000,2000,'2025-12-21 03:02:37.819503','\0','YEARLY','ACTIVE','new job',11,3,1,2),
(2,'2026-01-20','sddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd','MID','FULL_TIME','dhaka',50000,5000,'2025-12-21 21:27:19.103594','','MONTHLY','ACTIVE','web job',11,7,1,2),
(3,'2026-01-23','dsafffffffffffffffffffffffffffffffffffffffffgggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg','MID','FULL_TIME','dhaka',6000,5000,'2025-12-24 12:51:07.112858','','YEARLY','ACTIVE','test job',13,1,1,2),
(4,'2026-03-18','dasfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff','MID','FULL_TIME','Dhaka',5000,2000,'2026-01-02 22:06:35.523403','','MONTHLY','ACTIVE','employer job',11,17,3,8),
(5,'2026-03-14','jdjd&fgg!&dfgggggggg-gjdjdjddjdjdjdjdjdjdjdjdjdjdjdjdjddhdhdhdhdhdhdhdhdhdhdhdhdjdjdhdjdhdhdjdjdududududududududu','MID','FULL_TIME','dhaka',6000,5000,'2026-02-12 01:20:57.549891','','YEARLY','ACTIVE','testapp job',8,2,3,8);

/*Table structure for table `messages` */

DROP TABLE IF EXISTS `messages`;

CREATE TABLE `messages` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `content` varchar(2000) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `is_read` bit(1) NOT NULL,
  `conversation_id` bigint NOT NULL,
  `receiver_id` bigint NOT NULL,
  `sender_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKt492th6wsovh1nush5yl5jj8e` (`conversation_id`),
  KEY `FKt05r0b6n0iis8u7dfna4xdh73` (`receiver_id`),
  KEY `FK4ui4nnwntodh6wjvck53dbk9m` (`sender_id`),
  CONSTRAINT `FK4ui4nnwntodh6wjvck53dbk9m` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKt05r0b6n0iis8u7dfna4xdh73` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKt492th6wsovh1nush5yl5jj8e` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `messages` */

/*Table structure for table `notifications` */

DROP TABLE IF EXISTS `notifications`;

CREATE TABLE `notifications` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `action_url` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `is_read` bit(1) NOT NULL,
  `message` varchar(2000) NOT NULL,
  `title` varchar(255) NOT NULL,
  `type` enum('APPLICATION_UPDATE','NEW_JOB_POST','PROFILE_VIEWED','SYSTEM_ALERT') NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK9y21adhxn0ayjhfocscqox7bh` (`user_id`),
  CONSTRAINT `FK9y21adhxn0ayjhfocscqox7bh` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `notifications` */

insert  into `notifications`(`id`,`action_url`,`created_at`,`is_read`,`message`,`title`,`type`,`user_id`) values 
(1,'/employer/applications/6','2026-01-01 02:06:30.570374','','New application received for: new job','New Job Application','APPLICATION_UPDATE',2),
(2,'/job-seeker/saved-jobs','2026-01-01 23:10:34.616778','','You saved the job: test job','Job saved','SYSTEM_ALERT',3),
(3,'/job-seeker/saved-jobs','2026-01-01 23:10:39.138910','','You saved the job: test job','Job saved','SYSTEM_ALERT',3),
(4,'/job-seeker/saved-jobs','2026-01-01 23:49:32.936325','','You saved the job: test job','Job saved','SYSTEM_ALERT',3),
(5,'/job-seeker/saved-jobs','2026-01-01 23:49:53.731335','','You saved the job: test job','Job saved','SYSTEM_ALERT',3),
(6,'/job-seeker/saved-jobs','2026-01-01 23:50:15.782252','','You saved the job: test job','Job saved','SYSTEM_ALERT',3),
(7,'/job-seeker/saved-jobs','2026-01-02 00:26:25.112038','','You saved the job: test job','Job saved','SYSTEM_ALERT',3),
(8,'/job-seeker/saved-jobs','2026-01-02 00:27:21.138354','','You saved the job: test job','Job saved','SYSTEM_ALERT',3),
(9,'/job-seeker/saved-jobs','2026-01-02 00:45:34.500300','\0','You saved the job: test job','Job saved','SYSTEM_ALERT',3),
(10,'/job-seeker/saved-jobs','2026-01-02 00:45:38.259665','\0','You saved the job: test job','Job saved','SYSTEM_ALERT',3),
(11,'/job-seeker/saved-jobs','2026-01-02 00:45:39.546654','','You saved the job: test job','Job saved','SYSTEM_ALERT',3),
(12,'/job-seeker/saved-jobs','2026-01-02 00:45:40.624736','\0','You saved the job: test job','Job saved','SYSTEM_ALERT',3),
(13,'/job-seeker/saved-jobs','2026-01-02 00:45:41.583383','\0','You saved the job: test job','Job saved','SYSTEM_ALERT',3),
(14,'/job-seeker/saved-jobs','2026-01-02 01:09:45.845021','\0','You saved the job: test job','Job saved','SYSTEM_ALERT',3),
(15,'/job-seeker/saved-jobs','2026-01-02 01:21:39.265690','\0','You saved the job: test job','Job saved','SYSTEM_ALERT',3),
(16,'/job-seeker/saved-jobs','2026-01-02 02:07:11.016585','\0','You saved the job: test job','Job saved','SYSTEM_ALERT',3),
(17,'/employer/applications/7','2026-01-02 16:43:40.087459','','New application received for: web job','New Job Application','APPLICATION_UPDATE',2),
(18,'/employer/applications/8','2026-01-02 20:14:36.489379','','New application received for: test job','New Job Application','APPLICATION_UPDATE',2),
(19,'/job-seeker/applications/5','2026-01-02 21:38:19.570168','\0','Application status updated to OFFERED','Application Status Update','APPLICATION_UPDATE',3),
(20,'/job-seeker/applications/8','2026-01-02 21:38:31.019359','','Application status updated to OFFERED','Application Status Update','APPLICATION_UPDATE',7),
(21,'/jobs/4','2026-01-02 22:06:35.567180','\0','New job posted: employer job','New Job Posted','SYSTEM_ALERT',1),
(22,'/jobs/4','2026-01-02 22:06:35.567180','\0','New job posted: employer job','New Job Posted','SYSTEM_ALERT',3),
(23,'/jobs/4','2026-01-02 22:06:35.584348','\0','New job posted: employer job','New Job Posted','SYSTEM_ALERT',5),
(24,'/jobs/4','2026-01-02 22:06:35.584348','','New job posted: employer job','New Job Posted','SYSTEM_ALERT',7),
(25,'/employer/applications/9','2026-01-04 00:56:19.850372','','New application received for: employer job','New Job Application','APPLICATION_UPDATE',8),
(26,'/jobs/5','2026-02-12 01:20:57.859246','\0','New job posted: testapp job','New Job Posted','SYSTEM_ALERT',1),
(27,'/jobs/5','2026-02-12 01:20:57.962717','\0','New job posted: testapp job','New Job Posted','SYSTEM_ALERT',3),
(28,'/jobs/5','2026-02-12 01:20:57.962717','\0','New job posted: testapp job','New Job Posted','SYSTEM_ALERT',5),
(29,'/jobs/5','2026-02-12 01:20:57.962717','\0','New job posted: testapp job','New Job Posted','SYSTEM_ALERT',7),
(30,'/employer/applications/10','2026-02-24 01:21:05.439422','\0','New application received for: testapp job','New Job Application','APPLICATION_UPDATE',8);

/*Table structure for table `payments` */

DROP TABLE IF EXISTS `payments`;

CREATE TABLE `payments` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `amount` decimal(38,2) NOT NULL,
  `currency` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `payment_date` datetime(6) NOT NULL,
  `status` varchar(255) NOT NULL,
  `stripe_invoice_id` varchar(255) NOT NULL,
  `stripe_payment_id` varchar(255) NOT NULL,
  `subscription_id` bigint DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKa3xnf2o6mt8cqbewvq2ouq3rq` (`subscription_id`),
  KEY `FKj94hgy9v5fw1munb90tar2eje` (`user_id`),
  CONSTRAINT `FKa3xnf2o6mt8cqbewvq2ouq3rq` FOREIGN KEY (`subscription_id`) REFERENCES `subscriptions` (`id`),
  CONSTRAINT `FKj94hgy9v5fw1munb90tar2eje` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `payments` */

/*Table structure for table `refresh_tokens` */

DROP TABLE IF EXISTS `refresh_tokens`;

CREATE TABLE `refresh_tokens` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `expiry_date` datetime(6) NOT NULL,
  `revoked` bit(1) NOT NULL,
  `token` varchar(255) NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKghpmfn23vmxfu3spu3lfg4r2d` (`token`),
  KEY `FK1lih5y2npsf8u5o3vhdb9y0os` (`user_id`),
  CONSTRAINT `FK1lih5y2npsf8u5o3vhdb9y0os` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=80 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `refresh_tokens` */

insert  into `refresh_tokens`(`id`,`expiry_date`,`revoked`,`token`,`user_id`) values 
(1,'2025-12-23 21:50:48.774665','','c423e879-b549-4e0b-ad9c-825994f6b201',1),
(2,'2025-12-23 21:51:11.865983','','0b6e5992-b29b-4390-aff9-1732a3f1b519',1),
(3,'2025-12-23 23:03:47.942457','\0','e84173db-c556-4401-a471-45c37b3b13f0',1),
(4,'2025-12-27 20:52:22.981654','','9f409942-0449-4a9a-94a0-8ae1bb0cf79a',2),
(5,'2025-12-27 20:52:47.349965','','eff24721-6200-450f-a047-1b9628469559',2),
(6,'2025-12-28 23:57:24.465962','','089bde26-bb7a-4b00-bf36-d84cf82cfbfe',2),
(7,'2025-12-28 23:59:00.015958','','e979fdab-b7cf-4734-91a7-7504ada7f57f',3),
(8,'2025-12-28 23:59:21.155021','','08d3bebe-bc9a-422d-b53d-834baaf6195b',3),
(9,'2025-12-29 00:24:07.711381','','469e3c37-f1d6-4f07-9c20-3b7ebd3353dd',3),
(10,'2025-12-29 00:24:15.536983','','cfd3b262-433c-4173-ad32-33d79ff3b9c8',2),
(11,'2025-12-29 00:24:25.800476','','5751fb87-17b0-4cf9-a75d-3a2c262d3448',3),
(12,'2025-12-29 02:14:49.495601','','45cba253-8eeb-48e4-bf25-df5be08d44c4',3),
(13,'2025-12-31 02:02:31.752216','','9e14d994-df1f-4837-ba9b-24a23d104cca',3),
(14,'2025-12-31 02:03:32.297960','','7ff41aaf-c21c-4bbe-bccd-7e31a42f16c1',2),
(15,'2025-12-31 02:07:02.825714','','5a5b82a0-71b0-42d1-90c2-cd425b37a1d2',2),
(16,'2025-12-31 02:15:56.718746','','fcd0b338-86e7-478c-b99c-080a835d9dd9',2),
(17,'2025-12-31 02:25:20.844612','','c9c5562a-050a-453a-8157-60e25cf67b90',4),
(18,'2025-12-31 02:25:34.940450','','460b6d4b-7ac3-4159-8883-b964c3275e5f',4),
(19,'2025-12-31 02:31:01.811923','','df8e1cf9-de24-44c5-9670-c3c6d5612982',4),
(20,'2025-12-31 03:02:36.061251','','7771dc50-addc-49ee-94a6-a2c9f1dc2d96',4),
(21,'2025-12-31 03:05:20.166195','','8ffdda03-4c4a-4152-8c55-c174bb6fcd73',4),
(22,'2025-12-31 11:44:45.300920','\0','d7bb2d0a-62a9-4634-98b1-87490d6e3ab4',4),
(23,'2025-12-31 12:02:31.716561','','d2c70b67-73df-45f9-80c6-29a119864898',3),
(24,'2025-12-31 12:03:47.992765','','5d518e40-6575-44ad-905f-1ab950dfde47',2),
(25,'2025-12-31 23:04:21.023882','','596adb11-449e-43b2-bd98-616e5c9ff3fb',3),
(26,'2026-01-01 16:55:15.470741','','287eba42-4321-4b65-a1e5-a6deee19392f',2),
(27,'2026-01-01 20:16:47.059912','','300516e7-3c36-46da-a1a2-89016f057d11',3),
(28,'2026-01-01 21:43:49.116296','','728e84f1-c33c-4fb7-8679-eade18013f2c',3),
(29,'2026-01-03 00:11:28.777521','','31d4d882-f733-4247-ab74-2125fddd3627',3),
(30,'2026-01-04 00:23:21.510197','','9b993237-792d-43da-87ee-053020056d0d',3),
(31,'2026-01-05 23:00:51.622545','','86ee09f6-5073-4160-9977-895c9dde9201',2),
(32,'2026-01-07 14:20:10.688885','','ec13d970-d7c6-4f56-94d8-0989bc842335',2),
(33,'2026-01-07 18:57:36.609024','','d4d5e68f-e713-4178-a66b-5ed07af683cf',3),
(34,'2026-01-07 20:38:29.312585','\0','0c2e91e3-a19c-4aa4-893e-e0352bd235b0',5),
(35,'2026-01-08 00:10:55.683450','','3538117e-b350-493f-b578-80a3d296c8c3',2),
(36,'2026-01-08 00:11:20.971863','','ebae66dd-884b-4999-a7d3-d2b55fd7a23d',3),
(37,'2026-01-08 02:07:58.392430','','fe910914-37ea-4bdd-8db2-0a4de59394e2',2),
(38,'2026-01-08 23:10:21.041971','','cbc7603d-5dac-4ebc-92b4-a3ff0f360a58',3),
(39,'2026-01-09 16:14:04.179597','','d547a348-ff29-4951-8d6b-54afa91ff1ad',2),
(40,'2026-01-09 16:22:47.186664','','eb173b49-7419-4a6b-b0b2-e14560bad0ee',3),
(41,'2026-01-09 16:44:26.828947','','80c4a716-d5ac-478a-ac16-3295f259bacc',2),
(44,'2026-01-09 20:13:51.032389','','d1ad07c7-7f37-4227-837c-65b81afd69f5',7),
(45,'2026-01-09 20:14:06.287317','','32efbd4d-4764-46e4-bb80-689388ba2f7f',7),
(46,'2026-01-09 20:15:39.508755','\0','4061aa83-1ebb-4700-8ce2-63a6088463f9',2),
(47,'2026-01-09 21:41:29.758461','\0','20a7cd86-561a-496d-9b3f-b3303cced1f8',3),
(48,'2026-01-09 21:48:34.269251','','5fd42c9b-02c4-4d37-a8d0-e6247d28386f',8),
(49,'2026-01-09 21:48:38.917008','','cc8a8f4d-e34f-4b95-8e8e-db5328568b1d',8),
(50,'2026-01-09 22:46:00.238004','','f908d03e-7539-4257-a0a1-bd20c62f6007',7),
(51,'2026-01-10 00:50:49.482246','','7f1d8243-6c1e-43af-bce3-d6de684dcb44',9),
(52,'2026-01-11 00:53:32.204516','','2656320e-76f2-436c-81cd-c592902c6562',7),
(53,'2026-01-11 00:54:47.829046','','ffedd281-88b6-4154-b0ce-8fb67ba0acb2',8),
(54,'2026-01-11 00:56:06.954911','','cb2a8217-1fdc-47f8-937a-f3f95e3da686',7),
(55,'2026-01-11 00:56:28.174852','','63d50d03-d50d-431a-a50e-be6e2c47de22',8),
(56,'2026-01-11 00:57:20.205354','','cfad42af-a5ae-4ab8-8080-0f7cff52a550',7),
(57,'2026-01-11 02:22:45.997383','','fa6963f7-b6ed-49f2-92a1-91792372ea00',7),
(58,'2026-01-11 02:49:52.534339','','626fea3a-c6d6-4047-82da-69df9db97244',8),
(59,'2026-01-11 11:45:41.757377','','61ba0d7e-24f9-4548-889f-148e5e7918fa',9),
(60,'2026-01-11 12:26:52.246456','','82818442-44dd-4dd4-868c-84c393d94d20',8),
(61,'2026-01-11 23:41:27.774496','','096448b9-82ec-4124-9b1e-18ac2474fb27',7),
(62,'2026-01-11 23:51:36.488856','','ddb01194-6cc2-44eb-8cc1-74e54815a1cc',8),
(63,'2026-01-12 00:48:51.288962','','89fcd30a-82f2-4732-bd63-37e745cbed36',7),
(64,'2026-02-16 23:51:30.042887','','6d428cce-2afe-4030-801a-f217ce4bffe0',9),
(65,'2026-02-18 03:01:46.704316','','b54619b1-6cd9-4567-9946-4149b8077622',7),
(66,'2026-02-18 03:03:09.124049','','bb5fca67-3bfc-4cb4-a6a7-b5b0925478de',8),
(67,'2026-02-18 19:04:58.265357','','4a533beb-3c18-499f-89b5-b6d43ceda94b',8),
(68,'2026-02-24 02:28:16.402181','','23bfeaa0-184e-42fb-9ffc-f85cf6427f9c',7),
(69,'2026-03-02 16:19:42.662348','','fc35c7b9-1b10-4b29-ac77-1c8f3daaccde',9),
(70,'2026-03-02 16:26:42.877981','','391214e6-2a24-49d4-8185-38ef96ddb3c6',7),
(71,'2026-03-02 16:39:05.908839','','defdc553-b59b-4d13-b187-80124f38e99b',7),
(72,'2026-03-02 16:40:05.303162','','5909d2e3-4e76-4ee0-818e-c471434c6d43',7),
(73,'2026-03-02 23:07:54.311703','','3f5ac20b-5ea5-40a3-bbfe-3ae32efa2218',9),
(74,'2026-03-03 00:11:12.499565','','1a0de793-8ee6-4f2c-b7f4-864f9e8b7c31',7),
(75,'2026-03-03 00:16:24.592936','\0','b69c5717-27e3-4d40-a7a8-bf6bbd0dd845',8),
(76,'2026-03-03 00:47:05.482696','','25b0f87d-b3ab-410f-afec-098a0fa8f551',7),
(77,'2026-03-03 02:40:49.105320','','e36b4bbd-56a5-4cb7-8e6e-25d9e9ba4302',9),
(78,'2026-03-03 04:13:40.824596','\0','57a0b7b6-6340-4a67-a494-710d5080b791',7),
(79,'2026-03-03 22:32:53.100684','\0','d7021740-f691-4808-9bfb-cc607e04ea79',9);

/*Table structure for table `resumes` */

DROP TABLE IF EXISTS `resumes`;

CREATE TABLE `resumes` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `file_url` varchar(255) NOT NULL,
  `original_file_name` varchar(255) DEFAULT NULL,
  `primary_resume` bit(1) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `uploaded_at` datetime(6) DEFAULT NULL,
  `job_seeker_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKgtxa6qc2359q3gw5yhywgpgq` (`job_seeker_id`),
  CONSTRAINT `FKgtxa6qc2359q3gw5yhywgpgq` FOREIGN KEY (`job_seeker_id`) REFERENCES `job_seeker_profiles` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `resumes` */

insert  into `resumes`(`id`,`file_url`,`original_file_name`,`primary_resume`,`title`,`uploaded_at`,`job_seeker_id`) values 
(2,'resumes/65bf3e66-e525-46bf-af9a-09dd614fa104.pdf','Digital Service Marketplace Platform.pdf','','Digital Service Marketplace Platform.pdf','2025-12-26 20:30:08.057673',1),
(3,'resumes/7ed7271e-5973-4767-88b1-66b6585e01d5.pdf','Digital Service Marketplace Platform.pdf','\0','new','2026-01-02 16:43:39.986480',1),
(4,'resumes/a5a0fdad-51b7-4a8d-9f50-f8768de7ffd2.pdf','Digital Service Marketplace Platform.pdf','\0','Digital Service Marketplace Platform.pdf','2026-01-02 20:14:36.394560',3),
(6,'resumes/07ed23f2-e90c-4803-b14d-1924e49f3f18.pdf','CV of Shakil Hossain Shovon (1290613).pdf','\0','CV of Shakil Hossain Shovon (1290613).pdf','2026-02-21 23:47:08.557567',3),
(7,'resumes/21cbef0f-9cdc-4382-b759-f7bd2da21884.pdf','CV of Shakil Hossain Shovon (1290613).pdf','','CV of Shakil Hossain Shovon (1290613).pdf','2026-02-21 23:48:29.280242',3);

/*Table structure for table `saved_companies` */

DROP TABLE IF EXISTS `saved_companies`;

CREATE TABLE `saved_companies` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `saved_at` datetime(6) NOT NULL,
  `company_id` bigint NOT NULL,
  `job_seeker_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKq3e6vfouclpmwaylnlkamx52p` (`company_id`,`job_seeker_id`),
  KEY `FKevg0j78vlv24u92wqqh1cnmcf` (`job_seeker_id`),
  CONSTRAINT `FKevg0j78vlv24u92wqqh1cnmcf` FOREIGN KEY (`job_seeker_id`) REFERENCES `job_seeker_profiles` (`id`),
  CONSTRAINT `FKlu8wdkmg7jadluedcap30qwl3` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `saved_companies` */

/*Table structure for table `saved_jobs` */

DROP TABLE IF EXISTS `saved_jobs`;

CREATE TABLE `saved_jobs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `saved_at` datetime(6) NOT NULL,
  `job_id` bigint NOT NULL,
  `job_seeker_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKj5lll3splkdbivk6ns7p8fdo2` (`job_id`,`job_seeker_id`),
  KEY `FKc8dlspgjhoy521yvoyna2sfju` (`job_seeker_id`),
  CONSTRAINT `FKawvc9t3d3efu6ta6h30tb984t` FOREIGN KEY (`job_id`) REFERENCES `jobs` (`id`),
  CONSTRAINT `FKc8dlspgjhoy521yvoyna2sfju` FOREIGN KEY (`job_seeker_id`) REFERENCES `job_seeker_profiles` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `saved_jobs` */

insert  into `saved_jobs`(`id`,`saved_at`,`job_id`,`job_seeker_id`) values 
(27,'2026-02-22 02:20:57.724456',4,3),
(28,'2026-02-22 02:22:22.172377',5,3);

/*Table structure for table `seo_keywords` */

DROP TABLE IF EXISTS `seo_keywords`;

CREATE TABLE `seo_keywords` (
  `seo_meta_id` bigint NOT NULL,
  `keyword` varchar(255) DEFAULT NULL,
  KEY `FK2itek44bqhualh05b2ek4mgel` (`seo_meta_id`),
  CONSTRAINT `FK2itek44bqhualh05b2ek4mgel` FOREIGN KEY (`seo_meta_id`) REFERENCES `seo_meta` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `seo_keywords` */

/*Table structure for table `seo_meta` */

DROP TABLE IF EXISTS `seo_meta`;

CREATE TABLE `seo_meta` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `canonical_url` varchar(255) DEFAULT NULL,
  `meta_description` varchar(500) DEFAULT NULL,
  `meta_title` varchar(255) NOT NULL,
  `og_description` varchar(255) DEFAULT NULL,
  `og_image_url` varchar(255) DEFAULT NULL,
  `og_title` varchar(255) DEFAULT NULL,
  `page` varchar(255) NOT NULL,
  `twitter_card` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKmh8tavg7olpcnq6ms92en6epd` (`page`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `seo_meta` */

/*Table structure for table `social_links` */

DROP TABLE IF EXISTS `social_links`;

CREATE TABLE `social_links` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `type` enum('FACEBOOK','INSTAGRAM','LINKEDIN','TWITTER','WEBSITE') NOT NULL,
  `url` varchar(255) NOT NULL,
  `company_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK8igikoy412qilax26n8a78m3k` (`company_id`),
  CONSTRAINT `FK8igikoy412qilax26n8a78m3k` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `social_links` */

insert  into `social_links`(`id`,`type`,`url`,`company_id`) values 
(1,'WEBSITE','http://localhost:4200/employer/company-profile/edit',1),
(2,'WEBSITE','http://localhost:4200/employer/company-profile/edit',1),
(3,'WEBSITE','http://localhost:4200/employer/company-profile/edit',1),
(4,'WEBSITE','http://localhost:4200/employer/company-profile/edit',1),
(5,'WEBSITE','http://localhost:4200/employer/company-profile/edit',1),
(6,'WEBSITE','http://localhost:4200/employer/company-profile/edit',1);

/*Table structure for table `subscription_plan_features` */

DROP TABLE IF EXISTS `subscription_plan_features`;

CREATE TABLE `subscription_plan_features` (
  `plan_id` bigint NOT NULL,
  `feature` varchar(255) DEFAULT NULL,
  KEY `FKc6lqgpqagbm2w7hghiokkcsgw` (`plan_id`),
  CONSTRAINT `FKc6lqgpqagbm2w7hghiokkcsgw` FOREIGN KEY (`plan_id`) REFERENCES `subscription_plans` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `subscription_plan_features` */

/*Table structure for table `subscription_plans` */

DROP TABLE IF EXISTS `subscription_plans`;

CREATE TABLE `subscription_plans` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `active` bit(1) NOT NULL,
  `analytics_access` bit(1) NOT NULL,
  `company_verification` bit(1) NOT NULL,
  `description` varchar(255) NOT NULL,
  `duration_in_days` int NOT NULL,
  `featured_jobs` bit(1) NOT NULL,
  `max_job_posts` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` decimal(38,2) NOT NULL,
  `priority_support` bit(1) NOT NULL,
  `stripe_price_id` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKoim1kg8luw8o6q3ayhcup6vtl` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `subscription_plans` */

/*Table structure for table `subscriptions` */

DROP TABLE IF EXISTS `subscriptions`;

CREATE TABLE `subscriptions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `active` bit(1) NOT NULL,
  `auto_renew` bit(1) NOT NULL,
  `cancelled_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `end_date` datetime(6) NOT NULL,
  `start_date` datetime(6) NOT NULL,
  `stripe_customer_id` varchar(255) NOT NULL,
  `stripe_subscription_id` varchar(255) NOT NULL,
  `plan_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKg41f5iev0mretaqhvepf0lks0` (`plan_id`),
  KEY `FKhro52ohfqfbay9774bev0qinr` (`user_id`),
  CONSTRAINT `FKg41f5iev0mretaqhvepf0lks0` FOREIGN KEY (`plan_id`) REFERENCES `subscription_plans` (`id`),
  CONSTRAINT `FKhro52ohfqfbay9774bev0qinr` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `subscriptions` */

/*Table structure for table `system_settings` */

DROP TABLE IF EXISTS `system_settings`;

CREATE TABLE `system_settings` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `address` varchar(255) DEFAULT NULL,
  `contact_email` varchar(255) DEFAULT NULL,
  `contact_phone` varchar(255) DEFAULT NULL,
  `maintenance_mode` bit(1) NOT NULL,
  `privacy_policy` varchar(2000) DEFAULT NULL,
  `registration_enabled` bit(1) NOT NULL,
  `site_favicon_url` varchar(255) DEFAULT NULL,
  `site_logo_url` varchar(255) DEFAULT NULL,
  `site_name` varchar(255) NOT NULL,
  `terms_and_conditions` varchar(2000) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `system_settings` */

/*Table structure for table `users` */

DROP TABLE IF EXISTS `users`;

CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `email` varchar(255) NOT NULL,
  `enabled` bit(1) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `profile_picture_url` varchar(255) DEFAULT NULL,
  `role` enum('ADMIN','EMPLOYER','JOB_SEEKER') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `users` */

insert  into `users`(`id`,`created_at`,`email`,`enabled`,`full_name`,`password`,`phone`,`profile_picture_url`,`role`) values 
(1,'2025-12-16 21:50:48.459649','sh@gmail.com','','Shakil Hossain Shovon','$2a$10$u2sIZWWQgnuSbPWZHE4LCuiJJ9./0xjMnuFtEDRILeJG0uG4/AYRS',NULL,NULL,'JOB_SEEKER'),
(2,'2025-12-20 20:52:22.635669','shshovon@gmail.com','','Shakil Hossain Shovon','$2a$10$I5l8GJX29r2VqYz4isqO8.bCalZ5aPGEKx.yU7Lir8Mm5gYa3T8UO',NULL,NULL,'EMPLOYER'),
(3,'2025-12-21 23:58:59.998314','shovon@gmail.com','','Shakil Hossain Shovon','$2a$10$/1iveFPBnQC6lZwOPxoSvupajgoWCC0T85zS02EPryjI6M67HyJ4K','01677468117','/uploads/profile-pictures/eead880a-2f26-4515-8720-b6fa8eb1fe07.jpg','JOB_SEEKER'),
(4,'2025-12-24 02:25:20.824623','shovon1@gmail.com','','shakil hossain','$2a$10$O6LfBKEQggZzeehzAIyCRu0bTiAaMwRbkNraImIvWTveLHt9MnKFO',NULL,NULL,'EMPLOYER'),
(5,'2025-12-31 20:38:29.208920','shshovon76@gmail.com','','Shakil Hossain Shovon','$2a$10$k/X.DdAm/gJAN2LJ76HOHuOCaAe1a5eQ5PqIHl6CE6oFOGoSr2SDy',NULL,NULL,'JOB_SEEKER'),
(7,'2026-01-02 20:13:50.747183','jobseeker@example.com','','test job seeker','$2a$10$8QWS5qSTdzhL8HT8HqsK4OwLtZQDIEpKvkeoM1EJB0A.gHXxIzXQm','01677468117','profile-pictures/4bad4876-95dc-46d8-b7be-c5f50589cb2e.webp','JOB_SEEKER'),
(8,'2026-01-02 21:48:34.251581','employer@example.com','','Shakil Hossain Shovon','$2a$10$0O1O83BrBQUC3l5Ehr35SuRG.i6Eu/K8N10Cdah3fofzVXB9afTFq',NULL,NULL,'EMPLOYER'),
(9,'2026-01-03 00:50:31.134112','admin@example.com','','Admin','$2a$10$rO9CM/KeSd83dgUAHkqgYu67F2xIxNvWNjj7JO.Iskf05M0OIzvku',NULL,NULL,'ADMIN');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
