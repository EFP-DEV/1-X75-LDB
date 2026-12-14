# Séance 7 — Interroger plusieurs tables

## 1. Qui est responsable de chaque fiche du catalogue ?

Le catalogue contient huit documents du corpus de la séance 1. L’administration veut afficher pour chaque fiche son numéro, son titre et le pseudo de son responsable. Les comptes, les statuts et les dates de publication sont fictifs. [Corpus de la séance 1](asset/session_01/README.md)

Dans phpMyAdmin, ouvrez la base du catalogue si elle a été préparée pour la classe. Un accès en lecture suffit pour cette séance. Pour la préparer vous-même, sélectionnez **une base d’exercice vide** sur MySQL 8.0.16 ou ultérieur. Dans l’onglet **Importer**, chargez d’abord la [structure](exo/catalogue/catalogue_structure.sql), puis le [jeu de données](exo/catalogue/catalogue_donnees.sql), une fois chacun. La table `fiche` doit contenir huit lignes.

1. Dans l’onglet **Parcourir**, examinez les colonnes de `fiche` et d’`utilisateur`. Partez de la fiche `12` et retrouvez le pseudo de son responsable. Faites de même pour la fiche `14`. Quelles colonnes avez-vous comparées pour passer d’une table à l’autre ?
2. Écrivez l’égalité entre ces deux colonnes, avec le nom de leur table. Utilisez-la dans une jointure pour obtenir la liste demandée pour les huit fiches, brouillons compris. Vérifiez le nombre de lignes et les deux pseudos que vous venez de relever.

<details>
<summary>Comparer la jointure après votre essai</summary>

```sql
SELECT fiche.id, fiche.titre, utilisateur.pseudo
FROM fiche
JOIN utilisateur ON fiche.ref_utilisateur = utilisateur.id
ORDER BY fiche.id;
```

La requête donne une ligne par fiche. Sur la fiche `12`, la référence `1` mène au compte de Nora. Sur la fiche `14`, la référence `2` mène au compte de Sami.

</details>

**Le programme et le livre *Don Quichotte*.** Adaptez votre requête pour afficher les deux fiches qui portent ce titre. Ajoutez le support pour les distinguer.

Pour raccourcir les noms de tables, vous pouvez écrire `FROM fiche AS f` et `JOIN utilisateur AS u`. Les noms courts `f` et `u` sont des **alias** valables dans cette requête. On peut alors écrire `f.id` pour le numéro de fiche et `u.pseudo` pour le pseudo du compte. Dans le `SELECT`, `u.pseudo AS responsable` donne un intitulé à la colonne affichée.

<details>
<summary>Comparer les fiches de Don Quichotte</summary>

```sql
SELECT f.id, f.titre, f.support, u.pseudo AS responsable
FROM fiche AS f
JOIN utilisateur AS u ON u.id = f.ref_utilisateur
WHERE f.titre = 'Don Quichotte'
ORDER BY f.id;
```

La fiche `14` décrit le programme et la fiche `24` le livre. Les deux portent la référence `2`, qui mène à Sami.

</details>

**La liste de l’administration.** Affichez maintenant le numéro, le titre et le responsable de chaque brouillon. Le champ `statut` prend les valeurs `brouillon` ou `publie`. Vérifiez les deux numéros obtenus en retrouvant leurs lignes directement dans `fiche`. Conservez cette requête dans `session_07.sql`.

## 2. Faire tenir le catalogue sur plusieurs pages

La page publique affiche uniquement les fiches publiées, à raison de deux fiches par page. Les publications les plus récentes viennent en premier. Imaginez que Nora publie le 23 novembre le livret `13`, préparé en brouillon. L’affiche `35` est déjà en ligne depuis le 22 novembre. Laquelle de ces deux fiches doit apparaître en tête ? Quelle colonne permet de le décider ?

Dans le catalogue initial, les affiches `33` et `35` sont toutes deux parues le 22 novembre. À date égale, la rédaction souhaite afficher le plus grand identifiant en premier. Écrivez le filtre sur `statut` et proposez un tri qui répond aux deux situations.

<details>
<summary>Comparer le tri et afficher la première page</summary>

```sql
SELECT id, titre, date_publication
FROM fiche
WHERE statut = 'publie'
ORDER BY date_publication DESC, id DESC
LIMIT 2 OFFSET 0;
```

`DESC` signifie « par ordre décroissant ». La date de publication placerait le livret publié le 23 devant les affiches du 22. L’identifiant départage les deux affiches du 22 et place `35` devant `33`. MySQL attribue un numéro dès l’insertion. Un rédacteur peut recevoir le numéro `20` et laisser sa transaction ouverte. Un collègue peut alors recevoir le `21` et valider sa transaction en premier. [Attribution des numéros par InnoDB](https://dev.mysql.com/doc/refman/8.4/en/innodb-auto-increment-handling.html)

`OFFSET 0` ne saute aucune ligne du résultat trié. `LIMIT 2` en affiche au plus deux. Pour la suite, utilisez le catalogue initial, où le livret `13` est encore en brouillon.

</details>

1. Relevez les numéros de la première page. Affichez la deuxième, puis la troisième. Combien de lignes faut-il sauter pour chacune ? Demandez également la page suivante.
2. Le site doit pouvoir afficher « Page 1 sur … ». Écrivez une seconde requête avec `SELECT COUNT(*) FROM fiche` et le même filtre de publication. `COUNT(*)` compte les lignes retenues. Déduisez le nombre de pages.
3. Le site passe à quatre fiches par page. Recalculez le décalage et prévoyez le contenu de la dernière page avant de l’afficher.

<details>
<summary>Comparer les pages et le total</summary>

| Taille de page | Page | Lignes à sauter | Numéros affichés, dans l’ordre |
|---:|---:|---:|---|
| 2 | 1 | 0 | 35, 33 |
| 2 | 2 | 2 | 24, 17 |
| 2 | 3 | 4 | 14, 12 |
| 2 | 4 | 6 | aucune |
| 4 | 1 | 0 | 35, 33, 24, 17 |
| 4 | 2 | 4 | 14, 12 |

Le décalage vaut `(numéro de page − 1) × taille de page`. Le compteur donne six fiches publiques pour huit fiches enregistrées. Il faut trois pages de deux fiches ou deux pages de quatre fiches. Avec les mêmes données, chaque numéro doit apparaître une seule fois lorsqu’on parcourt les pages.

```sql
SELECT COUNT(*) AS total_public
FROM fiche
WHERE statut = 'publie';
```

</details>

## 3. Compter les résultats par support

« Parmi les six documents visibles, combien avons-nous de programmes, d’affiches, de billets et de livres ? » Relevez les supports des six fiches publiques. Additionnés, les quatre nombres doivent redonner six. Quelle colonne permet de faire ce comptage sans écrire une requête par support ?

```sql
SELECT support, COUNT(*) AS nombre
FROM fiche
WHERE statut = 'publie'
GROUP BY support
ORDER BY nombre DESC, support ASC;
```

Avant le regroupement, une ligne représente une fiche publiée. `GROUP BY support` rassemble les lignes qui ont le même support. Dans le résultat, chaque ligne représente **un support** et `COUNT(*)` donne le nombre de fiches du groupe. Le tri place les groupes les plus fournis en premier. En cas d’égalité, le second critère départage les supports dans l’ordre croissant (`ASC`).

**Deux demandes de l’administration.** Produisez les deux listes suivantes. Conservez les requêtes et expliquez pourquoi la première demande réduit le nombre de fiches à compter, alors que la seconde porte sur un total déjà calculé.

1. Combien de fiches publiques de chaque support ont été publiées à partir du 21 novembre 2026 inclus ? La date SQL s’écrit `'2026-11-21'`.
2. Sur toute la période, quels supports comptent au moins deux fiches publiques ? Insérez `HAVING COUNT(*) >= 2` après le regroupement.

<details>
<summary>Vérifier les deux filtres</summary>

Pour la première demande, ajoutez `AND date_publication >= '2026-11-21'` au `WHERE`. Les fiches `17`, `24`, `33` et `35` donnent deux affiches, un billet et un livre.

Pour la seconde demande, conservez uniquement `statut = 'publie'` dans `WHERE`. Les affiches (`33`, `35`) et les programmes (`12`, `14`) atteignent le seuil. `WHERE` choisit les lignes qui entrent dans le comptage. `HAVING` décide quels groupes figurent dans le résultat.

</details>

## 4. Conserver un compte qui affiche zéro

L’administration veut le nombre de fiches publiées **pour chaque compte**. Lila vient de s’inscrire. Quel nombre faut-il afficher à côté de son nom ? Essayez d’abord la jointure suivante. Comparez les comptes obtenus avec les trois comptes de la table `utilisateur`.

```sql
SELECT u.pseudo, f.id AS numero_fiche
FROM utilisateur AS u
JOIN fiche AS f
    ON f.ref_utilisateur = u.id AND f.statut = 'publie'
ORDER BY u.id, f.id;
```

Il faut conserver chaque compte de la table de gauche, même quand aucune fiche publiée ne lui correspond. Remplacez `JOIN` par `LEFT JOIN`. Combien de lignes obtenez-vous maintenant pour Lila ? Que contient la case `numero_fiche` ?

<details>
<summary>Retrouver Lila dans le résultat</summary>

`JOIN`, aussi appelé `INNER JOIN`, affiche les correspondances trouvées. Nora et Sami ont chacun trois fiches publiées. Pour Lila, la jointure trouve zéro correspondance. Avec `LEFT JOIN`, sa ligne figure dans le résultat et MySQL affiche `NULL` du côté de la fiche. Si on plaçait le critère `f.statut = 'publie'` dans `WHERE`, cette ligne serait écartée. Dans `ON`, le critère précise quelles fiches peuvent être associées au compte.

</details>

Reprenez la jointure de gauche et regroupez le résultat par `u.id, u.pseudo`. Comparez ces deux compteurs sur la ligne de Lila. Lequel afficheriez-vous à l’administration ?

```sql
SELECT u.id, u.pseudo, COUNT(*) AS lignes, COUNT(f.id) AS fiches_publiees
FROM utilisateur AS u
LEFT JOIN fiche AS f
    ON f.ref_utilisateur = u.id AND f.statut = 'publie'
GROUP BY u.id, u.pseudo
ORDER BY u.id;
```

<details>
<summary>Lire les deux compteurs</summary>

Lila occupe une ligne dans le résultat intermédiaire, donc `COUNT(*)` vaut `1`. Son numéro de fiche y vaut `NULL`. `COUNT(f.id)` compte les numéros renseignés et donne `0`. La colonne à afficher contient donc `3` pour Nora, `3` pour Sami et `0` pour Lila. En additionnant ces trois valeurs, on retrouve les six fiches publiques.

</details>

## 5. Préparer l’écran d’un responsable

Nora ouvre son espace d’administration. Elle veut voir ses fiches, brouillons compris, deux par page, par ordre croissant de numéro. Elle veut aussi connaître son nombre de fiches dans chaque statut. Écrivez la requête des pages et celle des compteurs. Utilisez l’identifiant de son compte. Reprenez ensuite les deux requêtes pour Lila.

<details>
<summary>Vérifier l’écran des deux comptes</summary>

Pour Nora, la première page contient `12` et `13`, la deuxième `17` et `33`. Le regroupement par statut donne trois publications et un brouillon. Pour Lila, la liste et le regroupement sur ses fiches sont vides. Si l’administration veut tout de même afficher « Lila, 0 fiche publiée » dans la liste des comptes, la requête de la partie 4 répond à cette autre demande.

</details>

Conservez dans `session_07.sql` vos requêtes pour les brouillons, les pages et les compteurs. Pour chacune, précisez en commentaire ce que représente une ligne du résultat. En [séance 8](session_08.md), ces écrans serviront à déterminer quelles informations le catalogue doit conserver.
