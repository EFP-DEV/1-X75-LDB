-- Steam · 15 décembre après-midi · Enregistrez votre copie sous requetes_steam.sql.
-- Remplacez les sept lignes ci-dessous en collant le bloc rempli ce matin.
-- A désigne un jeu du catalogue de sam, B un jeu créé en classe.
-- id_sam =
-- mon_id =
-- id_mon_jeu_a =
-- id_partenaire =
-- id_jeu_a_partenaire =
-- id_mon_jeu_b =
-- id_jeu_b_partenaire =

-- Avec le professeur · Écrivez chaque requête sous son repère et envoyez-la
-- seule dans phpMyAdmin. Consignez les résultats demandés dans les commentaires.
-- Après chaque SELECT, notez le nombre de lignes du résultat, y compris zéro.
-- Si vous regroupez par jeu, chaque ligne correspond à un jeu et COUNT donne
-- le total calculé pour ce jeu dans la colonne correspondante.

-- select-game-creators
SELECT g.title, u.nickname
FROM `game` AS g
JOIN `user` AS u ON u.id = g.creator_id
WHERE g.id IN (..., ...);
-- lignes_retournees =

-- select-comment-authors

-- lignes_retournees =

-- select-liked-game-role

-- lignes_retournees =

-- select-first-two-comments

-- lignes_retournees =

-- select-game-like-counts

-- lignes_retournees =
-- COUNT(*) pour le jeu B de mon partenaire =
-- COUNT(l.user_id) pour ce même jeu =
-- somme_des_mentions_des_sept_jeux_de_sam =

-- Jeu B du binôme de démonstration · Relevez ces deux valeurs au tableau.
-- id_jeu_b_demo =
-- mentions_jeu_b_demo_avant =

-- Intervention 1 · Ajoutez les cinq autres numéros du lot.
-- id_jeu_a_premier_eleve_demo =
-- id_jeu_a_partenaire_demo =
-- id_nouveau_jeu_1 =
-- id_nouveau_jeu_2 =
-- id_nouveau_jeu_3 =

-- select-six-games

-- lignes_retournees =

-- select-six-games-inner-join

-- lignes_retournees =
-- id_du_jeu_absent =

-- select-six-games-left-join

-- lignes_retournees =
-- Pour la fiche absente de la jointure précédente, relevez les deux colonnes.
-- game.creator_id avant la création du compte =
-- user.id avant la création du compte =

-- select-new-game-titles

-- lignes_retournees =

-- select-like-counts-numeric

-- lignes_retournees =
-- totaux_dans_l_ordre_numerique =

-- select-like-counts-text

-- lignes_retournees =
-- totaux_dans_l_ordre_textuel =
-- premier_type_suffisant_et_justification =

-- Intervention 2 · Gardez les résultats précédents. Écrivez chaque nouvelle
-- lecture sous son propre repère, même si vous reprenez une requête à l’identique.

-- select-six-games-inner-join-after-account

-- lignes_retournees =
-- pseudo_du_createur =

-- select-new-creator-account

-- lignes_retournees =

-- select-game-counts-by-creator

-- lignes_retournees =
-- somme_des_effectifs =

-- Intervention 3 · Utilisez le jeu B de démonstration indiqué au tableau.

-- select-game-like-counts-after-like

-- lignes_retournees =
-- mentions_jeu_b_demo_apres =

-- select-game-and-like-author

-- lignes_retournees =

-- select-game-and-creator-account

-- lignes_retournees =
-- ce_que_garantit_NOT_NULL =
