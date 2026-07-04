/*
SQLyog Community v12.02 (32 bit)
MySQL - 5.5.29 : Database - project_feature_bugs
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`project_feature_bugs` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `project_feature_bugs`;

/*Table structure for table `bidding` */

DROP TABLE IF EXISTS `bidding`;

CREATE TABLE `bidding` (
  `ename` varchar(200) DEFAULT NULL,
  `mail` varchar(200) DEFAULT NULL,
  `desig` varchar(200) DEFAULT NULL,
  `pid` varchar(200) DEFAULT NULL,
  `ptitle` varchar(200) DEFAULT NULL,
  `des` text,
  `cat` varchar(200) DEFAULT NULL,
  `sdate` varchar(200) DEFAULT NULL,
  `edate` varchar(200) DEFAULT NULL,
  `skill` varchar(200) DEFAULT NULL,
  `req` text,
  `bid` varchar(200) DEFAULT NULL,
  `status` varchar(200) DEFAULT 'waiting',
  `buy` int(200) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `bidding` */

insert  into `bidding`(`ename`,`mail`,`desig`,`pid`,`ptitle`,`des`,`cat`,`sdate`,`edate`,`skill`,`req`,`bid`,`status`,`buy`) values ('madhuri','1croreprojects.javateam@gmail.com','BE','2','logo design','create proffessional logo for our company','Logo Creation','2019-07-30','2019-07-31','BE','knowledge','2000','waiting',0),('padmasri','1croreprojects.javateam@gmail.com','BE','2','logo design','create proffessional logo for our company','Logo Creation','2019-07-30','2019-07-31','BE','knowledge','200','accept',1),('madhuri','1croreprojects.javateam@gmail.com','BE','4','website create','test','Website Design','2019-07-30','2019-07-31','BE','test','500','waiting',0),('padmasri','1croreprojects.javateam@gmail.com','BE','4','website create','test','Website Design','2019-07-30','2019-07-31','BE','test','300','waiting',0),('padmapriya','1croreprojects.javateam@gmail.com','BE','4','website create','test','Website Design','2019-07-30','2019-07-31','BE','test','100','accept',0),('padmasri','1croreprojects.javateam@gmail.com','BE','6','error debug','sample','Bugs Solution','2019-08-22','2019-08-16','BE','sample','200','waiting',0);

/*Table structure for table `employee` */

DROP TABLE IF EXISTS `employee`;

CREATE TABLE `employee` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `employee_name` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `mobile` varchar(100) DEFAULT NULL,
  `dob` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `gender` varchar(100) DEFAULT NULL,
  `address` varchar(500) DEFAULT NULL,
  `designation` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Data for the table `employee` */

insert  into `employee`(`id`,`employee_name`,`password`,`mobile`,`dob`,`email`,`gender`,`address`,`designation`) values (1,'padmasri','padma!1','9988776655','1997-09-12','1croreprojects.javateam@gmail.com','Female','chennai','BE'),(2,'madhuri','madhu!1','9988776655','1998-01-13','1croreprojects.javateam@gmail.com','Female','chennai','BE'),(3,'padmapriya','priya!1','9988776655','1996-03-12','1croreprojects.javateam@gmail.com','Female','chennai','BE');

/*Table structure for table `pro_status` */

DROP TABLE IF EXISTS `pro_status`;

CREATE TABLE `pro_status` (
  `id` int(200) NOT NULL AUTO_INCREMENT,
  `username` varchar(200) DEFAULT NULL,
  `pid` varchar(200) DEFAULT NULL,
  `ptitle` varchar(200) DEFAULT NULL,
  `mail` varchar(200) DEFAULT NULL,
  `status` varchar(200) DEFAULT NULL,
  `plink` varchar(200) DEFAULT NULL,
  `fname` text,
  `bank` varchar(200) DEFAULT NULL,
  `cnumber` varchar(200) DEFAULT NULL,
  `edate` varchar(200) DEFAULT NULL,
  `ccv` varchar(200) DEFAULT NULL,
  `feedback` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

/*Data for the table `pro_status` */

insert  into `pro_status`(`id`,`username`,`pid`,`ptitle`,`mail`,`status`,`plink`,`fname`,`bank`,`cnumber`,`edate`,`ccv`,`feedback`) values (2,'padmasri','2','logo design','1croreprojects.javateam@gmail.com','Completed','https://www.youtube.com/','Over All Process.txt','State Bank','125454364','2022-06-05','111','u did a good work'),(5,'padmasri','2','logo design','1croreprojects.javateam@gmail.com','Completed','www.google.com','proposal.txt',NULL,NULL,NULL,NULL,NULL);

/*Table structure for table `projects` */

DROP TABLE IF EXISTS `projects`;

CREATE TABLE `projects` (
  `id` int(100) NOT NULL AUTO_INCREMENT,
  `project_name` varchar(200) DEFAULT NULL,
  `des` text,
  `cat` varchar(100) DEFAULT NULL,
  `sdate` varchar(100) DEFAULT NULL,
  `edate` varchar(100) DEFAULT NULL,
  `skill` varchar(100) DEFAULT NULL,
  `req` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

/*Data for the table `projects` */

insert  into `projects`(`id`,`project_name`,`des`,`cat`,`sdate`,`edate`,`skill`,`req`) values (2,'logo design','create proffessional logo for our company','Logo Creation','2019-07-30','2019-07-31','BE','knowledge in photoshop'),(3,'website create','test','Website Design','2019-07-30','2019-07-31','BSC','complete webpage'),(4,'website create','test','Website Design','2019-07-30','2019-07-31','BE','test'),(6,'error debug','sample','Bugs Solution','2019-08-22','2019-08-16','BE','sample');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
