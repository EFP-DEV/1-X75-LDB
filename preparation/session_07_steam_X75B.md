# X75 B · Steam · Conduite du 15 décembre après-midi

Le matin, vérifier la progression avec le [comparatif des 21 requêtes SQL](comparaison_pinterest_steam.md). L’après-midi, consacrer les deux premières heures aux cinq mini-MCD et aux cinq jointures, puis deux heures au travail individuel après les trois interventions. [Consignes élèves](../session_07_steam_X75B.md)

## Préparer le tableau

1. Choisir un binôme ayant terminé. Pour les cinq requêtes communes, utiliser le numéro du premier élève, celui de son partenaire et les deux actualités A et B de ce partenaire.
2. Pour les interventions, désigner comme jeux A et B les deux jeux du binôme. Inscrire trois numéros de publication au tableau : une actualité du jeu A et les deux actualités du jeu B. Distinguer les lettres des jeux de celles des actualités. Utiliser des dates du 13 au 15 postérieures aux trois publications retenues pour les nouvelles annonces ; adapter le mois ou l’année des exemples si nécessaire.
3. Choisir un numéro de jeu positif libre, appelé **G**, dans la plage de `INT UNSIGNED`. La lecture ci-dessous propose le numéro suivant en tenant compte des références déjà inscrites dans les tables des jeux et des actualités. Réserver G pour les interventions. Lors de sa création, le nouveau jeu sera appelé **C**. G désigne son numéro.

```sql
SELECT GREATEST(
    COALESCE((SELECT MAX(id) FROM games), 0),
    COALESCE((SELECT MAX(game_id) FROM events), 0)
) + 1 AS numero_propose;
```

Dans tous les extraits, remplacer `id_A`, `id_B` et `id_G` par les entiers relevés. Remplacer `trois_post_id` par les trois numéros du matin séparés par des virgules. Pour `six_post_id`, compléter ensuite cette liste avec les trois numéros relevés après la première intervention.

## Démonstration · Cinq requêtes dans l’ordre de Pinterest

Réunir les cinq traits du matin. Dans les modèles ci-dessous, remplacer les noms commençant par `id_` par les identifiants réellement relevés. Faire annoncer le résultat avant de construire chaque jointure.

```sql
SELECT e.title, u.nickname
FROM events AS e JOIN `user` AS u ON u.id = e.user_id
WHERE e.post_id = id_mon_actualite_a;

SELECT c.label, u.nickname
FROM `comment` AS c JOIN `user` AS u ON u.id = c.user_id
WHERE c.post_id = id_actualite_a_partenaire
ORDER BY c.created_on, c.id;

SELECT e.title
FROM `like` AS l JOIN events AS e ON e.post_id = l.post_id
WHERE l.user_id = id_moi;

SELECT e.title, c.label, u.nickname
FROM `like` AS l
JOIN events AS e ON e.post_id = l.post_id
JOIN `comment` AS c ON c.post_id = e.post_id
JOIN `user` AS u ON u.id = c.user_id
WHERE l.user_id = id_moi
ORDER BY c.created_on, c.id
LIMIT 2;

SELECT e.post_id, e.title, COUNT(*) AS lignes, COUNT(l.user_id) AS mentions
FROM events AS e LEFT JOIN `like` AS l ON l.post_id = e.post_id
WHERE e.user_id = id_partenaire
GROUP BY e.post_id, e.title;
```

Pour la dernière requête, le filtre sur l’auteur sélectionne les deux annonces publiées par ce partenaire. A donne une mention et B zéro. Une ligne conservée par la jointure peut avoir un identifiant de mention absent.

## Intervention 1 · Trois actualités arrivent

Choisir comme auteur un compte distinct des deux membres du binôme pour que leur comptage reste limité aux deux annonces du matin. Remplacer `id_auteur` par son identifiant.

```sql
INSERT INTO events (user_id, game_id, post_type, created_at, title)
VALUES
    (id_auteur, id_B, 'news', '2026-12-13', 'A'),
    (id_auteur, id_B, 'news', '2026-12-14', ''),
    (id_auteur, id_G, 'news', '2026-12-15', LEFT('Maintenance des serveurs européens du tournoi de décembre. La réouverture est prévue après la mise à jour des serveurs de jeu.', 100));
```

Relever les trois nouveaux `post_id` et les ajouter au tableau sans déduire leur valeur du dernier numéro. Donner aussi le titre source complet de la publication du 15 pour permettre la comparaison avec la valeur reçue.

```sql
SELECT post_id, game_id, created_at, title
FROM events
WHERE (game_id = id_B AND created_at IN ('2026-12-13', '2026-12-14'))
   OR (game_id = id_G AND created_at = '2026-12-15')
ORDER BY created_at, post_id;
```

Pour simuler les réactions, utiliser dix fiches d’utilisateurs de la base de classe. Si la classe en a créé moins de dix, compléter avec des fiches fictives selon le modèle du matin. Remplacer `post_13`, `post_14` et `post_15` par les numéros relevés pour ces trois dates.

```sql
INSERT INTO `like` (user_id, post_id)
SELECT id, post_13 FROM `user` ORDER BY id LIMIT 2;

INSERT INTO `like` (user_id, post_id)
SELECT id, post_14 FROM `user` ORDER BY id LIMIT 9;

INSERT INTO `like` (user_id, post_id)
SELECT id, post_15 FROM `user` ORDER BY id LIMIT 10;
```

Le lot observé comporte désormais six actualités. Pour les questions suivantes, demander d’abord quel résultat l’élève attendait et quelle colonne lui permet de vérifier.

- **Deux titres identiques.** Le titre *A* désigne déjà une publication du matin et sert à nouveau le 13. `post_id` les distingue. Une lecture par titre seul peut donner deux lignes parfaitement valides.
- **Une case vide.** Le 14, `title IS NULL` est faux et `CHAR_LENGTH(title)` vaut zéro. `NOT NULL` est respecté. Si la publication exige un titre lisible, proposer la règle `CHAR_LENGTH(TRIM(title)) > 0`. Une description absente est permise par la définition de `description` et peut correspondre à un choix éditorial.
- **Un texte coupé.** Comparer le texte fourni en entier dans l’insertion au titre relu le 15. `LEFT(..., 100)` a coupé la valeur **avant** son enregistrement dans `VARCHAR(100)`. Demander comment conserver le texte entier ou signaler la perte à la saisie. Agrandir le champ après réception ne restituerait pas la fin du titre.
- **Un classement.** Pour les trois nouvelles actualités, le tri par `COUNT(*) DESC` donne 10, 9, 2. Le tri par `CAST(COUNT(*) AS CHAR) DESC` donne 9, 2, 10. Faire discuter dans l’ordre un bit, un entier, puis une chaîne, en essayant ces trois valeurs.

**La publication la plus récente a disparu.** La lecture directe de `events` renvoie six numéros. La jointure avec `games` en renvoie cinq et place le 14 en tête. Si un élève croit que l’actualité du 15 a été effacée, lui demander d’afficher côte à côte le numéro porté par l’actualité et celui trouvé dans `games`.

```sql
SELECT e.post_id, e.created_at, e.game_id AS jeu_annonce, g.id AS jeu_trouve
FROM events AS e
LEFT JOIN games AS g ON g.id = e.game_id
WHERE e.post_id IN (six_post_id) AND g.id IS NULL;
```

Le résultat est la publication du 15, avec G dans `jeu_annonce` et `NULL` dans `jeu_trouve`. `events.game_id` contient bien un entier obligatoire. La structure du matin permet d’écrire cet entier avant l’existence du jeu. Demander quel lien le moteur aurait dû vérifier lors de l’écriture. Une clé étrangère de `events.game_id` vers `games.id` aurait imposé de créer d’abord le jeu.

## Intervention 2 · Le jeu référencé arrive

```sql
INSERT INTO games (id, title, creator_id)
VALUES (id_G, 'Rayman Legends Retold', id_auteur);
```

Faire relancer la jointure entre actualités et jeux. Elle retrouve les six annonces, dont celle du 15 pour C. Son `post_id` est identique. Un regroupement sur `game_id` parmi les six numéros donne une annonce pour A, quatre pour B et une pour C.

## Intervention 3 · Une personne aime l’actualité B du partenaire

Ajouter une mention sur l’actualité B jusque-là à zéro. Utiliser les identifiants d’un utilisateur et de cette publication.

```sql
INSERT INTO `like` (user_id, post_id)
VALUES (id_utilisateur, id_actualite_b_partenaire);
```

Faire reprendre la cinquième requête sur les deux publications de ce partenaire. B passe de zéro à une mention et A reste à une mention. Joindre `like` à `user` pour retrouver le pseudo et à `events` pour relire le numéro de jeu.
