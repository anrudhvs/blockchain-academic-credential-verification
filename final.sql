/*
SQLyog Community v13.1.6 (64 bit)
MySQL - 5.7.9 : Database - academic
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`academic` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `academic`;

/*Table structure for table `academic_certificates` */

DROP TABLE IF EXISTS `academic_certificates`;

CREATE TABLE `academic_certificates` (
  `certificate_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(225) NOT NULL,
  `file` varchar(100) NOT NULL,
  `student_id` int(11) NOT NULL,
  PRIMARY KEY (`certificate_id`),
  KEY `academic_certificates_student_id_e7746e2e` (`student_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

/*Data for the table `academic_certificates` */

/*Table structure for table `academic_college` */

DROP TABLE IF EXISTS `academic_college`;

CREATE TABLE `academic_college` (
  `college` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(225) NOT NULL,
  `place` varchar(225) NOT NULL,
  `phone` varchar(225) NOT NULL,
  `email` varchar(225) NOT NULL,
  `login_id` int(11) NOT NULL,
  `photo` varchar(100) NOT NULL,
  PRIMARY KEY (`college`),
  KEY `academic_college_login_id_48756bdf` (`login_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;

/*Data for the table `academic_college` */

insert  into `academic_college`(`college`,`name`,`place`,`phone`,`email`,`login_id`,`photo`) values 
(5,'Maharaja college ','ernakulam','9887766576','Maharajacollege09@gmail.com',9,'1500x900_518995-maharajas-college.webp'),
(4,'st thomas college','thrissur','9898099898','thomax@gmail.com',8,'ST_Thomas_College_Thrissur.jpg'),
(6,'St Teresas College Autonomous','ernakulam','9898099887','teresa@gmail.com',10,'images5.jpeg'),
(7,' CUSAT','South Kalamassery','8899879887','cusat@gmail.com',11,'imageswww.jpeg');

/*Table structure for table `academic_community` */

DROP TABLE IF EXISTS `academic_community`;

CREATE TABLE `academic_community` (
  `community_id` int(11) NOT NULL AUTO_INCREMENT,
  `description` varchar(225) NOT NULL,
  `date` varchar(225) NOT NULL,
  `photo` varchar(100) NOT NULL,
  `College_id` int(11) NOT NULL,
  PRIMARY KEY (`community_id`),
  KEY `academic_community_College_id_bdb7f10d` (`College_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Data for the table `academic_community` */

insert  into `academic_community`(`community_id`,`description`,`date`,`photo`,`College_id`) values 
(1,'nice','12/09/2025','imagesann.jpeg',5),
(2,'new description','2025-04-21 00:33:30.756723','455029569_935374778355683_6068751269104809491_n.jpg',5),
(3,'nice','2025-04-21','image.jpg',5);

/*Table structure for table `academic_communityreply` */

DROP TABLE IF EXISTS `academic_communityreply`;

CREATE TABLE `academic_communityreply` (
  `reply_id` int(11) NOT NULL AUTO_INCREMENT,
  `reply` varchar(225) NOT NULL,
  `date` varchar(225) NOT NULL,
  `community_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  PRIMARY KEY (`reply_id`),
  KEY `academic_communityreply_community_id_a1ebf1bf` (`community_id`),
  KEY `academic_communityreply_student_id_26d90b08` (`student_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

/*Data for the table `academic_communityreply` */

insert  into `academic_communityreply`(`reply_id`,`reply`,`date`,`community_id`,`student_id`) values 
(1,'super','2025-04-20',1,1),
(2,'nice','2025-04-21',1,1),
(3,'so cute','2025-04-21',1,1),
(4,'hello','2025-04-21',2,1);

/*Table structure for table `academic_company` */

DROP TABLE IF EXISTS `academic_company`;

CREATE TABLE `academic_company` (
  `company_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(225) NOT NULL,
  `place` varchar(225) NOT NULL,
  `phone` varchar(225) NOT NULL,
  `email` varchar(225) NOT NULL,
  `login_id` int(11) NOT NULL,
  PRIMARY KEY (`company_id`),
  KEY `academic_company_login_id_b10cd83e` (`login_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

/*Data for the table `academic_company` */

insert  into `academic_company`(`company_id`,`name`,`place`,`phone`,`email`,`login_id`) values 
(1,'info-tech','kochi','9898787876','infotech@gmail.com',3);

/*Table structure for table `academic_complaint` */

DROP TABLE IF EXISTS `academic_complaint`;

CREATE TABLE `academic_complaint` (
  `complaint_id` int(11) NOT NULL AUTO_INCREMENT,
  `complaint` varchar(225) NOT NULL,
  `reply` varchar(225) NOT NULL,
  `date` varchar(225) NOT NULL,
  `student_id` int(11) NOT NULL,
  PRIMARY KEY (`complaint_id`),
  KEY `academic_complaint_student_id_a8f4fc96` (`student_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

/*Data for the table `academic_complaint` */

/*Table structure for table `academic_login` */

DROP TABLE IF EXISTS `academic_login`;

CREATE TABLE `academic_login` (
  `login_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(225) NOT NULL,
  `password` varchar(225) NOT NULL,
  `usertype` varchar(225) NOT NULL,
  PRIMARY KEY (`login_id`)
) ENGINE=MyISAM AUTO_INCREMENT=18 DEFAULT CHARSET=latin1;

/*Data for the table `academic_login` */

insert  into `academic_login`(`login_id`,`username`,`password`,`usertype`) values 
(3,'info','Info123','company'),
(4,'admin','admin','admin'),
(5,'aa','Athul007','student'),
(6,'ss','Shreyas123','student'),
(9,'maha','Maharaja@123','college'),
(8,'thomx','Thomx@123','college'),
(10,'teresa','Teresa@123','college'),
(11,'cusat','cusat@123','college'),
(17,'a','a','student');

/*Table structure for table `academic_message` */

DROP TABLE IF EXISTS `academic_message`;

CREATE TABLE `academic_message` (
  `message_id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(225) NOT NULL,
  `message` varchar(225) NOT NULL,
  `date` varchar(225) NOT NULL,
  `sender_id` int(11) NOT NULL,
  PRIMARY KEY (`message_id`),
  KEY `academic_message_sender_id_96865454` (`sender_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

/*Data for the table `academic_message` */

insert  into `academic_message`(`message_id`,`type`,`message`,`date`,`sender_id`) values 
(1,'college','hi thoms','2025-04-10',8),
(2,'college','hi raja','2025-04-10',9),
(3,'college','cusat hai','2025-04-10',11),
(4,'company','hi info','2025-04-10',3);

/*Table structure for table `academic_post` */

DROP TABLE IF EXISTS `academic_post`;

CREATE TABLE `academic_post` (
  `post_id` int(11) NOT NULL AUTO_INCREMENT,
  `post` varchar(225) NOT NULL,
  `description` varchar(225) NOT NULL,
  `last_date` varchar(225) NOT NULL,
  `photo` varchar(100) NOT NULL,
  `company_id` int(11) NOT NULL,
  PRIMARY KEY (`post_id`),
  KEY `academic_post_company_id_3d749fa5` (`company_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

/*Data for the table `academic_post` */

insert  into `academic_post`(`post_id`,`post`,`description`,`last_date`,`photo`,`company_id`) values 
(2,'marketing staff','arketing staff, encompassing roles like marketers and marketing officers, are responsible for developing and implementing strategies to promote products and services, build brand awareness','2025-04-11','fffffffffffffffff.jpeg',1);

/*Table structure for table `academic_request` */

DROP TABLE IF EXISTS `academic_request`;

CREATE TABLE `academic_request` (
  `request_id` int(11) NOT NULL AUTO_INCREMENT,
  `request` varchar(225) NOT NULL,
  `date` varchar(225) NOT NULL,
  `status` varchar(225) NOT NULL,
  `post_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  PRIMARY KEY (`request_id`),
  KEY `academic_request_post_id_1ec5b244` (`post_id`),
  KEY `academic_request_student_id_620b6272` (`student_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

/*Data for the table `academic_request` */

insert  into `academic_request`(`request_id`,`request`,`date`,`status`,`post_id`,`student_id`) values 
(1,'request for post','2025-04-10','placed',2,1);

/*Table structure for table `academic_student` */

DROP TABLE IF EXISTS `academic_student`;

CREATE TABLE `academic_student` (
  `student_id` int(11) NOT NULL AUTO_INCREMENT,
  `fname` varchar(225) NOT NULL,
  `lname` varchar(225) NOT NULL,
  `place` varchar(225) NOT NULL,
  `phone` varchar(225) NOT NULL,
  `email` varchar(225) NOT NULL,
  `login_id` int(11) NOT NULL,
  `college_id` int(11) NOT NULL,
  `photo` varchar(100) NOT NULL,
  `certificate` varchar(100) NOT NULL,
  `passoutyear` varchar(225) NOT NULL,
  PRIMARY KEY (`student_id`),
  KEY `academic_student_login_id_a11b1352` (`login_id`),
  KEY `academic_student_college_id_87ed5295` (`college_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

/*Data for the table `academic_student` */

insert  into `academic_student`(`student_id`,`fname`,`lname`,`place`,`phone`,`email`,`login_id`,`college_id`,`photo`,`certificate`,`passoutyear`) values 
(1,'ann','mariya','kochi','9898099887','shl@gmail.com',17,5,'imagesann_ZMN91Dy.jpeg','QRCode Based HallTicket Generator_060657.pdf','2024');

/*Table structure for table `auth_group` */

DROP TABLE IF EXISTS `auth_group`;

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `auth_group` */

/*Table structure for table `auth_group_permissions` */

DROP TABLE IF EXISTS `auth_group_permissions`;

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissions_group_id_b120cbf9` (`group_id`),
  KEY `auth_group_permissions_permission_id_84c5c92e` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `auth_group_permissions` */

/*Table structure for table `auth_permission` */

DROP TABLE IF EXISTS `auth_permission`;

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  KEY `auth_permission_content_type_id_2f476e4b` (`content_type_id`)
) ENGINE=MyISAM AUTO_INCREMENT=69 DEFAULT CHARSET=latin1;

/*Data for the table `auth_permission` */

insert  into `auth_permission`(`id`,`name`,`content_type_id`,`codename`) values 
(1,'Can add log entry',1,'add_logentry'),
(2,'Can change log entry',1,'change_logentry'),
(3,'Can delete log entry',1,'delete_logentry'),
(4,'Can view log entry',1,'view_logentry'),
(5,'Can add permission',2,'add_permission'),
(6,'Can change permission',2,'change_permission'),
(7,'Can delete permission',2,'delete_permission'),
(8,'Can view permission',2,'view_permission'),
(9,'Can add group',3,'add_group'),
(10,'Can change group',3,'change_group'),
(11,'Can delete group',3,'delete_group'),
(12,'Can view group',3,'view_group'),
(13,'Can add user',4,'add_user'),
(14,'Can change user',4,'change_user'),
(15,'Can delete user',4,'delete_user'),
(16,'Can view user',4,'view_user'),
(17,'Can add content type',5,'add_contenttype'),
(18,'Can change content type',5,'change_contenttype'),
(19,'Can delete content type',5,'delete_contenttype'),
(20,'Can view content type',5,'view_contenttype'),
(21,'Can add session',6,'add_session'),
(22,'Can change session',6,'change_session'),
(23,'Can delete session',6,'delete_session'),
(24,'Can view session',6,'view_session'),
(25,'Can add company',7,'add_company'),
(26,'Can change company',7,'change_company'),
(27,'Can delete company',7,'delete_company'),
(28,'Can view company',7,'view_company'),
(29,'Can add login',8,'add_login'),
(30,'Can change login',8,'change_login'),
(31,'Can delete login',8,'delete_login'),
(32,'Can view login',8,'view_login'),
(33,'Can add post',9,'add_post'),
(34,'Can change post',9,'change_post'),
(35,'Can delete post',9,'delete_post'),
(36,'Can view post',9,'view_post'),
(37,'Can add student',10,'add_student'),
(38,'Can change student',10,'change_student'),
(39,'Can delete student',10,'delete_student'),
(40,'Can view student',10,'view_student'),
(41,'Can add request',11,'add_request'),
(42,'Can change request',11,'change_request'),
(43,'Can delete request',11,'delete_request'),
(44,'Can view request',11,'view_request'),
(45,'Can add complaint',12,'add_complaint'),
(46,'Can change complaint',12,'change_complaint'),
(47,'Can delete complaint',12,'delete_complaint'),
(48,'Can view complaint',12,'view_complaint'),
(49,'Can add college',13,'add_college'),
(50,'Can change college',13,'change_college'),
(51,'Can delete college',13,'delete_college'),
(52,'Can view college',13,'view_college'),
(53,'Can add certificates',14,'add_certificates'),
(54,'Can change certificates',14,'change_certificates'),
(55,'Can delete certificates',14,'delete_certificates'),
(56,'Can view certificates',14,'view_certificates'),
(57,'Can add message',15,'add_message'),
(58,'Can change message',15,'change_message'),
(59,'Can delete message',15,'delete_message'),
(60,'Can view message',15,'view_message'),
(61,'Can add community',16,'add_community'),
(62,'Can change community',16,'change_community'),
(63,'Can delete community',16,'delete_community'),
(64,'Can view community',16,'view_community'),
(65,'Can add community reply',17,'add_communityreply'),
(66,'Can change community reply',17,'change_communityreply'),
(67,'Can delete community reply',17,'delete_communityreply'),
(68,'Can view community reply',17,'view_communityreply');

/*Table structure for table `auth_user` */

DROP TABLE IF EXISTS `auth_user`;

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `auth_user` */

/*Table structure for table `auth_user_groups` */

DROP TABLE IF EXISTS `auth_user_groups`;

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_user_id_6a12ed8b` (`user_id`),
  KEY `auth_user_groups_group_id_97559544` (`group_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `auth_user_groups` */

/*Table structure for table `auth_user_user_permissions` */

DROP TABLE IF EXISTS `auth_user_user_permissions`;

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permissions_user_id_a95ead1b` (`user_id`),
  KEY `auth_user_user_permissions_permission_id_1fbb5f2c` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `auth_user_user_permissions` */

/*Table structure for table `django_admin_log` */

DROP TABLE IF EXISTS `django_admin_log`;

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6` (`user_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `django_admin_log` */

/*Table structure for table `django_content_type` */

DROP TABLE IF EXISTS `django_content_type`;

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=MyISAM AUTO_INCREMENT=18 DEFAULT CHARSET=latin1;

/*Data for the table `django_content_type` */

insert  into `django_content_type`(`id`,`app_label`,`model`) values 
(1,'admin','logentry'),
(2,'auth','permission'),
(3,'auth','group'),
(4,'auth','user'),
(5,'contenttypes','contenttype'),
(6,'sessions','session'),
(7,'academic','company'),
(8,'academic','login'),
(9,'academic','post'),
(10,'academic','student'),
(11,'academic','request'),
(12,'academic','complaint'),
(13,'academic','college'),
(14,'academic','certificates'),
(15,'academic','message'),
(16,'academic','community'),
(17,'academic','communityreply');

/*Table structure for table `django_migrations` */

DROP TABLE IF EXISTS `django_migrations`;

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=33 DEFAULT CHARSET=latin1;

/*Data for the table `django_migrations` */

insert  into `django_migrations`(`id`,`app`,`name`,`applied`) values 
(1,'academic','0001_initial','2025-01-30 14:38:02.324458'),
(2,'contenttypes','0001_initial','2025-01-30 14:38:02.344261'),
(3,'auth','0001_initial','2025-01-30 14:38:02.529057'),
(4,'admin','0001_initial','2025-01-30 14:38:02.589115'),
(5,'admin','0002_logentry_remove_auto_add','2025-01-30 14:38:02.599463'),
(6,'admin','0003_logentry_add_action_flag_choices','2025-01-30 14:38:02.614012'),
(7,'contenttypes','0002_remove_content_type_name','2025-01-30 14:38:02.656573'),
(8,'auth','0002_alter_permission_name_max_length','2025-01-30 14:38:02.674283'),
(9,'auth','0003_alter_user_email_max_length','2025-01-30 14:38:02.693926'),
(10,'auth','0004_alter_user_username_opts','2025-01-30 14:38:02.706526'),
(11,'auth','0005_alter_user_last_login_null','2025-01-30 14:38:02.727221'),
(12,'auth','0006_require_contenttypes_0002','2025-01-30 14:38:02.732406'),
(13,'auth','0007_alter_validators_add_error_messages','2025-01-30 14:38:02.745054'),
(14,'auth','0008_alter_user_username_max_length','2025-01-30 14:38:02.764759'),
(15,'auth','0009_alter_user_last_name_max_length','2025-01-30 14:38:02.784923'),
(16,'auth','0010_alter_group_name_max_length','2025-01-30 14:38:02.803229'),
(17,'auth','0011_update_proxy_permissions','2025-01-30 14:38:02.820874'),
(18,'auth','0012_alter_user_first_name_max_length','2025-01-30 14:38:02.839798'),
(19,'sessions','0001_initial','2025-01-30 14:38:02.863269'),
(20,'academic','0002_student_college','2025-01-30 20:32:17.237909'),
(21,'academic','0003_college_photo_message','2025-04-07 05:58:55.630861'),
(22,'academic','0004_delete_message','2025-04-10 06:26:22.882355'),
(23,'academic','0005_message','2025-04-10 06:26:35.712578'),
(24,'academic','0006_student_photo','2025-04-10 06:56:03.614728'),
(25,'academic','0007_student_certificate_student_passoutyear','2025-04-10 07:03:27.256610'),
(26,'academic','0008_remove_request_post_remove_request_student_and_more','2025-04-10 07:29:27.839444'),
(27,'academic','0009_post_request','2025-04-10 07:29:45.879062'),
(28,'academic','0010_community','2025-04-20 16:42:15.176105'),
(29,'academic','0011_remove_community_post','2025-04-20 17:20:08.872353'),
(30,'academic','0012_remove_community_student_community_college','2025-04-20 17:43:05.901081'),
(31,'academic','0013_community_student','2025-04-20 18:16:57.423798'),
(32,'academic','0014_remove_community_reply_remove_community_student_and_more','2025-04-20 18:20:28.723055');

/*Table structure for table `django_session` */

DROP TABLE IF EXISTS `django_session`;

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `django_session` */

insert  into `django_session`(`session_key`,`session_data`,`expire_date`) values 
('0mfyw020ixe8r3118x9dppnztwpcim8r','eyJsaWQiOjMsImNvX2lkIjoxLCJjX2lkIjoxfQ:1tdy2p:78E0A1-DO5aEgSA2tMe04iEmcbmkfhY5cNwWguGDlPQ','2025-02-14 20:55:19.518793'),
('curgyao9cff2n5yrrrykr30hxq2zvzoe','eyJsaWQiOjEsImNvX2lkIjoxfQ:1tdajO:OnrMw9u3H9NoSKrjwHh17vZ2rHbgyQI4R0z7KLtgESk','2025-02-13 20:01:42.487373'),
('lhnaald9bxbkll58nhvr6kxvhjl27ehr','.eJyrVsrJTFGyMtRRSo6HMfIhrFoAddIIJA:1tdyzC:EIDwSkC5_scCOV3FL0k8th4aDZtU1BMiwpbifQs3fZM','2025-02-14 21:55:38.953353'),
('od6ff3ee9kqw8d1ae4kq1azvs6i74y5a','eyJsaWQiOjMsImNvX2lkIjoxLCJjX2lkIjoxfQ:1te5JD:kfRd_iaGG82NdFnkR7H84q0faCe6vuKWElVCyy80yD4','2025-02-15 04:40:43.612181'),
('l5ov717ur72rt89su1ozlg73oep1nz6b','eyJsaWQiOjMsImNvX2lkIjo1LCJjX2lkIjoxfQ:1u2mej:BqtjO0cPkkrhOeiAd1l5FvOAhf-k7JVMVqcfuRSwiLI','2025-04-24 07:49:01.091375'),
('wpur51m88r9f40h0jodzaayt18ks561g','eyJsaWQiOjMsImNfaWQiOjF9:1u37pq:hAPinl4A3aKHpY1SoZzH0BJwjgijFNiYxh0DaLNGac0','2025-04-25 06:25:54.700281'),
('69nb1w70g687jpu21uhkc5rtd0giy953','eyJsaWQiOjksImNvX2lkIjo1fQ:1u6Znk:ytb-92FlTWhgIR2RRbZnbPmwW-fq9515LE4PVLtZzN4','2025-05-04 18:54:00.715870');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
