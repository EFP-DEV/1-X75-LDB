# Séance 5 — Clés et relations

## Sommaire

- [Désigner un enregistrement](#désigner-un-enregistrement)
  1. [Distinguer les lignes d’une table](#1-distinguer-les-lignes-dune-table)
  2. [Choisir le type du champ](#2-choisir-le-type-du-champ)
  3. [Déclarer la clé primaire](#3-déclarer-la-clé-primaire)
  4. [Numéroter les enregistrements à l’insertion](#4-numéroter-les-enregistrements-à-linsertion)
  5. [Atelier dans phpMyAdmin — Numéroter le carnet et reprendre les mises à jour](exo/session_05/session_05_carnet.md)
- [Les points de contact](#les-points-de-contact)
  1. [Retrouver le client](#1-retrouver-le-client)
  2. [Placer la référence](#2-placer-la-référence)
  3. [Vérifier le client d’une adresse](#3-vérifier-le-client-dune-adresse)
  4. [Afficher l’adresse et son destinataire](#4-afficher-ladresse-et-son-destinataire)

## Désigner un enregistrement

### 1. Distinguer les lignes d’une table

Reprenez le message nº 5 de la permanence et vos deux annuaires. Camille Laurent a communiqué un nouveau numéro de téléphone. **Pourquoi l’`UPDATE` avec la condition `WHERE nom_complet = 'Camille Laurent'` modifie-t-il deux fiches pour une seule demande ?** [Séance 4 — Traiter les sept messages](exo/session_04/session_04_3_permanence.md#traiter-les-sept-messages)

Les fiches de Liège et de Namur portent toutes deux le nom « Camille Laurent ». À la correction, l’adresse d’expédition a permis de retrouver Camille de Liège. Si les deux fiches ont reçu le nouveau numéro, où avez-vous retrouvé l’ancien numéro de Camille de Namur ?

Peut-on se servir de l’e-mail pour identifier chaque membre ? Dans le dernier message de la permanence, Lila Bernard demandait à recevoir son courrier à l’adresse de Lina Vermeulen. Après cette mise à jour, la condition `WHERE email = 'lina@mail.com'` retrouve les deux membres.

Un numéro de téléphone peut aussi être réattribué. Le problème se pose même avec un numéro conçu pour identifier quelque chose. Si une bibliothèque possède deux exemplaires de la même édition d’un livre, les deux portent le même ISBN. Lequel des deux exemplaires a-t-on prêté ? [Agence internationale de l’ISBN](https://www.isbn-international.org/content/what-isbn)

Dans le carnet, nous voulons pouvoir retrouver **chaque fiche** même si le membre change de nom, de téléphone ou d’adresse e-mail. Ajoutons un champ pour y conserver une valeur propre à chaque fiche, son **identifiant interne**.

### 2. Choisir le type du champ

Le carnet compte 23 membres. Chaque fiche doit avoir son propre identifiant et le garder si le membre déménage. Examinez les possibilités dans l’ordre.

1. **Un bit suffit-il ?** Attribuez une valeur à Camille de Liège et une autre à Camille de Namur. Quelle valeur reste-t-il pour Noé ?
2. **Un entier suffit-il ?** Proposez un numéro pour chacune de ces trois fiches. Comment poursuivez-vous jusqu’à la 23ᵉ, puis à l’inscription suivante ? Si Camille de Liège déménage à Namur, quel numéro garde-t-elle ?
3. **Faut-il une chaîne de caractères ?** Imaginez que l’association imprime sur ses cartes les codes `A012` et `B012`. Que perdriez-vous en conservant seulement le nombre `12` ? Pour l’identifiant interne du carnet, avons-nous un tel code à conserver ?

Quel est le premier type qui suffit pour notre carnet ? Justifiez votre choix avec les valeurs que vous avez attribuées.

<details>
<summary>Après les propositions de la classe</summary>

Un bit donne deux valeurs, `0` et `1`. Dès la troisième fiche, les deux sont prises. Un entier suffit pour le carnet. On peut attribuer `1` à Camille de Liège, `2` à Camille de Namur et `3` à Noé, puis poursuivre la numérotation. Camille de Liège garde le numéro `1` si elle déménage. Pour ces numéros attribués à partir de 1, nous choisissons le type MySQL `INT UNSIGNED`.

Si le champ devait conserver les codes imprimés sur les cartes, une chaîne permettrait de garder la lettre et le zéro initial. Le nombre `12` seul ne permettrait plus de distinguer les deux cartes.

<details>
<summary>Si la question se pose en classe — combien de fiches peut-on numéroter sur 32 ou 64 bits ?</summary>

En séance 1, nous avons vu que chaque bit supplémentaire double le nombre de valeurs possibles. Dans MySQL, un `INT` occupe 32 bits, ce qui donne 2³² valeurs. Un entier signé en réserve la moitié aux nombres négatifs. Pour numéroter à partir de 1, on peut choisir un entier non signé (`UNSIGNED`). [Types entiers de MySQL](https://dev.mysql.com/doc/refman/8.4/en/integer-types.html)

| Type | Taille | Plus grand numéro possible |
|---|---|---:|
| `INT` | 32 bits | 2 147 483 647 |
| `INT UNSIGNED` | 32 bits | 4 294 967 295 |
| `BIGINT UNSIGNED` | 64 bits | 18 446 744 073 709 551 615 |

Quatre milliards de numéros, est-ce assez pour Amazon, Temu ou AliExpress ? Cela dépend de ce que représente une ligne. Pour la seule année 2025, les vendeurs indépendants établis aux États-Unis ont vendu plus de 4,6 milliards d’articles sur Amazon. Si on créait une ligne par unité vendue dans une même table, on dépasserait déjà la capacité d’un `INT UNSIGNED`. Dans un catalogue, mille exemplaires vendus peuvent correspondre à une seule référence. [Rapport 2025 d’Amazon sur les vendeurs indépendants](https://cdn-sellingpartners.aboutamazon.com/b2/13/5095e06e4689acedd33672e047d9/small-business-empowerment-report-2025.pdf#page=3)


Ces mêmes 64 bits peuvent servir à représenter l’une ou l’autre des valeurs suivantes.

- Une chaîne de huit caractères, comme `DATABASE`, si chaque caractère est codé sur un octet.
- Un entier non signé compris entre 0 et 18 446 744 073 709 551 615. Chaque bit peut prendre deux valeurs, donc 64 bits permettent de représenter 2⁶⁴ entiers différents.

Imaginons que l’on attribue chaque seconde un milliard de nouveaux identifiants dans le catalogue. À ce rythme, il faudrait environ 585 ans pour utiliser tous les identifiants positifs d’une colonne de type `BIGINT UNSIGNED`. Chaque identifiant n’occuperait que huit octets.

</details>

</details>

#### Exemple

**Numéroter les fiches.** Voici un premier essai sur papier, avec trois fiches du carnet.

| `numero` | `nom_complet` | `ville` |
|---:|---|---|
| 12 | Camille Laurent | Liège |
| 12 | Camille Laurent | Namur |
| *(vide)* | Noé Simon | Namur |

Gardez le `12` de Camille de Liège. Corrigez les deux autres cases, puis écrivez la condition `WHERE` qui permet de modifier uniquement son téléphone. Quelles règles auraient empêché le doublon et la case vide ?

<details>
<summary>Vérifier la correction</summary>

On peut donner `19` à Camille de Namur et `20` à Noé. D’autres numéros conviennent si chaque fiche en a un et qu’il apparaît une seule fois. Avant la correction, `WHERE numero = 12` sélectionnait les deux Camille. Après la correction, seule la fiche de Liège porte le numéro `12`.

</details>

### 3. Déclarer la clé primaire

Chaque fiche doit porter un numéro et ce numéro doit être unique dans la table. En choisissant la colonne du numéro comme **clé primaire**, on demande à MySQL de faire respecter ces deux règles. Si une fiche porte déjà le numéro `12`, que se passe-t-il quand une autre inscription propose aussi `12` ? [Clé primaire dans MySQL](https://dev.mysql.com/doc/refman/8.4/en/create-table.html)

**Quel nom donneriez-vous à la colonne qui porte ce numéro ?**

<details>
<summary>Vérifier la réponse</summary>

Les deux clientes peuvent s’appeler Camille Laurent. Chacune doit avoir son propre numéro de fiche. Si la fiche de Liège porte déjà le numéro `12`, MySQL refuse d’enregistrer la fiche de Namur avec ce même numéro.

Dans le carnet, la colonne du numéro de fiche s’appelle `id`. Quand vous l’ajouterez dans l’onglet **Structure** de phpMyAdmin, choisissez **PRIMARY** dans le menu **Index** de cette colonne.

Dans l’exemple corrigé, Camille de Liège a le numéro `12` et Camille de Namur le `19`. Pour modifier le téléphone de Camille de Liège, on utilise `WHERE id = 12`. Son numéro de fiche reste le même après la mise à jour.

</details>

### 4. Numéroter les enregistrements à l’insertion

**Deux inscriptions à l’accueil.** À 9 h 01, le plus grand numéro du carnet est `23`. Deux inscriptions commencent à deux guichets. À chaque guichet, on lit le plus grand numéro enregistré avec `MAX` et on ajoute 1.

1. Les deux guichets consultent le carnet avant qu’une des deux fiches soit enregistrée. Quel numéro chacun choisit-il ? Avec la clé primaire, MySQL pourra-t-il enregistrer les deux fiches avec ce numéro ?
2. Le premier guichet enregistre sa fiche. Le second consulte ensuite le carnet. Quel numéro choisit-il ?

<details>
<summary>Comparer les deux résultats</summary>

Dans le premier cas, les deux guichets lisent `23` et choisissent `24`. La première fiche enregistrée reçoit ce numéro. MySQL refuse la seconde insertion, car elle ferait apparaître `24` deux fois dans la clé primaire. Dans le second cas, le premier guichet enregistre la fiche `24`. Le second voit alors `24` et choisit `25`. Le résultat dépend de l’ordre des lectures et des insertions. C’est une **condition de concurrence** (*race condition*).

</details>

Même avec une seule insertion à la fois, il reste des cas à traiter. Dans une table vide, `MAX` renvoie `NULL` et ajouter 1 à `NULL` donne encore `NULL`. Il faut prévoir le premier numéro. Si on supprime la ligne `24` et que `23` redevient le maximum, notre calcul attribuera `24` à un nouvel enregistrement. L’ancien numéro désignera alors une autre ligne.

MySQL peut se charger de la numérotation. Dans phpMyAdmin, la case **A_I** active la numérotation automatique de la colonne `id`. Lors d’un `INSERT`, on fournit les données du nouvel enregistrement et on omet ce champ. MySQL attribue le numéro et coordonne les insertions simultanées. Une suppression ou une insertion annulée peut laisser un numéro inutilisé. Les lignes `1`, `2` et `5` restent parfaitement identifiables. [Numérotation automatique dans MySQL](https://dev.mysql.com/doc/refman/8.4/en/example-auto-increment.html) · [Attribution des numéros par InnoDB](https://dev.mysql.com/doc/refman/8.4/en/innodb-auto-increment-handling.html)

### 5. Numéroter le carnet et reprendre les mises à jour

Quels numéros MySQL attribue-t-il aux deux Camille dans votre carnet de 23 membres ? Dans l’atelier, utilisez les identifiants lus dans votre table pour corriger le téléphone de Camille de Liège, puis la langue parlée sur sa fiche et sur celle de Noé. Inscrivez ensuite Samira et retrouvez le numéro que MySQL vient de lui attribuer. [Atelier dans phpMyAdmin](exo/session_05/session_05_carnet.md)

## Les points de contact

Dans votre carnet personnel, vous avez retrouvé la fiche de Camille de Liège grâce à son identifiant pour corriger son téléphone. Elle souhaite maintenant recevoir ses colis chez elle ou au bureau. **Comment enregistrer ses deux adresses de livraison en gardant une seule fiche pour Camille ?**

La table de 68 champs de la séance 4 prévoit déjà ces deux adresses. Vous pouvez retrouver leurs colonnes dans l’onglet **Structure** de votre table `prenom_personne_complete`. Si Camille en donne une troisième, combien de colonnes faudrait-il ajouter pour sa rue, son code postal, sa ville, son pays, son téléphone et sa consigne ? Cherchez sur papier une façon de l’enregistrer en gardant les mêmes colonnes. Pour comparer vos propositions, utilisez les numéros de l’exemple commun à toute la classe. [Question de la séance 4](session_04.md#une-deuxième-adresse-de-livraison)

**Passer d’une fiche à deux lignes.** Voici deux champs d’une même fiche.

| `adresse_facturation_rue` | `adresse_livraison_1_rue` |
|---|---|
| 4 rue du Verger | 6 rue du Pont |

Essayez une disposition où chaque ligne représente une adresse. Quelle information lisiez-vous dans les anciens noms de champs ? Nommez la deuxième colonne et remplissez ses deux cases. Demandez ensuite à un camarade où envoyer le colis en lui montrant seulement votre nouveau tableau. Vérifiez sa réponse sur la fiche d’origine.

| `rue` | … |
|---|---|
| 6 rue du Pont | … |
| 4 rue du Verger | … |

<details>
<summary>Vérifier les deux adresses</summary>

Dans l’ancienne table, il fallait ajouter six colonnes pour la troisième adresse. Dans la nouvelle table, `contact_point`, une adresse supplémentaire occupe une ligne. Les mêmes colonnes contiennent la rue, le code postal, la ville, le pays, le téléphone et la consigne de cette adresse.

La deuxième colonne de notre extrait indique l’**usage** de l’adresse. Appelons-la `type`. La rue du Pont porte la valeur `livraison` et la rue du Verger la valeur `facturation`. Le colis va donc au 6 rue du Pont. Dans l’ancienne fiche, « facturation » figurait dans le nom du champ. Désormais cette chaîne de caractères figure sur chaque ligne qui décrit une adresse de facturation.

</details>

### 1. Retrouver le client

Dans cet exemple, nous appelons `customer` la table où une ligne décrit un client, et `contact_point` celle où une ligne décrit une adresse. Nous savons maintenant à quoi sert chaque adresse. **À quel client appartient-elle ?** Dans l’ancienne table, on lisait les coordonnées sur la fiche du client. Quel renseignement faut-il conserver quand l’adresse occupe sa propre ligne ?

On pourrait ajouter le nom du client au point de contact. Que se passe-t-il si deux clients portent le même nom ? On pourrait alors copier les autres renseignements de la fiche. Mais si le client change de nom, il faut corriger la fiche et chacune de ses adresses. Si l’on oublie une copie, laquelle fait foi ? Nous avons besoin d’une seule fiche de référence pour les renseignements du client.

Comment désigner un client ou un point de contact sans recopier sa fiche ? Nous venons de construire une valeur qui désigne **un seul enregistrement** dans une table, même si son contenu change. La valeur de sa **clé primaire** suffit.

### 2. Placer la référence

Voici les deux fiches de `customer` avec leurs numéros dans l’exemple commun.

| `id` | `nom_complet` | `ville` |
|---:|---|---|
| 19 | Camille Laurent | Namur |
| 12 | Camille Laurent | Liège |

La table `contact_point` contient déjà trois adresses. Camille de Liège reçoit ses factures rue du Verger et ses colis rue du Pont. Camille de Namur habite rue des Ateliers.

| `id` | `rue` | `type` |
|---:|---|---|
| 31 | 4 rue du Verger | facturation |
| 32 | 8 rue des Ateliers | domicile |
| 33 | 6 rue du Pont | livraison |

**Une deuxième adresse de livraison.** Camille de Liège souhaite aussi recevoir des colis à son bureau, au 15 rue du Moulin. Elle garde ses adresses actuelles. Le nouveau point de contact reçoit le numéro `34`.

Essayez les deux façons de rattacher les adresses à leur client. Gardez une seule fiche par client et un seul numéro par case.

1. Dans `customer`, le champ `ref_contact_point` contient le numéro d’une adresse. Comment conserver sur la fiche de Camille de Liège les références de ses adresses actuelles, puis celle du bureau ?
2. Repartez des deux tables de départ. Cette fois, chaque adresse porte un champ `ref_customer`. Complétez ce champ pour les trois adresses et ajoutez celle du bureau. Sur cette nouvelle ligne, quel numéro vient d’être attribué à l’adresse ? Où avez-vous trouvé le numéro du client ?

Dans chaque cas, quelles lignes ou colonnes avez-vous dû ajouter pour enregistrer l’adresse du bureau ? Partez de la fiche `12` et retrouvez les deux rues où Camille peut recevoir ses colis.

<details>
<summary>Comparer les deux solutions</summary>

Avec la référence dans `customer`, la fiche `12` a déjà besoin de deux colonnes pour les adresses `31` et `33`. Pour le bureau, il faut ajouter la ligne `34` dans `contact_point` et une troisième colonne de référence dans `customer`.

Avec la référence dans `contact_point`, une seule ligne supplémentaire suffit pour le bureau. Retrouvez le numéro de Camille de Liège sur chacune de ses adresses.

| `id` | `rue` | `type` | `ref_customer` |
|---:|---|---|---:|
| 31 | 4 rue du Verger | facturation | 12 |
| 32 | 8 rue des Ateliers | domicile | 19 |
| 33 | 6 rue du Pont | livraison | 12 |
| 34 | 15 rue du Moulin | livraison | 12 |

Pour le client `12`, les deux lignes de type `livraison` donnent le 6 rue du Pont et le 15 rue du Moulin. C’est une **relation un-à-plusieurs**. Un client peut avoir plusieurs points de contact et chacun de ces points de contact appartient à un seul client.

</details>

### 3. Vérifier le client d’une adresse

L’adresse du bureau porte le numéro `34`. Que devrait-il se passer si on laisse son numéro de client vide (`NULL`), si on saisit `99` ou si on choisit `19` ? Pour chaque proposition, prévoyez ce que MySQL peut vérifier et ce que vous devrez vérifier dans la demande de Camille.

**Créer les deux tables.** Dans phpMyAdmin, ouvrez la base de la classe. Dans **Structure**, choisissez **Nouvelle table**. Créez d’abord `prenom_customer` (3 colonnes), puis `prenom_contact_point` (9 colonnes). Remplacez `prenom_` par le préfixe de votre carnet. Pour chaque table, choisissez le moteur **InnoDB** et un interclassement commençant par `utf8mb4_`.

| Table | Colonne | Type | Taille |
|---|---|---|---|
| `prenom_customer` | `id` | INT | |
| | `nom_complet` | VARCHAR | 200 |
| | `ville` | VARCHAR | 100 |
| `prenom_contact_point` | `id` | INT | |
| | `rue` | VARCHAR | 200 |
| | `code_postal` | VARCHAR | 20 |
| | `ville` | VARCHAR | 100 |
| | `pays` | VARCHAR | 3 |
| | `telephone` | VARCHAR | 40 |
| | `memo` | TEXT | |
| | `type` | VARCHAR | 30 |
| | `ref_customer` | INT | |

Pour chaque `id`, choisissez l’attribut **UNSIGNED** et l’index **PRIMARY**, puis cochez **A_I**. Pour `ref_customer`, choisissez **UNSIGNED** et laissez **A_I** décochée. Chaque adresse reprend le numéro d’un client déjà inscrit.

Laissez **Null** décochée pour les colonnes obligatoires (`id`, `nom_complet`, `type` et `ref_customer`). Cochez-la pour les autres colonnes, puis enregistrez chaque table.

**Relier les adresses aux clients.** Ouvrez `prenom_contact_point`, puis **Structure → Vue relationnelle**. Sous **Contraintes de clé étrangère**, choisissez la colonne `ref_customer`. Comme destination, sélectionnez la base de la classe, votre table `prenom_customer` et sa colonne `id`. Enregistrez. Dans la requête générée par phpMyAdmin, retrouvez les deux colonnes que vous venez de relier. Cette **clé étrangère** impose que le numéro de client saisi sur une adresse existe dans la table des clients. [Clés étrangères dans MySQL](https://dev.mysql.com/doc/refman/8.4/en/create-table-foreign-keys.html)

**Charger les fiches de l’exemple.** Dans l’onglet **SQL**, copiez les deux insertions du fichier, remplacez `prenom_` par votre préfixe et exécutez-les une fois, dans l’ordre du fichier. Ouvrez chaque table dans **Parcourir**. Vous devez retrouver deux clientes et quatre adresses. Utilisez le même préfixe dans les requêtes suivantes. [Données des clientes et des adresses](exo/session_05/session_05_contact_points.sql)

1. Exécutez cet `UPDATE` seul. Relevez le message de MySQL, puis exécutez le `SELECT` pour voir quel numéro de client figure sur l’adresse du bureau.

   ```sql
   UPDATE prenom_contact_point
   SET ref_customer = NULL
   WHERE id = 34;
   ```

   ```sql
   SELECT id, rue, ref_customer
   FROM prenom_contact_point
   WHERE id = 34;
   ```

2. Refaites l’essai en remplaçant `NULL` par `99`, puis par `19`. Après chaque tentative, relancez le même `SELECT` et comparez la valeur lue à votre prévision.
3. Relevez le numéro de client sur l’adresse `34` après le dernier essai. Écrivez un second `SELECT` pour retrouver le nom et la ville de cette personne dans `prenom_customer`. À quelle Camille le bureau est-il rattaché ? Gardez la référence `19` pour la prochaine lecture.

<details>
<summary>Comparer les résultats des trois essais</summary>

| Valeur essayée | Résultat de la mise à jour | Client relu sur l’adresse `34` |
|---|---|---:|
| `NULL` | Refus. Le numéro de client est obligatoire. | 12 |
| `99` | Refus. La clé étrangère exige un client existant. | 12 |
| `19` | Le client existe. MySQL accepte le rattachement à Camille de Namur. | 19 |

</details>

### 4. Afficher l’adresse et son destinataire

**Pour l’adresse du 15 rue du Moulin, comment afficher en une seule requête la rue, le nom du client et sa ville ?**

Reprenez vos deux lectures. Quelle valeur avez-vous lue sur la fiche de l’adresse ? Dans quelle colonne avez-vous cherché cette valeur sur la fiche du client ? Écrivez l’égalité au tableau en précisant, de chaque côté, le nom de la table et celui de la colonne.

<details>
<summary>Après la mise en commun, traduire l’égalité en SQL</summary>

Une **jointure** permet d’afficher ensemble les valeurs des deux lignes que vous venez d’associer. Après `JOIN`, on nomme la table des clients. Après `ON`, on écrit l’égalité qui relie chaque adresse à son client. La notation `table.colonne` précise où lire chaque valeur. Ici, la rue vient du point de contact et la ville vient de la fiche du client.

```sql
SELECT prenom_contact_point.rue, prenom_customer.nom_complet, prenom_customer.ville
FROM prenom_contact_point
JOIN prenom_customer ON prenom_contact_point.ref_customer = prenom_customer.id
WHERE prenom_contact_point.id = 34;
```

</details>

1. Remplacez `prenom_` par votre préfixe et exécutez cette jointure pendant que l’adresse `34` porte la référence `19`. Relevez les trois valeurs affichées.
2. La demande de livraison vient de Camille de Liège. Reprenez votre `UPDATE` sur l’adresse `34` pour corriger `ref_customer` de `19` à `12`. Avant de relancer la lecture, prévoyez quelle valeur affichée va changer.
3. Exécutez **exactement la même jointure** et comparez les deux lignes obtenues. Quelle colonne permet de vérifier que le colis est maintenant destiné à la bonne Camille ?

<details>
<summary>Comparer la livraison avant et après la correction</summary>

| Lecture | Rue | Nom du client | Ville du client |
|---|---|---|---|
| Avant la correction | 15 rue du Moulin | Camille Laurent | Namur |
| Après la correction | 15 rue du Moulin | Camille Laurent | Liège |

Le colis doit toujours être livré au 15 rue du Moulin. La correction a rattaché cette adresse à la fiche de Camille de Liège. Les deux clientes portent le même nom. C’est leur ville qui rend le changement visible.

</details>
