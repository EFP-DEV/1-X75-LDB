# X75 B · Steam · Conduite du 15 décembre après-midi

Pendant les deux premières heures, les binômes relisent le MCD du 8 décembre, puis le formateur construit cinq requêtes avec la classe. Les élèves les consignent dans `requetes_steam.sql`. Pendant les deux heures suivantes, le formateur réalise trois insertions sur la base commune. Après chacune, chaque élève rédige ses propres `SELECT`. Garder les requêtes de correction de cette fiche pour le retour sur les résultats. [Consignes de l’après-midi](../session_07_steam_X75B.md) · [Travail du matin](../session_06_steam_X75B.md) · [Structure de la base](../steam.sql)

## Mettre les identifiants réels au tableau

1. Choisir les jeux A et B d’un même binôme. Inscrire au tableau leurs `id`, leurs titres et l’`id` de la langue `French`. Relire les quatre lignes de `game_languages` des deux jeux. A a les menus français et les sous-titres anglais. B a les sous-titres français et les voix anglaises.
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
| 0 h 00 à 0 h 20 | Distribuer les trois associations du MCD entre les binômes. Faire lire chaque trait dans les deux sens, comparer les multiplicités au dessin du 8 décembre et inscrire l’égalité SQL correspondante. |
| 0 h 20 à 0 h 40 | Relire les trois actualités au tableau. Construire la première jointure et vérifier le titre du jeu pour chaque actualité. |
| 0 h 40 à 1 h 00 | Construire les requêtes 2 et 3. Afficher les quatre usages avec le nom de la langue, puis isoler le jeu qui propose les sous-titres français. |
| 1 h 00 à 1 h 25 | Construire la requête 4. Relier le jeu aux actualités, trier et limiter le résultat. Faire expliquer pourquoi le 7 décembre arrive en tête. |
| 1 h 25 à 1 h 45 | Construire la requête 5. Conserver les deux jeux avec un `LEFT JOIN` et comparer les deux expressions de comptage pour A. |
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
SELECT e.post_id, e.title, e.game_id, g.title AS jeu, e.created_at
FROM events AS e
JOIN games AS g ON g.id = e.game_id
WHERE e.post_id IN (trois_post_id)
ORDER BY e.created_at DESC, e.post_id DESC;
```

« Quelles langues un joueur pourra-t-il utiliser, et pour quoi faire ? » Partir des deux jeux et donner un sens à chacune des quatre lignes de prise en charge.

```sql
SELECT g.title AS jeu, l.name, gl.support_type
FROM games AS g
JOIN game_languages AS gl ON gl.game_id = g.id
JOIN languages AS l ON l.id = gl.language_id
WHERE g.id IN (id_A, id_B)
ORDER BY g.id, l.name, gl.support_type;
```

Pour la troisième requête, faire ajouter au `WHERE` la condition `AND l.name = 'French'` (deux usages), puis `AND gl.support_type = 'subtitles'` (un usage, sur B). Pour la quatrième, demander quelles actualités du lot correspondent à ce jeu. Faire prédire laquelle sortira en tête avant d’ajouter le tri et la limite.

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

*Correctif audio* du 7 décembre arrive en tête pour B. Sur A, le français sert aux menus et l’anglais aux sous-titres.

Pour la cinquième requête, faire compter les lignes de prise en charge des sous-titres français pour chacun des deux jeux. Demander où placer les filtres pour conserver A.

```sql
SELECT g.id, g.title, COUNT(*) AS lignes, COUNT(gl.language_id) AS prises_en_charge
FROM games AS g
LEFT JOIN game_languages AS gl
    ON gl.game_id = g.id
    AND gl.language_id = id_francais AND gl.support_type = 'subtitles'
WHERE g.id IN (id_A, id_B)
GROUP BY g.id, g.title;
```

Le résultat contient une ligne pour chaque jeu. Pour A, la jointure conserve une ligne où `gl.language_id` vaut `NULL` et les deux compteurs donnent 1 et 0. Pour B, tous deux donnent 1.

Masquer les requêtes projetées au début du travail individuel. Transmettre uniquement la consigne et les faits nouveaux à chaque intervention. Les corrections ci-dessous servent à relancer un élève par une question et à vérifier son explication après son essai.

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
