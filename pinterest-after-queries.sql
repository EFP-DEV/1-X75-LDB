-- phpMyAdmin SQL Dump
-- version 5.1.1deb5ubuntu1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 17, 2026 at 11:54 AM
-- Server version: 8.0.45-0ubuntu0.22.04.1
-- PHP Version: 8.1.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pinterest`
--

-- --------------------------------------------------------

--
-- Table structure for table `board`
--

CREATE TABLE `board` (
  `id` int UNSIGNED NOT NULL,
  `label` varchar(50) NOT NULL,
  `description` varchar(1000) NOT NULL,
  `public` tinyint(1) NOT NULL DEFAULT '0',
  `creator_id` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `board`
--

INSERT INTO `board` (`id`, `label`, `description`, `public`, `creator_id`) VALUES
(1, 'board sam', 'mon tableau prive', 0, 1),
(4, 'jujuuuuuu', 'ahahahahah', 0, 10),
(5, 'ahahha', 'papapsl,mqlk,', 0, 10),
(6, 'jujuuuuuu', 'ahahahahah', 0, 10),
(7, 'ahahha', 'papapsl,mqlk,', 0, 10),
(10, 'board souf', ' mon tableau', 0, 16),
(15, 'LOTR', 'Une courte explication de seulement 3645258 post de mon appréciation du travail de Tolkien\r\n', 1, 4),
(20, 'board mohamed', 'mon tableau', 0, 1),
(23, 'board yvn', 'my board', 0, 14),
(30, 'Board de julien', 'voici mon board', 0, 15),
(31, 'protoss', 'itami o kanjiro', 0, 20),
(32, 'lalalalalal', 'kfknsdfksd,nfjsdnfsjdfjsdfmksdfjksdfnjfsdj', 0, 9),
(33, 'board sarah', 'mon tableau', 0, 8),
(34, 'Tableau Fatiha', 'cghjl', 0, 12),
(35, 'Ihab\'s Board', 'le board de Ihab', 0, 21),
(36, 'Tableau de Vasyl', 'Mon tableau Pinterest', 0, 13);

-- --------------------------------------------------------

--
-- Table structure for table `comment`
--

CREATE TABLE `comment` (
  `id` int UNSIGNED NOT NULL,
  `label` varchar(255) NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `pin_id` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `comment`
--

INSERT INTO `comment` (`id`, `label`, `user_id`, `created_on`, `pin_id`) VALUES
(1, 'Je ne suis pas un commentaire', 4, '2026-12-10 16:59:04', 3),
(2, 'commentaire', 9, '2026-12-10 18:28:57', 22),
(3, 'comment vas-tu?', 21, '2026-12-10 19:10:26', 14),
(4, 'Salut ca va', 14, '2026-12-10 19:10:49', 29),
(5, 'protoss vous ecrase', 20, '2026-12-10 19:11:24', 10),
(6, 'tro kool?', 4, '2026-12-10 19:11:49', 25),
(8, 'Commentaire', 12, '2026-12-10 19:14:07', 5),
(9, 'Question ?', 8, '2026-12-10 19:14:51', 5),
(10, 'comment vas-tu?', 21, '2026-12-10 19:17:25', 30),
(11, 'Super!', 21, '2026-12-10 19:18:03', 30),
(12, 'cool', 18, '2026-12-10 19:19:16', 13),
(13, 'C est cool le foot', 12, '2026-12-10 19:19:20', 5),
(14, 'C est cool le foot', 15, '2026-12-10 19:21:02', 13),
(15, 'I appreciate it', 18, '2026-12-10 19:22:31', 4),
(16, 'victoire pour protoss', 20, '2026-12-10 19:23:34', 10),
(17, 'commentaire', 9, '2026-12-10 19:24:49', 15),
(18, 'Réponse au commentaire', 8, '2026-12-10 19:27:40', 15),
(20, 'Merci', 14, '2026-12-10 19:28:18', 11),
(22, 'ok', 9, '2026-12-10 19:32:22', 5),
(23, 'Ok ok', 14, '2026-12-10 19:32:35', 29),
(24, 'Quel est ton personnage préféré ?', 13, '2026-12-10 19:32:54', 3),
(25, 'Quoi de neuf', 18, '2026-12-10 19:36:33', 4),
(26, 'merci', 9, '2026-12-10 19:40:10', 22),
(27, 'Gandalf', 4, '2026-12-10 19:41:31', 3),
(28, 'Super post !', 21, '2026-12-10 19:44:09', 11),
(29, 'Merci', 12, '2026-12-10 19:45:14', 5),
(30, 'Super post !', 21, '2026-12-10 19:46:21', 19),
(31, 'super', 21, '2026-12-10 19:46:33', 30),
(32, 'super', 21, '2026-12-10 19:47:17', 29),
(33, 'tu fais quoi', 14, '2026-12-10 19:47:18', 30),
(34, 'Pas de soucis !', 21, '2026-12-10 19:52:39', 11),
(35, 'Commentaire epingle b', 9, '2026-12-10 19:54:25', 24),
(36, 'merci', 13, '2026-12-10 19:55:21', 3),
(37, 'rien de spécial et toi ?', 21, '2026-12-10 19:55:54', 30),
(38, 'Merci!', 4, '2026-12-10 19:56:07', 25),
(39, 'Mauvaise question', 4, '2026-12-10 19:57:45', 34),
(40, 'Question pour B?', 8, '2026-12-10 19:58:12', 6),
(41, 'Comment sa va ?', 18, '2026-12-10 19:58:19', 4),
(42, 'Comment vas-tu ?', 12, '2026-12-10 19:59:28', 5),
(43, 'ou sa?', 16, '2026-12-10 20:00:00', 22),
(44, 'cool', 18, '2026-12-10 20:00:14', 13),
(45, 'pourquoi cette question', 10, '2026-12-10 20:01:29', 22),
(46, 'ou sa?', 16, '2026-12-10 20:02:29', 22),
(48, 'oui c est cool de ouf', 15, '2026-12-10 20:07:28', 18),
(49, 'bien', 16, '2026-12-10 20:26:23', 33);

-- --------------------------------------------------------

--
-- Table structure for table `like`
--

CREATE TABLE `like` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `pin_id` int UNSIGNED NOT NULL,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `like`
--

INSERT INTO `like` (`id`, `user_id`, `pin_id`, `created_on`) VALUES
(1, 4, 3, '2026-12-10 16:58:25'),
(2, 9, 22, '2026-12-10 18:26:53'),
(3, 14, 29, '2026-12-10 18:38:57'),
(4, 12, 5, '2026-12-10 19:02:33'),
(5, 8, 5, '2026-12-10 19:03:21'),
(7, 4, 25, '2026-12-10 19:05:26'),
(8, 21, 14, '2026-12-10 19:08:06'),
(9, 18, 4, '2026-12-10 19:10:01'),
(10, 18, 13, '2026-12-10 19:11:21'),
(11, 13, 3, '2026-12-10 19:31:45'),
(12, 16, 7, '2026-12-10 19:38:08'),
(13, 21, 11, '2026-12-10 19:43:48'),
(14, 10, 22, '2026-12-10 19:56:24');

-- --------------------------------------------------------

--
-- Table structure for table `pin`
--

CREATE TABLE `pin` (
  `id` int UNSIGNED NOT NULL,
  `label` varchar(255) NOT NULL,
  `img_src` varchar(255) NOT NULL,
  `creator_id` int UNSIGNED NOT NULL,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `public` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pin`
--

INSERT INTO `pin` (`id`, `label`, `img_src`, `creator_id`, `created_on`, `public`) VALUES
(1, 'ju', 'https://ffcuisine.fr/wp-content/uploads/2026/03/1774506814-tarte-legere-concombre-thon-recette-simple-et-savoureuse.jpg', 10, '2026-12-09 20:25:56', 1),
(2, 'ju', 'https://ffcuisine.fr/wp-content/uploads/2026/03/1774506814-tarte-legere-concombre-thon-recette-simple-et-savoureuse.jpg', 10, '2026-12-09 20:26:03', 1),
(3, 'Lotr', 'https://wallpaper.forfun.com/fetch/3f/3f58296b26f10a67b87e6778d3b2edf3.jpeg', 4, '2026-12-09 20:27:26', 1),
(4, 'ma premiere image', 'https://wallpaper.forfun.com/fetch/3f/3f58296b26f10a67b87e6778d3b2edf3.jpeg', 15, '2026-12-10 17:31:32', 1),
(5, 'la', 'lllk', 9, '2026-12-10 17:43:28', 1),
(6, 'gfgf', 'https://www.magnific.com/fr/photos-vecteurs-libre/imprimer', 9, '2026-12-10 17:45:25', 1),
(7, 'La tarte au concombre pour ou contre ?', 'https://ffcuisine.fr/wp-content/uploads/2026/03/1774506814-tarte-legere-concombre-thon-recette-simple-et-savoureuse.jpg', 4, '2026-12-10 17:46:16', 1),
(8, 'service d\'aide', 'https://ffcuisine.fr/wp-content/uploads/2026/03/1774506814-tarte-legere-concombre-thon-recette-simple-et-savoureuse.jpg', 1, '2026-12-10 17:58:51', 1),
(9, 'JUJU AIDE', 'https://ffcuisine.fr/wp-content/uploads/2026/03/1774506814-tarte-legere-concombre-thon-recette-simple-et-savoureuse.jpg', 10, '2026-12-10 17:59:23', 1),
(10, 'tarte a la creme', 'b2.jpg', 20, '2026-12-09 23:00:00', 1),
(11, 'mon image', 'https://th.bing.com/th/id/OIP.a0fVumOnNOToToCpE3Sc-wHaHa?w=196&h=196&c=7&r=0&o=7&pid=1.7&rm=3', 14, '2026-12-10 18:03:39', 1),
(12, 'epingle formateur', 'https://ffcuisine.fr/wp-content/uploads/2026/03/1774506814-tarte-legere-concombre-thon-recette-simple-et-savoureuse.jpg', 1, '2026-12-10 18:03:41', 1),
(13, 'Le football', 'https://ffcuisine.fr/wp-content/uploads/2026/03/1774506814-tarte-legere-concombre-thon-recette-simple-et-savoureuse.jpg', 18, '2026-12-10 18:06:06', 1),
(14, 'tarte a la confiture', 'https://www.atavolaregaz.it/fr/recettes/tarte-a-la-confiture/images/4x3/image.jpg', 20, '2026-12-10 18:06:22', 1),
(15, 'Titre pin A', 'https://www.animauxsante.com/wp-content/uploads/2013/10/CHAT-CANVA-15-1024x597.jpg', 8, '2026-12-10 18:09:32', 1),
(16, 'Titre pin B', 'b2.jpg', 8, '2026-12-10 18:09:46', 1),
(17, 'Le running', 'https://img.magnific.com/photos-premium/salle-musculation-differents-types-appareils-exercice_191555-5737.jpg', 18, '2026-12-10 18:11:35', 1),
(18, 'plume', 'https://ffcuisine.fr/wp-content/uploads/2026/03/1774506814-tarte-legere-concombre-thon-recette-simple-et-savoureuse.jpg', 16, '2026-12-10 18:12:12', 1),
(19, 'mon image 2', 'https://th.bing.com/th/id/OIP.VtxwOyYsl0DEJKLjrVogkAHaHa?w=182&h=182&c=7&r=0&o=7&pid=1.7&rm=3', 14, '2026-12-10 18:12:17', 1),
(20, 'plume', 'https://ffcuisine.fr/wp-content/uploads/2026/03/1774506814-tarte-legere-concombre-thon-recette-simple-et-savoureuse.jpg', 16, '2026-12-10 18:12:56', 1),
(21, 'eppingle les parent', 'https://ffcuisine.fr/wp-content/uploads/2026/03/1774506814-tarte-legere-concombre-thon-recette-simple-et-savoureuse.jpg', 10, '2026-12-10 18:15:32', 1),
(22, 'service d\'aide', 'https://ffcuisine.fr/wp-content/uploads/2026/03/1774506814-tarte-legere-concombre-thon-recette-simple-et-savoureuse.jpg', 12, '2026-12-10 18:16:58', 1),
(23, 'galaxie', 'b2.jpg', 15, '2026-12-10 18:20:28', 1),
(24, 'image ', 'https://ffcuisine.fr/wp-content/uploads/2026/03/1774506814-tarte-legere-concombre-thon-recette-simple-et-savoureuse.jpg', 12, '2026-12-10 18:20:52', 1),
(25, 'A', 'https://ffcuisine.fr/wp-content/uploads/2026/03/1774506814-tarte-legere-concombre-thon-recette-simple-et-savoureuse.jpg', 13, '2026-12-10 18:21:20', 1),
(26, 'epingle plume', 'https://ffcuisine.fr/wp-content/uploads/2026/03/1774506814-tarte-legere-concombre-thon-recette-simple-et-savoureuse.jpg', 16, '2026-12-10 18:22:22', 1),
(27, 'épingle voiture', 'https://ffcuisine.fr/wp-content/uploads/2026/03/1774506814-tarte-legere-concombre-thon-recette-simple-et-savoureuse.jpg', 21, '2026-12-10 18:23:41', 1),
(28, 'épingle casquette', 'https://ffcuisine.fr/wp-content/uploads/2026/03/1774506814-tarte-legere-concombre-thon-recette-simple-et-savoureuse.jpg', 21, '2026-12-10 18:25:17', 1),
(29, 'épingle voiture', 'https://images.pexels.com/photos/241316/pexels-photo-241316.jpeg?cs=srgb&dl=pexels-mikebirdy-241316.jpg&fm=jpg', 21, '2026-12-10 18:34:28', 1),
(30, 'épingle casquette', 'https://cdn.pixabay.com/photo/2017/07/21/14/28/hat-2525910_1280.png', 21, '2026-12-10 18:34:37', 1),
(31, 'Le football', 'https://wallpaperbat.com/img/445369-download-wallpaper-santiago-bernabeu-real-madrid-cf-stadium.jpg', 18, '2026-12-10 18:34:40', 1),
(32, 'plume', 'https://fr.vecteezy.com/photo/71015621-une-verticale-image-de-une-celibataire-plume-chute-de-le-ciel', 16, '2026-12-10 18:36:28', 1),
(33, 'epingle plume', 'b2.jpg', 16, '2026-12-10 18:37:02', 1),
(34, 'A', 'a.jpg', 13, '2026-12-10 18:57:12', 1),
(35, 'B', 'b2.jpg', 13, '2026-12-10 18:59:10', 1);

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int NOT NULL,
  `nickname` varchar(50) NOT NULL,
  `full_name` varchar(320) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `nickname`, `full_name`, `email`, `password`) VALUES
(1, 'amstram', 'Sam Die', 'sam@amstram.be', 'bouh'),
(3, 'vasyl', 'Vasyl Byndiu', '', ''),
(4, 'GG', 'Gregg Goldberg', 'gregg.goldberg@hotmail.com', 'melon'),
(6, 'AH', 'Ak Hakan', 'hakanak93@hotmail.com', '1322'),
(7, 'jujujuuuuju', 'juju', 'julia@hotm.com', 'papapap1'),
(8, 'Shami', 'Sarah Hamri', 'shami@mail.com', '1234567'),
(9, 'zach', 'Zacharie', 'zach@gmail.com', 'ez,kk,k,dfs'),
(10, 'jujujuuuuju', 'juju', 'julia@hotm.com', 'papapap1'),
(12, 'Fatiha', 'Fatiha', 'zianifatiha25@gmail.com', 'abcdef'),
(13, 'vasyl', 'Vasyl Byndiu', 'vasyl@gmail.com', '1234567890'),
(14, 'yvn', 'Fosso Yvane', 'yfosso@gmail.com', '123'),
(15, 'Julien', 'Tondeur Julien', 'julientondeur2002@gmail.com', 'php_azerty'),
(16, 'souf', 'Essalhi Soufiane', 'soufiane-50@hotmail.com', 'jenesaispas'),
(17, 'RTK', 'Rania_Taher_Khalifa', 'rania@gmail.com', '12345'),
(18, 'mohamed', 'mohamed essalhi', 'momo-b-5@hotmail.com', 'no'),
(20, 'zarak', 'ludovic_kinyoki', 'lkinyoki@student.efp.be', 'Black@Holes'),
(21, 'Ihab', 'Ihab El Aqqaoui', 'ielaqqaoui@student.efp.be', '212<KaiserV2>212');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `board`
--
ALTER TABLE `board`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comment`
--
ALTER TABLE `comment`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `like`
--
ALTER TABLE `like`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pin`
--
ALTER TABLE `pin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `board`
--
ALTER TABLE `board`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `comment`
--
ALTER TABLE `comment`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `like`
--
ALTER TABLE `like`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `pin`
--
ALTER TABLE `pin`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
