# Pinterest et Steam · Les 21 requêtes du matin

Sur Pinterest, Sam (11) travaille avec Léa (12). Leurs épingles A et B portent respectivement les numéros 101 et 102, puis 201 et 202. Sur Steam, le compte importé `sam` (1) a créé les sept fiches du catalogue. Dans l’exemple, Noé (11) choisit *Orin méje* (1) et tire le rôle `dev`. Léa (12) choisit *Tadı damağımda* (4). Leurs nouveaux jeux B reçoivent les numéros 102 et 202. La question à déplacer porte le numéro 301. En classe, reprendre les numéros réellement lus.

| Étape | Pinterest · X75 A | Steam · X75 B |
|---|---|---|
| 1 | ``SELECT id, nickname FROM `user` WHERE nickname = 'sam';`` | ``SELECT id, nickname FROM `user` WHERE id = 11;`` |
| 2 | ``SELECT id, label FROM board WHERE creator_id = 11;`` | ``SELECT id, title, description FROM `game` WHERE creator_id = 1 ORDER BY title;`` |
| 3 | ``SELECT id, nickname FROM `user` WHERE nickname = 'lea';`` | ``SELECT id, nickname FROM `user` WHERE id = 12;`` |
| 4 | ``SELECT id, label FROM board WHERE creator_id = 12;`` | ``SELECT id, title, description FROM `game` WHERE id = 4;`` |
| 5 | ``INSERT INTO pin (label, img_src, creator_id) VALUES ('A', 'a.jpg', 11);`` | ``INSERT INTO `collaboration` (game_id, user_id, `role`) VALUES (1, 11, 'dev'), (4, 11, 'edit');`` |
| 6 | ``INSERT INTO pin (label, img_src, creator_id) VALUES ('B', 'b.jpg', 11);`` | ``INSERT INTO `game` (title, description, creator_id) VALUES ('Les îles', 'Un jeu de navigation.', 11);`` |
| 7 | ``SELECT id, label, img_src, creator_id FROM pin WHERE creator_id = 11;`` | ``SELECT id, title, description FROM `game` WHERE creator_id = 11;`` |
| 8 | ``UPDATE pin SET img_src = 'b2.jpg' WHERE id = 102;`` | ``UPDATE `game` SET description = 'Explorez trois archipels.' WHERE id = 102;`` |
| 9 | ``SELECT id, label, img_src, creator_id FROM pin WHERE creator_id = 11;`` | ``SELECT id, title, description FROM `game` WHERE id IN (1, 102);`` |
| 10 | ``SELECT id, label, creator_id FROM pin WHERE creator_id = 12;`` | ``SELECT id, title, description FROM `game` WHERE creator_id = 12;`` |
| 11 | ``INSERT INTO `like` (user_id, pin_id) VALUES (11, 201);`` | ``INSERT INTO `like` (user_id, game_id) VALUES (11, 4);`` |
| 12 | ``INSERT INTO `comment` (label, user_id, pin_id) VALUES ('Quelle est la date de sortie ?', 11, 201);`` | ``INSERT INTO `comment` (label, user_id, game_id) VALUES ('Qui faut-il interroger sur le pont du ferry ?', 11, 4);`` |
| 13 | ``SELECT id, label, user_id FROM `comment` WHERE pin_id = 101;`` | ``SELECT id, label, user_id FROM `comment` WHERE game_id = 1 AND user_id = 12;`` |
| 14 | ``INSERT INTO `comment` (label, user_id, pin_id) VALUES ('Le 18 décembre.', 11, 101);`` | ``INSERT INTO `comment` (label, user_id, game_id) VALUES ('La voix se rapproche sur la bande suivante.', 11, 1);`` |
| 15 | ``SELECT id, label, user_id FROM `comment` WHERE pin_id = 201;`` | ``SELECT id, label, user_id FROM `comment` WHERE game_id = 4 AND user_id = 12;`` |
| 16 | ``INSERT INTO `comment` (label, user_id, pin_id) VALUES ('Merci.', 11, 201);`` | ``INSERT INTO `comment` (label, user_id, game_id) VALUES ('Merci.', 11, 4);`` |
| 17 | ``INSERT INTO `comment` (label, user_id, pin_id) VALUES ('Une démo est-elle prévue ?', 11, 201);`` | ``INSERT INTO `comment` (label, user_id, game_id) VALUES ('Une démo est-elle prévue ?', 11, 4);`` |
| 18 | ``SELECT id FROM `comment` WHERE label = 'Une démo est-elle prévue ?' AND user_id = 11 AND pin_id = 201;`` | ``SELECT id FROM `comment` WHERE label = 'Une démo est-elle prévue ?' AND user_id = 11 AND game_id = 4;`` |
| 19 | ``UPDATE `comment` SET pin_id = 202 WHERE id = 301;`` | ``UPDATE `comment` SET game_id = 202 WHERE id = 301;`` |
| 20 | ``SELECT id, label, user_id FROM `comment` WHERE pin_id = 201 ORDER BY created_on, id;`` | ``SELECT id, label, user_id FROM `comment` WHERE game_id = 4 AND user_id IN (11, 12) ORDER BY created_on, id;`` |
| 21 | ``SELECT id, label, user_id FROM `comment` WHERE pin_id = 202 ORDER BY created_on, id;`` | ``SELECT id, label, user_id FROM `comment` WHERE game_id = 202 AND user_id IN (11, 12) ORDER BY created_on, id;`` |

## Conduite du matin du 15 décembre

- **Repartir du MCD du 8 décembre.** Après l’import, montrer le compte sam et ses sept jeux. Dans la structure de `collaboration`, faire placer les rôles d’un studio qui développe *Orin méje* et édite *Ngā matapihi*. Faire distinguer le créateur d’une fiche du compte qui y collabore.
- **Distinguer A et B.** Chaque élève choisit un jeu A parmi les sept fiches de sam et crée un jeu B. Demander deux choix A différents dans chaque binôme. Plusieurs binômes peuvent choisir les mêmes jeux.
- **Prévoir 1 h 15 à 1 h 30 pour les 21 requêtes individuelles.** Ce temps commence après l’import commun et la création des comptes. Réserver du temps après l’exercice pour reprendre les écarts et entendre chaque élève expliquer un résultat.
- **Coordonner les lectures du binôme.** À l’étape 10, attendre que le partenaire ait créé B. Aux étapes 13 et 15, attendre sa question puis sa réponse. Si la ligne attendue manque, confirmer l’écriture avec le partenaire et relancer uniquement le `SELECT` concerné.
- **Relire les deux associations.** À l’étape 5, Noé retrouve deux participations pour le compte 11, `dev` sur le jeu 1 et `edit` sur le jeu 4. Après l’étape 11, faire retrouver le couple compte 11 et jeu 4 dans `collaboration` puis dans `like`. Faire expliquer ce que signifie chaque ligne.
- **Vérification individuelle avant la pause de midi.** Sous le jeu A du partenaire, l’élève montre sa question, la réponse du partenaire et son remerciement, dans cet ordre. Sous B, il retrouve seulement sa seconde question et reconnaît le numéro relevé à l’étape 18. Lui faire nommer le champ modifié (`comment.game_id`) et montrer les valeurs conservées (`comment.id` et `comment.user_id`).
