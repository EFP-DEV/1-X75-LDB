# X75 B — Steam

## Séance 6 — 08/12 — structure et MCD

Le groupe a construit la [base Steam collaborative](steam_collaborative.sql) et dessiné le modèle conceptuel des données.

## Séance 7 — 15/12 au matin — manipulation des données

Formez un binôme. Chacun représente un développeur ou un éditeur, publie deux actualités pour son jeu et échange avec son partenaire dans les commentaires.

### Mise en place commune

Importez une fois la [structure Steam](steam.sql) dans une base de classe vide. Chaque élève prépare son compte et un jeu en adaptant les deux insertions ci-dessous. Choisissez un pseudo distinct, un nom fictif et le rôle `dev` ou `edit`. Exécutez les deux requêtes dans cet ordre dans le même envoi à phpMyAdmin. `LAST_INSERT_ID()` reprend le numéro du compte que vous venez de créer.

```sql
INSERT INTO `user` (type, full_name, nickname, email, password)
VALUES ('dev', 'Studio du Canal', 'sam', 'sam@example.org', '!');

INSERT INTO `game` (title, user_id)
VALUES ('Traversée', LAST_INSERT_ID());
```

### Travail individuel · 1 h 15 à 1 h 30

Remettez votre [fichier de requêtes](exo/session_07/session_07_steam_a_completer.sql) sous le nom `session_07_steam.sql`. Le travail à remettre commence quand votre compte et votre jeu existent. Les deux premiers modèles sont fournis. Remplacez les valeurs par les vôtres, puis écrivez chaque requête sous sa référence. Utilisez les numéros lus dans vos résultats.


#### Retrouver les deux comptes et les deux jeux

1. `-- select-user-id` · Retrouvez votre compte par son pseudo.
2. `-- select-game-id` · Utilisez votre numéro de compte pour retrouver votre jeu. Notez son numéro et son titre.

```mermaid
classDiagram
    Utilisateur "1" -- "0..*" Jeu : crée
```

3. `-- select-partner-user-id` · Échangez vos pseudos. Retrouvez le numéro de compte de votre partenaire.
4. `-- select-partner-game-id` · Retrouvez le numéro et le titre de son jeu avec son numéro de compte.

#### Publier deux actualités et les retrouver

5. `-- insert-news-a` · Publiez votre actualité A. Renseignez son titre, son image, votre identifiant et le numéro de votre jeu.
6. `-- insert-news-b` · Publiez votre actualité B avec l’image b.jpg pour le même jeu.
7. `-- select-own-news` · Retrouvez vos deux actualités par votre numéro de compte. Relevez leurs numéros.

```mermaid
classDiagram
    class Actualite["Actualité"]
    Utilisateur "1" -- "0..*" Actualite : publie
```

8. `-- update-news-b-image` · Remplacez l’image de votre actualité B par b2.jpg en ciblant son numéro.
9. `-- select-own-news-after-update` · Relisez vos deux actualités et vérifiez que seule l’image de B a changé.
10. `-- select-partner-news` · Retrouvez les deux actualités de votre partenaire par son numéro de compte. Notez les numéros de A et de B.

#### Aimer une actualité et échanger des commentaires

11. `-- insert-like` · Aimez son actualité A.

```mermaid
classDiagram
    class Actualite["Actualité"]
    Utilisateur "0..*" -- "0..*" Actualite : aime
```

12. `-- insert-question` · Posez une question sous son actualité A.
13. `-- select-received-question` · Lisez la question reçue sous votre propre actualité A.
14. `-- insert-answer` · Répondez à votre partenaire sous votre propre actualité A.
15. `-- select-partner-answer` · Relisez les commentaires de son actualité A pour retrouver sa réponse à votre question.
16. `-- insert-thanks` · Remerciez votre partenaire sous son actualité A.

```mermaid
classDiagram
    Utilisateur "1" -- "0..*" Commentaire : écrit
```

17. `-- insert-question-to-move` · Écrivez une autre question, destinée à son actualité B. Saisissez-la d’abord sous son actualité A.
18. `-- select-question-id` · Retrouvez le numéro de cette deuxième question par son texte, votre identifiant et le numéro de son actualité A.
19. `-- update-question-news` · Déplacez cette question sur son actualité B en ciblant le numéro du commentaire.

#### Dernière lecture individuelle

20. `-- select-partner-news-a-comments` · Relisez les commentaires de son actualité A par date puis par numéro. Vérifiez la succession question, réponse, remerciement.
21. `-- select-partner-news-b-comments` · Relisez de même les commentaires de son actualité B. Expliquez à votre partenaire comment son numéro permet de reconnaître la question déplacée.

```mermaid
classDiagram
    class Actualite["Actualité"]
    Actualite "1" -- "0..*" Commentaire : reçoit
```


Gardez les deux derniers résultats pour les [jointures de l’après-midi](session_07_steam_X75B.md).
