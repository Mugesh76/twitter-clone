-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 07, 2022 at 01:04 PM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 8.1.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `insta`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `user_id` int(11) NOT NULL,
  `username` varchar(150) NOT NULL,
  `password` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`user_id`, `username`, `password`) VALUES
(1, 'student', 'student@123');

-- --------------------------------------------------------

--
-- Table structure for table `company_review`
--

CREATE TABLE `company_review` (
  `id` int(11) NOT NULL,
  `company_id` varchar(255) NOT NULL,
  `review` text NOT NULL,
  `result` varchar(100) NOT NULL COMMENT 'positive-1,negative-2,neutral-3',
  `result_dominated` varchar(100) NOT NULL,
  `positive` varchar(100) NOT NULL,
  `negative` varchar(100) NOT NULL,
  `netural` varchar(100) NOT NULL,
  `location` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `company_review`
--

INSERT INTO `company_review` (`id`, `company_id`, `review`, `result`, `result_dominated`, `positive`, `negative`, `netural`, `location`) VALUES
(1, '5', 'test', '3', 'Netural', '0.333', '0.333', '0.333', 'tset');

-- --------------------------------------------------------

--
-- Table structure for table `following_sys`
--

CREATE TABLE `following_sys` (
  `id` int(255) NOT NULL,
  `follower_id` int(255) NOT NULL,
  `following_id` int(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `following_sys`
--

INSERT INTO `following_sys` (`id`, `follower_id`, `following_id`, `created_at`) VALUES
(1, 8, 7, '2022-11-07 17:31:38'),
(2, 8, 6, '2022-11-07 17:31:39');

-- --------------------------------------------------------

--
-- Table structure for table `likes`
--

CREATE TABLE `likes` (
  `id` int(255) NOT NULL,
  `user_id` int(255) NOT NULL,
  `tweet_id` int(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `likes`
--

INSERT INTO `likes` (`id`, `user_id`, `tweet_id`, `created_at`) VALUES
(21, 6, 6, '2020-02-11 22:34:57'),
(22, 6, 5, '2020-02-11 22:35:01');

-- --------------------------------------------------------

--
-- Table structure for table `tweets`
--

CREATE TABLE `tweets` (
  `id` int(255) NOT NULL,
  `user_id` int(255) NOT NULL,
  `body` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `tweets`
--

INSERT INTO `tweets` (`id`, `user_id`, `body`, `created_at`) VALUES
(1, 6, 'Public works department', '2020-02-12 10:01:53'),
(2, 6, 'Rural department', '2020-02-12 10:01:53'),
(3, 6, 'Transport department', '2020-02-12 10:01:53'),
(4, 6, 'Agriculture department', '2020-02-12 10:01:53'),
(5, 6, 'Finance department', '2020-02-12 10:01:53');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(255) NOT NULL,
  `firstname` varchar(255) NOT NULL,
  `lastname` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `profileimg` varchar(255) DEFAULT NULL,
  `dob` varchar(255) NOT NULL,
  `bio` text DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `firstname`, `lastname`, `email`, `username`, `profileimg`, `dob`, `bio`, `password`, `created_at`) VALUES
(6, 'Test', 'Testing', 'ssss@twsttt.com', 'Test', NULL, 'Feb 01, 2010', NULL, '$2y$10$OXumm7UL72byq9z6kkyuvuJ3qNBaU/sqCBp73EIkBk40EOABAgw1i', '2020-02-11 20:55:07'),
(7, 'College', 'Student', 'collegestudent@123456.com', 'college', NULL, 'Feb 06, 2010', NULL, '$2y$10$UlEMa1mB/eSvwIhdFponOuxEPkb8dTlnxO.qjt1viu5JWPgrlW8w6', '2020-02-11 21:54:28'),
(8, 'Kalamani', 'Maheshwari', 'kalamanim@gmail.com', 'Kalamani', NULL, 'Aug 16, 1995', NULL, '$2y$10$sQzfaBwKLQzinscM7UQ9ou1SVXv22nrWqmfCr5/jUKpY0L9Z14r0e', '2022-11-07 17:29:17');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `company_review`
--
ALTER TABLE `company_review`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `following_sys`
--
ALTER TABLE `following_sys`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `likes`
--
ALTER TABLE `likes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tweets`
--
ALTER TABLE `tweets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `company_review`
--
ALTER TABLE `company_review`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `following_sys`
--
ALTER TABLE `following_sys`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `likes`
--
ALTER TABLE `likes`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `tweets`
--
ALTER TABLE `tweets`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
