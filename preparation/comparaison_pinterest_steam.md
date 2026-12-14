# Pinterest et Steam · Les 21 requêtes du matin

Sam (11) travaille avec Léa (12). Sur Steam, chacun a déjà créé son compte et son jeu A, puis inscrit sa participation à ce jeu avec le rôle tiré au sort. Sam a tiré `dev`. Les jeux A et B de Sam portent les numéros 101 et 102, ceux de Léa les numéros 201 et 202. Sur Pinterest, ces quatre numéros désignent les épingles. La seconde question de Sam reçoit le numéro 301. En classe, reprendre les numéros réellement obtenus.

| Étape | Pinterest · X75 A | Steam · X75 B |
|---|---|---|
| 1 | ``SELECT id, nickname FROM `user` WHERE nickname = 'sam';`` | ``SELECT id, nickname FROM `user` WHERE id = 11;`` |
| 2 | ``SELECT id, label FROM board WHERE creator_id = 11;`` | ``SELECT id, title FROM `game` WHERE creator_id = 11;`` |
| 3 | ``SELECT id, nickname FROM `user` WHERE nickname = 'lea';`` | ``SELECT id, nickname FROM `user` WHERE id = 12;`` |
| 4 | ``SELECT id, label FROM board WHERE creator_id = 12;`` | ``SELECT id, title FROM `game` WHERE creator_id = 12;`` |
| 5 | ``INSERT INTO pin (label, img_src, creator_id) VALUES ('A', 'a.jpg', 11);`` | ``INSERT INTO `collaboration` (game_id, user_id, `role`) VALUES (201, 11, 'edit');`` |
| 6 | ``INSERT INTO pin (label, img_src, creator_id) VALUES ('B', 'b.jpg', 11);`` | ``INSERT INTO `game` (title, description, creator_id) VALUES ('Les îles', 'Un jeu de navigation.', 11);`` |
| 7 | ``SELECT id, label, img_src, creator_id FROM pin WHERE creator_id = 11;`` | ``SELECT id, title, description FROM `game` WHERE creator_id = 11;`` |
| 8 | ``UPDATE pin SET img_src = 'b2.jpg' WHERE id = 102;`` | ``UPDATE `game` SET description = 'Explorez trois archipels.' WHERE id = 102;`` |
| 9 | ``SELECT id, label, img_src, creator_id FROM pin WHERE creator_id = 11;`` | ``SELECT id, title, description FROM `game` WHERE creator_id = 11;`` |
| 10 | ``SELECT id, label, creator_id FROM pin WHERE creator_id = 12;`` | ``SELECT id, title, creator_id FROM `game` WHERE creator_id = 12;`` |
| 11 | ``INSERT INTO `like` (user_id, pin_id) VALUES (11, 201);`` | ``INSERT INTO `like` (user_id, game_id) VALUES (11, 201);`` |
| 12 | ``INSERT INTO `comment` (label, user_id, pin_id) VALUES ('Quelle est la date de sortie ?', 11, 201);`` | ``INSERT INTO `comment` (label, user_id, game_id) VALUES ('Quelle est la date de sortie ?', 11, 201);`` |
| 13 | ``SELECT id, label, user_id FROM `comment` WHERE pin_id = 101;`` | ``SELECT id, label, user_id FROM `comment` WHERE game_id = 101;`` |
| 14 | ``INSERT INTO `comment` (label, user_id, pin_id) VALUES ('Le 18 décembre.', 11, 101);`` | ``INSERT INTO `comment` (label, user_id, game_id) VALUES ('Le 18 décembre.', 11, 101);`` |
| 15 | ``SELECT id, label, user_id FROM `comment` WHERE pin_id = 201;`` | ``SELECT id, label, user_id FROM `comment` WHERE game_id = 201;`` |
| 16 | ``INSERT INTO `comment` (label, user_id, pin_id) VALUES ('Merci.', 11, 201);`` | ``INSERT INTO `comment` (label, user_id, game_id) VALUES ('Merci.', 11, 201);`` |
| 17 | ``INSERT INTO `comment` (label, user_id, pin_id) VALUES ('Une démo est-elle prévue ?', 11, 201);`` | ``INSERT INTO `comment` (label, user_id, game_id) VALUES ('Une démo est-elle prévue ?', 11, 201);`` |
| 18 | ``SELECT id FROM `comment` WHERE label = 'Une démo est-elle prévue ?' AND user_id = 11 AND pin_id = 201;`` | ``SELECT id FROM `comment` WHERE label = 'Une démo est-elle prévue ?' AND user_id = 11 AND game_id = 201;`` |
| 19 | ``UPDATE `comment` SET pin_id = 202 WHERE id = 301;`` | ``UPDATE `comment` SET game_id = 202 WHERE id = 301;`` |
| 20 | ``SELECT id, label, user_id FROM `comment` WHERE pin_id = 201 ORDER BY created_on, id;`` | ``SELECT id, label, user_id FROM `comment` WHERE game_id = 201 ORDER BY created_on, id;`` |
| 21 | ``SELECT id, label, user_id FROM `comment` WHERE pin_id = 202 ORDER BY created_on, id;`` | ``SELECT id, label, user_id FROM `comment` WHERE game_id = 202 ORDER BY created_on, id;`` |

## Conduite du matin du 15 décembre

- **Repartir du MCD du 8 décembre.** Dans l’exemple du tableau, Sam (11) a créé le jeu 41 et Léa (12) y collabore. Faire placer 11 dans `game.creator_id`, puis 41 et 12 dans la ligne de `collaboration`. Demander où retrouver le créateur du jeu après l’inscription de Léa.
- **Démonstration avant le tirage.** Après la discussion sur le studio qui développe un jeu et en édite un autre, modifier en direct la base de classe encore vide. Ajouter à `collaboration` la colonne `role` avec la définition `ENUM('dev', 'edit') NOT NULL`, puis supprimer `type` de `user`. Montrer les deux structures dans phpMyAdmin. La classe poursuit sur cette base.
- **Distinguer A et B.** Chaque élève choisit ses titres et note le numéro de son premier jeu avant que le binôme crée ses deuxièmes jeux. A et B indiquent l’ordre de création pour chaque élève. Pour une démonstration ultérieure sur deux titres identiques, reprendre le titre réel d’un jeu du matin.
- **Prévoir 1 h 15 à 1 h 30 pour les 21 requêtes individuelles.** Ce temps commence après l’import commun et la création du compte et du premier jeu de chacun. Réserver du temps après l’exercice pour reprendre les écarts et entendre chaque élève expliquer un résultat.
- **Coordonner les lectures du binôme.** À l’étape 10, attendre que le partenaire ait créé B. Aux étapes 13 et 15, attendre sa question puis sa réponse. Si la ligne attendue manque, confirmer l’écriture avec le partenaire et relancer uniquement le `SELECT` concerné.
- **Relire les deux associations.** À l’étape 5, Sam retrouve deux participations pour le compte 11, `dev` sur le jeu 101 et `edit` sur le jeu 201. Après l’étape 11, faire retrouver le couple compte 11 et jeu 201 dans `collaboration` puis dans `like`. Faire expliquer ce que signifie chaque ligne.
- **Vérification individuelle avant la pause de midi.** Sous le jeu A du partenaire, l’élève montre sa question, la réponse du partenaire et son remerciement, dans cet ordre. Sous B, il retrouve seulement sa seconde question et reconnaît le numéro relevé à l’étape 18. Lui faire nommer le champ modifié (`comment.game_id`) et montrer les valeurs conservées (`comment.id` et `comment.user_id`).
