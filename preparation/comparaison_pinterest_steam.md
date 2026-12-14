# Pinterest et Steam · Les 21 requêtes communes

Les deux insertions de mise en place pour Steam précèdent cette séquence. Les numéros ci-dessous illustrent le travail de Sam (11) avec Léa (12). Le jeu de Sam porte le numéro 41. Les publications A et B de Sam portent les numéros 101 et 102, celles de Léa les numéros 201 et 202. La seconde question de Sam reçoit le numéro 301. En classe, reprendre les numéros réellement obtenus.

| Étape | Pinterest · X75 A | Steam · X75 B |
|---|---|---|
| 1 | ``SELECT id, nickname FROM `user` WHERE nickname = 'sam';`` | ``SELECT id, nickname FROM `user` WHERE nickname = 'sam';`` |
| 2 | ``SELECT id, label FROM board WHERE creator_id = 11;`` | ``SELECT id, title FROM games WHERE creator_id = 11;`` |
| 3 | ``SELECT id, nickname FROM `user` WHERE nickname = 'lea';`` | ``SELECT id, nickname FROM `user` WHERE nickname = 'lea';`` |
| 4 | ``SELECT id, label FROM board WHERE creator_id = 12;`` | ``SELECT id, title FROM games WHERE creator_id = 12;`` |
| 5 | ``INSERT INTO pin (label, img_src, creator_id) VALUES ('A', 'a.jpg', 11);`` | ``INSERT INTO events (title, image, user_id, game_id) VALUES ('A', 'a.jpg', 11, 41);`` |
| 6 | ``INSERT INTO pin (label, img_src, creator_id) VALUES ('B', 'b.jpg', 11);`` | ``INSERT INTO events (title, image, user_id, game_id) VALUES ('B', 'b.jpg', 11, 41);`` |
| 7 | ``SELECT id, label, img_src, creator_id FROM pin WHERE creator_id = 11;`` | ``SELECT post_id, title, image, user_id FROM events WHERE user_id = 11;`` |
| 8 | ``UPDATE pin SET img_src = 'b2.jpg' WHERE id = 102;`` | ``UPDATE events SET image = 'b2.jpg' WHERE post_id = 102;`` |
| 9 | ``SELECT id, label, img_src, creator_id FROM pin WHERE creator_id = 11;`` | ``SELECT post_id, title, image, user_id FROM events WHERE user_id = 11;`` |
| 10 | ``SELECT id, label, creator_id FROM pin WHERE creator_id = 12;`` | ``SELECT post_id, title, user_id FROM events WHERE user_id = 12;`` |
| 11 | ``INSERT INTO `like` (user_id, pin_id) VALUES (11, 201);`` | ``INSERT INTO `like` (user_id, post_id) VALUES (11, 201);`` |
| 12 | ``INSERT INTO `comment` (label, user_id, pin_id) VALUES ('Quelle est la date de sortie ?', 11, 201);`` | ``INSERT INTO `comment` (label, user_id, post_id) VALUES ('Quelle est la date de sortie ?', 11, 201);`` |
| 13 | ``SELECT id, label, user_id FROM `comment` WHERE pin_id = 101;`` | ``SELECT id, label, user_id FROM `comment` WHERE post_id = 101;`` |
| 14 | ``INSERT INTO `comment` (label, user_id, pin_id) VALUES ('Le 18 décembre.', 11, 101);`` | ``INSERT INTO `comment` (label, user_id, post_id) VALUES ('Le 18 décembre.', 11, 101);`` |
| 15 | ``SELECT id, label, user_id FROM `comment` WHERE pin_id = 201;`` | ``SELECT id, label, user_id FROM `comment` WHERE post_id = 201;`` |
| 16 | ``INSERT INTO `comment` (label, user_id, pin_id) VALUES ('Merci.', 11, 201);`` | ``INSERT INTO `comment` (label, user_id, post_id) VALUES ('Merci.', 11, 201);`` |
| 17 | ``INSERT INTO `comment` (label, user_id, pin_id) VALUES ('Une démo est-elle prévue ?', 11, 201);`` | ``INSERT INTO `comment` (label, user_id, post_id) VALUES ('Une démo est-elle prévue ?', 11, 201);`` |
| 18 | ``SELECT id FROM `comment` WHERE label = 'Une démo est-elle prévue ?' AND user_id = 11 AND pin_id = 201;`` | ``SELECT id FROM `comment` WHERE label = 'Une démo est-elle prévue ?' AND user_id = 11 AND post_id = 201;`` |
| 19 | ``UPDATE `comment` SET pin_id = 202 WHERE id = 301;`` | ``UPDATE `comment` SET post_id = 202 WHERE id = 301;`` |
| 20 | ``SELECT id, label, user_id FROM `comment` WHERE pin_id = 201 ORDER BY created_on, id;`` | ``SELECT id, label, user_id FROM `comment` WHERE post_id = 201 ORDER BY created_on, id;`` |
| 21 | ``SELECT id, label, user_id FROM `comment` WHERE pin_id = 202 ORDER BY created_on, id;`` | ``SELECT id, label, user_id FROM `comment` WHERE post_id = 202 ORDER BY created_on, id;`` |
