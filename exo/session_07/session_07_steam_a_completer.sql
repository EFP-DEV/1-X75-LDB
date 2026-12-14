-- Steam · 15 décembre au matin · Enregistrez votre copie sous session_07_steam.sql.
-- Complétez les lignes « nom = valeur » au fil des étapes. Elles servent de notes.
-- Dans vos requêtes, tapez les valeurs que vous avez relevées.
-- A est le jeu choisi dans le catalogue de sam. B est le jeu créé par l’élève.
-- Après chaque requête, notez le nombre de lignes indiqué par phpMyAdmin,
-- y compris zéro. Le champ à remplir se trouve juste sous la requête.

-- mon_role_sur_mon_jeu_a =         (tirage au sort)

-- Gardez ces sept lignes ensemble pour les copier dans le fichier de l’après-midi.
-- id_sam =                         (vérification de l’import)
-- mon_id =                         (création de mon compte)
-- id_mon_jeu_a =                   (étape 2)
-- id_partenaire =                  (étape 3)
-- id_jeu_a_partenaire =            (étape 4)
-- id_mon_jeu_b =                   (étape 7)
-- id_jeu_b_partenaire =            (étape 10)

-- Création du compte · Adaptez les valeurs, puis envoyez ces deux requêtes
-- ensemble, une seule fois. Reportez le résultat dans mon_id ci-dessus.
-- insert-user
INSERT INTO `user` (full_name, nickname, email, password)
VALUES ('Votre studio', 'votre_pseudo', 'votre_pseudo@example.org', '!');
-- lignes_inserees =

-- select-new-user-id
SELECT LAST_INSERT_ID() AS mon_id;
-- lignes_retournees =

-- Étapes 1 à 21 · Complétez la requête sous chaque repère, puis envoyez-la seule.
-- Dans les deux modèles ci-dessous, remplacez les points de suspension.

-- select-user-id
SELECT id, nickname FROM `user` WHERE id = ...;
-- lignes_retournees =

-- select-game-id
SELECT id, title, description, img_src FROM `game` WHERE creator_id = ... ORDER BY title;
-- lignes_retournees =
-- image_mon_jeu_a_avant =

-- select-partner-user-id

-- lignes_retournees =
-- pseudo_partenaire =

-- select-partner-game-id

-- lignes_retournees =
-- titre_jeu_a_partenaire =
-- detail_pour_ma_question =

-- insert-collaboration

-- lignes_inserees =

-- insert-game-b

-- lignes_inserees =

-- select-game-b

-- lignes_retournees =

-- update-game-b-image

-- lignes_modifiees =

-- select-games-after-update

-- lignes_retournees =

-- select-partner-game-b

-- lignes_retournees =

-- insert-like

-- lignes_inserees =

-- insert-question

-- lignes_inserees =

-- select-received-question

-- lignes_retournees =

-- insert-answer

-- lignes_inserees =

-- select-partner-answer

-- lignes_retournees =

-- insert-thanks

-- lignes_inserees =

-- insert-question-to-move

-- lignes_inserees =

-- select-question-id

-- lignes_retournees =
-- id_question_a_deplacer =

-- update-question-game

-- lignes_modifiees =

-- select-partner-game-a-comments

-- lignes_retournees =
-- reponse_du_partenaire =          (texte à retrouver avec son pseudo cet après-midi)

-- select-partner-game-b-comments

-- lignes_retournees =
