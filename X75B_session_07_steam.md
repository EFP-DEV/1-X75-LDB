# X75 B · 15 décembre après-midi · Relire la base Steam

Gardez la base de ce matin ouverte dans phpMyAdmin. Enregistrez une copie du [fichier de travail](exo/session_07/requetes_steam_a_completer.sql) sous le nom `requetes_steam.sql`. Copiez les sept lignes d’identifiants de votre fichier du matin en haut de cette copie. Vous allez reprendre vos `SELECT`, une table à la fois.

Repensez à la [vidéo de Tom Scott vue ce matin](X75B_session_06_steam.md#tom-scott--que-contiendront-les-articles-). Dans Steam, que va afficher chacune des deux colonnes de cette requête ?

```sql
SELECT title, 'title' FROM game LIMIT 3;
```

Annoncez votre prédiction, puis vérifiez-la dans phpMyAdmin. En vous appuyant sur un titre affiché, expliquez ce que changent les apostrophes.

## Réunir les cinq mini-MCD du matin

Au tableau, recopiez le [premier mini-MCD de l’étape 2 du matin](X75B_session_06_steam.md#choisir-deux-jeux-du-catalogue-en-binôme).

```mermaid
classDiagram
    Utilisateur "1" -- "0..*" Jeu : crée
```

Lisez cette association dans les deux sens.

- Un utilisateur peut créer zéro, une ou plusieurs fiches de jeu. Le `0..*` se lit du côté de `Jeu`.
- Chaque fiche de jeu a un seul créateur. Le `1` se lit du côté d’`Utilisateur`.

Dans la phrase « Sam a créé la fiche du jeu que j’ai choisi », quel rectangle représente Sam ? Lequel représente le jeu A ?

Complétez ce dessin avec les quatre autres mini-MCD du matin. Lorsqu’une classe existe déjà au tableau, réutilisez son rectangle.

1. **Étape 5.** Ajoutez `Collaboration` avec son attribut `role`. Reliez cette classe à `Utilisateur` et à `Jeu`.
2. **Étape 11.** Tracez un deuxième trait entre `Utilisateur` et `Jeu`. Nommez-le « aime ». Pour montrer que chaque mention « J’aime » a sa propre date, reliez le milieu de ce trait par des pointillés à un rectangle `Mention` contenant l’attribut `date`.
3. **Étape 16.** Ajoutez `Commentaire` et reliez `Utilisateur` à `Commentaire` par le trait « écrit ».
4. **Étape 21.** Reliez `Jeu` au même rectangle `Commentaire` par le trait « reçoit ».

Pour chaque trait ajouté, recopiez les multiplicités du mini-MCD et lisez l’association dans les deux sens. Appuyez-vous sur les [deux lectures finales du matin](X75B_session_06_steam.md#dernière-lecture-individuelle) pour montrer qui a écrit la deuxième question et quel jeu l’a reçue après son déplacement.

Dans les cinq tables, retrouvez les colonnes qui correspondent à chaque association. Montrez les deux lignes de `collaboration` qui portent votre numéro de compte et expliquez pourquoi le rôle figure sur `Collaboration`.

**Où voit-on les « J’aime » sur le dessin ?** Un utilisateur peut aimer zéro, un ou plusieurs jeux. Un jeu peut être aimé par zéro, un ou plusieurs utilisateurs. Placez `0..*` à chaque extrémité du trait « aime ». Dans le MCD, ce trait représente directement l’association plusieurs-à-plusieurs entre Utilisateur et Jeu.

Ce matin, quand vous avez aimé le jeu de votre partenaire, quels deux numéros avez-vous mis sur la même ligne ? Montrez sur le dessin ce que cette ligne représente.

En passant au modèle logique relationnel (MLD), on traduit « aime » par une table d’association. Vous l’avez utilisée ce matin sous le nom de `like`. Chaque ligne relie un utilisateur (`user_id`) à un jeu (`game_id`). La valeur de `created_on` indique quand cet utilisateur a aimé ce jeu.

## MCD complet de Steam

![Diagramme de classes UML de Steam réunissant les cinq mini-MCD du matin](asset/mcd_steam_X75B.svg)
