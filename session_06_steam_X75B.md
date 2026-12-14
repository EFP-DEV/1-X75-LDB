# X75 B — Steam

## Séance 6 — 08/12 — structure et MCD

Le groupe a construit la [base Steam collaborative](steam_collaborative.sql) et dessiné le modèle conceptuel des données.

## Séance 7 — 15/12 au matin — manipulation des données

### Lire le schéma Steam simplifié

Chaque jeu a une fiche qui indique son titre et le compte qui l’a créée. Les autres comptes peuvent collaborer au jeu, l’aimer et le commenter. En comptant les réactions associées à sa fiche, on obtient le nombre de mentions « J’aime » et de commentaires du jeu.

Le professeur importe [steam.sql](steam.sql) dans une base de classe vide. Ouvrez ce fichier pour lire le schéma de départ. Pour chacune des cinq tables, dites ce que représente une ligne, puis repérez les champs qui la relient aux autres tables.

| Table | Que représente une ligne ? | Champs à retrouver après `id` |
|---|---|---|
| `user` | Un compte de développeur (`dev`) ou d’éditeur (`edit`). | `type`, `nickname`, `full_name`, `email`, `password` (empreinte du mot de passe) |
| `game` | Un jeu dont un compte a créé la fiche. | `title`, `description`, `creator_id` (créateur de la fiche) |
| `collaboration` | La participation d’un compte à un jeu. | `game_id` (jeu), `user_id` (collaborateur) |
| `like` | Une mention « J’aime » sur un jeu. | `game_id` (jeu aimé), `user_id` (compte qui l’aime), `created_on` |
| `comment` | Un message écrit sous la fiche d’un jeu. | `label` (texte), `game_id` (jeu commenté), `user_id` (auteur), `created_on` |

Dans chaque table, `PRIMARY KEY (id)` identifie une ligne et `AUTO_INCREMENT` attribue son numéro à l’insertion. Dans `game`, repérez le titre obligatoire et la description facultative. Dans `like` et `comment`, repérez la date renseignée par défaut. Pour retrouver le créateur d’une fiche de jeu, cherchez dans `user` le compte dont l’`id` correspond au `creator_id` du jeu.

**Vérifier au tableau.** Sam (compte 11) crée le jeu 41. Léa (compte 12) y collabore et y écrit le commentaire 301. En binôme, placez ces quatre numéros dans `game`, `collaboration` et `comment`. Si Léa déplace son message sous le jeu 42, quelle valeur change ? Montrez comment retrouver le même commentaire et son auteur après le déplacement.

### Pourquoi un champ `type` dans `user` ?

Dans la base construite en classe, les développeurs et les éditeurs avaient des tables distinctes. Pour cet exercice, on enregistre les mêmes informations pour les deux rôles dans une seule table, `user`. Un studio a un nom, un pseudo, une adresse e-mail et un mot de passe. Si ce même studio est éditeur au lieu d’être développeur, seule la valeur du champ `type` change. Elle passe de `dev` à `edit`.

Est-ce que ça vous semble logique de regrouper les développeurs et les éditeurs dans la même table et de distinguer leur rôle avec le champ `type` ?

Quelqu’un voit-il une limite à cette façon de représenter les rôles ?

Le studio de Sam développe le jeu 41 et édite le jeu 42 avec le même compte. Si Sam remplace `dev` par `edit` dans `user.type`, comment saura-t-on encore qu’il a développé le jeu 41 ? Quelle table relie déjà son compte à chacun des jeux ?

<details>
<summary>Conclusion à ouvrir après la discussion</summary>

Le rôle dépend du jeu auquel le studio participe. Le professeur modifie la base commune en direct pour déplacer `user.type` vers `collaboration.role`. Dans phpMyAdmin, ouvrez la structure des deux tables après la démonstration. Où enregistrerez-vous le pseudo de Sam ? Où enregistrerez-vous son rôle pour le jeu 41 et son rôle pour le jeu 42 ?

</details>

### Tirage des rôles et création des comptes

Tirez au sort votre rôle pour votre premier jeu (`dev` ou `edit`) et notez-le. Créez votre compte avec un nom, un pseudo et une adresse fictifs. Dans phpMyAdmin, envoyez les deux requêtes ensemble pour créer le compte et lire son numéro.

```sql
INSERT INTO `user` (full_name, nickname, email, password)
VALUES ('Studio du Canal', 'sam', 'sam@example.org', '!');

SELECT LAST_INSERT_ID() AS mon_id;
```

Notez la valeur de `mon_id`. Pour les séances sur Steam, ce numéro vous identifie auprès de la classe et dans les requêtes.

### Mise en place commune

En binôme, chacun crée son premier jeu, appelé **A** dans la suite de l’exercice. Choisissez son titre et remplacez les points de suspension par votre numéro de compte. Envoyez les deux requêtes ensemble.

```sql
INSERT INTO `game` (title, creator_id)
VALUES ('Traversée', ...);

SELECT LAST_INSERT_ID() AS mon_jeu_a;
```

Enregistrez ensuite votre participation à ce jeu. Remplacez les deux numéros de l’exemple par ceux de votre compte et de votre jeu A, puis indiquez le rôle tiré au sort.

```sql
INSERT INTO `collaboration` (user_id, game_id, `role`)
VALUES (11, 41, 'dev');
```

### Travail individuel · 1 h 15 à 1 h 30

Remettez votre [fichier de requêtes](exo/session_07/session_07_steam_a_completer.sql) sous le nom `session_07_steam.sql`. Le travail à remettre commence une fois votre rôle enregistré sur votre jeu A. Les deux premiers modèles sont fournis. Remplacez les valeurs par les vôtres, puis écrivez chaque requête sous sa référence. Utilisez les numéros lus dans vos résultats.


#### Retrouver les deux comptes et les deux jeux

1. `-- select-user-id` · Utilisez votre numéro de compte pour vérifier votre pseudo.
2. `-- select-game-id` · Utilisez votre numéro de compte pour retrouver votre jeu. Notez son numéro et son titre.

```mermaid
classDiagram
    Utilisateur "1" -- "0..*" Jeu : crée
```

3. `-- select-partner-user-id` · Échangez vos numéros de compte. Affichez le pseudo de votre partenaire à partir du numéro reçu.
4. `-- select-partner-game-id` · Retrouvez son jeu A avec son numéro de compte. Attendez que chacun ait noté les deux numéros de jeu avant de continuer.

#### Collaborer au jeu du partenaire et créer un second jeu

5. `-- insert-collaboration` · Inscrivez votre participation au jeu A de votre partenaire avec l’autre rôle. Dans phpMyAdmin, affichez les lignes de `collaboration` portant votre `user_id`. Montrez sur quel jeu vous êtes développeur et sur quel jeu vous êtes éditeur.

```mermaid
classDiagram
    Utilisateur "1" -- "0..*" Collaboration
    Jeu "1" -- "0..*" Collaboration
    class Collaboration {
        role
    }
```

6. `-- insert-game-b` · Créez votre jeu B avec un autre titre, une courte description et votre identifiant comme `creator_id`.
7. `-- select-own-games` · Retrouvez vos deux jeux par votre numéro de compte. Affichez leurs numéros, titres et descriptions.
8. `-- update-game-b-description` · Modifiez la description de B en ciblant son numéro.
9. `-- select-own-games-after-update` · Relisez vos deux jeux et vérifiez que seule la description de B a changé.
10. `-- select-partner-games` · Retrouvez les deux jeux de votre partenaire avec son numéro de compte. Identifiez A par le numéro noté à l’étape 4 et relevez celui de B.

#### Aimer un jeu et échanger des commentaires

11. `-- insert-like` · Aimez son jeu A. Dans `like`, indiquez votre `user_id` et son `game_id`.

```mermaid
classDiagram
    Utilisateur "0..*" -- "0..*" Jeu : aime
```

12. `-- insert-question` · Posez une question sous son jeu A.
13. `-- select-received-question` · Lisez la question reçue sous votre propre jeu A.
14. `-- insert-answer` · Répondez à votre partenaire sous votre jeu A.
15. `-- select-partner-answer` · Relisez les commentaires de son jeu A pour retrouver sa réponse à votre question.
16. `-- insert-thanks` · Remerciez votre partenaire sous son jeu A.

```mermaid
classDiagram
    Utilisateur "1" -- "0..*" Commentaire : écrit
```

17. `-- insert-question-to-move` · Écrivez une autre question, destinée à son jeu B. Saisissez-la d’abord sous son jeu A.
18. `-- select-question-id` · Retrouvez le numéro de cette deuxième question par son texte, votre identifiant et le numéro de son jeu A.
19. `-- update-question-game` · Déplacez la question sur son jeu B en modifiant `game_id`. Ciblez le commentaire par son numéro.

#### Dernière lecture individuelle

20. `-- select-partner-game-a-comments` · Relisez les commentaires de son jeu A par date puis par numéro. Vérifiez la succession question, réponse, remerciement.
21. `-- select-partner-game-b-comments` · Relisez de même les commentaires de son jeu B. Vérifiez que la question déplacée porte toujours le numéro relevé à l’étape 18.

```mermaid
classDiagram
    Jeu "1" -- "0..*" Commentaire : reçoit
```

Gardez les deux derniers résultats pour les [jointures de l’après-midi](session_07_steam_X75B.md).
