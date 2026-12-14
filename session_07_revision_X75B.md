# X75 B · 15 décembre après-midi · Interroger la base Steam

## Première moitié · Démonstration du professeur

Nous reprenons la base Steam du matin. Le professeur choisit deux jeux de la classe, A et B, et trois de leurs actualités. Il inscrit au tableau les numéros des jeux et des actualités.

1. Il affiche les trois actualités, puis ajoute à chaque ligne la date et le numéro du jeu. Avant le tri, laquelle prévoyez-vous de lire en premier ?
2. Il ajoute le titre du jeu à côté du titre de l’actualité. Suivez le numéro d’un jeu depuis `events` jusqu’à `games`. Combien de lignes cette jointure doit-elle donner ?
3. Il prolonge la requête jusqu’aux usages des langues, puis jusqu’au nom de chaque langue. Où voyez-vous le même numéro d’actualité deux fois ? Que représente maintenant une ligne ?
4. Il garde uniquement les sous-titres français et affiche l’actualité la plus récente qui répond à cette demande. Quel filtre explique que l’actualité du 8 décembre cède la place à celle du 7 ?

## Seconde moitié · Travail individuel

Le professeur intervient trois fois sur la base commune. Après chaque intervention, écrivez vos propres `SELECT` dans `revision_steam.sql`. Utilisez les numéros d’actualité inscrits au tableau pour suivre le même lot d’une requête à la suivante. Gardez les versions successives. Pour chaque écart, notez en commentaire le numéro d’une actualité qui le prouve.

### Après la première intervention · Avons-nous reçu toutes les actualités ?

1. **Réception.** Trois actualités viennent s’ajouter aux trois du matin. Écrivez un `SELECT` sur `events` qui retrouve les six numéros annoncés et affiche leur titre, leur date et le numéro du jeu. Triez de la plus récente à la plus ancienne. Quel numéro vient en tête ? Quels numéros portent le même titre ? Quel champ permet de désigner une seule de ces actualités ?
2. **Affichage sur Steam.** Reprenez votre requête et ajoutez le titre du jeu sur chaque ligne. Avant de l’exécuter, notez combien d’actualités vous attendez. Comparez les numéros des deux listes. Si un numéro manque, écrivez un second `SELECT` qui garde toutes les actualités et affiche côte à côte le numéro de jeu reçu et celui retrouvé dans `games`. Quelles valeurs lisez-vous sur la ligne qui explique l’écart ?
3. **Champs reçus.** Sur les trois nouvelles actualités, affichez le titre, sa longueur avec `CHAR_LENGTH` et le résultat de `title IS NULL`. Que contient le titre qui occupe zéro caractère ? Une autre actualité se termine au milieu d’une phrase. Comparez-la au texte reçu ci-dessous et à la longueur prévue pour `events.title`. Quel texte pouvez-vous retrouver en interrogeant la base ?
4. **Classement.** Affichez les trois numéros et leurs nombres de réactions (`like_count`), du plus grand au plus petit. Pour conserver ces trois valeurs, un bit suffit-il ? Un entier suffit-il ? Faut-il une chaîne ? Pour vérifier votre choix, reprenez la requête en triant cette fois sur `CAST(like_count AS CHAR)`. Où apparaît le nombre 10 dans chacun des deux classements ?

Voici le texte reçu pour l’actualité la plus récente.

> Maintenance des serveurs européens du tournoi de décembre. La réouverture est prévue après la mise à jour des serveurs de jeu.

### Après la deuxième intervention · Que donne la même jointure ?

1. Rejouez votre jointure entre actualités et jeux. Comparez les numéros et les titres avec votre relevé précédent. Quelle ligne explique la différence ? Écrivez un `SELECT` sur `games` pour retrouver le jeu correspondant. Appelez ce jeu **C**. Quel numéro figurait déjà dans `events` avant l’intervention ?
2. Reprenez les six actualités avec leur jeu. Ajoutez `game_languages`, puis `languages`. Affichez le numéro de l’actualité, le titre du jeu, le nom de la langue et son usage. Pourquoi certaines actualités se répètent-elles ? Pourquoi celle du jeu C disparaît-elle de nouveau ? Écrivez une requête qui distingue ces deux situations.
3. Gardez uniquement les actualités des jeux proposant les sous-titres français. Triez par date décroissante, puis par numéro d’actualité décroissant. Notez le numéro, la date et le jeu de la première ligne, même si sa case titre est vide. Conservez cette requête pour la dernière intervention.

### Après la troisième intervention · Quelle actualité faut-il afficher maintenant ?

1. Rejouez votre sélection des sous-titres français. Quelle actualité arrive maintenant en tête ? En partant de son numéro, écrivez un `SELECT` qui affiche sur une ligne son titre, sa date, son jeu, la langue et l’usage qui justifient sa présence. Quelle ligne de quelle table a suffi à changer le résultat ?
2. Affichez une ligne pour chacun des **trois jeux A, B et C**. Sur chaque ligne, comptez les actualités du lot retenues par votre sélection « sous-titres français ». Un jeu peut afficher zéro. Choisissez la table de départ pour conserver A. Vérifiez la somme des trois compteurs en relisant la liste détaillée.
3. Revenez à l’actualité qui manquait après la première intervention. En deux phrases, dites ce que `NOT NULL` vérifiait déjà sur `events.game_id`, puis donnez les deux colonnes qu’une clé étrangère devrait relier. Si cette règle avait été en place, dans quel ordre aurait-il fallu envoyer le jeu et ses actualités ?
