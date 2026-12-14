-- phpMyAdmin SQL Dump
-- version 5.1.1deb5ubuntu1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 14, 2026 at 05:51 PM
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
-- Database: `steam`
--

-- --------------------------------------------------------

--
-- Table structure for table `Abdel_jeux`
--

CREATE TABLE `Abdel_jeux` (
  `id` int NOT NULL,
  `nom` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Abdel_éditeurr`
--

CREATE TABLE `Abdel_éditeurr` (
  `id` int NOT NULL,
  `nom` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Alex_anonce`
--

CREATE TABLE `Alex_anonce` (
  `anonce_id` int NOT NULL,
  `anonce_label` varchar(255) NOT NULL,
  `anonce_type` varchar(100) DEFAULT NULL,
  `anonce_date` int NOT NULL,
  `anonce_com` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `categoryid` int NOT NULL,
  `categoryname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `post_id` int NOT NULL,
  `post_type` varchar(50) DEFAULT NULL,
  `created_at` date DEFAULT NULL,
  `title` varchar(100) DEFAULT NULL,
  `description` text,
  `image` varchar(250) DEFAULT NULL,
  `like_count` varchar(30) DEFAULT NULL,
  `comment_count` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`post_id`, `post_type`, `created_at`, `title`, `description`, `image`, `like_count`, `comment_count`) VALUES
(1, 'REGULAR UPDATE', '2026-12-07', 'Title Update 1', 'Hello everyone,\r\n\r\nThe game released last week, and the reception has been absolutely incredible! The Rayman Community has been extremely supportive and we could not have dreamed to have better support from you!\r\n\r\nAs we shared in our Known Issues blogpost last week, we still have a few things to iron out, and many of you contributed to highlighting the fixes you wanted us to look into on social channels as well.\r\n\r\nThe best place to report and document those issues remains the Bug Reporter dashboard, where many of you contributed already!\r\nBut for now, let\'s have a look at the fixes for Title Update 1\r\n\r\nThe patch contains 250+ fixes, but to keep things readable we aggregated some of them and highlighted the most important ones.\r\n\r\nStability & Saves\r\n\r\n    Fixed several crashes and soft lock issues \r\n    Fixed a crash when deleting save data with Cloud Save enabled\r\n    Fixed crashes on older AMD Radeon 5000 / 6000 drivers\r\n    Fixed softlocks during a Main Hub telescope cinematic, and when leaving the World Map after moving the Lore Map\r\n    Fixed the game in soft lock after re-entering the game after switching windows/constraining during the post-completion black\r\n    Fixed the game becoming unresponsive in the Main Hub after confirming Cloud Save from the pause menu\r\n    Fixed the game getting stuck on the Title Screen after deleting your only save slot\r\n    Fixed the game getting stuck when changing a setting for the very first time\r\n    Fixed your Lum counter resetting to 0 after restarting the game (visual only)\r\n\r\nProgression\r\n\r\n    Fixed potential Land of the Livid Dead portals unlocking after beating only 2 bosses\r\n    Fixed a Quick Navigation exploit that gave access to locked Invaded levels, and Quick Navigation not working in the Main Hub after opening hub chests\r\n    Fixed a death loop in the Land of the Livid Dead boss fight near the 4th checkpoint of the last round, as well as a transition issue before the falling platform\r\n    Fixed El Luchador missing from the Mystic Mesa hub after defeating the boss, and Betilla getting stuck after a Land of the Livid Dead cinematic\r\n    Fixed the Portals and Map HUD showing a wrong number of collected Teensies\r\n\r\nPerformance\r\n\r\n    [Steam Deck] Improved framerate when opening the World Map and in the Teensies in Trouble and Mystic Mesa musical levels\r\n    [Switch 2] improved performance, particularly in 4-player sessions\r\n    Smoother opening cinematic, and smoother Total Hats and Total XP tabs\r\n    [PC] fixed stuttering with XeSS Frame Generation on Intel Arc GPUs\r\n\r\nKung Foot\r\n\r\n    Fixed Kung Foot menus: getting stuck on the Final Results screen, returning to the wrong menu after a match, and the missing \'\'Hold\'\' text on Exit Arena\r\n    Fixed Game Share on Switch 2: all players losing control of their characters, a softlock when Player 2 quits, and co-op continuing after exiting Kung Foot\r\n\r\nCave of Trials\r\n\r\n    Fixed an infinite white loading screen during calendar rotation\r\n\r\nCo-op & Costume Shop\r\n\r\n    Fixed a player being unable to move during co-op door transitions, and the character selection for Player 2 appearing on Dragon Ride ritual screens\r\n\r\nGameplay & Controls\r\n\r\n    Fixed several cases of unexpected deaths, falling out of the world and getting stuck while using Fairy Blessing\r\n    Fixed the game registering an input by itself on the Title Screen during \'\'Press any button\'\'\r\n\r\nVisuals & Audio\r\n\r\n    Fixed Dragon Ride cinematic glitches: Rayman appearing blurred, blue placeholder artifacts on the portal, a dragon passing through a wall, and a blurred Retro Hunter costume\r\n    Fixed music not restarting after a Land of the Livid Dead secret level, and sub-hub ambience playing over the ending cinematics\r\n    Fixed the Teensy and Lum counters flashing on screen after closing the Art Gallery (Deluxe Edition)\r\n\r\nAccessibility & Platform Requirements\r\n\r\n    Fixed navigating the Pause Menu and Settings with the right stick in one-handed mode, incorrect button names in menu narration.\r\n    Once again if you\'d like to report any other issue you are experiencing after TU1, please submit a report to the Bug Reporter dashboard.\r\n    The Rayman Team✌️', 'https://clan.fastly.steamstatic.com/images/46148360/2ce741ecb3b4cdee4bf5ab8f10aac6faa1ffbb9f_960x311.jpg', '548', '58'),
(2, 'NEWS', '2026-12-04', 'Check out Retold\'s Roadmap!', 'Hey everyone,\r\n\r\nBefore heading into the first weekend following our launch, we wanted to let you know about what we have in store for the future of the game.\r\n\r\nOf course, we will deliver patch notes and fixes, but we also plan on delivering content throughout next year.\r\nEach and every update will be available for free to all players.\r\n\r\nBecause we don\'t want to spoil the fun and keep you on your toes, the vast majority of the content will be revealed progressively.\r\nHere is what we can share with you today:\r\nLet us know what you think or what you would like us to work on!\r\n\r\nThe Rayman Team✌️', 'https://clan.fastly.steamstatic.com/images//46148360/712a649efd9f3fd7122398dc1e91e5f3b1146604.png', '943', '127'),
(3, 'Small Update / Patch Notes', '2026-12-03', 'Known Issues - Launch Day', 'Hello everyone,\r\n\r\nRayman Legends Retold has just launched, and we wanted to share a list of known issues the team has already spotted and provide an estimated date for their resolution.\r\n\r\nIn the meantime feel free to drop by our Discord to leave Feedback & Suggestions on our dedicated channels, or to report remaining bugs & issues on our Bug Reporter tool!\r\n\r\n    [All Platforms] Stuck in Secret Level when interrupting the game during the results / rewards screen.\r\n    Fix status: Title Update 1 (December 2026)\r\n    [All Platforms] Issue allowing players to enter a locked Invaded portal thanks to a series of input we\'re not going to tell you about here, you little rascals.\r\n    Fix status: Title Update 1 (December 2026)\r\n    [PC] Kung Foot Evo: The game is stuck if you open the pre-match menu right after completing the first match.\r\n    Fix status: Title Update 1 (December 2026)\r\n\r\n    [All Platforms] The player can end up being stuck in a loop after being killed in a specific position during the final boss fight.\r\n    Fix status: Title Update 1 (December 2026)\r\n    [PC] It is possible to prematurely unlock the third level portal leading to land of the Livid Dead by doing certain… things… (if you know, you know)\r\n    Fix status: Title Update 1 (December 2026)\r\n    [All Platforms] The boss of the second realm can become invisible if the player beats them but also dies at the same time.\r\n    Fix status: Title Update 3 (Early 2027)\r\n    [All Platforms] The game gets stuck at the Title Screen after deleting the only save slot created in the current session, if the Cloud save settings are set to “off”.\r\n    Fix status: Title Update 1 (December 2026)\r\n    [All Platforms] Quick navigation may not be working after opening one of the (totally) secret hub chests of the Stink Bog or Iron Shell realms.\r\n    Fix status: Title Update 1 (December 2026)\r\n    [All Platforms] The Retro Hunter costume may appear blurred during certain cinematics.\r\n    Fix status: Title Update 1 (December 2026)\r\n    [All Platforms] The player may accidentally fall from the rope in the 7th level of Mount Elysium (near the first checkpoint).\r\n    Fix status: Title Update 1 (December 2026)\r\n    [Nintendo Switch 2] The final camera shot following a Dragon Ride is blurred.\r\n    Fix status: Title Update 1 (December 2026)\r\n    [All Platforms] During the Dragon Ride of the Iron Shell leading to Mount Olympus, a Dragon can be seen going through a wall.\r\n    Fix status: Title Update 1 (December 2026).\r\n    [Nintendo Switch 2] Unpolished transition following Bubble Dreamer’s dialog and before arriving to the world map after completing any Dragon Ride.\r\n    Fix status: Title Update 1 (December 2026)\r\n    [All Platforms] In the Cave of Trials / Going Down: Time for Lums challenge, a waterfall is invisible in several locations.\r\n    Fix status: Title Update 1 (December 2026)\r\n    [Xbox Series X|S] The Lums counter is reset to zero upon restarting the game. This is a visual issue only, you didn’t lose your Lums, fortunately!\r\n    Fix status: Title Update 1 (December 2026)\r\n    [All Platforms] A (very ugly) placeholder image can be seen in the settings menu upon resetting them to Default.\r\n    Fix status: Title Update 1 (December 2026)\r\n    [All Platforms] Soft-lock when using the quick navigation menu from the Tree of Tranquility, and selecting an 8 bit map quickly.\r\n    Fix status: Title Update 1 (December 2026)\r\n\r\nThank you all for reading, and remember, if you come across any issue, please do let us know via Bug Reporter!\r\nThe Rayman Team✌️', 'NULL', '139', '42');

-- --------------------------------------------------------

--
-- Table structure for table `Franchise`
--

CREATE TABLE `Franchise` (
  `ID` int UNSIGNED NOT NULL,
  `Label` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `Jeux-id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Franchise`
--

INSERT INTO `Franchise` (`ID`, `Label`, `Jeux-id`) VALUES
(2, 'GTA ', '4');

-- --------------------------------------------------------

--
-- Table structure for table `Franchise-id`
--

CREATE TABLE `Franchise-id` (
  `id` int DEFAULT NULL,
  `Label` varchar(50) DEFAULT NULL,
  `franchise_id` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Franchise-id`
--

INSERT INTO `Franchise-id` (`id`, `Label`, `franchise_id`) VALUES
(1, 'GTA 6', '2');

-- --------------------------------------------------------

--
-- Table structure for table `jean_dev`
--

CREATE TABLE `jean_dev` (
  `ID` int NOT NULL,
  `Nom` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jean_dev`
--

INSERT INTO `jean_dev` (`ID`, `Nom`) VALUES
(1, 'ubisoft'),
(2, 'electronic_arts'),
(3, 'activision');

-- --------------------------------------------------------

--
-- Table structure for table `jeu`
--

CREATE TABLE `jeu` (
  `id` int NOT NULL,
  `label` varchar(320) NOT NULL,
  `content` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jeu`
--

INSERT INTO `jeu` (`id`, `label`, `content`) VALUES
(1, 'GTA 6', 'blah blabh\r\n');

-- --------------------------------------------------------

--
-- Table structure for table `languages`
--

CREATE TABLE `languages` (
  `id_langues` int NOT NULL,
  `nom_langues` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `languages`
--

INSERT INTO `languages` (`id_langues`, `nom_langues`) VALUES
(1, 'Français'),
(2, 'Anglais'),
(3, 'Espagnol');

-- --------------------------------------------------------

--
-- Table structure for table `languages_games`
--

CREATE TABLE `languages_games` (
  `id_jeu` int DEFAULT NULL,
  `id_langues` int DEFAULT NULL,
  `type_langue` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `languages_games`
--

INSERT INTO `languages_games` (`id_jeu`, `id_langues`, `type_langue`) VALUES
(1, 1, 'interface'),
(1, 1, 'Soustitre'),
(1, 2, 'Interface'),
(1, 2, 'Voix'),
(1, 2, 'Soustitres'),
(1, 3, 'Interface'),
(1, 3, 'Soustitres'),
(2, 1, 'Interface'),
(2, 1, 'Soustitres'),
(2, 1, 'Voix'),
(2, 2, 'Interface'),
(2, 2, 'Soustitres'),
(2, 2, 'Voix'),
(2, 3, 'Soustitres'),
(2, 3, 'Interface');

-- --------------------------------------------------------

--
-- Table structure for table `Liens`
--

CREATE TABLE `Liens` (
  `VisitTheWebsite` varchar(500) DEFAULT NULL,
  `X` varchar(500) DEFAULT NULL,
  `Discord` varchar(500) DEFAULT NULL,
  `Instagram` varchar(500) DEFAULT NULL,
  `Bluesky` varchar(500) DEFAULT NULL,
  `Reddit` varchar(500) DEFAULT NULL,
  `Youtube` varchar(500) DEFAULT NULL,
  `ViewUpdateHistory` varchar(500) DEFAULT NULL,
  `RelatedNews` varchar(500) DEFAULT NULL,
  `ViewDiscussions` varchar(500) DEFAULT NULL,
  `FindCommunityGroups` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Liens`
--

INSERT INTO `Liens` (`VisitTheWebsite`, `X`, `Discord`, `Instagram`, `Bluesky`, `Reddit`, `Youtube`, `ViewUpdateHistory`, `RelatedNews`, `ViewDiscussions`, `FindCommunityGroups`) VALUES
('https://www.ubisoft.com/fr-fr/games/rayman-legends-retold', 'https://x.com/RaymanGame', 'https://discord.com/invite/rayman?proof=61f8f3922a5289d4', 'https://www.instagram.com/rayman_game/', 'https://bsky.app/profile/rayman.ubisoft.com', 'https://www.reddit.com/r/Rayman/', 'https://www.youtube.com/@Ubisoft', 'https://store.steampowered.com/news/app/4084710?updates=true', 'https://store.steampowered.com/news/app/4084710', 'https://steamcommunity.com/app/4084710/discussions/', 'https://steamcommunity.com/search/groups/?text=Rayman%20Legends%20Retold');

-- --------------------------------------------------------

--
-- Table structure for table `mati_developer`
--

CREATE TABLE `mati_developer` (
  `id` int NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `mati_developer`
--

INSERT INTO `mati_developer` (`id`, `name`) VALUES
(1, 'CD PROJEKT RED'),
(2, 'Techland Publishing'),
(3, 'Bloober Team SA '),
(4, 'Rockstar Games '),
(5, 'Capcom ');

-- --------------------------------------------------------

--
-- Table structure for table `mati_jeu_dev`
--

CREATE TABLE `mati_jeu_dev` (
  `jeu_id` int NOT NULL,
  `developpeur_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `review`
--

CREATE TABLE `review` (
  `id` int NOT NULL,
  `content` text NOT NULL,
  `date_publication` date NOT NULL,
  `title` varchar(20) NOT NULL,
  `user_name` varchar(100) NOT NULL,
  `recommended` tinyint(1) NOT NULL,
  `hours_palyed` decimal(10,0) NOT NULL,
  `date_update` date NOT NULL,
  `game_id` int NOT NULL,
  `total_review` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Youssef_developpeur`
--

CREATE TABLE `Youssef_developpeur` (
  `Id` int NOT NULL,
  `Nom` varchar(255) NOT NULL,
  `Evaluation` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Abdel_jeux`
--
ALTER TABLE `Abdel_jeux`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Abdel_éditeurr`
--
ALTER TABLE `Abdel_éditeurr`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Alex_anonce`
--
ALTER TABLE `Alex_anonce`
  ADD PRIMARY KEY (`anonce_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`categoryid`);

--
-- Indexes for table `Franchise`
--
ALTER TABLE `Franchise`
  ADD PRIMARY KEY (`Label`,`Jeux-id`);

--
-- Indexes for table `jean_dev`
--
ALTER TABLE `jean_dev`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `jeu`
--
ALTER TABLE `jeu`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mati_developer`
--
ALTER TABLE `mati_developer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `review`
--
ALTER TABLE `review`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `jeu`
--
ALTER TABLE `jeu`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `review`
--
ALTER TABLE `review`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
