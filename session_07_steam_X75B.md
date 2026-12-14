# X75 B · 15 décembre après-midi · Interroger la base Steam

## Réunir les cinq mini-MCD du matin

Reprenez les [cinq mini-MCD et les deux lectures finales](session_06_steam_X75B.md). Au tableau, commencez par « Sam a créé la fiche du jeu que j’ai choisi ». Ajoutez la collaboration avec son rôle, la mention « J’aime » avec sa date et les deux associations du commentaire. Lisez chaque trait dans les deux sens. Retrouvez dans les cinq tables les colonnes qui matérialisent chaque association. Montrez les deux participations de votre compte et expliquez pourquoi le rôle figure sur `Collaboration`.

## Construire cinq requêtes avec le professeur

Enregistrez une copie du [fichier de travail de l’après-midi](exo/session_07/requetes_steam_a_completer.sql) sous le nom `requetes_steam.sql`. Copiez les sept lignes de `id_sam` à `id_jeu_b_partenaire` du fichier du matin et collez-les à la place des sept lignes vides en haut de ce fichier. Dans chaque requête, utilisez les numéros inscrits après le signe `=`. Avant chaque jointure, montrez sur le dessin où se trouve la valeur à afficher.

Après chaque `SELECT`, inscrivez le nombre de lignes du résultat dans `lignes_retournees`, même s’il vaut zéro. Pour un comptage par jeu, ce nombre indique combien de jeux figurent dans le résultat. Lisez ensuite sur chaque ligne le total calculé pour ce jeu.

1. **Qui a créé les fiches de vos jeux A et B ?** Sous `-- select-game-creators`, remplacez les points de suspension par les numéros de vos jeux A et B. Affichez les deux titres avec le pseudo de leur créateur. Sur quelle ligne retrouvez-vous `sam` ? Sur laquelle retrouvez-vous votre pseudo ?

   ```sql
   SELECT g.title, u.nickname
   FROM `game` AS g
   JOIN `user` AS u ON u.id = g.creator_id
   WHERE g.id IN (..., ...);
   ```

2. **Qui a écrit la réponse sous le jeu A de votre partenaire ?** Sous `-- select-comment-authors`, retrouvez les commentaires de votre binôme sous ce jeu. Filtrez sur le jeu et sur vos deux numéros d’auteur. Affichez le texte et le pseudo, puis triez par date et par numéro de commentaire. Sur la deuxième ligne, retrouvez-vous ensemble la réponse et le pseudo relevés ce matin ?
3. **Quel jeu avez-vous aimé et quel rôle y avez-vous joué ?** Sous `-- select-liked-game-role`, partez de votre identifiant dans `like` et rejoignez `game` pour afficher le titre. Ajoutez `collaboration` pour afficher votre rôle sur ce jeu. Quels sont les deux identifiants à faire correspondre pour retrouver la bonne participation ? Comparez le résultat avec votre inscription au jeu A du partenaire ce matin.
4. **Quels sont les deux premiers commentaires de votre binôme sous le jeu que vous avez aimé ?** Sous `-- select-first-two-comments`, partez de votre mention. Ajoutez les commentaires du jeu et leurs auteurs. Gardez les commentaires de vos deux comptes. Affichez le titre, le texte et le pseudo. Triez par date puis par numéro de commentaire et limitez le résultat à deux lignes. Vérifiez la question et la réponse.
5. **Combien de mentions la classe a-t-elle données à chacun des sept jeux de sam ?** Sous `-- select-game-like-counts`, partez des jeux dont sam est le créateur et ajoutez le jeu B de votre partenaire à la sélection. Gardez les huit jeux avec un `LEFT JOIN`, puis regroupez par jeu. Affichez le numéro, le titre et les deux comptages `COUNT(*)` et `COUNT(l.user_id)`, où `l` désigne la table des mentions. Triez les jeux du plus aimé au moins aimé. Quel comptage donne zéro pour B ? Pour les sept jeux de sam, la somme des mentions correspond-elle au nombre d’élèves qui ont ajouté leur « J’aime » ?

Avant la première intervention, notez le numéro du **jeu B du binôme de démonstration** et son nombre de mentions affiché au tableau.

**Justification.** Dans `like`, que désignent `id`, `user_id` et `game_id` sur la ligne de votre mention « J’aime » ? Où conserver le pseudo pour ne devoir le corriger qu’une fois ?

## Seconde moitié · Travail individuel

Le professeur intervient trois fois sur la base commune. Après chaque intervention, écrivez vos propres `SELECT` sous les repères correspondants pour conserver les versions successives.

### Après la première intervention · Retrouve-t-on toutes les fiches de jeu ?

1. **Réception.** Le professeur retient les deux jeux A du binôme de démonstration et le jeu B suivi au tableau, puis ajoute trois jeux. Vous avez déjà le numéro du jeu B. Ajoutez les cinq autres dans le bloc « Intervention 1 ». Sous `-- select-six-games`, affichez `id`, `title` et `creator_id` pour ces six jeux dans l’ordre décroissant des numéros. Quels jeux portent le même titre ? Comment en désigner un seul ?
2. **Affichage du créateur.** Combien de jeux attendez-vous ? Sous `-- select-six-games-inner-join`, ajoutez le pseudo du créateur avec un `JOIN`. Comparez les numéros obtenus avec les six numéros de départ. Sous `-- select-six-games-left-join`, gardez toutes les fiches avec un `LEFT JOIN`. Pour le jeu absent du premier résultat, relevez côte à côte le numéro de créateur inscrit dans la fiche et le numéro de compte trouvé.
3. **Titres reçus.** Sous `-- select-new-game-titles`, affichez pour les trois nouveaux jeux leur numéro, leur titre, sa longueur avec `CHAR_LENGTH` et le résultat de `title IS NULL`. Que contient le titre de longueur zéro ? Le dernier titre fourni au professeur était *Les Cartographes des îles oubliées*. Comparez ce texte au titre enregistré et à la capacité de `game.title`. Pouvez-vous retrouver la fin du titre dans cette colonne ?
4. **Classement.** Sous `-- select-like-counts-numeric`, filtrez sur les trois nouveaux `game_id` dans `like`. Comptez les mentions par jeu et triez les totaux du plus grand au plus petit. Pour représenter les trois valeurs obtenues, un bit suffit-il ? Un entier suffit-il ? Faut-il une chaîne ? Justifiez le premier type suffisant. Sous `-- select-like-counts-text`, reprenez le tri avec `ORDER BY CAST(COUNT(*) AS CHAR) DESC`. Où apparaît 10 dans chaque classement ?

### Après la deuxième intervention · Que donne la même jointure ?

1. Sous `-- select-six-games-inner-join-after-account`, reprenez la jointure interne de l’intervention 1 avec les mêmes six numéros. Retrouvez le jeu dont vous aviez noté l’absence et relevez le pseudo du créateur. Sous `-- select-new-creator-account`, cherchez ce pseudo dans `user` et comparez le numéro du compte avec le `creator_id` relevé avant l’intervention.
2. Sous `-- select-game-counts-by-creator`, comptez les jeux du lot par créateur. Vérifiez que le total correspond aux six numéros. Expliquez comment l’ajout d’un compte a changé le résultat de la jointure.

### Après la troisième intervention · Qui a aimé le jeu B de démonstration ?

1. Sous `-- select-game-like-counts-after-like`, reprenez la cinquième requête avec `id_jeu_b_demo`. Retrouvez ce jeu par son numéro. Combien de mentions a-t-il maintenant ? Comparez avec votre relevé initial.
2. Sous `-- select-game-and-like-author`, retrouvez le pseudo de la personne qui a aimé ce jeu et affichez le titre du jeu sur la même ligne.
3. Sous `-- select-game-and-creator-account`, reprenez la fiche du jeu dont le créateur a été ajouté lors de la deuxième intervention. Quelle valeur figurait déjà dans `game.creator_id` ? Expliquez le rôle de `NOT NULL` sur cette colonne et montrez, dans le résultat de la jointure, comment vous identifiez le compte correspondant.
