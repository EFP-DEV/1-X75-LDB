# Séance 5 — Clés et relations

## Sommaire

- [Désigner un enregistrement](#désigner-un-enregistrement)
  1. [Distinguer les lignes d’une table](#1-distinguer-les-lignes-dune-table)
  2. [Choisir le type du champ](#2-choisir-le-type-du-champ)
  3. [Numéroter les enregistrements à l’insertion](#3-numéroter-les-enregistrements-à-linsertion)
  4. [Nommer le champ et déclarer son rôle](#4-nommer-le-champ-et-déclarer-son-rôle)
- [Les points de contact](#les-points-de-contact)
  1. [Retrouver le client](#1-retrouver-le-client)
  2. [Placer la référence](#2-placer-la-référence)
- [Atelier dans phpMyAdmin — Numéroter le carnet et reprendre les mises à jour](exo/session_05_carnet.md)

## Désigner un enregistrement

Camille Laurent a communiqué son nouveau numéro de téléphone. Dans `prenom_personne`, notre `UPDATE` avec la condition `WHERE nom_complet = 'Camille Laurent'` a remplacé le numéro sur deux fiches. Camille de Liège avait écrit. Camille de Namur s’est retrouvée avec le numéro de quelqu’un d’autre.

L’adresse e-mail de l’expéditrice permettait de distinguer les deux Camille. Pouvait-on alors se servir de l’e-mail pour identifier chaque membre ? Dans le dernier message de la permanence, Lila Bernard demandait à recevoir son courrier à l’adresse de Lina Vermeulen. Après cette mise à jour, la condition `WHERE email = 'lina@mail.com'` retrouve les deux membres. [Séance 4 — Préparer la relève](exo/session_04_3_permanence.md#préparer-la-relève)

Un numéro de téléphone peut aussi être réattribué. Le problème se pose même avec un numéro conçu pour identifier quelque chose. Si une bibliothèque possède deux exemplaires de la même édition d’un livre, les deux portent le même ISBN. Lequel des deux exemplaires a-t-on prêté ? [Agence internationale de l’ISBN](https://www.isbn-international.org/content/what-isbn)

### 1. Distinguer les lignes d’une table

Que l’on enregistre des personnes, des livres ou des commandes, on veut pouvoir désigner une ligne précise ou plusieurs lignes que l’on a choisies. Comment retrouver chacune d’elles, même si les données qu’elle contient changent ? On pourrait lui attribuer une valeur de notre choix et la conserver avec elle.

**Où conserve-t-on une valeur dans une ligne de la table ?**

Le nom est dans un champ, le téléphone dans un autre. Pour conserver cette nouvelle valeur, il nous faut donc un champ. Nous savons déjà décrire un champ par son nom, son type et son caractère obligatoire.

Pourrait-on le laisser vide ? La ligne qui en serait dépourvue serait justement celle qu’on ne pourrait pas désigner par ce moyen. Il faut donc une valeur pour **chaque ligne**. Et si deux lignes reçoivent la même valeur ? On retrouve le problème des deux Camille. La valeur doit être **unique dans la table**. C’est ce qu’on attend de notre identifiant interne.

### 2. Choisir le type du champ

Quelle est la plus petite unité d’information que nous connaissons ? Un **bit**. Avec ses deux valeurs, on peut déjà distinguer deux enregistrements. Le premier reçoit `0`, le deuxième `1`. Que reste-t-il pour le troisième ?

Avec un **entier**, on peut attribuer `1` au premier enregistrement, `2` au deuxième, `3` au troisième. Jusqu’où peut-on aller ? En séance 1, nous avons vu que chaque bit supplémentaire double le nombre de valeurs possibles. Dans MySQL, un `INT` occupe 32 bits, ce qui donne 2³² valeurs. Un entier signé en réserve la moitié aux nombres négatifs. Pour numéroter à partir de 1, on peut choisir un entier non signé (`UNSIGNED`). [Types entiers de MySQL](https://dev.mysql.com/doc/refman/8.4/en/integer-types.html)

| Type | Taille | Plus grand numéro possible |
|---|---|---:|
| `INT` | 32 bits | 2 147 483 647 |
| `INT UNSIGNED` | 32 bits | 4 294 967 295 |
| `BIGINT UNSIGNED` | 64 bits | 18 446 744 073 709 551 615 |

Quatre milliards de numéros, est-ce assez pour Amazon, Temu ou AliExpress ? Cela dépend de ce que représente une ligne. Pour la seule année 2025, les vendeurs indépendants établis aux États-Unis ont vendu plus de 4,6 milliards d’articles sur Amazon. Si on créait une ligne par unité vendue dans une même table, on dépasserait déjà la capacité d’un `INT UNSIGNED`. Dans un catalogue, mille exemplaires vendus peuvent correspondre à une seule référence. [Rapport 2025 d’Amazon sur les vendeurs indépendants](https://cdn-sellingpartners.aboutamazon.com/b2/13/5095e06e4689acedd33672e047d9/small-business-empowerment-report-2025.pdf#page=3)

Une chaîne de caractères conviendrait-elle ? On pourrait appeler deux enregistrements `A` et `B`. Que pourrait-on désigner de plus qu’avec `1` et `2` ? Pour notre usage, un entier suffit.

**Donner un numéro à chaque fiche.** Voici un premier essai de numérotation.

| Numéro proposé | Nom | Ville |
|---|---|---|
| 12 | Camille Laurent | Liège |
| 12 | Camille Laurent | Namur |
| *(vide)* | Noé Simon | Namur |

Gardez le `12` de Camille de Liège. Corrigez les deux autres cases pour que chaque fiche ait son propre numéro. Quel numéro donneriez-vous maintenant pour faire modifier uniquement le téléphone de Camille de Namur ?

<details>
<summary>Vérifier la numérotation</summary>

Une solution est de donner `19` à Camille de Namur et `20` à Noé. Dans ce cas, « corriger le téléphone de la fiche 19 » désigne uniquement Camille de Namur. D’autres numéros conviennent si chaque fiche en a un et qu’il apparaît une seule fois.

</details>

### 3. Numéroter les enregistrements à l’insertion

Le premier enregistrement reçoit `1`, le deuxième `2`. Comment obtenir `3` à partir de ce qui se trouve déjà dans la table ? On lit le plus grand numéro avec `MAX`, on ajoute 1 et on insère la ligne avec ce numéro. Si les enregistrements sont ajoutés l’un après l’autre, la règle paraît suffisante.

**Deux inscriptions à l’accueil.** Deux personnes, A et B, ajoutent chacune une fiche. Au départ, le plus grand numéro enregistré est `23`. Quel numéro B choisit-elle dans chacun des deux cas ?

| Ordre des opérations | Numéro choisi par A | Numéro choisi par B |
|---|---:|---:|
| A enregistre sa nouvelle fiche. Ensuite, B consulte la table. | 24 | … |
| A choisit son numéro. B consulte la table. A enregistre ensuite sa fiche. | 24 | … |

<details>
<summary>Comparer les deux résultats</summary>

Dans le premier cas, B voit la fiche `24` et choisit `25`. Dans le second, le plus grand numéro visible est encore `23`. B choisit donc `24`, tout comme A. Le résultat dépend de l’ordre des lectures et des insertions. C’est une **condition de concurrence** (*race condition*).

</details>

Même avec une seule insertion à la fois, il reste des cas à traiter. Dans une table vide, `MAX` renvoie `NULL` et ajouter 1 à `NULL` donne encore `NULL`. Il faut prévoir le premier numéro. Si on supprime la ligne `24` et que `23` redevient le maximum, notre calcul attribuera `24` à un nouvel enregistrement. L’ancien numéro désignera alors une autre ligne.

MySQL peut se charger de la numérotation. **`AUTO_INCREMENT` est un attribut du champ entier.** Lors d’un `INSERT`, on fournit les données du nouvel enregistrement et on omet ce champ. MySQL attribue le numéro et coordonne les insertions simultanées. Une suppression ou une insertion annulée peut laisser un numéro inutilisé. Les lignes `1`, `2` et `5` restent parfaitement identifiables. [Numérotation automatique dans MySQL](https://dev.mysql.com/doc/refman/8.4/en/example-auto-increment.html) · [Attribution des numéros par InnoDB](https://dev.mysql.com/doc/refman/8.4/en/innodb-auto-increment-handling.html)

### 4. Nommer le champ et déclarer son rôle

Notre champ contient maintenant un entier. Chaque nouvel enregistrement reçoit sa valeur. **Quel nom donneriez-vous à ce champ ?**

<details>
<summary>Après les propositions de la classe</summary>

`id`, `identifiant`, `numero_interne`… Plusieurs noms conviennent. Imaginons qu’une autre personne reprenne notre table et y trouve plusieurs champs entiers. Comment lui indiquer lequel identifie l’enregistrement ? Comment l’indiquer aussi à MySQL, quel que soit le nom que nous avons choisi ?

C’est le rôle de la **clé primaire**. Si nous appelons le champ `id`, nous le déclarons dans la définition de la table par `PRIMARY KEY (id)`. Avec le nom `numero_interne`, la déclaration devient `PRIMARY KEY (numero_interne)`.

Que se passe-t-il si la ligne `12` existe et qu’on essaie d’insérer une autre ligne avec le numéro `12` ? MySQL refuse l’insertion. `AUTO_INCREMENT` s’occupe de l’attribution des numéros. La clé primaire impose une valeur à chaque ligne et garantit son unicité dans cette table. Deux lignes peuvent avoir les mêmes valeurs dans tous leurs autres champs et rester deux enregistrements distincts. [Clé primaire dans MySQL](https://dev.mysql.com/doc/refman/8.4/en/create-table.html)

Revenons à notre `UPDATE`. Si la fiche de Camille de Liège porte le numéro `12`, la condition `WHERE id = 12` limite la correction du téléphone à sa fiche. Pour modifier ensemble les fiches `12` et `19`, la condition `WHERE id IN (12, 19)` sélectionne précisément ces deux enregistrements. On conserve le numéro d’une fiche quand son nom ou son téléphone change. La même valeur continue ainsi de désigner la même ligne.

</details>

## Les points de contact

Dans la table de 68 champs, la rue figure plusieurs fois. On la trouve dans `adresse_domicile_rue`, dans `adresse_livraison_1_rue`, dans `adresse_facturation_rue`. Pour chaque adresse, on retrouve aussi le code postal, la ville, le pays, le téléphone et une note. Une grande partie de la table sert à conserver ces coordonnées. [Table de la séance 4](preparation/session_04_personne_complete.sql)

Reprenons ces champs dans une nouvelle table, `contact_point`. Une ligne contient la rue, le code postal, la ville, le pays, le téléphone et la note d’un point de contact. Nous avons conservé toutes ces valeurs. Pourtant, en lisant la ligne, il nous manque un renseignement que l’ancienne table nous donnait.

**Quelle information les anciens noms de champs permettaient-ils de lire ?**

<details>
<summary>Reprendre la question après les premières réponses</summary>

Dans `adresse_facturation_rue`, le mot « facturation » indiquait à quoi servait l’adresse. Avec le seul champ `rue`, on a perdu cet usage. Comment conserver « facturation », « domicile » ou « livraison » ? Nous savons déjà enregistrer ces valeurs. Ce sont des chaînes de caractères. Ajoutons un champ `type` dans `contact_point`. Chaque ligne peut maintenant indiquer à quoi sert le point de contact.

Ce changement a un coût. Dans l’ancienne table, « facturation » était écrit une fois dans le nom du champ de rue. Toutes les lignes de la table utilisaient ce nom. Désormais, on enregistre la valeur `facturation` dans chaque ligne qui décrit une adresse de facturation.

**Passer d’une fiche à deux lignes.** Voici deux champs d’une même fiche.

| `adresse_facturation_rue` | `adresse_livraison_1_rue` |
|---|---|
| 4 rue du Verger | 6 rue du Pont |

Les deux rues ont été reprises dans `contact_point`. Complétez les deux cases du champ `type`. Vérifiez ensuite que la ligne de livraison donne bien la rue prévue pour le colis dans l’ancienne fiche.

| `rue` | `type` |
|---|---|
| 6 rue du Pont | … |
| 4 rue du Verger | … |

</details>

### 1. Retrouver le client

Qu’avons-nous gagné pour l’instant ? Nous avons une fiche client dans la table `customer` et une adresse dans `contact_point`. Nous savons à quoi sert cette adresse. **À quel client appartient-elle ?** Rien, dans les deux tables, ne nous permet encore de le dire.

On pourrait ajouter le nom du client au point de contact. Que se passe-t-il si deux clients portent le même nom ? On pourrait alors copier les autres renseignements de la fiche. Mais si le client change de nom, il faut corriger la fiche et chacune de ses adresses. Si l’on oublie une copie, laquelle fait foi ? Nous avons besoin d’une seule fiche de référence pour les renseignements du client.

Comment désigner un client ou un point de contact sans recopier sa fiche ? Nous venons de construire une valeur qui désigne **un seul enregistrement** dans une table, même si son contenu change. La valeur de sa **clé primaire** suffit.

### 2. Placer la référence

Pour relier deux enregistrements, on peut donc conserver dans l’un la valeur de la clé primaire de l’autre. Il nous faut un champ. Nous connaissons déjà son type puisque les deux tables utilisent des identifiants de type `INT UNSIGNED`. Reste à choisir son nom. Pour cela, il faut d’abord décider dans quelle table il se trouve.

Plaçons le champ dans `customer`. Que contient-il, du point de vue du client ? Le numéro de son point de contact. Appelons-le `ref_contact_point`. Il permet de retrouver une adresse. Où placer celle de livraison si le champ contient déjà celle de facturation ? Il faut un deuxième champ, puis un troisième pour une deuxième adresse de livraison. Pour les distinguer, nous voilà revenus aux noms de champs qui précisent l’usage et le numéro de l’adresse. Le nombre d’adresses prévu dépend de nouveau du nombre de champs.

Essayons dans l’autre sens. Plaçons le champ dans `contact_point`. Du point de vue de cette adresse, quelle est la question ? « À quel client appartient-elle ? » La valeur à conserver est donc celle de `customer.id`. Appelons ce champ `ref_customer`.

Comment indiquer à la base ce que désigne ce numéro ? Dans la définition de `contact_point`, on déclare `FOREIGN KEY (ref_customer) REFERENCES customer(id)`. Le champ `ref_customer` est ici une **clé étrangère**. Si une adresse porte la valeur `12` dans ce champ, il doit exister un client dont la clé primaire vaut `12`. MySQL refuse une insertion qui ferait référence à un numéro de client inexistant. [Clés étrangères dans MySQL](https://dev.mysql.com/doc/refman/8.4/en/create-table-foreign-keys.html)

**Rattacher une adresse.** Voici les deux fiches de `customer`.

| `id` | `nom_complet` | `ville` |
|---:|---|---|
| 19 | Camille Laurent | Namur |
| 12 | Camille Laurent | Liège |

Dans `contact_point`, l’adresse de livraison de la rue du Pont appartient à Camille de Liège. Quel numéro manque dans la dernière case ? Partez ensuite de la fiche de Camille de Liège et retrouvez les numéros de ses deux points de contact.

| `id` | `rue` | `type` | `ref_customer` |
|---:|---|---|---:|
| 31 | 4 rue du Verger | facturation | 12 |
| 32 | 8 rue des Ateliers | domicile | 19 |
| 33 | 6 rue du Pont | livraison | … |

<details>
<summary>Suivre les deux liens</summary>

La case manquante contient `12`, le numéro de Camille de Liège dans `customer`. En suivant ce `12` dans la colonne `ref_customer`, on retrouve les points de contact `31` et `33`. Chacun a son propre numéro, et tous deux renvoient à la même fiche client.

</details>

Un même client peut donc avoir « une infinité d’adresses ».

**Qu’est-ce qui nous le permet ? Prouvez-moi que j’ai tort.**
