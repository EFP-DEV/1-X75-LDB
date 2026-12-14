# X75 B · 15 décembre après-midi · Relire la base Steam

Gardez la base de ce matin ouverte dans phpMyAdmin. Enregistrez une copie du [fichier de travail](exo/session_07/requetes_steam_a_completer.sql) sous le nom `requetes_steam.sql`. Copiez les sept lignes d’identifiants de votre fichier du matin en haut de cette copie. Vous allez reprendre vos `SELECT`, une table à la fois.

## Tom Scott · Que contiendront les articles ?

Ce matin, vous avez déplacé un commentaire du jeu A vers le jeu B. Dans la vidéo, Tom Scott veut modifier la mise en forme de 5 000 articles avec un seul `UPDATE`. À l’arrêt sur la requête, prenez 30 secondes à deux pour prédire ce que les lecteurs verront en ouvrant un article. Comparez votre réponse avec la suite du récit. [The Worst Typo I Ever Made](https://www.youtube.com/watch?v=X6NJkWbM1xk)

De retour dans Steam, que va afficher chacune des deux colonnes de cette requête ?

```sql
SELECT title, 'title' FROM game LIMIT 3;
```

Annoncez votre prédiction, puis vérifiez-la dans phpMyAdmin. En vous appuyant sur un titre affiché, expliquez ce que changent les apostrophes.

## Réunir les cinq mini-MCD du matin

Reprenez les [cinq mini-MCD et les deux lectures finales](session_06_steam_X75B.md). Au tableau, commencez par « Sam a créé la fiche du jeu que j’ai choisi ». Ajoutez la collaboration avec son rôle, la mention « J’aime » avec sa date et les deux associations du commentaire. Lisez chaque trait dans les deux sens. Retrouvez dans les cinq tables les colonnes qui matérialisent chaque association. Montrez les deux participations de votre compte et expliquez pourquoi le rôle figure sur `Collaboration`.

**Où voit-on les « J’aime » sur le dessin ?** Un utilisateur peut aimer zéro, un ou plusieurs jeux. Un jeu peut être aimé par zéro, un ou plusieurs utilisateurs. Placez `0..*` à chaque extrémité du trait « aime ». Dans le MCD, ce trait représente directement l’association plusieurs-à-plusieurs entre Utilisateur et Jeu.

Ce matin, quand vous avez aimé le jeu de votre partenaire, quels deux numéros avez-vous mis sur la même ligne ? Montrez sur le dessin ce que cette ligne représente.

En passant au modèle logique relationnel (MLD), on traduit « aime » par une table d’association. Vous l’avez utilisée ce matin sous le nom de `like`. Chaque ligne relie un utilisateur (`user_id`) à un jeu (`game_id`). La valeur de `created_on` indique quand cet utilisateur a aimé ce jeu.

## Première partie · Retrouver les résultats du binôme

**Où est passée ma deuxième question ?** Relancez les deux dernières lectures du matin sur les jeux A et B de votre partenaire. Sous A, retrouvez votre question, sa réponse et votre remerciement. Sous B, montrez la question déplacée et comparez son numéro avec celui que vous aviez relevé à l’étape 18. Si un résultat manque, reprenez cette étape avec votre partenaire. [Lectures du matin](session_06_steam_X75B.md#dernière-lecture-individuelle)

**Qui m’a répondu ?** Sous A, repérez le texte que vous aviez conservé. Lisez le `user_id` de cette ligne. Reprenez `select-partner-user-id` avec ce numéro pour afficher le pseudo de l’auteur. Sur le dessin du matin, montrez le lien « écrit » que vous venez de suivre.

**Qui a créé les fiches de mes jeux A et B ?** Reprenez `select-games-after-update` avec vos deux numéros et affichez `id`, `title` et `creator_id`. Cherchez chaque numéro de créateur avec le même `SELECT` sur `user`. À quel jeu correspond le pseudo de sam ? Auquel correspond le vôtre ?

**Quel rôle avais-je sur le jeu que j’ai aimé ?** Dans le fichier de travail, remplacez les points de suspension par votre numéro de compte. La première lecture retrouve le numéro du jeu aimé. Dans la seconde, repérez votre participation sur ce même jeu et lisez le rôle. Vérifiez-le dans les deux lignes que vous avez insérées ce matin à l’étape 5.

À deux, choisissez l’une de ces recherches. L’un annonce le résultat qu’il attend, l’autre le retrouve à l’écran et montre quel numéro lui a permis de passer d’une table à l’autre. Inversez les rôles pour une deuxième recherche.

## Seconde partie · Relire après chaque intervention du professeur

1. **Trois jeux arrivent.** Le professeur affiche les numéros de six jeux, dont les trois qu’il vient d’ajouter. Reprenez votre lecture de `game` avec ces six numéros dans `IN (...)`. Deux fiches portent le même titre. Montrez comment distinguer l’ancienne de la nouvelle. Sur la troisième fiche ajoutée, lisez `creator_id`. Utilisez ce numéro dans votre recherche de compte et gardez le nombre de lignes retournées pour la comparaison suivante.
2. **Le compte du créateur arrive.** Relancez exactement la même recherche de compte. Quel pseudo apparaît maintenant ? Relisez la fiche du jeu. Quel numéro de créateur figurait déjà dessus ?
3. **Un compte aime le jeu B de démonstration.** Avant que le professeur ajoute la mention, affichez `user_id` et `game_id` dans `like` en filtrant sur le numéro de ce B. Gardez le nombre de lignes affichées. Après son signal, relancez la même lecture. Quel compte apparaît ? Utilisez son numéro pour retrouver son pseudo dans `user`.

Pour terminer, montrez un résultat qui a changé entre deux lectures identiques et expliquez quelle ligne le professeur a ajoutée entre les deux.
