# Séance 5 — Numéroter le carnet et reprendre les mises à jour

Dans phpMyAdmin, ouvrez la base de la classe, puis votre table personnelle de 23 membres. Remplacez `prenom_personne` dans chaque requête par le nom de votre table. Conservez vos requêtes dans `session_05.sql`.

Si vous devez reconstituer le carnet, préparez une copie des deux fichiers de la séance 4 avec votre nom de table. Dans la base de la classe, ouvrez **Importer** et chargez la [structure à sept colonnes](../session_04/session_04_carnet.sql), puis le [lot des 23 membres](../session_04/session_04_23_fiches.sql) une fois dans la table vide.

## Donner un numéro aux fiches

1. Dans l’onglet **Structure** de votre table, ajoutez une colonne. Nommez-la `id`, choisissez le type **INT** et l’attribut **UNSIGNED**.
2. Dans **Index**, choisissez **PRIMARY**. Cochez **A_I** pour activer la numérotation automatique, puis enregistrez.
3. Lisez la requête générée par phpMyAdmin. Où retrouvez-vous le nom de la colonne, la clé primaire et la numérotation automatique ?
4. Dans l’onglet **Parcourir**, retrouvez les deux fiches de Camille Laurent. Quel numéro a reçu la fiche de Liège ? Et celle de Namur ?

Comparez les numéros relevés avec le résultat de cette recherche.

```sql
SELECT id, nom_complet, ville, telephone, langue_parlee
FROM prenom_personne
WHERE nom_complet = 'Camille Laurent'
ORDER BY id;
```

`ORDER BY id` affiche les fiches par numéro croissant. Pour chacune des deux villes, relevez l’identifiant affiché, le téléphone et la langue.

## Modifier une seule fiche

Camille de Liège communique son nouveau téléphone, le `0000 00 05 01`. Dans le modèle ci-dessous, remplacez `<numero_liege>` par l’entier lu sur sa fiche. Exécutez d’abord le `SELECT`. Vérifiez le nom et la ville sur l’unique ligne obtenue avant d’exécuter l’`UPDATE`.

```sql
SELECT id, nom_complet, ville, telephone
FROM prenom_personne
WHERE id = <numero_liege>;

UPDATE prenom_personne
SET telephone = '0000 00 05 01'
WHERE id = <numero_liege>;
```

Relancez la première recherche par nom. À côté de chaque numéro de membre, notez le téléphone avant et après. Quelle fiche votre identifiant a-t-il permis de modifier ? Quel numéro de téléphone lisez-vous encore sur la fiche de Namur ?

## Modifier un groupe choisi à l’accueil

Camille **de Liège** et **Noé Simon** demandent tous deux que leur langue soit corrigée en **néerlandais**. Camille de Namur parle toujours français. Reprenez la recherche par nom pour relever l’identifiant et la langue de Noé avant la correction.

1. Écrivez un `SELECT` qui affiche le numéro, le nom, la ville et la langue des deux demandeurs. Utilisez `WHERE id IN (<numero_liege>, <numero_noe>)` en remplaçant les deux repères par leurs entiers. `IN` retient chaque ligne dont le numéro figure dans la liste.
2. Après avoir reconnu les deux personnes, écrivez un seul `UPDATE` avec le même `WHERE`. Comparez le nombre de lignes modifiées indiqué par phpMyAdmin avec votre prévision.
3. Relisez les trois fiches en ajoutant le numéro de Camille de Namur à la liste du `SELECT`. Quelles langues lisez-vous pour ces trois numéros ? Expliquez pourquoi une recherche sur le nom de Camille ou sur l’adresse partagée `atelier@mail.com` aurait sélectionné un autre groupe.

Pour la relève, joignez à vos requêtes les trois numéros de membre et les valeurs observées avant et après. Votre collègue doit pouvoir retrouver les mêmes fiches si l’un des membres change de nom, de ville ou de téléphone.

## Quel numéro Samira a-t-elle reçu ?

Vous avez lu les numéros de membres déjà inscrits. Samira Diallo, de Mons, vient s’inscrire. **Comment retrouver le numéro que MySQL va lui attribuer ?** Proposez une méthode et examinez-la dans ces deux situations.

1. Dans un autre carnet, il reste les fiches `1`, `2` et `5`. Combien y a-t-il de membres ? Que vous apprend ce total sur le prochain numéro ?
2. À votre guichet, vous inscrivez Samira. Un collègue inscrit ensuite un autre membre dans le même carnet. Vous consultez alors `MAX(id)`. De qui risquez-vous de lire le numéro ?

<details>
<summary>Comparer les deux situations</summary>

Le petit carnet contient trois membres. Une suppression ou l’annulation d’une insertion peut laisser un numéro inutilisé. On conserve les identifiants attribués. `COUNT(*)` compte les lignes présentes. Dans le cas des deux guichets, le maximum peut déjà appartenir au membre inscrit par le collègue. [Attribution des numéros par InnoDB](https://dev.mysql.com/doc/refman/8.4/en/innodb-auto-increment-handling.html)

</details>

Dans l’onglet **SQL** de phpMyAdmin, envoyez les deux instructions suivantes ensemble, une seule fois. La première laisse MySQL attribuer le numéro. La seconde retrouve la fiche à partir du numéro que cette insertion a produit sur votre connexion.

```sql
INSERT INTO prenom_personne (nom_complet, ville)
VALUES ('Samira Diallo', 'Mons');

SELECT id, nom_complet, ville
FROM prenom_personne
WHERE id = LAST_INSERT_ID();
```

Relevez le numéro renvoyé et vérifiez que la ligne indique bien Samira Diallo, à Mons. Chaque connexion conserve son propre résultat de `LAST_INSERT_ID()`. Si un seul `INSERT` ajoute plusieurs membres à la fois, la fonction donne le premier identifiant généré par cette instruction. [Identifiants générés dans MySQL](https://dev.mysql.com/doc/refman/8.4/en/information-functions.html#function_last-insert-id)

Exécutez `SELECT COUNT(*) AS nombre_de_membres FROM prenom_personne;`. Le carnet doit maintenant contenir 24 membres. Dans l’onglet **Structure**, regardez la ligne `id` et la liste des **Index**. Quel réglage a permis à MySQL d’attribuer un numéro à Samira ? Lequel garantit que ce numéro est unique ?

**À discuter à l’oral.** Si un collègue inscrivait Samira une deuxième fois avec le même nom et la même ville, que garantirait la clé primaire ?

<details>
<summary>Comparer avec la structure du carnet</summary>

Les deux insertions recevraient deux `id` distincts. La clé primaire permettrait de retrouver chacune des deux lignes. Pour déterminer qu’il s’agit d’une double inscription de la même personne, quelles informations demanderiez-vous à l’accueil ?

</details>

[Poursuivre avec les adresses de livraison de Camille](../../session_05.md#les-points-de-contact)
