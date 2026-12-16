# Théorie de la séance 5 — Clés primaires, clés étrangères et jointures

[Programme](../index.md) · [Séance 5](../session_05.md) · [SELECT](session_03.md#select) · [Clé primaire (PK)](session_05.md#pk)

Dans le carnet, deux personnes s’appellent Camille Laurent. Pour établir une liste des membres qui portent ce nom, on veut retrouver les deux fiches. Pour changer le téléphone de Camille de Liège, on veut en atteindre une seule. Le même critère convient à la première demande et met la seconde en danger.

[Clé primaire ou PK](#pk) · [UNIQUE](#unique) · [Clé composée](#composite) · [Type et index](#index) · [AUTO_INCREMENT](#auto_increment) · [LAST_INSERT_ID](#last_insert_id) · [Relation 1:N](#relation) · [Clé étrangère ou FK](#fk) · [JOIN et ON](#join)

<a name="pk"></a>

## Clé primaire — PRIMARY KEY, PK

Une **clé primaire** (*primary key*, **PK**) est la colonne ou l’ensemble de colonnes que l’on choisit pour identifier chaque ligne d’une table. La déclaration `PRIMARY KEY` impose deux conditions.

- **Unicité.** Deux lignes distinctes ne peuvent pas porter la même valeur de clé. Si la clé comporte plusieurs colonnes, l’unicité porte sur leur combinaison.
- **Présence.** Chaque colonne de la clé doit contenir une valeur. Aucune ne peut rester à `NULL` dans une ligne enregistrée.

Une table SQL peut être créée sans clé primaire explicite, comme la première version du carnet. Elle peut avoir au plus une clé primaire. Pour comprendre ce que cette déclaration change, considérons les deux lignes de l’exemple commun des clientes.

| id | nom_complet | ville |
|---:|---|---|
| 12 | Camille Laurent | Liège |
| 19 | Camille Laurent | Namur |

La condition `nom_complet = 'Camille Laurent'` est vraie deux fois. Avec `id` déclaré clé primaire, la condition `id = 12` peut être vraie **au plus une fois**. Si la ligne 12 a été supprimée, elle est vraie zéro fois. La clé garantit l’unicité d’un résultat éventuel. L’existence de la fiche recherchée se vérifie par la lecture.

```sql
SELECT id, nom_complet, ville
FROM customer
WHERE id = 12;
```

Le résultat attendu est la ligne de Liège. Dans ce chapitre, `customer` et `contact_point` désignent les tables de l’exemple, sans le préfixe personnel utilisé en classe. Les numéros 12 et 19 appartiennent à cet exemple. Le carnet de 23 membres a sa propre numérotation.

### Quel type convient au numéro de fiche ?

1. **Un bit suffit-il ?** Si `0` et `1` désignent les deux Camille, il ne reste aucune valeur pour Noé.
2. **Un entier suffit-il ?** Les numéros 12, 19 et 20 distinguent trois fiches. On peut continuer à attribuer un entier différent à chaque inscription, dans les limites du type choisi.
3. **Faut-il une chaîne de caractères ?** Pour les codes de cartes `A012` et `B012`, il faudrait conserver les lettres et les zéros initiaux. Le numéro interne du carnet n’a pas à reproduire un tel code.

L’entier est donc le premier de ces choix qui suffit pour les numéros internes du carnet. Il reste à choisir sa capacité et à déclarer la règle d’identité.

### Comment exprimer la règle en SQL ?

```sql
CREATE TABLE customer (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nom_complet VARCHAR(200) NOT NULL,
    ville VARCHAR(100),
    PRIMARY KEY (id)
) ENGINE=InnoDB;
```

La ligne `PRIMARY KEY (id)` désigne la clé de la table. Le nom `id` est une convention choisie par l’auteur du schéma. Appeler une colonne `id` sans lui donner de contrainte laisserait la base accepter deux valeurs identiques. À l’inverse, une colonne nommée `numero_membre` peut parfaitement servir de clé primaire.

| Élément de la définition | Question résolue |
|---|---|
| `INT UNSIGNED` | Quels nombres cette colonne peut-elle contenir ? |
| `NOT NULL` | Une ligne peut-elle rester sans valeur dans cette colonne ? |
| `PRIMARY KEY (id)` | Quelle valeur permet de désigner une ligne sans ambiguïté ? |
| `AUTO_INCREMENT` | Qui peut produire un numéro lors d’une insertion ? |

Une clé primaire impose déjà la présence d’une valeur. L’écriture explicite de `NOT NULL` rend cette propriété visible à la lecture. Une clé primaire peut être attribuée manuellement. Une numérotation automatique est un choix supplémentaire.

### Identité de la ligne et identité de la personne

Imaginons que l’accueil enregistre deux fois la même inscription. Si la première fiche reçoit le numéro 24 et la seconde le numéro 25, la contrainte de clé primaire est respectée. Les lignes sont distinctes. Il reste à déterminer si elles concernent une ou deux personnes réelles.

Cette distinction permet d’interpréter un comptage. `COUNT(*)` donne le nombre de fiches. Pour assimiler ce total au nombre de personnes, il faut en plus que la règle « une seule inscription par personne » soit effectivement respectée. Les noms identiques des deux Camille montrent aussi qu’effacer automatiquement les homonymes ferait perdre une inscription légitime.

<a name="unique"></a>

## Choisir une clé et comprendre UNIQUE

Un **identifiant métier** a une signification dans l’activité, par exemple un numéro de carte délivré par l’association. Un **identifiant interne** est attribué pour les besoins de la base. Pour choisir une clé, on examine sa portée, sa disponibilité et sa stabilité.

- Un ISBN peut désigner une édition dans un format donné. Deux exemplaires physiques de cette édition peuvent porter le même ISBN. Une bibliothèque qui prête un exemplaire précis doit pouvoir identifier cet exemplaire.
- Une adresse électronique peut être partagée ou remplacée. Le carnet autorise le partage. Lui imposer l’unicité empêcherait une demande légitime.
- Un numéro interne qui reste inchangé lors d’un déménagement permet de conserver toutes les références à la même fiche.

La **stabilité** est un critère de conception. La déclaration `PRIMARY KEY` n’interdit pas à elle seule toute modification d’une clé. Choisir une valeur que l’on n’aura normalement jamais à corriger simplifie les liens entre tables.

On appelle **clé candidate** un ensemble minimal de colonnes dont les valeurs sont toujours renseignées et permettent d’identifier une ligne de façon unique dans tous les cas admis. *Minimal* signifie qu’en retirant l’une des colonnes, on perdrait la garantie d’unicité. Lorsqu’il existe plusieurs clés candidates, on en choisit une comme clé primaire.

Supposons que chaque membre reçoive aussi un numéro de carte obligatoire et unique. On peut conserver `id` comme clé primaire et déclarer `numero_carte VARCHAR(20) NOT NULL UNIQUE`. La table possède alors deux moyens garantis d’identifier une ligne. MySQL autorise plusieurs contraintes `UNIQUE`. Sur une colonne facultative, `UNIQUE` permet plusieurs `NULL`, puisque la valeur à comparer manque. Le [manuel de CREATE TABLE](https://dev.mysql.com/doc/refman/8.4/en/create-table.html) précise ces règles.

<a name="composite"></a>

## Clé composée

Une clé est **composée** lorsqu’elle réunit plusieurs colonnes. Supposons que l’on souhaite enregistrer une seule fois la participation d’un utilisateur à un tableau. Dans la table `board_user`, on choisit `PRIMARY KEY (board_id, user_id)`.

| board_id | user_id | Interprétation |
|---:|---:|---|
| 8 | 12 | Le compte 12 collabore au tableau 8. |
| 8 | 19 | Un deuxième compte collabore au tableau 8. |
| 9 | 12 | Le compte 12 collabore aussi au tableau 9. |

La valeur 8 se répète dans la première colonne et la valeur 12 dans la seconde. Chaque couple reste unique. Une seconde ligne `(8, 12)` serait refusée. La condition `WHERE board_id = 8` retrouve deux collaborations. Pour en désigner une seule par sa clé, il faut préciser les deux composantes, par exemple `WHERE board_id = 8 AND user_id = 12`.

La validité de cette clé dépend de ce que représente une ligne. Un même utilisateur peut écrire deux commentaires sous une même épingle. Imposer l’unicité du couple auteur et épingle aux commentaires interdirait le second message. La [séance 6](session_06.md) développe ce cas.

<a name="index"></a>

## Type de l’identifiant et index

Dans MySQL, [un `INT` occupe quatre octets](https://dev.mysql.com/doc/refman/8.4/en/integer-types.html), soit 32 bits. Les 2³² combinaisons donnent, avec `UNSIGNED`, les entiers de 0 à 4 294 967 295. Un `INT` signé réserve une partie de ces combinaisons aux nombres négatifs et va de −2 147 483 648 à 2 147 483 647. Le choix dépend du nombre d’identifiants que la table devra attribuer au cours de sa vie.

Un **index** est une structure que le SGBD utilise pour retrouver des lignes à partir de certaines valeurs. Le moteur de stockage [InnoDB organise les lignes autour de l’index de clé primaire](https://dev.mysql.com/doc/refman/8.4/en/innodb-index-types.html) lorsqu’une telle clé est définie. Une recherche de la fiche 12 peut ainsi emprunter cet index. La clé exprime la règle d’identité et l’index fournit un moyen technique de la faire respecter et de retrouver la ligne. L’ordre d’affichage d’une requête reste à préciser avec `ORDER BY`.

## AUTO_INCREMENT

Comment deux guichets peuvent-ils attribuer des numéros sans se gêner ? Prenons un carnet dont le plus grand numéro est 23. Chaque guichet calcule `MAX(id) + 1` avant d’insérer sa fiche.

| Moment | Guichet A | Guichet B |
|---|---|---|
| 1 | Lit 23 et prépare 24. | |
| 2 | | Lit encore 23 et prépare 24. |
| 3 | Enregistre la fiche 24. | |
| 4 | | Propose 24. La clé primaire refuse le doublon. |

Si B avait lu le maximum après l’insertion de A, il aurait calculé 25. Le résultat dépend de l’ordre dans lequel deux opérations concurrentes se déroulent. C’est une **condition de concurrence** (*race condition*). La clé primaire protège la table du doublon, mais la seconde inscription reste à faire. De plus, sur une table vide, `MAX(id)` renvoie `NULL` et le calcul ne donne aucun premier numéro.

Avec `AUTO_INCREMENT`, le SGBD coordonne l’attribution des numéros au moment des insertions. L’application peut omettre `id` de la liste des colonnes à remplir. L’option **A_I** de phpMyAdmin correspond à ce mécanisme.

Une suppression ou une insertion annulée peut laisser un numéro inutilisé. [Le fonctionnement d’InnoDB](https://dev.mysql.com/doc/refman/8.4/en/innodb-auto-increment-handling.html) autorise ces interruptions dans la suite. Renuméroter les autres lignes risquerait de changer le sens de références déjà enregistrées.

## LAST_INSERT_ID

Dans un carnet où subsistent les numéros 1, 2 et 5, trois questions appellent trois réponses différentes.

| Question | Expression MySQL | Réponse |
|---|---|---|
| Combien de fiches existent ? | `COUNT(*)` | 3 |
| Quel est le plus grand numéro présent ? | `MAX(id)` | 5 |
| Quel numéro mon insertion vient-elle de produire ? | `LAST_INSERT_ID()` | La liste seule ne permet pas de le déduire. |

Dans l’exemple suivant, l’insertion d’une cliente et la recherche de sa fiche ont lieu sur **la même connexion** au serveur.

```sql
INSERT INTO customer (nom_complet, ville)
VALUES ('Samira Diallo', 'Mons');

SELECT id, nom_complet, ville
FROM customer
WHERE id = LAST_INSERT_ID();
```

Une **connexion** correspond ici au dialogue ouvert entre un client SQL et le serveur. Le serveur conserve le résultat de `LAST_INSERT_ID()` pour chaque connexion. Une insertion effectuée par un collègue sur une autre connexion peut modifier le maximum de la table sans changer le numéro obtenu pour Samira.

Après une insertion réussie qui génère plusieurs numéros en une seule instruction, [`LAST_INSERT_ID()` renvoie le premier numéro généré](https://dev.mysql.com/doc/refman/8.4/en/information-functions.html#function_last-insert-id). Cette fonction se lit juste après l’insertion concernée. Elle ne sert ni à prédire le numéro suivant ni à confirmer, à elle seule, qu’une insertion a réussi.

<a name="relation"></a>

## Relation un-à-plusieurs et sens de la référence

Une personne peut disposer de plusieurs points de contact. Dans le modèle retenu, chaque point de contact appartient à un seul client. Ces deux phrases se lisent dans des sens opposés et décrivent ensemble une association **un-à-plusieurs**, abrégée **1:N**.

```mermaid
classDiagram
    direction LR
    Client "1" -- "0..*" PointDeContact : possède
```

Le `1` placé près de `Client` compte les clients pour un point de contact. Le `0..*` près de `PointDeContact` compte les points de contact pour un client. On admet ici qu’un client puisse déjà exister avant la saisie de sa première adresse.

Reprenons les clientes 12 et 19 et donnons un numéro propre à chaque point de contact.

| id | rue | type | ref_customer |
|---:|---|---|---:|
| 31 | 4 rue du Verger | facturation | 12 |
| 32 | 8 rue des Ateliers | domicile | 19 |
| 33 | 6 rue du Pont | livraison | 12 |
| 34 | 15 rue du Moulin | livraison | 12 |

Sur la ligne 34, le nombre 34 identifie l’adresse. Le nombre 12 indique à qui elle appartient. Le même numéro 12 apparaît trois fois dans `ref_customer`, car trois adresses concernent la même personne. La contrainte d’unicité qui porte sur `customer.id` ne s’étend pas à la colonne qui y fait référence.

Si la fiche du client devait porter le numéro de chacune de ses adresses, la cliente 12 aurait déjà besoin de trois emplacements. En plaçant la référence sur l’adresse, chaque ligne contient exactement un numéro de client. Une nouvelle adresse demande une nouvelle ligne, sans ajout de colonne. C’est pourquoi, dans ce modèle 1:N, **la référence est du côté plusieurs**.

<a name="fk"></a>

## Clé étrangère — FOREIGN KEY, FK

Une **clé étrangère** (*foreign key*, **FK**) est une contrainte qui relie une ou plusieurs colonnes d’une table à une clé référencée. Dans cet exemple, toute valeur renseignée dans `contact_point.ref_customer` doit exister dans `customer.id`. Cette garantie fait partie de l’**intégrité référentielle**.

Voici une version réduite de la table des adresses, qui conserve les colonnes utiles au raisonnement.

```sql
CREATE TABLE contact_point (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    rue VARCHAR(200),
    type VARCHAR(30) NOT NULL,
    ref_customer INT UNSIGNED NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (ref_customer) REFERENCES customer (id)
) ENGINE=InnoDB;
```

`FOREIGN KEY (ref_customer)` nomme la colonne locale. `REFERENCES customer (id)` précise la table et la colonne dans lesquelles la valeur doit exister. Pour cette référence entière, la taille et le caractère signé ou non signé des deux colonnes doivent correspondre. La définition utilise donc `INT UNSIGNED` des deux côtés.

`contact_point.id` reçoit son propre numéro. La colonne `ref_customer` reçoit le numéro d’un client déjà inscrit. Lui attribuer automatiquement un nouveau nombre ne permettrait pas de choisir le client auquel l’adresse appartient.

### Trois contrôles différents

Le bureau de la cliente de Liège correspond à l’adresse 34. Supposons que seuls les clients 12 et 19 existent. Voici ce que donneraient trois propositions de rattachement avec les contraintes précédentes.

| Valeur proposée | Question examinée | Conséquence |
|---|---|---|
| `NULL` | Un client doit-il être indiqué ? | `NOT NULL` refuse l’absence de numéro. |
| `99` | Le client indiqué existe-t-il ? | La clé étrangère refuse une référence inexistante. |
| `19` | Est-ce le client qui a demandé cette livraison ? | La référence existe. La base accepte 19, qui désigne pourtant la cliente de Namur. |

Avec une référence facultative, la seule clé étrangère permettrait `NULL`. Avec seulement `NOT NULL`, le numéro 99 serait une valeur entière présente. Les deux contraintes répondent à deux questions différentes. La troisième exige de confronter la fiche à la demande réelle.

Avec la définition ci-dessus, InnoDB refuse aussi de supprimer la cliente 12 tant qu’une adresse la référence. Une suppression laisserait sinon une adresse dont on ne pourrait plus retrouver le client. Le [manuel sur les clés étrangères](https://dev.mysql.com/doc/refman/8.4/en/create-table-foreign-keys.html) décrit les autres règles que l’on peut choisir pour ces opérations.

<a name="join"></a>

## Jointure interne — JOIN et ON

Une **jointure** construit des lignes de résultat en rapprochant les lignes de plusieurs tables. Pour retrouver le destinataire de l’adresse 34 à la main, on lit d’abord `ref_customer` sur cette adresse. On cherche ensuite la ligne de `customer` dont `id` porte la même valeur. La clause `ON` exprime cette correspondance en une seule requête.

```sql
SELECT contact_point.rue, customer.nom_complet, customer.ville
FROM contact_point
JOIN customer ON contact_point.ref_customer = customer.id
WHERE contact_point.id = 34;
```

La notation `table.colonne` est un **nom qualifié**. Les deux tables possèdent une colonne `id`. Écrire `contact_point.id` précise que le numéro 34 désigne une adresse. Dans le schéma complet du cours, les deux tables possèdent aussi une ville. La requête demande la ville du client, qui peut différer de la localité de livraison.

| Partie de la requête | Rôle |
|---|---|
| `FROM contact_point` | Prendre les lignes des adresses comme point de départ. |
| `JOIN customer` | Introduire les lignes des clients dans la recherche. |
| `ON contact_point.ref_customer = customer.id` | Former les couples adresse et client dont les numéros correspondent. |
| `WHERE contact_point.id = 34` | Retenir les couples qui concernent l’adresse 34. |
| `SELECT …` | Présenter les trois propriétés demandées. |

Si la référence vaut 19, la ville affichée est Namur. Une fois la demande de la cliente de Liège confirmée, la correction s’écrit ainsi.

```sql
UPDATE contact_point
SET ref_customer = 12
WHERE id = 34;
```

Le numéro 34 répond à la question « quelle adresse faut-il corriger ? ». Le numéro 12 répond à la question « à quelle cliente faut-il la rattacher ? ». Une clause `WHERE ref_customer = 19` aurait aussi déplacé l’adresse 32. La condition sur la clé primaire de l’adresse limite la correction à la ligne voulue. La même jointure permet alors de comparer les deux états.

| Référence sur l’adresse 34 | rue | nom_complet | ville du client |
|---:|---|---|---|
| 19 | 15 rue du Moulin | Camille Laurent | Namur |
| 12 | 15 rue du Moulin | Camille Laurent | Liège |

Le nom est identique dans les deux résultats. Une vérification limitée à la rue et au nom laisserait passer l’erreur. Afficher la ville ou le numéro du client permet de voir quelle personne la requête a retrouvée.

### Combien de lignes une jointure produit-elle ?

Dans cette écriture, `JOIN` a le sens de `INNER JOIN`, une **jointure interne**. Chaque couple qui vérifie la condition produit une ligne. Une ligne sans correspondance ne contribue pas au résultat.

Avec les quatre adresses du tableau initial, retirer le filtre sur l’adresse 34 donne quatre couples. Trois concernent la cliente 12 et un concerne la cliente 19. Si l’on ajoute un client qui n’a aucune adresse, cette jointure donne toujours quatre lignes. Compter son résultat revient ici à compter des adresses rattachées, même si les seules colonnes affichées sont le nom et la ville des clients.

**Déclarer une clé étrangère et écrire une jointure sont deux opérations indépendantes.** La contrainte contrôle les données lors des écritures. La [jointure](https://dev.mysql.com/doc/refman/8.4/en/join.html) exprime une correspondance lors de la lecture. SQL permet d’écrire cette égalité même si aucune clé étrangère n’a été déclarée. Dans ce cas, une référence erronée peut avoir été enregistrée et la jointure interne peut rendre la ligne sans correspondance invisible dans le résultat.

---

[1 · Données et représentation](session_01.md) · [2 · Champs et types](session_02.md) · [3 · SQL et CRUD](session_03.md) · [4 · Structure et cohérence](session_04.md) · **5 · Clés et jointures** · [6 · Associations et UML](session_06.md)
