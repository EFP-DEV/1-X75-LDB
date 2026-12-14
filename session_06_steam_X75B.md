# X75 B — Steam

## Séance 6 — 08/12 — structure et MCD

Le groupe a construit la [base Steam collaborative](steam_collaborative.sql) et dessiné le modèle conceptuel des données.

## Séance 7 — 15/12 au matin — manipulation des données

### Lire le schéma Steam simplifié

Chaque jeu a une fiche qui indique son titre et le compte qui l’a créée. Les autres comptes peuvent collaborer au jeu, l’aimer et le commenter. En comptant les réactions associées à sa fiche, on obtient le nombre de mentions « J’aime » et de commentaires du jeu.

Le professeur importe [steam.sql](steam.sql) dans une base de classe vide. Ouvrez ce fichier pour lire le schéma de départ. Pour chacune des cinq tables, dites ce que représente une ligne, puis repérez les champs qui la relient aux autres tables.

| Table | Que représente une ligne ? | Champs à retrouver après `id` |
|---|---|---|
| `user` | Un compte. | `nickname`, `full_name`, `email`, `password` |
| `game` | Un jeu dont un compte a créé la fiche. | `title`, `description`, `img_src` (source de l’image), `creator_id` (créateur de la fiche) |
| `collaboration` | La participation d’un compte à un jeu dans un rôle donné. | `game_id` (jeu), `user_id` (collaborateur), `role` (`dev` ou `edit`) |
| `like` | Une mention « J’aime » sur un jeu. | `game_id` (jeu aimé), `user_id` (compte qui l’aime), `created_on` |
| `comment` | Un message écrit sous la fiche d’un jeu. | `label` (texte), `game_id` (jeu commenté), `user_id` (auteur), `created_on` |

Dans chaque table, `PRIMARY KEY (id)` identifie une ligne et `AUTO_INCREMENT` attribue son numéro à l’insertion. Dans `game`, repérez le titre obligatoire et la description facultative. Dans `like` et `comment`, repérez la date renseignée par défaut. Pour retrouver le créateur d’une fiche de jeu, cherchez dans `user` le compte dont l’`id` correspond au `creator_id` du jeu.

**Vérifier l’import.** Le script ajoute le compte `sam` et sept jeux. Dans les deux résultats affichés par le script, vérifiez que le numéro attribué à `sam` est bien le `1` inscrit dans `game.creator_id`. Notez ce numéro pour retrouver son catalogue.

### Où enregistrer le rôle d’un studio ?

Dans la base construite en classe le 8 décembre, les développeurs et les éditeurs avaient des tables distinctes. Imaginez qu’un même studio développe *Orin méje* et édite *Ngā matapihi*. Si on écrivait le rôle à côté du pseudo dans `user`, que faudrait-il écrire pour ce compte ?

Dans phpMyAdmin, ouvrez la structure de `collaboration`. Dessinez au tableau les deux lignes qui représenteraient ces participations. Quelle valeur serait commune aux deux lignes ? Quelles valeurs changeraient ?

<details>
<summary>Conclusion à ouvrir après la discussion</summary>

Chaque ligne de `collaboration` associe un `user_id`, un `game_id` et un `role`. Le même compte peut donc porter le rôle `dev` sur un jeu et `edit` sur l’autre. Le champ `game.creator_id` indique qui a créé la fiche.

</details>

### Tirage des rôles et création des comptes

Tirez au sort votre rôle (`dev` ou `edit`) et notez-le. Choisissez un pseudo distinct de `sam` et de ceux de la classe. Remplacez le nom, le pseudo et l’adresse du modèle par vos valeurs fictives. Dans phpMyAdmin, envoyez les deux requêtes ensemble pour créer le compte et lire son numéro.

```sql
INSERT INTO `user` (full_name, nickname, email, password)
VALUES ('Votre studio', 'votre_pseudo', 'votre_pseudo@example.org', '!');

SELECT LAST_INSERT_ID() AS mon_id;
```

Notez la valeur de `mon_id`. Pour les séances sur Steam, ce numéro vous identifie auprès de la classe et dans les requêtes.

### Travail individuel · 1 h 15 à 1 h 30

Remettez votre [fichier de requêtes](exo/session_07/session_07_steam_a_completer.sql) sous le nom `session_07_steam.sql`. Les deux premiers modèles sont fournis. Utilisez les numéros lus dans vos résultats. Le matin, chaque `SELECT` porte sur une seule table.

#### Choisir deux jeux du catalogue en binôme

1. `-- select-user-id` · Utilisez votre numéro de compte pour vérifier votre pseudo.
2. `-- select-game-id` · Retrouvez les sept jeux avec le numéro de **sam**. Lisez leurs descriptions et choisissez un jeu par personne, différent de celui de votre partenaire. Appelez votre choix **A**. Notez son numéro, son titre, sa valeur de `img_src` et un détail qui vous a donné envie d’y jouer.

```mermaid
classDiagram
    Utilisateur "1" -- "0..*" Jeu : crée
```

3. `-- select-partner-user-id` · Échangez vos numéros de compte. Affichez le pseudo de votre partenaire à partir du numéro reçu.
4. `-- select-partner-game-id` · Échangez les numéros des jeux choisis. Retrouvez le titre et la description du jeu A de votre partenaire par son numéro. Relevez un détail sur lequel vous pourrez poser une question.

#### Inscrire deux participations et créer un jeu

5. `-- insert-collaboration` · Insérez deux lignes dans `collaboration` avec votre `user_id`. Sur le jeu A que vous avez choisi, inscrivez le rôle tiré au sort. Sur le jeu A de votre partenaire, prenez l’autre rôle. Dans phpMyAdmin, retrouvez vos deux lignes et expliquez pourquoi les deux fiches de jeu portent toujours le numéro de créateur de sam.

```mermaid
classDiagram
    Utilisateur "1" -- "0..*" Collaboration
    Jeu "1" -- "0..*" Collaboration
    class Collaboration {
        role
    }
```

6. `-- insert-game-b` · Imaginez un nouveau jeu, appelé **B**. Créez sa fiche avec un titre, une courte description, `b.jpg` dans `img_src` et votre identifiant comme `creator_id`.
7. `-- select-game-b` · Retrouvez B en cherchant votre numéro de compte dans `game.creator_id`. Relevez son numéro et vérifiez que `img_src` contient `b.jpg`.
8. `-- update-game-b-image` · Remplacez `b.jpg` par `b2.jpg` dans `img_src`. Ciblez le jeu B dans `WHERE` avec le numéro relevé à l’étape 7.
9. `-- select-games-after-update` · Affichez `id`, `title` et `img_src` pour A et B en utilisant leurs deux numéros. Comparez avec les étapes 2 et 7. Vérifiez que seule l’image de B a changé.
10. `-- select-partner-game-b` · Dès que votre partenaire a créé B, retrouvez-le par son numéro de créateur. Notez le numéro et lisez la description de ce jeu.

#### Aimer un jeu et échanger des commentaires

11. `-- insert-like` · Ajoutez une mention « J’aime » au jeu du catalogue choisi par votre partenaire. Dans `like`, indiquez votre `user_id` et le `game_id` relevé à l’étape 4. Retrouvez cette ligne dans phpMyAdmin avec ces deux numéros.

```mermaid
classDiagram
    Utilisateur "0..*" -- "0..*" Jeu : aime
```

12. `-- insert-question` · Sous ce même jeu, ajoutez un commentaire sur le détail que vous avez relevé. Par exemple, pour *Tadı damağımda*, que fait le joueur qui reste sur le pont du ferry ? Renseignez `label`, `user_id` et `game_id`.
13. `-- select-received-question` · Sous le jeu A que vous avez choisi, retrouvez la question de votre partenaire avec le numéro du jeu et celui de son auteur. D’autres binômes peuvent commenter le même jeu.
14. `-- insert-answer` · Répondez à sa question sous ce jeu avec votre propre numéro d’auteur.
15. `-- select-partner-answer` · Revenez au jeu A de votre partenaire. Retrouvez sa réponse à votre question par le numéro de ce jeu et celui de votre partenaire.
16. `-- insert-thanks` · Remerciez votre partenaire sous le même jeu.

```mermaid
classDiagram
    Utilisateur "1" -- "0..*" Commentaire : écrit
```

17. `-- insert-question-to-move` · Écrivez une autre question, destinée à son jeu B. Saisissez-la d’abord sous son jeu A.
18. `-- select-question-id` · Retrouvez le numéro de cette deuxième question par son texte, votre identifiant et le numéro de son jeu A.
19. `-- update-question-game` · Déplacez la question sur son jeu B en modifiant `game_id`. Ciblez le commentaire par son numéro.

#### Dernière lecture individuelle

20. `-- select-partner-game-a-comments` · Relisez l’échange de votre binôme sous le jeu A du partenaire. Filtrez sur le numéro du jeu et sur vos deux numéros d’auteur avec `user_id IN (..., ...)`. Triez par `created_on`, puis par `id`. Vérifiez la succession question, réponse, remerciement.
21. `-- select-partner-game-b-comments` · Avec les mêmes auteurs et le même tri, relisez les commentaires de son jeu B. Vérifiez que la question déplacée porte toujours le numéro relevé à l’étape 18.

```mermaid
classDiagram
    Jeu "1" -- "0..*" Commentaire : reçoit
```

Gardez les deux derniers résultats pour les [jointures de l’après-midi](session_07_steam_X75B.md).
