-- Steam · 15 décembre après-midi · Enregistrez votre copie sous requetes_steam.sql.
-- Collez ici les sept lignes remplies ce matin.
-- id_sam =
-- mon_id =
-- id_mon_jeu_a =
-- id_partenaire =
-- id_jeu_a_partenaire =
-- id_mon_jeu_b =
-- id_jeu_b_partenaire =

-- Réponse du partenaire et question déplacée
-- Reprenez les SELECT des étapes 20 et 21 du matin.

-- Auteur de la réponse
-- Reprenez le SELECT de l’étape 3 avec le user_id lu à côté de la réponse.

-- Créateurs des jeux A et B
-- Reprenez le SELECT de l’étape 9 en affichant id, title et creator_id.
-- Utilisez ensuite la recherche de compte pour chacun des deux creator_id.

-- Rôle sur le jeu aimé
-- Utilisez mon_id dans les deux lectures. Retrouvez le game_id de la première
-- dans le résultat de la seconde pour lire le rôle sur ce jeu.
SELECT game_id FROM `like` WHERE user_id = ...;

SELECT game_id, `role` FROM `collaboration` WHERE user_id = ...;

-- Intervention 1 · Les six jeux
-- Reprenez la lecture des créateurs dans game avec les six numéros du tableau.

-- Compte du créateur de la troisième fiche ajoutée
SELECT id, nickname FROM `user` WHERE id = ...;
-- lignes_avant_creation_du_compte =

-- Intervention 2 · Relancez le SELECT précédent et comparez avec votre relevé.
-- Vérifiez le numéro de créateur en relisant la fiche du jeu.

-- Intervention 3 · Indiquez le numéro du jeu B annoncé au tableau.
SELECT user_id, game_id FROM `like` WHERE game_id = ...;
-- lignes_avant_la_mention =

-- Après le signal, relancez la même lecture. Reprenez la recherche de compte
-- avec le user_id de la nouvelle mention pour retrouver le pseudo.
