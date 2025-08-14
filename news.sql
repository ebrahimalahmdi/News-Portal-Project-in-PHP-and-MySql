-- phpMyAdmin SQL Dump
-- version 4.1.14
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Generation Time: Mar 27, 2022 at 09:32 AM
-- Server version: 5.6.17
-- PHP Version: 5.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `news`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE IF NOT EXISTS `categories` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) NOT NULL,
  `Description` text,
  `AddDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Active` bit(1) NOT NULL DEFAULT b'1',
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=18 ;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`ID`, `Name`, `Description`, `AddDate`, `Active`) VALUES
(1, 'sports', 'to be healthy', '2022-03-23 05:58:47', b'0'),
(2, 'Technology', NULL, '2022-03-23 05:58:47', b'0'),
(3, 'ecnomic', '', '2022-03-23 06:18:23', b'1');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE IF NOT EXISTS `comments` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Comment` text NOT NULL,
  `AddDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Active` bit(1) NOT NULL DEFAULT b'1',
  `UID` int(11) NOT NULL,
  `PID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `UID` (`UID`,`PID`),
  KEY `PID` (`PID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE IF NOT EXISTS `posts` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Title` varchar(250) NOT NULL,
  `Details` text NOT NULL,
  `Image` text NOT NULL,
  `AddDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Active` bit(1) NOT NULL DEFAULT b'1',
  `CID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `CID` (`CID`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=10 ;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`ID`, `Title`, `Details`, `Image`, `AddDate`, `Active`, `CID`) VALUES
(1, 'speed', 'there is a new car with high speed.', 'speed.jpg', '2022-03-24 18:28:49', b'1', 1),
(2, 'speed two', 'speed two is the most good thing', 'speed2.jpg', '2022-03-24 18:33:14', b'1', 2),
(3, 'test', 'kjgkgggkgkgk', 'test.jpg', '2022-03-24 18:50:32', b'1', 3),
(7, 'sports', 'this is some test ', 'porsche2.jpg', '2022-03-26 12:21:14', b'1', 1),
(8, 'new Post', 'some text', 'porsche3.jpeg', '2022-03-26 13:11:00', b'1', 1),
(9, 'hdjkhdhskl', 'dksj;;;;;;;;;;;;;;;;;;;;;', 'porsche3.jpeg', '2022-03-27 05:42:29', b'1', 2);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE IF NOT EXISTS `users` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `UserName` varchar(250) NOT NULL,
  `Password` varchar(100) NOT NULL,
  `Email` varchar(250) NOT NULL,
  `AddDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Active` bit(1) NOT NULL DEFAULT b'0',
  `Role` varchar(50) NOT NULL DEFAULT 'user',
  PRIMARY KEY (`ID`),
  UNIQUE KEY `UserName` (`UserName`,`Email`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=4 ;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`ID`, `UserName`, `Password`, `Email`, `AddDate`, `Active`, `Role`) VALUES
(1, 'ali', '123', 'sklhklsh@gmail.com', '2022-03-13 08:53:14', b'1', 'admin'),
(2, 'Mohammed', '123', 'moh@gmail.com', '2022-03-26 15:04:30', b'1', 'user'),
(3, 'osama', '123', 'oo@gmail.com', '2022-03-26 15:08:44', b'0', 'user');

--
-- Constraints for dumped tables
--

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`UID`) REFERENCES `users` (`ID`),
  ADD CONSTRAINT `comments_ibfk_2` FOREIGN KEY (`PID`) REFERENCES `posts` (`ID`);

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_ibfk_1` FOREIGN KEY (`CID`) REFERENCES `categories` (`ID`);

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
