# X75 B · 15 décembre après-midi · Interroger la base Steam

## Réunir les cinq mini-MCD du matin

Reprenez les [cinq mini-MCD et les deux lectures finales](session_06_steam_X75B.md). Au tableau, commencez par « Un utilisateur publie une actualité ». Lisez les multiplicités dans les deux sens. Raccordez ensuite les quatre autres traits aux classes déjà présentes. Pour « aime », indiquez la date de la mention sur une classe d’association. Pour chaque trait, relevez dans le [schéma SQL](steam.sql) les colonnes qui le matérialisent.

## Construire cinq requêtes avec le professeur

Consignez les cinq requêtes dans `requetes_steam.sql`. Utilisez les identifiants de votre binôme. Avant chaque jointure, montrez sur le dessin où se trouve la valeur à afficher.

1. **Qui a publié votre actualité A ?** Partez de son numéro et ajoutez le pseudo de son auteur. Remplacez les points de suspension par le numéro relevé le matin.

   ```sql
   SELECT e.title, u.nickname
   FROM events AS e
   JOIN `user` AS u ON u.id = e.user_id
   WHERE e.post_id = ...;
   ```

2. **Qui a écrit les commentaires sous l’actualité A de votre partenaire ?** Affichez leur texte et le pseudo de chaque auteur. Triez par date puis par numéro de commentaire. Comparez la deuxième ligne avec la réponse du matin.
3. **Quelle actualité avez-vous aimée ?** Partez de votre identifiant dans `like` et rejoignez `events` pour afficher le titre. Vous devez retrouver A.
4. **Quels sont les deux premiers commentaires sous l’actualité que vous avez aimée ?** Prolongez la requête précédente jusqu’au commentaire, puis jusqu’à son auteur. Affichez le titre, le texte et le pseudo. Départagez les dates identiques par le numéro du commentaire et limitez le résultat à deux lignes. Vérifiez la question et la réponse.
5. **Combien de mentions chacune des deux actualités de votre partenaire a-t-elle reçues ?** Partez de ses actualités et gardez B avec un `LEFT JOIN`. Regroupez par actualité et comparez `COUNT(*)` avec `COUNT(l.user_id)`, où `l` désigne la table des mentions. Expliquez le résultat pour A (une mention) et B (zéro).

**Justification.** Expliquez pourquoi le couple utilisateur–actualité est unique dans `like` et peut se répéter dans `comment`. Où conserver le pseudo pour ne devoir le corriger qu’une fois ?

## Seconde moitié · Travail individuel

Le professeur intervient trois fois sur la base commune. Après chaque intervention, écrivez vos propres `SELECT` dans `requetes_steam.sql`. Utilisez les numéros d’actualité inscrits au tableau pour suivre le même lot d’une requête à la suivante. Gardez les versions successives. Pour chaque écart, notez en commentaire le numéro d’une actualité qui le prouve.

### Après la première intervention · Avons-nous reçu toutes les actualités ?

1. **Réception.** Le professeur sélectionne trois actualités du matin et ajoute trois nouvelles actualités. Écrivez un `SELECT` sur `events` qui retrouve les six numéros annoncés et affiche leur titre, leur date et le numéro du jeu. Triez de la plus récente à la plus ancienne. Quel numéro vient en tête ? Quels numéros portent le même titre ? Quel champ permet de désigner une seule de ces actualités ?
2. **Affichage sur Steam.** Reprenez votre requête et ajoutez le titre du jeu sur chaque ligne. Avant de l’exécuter, notez combien d’actualités vous attendez. Comparez les numéros des deux listes. Si un numéro manque, écrivez un second `SELECT` qui garde toutes les actualités et affiche côte à côte le numéro de jeu reçu et celui retrouvé dans `games`. Quelles valeurs lisez-vous sur la ligne qui explique l’écart ?
3. **Champs reçus.** Sur les trois nouvelles actualités, affichez le titre, sa longueur avec `CHAR_LENGTH` et le résultat de `title IS NULL`. Que contient le titre qui occupe zéro caractère ? Une autre actualité se termine au milieu d’une phrase. Comparez-la au texte reçu ci-dessous et à la longueur prévue pour `events.title`. Quel texte pouvez-vous retrouver en interrogeant la base ?
4. **Classement.** Dans la table `like`, filtrez sur les trois nouveaux `post_id`. Regroupez les mentions « J’aime » par actualité et affichez chaque `post_id` avec son total (`COUNT(*)`). Triez du total le plus grand au plus petit. Pour conserver ces trois totaux, un bit suffit-il ? Un entier suffit-il ? Faut-il une chaîne ? Reprenez le tri avec `ORDER BY CAST(COUNT(*) AS CHAR) DESC`. Où apparaît le nombre 10 dans chacun des deux classements ?

Voici le texte reçu pour l’actualité la plus récente.

> Maintenance des serveurs européens du tournoi de décembre. La réouverture est prévue après la mise à jour des serveurs de jeu.

### Après la deuxième intervention · Que donne la même jointure ?

1. Rejouez votre jointure entre actualités et jeux. Comparez les numéros et les titres avec votre relevé précédent. Quelle ligne explique la différence ? Écrivez un `SELECT` sur `games` pour retrouver le jeu correspondant. Appelez ce jeu **C**. Quel numéro figurait déjà dans `events` avant l’intervention ?
2. Comptez les actualités du lot pour A, B et C. Vérifiez le total avec votre liste des six numéros. Expliquez pourquoi l’ajout de C a changé le résultat de la jointure alors que personne n’a modifié l’actualité du 15.

### Après la troisième intervention · Quelle annonce a reçu une nouvelle réaction ?

1. Reprenez le comptage de la cinquième requête pour les deux actualités du partenaire. Comparez avec votre premier relevé et donnez le `post_id` dont le compteur a changé.
2. En repartant de cette annonce, retrouvez le pseudo de la personne qui vient de l’aimer. Affichez aussi le numéro du jeu pour vérifier que l’annonce est toujours au même endroit.
3. Revenez à l’actualité du 15. Expliquez ce que vérifie `NOT NULL` sur `events.game_id`, puis nommez les deux colonnes qu’une clé étrangère devrait relier pour garantir que le jeu existe au moment de publier.
