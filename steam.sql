-- X75 B - Steam lesson schema

-- Avertissement pédagogique — Réservez ce script à une base d’exercice vide.
-- Le reprendre tel quel en production exposerait les comptes et les données à des risques.
-- En l’absence de clés étrangères, un jeu peut référencer un compte inexistant.
-- Fixer creator_id à 1 peut attribuer les jeux à la mauvaise personne dans une base déjà peuplée.
-- Le mot de passe fictif 'motdepasseenclairpasbien' est enregistré en clair dans cet exercice.
-- En production, l’application doit hacher chaque mot de passe et stocker uniquement son empreinte.

SET NAMES utf8mb4;

CREATE TABLE `user` (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nickname VARCHAR(50) NOT NULL,
  full_name VARCHAR(320) NULL,
  email VARCHAR(255) NOT NULL,
  password VARCHAR(255) NOT NULL COMMENT 'Empreinte du mot de passe',

  PRIMARY KEY (id)
) DEFAULT CHARSET=utf8mb4;

CREATE TABLE `game` (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  title VARCHAR(320) NOT NULL,
  description TEXT NULL,
  img_src VARCHAR(255) NULL,
  creator_id INT UNSIGNED NOT NULL COMMENT 'Compte qui a créé le jeu',

  PRIMARY KEY (id)
) DEFAULT CHARSET=utf8mb4;

CREATE TABLE `collaboration` (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  game_id INT UNSIGNED NOT NULL,
  user_id INT UNSIGNED NOT NULL,
  `role` ENUM('dev', 'edit') NOT NULL,

  PRIMARY KEY (id)
) DEFAULT CHARSET=utf8mb4;

CREATE TABLE `like` (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  game_id INT UNSIGNED NOT NULL,
  user_id INT UNSIGNED NOT NULL,
  created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

  PRIMARY KEY (id)
) DEFAULT CHARSET=utf8mb4;

CREATE TABLE `comment` (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  label VARCHAR(255) NOT NULL,
  game_id INT UNSIGNED NOT NULL,
  user_id INT UNSIGNED NOT NULL,
  created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

  PRIMARY KEY (id)
) DEFAULT CHARSET=utf8mb4;

START TRANSACTION;

INSERT INTO `user` (nickname, email, password)
VALUES ('sam', 'sam@example.org', 'motdepasseenclairpasbien');

-- Ces deux lectures affichent leurs résultats sans modifier les données.
-- Relevez l’identifiant attribué lors de l’insertion précédente.
SELECT LAST_INSERT_ID() AS creator_id;

-- Retrouvez sam par son pseudo et vérifiez que les deux identifiants valent 1,
-- le creator_id utilisé pour les sept jeux ci-dessous.
SELECT id, nickname FROM `user` WHERE nickname = 'sam';

-- On attend l’identifiant 1 pour sam, premier compte inséré après la création des tables.
-- Les SELECT permettent de vérifier cette hypothèse à l’écran. Même si la valeur affichée
-- est différente, l’INSERT ci-dessous utilise 1 pour les sept jeux.
INSERT INTO `game` (title, description, img_src, creator_id) VALUES
  ('Orin méje', 'À Lagos, reconstituez une émission de radio à partir de sept bandes de musique de rue. Entre deux morceaux, la voix d’un receveur de bus s’éloigne sur une bande et se rapproche sur la suivante.', 'radio.jpg', 1),
  ('No mesmo embalo', 'Deux équipes de skate échangent leurs films entre São Paulo et Marseille. Ajustez la vitesse et l’angle de chaque figure pour qu’un saut commencé dans une ville se termine dans l’autre.', 'skate.jpg', 1),
  ('織りかけの手紙', 'Entre Kyoto et Glasgow, deux branches d’une famille s’envoient une étoffe inachevée. À chaque tour, prolongez le motif sur l’endroit et tissez une lettre sur l’envers.', 'etoffe.jpg', 1),
  ('Tadı damağımda', 'À bord d’un ferry d’Istanbul, retrouvez à deux la recette du cuisinier parti à la retraite. En cuisine, l’un goûte le bouillon. Sur le pont, l’autre interroge les habitués.', 'ferry.jpg', 1),
  ('Cuando baja el agua', 'Chaque été, les eaux d’un réservoir andin se retirent et découvrent les rues d’un village. Explorez-les à pied et choisissez un lieu à rebâtir sur les hauteurs pour ses anciens habitants.', 'village.jpg', 1),
  ('Nebenan auf Seite B', 'Dans une collection de disques passée de Detroit à Berlin, retrouvez deux soirées où le même morceau a été joué. Superposez les enregistrements et écoutez leur écho pour retracer l’agrandissement du club.', 'disque.jpg', 1),
  ('Ngā matapihi', 'Inclinez un plateau en bois pour guider le dernier tram postal sur les collines de Wellington. À chaque lettre livrée, une fenêtre s’allume et révèle la pente du prochain tronçon.', 'tram.jpg', 1);

COMMIT;
