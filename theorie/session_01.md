# Théorie de la séance 1 — De la donnée à l’information

[Programme](../index.md) · [Séance 1](../session_01.md) · [SELECT](session_03.md#select) · [Clé primaire (PK)](session_05.md#pk)

Le nombre `122` peut indiquer une durée en secondes, désigner une fiche ou représenter la lettre `z`. Comment un logiciel sait-il ce qu’il doit en faire ? La réponse dépend de deux conventions. L’une indique comment lire les signes enregistrés. L’autre précise ce qu’ils décrivent dans le domaine étudié.

[Valeur et contexte](#valeur-et-contexte) · [Numération](#numération) · [Bits et octets](#bits-et-octets) · [Texte et ASCII](#texte-et-ascii) · [Recherche et comptage](#recherche-et-comptage) · [Base de données et SGBD](#base-de-données-et-sgbd) · [Modèle relationnel](#modèle-relationnel)

## Valeur et contexte

Une **donnée** est une représentation que l’on peut conserver, transmettre ou traiter. Une **valeur** est le contenu particulier que l’on observe. Dans « durée du film en minutes », la durée est la propriété étudiée, la minute est l’unité et `122` est une valeur possible.

On obtient une **information** en interprétant les données dans leur **contexte**. Ce contexte précise l’objet concerné, la propriété décrite, l’unité et, quand cela importe, la date ou la source de l’observation.

| Valeur | Contexte connu | Conclusion justifiée |
|---|---|---|
| `12` | Nombre de documents retenus comme livres | Le classement contient douze livres selon le critère choisi. |
| `12` | Numéro du document dans le corpus | On peut retrouver un document précis, le programme de *La Cantatrice chauve*. |
| `12` | Prix en euros d’un exemplaire | Deux exemplaires au même prix coûtent 24 € avant frais éventuels. |

Doubler le nombre a un sens dans le calcul du prix. Doubler le numéro du programme donne `24`, qui désigne un autre document. La possibilité d’effectuer une opération arithmétique ne suffit donc pas à lui donner un sens.

La source limite aussi ce que l’on peut affirmer. La mention *Special Price £1.99* sur une pochette établit qu’un montant y figure. Pour connaître son prix de vente aujourd’hui, il faudrait une offre actuelle. Une base bien conçue conserve cette distinction, par exemple dans le nom `prix_inscrit`.

## Numération

Un **système de numération** définit comment représenter une quantité par des signes. En numération unaire, chaque marque vaut une unité. Cinq marques représentent cinq unités, quel que soit leur ordre. En **notation positionnelle**, la place d’un chiffre intervient dans sa valeur.

Dans une base `b`, la position la plus à droite d’un entier a le rang zéro et vaut `b⁰ = 1`. La position suivante vaut `b¹`, puis viennent `b²`, `b³`, etc. Déplacer un chiffre d’un rang vers la gauche multiplie sa contribution par la base.

| Convention | Décomposition de la même quantité | Lecture |
|---|---|---|
| Décimale, base 10 | `1 × 10² + 2 × 10¹ + 2 × 10⁰` | Une centaine, deux dizaines et deux unités |
| Vigésimale, base 20 | `6 × 20 + 2` | Six vingtaines et deux unités |
| Sexagésimale, regroupement par 60 | `2 × 60 + 2` | Pour 122 secondes, deux minutes et deux secondes |
| Binaire, base 2 | `64 + 32 + 16 + 8 + 2` | Les puissances de deux qui composent 122 |

L’écriture de la durée `00:02:02` illustre deux conventions à la fois. Chaque groupe s’écrit avec des chiffres décimaux. Le passage au groupe suivant se fait toutes les soixante unités. De même, dans la notation maya étudiée en classe, les points et les barres expriment une valeur à un niveau donné, puis la hauteur de ce niveau indique par quelle puissance de vingt la multiplier.

### Convertir un entier en binaire

On cherche la plus grande puissance de deux inférieure ou égale à 122. C’est 64. Il reste 58, dont on peut retirer 32, puis 16, puis 8. Il reste alors 2. On inscrit donc `0` à la position de valeur 4 et `1` à celle de valeur 2.

| Rang | 7 | 6 | 5 | 4 | 3 | 2 | 1 | 0 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Valeur de la position | 128 | 64 | 32 | 16 | 8 | 4 | 2 | 1 |
| Chiffre | 0 | 1 | 1 | 1 | 1 | 0 | 1 | 0 |
| Contribution | 0 | 64 | 32 | 16 | 8 | 0 | 2 | 0 |

La lecture de gauche à droite donne `01111010`. L’addition des contributions redonne 122. Remplacer le `0` de rang 2 par `1` ajouterait quatre unités, ce qui donnerait 126. Le zéro initial peut disparaître sans changer cet entier, car tous les autres chiffres conservent leur rang à partir de la droite.

## Bits et octets

Un **bit** peut prendre deux valeurs, notées `0` et `1`. Deux bits permettent quatre combinaisons, `00`, `01`, `10` et `11`. À chaque bit supplémentaire, chacune des combinaisons précédentes admet deux prolongements. C’est la raison pour laquelle **n bits permettent 2ⁿ combinaisons**.

Un **octet** est un groupe de huit bits. Il offre donc 256 combinaisons. Si on les emploie toutes pour représenter des entiers consécutifs à partir de zéro, le dernier entier est 255. Le zéro occupe déjà l’une des 256 possibilités.

Ce raisonnement permet de dimensionner un champ. Quatre bits donnent 16 combinaisons et cinq en donnent 32. Pour attribuer un code de longueur fixe différent à chacun des 23 membres d’une association, il faut donc au moins cinq bits si toutes les combinaisons sont utilisables. Avec 33 membres, cinq bits ne suffiraient déjà plus. Le choix du [type de l’identifiant](session_05.md#index) tient donc aussi compte des futures inscriptions.

## Texte et ASCII

Un **caractère** est un élément abstrait d’un texte, par exemple la lettre minuscule `z`. Une convention comme **ASCII** lui attribue un numéro, appelé **point de code**. Le numéro 122 désigne cette lettre dans la table ASCII. Les 128 codes d’ASCII vont de 0 à 127 et tiennent sur sept bits.

L’**encodage** indique comment représenter le texte par des unités numériques. Dans [la représentation d’ASCII sur un octet](https://www.rfc-editor.org/rfc/rfc20.html), on complète les sept bits par un zéro à gauche. Le **décodage** permet de retrouver le caractère à partir des bits quand on connaît la convention employée.

| Ce que l’on veut conserver | Octets en binaire | Explication |
|---|---|---|
| L’entier 122 sur un octet non signé | `01111010` | La somme des positions retenues vaut 122. |
| La lettre `z` en ASCII | `01111010` | Le code 122 désigne la lettre `z`. |
| Le texte `122` en ASCII | `00110001 00110010 00110010` | Les trois caractères `1`, `2` et `2` ont pour codes 49, 50 et 50. |

Le dernier cas explique pourquoi un numéro de téléphone peut occuper plusieurs caractères et conserver un zéro initial. Chaque chiffre écrit fait partie du texte à restituer.

ASCII ne couvre pas `é`. **Unicode** attribue des points de code à un répertoire beaucoup plus vaste. [**UTF-8**](https://www.rfc-editor.org/rfc/rfc3629.html) est une manière de les encoder sur un à quatre octets par point de code. Dans ce codage, `z` occupe un octet et le caractère précomposé `é` en occupe deux. Une longueur exprimée en caractères ne donne donc pas directement une taille en octets.

### Du caractère à l’écran

Une **police de caractères** fournit des dessins appelés **glyphes**. Une fois le texte décodé, le logiciel choisit les glyphes et détermine comment les rendre sur la grille de **pixels** de l’écran. Un changement de police peut modifier le dessin du `z` tout en conservant exactement les mêmes données. Dans certaines écritures, plusieurs caractères contribuent ensemble à un seul dessin visible.

## Recherche et comptage

Un classement regroupe les documents selon un critère, par exemple le support. La recherche d’un compositeur suit un autre critère. Une affiche de cinéma peut mentionner un compositeur tout comme une pochette de disque. Une recherche limitée au groupe « disques » risque donc d’omettre des réponses pertinentes.

La recherche textuelle du navigateur repère une **occurrence**, c’est-à-dire la présence d’une suite de caractères à un endroit du texte. Dans le code HTML du corpus, le nom *Megadeth* figure dans le chemin du fichier (`src`) et dans la description (`alt`) de deux documents. En ignorant la différence entre majuscules et minuscules, on trouve quatre occurrences, deux documents et un même groupe musical. Chacun de ces trois nombres répond à une question différente.

Pour évaluer une recherche, on compare les résultats trouvés aux éléments qui répondent réellement à la question.

| Recherche de montants à payer avec le mot `prix` | Décision du moteur | Diagnostic |
|---|---|---|
| « Prix Louis-Delluc » | Le mot est présent. | **Faux positif**. La mention désigne une récompense. |
| « Special Price £1.99 » | Le mot recherché est absent. | **Faux négatif**. Le document porte bien un montant. |

Une recherche par **champ** peut distinguer un montant d’une récompense dès l’enregistrement. La fiabilité de la réponse dépend ensuite du soin apporté à cette description. Un montant oublié à la saisie restera introuvable par ce champ.

Une **facette** est une dimension de recherche proposée à l’utilisateur, par exemple le support, l’année ou la langue. En combinant plusieurs filtres, il peut examiner différentes parties du même ensemble sans réorganiser les documents.

## Base de données et SGBD

Une **base de données** est un ensemble organisé de données que l’on conserve pour les retrouver et les exploiter. La **persistance** désigne la possibilité de retrouver un état enregistré après la fin de l’utilisation du logiciel. Sur le plateau de classement, les descriptions restent dans le fichier HTML alors que les déplacements à l’écran disparaissent au rechargement. Ces deux éléments ont donc des durées de vie différentes.

Le corpus illustre le principe d’un **fichier plat**. Les descriptions sont réunies dans un fichier que le navigateur peut lire directement. Ce choix convient à un corpus distribué pour consultation. Les besoins changent quand plusieurs personnes doivent corriger des fiches, partager des données et respecter des règles communes.

| Composant | Responsabilité | Exemple |
|---|---|---|
| Base de données | Conserver les données organisées | Les fiches des documents et des utilisateurs |
| Système de gestion de base de données (SGBD) | Définir les structures, contrôler les accès, lire et modifier les données, appliquer les contraintes déclarées | MySQL |
| Application | Traduire les besoins de ses utilisateurs en opérations et présenter les résultats | Un catalogue avec un formulaire de recherche |
| Interface d’administration | Permettre de consulter et d’administrer le système | phpMyAdmin |

Une **requête** formule une demande au système. Une application peut transformer les choix d’un formulaire en requête, transmettre celle-ci au SGBD, puis présenter les lignes reçues sous forme de fiches. Le même résultat peut aussi servir à imprimer une liste.

## Modèle relationnel

Dans le **modèle relationnel**, une relation rassemble des faits qui ont la même structure. On la représente par une table. Chaque ligne décrit un cas et chaque colonne correspond à une propriété définie. Par exemple, une ligne peut décrire un document par son numéro, son titre et son support.

Le mot *relation* a ici un sens précis. En mathématiques, une relation est un ensemble de combinaisons de valeurs, appelées **tuples**. Un ensemble ne contient pas deux fois le même tuple et ses éléments n’ont pas d’ordre imposé. Une table SQL peut s’écarter de ce modèle, par exemple si elle accepte [deux lignes identiques](session_03.md#select). Pour parler du lien entre un document et une collection, on emploiera le mot **association**.

En 1970, [Edgar F. Codd expose le principe d’indépendance des données](https://research.ibm.com/publications/a-relational-model-of-data-for-large-shared-data-banks). Le programme doit pouvoir continuer à demander les mêmes informations si le SGBD change leur organisation physique. Par exemple, l’ajout d’un index peut modifier la façon de retrouver une fiche tout en laissant la demande inchangée.

**SQL** (*Structured Query Language*) permet notamment de décrire le résultat souhaité. On peut demander les titres des documents dont le support est un livre. Le SGBD choisit une manière d’accéder aux données. Cette séparation explique le caractère **déclaratif** de la recherche en SQL. Pour formuler une telle demande, il faut d’abord savoir [ce que décrit chaque champ](session_02.md), puis [comment exprimer les conditions de recherche](session_03.md#select).

---

**1 · Données et représentation** · [2 · Champs et types](session_02.md) · [3 · SQL et CRUD](session_03.md) · [4 · Structure et cohérence](session_04.md) · [5 · Clés et jointures](session_05.md) · [6 · Associations et UML](session_06.md)
