# X75 B — Steam

## Séance 6 — 08/12 — structure et MCD

Le groupe a construit la [base Steam collaborative](steam_collaborative.sql) et dessiné le modèle conceptuel des données (MCD).

## Séance 7 — 15/12 au matin — manipulation des données

Ce matin, vous allez publier trois actualités pour les jeux de votre partenaire, puis vérifier sur quel jeu se trouvent les menus et les sous-titres en français après une correction.

**Fichier à remettre · `session_07_steam.sql`**  
Enregistrez une copie du [fichier à compléter](exo/session_07/session_07_steam_a_completer.sql) sous ce nom. Chaque commentaire `-- ` identifie une question. Les recherches de `French` et de `sam-A` sont données en exemple. Écrivez chaque autre requête sous sa référence, terminez-la par un point-virgule et laissez une ligne vide avant la référence suivante. Gardez les références dans l’ordre. À la dernière référence, rédigez votre justification en commentaires SQL.

### Travail en binôme · 1 h 15 à 1 h 30

**Mise en place commune.** Dans phpMyAdmin, le groupe importe une seule fois la [structure Steam](steam.sql) dans une base vide. Une personne ajoute les deux langues `French` et `English` dans `languages.name`. Chaque élève travaille ensuite dans cette base avec un pseudo distinct et son propre fichier de réponses. Exécutez une requête à la fois. Dans cette partie, chaque `SELECT` porte sur une seule table. Relevez les identifiants affichés avant de les utiliser dans une autre table.

#### Retrouver une langue par son nom

Exécutez cette première requête. Le filtre sur `name` sélectionne la ligne de la langue `French`. Notez l’identifiant affiché à côté de ce nom.

```sql
-- select-french-id
SELECT id, name FROM languages WHERE name = 'French';
```

| Référence à recopier | Modèle à reprendre | Valeur à chercher et résultat à relever |
|---|---|---|
| `-- select-english-id` | `select-french-id` | Recopiez le `SELECT` sous la nouvelle référence. Remplacez `'French'` par `'English'` dans le filtre et relevez l’identifiant de l’anglais. |

#### Créer deux jeux et les retrouver par leur titre

| Référence à recopier | Action à réaliser | Modèle à reprendre |
|---|---|---|
| `-- insert-game-a` | Créez votre premier jeu dans `games`. Dans `title`, indiquez votre pseudo suivi de `-A`, par exemple `sam-A`. Laissez MySQL attribuer l’identifiant. | [Séance 3, exemple 1 · INSERT](session_03.md#quatre-exemples-à-suivre) |
| `-- insert-game-b` | Créez votre deuxième jeu avec le même pseudo suivi de `-B`. | `insert-game-a` |

Pour retrouver le numéro de votre jeu A, appliquez la même méthode que pour le français. Cette fois, la valeur connue est le titre du jeu. Remplacez `sam-A` par le titre exact que vous avez inséré, exécutez la requête et notez l’identifiant et la description de A. Si vous avez renseigné uniquement le titre, la description vaut `NULL`.

```sql
-- select-own-game-a
SELECT id, title, description FROM games WHERE title = 'sam-A';
```

| Référence à recopier | Modèle à reprendre | Action à réaliser et résultat à vérifier |
|---|---|---|
| `-- select-own-game-b` | `select-own-game-a` | Cherchez votre titre en `-B`. Notez l’identifiant et la description de votre jeu B. |
| `-- update-own-game-b-description` | [Séance 3, exemple 3 · UPDATE](session_03.md#quatre-exemples-à-suivre) | Donnez une nouvelle description à votre jeu B avec `SET description`. Dans `WHERE id = ...`, utilisez l’identifiant relevé avec `select-own-game-b`. |
| `-- select-own-game-a-after-update` | Recopiez `select-own-game-a`. | Relisez votre jeu A et vérifiez que sa description est identique à celle que vous avez notée. |
| `-- select-own-game-b-after-update` | Recopiez `select-own-game-b`. | Relisez votre jeu B et vérifiez qu’il affiche la nouvelle description. |
| `-- select-partner-game-a` | `select-own-game-a` | Dès que votre partenaire a créé ses jeux, échangez vos pseudos. Cherchez son titre en `-A` et notez l’identifiant de son jeu A. |
| `-- select-partner-game-b` | `select-own-game-a` | Cherchez son titre en `-B` et notez l’identifiant de son jeu B. |

Pour ajouter les langues et les actualités, puis déplacer les sous-titres, utilisez **les identifiants des jeux A et B de votre partenaire** relevés lors des deux dernières recherches.

#### Décrire les langues des deux jeux

Dans `game_languages`, chaque ligne associe un jeu (`game_id`), une langue (`language_id`) et un usage (`support_type`). Utilisez `interface` pour les menus, `subtitles` pour les sous-titres et `voice` pour les voix.

| Référence à recopier | Action à réaliser | Modèle à reprendre |
|---|---|---|
| `-- insert-french-support` | Pour A, ajoutez deux lignes avec le numéro de `French`. L’une décrit l’interface et l’autre les sous-titres. | `insert-game-a`, en adaptant la table et les colonnes. Après `VALUES`, séparez les deux groupes de valeurs par une virgule. |
| `-- insert-english-support` | Ajoutez les sous-titres anglais sur A et les voix anglaises sur B. | `insert-french-support`, avec l’identifiant de `select-english-id` |
| `-- select-support-before-move` | Affichez les trois colonnes de `game_languages` pour A et B. Triez par jeu puis par langue. Vous devez retrouver trois lignes pour A et une pour B. | `select-partner-game-a`, en filtrant par `game_id IN (..., ...)` avec les deux identifiants relevés, puis en ajoutant `ORDER BY game_id, language_id` |

#### Publier trois actualités

Écrivez une requête par actualité. Renseignez `game_id`, `post_type`, `created_at` et `title`. Gardez les titres et les dates du tableau pour pouvoir vérifier le tri en fin de séance.

| Référence à recopier | Jeu | Type | Date | Titre | Modèle à reprendre |
|---|---|---|---|---|---|
| `-- insert-release-news` | B | `news` | `2026-12-04` | `Annonce de sortie` | `insert-game-a`, en adaptant la table et les colonnes pour `events` |
| `-- insert-update-news` | B | `update` | `2026-12-07` | `Correctif audio` | `insert-release-news` |
| `-- insert-demo-news` | A | `news` | `2026-12-08` | `Nouvelle démo` | `insert-release-news`, avec le numéro de A |

| Référence à recopier | Action à réaliser | Modèle à reprendre |
|---|---|---|
| `-- select-game-news` | Relisez les actualités de A et B dans `events`. Affichez leur titre, leur date et le numéro du jeu, de la plus récente à la plus ancienne. Quel jeu porte l’actualité la plus récente ? | `select-support-before-move`, en gardant le filtre sur les deux jeux et en triant par `created_at DESC` |

#### Corriger une erreur de classement

Votre partenaire vous signale que **les sous-titres français appartiennent à B**. Les menus de A restent en français et ses sous-titres restent disponibles en anglais.

| Référence à recopier | Action à réaliser | Modèle à reprendre |
|---|---|---|
| `-- select-support-to-move` | Retrouvez la ligne des sous-titres français de A. Vérifiez que vous obtenez exactement une ligne. | `select-support-before-move`, en reliant dans `WHERE` les trois conditions sur le jeu, la langue et l’usage avec `AND` |
| `-- update-subtitles-game` | Rattachez les sous-titres français au jeu B de votre partenaire. Dans `game_languages`, modifiez le `game_id` de la ligne que vous venez d’isoler. | Reprenez `UPDATE … SET …` de `update-own-game-b-description` et les trois conditions du `WHERE` de `select-support-to-move`. |
| `-- select-support-after-move` | Vérifiez que chaque jeu de votre partenaire a deux lignes et que seule la ligne de sous-titres français a changé de jeu. Dites-lui simplement « J’ai terminé la correction sur tes jeux. » | Recopiez `select-support-before-move`. |
| `-- select-own-french-support-after-move` | Dès que votre partenaire vous signale la fin de sa correction, écrivez votre propre `SELECT` sur `game_languages`. Affichez `game_id` et `support_type` pour le français sur **vos deux jeux**. | Reprenez `select-support-after-move` avec les identifiants de `select-own-game-a` et `select-own-game-b` dans le filtre sur `game_id`. Ajoutez un filtre sur `language_id` avec le numéro de `select-french-id`. |

D’après vos résultats, dites à votre partenaire lequel de vos jeux a les menus en français et lequel a les sous-titres en français. Pour chacun, donnez la lettre du jeu (A ou B), son `game_id` et le `support_type` lu (`interface` ou `subtitles`).

| Référence à recopier | Question | Résultats à reprendre |
|---|---|---|
| `-- explain-support-key` | En deux phrases de commentaire SQL, expliquez pourquoi la clé de `game_languages` contient trois colonnes. Quel doublon la clé empêche-t-elle ? | Comparez les deux lignes françaises de A lues avec `select-support-before-move` et la ligne isolée avec `select-support-to-move`. |

Gardez vos résultats pour la [démonstration de l’après-midi sur le MCD et les jointures](session_07_steam_X75B.md).
