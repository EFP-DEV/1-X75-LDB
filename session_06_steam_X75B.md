# X75 B — Steam

## Séance 6 — 08/12 — structure et MCD

Le groupe a construit la [base Steam collaborative](steam_collaborative.sql) et dessiné le modèle conceptuel des données (MCD).

## Séance 7 — 15/12 au matin — manipulation des données

**Quelle est la dernière actualité d’un jeu qui propose des sous-titres en français ?** Vous allez publier des actualités pour les jeux de votre partenaire, corriger une erreur de classement, puis écrire la requête qui répond à cette question.

**Fichier à remettre · `session_07_steam.sql`**  
Enregistrez une copie du [fichier à compléter](exo/session_07/session_07_steam_a_completer.sql) sous ce nom. Chaque commentaire `-- ` identifie une question. Écrivez votre requête sur la ligne suivante, terminez-la par un point-virgule et laissez une ligne vide avant la référence suivante. Gardez les références dans l’ordre. À la dernière référence, rédigez votre justification en commentaires SQL.

### Le schéma de travail

| Table | Que représente une ligne ? | Clé primaire | Autres colonnes |
|---|---|---|---|
| `games` | Un jeu | `id` | `title`, `description` |
| `languages` | Une langue | `id` | `name` (unique) |
| `game_languages` | Un usage d’une langue dans un jeu | `game_id`, `language_id`, `support_type` ensemble | — |
| `events` | Une actualité publiée pour un jeu | `post_id` | `game_id`, `post_type`, `created_at`, `title`, `description`, `image`, `like_count`, `comment_count` |

Un jeu peut proposer plusieurs langues et une langue peut servir dans plusieurs jeux. Pour une même paire jeu–langue, `game_languages` distingue les menus (`interface`), les sous-titres (`subtitles`) et les voix (`voice`). Une actualité concerne un seul jeu.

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

### 1. Travail individuel en binôme · 1 h 15 à 1 h 30

**Mise en place commune.** Dans phpMyAdmin, le groupe importe une seule fois la [structure Steam](steam.sql) dans une base vide. Une personne ajoute les deux langues `French` et `English` dans `languages.name`. Chaque élève travaille ensuite dans cette base avec un pseudo distinct et son propre fichier de réponses. Exécutez une requête à la fois. Dans cette partie, chaque `SELECT` porte sur une seule table. Relevez les identifiants affichés avant de les utiliser dans une autre table. [Exemples de SELECT, INSERT et UPDATE](session_03.md#quatre-exemples-à-suivre)

#### Créer deux jeux et retrouver ceux du partenaire

| Référence à recopier | Travail demandé |
|---|---|
| `-- select-language-ids` | Affichez les identifiants et les noms de `French` et `English`. Notez quel numéro désigne chaque langue. |
| `-- insert-game-a` | Créez votre premier jeu dans `games`. Utilisez votre pseudo suivi de `-A` comme titre, par exemple `sam-A`. Laissez MySQL attribuer l’identifiant. |
| `-- insert-game-b` | Créez votre deuxième jeu avec le même pseudo suivi de `-B`. |
| `-- select-own-games` | Recherchez vos deux titres dans `games`. Affichez `id` et `title`, puis relevez les deux numéros. |
| `-- select-partner-games` | Échangez vos pseudos. Retrouvez les deux jeux de votre partenaire par leurs titres. Pour la suite, **A et B désignent ses deux jeux**. |

#### Décrire les langues des deux jeux

| Référence à recopier | Travail demandé |
|---|---|
| `-- insert-french-support` | Pour A, ajoutez deux lignes dans `game_languages` avec le numéro de `French`. L’une décrit l’interface et l’autre les sous-titres. |
| `-- insert-english-support` | Ajoutez les sous-titres anglais sur A et les voix anglaises sur B. Vous pouvez insérer les deux lignes dans une seule requête. |
| `-- select-support-before-move` | Affichez les trois colonnes de `game_languages` pour A et B. Triez par jeu puis par langue. Vous devez retrouver trois lignes pour A et une pour B. |

#### Publier trois actualités

Écrivez une requête par actualité. Renseignez `game_id`, `post_type`, `created_at` et `title`. Gardez les titres et les dates du tableau pour pouvoir vérifier le tri en fin de séance.

| Référence à recopier | Jeu | Type | Date | Titre |
|---|---|---|---|---|
| `-- insert-release-news` | B | `news` | `2026-12-04` | `Annonce de sortie` |
| `-- insert-update-news` | B | `update` | `2026-12-07` | `Correctif audio` |
| `-- insert-demo-news` | A | `news` | `2026-12-08` | `Nouvelle démo` |

| Référence à recopier | Travail demandé |
|---|---|
| `-- select-game-news` | Relisez les actualités de A et B dans `events`. Affichez leur titre, leur date et le numéro du jeu, de la plus récente à la plus ancienne. Quel jeu porte l’actualité la plus récente ? |

#### Corriger une erreur de classement

Votre partenaire vous signale que **les sous-titres français appartiennent à B**. Les menus de A restent en français et ses sous-titres restent disponibles en anglais.

| Référence à recopier | Travail demandé |
|---|---|
| `-- select-support-to-move` | Retrouvez la ligne à déplacer. Combinez dans `WHERE` le numéro de A, le numéro du français et l’usage. Vérifiez que vous obtenez exactement une ligne. |
| `-- update-subtitles-game` | Reprenez ce filtre dans un `UPDATE` et changez le `game_id` pour celui de B. |
| `-- select-support-after-move` | Relisez les lignes de A et B avec la requête utilisée avant la correction. Vérifiez que chaque jeu a deux lignes et que seule la ligne de sous-titres français a changé de jeu. |

### 2. En classe · Passer des identifiants aux jointures

Continuez dans le même fichier. Pour chaque question, partez du schéma, nommez les colonnes qui doivent être égales et écrivez cette égalité dans `JOIN … ON …`. Limitez les résultats aux deux jeux de votre partenaire. Avant d’exécuter chaque requête, prédisez le résultat avec les lignes que vous venez de lire.

| Référence à recopier | Question et résultat à vérifier |
|---|---|
| `-- join-news-games` | **À quel jeu appartient chaque actualité ?** Partez de `events.game_id` et cherchez le même numéro dans `games.id`. Affichez le titre de l’actualité, le titre du jeu et la date. Retrouvez les trois actualités dans le même ordre que lors de votre première lecture. |
| `-- join-game-language-support` | **À quoi sert chaque langue dans A et B ?** Affichez le titre du jeu, le nom de la langue et son usage. Pour retrouver les quatre lignes de votre dernière lecture avec leurs libellés, passez par `game_languages`. |
| `-- join-french-subtitle-games` | **Lequel des deux jeux propose des sous-titres en français ?** Reprenez la jointure précédente. Filtrez sur le nom de la langue et sur son usage. Vous devez obtenir B. |
| `-- join-latest-subtitled-game-news` | **Quelle est la dernière actualité d’un jeu qui propose des sous-titres en français ?** Prolongez la requête précédente jusqu’à `events`. Affichez le jeu, la langue, le titre de l’actualité et sa date. Triez de la plus récente à la plus ancienne, puis par `post_id` décroissant en cas d’égalité. Gardez une ligne. Vous devez lire **Correctif audio**, le **7 décembre**, pour B. Expliquez à votre partenaire pourquoi l’actualité du 8 décembre disparaît. |
| `-- count-french-subtitles-per-game` | **Combien de lignes de sous-titres français compte chaque jeu, y compris à zéro ?** Partez de `games`. Avec un `LEFT JOIN`, précisez dans `ON` le jeu, le numéro du français et l’usage recherché. Regroupez par jeu. Affichez côte à côte `COUNT(*)` et `COUNT(game_languages.language_id)`. Lequel donne **A = 0 et B = 1** ? |
| `-- explain-support-key` | En deux phrases de commentaire SQL, expliquez pourquoi la clé de `game_languages` contient trois colonnes. Appuyez-vous sur les deux lignes françaises de A avant la correction. Quel doublon la clé empêche-t-elle ? |
