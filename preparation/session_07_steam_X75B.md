# X75 B · Steam · Conduite du 15 décembre après-midi

Le matin, vérifier la progression avec le [comparatif des 21 requêtes SQL](comparaison_pinterest_steam.md). L’après-midi, consacrer les deux premières heures aux cinq mini-MCD et aux cinq jointures, puis deux heures au travail individuel après les trois interventions. [Consignes élèves](../session_07_steam_X75B.md)

## Préparer le tableau

Choisir un binôme ayant terminé. Relever le numéro de sam, ceux des deux élèves, les numéros des deux jeux A choisis dans le catalogue et ceux des deux jeux B créés en classe. Pour le lot de six fiches, retenir les deux A et le B du partenaire. Pour les lectures de commentaires, filtrer sur les deux auteurs du binôme et reprendre l’ordre du matin.

## Démonstration · Cinq requêtes dans l’ordre de Pinterest

Réunir les cinq mini-MCD du matin. Faire placer `role` sur `Collaboration` et retrouver les deux jeux auxquels un élève collabore. Dans les modèles ci-dessous, remplacer les noms commençant par `id_` par les identifiants relevés. Faire annoncer le résultat avant chaque jointure.

```sql
SELECT g.title, u.nickname
FROM `game` AS g JOIN `user` AS u ON u.id = g.creator_id
WHERE g.id IN (id_mon_jeu_a, id_mon_jeu_b);

SELECT c.label, u.nickname
FROM `comment` AS c JOIN `user` AS u ON u.id = c.user_id
WHERE c.game_id = id_jeu_a_partenaire AND c.user_id IN (id_moi, id_partenaire)
ORDER BY c.created_on, c.id;

SELECT g.title, p.`role`
FROM `like` AS l JOIN `game` AS g ON g.id = l.game_id
JOIN `collaboration` AS p ON p.user_id = l.user_id AND p.game_id = l.game_id
WHERE l.user_id = id_moi;

SELECT g.title, c.label, u.nickname
FROM `like` AS l
JOIN `game` AS g ON g.id = l.game_id
JOIN `comment` AS c ON c.game_id = g.id
JOIN `user` AS u ON u.id = c.user_id
WHERE l.user_id = id_moi
  AND c.user_id IN (id_moi, id_partenaire)
ORDER BY c.created_on, c.id
LIMIT 2;

SELECT g.id, g.title, COUNT(*) AS lignes, COUNT(l.user_id) AS mentions
FROM `game` AS g LEFT JOIN `like` AS l ON l.game_id = g.id
WHERE g.creator_id = id_sam OR g.id = id_jeu_b_partenaire
GROUP BY g.id, g.title
ORDER BY mentions DESC, g.id;
```

Pour la troisième requête, faire prévoir le résultat si on relie `collaboration` par `user_id` seul. Les deux participations de l’élève correspondraient à sa mention. En ajoutant `game_id`, on retrouve uniquement son rôle sur le jeu aimé.

Les sept fiches de sam restent visibles. Le total de leurs mentions correspond au nombre d’élèves ayant réalisé l’étape 11 une fois. Le jeu A du partenaire en reçoit au moins une. Plusieurs binômes peuvent avoir aimé le même jeu. Pour B, la jointure conserve une ligne dont `l.user_id` vaut `NULL`. Les deux comptages donnent respectivement 1 et 0 pour B. Avant la première intervention, indiquer à la classe le nombre d’élèves ayant ajouté leur mention, le numéro du jeu B du binôme de démonstration et son compteur.

## Intervention 1 · Trois fiches de jeu arrivent

Pour simuler les réactions, utiliser dix comptes. Si nécessaire, compléter les comptes fictifs selon le modèle du matin. Choisir ensuite un numéro de compte positif libre, appelé U, supérieur aux numéros présents dans `user.id` et `game.creator_id`. Le réserver pour la deuxième intervention.

Dans le script, remplacer `id_partenaire`, `id_mon_jeu_a` et `id_U`. Relever les trois numéros de jeu retournés et les ajouter au tableau. Le premier nouveau jeu reprend le titre du jeu A du premier élève. Pour le troisième, donner à la classe le titre fourni en entier.

```sql
INSERT INTO `game` (title, creator_id)
SELECT title, id_partenaire FROM `game` WHERE id = id_mon_jeu_a;
SELECT LAST_INSERT_ID() AS jeu_1;

INSERT INTO `game` (title, creator_id) VALUES ('', id_partenaire);
SELECT LAST_INSERT_ID() AS jeu_2;

INSERT INTO `game` (title, creator_id)
VALUES (LEFT('Les Cartographes des îles oubliées', 22), id_U);
SELECT LAST_INSERT_ID() AS jeu_3;
```

Remplacer `jeu_1`, `jeu_2` et `jeu_3` ci-dessous par les numéros obtenus. Chaque ligne de `like` relie directement un compte au jeu qu’il aime.

```sql
INSERT INTO `like` (user_id, game_id)
SELECT id, jeu_1 FROM `user` ORDER BY id LIMIT 2;

INSERT INTO `like` (user_id, game_id)
SELECT id, jeu_2 FROM `user` ORDER BY id LIMIT 9;

INSERT INTO `like` (user_id, game_id)
SELECT id, jeu_3 FROM `user` ORDER BY id LIMIT 10;
```

- **Deux titres identiques.** Comparer les numéros des jeux qui portent le titre du premier élève. `game.id` permet de cibler une seule fiche.
- **Un titre vide.** Sur le deuxième jeu, `title IS NULL` est faux et `CHAR_LENGTH(title)` vaut zéro. Si un titre lisible est obligatoire, discuter la règle `CHAR_LENGTH(TRIM(title)) > 0`.
- **Un titre coupé.** La colonne accepte 320 caractères. Ici `LEFT(..., 22)` a tronqué le titre avant son enregistrement. Faire localiser la perte et demander où retrouver le titre entier.
- **Un classement.** Le tri numérique des trois totaux donne 10, 9, 2. Le tri textuel décroissant donne 9, 2, 10. Faire justifier le type retenu à partir de ces valeurs.

**La fiche dont le créateur manque.** La lecture directe de `game` retrouve les six fiches. La jointure interne avec `user` en retrouve cinq. Remplacer `six_id_de_jeu` par les six numéros séparés par des virgules.

```sql
SELECT g.id, g.creator_id AS createur_annonce, u.id AS compte_trouve
FROM `game` AS g
LEFT JOIN `user` AS u ON u.id = g.creator_id
WHERE g.id IN (six_id_de_jeu) AND u.id IS NULL;
```

La requête retrouve le troisième nouveau jeu, avec U dans `createur_annonce` et `NULL` dans `compte_trouve`. Faire noter ces deux valeurs au tableau pour les comparer après la création du compte U.

## Intervention 2 · Le compte du créateur arrive

```sql
INSERT INTO `user` (id, nickname, email, password)
VALUES (id_U, 'atelier_nord', 'atelier_nord@example.org', '!');
```

Faire relancer la jointure. Elle retrouve les six jeux. Le regroupement donne deux fiches pour sam (les deux A), trois pour le partenaire (son B et les deux premières fiches ajoutées) et une pour le nouveau compte.

## Intervention 3 · Une personne aime le jeu B du partenaire

```sql
INSERT INTO `like` (user_id, game_id)
VALUES (id_utilisateur, id_jeu_b_partenaire);
```

Reprendre la cinquième requête avec le numéro du jeu B de démonstration relevé au départ. Faire comparer les deux comptages de mentions pour ce jeu. B passe de zéro à une mention. Joindre `like` à `user` pour lire le pseudo et à `game` pour afficher le titre.
