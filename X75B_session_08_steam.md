# X75 B · Séance 8 · Qui a travaillé sur ce jeu ?

Vous avez choisi le jeu A dans le catalogue de sam et vous y avez inscrit votre rôle. Vous avez ensuite créé la fiche de votre jeu B. **À côté de quel titre vous attendez-vous à lire votre pseudo si on affiche le créateur de chaque fiche ?**

Ouvrez la base Steam de la classe dans phpMyAdmin. Reprenez les numéros conservés en haut de votre fichier `session_07_steam.sql` et le [MCD de la séance 7](X75B_session_07_steam.md). Dans les requêtes, remplacez les `...` par les numéros demandés.

Travaillez chacun sur votre écran. Avant chaque essai, annoncez à votre partenaire ce qui devrait changer. Comparez le résultat à votre prévision. En cas d’écart, retrouvez ensemble la première ligne qui vous surprend et expliquez-la avant de poursuivre. Faites chaque essai sur une copie de la dernière requête vérifiée.

## 1. Peut-on afficher le titre et le pseudo en une seule lecture ?

Retrouvez d’abord les deux fiches avec `id_mon_jeu_a` et `id_mon_jeu_b`.

```sql
SELECT id, title, creator_id
FROM game
WHERE id IN (..., ...);
```

Pour chaque fiche, quel numéro devez-vous recopier dans la seconde recherche ?

```sql
SELECT id, nickname
FROM `user`
WHERE id = ...;
```

Vérifiez votre réponse à la question de départ. Sur le MCD, suivez le trait « crée » depuis le jeu jusqu’au compte. Écrivez au tableau l’égalité entre les deux colonnes qui vous ont permis de passer d’une table à l’autre.

<details>
<summary>Après la mise en commun, essayer cette égalité dans une seule requête</summary>

La **jointure** fait la recherche du compte pour chaque fiche. Après `JOIN`, indiquez la table dans laquelle chercher. Après `ON`, écrivez l’égalité. Dans `game.id`, le nom de la table précise de quel numéro il s’agit.

```sql
SELECT game.id, game.title, game.creator_id, `user`.nickname
FROM game
JOIN `user` ON `user`.id = game.creator_id
WHERE game.id IN (..., ...);
```

</details>

Comparez les deux lignes aux recherches séparées. Sur A, vous devez retrouver le numéro et le pseudo de sam. Sur B, vous devez retrouver les vôtres. Montrez à votre partenaire le numéro qui a servi à chercher chaque pseudo.

## 2. Où est mon rôle sur le jeu A ?

Vous avez participé à A et pourtant seul le pseudo de sam apparaît à côté du titre. Reprenez [les participations inscrites en séance 7](X75B_session_06_steam.md#inscrire-deux-participations-et-créer-un-jeu). Cherchez toutes celles qui concernent votre jeu A.

```sql
SELECT game_id, user_id, `role`
FROM collaboration
WHERE game_id = ...;
```

Retrouvez `mon_id` et `id_partenaire`. Comparez votre rôle à celui du tirage au sort. Comptez les lignes à l’écran, y compris celles des autres binômes qui ont choisi ce jeu.

**Combien de fois le titre apparaîtra-t-il si on l’affiche à côté de chaque participation ?**

Reprenez la jointure de l’étape 1. Limitez-la à votre jeu A avec `WHERE game.id = ...` et vérifiez qu’il reste une seule fiche. Quel numéro de cette fiche retrouvez-vous sur toutes les participations ?

Écrivez une deuxième jointure avant `WHERE` pour rattacher les participations au jeu. Dans le `SELECT`, gardez le numéro du jeu, le titre et le pseudo du créateur. Ajoutez le numéro et le rôle de chaque collaborateur.

<details>
<summary>Comparer votre deuxième jointure à celle de la classe</summary>

```sql
SELECT game.id, game.title, `user`.nickname,
       collaboration.user_id, collaboration.`role`
FROM game
JOIN `user` ON `user`.id = game.creator_id
JOIN collaboration ON collaboration.game_id = game.id
WHERE game.id = ...;
```

</details>

Comparez le nombre de lignes à votre décompte. Sur deux lignes qui portent le même titre, montrez ce qui reste identique et ce qui change. Que représente maintenant une ligne du résultat ?

## 3. Comment afficher mon pseudo à côté de mon rôle ?

Sur votre ligne, vous lisez le pseudo de sam et votre numéro de compte. Vous voulez lire les deux pseudos côte à côte.

**Premier essai.** Dans le `SELECT`, remplacez `collaboration.user_id` par une copie de `user.nickname`. Quels pseudos prévoyez-vous de lire ? Exécutez la requête.

<details>
<summary>Expliquer les deux valeurs après l’essai</summary>

Vous lisez `sam` deux fois. Dans le `ON` qui relie `user` à `game`, quel numéro a servi à chercher le pseudo dans les deux colonnes ? Quel numéro aurait-il fallu utiliser pour la seconde ?

</details>

**Deuxième essai.** Revenez à la requête de l’étape 2. Pour retrouver votre pseudo, il faut aussi chercher le compte désigné par `collaboration.user_id`. Ajoutez cette ligne juste avant `WHERE`.

```sql
JOIN `user` ON `user`.id = collaboration.user_id
```

Lancez la requête. Quel nom MySQL signale-t-il dans son message d’erreur ? Quand vous écrivez `user.nickname`, comment indiquer de laquelle des deux recherches vous voulez lire le résultat ?

**Proposez deux noms.** Sur le MCD, montrez les deux chemins qui mènent de `Jeu` à `Utilisateur`. Qui cherchez-vous en suivant « crée » ? Qui cherchez-vous en passant par `Collaboration` ?

<details>
<summary>Après vos propositions, nommer la première recherche</summary>

Un **alias de table** donne un nom à une utilisation de la table dans la requête. Reprenez la version qui fonctionne à l’étape 2. Dans la jointure qui cherche le créateur de la fiche, donnez à `user` l’alias `creator`.

```sql
JOIN `user` AS creator ON creator.id = game.creator_id
```

Dans le `SELECT`, remplacez aussi `user.nickname` par `creator.nickname`. Relancez la requête. Vérifiez que vous retrouvez exactement les mêmes associations entre titre, pseudo, numéro de compte et rôle.

</details>

À vous de nommer la seconde recherche `collaborator`. Ajoutez la jointure avant `WHERE`, puis affichez `collaborator.nickname` à côté de `collaboration.user_id`. Gardez le numéro pour vérifier à qui appartient chaque pseudo.

<details>
<summary>Comparer les deux recherches de compte après votre essai</summary>

```sql
SELECT game.id, game.title, creator.nickname,
       collaboration.user_id, collaborator.nickname, collaboration.`role`
FROM game
JOIN `user` AS creator ON creator.id = game.creator_id
JOIN collaboration ON collaboration.game_id = game.id
JOIN `user` AS collaborator ON collaborator.id = collaboration.user_id
WHERE game.id = ...;
```

</details>

Retrouvez votre numéro, puis celui de votre partenaire. Sur ces deux lignes, quel pseudo reste le même ? Lequel change ? Vérifiez que vous avez toujours autant de lignes qu’à l’étape 2.

Cherchez maintenant le numéro `id_sam` parmi les `user_id` de cette liste. Le fait d’avoir créé la fiche suffit-il pour figurer parmi les collaborateurs du jeu ?

## 4. Lequel des deux pseudos désigne le créateur ?

Masquez la requête et lisez seulement les deux en-têtes `nickname`. Quels intitulés permettraient à quelqu’un qui ne connaît pas la base de comprendre la liste ?

Dans le `SELECT`, ajoutez `AS createur` après `creator.nickname` et `AS collaborateur` après `collaborator.nickname`. Gardez les jointures telles quelles.

Comparez les en-têtes et les valeurs de votre ligne avant et après l’essai. Dans `collaborator.nickname AS collaborateur`, quel mot indique où lire le pseudo ? Lequel apparaît en haut de la colonne ?

<details>
<summary>Distinguer les deux usages de AS</summary>

La condition `ON collaborator.id = collaboration.user_id` permet de retrouver le compte qui participe au jeu. L’**alias de table** `collaborator` désigne cette utilisation de `user` dans la requête. L’**alias de colonne** `collaborateur` donne un titre à la colonne du résultat.

</details>

## 5. Sur lequel des deux jeux suis-je développeur ?

Vous voyez chacun les participations à un jeu différent. Repérez votre numéro de compte sur les deux écrans. Sur quel jeu avez-vous le rôle `dev` ? Sur lequel avez-vous le rôle `edit` ?

**Réunir les deux listes.** Additionnez les nombres de lignes des deux écrans pour prévoir la taille du résultat. Modifiez seulement le filtre `WHERE` pour garder les deux jeux A. Reprenez `IN (..., ...)` avec `id_mon_jeu_a` et `id_jeu_a_partenaire`. Vérifiez le total et retrouvez vos deux rôles sur un seul écran.

**Lire les listes dans le même ordre.** Ajoutez `ORDER BY game.title` avant le point-virgule. Les lignes d’un même titre se suivent-elles ? Comment départager deux lignes de ce titre ?

Ajoutez un deuxième critère avec `ORDER BY game.title, collaborateur`. Vérifiez l’ordre des pseudos pour chacun des titres. Si les pseudos étaient déjà dans cet ordre, essayez `collaborateur DESC` à la place de `collaborateur`. Quelles lignes ont changé de place ? Revenez à l’ordre alphabétique.

<details>
<summary>Vérifier la liste détaillée avant de poursuivre</summary>

```sql
SELECT game.id, game.title, creator.nickname AS createur,
       collaboration.user_id, collaborator.nickname AS collaborateur,
       collaboration.`role`
FROM game
JOIN `user` AS creator ON creator.id = game.creator_id
JOIN collaboration ON collaboration.game_id = game.id
JOIN `user` AS collaborator ON collaborator.id = collaboration.user_id
WHERE game.id IN (..., ...)
ORDER BY game.title, collaborateur;
```

</details>

Gardez cette **liste détaillée** sur l’un des deux écrans. Sur l’autre, vous allez compter les participations. Inversez les rôles après le premier comptage.

## 6. Combien d’invitations faut-il envoyer ?

Les collaborateurs des deux jeux A sont invités à une réunion commune. Chaque compte doit recevoir une seule invitation. Si on envoie une invitation par ligne de la liste détaillée, combien en recevrez-vous ?

**Compter les lignes.** Sur le second écran, gardez les jointures et le filtre. Retirez la ligne `ORDER BY`, placez le point-virgule à la fin du `WHERE` et remplacez tout ce qui précède `FROM` par cette ligne.

```sql
SELECT COUNT(*) AS participations
```

Combien de lignes MySQL renvoie-t-il ? Quel nombre lisez-vous dans la case `participations` ? Comparez-le à la somme calculée à l’étape 5.

**Compter les numéros de compte.** Remplacez `COUNT(*)` par `COUNT(collaborator.id)`. Le résultat a-t-il changé ? Sur la liste détaillée, montrez chaque ligne où votre numéro a été compté.

Relisez la liste à deux. L’un annonce les numéros de compte et l’autre compte chaque numéro une seule fois. Quel total attendez-vous pour les invitations ?

<details>
<summary>Après le comptage à la main, essayer le comptage en SQL</summary>

```sql
SELECT COUNT(DISTINCT collaborator.id) AS invitations
```

Dans ce calcul, `DISTINCT` fait compter chaque numéro de compte une seule fois. Gardez les mêmes jointures et le même filtre.

</details>

Vérifiez le résultat avec votre décompte. Montrez combien de fois votre numéro figure dans la liste et combien de fois il contribue au nouveau total.

## 7. Et si chaque jeu organise sa propre réunion ?

Vous participez aux deux jeux. Combien d’invitations devez-vous recevoir cette fois ? Sur la liste détaillée, montrez où finit le premier jeu et où commence le second. Comptez les comptes différents pour chacun.

La requête précédente donne un seul total. **Quelle colonne permet de répartir les participations entre les deux jeux avant de compter ?**

<details>
<summary>Essayer le regroupement proposé par la classe</summary>

`GROUP BY` réunit les lignes qui ont la même valeur dans la colonne indiquée. MySQL refait le calcul pour chaque groupe. Affichez le numéro du jeu à côté du résultat pour savoir à quelle réunion correspond chaque nombre.

```sql
SELECT game.id, COUNT(DISTINCT collaborator.id) AS nombre_collaborateurs
FROM game
JOIN `user` AS creator ON creator.id = game.creator_id
JOIN collaboration ON collaboration.game_id = game.id
JOIN `user` AS collaborator ON collaborator.id = collaboration.user_id
WHERE game.id IN (..., ...)
GROUP BY game.id;
```

</details>

Retrouvez les deux numéros de jeu et vérifiez chaque nombre séparément. Additionnez-les. Pourquoi cette somme dépasse-t-elle le nombre d’invitations à la réunion commune ? Expliquez l’écart en montrant les comptes présents dans les deux groupes.

## 8. Peut-on remplacer le numéro du jeu par son titre ?

Dans `SELECT` et dans `GROUP BY` seulement, remplacez `game.id` par `game.title`. Gardez les deux numéros dans `WHERE`. Comparez les résultats pour vos deux jeux A. Cet essai suffit-il pour conclure que le titre identifie toujours une fiche ?

Cherchez deux fiches de même titre avec `SELECT id, title FROM game ORDER BY title, id;`. Utilisez leurs deux numéros dans l’essai suivant. Si tous les titres sont différents, faites l’essai sur papier avec deux fiches fictives, les jeux nº 41 et nº 68, tous deux intitulés *La gare de nuit*.

```sql
SELECT title, COUNT(*) AS fiches
FROM game
WHERE id IN (..., ...)
GROUP BY title;
```

Prévoyez le nombre de lignes et la valeur de `fiches`, puis vérifiez. Ajoutez maintenant `id` devant `title` dans le `SELECT` et dans le `GROUP BY`, en séparant les deux colonnes par une virgule. Refaites la lecture avec les deux mêmes numéros. Où voyez-vous désormais les deux fiches ?

<details>
<summary>Comparer les deux comptages</summary>

| Regroupement | Lignes affichées | Valeur de `fiches` |
|---|---:|---|
| `GROUP BY title` | 1 | 2 |
| `GROUP BY id, title` | 2 | 1 sur chaque ligne |

Deux fiches peuvent porter le même titre. Le numéro permet de les garder séparées.

</details>

Revenez aux **deux jeux A du binôme** et à la requête de l’étape 7. À côté du numéro du jeu, affichez `game.title` et `creator.nickname AS createur`. Complétez le regroupement avec `GROUP BY game.id, game.title, creator.nickname`. Triez ensuite par titre avec `ORDER BY game.title`.

Vérifiez que les deux nombres de l’étape 7 n’ont pas changé. Sur la liste détaillée, montrez pourquoi un seul titre et un seul pseudo de créateur suffisent pour chacune des deux lignes.

## 9. Comment garder une ligne par jeu et voir tous les pseudos ?

**Essayez d’abord comme pour le créateur.** Ajoutez `collaborator.nickname AS collaborateur` dans le `SELECT` et `collaborator.nickname` à la fin du `GROUP BY`. Combien de lignes obtenez-vous maintenant pour votre jeu A ? Retrouvez votre pseudo et lisez le compteur de sa ligne. Qui a été compté dans ce groupe ?

Pour rester dans le même groupe, deux lignes doivent avoir les mêmes valeurs dans toutes les colonnes du `GROUP BY`. Sur votre jeu A, quelle colonne vient de séparer votre participation de celle de votre partenaire ?

Revenez à la version à deux lignes. Sur la liste détaillée, lisez à voix haute les pseudos du premier jeu. Comment les présenteriez-vous dans une seule case à côté du nombre de collaborateurs ?

<details>
<summary>Réunir les pseudos dans une colonne du résultat</summary>

Ajoutez une virgule après `AS nombre_collaborateurs`, puis cette expression dans le `SELECT`. Gardez le regroupement de l’étape 8.

```sql
GROUP_CONCAT(collaborator.nickname) AS collaborateurs
```

`COUNT` et `GROUP_CONCAT` sont des **fonctions d’agrégation**. Pour chaque groupe, la première calcule ici un nombre et la seconde rassemble les pseudos dans une chaîne de caractères.

</details>

Vérifiez que vous avez retrouvé deux lignes. Pour chaque jeu, un membre du binôme lit les pseudos de la liste détaillée et l’autre les retrouve dans la case `collaborateurs`. Si un pseudo revient deux fois dans la même case, vérifiez les numéros de compte des deux participations. Que compte exactement `COUNT(DISTINCT collaborator.id)` ?

## 10. Comment classer les pseudos à l’intérieur de chaque liste ?

Remplacez `ORDER BY game.title` par `ORDER BY game.title DESC`. Quelles lignes ont changé de place ? Où faudrait-il demander le tri des pseudos pour qu’il s’applique à l’intérieur de chaque case ?

Rétablissez le tri des titres de A à Z. Essayez cette expression dans le `SELECT`.

```sql
GROUP_CONCAT(collaborator.nickname ORDER BY collaborator.nickname DESC) AS collaborateurs
```

Comparez le premier et le dernier pseudo de chaque jeu à ceux de la liste détaillée. Les titres ont-ils changé de place ? Retirez `DESC` pour retrouver le même ordre sur les deux écrans.

<details>
<summary>Après les vérifications, relire la requête complète</summary>

```sql
SELECT game.id, game.title, creator.nickname AS createur,
       COUNT(DISTINCT collaborator.id) AS nombre_collaborateurs,
       GROUP_CONCAT(collaborator.nickname ORDER BY collaborator.nickname) AS collaborateurs
FROM game
JOIN `user` AS creator ON creator.id = game.creator_id
JOIN collaboration ON collaboration.game_id = game.id
JOIN `user` AS collaborator ON collaborator.id = collaboration.user_id
WHERE game.id IN (..., ...)
GROUP BY game.id, game.title, creator.nickname
ORDER BY game.title;
```

Le premier `ORDER BY` classe les pseudos dans chaque liste. Celui de la dernière ligne classe les jeux.

</details>

## Dernière lecture individuelle · Qui a participé au développement ?

Reprenez la liste détaillée de l’étape 5. Pour chaque jeu, repérez les lignes qui portent le rôle `dev`. Sur lequel des deux jeux votre pseudo doit-il rester ? Prévoyez les pseudos et le nombre de comptes à afficher pour chacun.

Adaptez la requête complète pour ne retenir que ces participations. Gardez les deux numéros de jeu dans le filtre. Vérifiez chaque liste et chaque nombre avec les lignes `dev` repérées sur l’autre écran.

Si un titre a disparu, retrouvez ses participations dans la liste détaillée. Combien passent le filtre ? Expliquez à votre partenaire quelles lignes restent disponibles au moment où MySQL forme les groupes.

<details>
<summary>Vérifier le filtre après votre essai individuel</summary>

```sql
WHERE game.id IN (..., ...)
  AND collaboration.`role` = 'dev'
```

Le filtre s’applique avant le regroupement. Un jeu sans participation `dev` ne fournit donc aucune ligne à regrouper. Votre pseudo doit apparaître sur le jeu où vous aviez retrouvé le rôle `dev` à l’étape 5.

</details>
