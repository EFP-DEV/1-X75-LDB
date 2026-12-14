# X75 B · Steam · Conduite du 15 décembre après-midi

Pendant les deux premières heures, le formateur construit les `SELECT` à l’écran sur la base Steam utilisée le matin. Pendant les deux suivantes, il réalise trois insertions sur cette base commune. Après chacune, chaque élève rédige ses propres `SELECT`. Garder les requêtes de correction de cette fiche pour le retour sur les résultats. [Consignes individuelles](../session_07_revision_X75B.md) · [Travail du matin](../session_06_steam_X75B.md) · [Structure de la base](../steam.sql)

## Mettre les identifiants réels au tableau

1. Choisir deux jeux A et B du matin. Dans `games`, relever leurs `id` et leurs titres. Dans `languages`, relever l’`id` dont le nom est `French`. Relire leurs quatre lignes de `game_languages`. A a les menus français et les sous-titres anglais. B a les sous-titres français et les voix anglaises.
2. Dans `events`, relever les trois vrais `post_id` du matin pour ces jeux. A porte *Nouvelle démo* du 8 décembre. B porte *Correctif audio* du 7 et *Annonce de sortie* du 4. Écrire ces trois numéros au tableau. Chaque élève limite sa lecture aux publications désignées, même si d’autres groupes ont employé les mêmes titres.
3. Choisir un numéro de jeu positif libre, appelé **G**, dans la plage de `INT UNSIGNED`. La lecture ci-dessous propose le numéro suivant en tenant compte des références déjà inscrites dans les trois tables. Réserver G pour les interventions. Lors de sa création, le nouveau jeu sera appelé **C**. G désigne son numéro.

```sql
SELECT GREATEST(
    COALESCE((SELECT MAX(id) FROM games), 0),
    COALESCE((SELECT MAX(game_id) FROM events), 0),
    COALESCE((SELECT MAX(game_id) FROM game_languages), 0)
) + 1 AS numero_propose;
```

Dans tous les extraits, remplacer `id_A`, `id_B`, `id_G` et `id_francais` par les entiers relevés. Remplacer `trois_post_id` par les trois numéros du matin séparés par des virgules. Pour `six_post_id`, compléter ensuite cette liste avec les trois numéros relevés après la première intervention.

## Déroulement des quatre heures

| Temps écoulé | Consigne et moment de l’intervention |
|---|---|
| 0 h 00 à 0 h 25 | Démonstration. Avec les trois actualités du matin, partir d’une liste de numéros, de titres et de dates. Demander quelle actualité est la plus récente et quel jeu la porte. |
| 0 h 25 à 0 h 50 | Faire proposer les deux champs qui ont le numéro du jeu en commun. Écrire la jointure devant la classe. Demander combien de lignes on s’attend à obtenir et vérifier les trois numéros. |
| 0 h 50 à 1 h 20 | Ajouter les usages de chaque jeu. Faire expliquer pourquoi chacune des trois actualités revient deux fois. Compléter la requête pour remplacer le numéro de langue par son nom. |
| 1 h 20 à 1 h 45 | Ajouter les conditions « français » et « sous-titres », puis le tri et la limite. Comparer les publications du 8 et du 7 décembre, et relever le numéro de l’actualité retenue. |
| 1 h 45 à 2 h 00 | Pause. |
| 2 h 00 à 2 h 50 | **Intervention 1.** Donner les trois nouveaux `post_id`. Chacun interroge les titres et les compteurs, puis cherche pourquoi sa liste avec les noms des jeux a perdu une actualité. |
| 2 h 50 à 3 h 20 | **Intervention 2.** Chacun reprend sa jointure, retrouve l’actualité manquante, puis ajoute usages et langues. Demander quelle actualité arrive en tête après le filtre sur les sous-titres français. |
| 3 h 20 à 3 h 50 | **Intervention 3.** Faire reprendre le classement et compter individuellement les publications admissibles pour chaque jeu, y compris les jeux à zéro. |
| 3 h 50 à 4 h 00 | Réponse individuelle. « Pourquoi l’actualité du 15 décembre a-t-elle disparu à deux étapes différentes ? Quelle définition des tables aurait permis de détecter le premier problème dès la saisie ? » |

## Première moitié · Requêtes à construire en démonstration

Afficher les colonnes au fur et à mesure des demandes. Le premier résultat situe le jeu uniquement par son numéro. La date place *Nouvelle démo* du 8 décembre en tête, devant *Correctif audio* du 7 et *Annonce de sortie* du 4.

```sql
SELECT post_id, title, created_at, game_id
FROM events
WHERE post_id IN (trois_post_id)
ORDER BY created_at DESC, post_id DESC;
```

« Dans quelle table puis-je lire le nom du jeu ? » Suivre à la main le numéro de jeu sur la publication du 8 avant d’écrire l’égalité. On garde les trois actualités.

```sql
SELECT e.post_id, e.title, e.created_at, g.title AS jeu
FROM events AS e
JOIN games AS g ON g.id = e.game_id
WHERE e.post_id IN (trois_post_id)
ORDER BY e.created_at DESC, e.post_id DESC;
```

« Quelles langues un joueur pourra-t-il utiliser, et pour quoi faire ? » Commencer avec les numéros de langue. A porte deux usages pour une actualité. B en porte deux pour chacune de ses deux actualités. On lit six lignes.

```sql
SELECT e.post_id, e.title, g.title AS jeu, gl.language_id, gl.support_type
FROM events AS e
JOIN games AS g ON g.id = e.game_id
JOIN game_languages AS gl ON gl.game_id = g.id
WHERE e.post_id IN (trois_post_id)
ORDER BY e.post_id, gl.language_id, gl.support_type;
```

Remplacer `gl.language_id` dans le `SELECT` par `l.name` et ajouter `JOIN languages AS l ON l.id = gl.language_id` juste avant `WHERE`. Relire les six lignes. Faire ajouter d’abord le critère français (trois lignes), ensuite l’usage sous-titres (deux lignes de B), enfin l’ordre des dates et la limite. Montrer la requête obtenue.

```sql
SELECT e.post_id, e.title, e.created_at, g.title AS jeu, l.name, gl.support_type
FROM events AS e
JOIN games AS g ON g.id = e.game_id
JOIN game_languages AS gl ON gl.game_id = g.id
JOIN languages AS l ON l.id = gl.language_id
WHERE e.post_id IN (trois_post_id)
  AND l.name = 'French' AND gl.support_type = 'subtitles'
ORDER BY e.created_at DESC, e.post_id DESC
LIMIT 1;
```

*Correctif audio* du 7 décembre arrive en tête pour B. Sur A, le français sert aux menus et l’anglais aux sous-titres. Masquer les requêtes projetées au début du travail individuel. Transmettre uniquement la consigne et les faits nouveaux à chaque intervention. Les corrections ci-dessous servent à relancer un élève par une question et à vérifier son explication après son essai.

## Intervention 1 · Trois actualités arrivent

```sql
INSERT INTO events (game_id, post_type, created_at, title, like_count)
VALUES
    (id_B, 'news', '2026-12-13', 'Correctif audio', 2),
    (id_B, 'news', '2026-12-14', '', 9),
    (id_G, 'news', '2026-12-15', LEFT('Maintenance des serveurs européens du tournoi de décembre. La réouverture est prévue après la mise à jour des serveurs de jeu.', 100), 10);
```

Relever les trois nouveaux `post_id` et les ajouter au tableau sans déduire leur valeur du dernier numéro. Donner aussi le titre source complet de la publication du 15 pour permettre la comparaison avec la valeur reçue.

```sql
SELECT post_id, game_id, created_at, title, like_count
FROM events
WHERE (game_id = id_B AND created_at IN ('2026-12-13', '2026-12-14'))
   OR (game_id = id_G AND created_at = '2026-12-15')
ORDER BY created_at, post_id;
```

Le lot observé comporte désormais six actualités. Pour les questions suivantes, demander d’abord quel résultat l’élève attendait et quelle colonne lui permet de vérifier.

- **Deux titres identiques.** *Correctif audio* désigne deux publications de B datées du 7 et du 13. `post_id` les distingue. Une lecture par titre seul peut donner deux lignes parfaitement valides.
- **Une case vide.** Le 14, `title IS NULL` est faux et `CHAR_LENGTH(title)` vaut zéro. `NOT NULL` est respecté. Si la publication exige un titre lisible, proposer la règle `CHAR_LENGTH(TRIM(title)) > 0`. Une description absente est permise par la définition de `description` et peut correspondre à un choix éditorial.
- **Un texte coupé.** Comparer le texte fourni en entier dans l’insertion au titre relu le 15. `LEFT(..., 100)` a coupé la valeur **avant** son enregistrement dans `VARCHAR(100)`. Demander comment conserver le texte entier ou signaler la perte à la saisie. Agrandir le champ après réception ne restituerait pas la fin du titre.
- **Un classement.** Pour les trois nouvelles actualités, l’ordre décroissant des mentions « J’aime » donne 10, 9, 2. Le tri de `CAST(like_count AS CHAR)` donne 9, 2, 10. Faire discuter dans l’ordre un bit, un entier, puis une chaîne, en essayant ces trois valeurs.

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
INSERT INTO games (id, title)
VALUES (id_G, 'Rayman Legends Retold');
```

Faire relancer la même jointure. Elle affiche les six publications, dont celle du 15 pour C. Faire observer que le `post_id` de cette publication est resté le même. Ajouter maintenant `game_languages` sur le numéro de jeu, puis `languages` sur le numéro de langue. Demander ce que représente une ligne avant de compter.

| Jeu | Actualités du lot | Usages jeu–langue | Lignes de la jointure sur quatre tables | Après filtre sur les sous-titres français |
|---|---:|---:|---:|---:|
| A | 1 | 2 | 2 | 0 |
| B | 4 | 2 | 8 | 4 |
| C | 1 | 0 | 0 | 0 |

Les dix lignes représentent des **couples actualité–usage de langue**. Une même clé primaire `post_id` peut apparaître plusieurs fois dans le résultat. Dans `game_languages`, demander pourquoi la clé porte aussi sur `support_type`. Les menus et les sous-titres d’une même langue sont deux usages distincts. Avec le filtre `French` et `subtitles`, B fournit quatre publications. La première par date est celle du 14. Demander son numéro et son jeu même si son titre est vide.

## Intervention 3 · Les sous-titres français de C sont annoncés

```sql
INSERT INTO game_languages (game_id, language_id, support_type)
VALUES (id_G, id_francais, 'subtitles');
```

La jointure des quatre tables donne onze couples. C ajoute une seule ligne. La question sur les sous-titres français retient cinq actualités, les quatre de B et celle de C. Pour afficher d’abord toute la sélection, faire lire la requête suivante avant sa clause `LIMIT`.

```sql
SELECT e.post_id, e.created_at, e.title, g.title AS jeu, l.name, gl.support_type
FROM events AS e
JOIN games AS g ON g.id = e.game_id
JOIN game_languages AS gl ON gl.game_id = g.id
JOIN languages AS l ON l.id = gl.language_id
WHERE e.post_id IN (six_post_id)
  AND l.name = 'French' AND gl.support_type = 'subtitles'
ORDER BY e.created_at DESC, e.post_id DESC
LIMIT 1;
```

**Compter pour les trois jeux.** Partir des jeux. Seul un usage « sous-titres français » peut ouvrir la jointure vers les actualités. `COUNT(e.post_id)` compte les numéros d’actualité présents. Le filtre sur le lot reste dans `ON` pour conserver A.

```sql
SELECT g.id, g.title, COUNT(e.post_id) AS actualites
FROM games AS g
LEFT JOIN game_languages AS gl
    ON gl.game_id = g.id
    AND gl.language_id = id_francais AND gl.support_type = 'subtitles'
LEFT JOIN events AS e ON e.game_id = gl.game_id AND e.post_id IN (six_post_id)
WHERE g.id IN (id_A, id_B, id_G)
GROUP BY g.id, g.title
ORDER BY g.id;
```

**Sortie attendue.** A donne zéro, B quatre et C une. L’actualité la plus récente est celle du 15 pour *Rayman Legends Retold*. Avant l’arrivée de C, la première jointure ne trouvait aucun jeu correspondant à G. Après l’arrivée du jeu, il manquait encore la ligne attestant ses sous-titres français. Une clé étrangère aurait imposé l’existence du jeu dès la saisie de l’actualité. L’annonce de sous-titres reste une information à obtenir et à enregistrer pour répondre à la question finale.
