# X75 B · 15 décembre après-midi · Interroger la base Steam

## Première moitié · Démonstration du professeur

Reprenez les résultats du [travail du matin](session_06_steam_X75B.md). Pour la démonstration, le professeur choisit les jeux A et B d’un même binôme. Il inscrit au tableau leurs titres et leurs identifiants, les trois `post_id` de leurs actualités et le numéro de la langue `French`.

### Lire une association en binôme

Chaque binôme reçoit une des trois associations. Reprenez vos résultats du matin pour expliquer ce que le trait relie.

| Association | Action à reprendre |
|---|---|
| Jeu – Actualité | Pensez au jeu B juste après sa création, puis retrouvez « Annonce de sortie » et « Correctif audio » dans `select-game-news`. |
| Jeu – Prise en charge | Suivez la ligne des sous-titres français de A vers B en comparant `select-support-before-move` et `select-support-after-move`. |
| Langue – Prise en charge | Dans `select-own-french-support-after-move`, retrouvez les deux usages de la langue dont vous avez relevé le numéro avec `select-french-id`. |

1. Dessinez les deux classes UML et le trait qui les relie. Pour un élément de la première classe, combien d’éléments de la seconde peut-on associer, au minimum et au maximum ? Posez ensuite la question en sens inverse. Placez chaque multiplicité près de la classe dont vous comptez les éléments.
2. Retrouvez dans le schéma SQL de l’exercice la colonne qui contient le numéro relevé et la clé qui identifie la ligne correspondante dans l’autre table. Écrivez leur égalité sous la forme `table.colonne = table.colonne`. [Structure Steam](steam.sql)
3. Au tableau, lisez votre association en deux phrases, une dans chaque sens. Illustrez votre lecture avec les lignes de votre exercice et inscrivez l’égalité SQL à côté du dessin.

### Comparer avec le MCD du 8 décembre

Après les présentations, reprenez le MCD dessiné en classe le 8 décembre. Comment y aviez-vous représenté le lien que vous venez d’expliquer ? Comparez les multiplicités dans les deux sens. Si le lien manque ou si une multiplicité diffère, appuyez-vous sur votre exemple pour justifier le dessin retenu au tableau.

<details>
<summary>Vérifier les associations et les colonnes de l’exercice</summary>

```mermaid
classDiagram
    direction LR
    class PriseEnCharge["Prise en charge"] {
        usage
    }
    class Actualite["Actualité"]
    Jeu "1" -- "0..*" PriseEnCharge
    Langue "1" -- "0..*" PriseEnCharge
    Jeu "1" -- "0..*" Actualite : reçoit
```

Un jeu peut recevoir zéro, une ou plusieurs actualités (`0..*` près d’**Actualité**). Le jeu B en avait zéro à sa création, puis il en a reçu deux. Chaque actualité concerne un seul jeu (`1` près de **Jeu**).

Un jeu peut proposer plusieurs langues et une langue peut servir dans plusieurs jeux. Chaque prise en charge précise l’usage d’une langue dans un jeu.

| Association | Colonnes à relier |
|---|---|
| Jeu – Actualité | `events.game_id = games.id` |
| Jeu – Prise en charge | `game_languages.game_id = games.id` |
| Langue – Prise en charge | `game_languages.language_id = languages.id` |

</details>

### Le schéma de travail

Pour les jointures, utilisez les noms de colonnes du schéma de cette séance. Il ajoute `game_id` à la table `events` de la base collaborative du 8 décembre.

| Table | Que représente une ligne ? | Clé primaire | Autres colonnes |
|---|---|---|---|
| `games` | Un jeu | `id` | `title`, `description` |
| `languages` | Une langue | `id` | `name` (unique) |
| `game_languages` | Un usage d’une langue dans un jeu | `game_id`, `language_id`, `support_type` ensemble | — |
| `events` | Une actualité publiée pour un jeu | `post_id` | `game_id`, `post_type`, `created_at`, `title`, `description`, `image`, `like_count`, `comment_count` |

### Construire les requêtes à partir du dessin

Ouvrez `requetes_steam.sql`. Pour chaque exercice, recopiez la référence et écrivez la requête construite avec le professeur. Suivez les associations sur le dessin et proposez les égalités à écrire dans `JOIN … ON …`. Utilisez les identifiants au tableau. Avant chaque exécution, prédisez le résultat.

| Référence à recopier | Question et résultat à vérifier | Modèle à reprendre |
|---|---|---|
| `-- join-news-games` | **À quel jeu appartient « Nouvelle démo » ?** Relisez les trois actualités au tableau dans `events`. Quel titre de jeu attendez-vous pour le `game_id` de l’actualité du 8 décembre ? | `select-game-news`, en ajoutant une jointure comme en [séance 5](session_05.md#4-afficher-ladresse-et-son-destinataire) |

Écrivez ensemble la première jointure au tableau. Ajoutez `games.title` à côté de `events.game_id` et reprenez dans `ON` l’égalité trouvée pour Jeu – Actualité. Dans `IN (..., ..., ...)`, indiquez les trois `post_id` au tableau.

```sql
SELECT events.post_id, events.title AS actualite, events.game_id, games.title AS jeu, events.created_at
FROM events
JOIN games ON events.game_id = games.id
WHERE events.post_id IN (..., ..., ...)
ORDER BY events.created_at DESC, events.post_id DESC;
```

Exécutez la requête. Sur la ligne « Nouvelle démo », comparez le titre affiché dans `jeu` avec votre prédiction. Retrouvez-vous les trois numéros annoncés, du 8 au 4 décembre ?

| Référence à recopier | Question et résultat à vérifier | Modèle à reprendre |
|---|---|---|
| `-- join-game-language-support` | **À quoi sert chaque langue dans A et B ?** Affichez le titre du jeu, le nom de la langue et son usage. Filtrez sur les numéros de A et B au tableau. Vérifiez que vous retrouvez deux usages pour chaque jeu. | `select-support-after-move`, en ajoutant une jointure vers `games` et une vers `languages` sur le modèle de la première jointure |
| `-- join-french-subtitle-games` | **Lequel des deux jeux propose des sous-titres en français ?** Filtrez sur le nom de la langue et sur son usage. Vous devez obtenir B. | La requête précédente, en complétant le filtre avec `AND` |
| `-- join-latest-subtitled-game-news` | **Quelle est la dernière actualité d’un jeu qui propose des sous-titres en français ?** Affichez le jeu, la langue, le titre de l’actualité et sa date. Triez de la plus récente à la plus ancienne, puis par `post_id` décroissant en cas d’égalité. Gardez une ligne. | La requête précédente, en reliant `games` à `events`. Gardez les trois `post_id` au tableau dans le filtre et ajoutez `LIMIT 1` après le tri. |

Le jeu A propose du français et des sous-titres. Pourquoi sa « Nouvelle démo » du 8 décembre disparaît-elle avant le tri ? Dites à votre partenaire quelle actualité arrivera alors en tête et pourquoi, puis exécutez votre requête.

<details>
<summary>Comparer avec la correction après votre essai</summary>

Dans `IN (..., ..., ...)`, reprenez les trois `post_id` au tableau.

```sql
SELECT games.title AS jeu, languages.name AS langue, events.title AS actualite, events.created_at
FROM games
JOIN game_languages ON game_languages.game_id = games.id
JOIN languages ON game_languages.language_id = languages.id
JOIN events ON events.game_id = games.id
WHERE events.post_id IN (..., ..., ...)
  AND languages.name = 'French'
  AND game_languages.support_type = 'subtitles'
ORDER BY events.created_at DESC, events.post_id DESC
LIMIT 1;
```

Sur A, les menus sont en français et les sous-titres en anglais. Seul B réunit `French` et `subtitles` sur la même ligne de prise en charge. Le filtre écarte donc « Nouvelle démo » avant le tri. Parmi les deux actualités de B, « Correctif audio » du 7 décembre précède « Annonce de sortie » du 4 décembre. `LIMIT 1` garde « Correctif audio ».

</details>

| Référence à recopier | Question et résultat à vérifier | Modèle à reprendre |
|---|---|---|
| `-- count-french-subtitles-per-game` | **Combien de lignes de sous-titres français compte chaque jeu, y compris à zéro ?** Filtrez sur les deux identifiants de `games.id` dans `WHERE` et regroupez par jeu. Affichez côte à côte `COUNT(*)` et `COUNT(game_languages.language_id)`. Lequel donne **A = 0 et B = 1** ? | Reprenez la liaison entre `games` et `game_languages` de la deuxième requête. Partez de `games LEFT JOIN game_languages`. Placez dans `ON` l’égalité sur le jeu et les filtres sur le numéro du français et l’usage. |

## Seconde moitié · Travail individuel

Le professeur intervient trois fois sur la base commune. Après chaque intervention, écrivez vos propres `SELECT` dans `requetes_steam.sql`. Utilisez les numéros d’actualité inscrits au tableau pour suivre le même lot d’une requête à la suivante. Gardez les versions successives. Pour chaque écart, notez en commentaire le numéro d’une actualité qui le prouve.

### Après la première intervention · Avons-nous reçu toutes les actualités ?

1. **Réception.** Trois actualités viennent s’ajouter aux trois du matin. Écrivez un `SELECT` sur `events` qui retrouve les six numéros annoncés et affiche leur titre, leur date et le numéro du jeu. Triez de la plus récente à la plus ancienne. Quel numéro vient en tête ? Quels numéros portent le même titre ? Quel champ permet de désigner une seule de ces actualités ?
2. **Affichage sur Steam.** Reprenez votre requête et ajoutez le titre du jeu sur chaque ligne. Avant de l’exécuter, notez combien d’actualités vous attendez. Comparez les numéros des deux listes. Si un numéro manque, écrivez un second `SELECT` qui garde toutes les actualités et affiche côte à côte le numéro de jeu reçu et celui retrouvé dans `games`. Quelles valeurs lisez-vous sur la ligne qui explique l’écart ?
3. **Champs reçus.** Sur les trois nouvelles actualités, affichez le titre, sa longueur avec `CHAR_LENGTH` et le résultat de `title IS NULL`. Que contient le titre qui occupe zéro caractère ? Une autre actualité se termine au milieu d’une phrase. Comparez-la au texte reçu ci-dessous et à la longueur prévue pour `events.title`. Quel texte pouvez-vous retrouver en interrogeant la base ?
4. **Classement.** Affichez les trois numéros et leurs nombres de réactions (`like_count`), du plus grand au plus petit. Pour conserver ces trois valeurs, un bit suffit-il ? Un entier suffit-il ? Faut-il une chaîne ? Pour vérifier votre choix, reprenez la requête en triant cette fois sur `CAST(like_count AS CHAR)`. Où apparaît le nombre 10 dans chacun des deux classements ?

Voici le texte reçu pour l’actualité la plus récente.

> Maintenance des serveurs européens du tournoi de décembre. La réouverture est prévue après la mise à jour des serveurs de jeu.

### Après la deuxième intervention · Que donne la même jointure ?

1. Rejouez votre jointure entre actualités et jeux. Comparez les numéros et les titres avec votre relevé précédent. Quelle ligne explique la différence ? Écrivez un `SELECT` sur `games` pour retrouver le jeu correspondant. Appelez ce jeu **C**. Quel numéro figurait déjà dans `events` avant l’intervention ?
2. Reprenez les six actualités avec leur jeu. Ajoutez `game_languages`, puis `languages`. Affichez le numéro de l’actualité, le titre du jeu, le nom de la langue et son usage. Pourquoi certaines actualités se répètent-elles ? Pourquoi celle du jeu C disparaît-elle de nouveau ? Écrivez une requête qui distingue ces deux situations.
3. Gardez uniquement les actualités des jeux proposant les sous-titres français. Triez par date décroissante, puis par numéro d’actualité décroissant. Notez le numéro, la date et le jeu de la première ligne, même si sa case titre est vide. Conservez cette requête pour la dernière intervention.

### Après la troisième intervention · Quelle actualité faut-il afficher maintenant ?

1. Rejouez votre sélection des sous-titres français. Quelle actualité arrive maintenant en tête ? En partant de son numéro, écrivez un `SELECT` qui affiche sur une ligne son titre, sa date, son jeu, la langue et l’usage qui justifient sa présence. Quelle ligne de quelle table a suffi à changer le résultat ?
2. Affichez une ligne pour chacun des **trois jeux A, B et C**. Sur chaque ligne, comptez les actualités du lot retenues par votre sélection « sous-titres français ». Un jeu peut afficher zéro. Choisissez la table de départ pour conserver A. Vérifiez la somme des trois compteurs en relisant la liste détaillée.
3. Revenez à l’actualité qui manquait après la première intervention. En deux phrases, dites ce que `NOT NULL` vérifiait déjà sur `events.game_id`, puis donnez les deux colonnes qu’une clé étrangère devrait relier. Si cette règle avait été en place, dans quel ordre aurait-il fallu envoyer le jeu et ses actualités ?
