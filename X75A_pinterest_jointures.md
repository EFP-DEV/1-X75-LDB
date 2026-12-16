# Pinterest — Écrire les jointures à partir du MLD

X75 A · Fiche d’exercices

**Qui a écrit le deuxième commentaire sous l’épingle que j’ai aimée ?** À la fin de la séance 7, vous pouviez lire le texte de la réponse et le numéro de son auteur. Vous allez maintenant retrouver son pseudo en une seule requête.

## Du dessin aux colonnes

Ouvrez la base Pinterest de la classe dans phpMyAdmin. Gardez sous les yeux votre MCD et le [MLD de la base de classe](X75A_session_08_pinterest.md#3-vérifier-le-mld-de-pinterest).

Reprenez votre fichier `session_06.sql`, les identifiants relevés aux séances 6 et 7 pour votre compte, celui de votre partenaire et vos épingles respectives, ainsi que les [deux dernières lectures des commentaires de A et B](X75A_session_06_pinterest.md#dernière-lecture-individuelle).

Sur le MCD, suivez « crée » depuis un tableau. Sur le MLD, la flèche qui part de `board.creator_id` mène à `user.id`. L’égalité s’écrit donc `board.creator_id = user.id`.

## Les cinq requêtes

### 1. Qui a publié cette épingle ?

En séance 5, vous avez suivi le numéro de client d’une [adresse pour retrouver son destinataire](session_05.md#4-afficher-ladresse-et-son-destinataire). Faites la même recherche avec une de vos épingles et son créateur.

1. Sur le MCD, partez de l’épingle et suivez « publie ». Quel pseudo prévoyez-vous de lire ?
2. Sur le MLD, repérez la colonne qui contient le numéro du créateur, puis celle qui identifie son compte. Quelle égalité relie ces deux colonnes ?
3. Écrivez la requête qui affiche le titre et le pseudo. Après `FROM`, placez la table de départ. Après `JOIN`, nommez la table à rejoindre. Après `ON`, écrivez l’égalité que vous venez de trouver.

<details>
<summary>Vérifier votre première jointure</summary>

```sql
SELECT p.label, u.nickname
FROM pin AS p
JOIN `user` AS u ON u.id = p.creator_id
WHERE p.id = ...;
```

`AS p` donne à `pin` le nom court `p` dans cette requête. De même, `u` désigne la table `user`. Ainsi, `p.id` identifie une épingle et `u.id` identifie un compte.

</details>

Remplacez les points de suspension par le numéro de votre épingle et exécutez la requête. Comparez le pseudo obtenu à votre prévision.

Pour les demandes suivantes, repérez d’abord le chemin sur le MCD. Sur le MLD, partez de la colonne qui contient la valeur connue, puis suivez les flèches nécessaires, dans un sens ou dans l’autre. **Pour chaque flèche parcourue, écrivez un `JOIN` et l’égalité correspondante dans `ON`.** Prévoyez le résultat avant d’exécuter la requête, puis comparez-le aux lignes affichées.

### 2. Qui a écrit chaque commentaire sous A ?

Reprenez `select-partner-pin-a-comments` dans votre fichier. Vous connaissez déjà le numéro de l’épingle A de votre partenaire. Dans quelle table pouvez-vous filtrer sur ce numéro et lire directement le texte et le numéro de l’auteur ?

Ajoutez la jointure qui permet d’afficher le pseudo à côté de chaque texte. Gardez le tri du plus ancien au plus récent. Les deux tables possèdent une colonne `id`. Pour départager deux commentaires écrits à la même seconde, précisez dans `ORDER BY` de quelle table vient l’identifiant.

Comparez les trois lignes à votre dernière lecture de A. Quel pseudo apparaît sur la deuxième ligne ? Sur quelles lignes retrouvez-vous le vôtre ?

### 3. Quelles épingles avez-vous aimées ?

Partez de **votre numéro de compte**. Dans la table `like`, trouvez le numéro de l’épingle aimée. Suivez la flèche qui permet d’afficher aussi son titre. Écrivez la requête en entourant le nom de la table `like` d’accents graves.

Comparez le numéro obtenu avec ceux de A et B de votre partenaire. Retrouvez la question déplacée dans votre dernière lecture de B. Pourquoi B apparaît-elle dans vos commentaires et reste-t-elle absente des épingles aimées ? Gardez votre requête sur les mentions pour la suite.

### 4. Qui a écrit le deuxième commentaire sous l’épingle que vous avez aimée ?

Repartez de la requête 3, avec votre numéro de compte comme seul critère de recherche. Affichez le titre de l’épingle, le texte du commentaire et le pseudo de son auteur.

1. Depuis `pin`, remontez la flèche qui vient de `comment`. Ajoutez cette jointure et affichez les textes. Pourquoi le même titre apparaît-il trois fois ?
2. Depuis chaque commentaire, rejoignez le compte de son auteur. Quelle différence y a-t-il entre `like.user_id` et `comment.user_id` ?
3. Reprenez le tri de la requête 2. Limitez ensuite le résultat aux deux premières lignes avec `LIMIT 2`. Vérifiez que vous lisez votre question puis la réponse de votre partenaire, chacune avec le bon pseudo.

<details>
<summary>Vérifier le parcours de votre quatrième requête</summary>

Remplacez les points de suspension par votre identifiant utilisateur. Dans le jeu de données des séances 6 et 7, vous avez aimé une seule épingle.

```sql
SELECT p.label AS epingle, c.label AS commentaire, auteur.nickname AS auteur
FROM `like` AS l
JOIN pin AS p ON p.id = l.pin_id
JOIN `comment` AS c ON c.pin_id = p.id
JOIN `user` AS auteur ON auteur.id = c.user_id
WHERE l.user_id = ...
ORDER BY c.created_on, c.id
LIMIT 2;
```

`l.user_id` identifie la personne qui a aimé l’épingle. `c.user_id` identifie l’auteur de chaque commentaire. Si vous suivez `p.creator_id` pour afficher l’auteur, quel pseudo lirez-vous sur les deux lignes ? Laquelle des deux lignes permet de repérer l’erreur ?

</details>

### 5. Combien de mentions chacune des deux épingles a-t-elle reçues ?

Partez des épingles de votre partenaire. Utilisez son numéro de compte dans `WHERE`. Vous devez pouvoir afficher **A avec une mention et B avec zéro mention**.

1. Reliez `pin` à `like` avec `JOIN`. Affichez le numéro et le titre de l’épingle ainsi que l’identifiant de la mention. Quelle épingle a disparu ? Montrez sur le MCD la multiplicité qui autorise cette situation.
2. Remplacez `JOIN` par `LEFT JOIN` pour garder toutes les épingles sélectionnées à gauche, même sans correspondance à droite. Quelle valeur lisez-vous maintenant à la place du numéro de mention pour B ?
3. Regroupez les lignes par épingle avec `GROUP BY`. Comparez `COUNT(*)` et `COUNT` appliqué à l’identifiant de la mention. Quel calcul donne le résultat attendu pour B ? Expliquez l’écart à partir de la ligne affichée à l’étape 2.

<details>
<summary>Comparer les deux comptages après l’essai</summary>

```sql
SELECT p.id, p.label, COUNT(*) AS lignes, COUNT(l.id) AS mentions
FROM pin AS p
LEFT JOIN `like` AS l ON l.pin_id = p.id
WHERE p.creator_id = ...
GROUP BY p.id, p.label;
```

Pour B, le `LEFT JOIN` conserve une ligne où `l.id` vaut `NULL`. `COUNT(*)` compte cette ligne. `COUNT(l.id)` compte uniquement les identifiants renseignés et donne donc zéro.

</details>
