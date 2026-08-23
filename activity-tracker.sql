-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 23, 2026 at 09:57 AM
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
-- Database: `2341041042`
--

-- --------------------------------------------------------

--
-- Table structure for table `activitylist`
--

CREATE TABLE `activitylist` (
  `ActID` int(11) NOT NULL,
  `ActTitle` varchar(100) NOT NULL,
  `ActDesc` varchar(10000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activitylist`
--

INSERT INTO `activitylist` (`ActID`, `ActTitle`, `ActDesc`) VALUES
(11, 'Lunch', 'Rice,Fish'),
(20, 'Dinner', 'Roti,Dalma'),
(21, 'Name', 'Swastik'),
(22, 'Course', 'MCA');

-- --------------------------------------------------------

--
-- Table structure for table `caiter`
--

CREATE TABLE `caiter` (
  `calEmail` varchar(30) NOT NULL,
  `calName` varchar(40) NOT NULL,
  `calFather` varchar(50) NOT NULL,
  `calDOB` date NOT NULL,
  `calPass` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `caiter`
--

INSERT INTO `caiter` (`calEmail`, `calName`, `calFather`, `calDOB`, `calPass`) VALUES
('Ankita@123', 'Ankita', 'pand', '2025-03-06', 'panda@12'),
('Ansh@123', 'Anshuman', 'Jena', '2000-12-12', 'Anshu'),
('Anshuman@12', 'Ansh', 'mksw', '2025-03-04', 'Ansh@1'),
('rajas@123', 'rajashree', 'raja', '2025-04-01', 'rajasa@12'),
('Saurav@123', 'Saurav', 'hello', '2000-06-03', 'hello@123'),
('Saws@123', 'swastik', 'saRo', '2025-04-07', 'Was'),
('Sumit@123', 'SUMIT', 'PANIGRAHI', '2005-01-23', 'sumit@1'),
('Sumit@gmail.com', 'sumit', 'sum', '5000-04-23', 'Sumit@123'),
('swas@234', 'SWASTIK NANDA', 'SAROJ', '2001-03-20', 'Swastik@23');

-- --------------------------------------------------------

--
-- Table structure for table `forum`
--

CREATE TABLE `forum` (
  `catID` varchar(10) NOT NULL,
  `catTitle` varchar(200) NOT NULL,
  `catDesc` varchar(600) NOT NULL,
  `catImg` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `forum`
--

INSERT INTO `forum` (`catID`, `catTitle`, `catDesc`, `catImg`) VALUES
('dbms', 'Database Management Systems (Dbms)\r\nby Rajiv Chopra (Author)', 'Gives vast knowledge about database & its models.', 'https://kitabwalah.com/wp-content/uploads/2024/06/images-11.jpg'),
('iwt', 'Internet And Web Technology\r\nby Dr.Tariq Hussain (Author), Naresh Kumar (Author)', 'Web tehnology is how computers communicate with each other in the internet.', 'https://m.media-amazon.com/images/I/71L07peCfSL._AC_UY327_FMwebp_QL65_.jpg'),
('nimcet', 'Arihant NIMCET 16 Years Chapterwise & Topicwise Solved Papers Mathematics For 2024 Exams', 'NIMCET is a national exam conducted by NITs\' for entrance to their MCA programme.', 'https://m.media-amazon.com/images/I/6109xOx50LL._SX342_SY445_.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `prdinfo`
--

CREATE TABLE `prdinfo` (
  `prID` varchar(10) NOT NULL,
  `prTitle` varchar(300) NOT NULL,
  `prDesc` varchar(600) NOT NULL,
  `prIMG` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prdinfo`
--

INSERT INTO `prdinfo` (`prID`, `prTitle`, `prDesc`, `prIMG`) VALUES
('realm11', 'realme P3x 5G (Stellar Pink, 128 GB)  (6 GB RAM)', '6000 mAh Battery/45 W Charge\r\nNever worry about battery life again! With a 6000 mAh battery and 45 W charging, this phone powers up in no time, keeping you connected and ready to go whenever you need it.', 'https://rukminim2.flixcart.com/image/312/312/xif0q/mobile/5/v/y/-original-imah9gtmsuutundb.jpeg?q=70');

-- --------------------------------------------------------

--
-- Table structure for table `prdreg`
--

CREATE TABLE `prdreg` (
  `prEmail` varchar(45) NOT NULL,
  `prName` varchar(50) NOT NULL,
  `prFather` varchar(50) NOT NULL,
  `prDOB` date NOT NULL,
  `prPass` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prdreg`
--

INSERT INTO `prdreg` (`prEmail`, `prName`, `prFather`, `prDOB`, `prPass`) VALUES
('hell@123', 'hell', 'hello', '2025-03-19', 'hello@123'),
('swastik15@gmail.com', 'swastik', 'nanda', '2025-03-10', 'swas@123');

-- --------------------------------------------------------

--
-- Table structure for table `product info`
--

CREATE TABLE `product info` (
  `pID` varchar(15) NOT NULL,
  `pTitle` varchar(100) NOT NULL,
  `pDesc` varchar(600) NOT NULL,
  `pImg` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product info`
--

INSERT INTO `product info` (`pID`, `pTitle`, `pDesc`, `pImg`) VALUES
('apple1011', 'Apple iPhone 16 (Teal, 128 GB)', '\r\niPhone 16. Built for Apple Intelligence. Featuring Camera Control. 48 MP Fusion camera. Five vibrant colours. And A18 chip.\r\n\r\nSpecifications', 'https://rukminim2.flixcart.com/image/312/312/xif0q/mobile/r/k/a/-original-imah4jyfyrpxfhtk.jpeg?q=70'),
('c61101', 'realme C61 (Safari Green, 128 GB)  (6 GB RAM)', 'The realme C61, which offers unparalleled performance and longevity, is a masterpiece of engineering and design. Its ArmorShell Tough Build ensures outstanding resistance, which includes an Integrated Metal Inner Frame, Reinforced Glass, and a Die-cast Aluminium Structure. It passes stringent testing and is certified by TUV Rheinland for exceptional dependability. Enjoy lag-free usage for four years thanks to its 48-month Fluency certification. The 90 Hz Eye Comfort Display delivers excellent visuals, and seamless multitasking is ensured by up to 6 GB+6 GB Dynamic Memory. The Octa-core CPU pro', 'https://rukminim2.flixcart.com/image/312/312/xif0q/mobile/j/e/d/c61-rmx3933-realme-original-imah28xeqdygzshc.jpeg?q=70'),
('galaxy', 'SAMSUNG Galaxy M35 5G (DayBreak Blue, 128 GB)  (6 GB RAM)', 'Monster Battery: Stay powered throughout the day with the massive 6000mAh lithium-ion battery. Benefit from C-Type fast charging support (25W), ensuring you spend less time charging and more time enjoying your Samsung Monster.', 'https://rukminim2.flixcart.com/image/312/312/xif0q/mobile/l/0/p/-original-imah8pvv5fzp9xcb.jpeg?q=70'),
('pixel1011', 'Google Pixel 8a (Bay, 128 GB)  (8 GB RAM)', 'NA', 'https://rukminim2.flixcart.com/image/312/312/xif0q/mobile/f/h/n/pixel-8a-ga05570-in-google-original-imahyn3ncc6gcfnc.jpeg?q=70');

-- --------------------------------------------------------

--
-- Table structure for table `registration`
--

CREATE TABLE `registration` (
  `userEmail` varchar(40) NOT NULL,
  `userName` text NOT NULL,
  `userFather` text NOT NULL,
  `userDOB` date NOT NULL,
  `userPass` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `registration`
--

INSERT INTO `registration` (`userEmail`, `userName`, `userFather`, `userDOB`, `userPass`) VALUES
('ankita@1', 'ankita', 'ankitaa', '2025-05-14', '$2y$10$E8z3Gb3KyGzxH5Wh1kfiJuCdpVbsUa1FsE2tqwnZ.qtpqeAGiuefu'),
('Lenv@123', 'Lenvo', 'moto', '2005-03-02', '$2y$10$BVwjej2VDn1PFZJQzo9FneKJrWtz9YORuNHBthowzewgi18v5FIGW'),
('php@gmail', 'PHP', 'SQL', '2026-07-02', '$2y$10$83jQCssTcaIfL42bEackX.i9nkLYybl6DmTvIcQzCndHwoebmjD3i'),
('sumit@gmail.com', 'sumit', 'panigrhi', '2026-03-04', '$2y$10$ilMD93vDFDBdcrzLXaCkOenih28r8zNxqKwzbAEQ8Ni98lkfELZp.');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activitylist`
--
ALTER TABLE `activitylist`
  ADD PRIMARY KEY (`ActID`);

--
-- Indexes for table `caiter`
--
ALTER TABLE `caiter`
  ADD PRIMARY KEY (`calEmail`);

--
-- Indexes for table `forum`
--
ALTER TABLE `forum`
  ADD PRIMARY KEY (`catID`);

--
-- Indexes for table `prdinfo`
--
ALTER TABLE `prdinfo`
  ADD PRIMARY KEY (`prID`);

--
-- Indexes for table `prdreg`
--
ALTER TABLE `prdreg`
  ADD PRIMARY KEY (`prEmail`);

--
-- Indexes for table `product info`
--
ALTER TABLE `product info`
  ADD PRIMARY KEY (`pID`);

--
-- Indexes for table `registration`
--
ALTER TABLE `registration`
  ADD PRIMARY KEY (`userEmail`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activitylist`
--
ALTER TABLE `activitylist`
  MODIFY `ActID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
