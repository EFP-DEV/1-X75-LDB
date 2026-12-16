# Théorie de la séance 3 — Lire et modifier une table avec SQL

[Programme](../index.md) · [Séance 3](../session_03.md) · [SELECT](session_03.md#select) · [Clé primaire (PK)](session_05.md#pk)

Une demande telle que « Quelle adresse de facturation utiliser pour Iris Roy ? » contient deux décisions. Il faut reconnaître la fiche d’Iris Roy, puis choisir le renseignement à lire sur cette fiche. SQL permet d’exprimer ces décisions séparément. La même distinction aide à comprendre pourquoi une modification peut toucher plusieurs personnes.

[Choix des champs](#choix-des-champs) · [CRUD et SQL](#crud-et-sql) · [SELECT](#select) · [WHERE](#where) · [NULL](#null) · [ORDER BY](#order-by) · [COUNT et AS](#count-et-as) · [INSERT](#insert) · [UPDATE](#update) · [DELETE](#delete) · [Lecture de la syntaxe](#lecture-de-la-syntaxe)

## Choix des champs

L’analyse d’un besoin consiste à déterminer quels faits doivent être conservés pour répondre aux demandes prévues. Lorsqu’un libraire demande de « retrouver le prix de vente d’un livre », conserver un prix est une **exigence explicite**. Supposer que tous les montants sont en euros, TVA comprise, reste une **hypothèse à confirmer**. La nécessité de retrouver le prix pratiqué à une date passée constitue une **information manquante**. Selon la réponse, une valeur actuelle suffira ou il faudra [conserver un historique](session_02.md#historique).

Quatre critères permettent d’examiner une proposition de champ.

| Critère | Question de conception | Conséquence pour un catalogue de films |
|---|---|---|
| Utilité | Quelle opération dépend de ce renseignement ? | La durée permet de retenir les films qui tiennent dans un créneau. |
| Profondeur documentaire | Quelle étendue d’information faut-il conserver sur le sujet ? | Présenter un interprète en trois lignes et documenter toute sa carrière demandent des structures différentes. |
| Précision | Quelles différences doivent rester perceptibles ? | L’année de sortie suffit à classer par décennie. Pour annoncer une première en Belgique, il faut aussi connaître le jour et le pays. |
| Disponibilité | Quelle source peut fournir et maintenir cette information ? | Un budget estimé et un budget confirmé doivent pouvoir être distingués si la comparaison en dépend. |

Réunir plusieurs propositions de tables demande de comparer le sens de leurs colonnes. Deux groupes peuvent employer `tel` et `telephone` pour le même numéro personnel. À l’inverse, un champ `role` peut décrire un personnage interprété dans un film ou une responsabilité éditoriale. La fusion des schémas repose sur la définition des propriétés, puis sur la vérification que chaque demande initiale peut encore recevoir une réponse.

## CRUD et SQL

**CRUD** réunit quatre opérations sur des enregistrements. Le terme décrit ce que fait une application, quel que soit le langage qu’elle emploie.

| Opération | Question à laquelle elle répond | Instruction SQL |
|---|---|---|
| *Create* | Comment enregistrer une nouvelle fiche ? | `INSERT INTO` |
| *Read* | Quelles données peut-on retrouver ? | `SELECT` |
| *Update* | Quelle valeur doit changer sur des fiches existantes ? | `UPDATE` |
| *Delete* | Quelles fiches faut-il retirer ? | `DELETE FROM` |

Il faut préciser ce que l’on crée. `CREATE TABLE` définit une structure qui pourra recevoir des lignes. `INSERT` ajoute des lignes à cette structure. De même, supprimer la dernière fiche avec `DELETE` laisse une table vide dont les colonnes existent toujours.

**SQL** (*Structured Query Language*) est un langage. **MySQL** est le SGBD qui interprète ici les instructions écrites dans ce langage. DB Fiddle et phpMyAdmin fournissent des interfaces pour transmettre des instructions et consulter les résultats.

Les lectures, modifications et suppressions étudiées ici portent sur l’ensemble des lignes qui satisfont leurs conditions. Leur nombre dépend du contenu de la table au moment de la demande. Une recherche peut légitimement renvoyer zéro, une ou plusieurs lignes.

## SELECT

**`SELECT` construit un résultat à partir de valeurs ou d’expressions.** Dans une lecture de table, la clause `FROM` désigne la source. La liste placée après `SELECT` détermine les colonnes du résultat, dans l’ordre où elles sont écrites. La clause facultative `WHERE` indique quelles lignes retenir.

### Une requête expliquée de bout en bout

Voici cinq colonnes des quatre fiches initiales du [script de la classe de jour](../exo/session_03/session_03_personne_jour.sql). L’ensemble des exemples de lecture ci-dessous se rapporte à cet état de la table `personne`.

| nom | prenom | pseudonyme | adresse_facturation | debut_carriere |
|---|---|---|---|---:|
| Lopez Depp | Noa | `NULL` | `NULL` | 2014 |
| Vidal | Sam | Silex | `NULL` | `NULL` |
| Roy | Camille | `NULL` | `NULL` | `NULL` |
| Roy | Iris | `NULL` | 3 rue Haute, 5000 Namur | `NULL` |

L’accueil demande les prénoms et les adresses de facturation des personnes dont le nom est Roy.

```sql
SELECT prenom, adresse_facturation
FROM personne
WHERE nom = 'Roy';
```

Pour raisonner sur cette requête, on peut la lire dans l’ordre suivant.

1. **`FROM personne`** fournit les quatre fiches de départ. Le SGBD sait maintenant dans quelle table chercher les colonnes citées.
2. **`WHERE nom = 'Roy'`** évalue la condition sur chaque fiche. Lopez Depp et Vidal ne satisfont pas la condition. Les deux fiches Roy la satisfont.
3. **`SELECT prenom, adresse_facturation`** reprend ces deux valeurs sur chaque ligne retenue.

| prenom | adresse_facturation |
|---|---|
| Camille | `NULL` |
| Iris | 3 rue Haute, 5000 Namur |

La colonne `nom` intervient dans la décision sans apparaître dans le résultat. La fiche de Camille apparaît même si son adresse est inconnue, car le critère porte uniquement sur son nom. La lecture laisse les quatre fiches de départ intactes.

Cet ordre est un **raisonnement logique** sur le résultat. Pour obtenir le même résultat, le SGBD peut choisir un autre ordre d’accès aux données, par exemple en utilisant un index.

### Choisir des colonnes et choisir des lignes

Le choix des colonnes est appelé **projection**. Le filtrage des lignes est appelé **sélection** dans le vocabulaire du modèle relationnel. Le mot-clé SQL `SELECT` introduit l’ensemble de la requête de lecture, ce qui explique une confusion fréquente avec le terme théorique « sélection ».

| Requête sur les quatre fiches | Lignes | Colonnes du résultat |
|---|---:|---|
| `SELECT * FROM personne;` | 4 | Les 18 colonnes de la table de jour |
| `SELECT prenom FROM personne;` | 4 | Le prénom |
| `SELECT * FROM personne WHERE nom = 'Roy';` | 2 | Les 18 colonnes |
| `SELECT prenom FROM personne WHERE nom = 'Roy';` | 2 | Le prénom |

Dans cette forme de lecture, `*` signifie « toutes les colonnes ». L’absence de `WHERE` laisse passer toutes les lignes. Écrire les noms des colonnes permet de préciser les renseignements attendus et de conserver le même résultat si une autre colonne est ajoutée plus tard à la table.

### Pourquoi le même nom apparaît-il deux fois ?

```sql
SELECT nom
FROM personne
WHERE nom = 'Roy';
```

Le résultat contient deux lignes qui affichent chacune `Roy`. Les prénoms ont cessé d’être visibles, mais les deux fiches ont participé au résultat. En SQL, une projection ordinaire conserve ces répétitions.

Pour approfondir, `SELECT DISTINCT nom FROM personne;` demande les valeurs différentes de `nom`. Il y en a trois dans cet exemple. Avec `SELECT DISTINCT nom, prenom FROM personne;`, c’est le couple complet qui doit être différent. On retrouve quatre couples. La définition d’un doublon dépend donc des colonnes comparées.

## WHERE

Une condition qui permet de décider si une ligne convient est appelée un **prédicat**. Dans `nom = 'Roy'`, le SGBD compare la valeur de la colonne `nom` à la valeur constante `'Roy'`. Le texte entre apostrophes est un **littéral**.

```sql
SELECT prenom, adresse_facturation
FROM personne
WHERE nom = 'Roy' AND prenom = 'Iris';
```

`AND` exige que les deux conditions soient vraies pour **la même ligne**. La première admet Camille et Iris. La seconde écarte Camille. Le résultat contient donc une seule adresse, celle de la rue Haute.

| Expression | Sens |
|---|---|
| `debut_carriere = 2014` | L’année vaut exactement 2014. |
| `debut_carriere >= 2010` | L’année est supérieure ou égale à 2010. |
| `nom = 'Roy' AND prenom = 'Iris'` | Les deux propriétés sont vérifiées ensemble. |
| `nom IN ('Roy', 'Vidal')` | Le nom figure parmi les valeurs proposées. |

L’opérateur `IN` est utile lorsqu’une même colonne peut prendre plusieurs valeurs recherchées. Demander `nom = 'Roy' AND nom = 'Vidal'` exigerait au contraire qu’une même case contienne simultanément les deux noms. On ne retrouverait aucune des quatre fiches.

Le succès du filtre sur Iris repose sur l’état actuel de la table. Une autre personne nommée Iris Roy pourrait être inscrite demain. Pour garantir qu’un critère désigne au plus une fiche, il faut une [contrainte d’unicité ou une clé primaire](session_05.md#pk).

## NULL

`NULL` marque l’absence de valeur enregistrée. Comparer une valeur inconnue à `'Silex'` ne permet de conclure ni à l’égalité ni à l’inégalité. SQL admet donc, en plus de *vrai* et *faux*, le résultat logique *inconnu*. **`WHERE` ne retient que les lignes pour lesquelles la condition est vraie.**

| Valeur de `pseudonyme` | `pseudonyme = 'Silex'` | `pseudonyme <> 'Silex'` | `pseudonyme IS NULL` |
|---|---|---|---|
| `'Silex'` | Vrai | Faux | Faux |
| `'Lune'` | Faux | Vrai | Faux |
| `NULL` | Inconnu | Inconnu | Vrai |

`<>` signifie « différent de ». Avec les quatre fiches initiales, la condition `pseudonyme <> 'Silex'` ne renvoie personne. Le seul pseudonyme connu est Silex. Pour retrouver les trois fiches sans pseudonyme renseigné, on emploie le test prévu à cet effet.

```sql
SELECT nom, prenom
FROM personne
WHERE pseudonyme IS NULL;
```

`IS NOT NULL` effectue le test inverse. `= NULL` produit un résultat inconnu, y compris lorsque la colonne contient elle-même `NULL`. Le texte `'NULL'` entre apostrophes serait une chaîne de quatre caractères.

## ORDER BY

Sans tri demandé, l’ordre des lignes d’un résultat SQL n’est pas garanti. Une lecture qui affiche aujourd’hui les fiches dans l’ordre d’inscription peut les présenter autrement après une modification de la table ou du mode d’accès.

```sql
SELECT nom, prenom
FROM personne
ORDER BY nom ASC, prenom ASC;
```

`ORDER BY` trie les lignes du résultat. `ASC` indique l’ordre croissant et s’applique par défaut. `DESC` indique l’ordre décroissant. Ici, le nom détermine le premier classement. Le prénom départage ensuite les deux Roy, de sorte que Camille précède Iris. Si deux personnes portent les mêmes nom et prénom, leur ordre relatif reste indéterminé. Un [identifiant unique comme dernier critère](session_06.md#tri) peut lever cette égalité.

L’ordre des colonnes dépend de la liste de `SELECT`. L’ordre des lignes dépend de `ORDER BY`. Aucun de ces choix ne modifie les fiches.

## COUNT et AS

Une [**fonction d’agrégation**](https://dev.mysql.com/doc/refman/8.4/en/aggregate-functions.html) produit une valeur à partir d’un ensemble de lignes. `COUNT(*)` compte les lignes retenues. `COUNT(colonne)` compte celles où cette colonne contient une valeur renseignée, y compris le nombre zéro ou une chaîne vide. Seul `NULL` est écarté de ce second comptage.

```sql
SELECT COUNT(*) AS fiches,
       COUNT(adresse_facturation) AS adresses_connues
FROM personne
WHERE nom = 'Roy';
```

| fiches | adresses_connues |
|---:|---:|
| 2 | 1 |

La ligne de Camille contribue au premier total. Seule celle d’Iris contribue au second. `AS` donne un **alias**, un nom de présentation pour la colonne du résultat. Le schéma de `personne` reste inchangé.

Les deux lignes de départ produisent ici une seule ligne de synthèse. Si le filtre ne retenait personne, cette forme de requête sans regroupement explicite renverrait encore une ligne, avec deux zéros. Une lecture des prénoms avec le même filtre renverrait, elle, zéro ligne. C’est pourquoi il faut distinguer la **valeur du compteur** du **nombre de lignes affichées**.

## INSERT

`INSERT INTO` ajoute un ou plusieurs enregistrements à une table. Pour suivre l’évolution d’une seule fiche, prenons l’exemple de Lou Martin dans la table de jour.

```sql
INSERT INTO personne (nom, prenom)
VALUES ('Martin', 'Lou');
```

La correspondance se fait par position. La première valeur va dans `nom` et la deuxième dans `prenom`. Inverser les deux valeurs peut produire une instruction acceptée par le système, car les deux colonnes reçoivent du texte. La lecture de la nouvelle fiche permet de détecter cette erreur de sens. Pour ajouter plusieurs lignes dans une seule instruction, on écrit après `VALUES` plusieurs groupes de valeurs entre parenthèses, séparés par des virgules. Chaque groupe doit respecter le même ordre de colonnes.

Les colonnes omises prennent la valeur prévue par leur définition. Dans cet exemple, `pseudonyme` accepte `NULL` et n’a pas d’autre valeur par défaut. Lou apparaît donc avec un pseudonyme inconnu.

La [table du soir](../exo/session_03/session_03_personne_classe.sql) a un autre schéma. Les deux champs obligatoires y sont `nom_prenom` et `fonction_editeur`. Pour y représenter une inscription de Lou comme personne chargée de la relecture, l’écriture correspondante est la suivante.

```sql
INSERT INTO personne (nom_prenom, fonction_editeur)
VALUES ('Lou Martin', 'relecture');
```

Ces deux instructions illustrent des **schémas différents**. Les exemples qui suivent reprennent uniquement la table de jour après une seule inscription de Lou.

## UPDATE

`UPDATE` agit sur des enregistrements existants. La clause `SET` indique ce qui doit changer. La clause `WHERE` délimite les lignes concernées. On peut d’abord observer la portée du changement en reprenant la même condition dans une lecture.

```sql
SELECT nom, prenom, pseudonyme
FROM personne
WHERE nom = 'Martin' AND prenom = 'Lou';
```

Dans l’état décrit, cette lecture donne une ligne avec `NULL` pour pseudonyme. Le nouveau pseudonyme annoncé est Lune.

```sql
UPDATE personne
SET pseudonyme = 'Lune'
WHERE nom = 'Martin' AND prenom = 'Lou';
```

Le signe `=` joue deux rôles. Dans `SET`, il indique la valeur à **affecter**. Dans `WHERE`, il sert à **comparer**. Après la modification, la lecture précédente affiche Lune. La fiche de Sam conserve le pseudonyme Silex.

Si la demande était répétée, la condition retrouverait toujours Lou, mais le pseudonyme aurait déjà la valeur souhaitée. Une ligne peut donc satisfaire la condition sans subir de changement effectif. Cette différence est détaillée dans [l’analyse des mises à jour du carnet](session_04.md#verification).

## DELETE

`DELETE FROM` retire les lignes qui satisfont la condition.

```sql
DELETE FROM personne
WHERE nom = 'Martin' AND prenom = 'Lou';
```

La lecture de Lou renvoie maintenant zéro ligne et la table de jour contient de nouveau quatre fiches. Si Lou avait simplement cessé d’utiliser son pseudonyme, la demande aurait porté sur une seule valeur. Une mise à jour avec `SET pseudonyme = NULL` aurait conservé la personne.

**Sans `WHERE`, un `UPDATE` ou un `DELETE` porte sur toutes les lignes de la table.** Pour une demande ciblée, une lecture préalable permet de vérifier le nombre et l’identité des fiches. Une seconde lecture permet de contrôler le résultat, y compris les fiches proches qui devaient rester intactes. Dans une base partagée, deux instructions successives peuvent observer des états différents si un autre utilisateur intervient entre les deux.

## Lecture de la syntaxe

| Écriture | Interprétation dans les exemples |
|---|---|
| `personne`, `nom` | Identifiants SQL désignant une table et une colonne |
| `'Roy'` | Texte littéral entre apostrophes |
| `2014` | Nombre entier écrit sans apostrophes |
| `` `role` `` | Nom de colonne délimité par des accents graves en MySQL |
| `,` | Séparation de colonnes, d’expressions ou de valeurs dans une liste |
| `;` | Fin d’une instruction dans les scripts du cours |
| `-- commentaire` | Commentaire jusqu’à la fin de la ligne, avec une espace après les deux tirets |

Dans un manuel, les crochets d’une syntaxe telle que `SELECT colonnes FROM table [WHERE condition]` signalent une partie facultative. Les mots `colonnes`, `table` et `condition` représentent les éléments à préciser. Les exemples complets plus haut montrent la forme écrite dans un fichier SQL.

Le [manuel de référence de SELECT](https://dev.mysql.com/doc/refman/8.4/en/select.html) décrit aussi des clauses qui seront étudiées plus tard. Pour les questions courantes, les pages sur [les valeurs inconnues](https://dev.mysql.com/doc/refman/8.4/en/working-with-null.html), [le tri](https://dev.mysql.com/doc/refman/8.4/en/sorting-rows.html), [INSERT](https://dev.mysql.com/doc/refman/8.4/en/insert.html), [UPDATE](https://dev.mysql.com/doc/refman/8.4/en/update.html) et [DELETE](https://dev.mysql.com/doc/refman/8.4/en/delete.html) détaillent chaque opération.

---

[1 · Données et représentation](session_01.md) · [2 · Champs et types](session_02.md) · **3 · SQL et CRUD** · [4 · Structure et cohérence](session_04.md) · [5 · Clés et jointures](session_05.md) · [6 · Associations et UML](session_06.md)
