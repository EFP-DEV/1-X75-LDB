-- Séance 6 — Structure de la base Pinterest du groupe X75 A, le 10 décembre 2026.
-- Pour repérer vos identifiants, consultez les lignes déjà saisies dans la base de classe.

-- Un tableau. Repérez son nom (label) et le numéro de la personne qui l’a créé.
CREATE TABLE board (
  id int UNSIGNED NOT NULL,
  label varchar(50) NOT NULL,
  description varchar(1000) NOT NULL,
  public tinyint(1) NOT NULL DEFAULT '0',
  creator_id int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Un commentaire. Où sont enregistrés son texte, son auteur et l’épingle commentée ?
-- Pour relire un échange dans l’ordre, triez par created_on puis par id.
CREATE TABLE `comment` (
  id int UNSIGNED NOT NULL,
  label varchar(255) NOT NULL,
  user_id int UNSIGNED NOT NULL,
  created_on timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  pin_id int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Une mention « J’aime ». Quels numéros indiquent qui a aimé quelle épingle ?
-- Dans vos requêtes, écrivez `like` entre accents graves.
CREATE TABLE `like` (
  id int UNSIGNED NOT NULL,
  user_id int UNSIGNED NOT NULL,
  pin_id int UNSIGNED NOT NULL,
  created_on timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Une épingle. Pour en publier une, repérez le titre, la source de l’image et le créateur.
CREATE TABLE pin (
  id int UNSIGNED NOT NULL,
  label varchar(255) NOT NULL,
  img_src varchar(255) NOT NULL,
  creator_id int UNSIGNED NOT NULL,
  created_on timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  public tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Un utilisateur. Pour retrouver votre numéro, cherchez votre pseudo dans nickname.
CREATE TABLE `user` (
  id int NOT NULL,
  nickname varchar(50) NOT NULL,
  full_name varchar(320) DEFAULT NULL,
  email varchar(255) NOT NULL,
  password varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dans les cinq tables ci-dessus, id est la clé primaire qui identifie une ligne.
ALTER TABLE board
  ADD PRIMARY KEY (id);

ALTER TABLE `comment`
  ADD PRIMARY KEY (id);

ALTER TABLE `like`
  ADD PRIMARY KEY (id);

ALTER TABLE pin
  ADD PRIMARY KEY (id);

ALTER TABLE `user`
  ADD PRIMARY KEY (id);

-- AUTO_INCREMENT permet à MySQL d’attribuer un id lors de l’insertion.
ALTER TABLE board
  MODIFY id int UNSIGNED NOT NULL AUTO_INCREMENT;

ALTER TABLE `comment`
  MODIFY id int UNSIGNED NOT NULL AUTO_INCREMENT;

ALTER TABLE `like`
  MODIFY id int UNSIGNED NOT NULL AUTO_INCREMENT;

ALTER TABLE pin
  MODIFY id int UNSIGNED NOT NULL AUTO_INCREMENT;

ALTER TABLE `user`
  MODIFY id int NOT NULL AUTO_INCREMENT;

-- Chaque ligne associe un tableau à un utilisateur qui y collabore.
CREATE TABLE board_user (
  board_id int UNSIGNED NOT NULL,
  user_id int NOT NULL,
  PRIMARY KEY (board_id, user_id),
  FOREIGN KEY (board_id) REFERENCES board (id),
  FOREIGN KEY (user_id) REFERENCES `user` (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
