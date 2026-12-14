# X75 B · 15 décembre après-midi · Interroger la base Steam

## Réunir les cinq mini-MCD du matin

Reprenez les [cinq mini-MCD et les deux lectures finales](session_06_steam_X75B.md). Au tableau, commencez par « Sam a créé la fiche du jeu que j’ai choisi ». Ajoutez la collaboration avec son rôle, la mention « J’aime » avec sa date et les deux associations du commentaire. Lisez chaque trait dans les deux sens. Retrouvez dans les cinq tables les colonnes qui matérialisent chaque association. Montrez les deux participations de votre compte et expliquez pourquoi le rôle figure sur `Collaboration`.

## Construire cinq requêtes avec le professeur

Consignez les cinq requêtes dans `requetes_steam.sql`. Utilisez les identifiants de votre binôme. Avant chaque jointure, montrez sur le dessin où se trouve la valeur à afficher.

1. **Qui a créé les fiches de vos jeux A et B ?** Affichez les deux titres avec le pseudo de leur créateur. Sur quelle ligne retrouvez-vous `sam` ? Sur laquelle retrouvez-vous votre pseudo ?

   ```sql
   SELECT g.title, u.nickname
   FROM `game` AS g
   JOIN `user` AS u ON u.id = g.creator_id
   WHERE g.id IN (..., ...);
   ```

2. **Qui a écrit la réponse sous le jeu A de votre partenaire ?** Retrouvez les commentaires de votre binôme sous ce jeu. Filtrez sur le jeu et sur vos deux numéros d’auteur. Affichez le texte et le pseudo, puis triez par date et par numéro de commentaire. Comparez la deuxième ligne avec la réponse du matin.
3. **Quel jeu avez-vous aimé et quel rôle y avez-vous joué ?** Partez de votre identifiant dans `like` et rejoignez `game` pour afficher le titre. Ajoutez `collaboration` pour afficher votre rôle sur ce jeu. Quels sont les deux identifiants à faire correspondre pour retrouver la bonne participation ? Comparez le résultat avec votre inscription au jeu A du partenaire ce matin.
4. **Quels sont les deux premiers commentaires de votre binôme sous le jeu que vous avez aimé ?** Partez de votre mention. Ajoutez les commentaires du jeu et leurs auteurs. Gardez les commentaires de vos deux comptes. Affichez le titre, le texte et le pseudo. Triez par date puis par numéro de commentaire et limitez le résultat à deux lignes. Vérifiez la question et la réponse.
5. **Combien de mentions la classe a-t-elle données à chacun des sept jeux de sam ?** Partez des jeux dont sam est le créateur et ajoutez le jeu B de votre partenaire à la sélection. Gardez les huit jeux avec un `LEFT JOIN`, puis regroupez par jeu. Comparez `COUNT(*)` avec `COUNT(l.user_id)`, où `l` désigne la table des mentions. Triez les jeux du plus aimé au moins aimé. Quel comptage donne zéro pour B ? Pour les sept jeux de sam, la somme des mentions correspond-elle au nombre d’élèves qui ont ajouté leur « J’aime » ?

**Justification.** Dans `like`, que désignent `id`, `user_id` et `game_id` sur la ligne de votre mention « J’aime » ? Où conserver le pseudo pour ne devoir le corriger qu’une fois ?

## Seconde moitié · Travail individuel

Le professeur intervient trois fois sur la base commune. Après chaque intervention, écrivez vos propres `SELECT` dans `requetes_steam.sql`. Gardez les versions successives. Pour chaque écart, relevez le numéro du jeu qui le prouve.

### Après la première intervention · Retrouve-t-on toutes les fiches de jeu ?

1. **Réception.** Le professeur retient les deux jeux A choisis par un binôme et le jeu B de l’un de ses membres, puis ajoute trois jeux. À partir des six numéros indiqués au tableau, affichez `id`, `title` et `creator_id` dans l’ordre décroissant des numéros. Quels jeux portent le même titre ? Comment en désigner un seul ?
2. **Affichage du créateur.** Ajoutez le pseudo du créateur à la requête. Combien de jeux attendez-vous ? Comparez les numéros obtenus avec les six numéros de départ. Si un jeu manque, gardez toutes les fiches avec un `LEFT JOIN`. Affichez côte à côte le numéro de créateur inscrit dans la fiche et le numéro de compte trouvé.
3. **Titres reçus.** Pour les trois nouveaux jeux, affichez le titre, sa longueur avec `CHAR_LENGTH` et le résultat de `title IS NULL`. Que contient le titre de longueur zéro ? Le dernier titre fourni au professeur était *Les Cartographes des îles oubliées*. Comparez ce texte au titre enregistré et à la capacité de `game.title`. Pouvez-vous retrouver la fin du titre dans cette colonne ?
4. **Classement.** Dans `like`, filtrez sur les trois nouveaux `game_id`. Comptez les mentions par jeu et triez les totaux du plus grand au plus petit. Pour représenter les trois valeurs obtenues, un bit suffit-il ? Un entier suffit-il ? Faut-il une chaîne ? Justifiez le premier type suffisant. Reprenez le tri avec `ORDER BY CAST(COUNT(*) AS CHAR) DESC`. Où apparaît 10 dans chaque classement ?

### Après la deuxième intervention · Que donne la même jointure ?

1. Rejouez la jointure entre jeux et créateurs. Quel jeu retrouve-t-on ? Quel pseudo apparaît sur sa ligne ? Retrouvez ce compte dans `user` et comparez son numéro avec le `creator_id` relevé avant l’intervention.
2. Comptez les jeux du lot par créateur. Vérifiez que le total correspond aux six numéros. Expliquez comment l’ajout d’un compte a changé le résultat de la jointure.

### Après la troisième intervention · Quel jeu a reçu une mention ?

1. Reprenez la cinquième requête avec le numéro du jeu B indiqué au tableau. Comparez les huit totaux avec ceux relevés par le binôme de démonstration avant les interventions. Quel compteur a changé ?
2. Retrouvez le pseudo de la personne qui a aimé ce jeu et affichez le titre du jeu sur la même ligne.
3. Reprenez la fiche du jeu dont le créateur a été ajouté lors de la deuxième intervention. Quelle valeur figurait déjà dans `game.creator_id` ? Expliquez le rôle de `NOT NULL` sur cette colonne et montrez, dans le résultat de la jointure, comment vous identifiez le compte correspondant.
