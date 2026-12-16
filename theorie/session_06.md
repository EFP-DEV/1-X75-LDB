# Théorie de la séance 6 — Des associations du modèle aux lignes des tables

[Programme](../index.md) · [Pinterest](../X75A_session_06_pinterest.md) · [Steam](../X75B_session_06_steam.md) · [SELECT](session_03.md#select) · [Clé primaire (PK)](session_05.md#pk)

Un compte publie une épingle, un autre l’aime et tous deux échangent des commentaires. Ces trois actions concernent des comptes et une même épingle. Pourquoi faut-il une colonne pour le créateur, une table pour les mentions « J’aime » et une autre table pour les commentaires ? La réponse tient à ce que l’on doit pouvoir retrouver séparément.

[Modèle conceptuel](#mcd) · [Multiplicités UML](#multiplicites) · [Créateur](#createur) · [Association N:N](#nn) · [Rôle dans une collaboration](#role) · [Commentaire](#commentaire) · [Horodatage et tri](#tri) · [Lecture du schéma SQL](#schema)

Les exemples s’appuient sur [Pinterest pour X75 A](../exo/session_06/session_06_pinterest.sql) et sur [le schéma simplifié de Steam pour X75 B](../steam.sql). Pour Steam, la distinction entre la première [base collaborative](../steam_collaborative.sql) et le schéma simplifié permet aussi de comprendre où enregistrer le rôle d’un studio. Les numéros choisis servent à suivre les exemples. Dans la base de classe, les numéros se lisent sur les fiches concernées.

<a name="mcd"></a>

## Modèle conceptuel des données et diagramme de classes

Le **modèle conceptuel des données** (**MCD**) exprime les objets que l’on souhaite décrire, les faits qui les relient et les règles qui s’appliquent à ces faits. Il permet de discuter d’une application avant de choisir des noms de colonnes ou un type d’entier.

Le cours utilise le **diagramme de classes UML** pour représenter ce modèle. Une **classe** regroupe des objets qui partagent une même définition. Une **instance** est un cas particulier de cette classe. Un **attribut** décrit une propriété. Une **association** exprime un lien possible entre des instances.

| Notion | Exemple dans Pinterest | Exemple dans Steam |
|---|---|---|
| Classe | Épingle | Jeu |
| Instance | L’épingle 41 publiée par le compte 8 | La fiche du jeu *Orin méje* |
| Attribut | Le titre de l’épingle | Le titre du jeu |
| Association | Un utilisateur publie une épingle. | Un utilisateur crée une fiche de jeu. |
| Lien particulier | Le compte 8 a publié l’épingle 41. | Le compte de sam a créé la fiche d’*Orin méje*. |

Les exemples de lignes permettent de réfuter certaines hypothèses. Deux épingles publiées par le même compte suffisent à réfuter la règle « un compte publie au maximum une épingle ». En revanche, observer deux épingles pour chaque compte dans un exercice n’établit pas une obligation d’en publier exactement deux. La règle se déduit des possibilités que l’application doit offrir, y compris à un compte qui vient d’être créé.

<a name="multiplicites"></a>

## Lire les multiplicités UML dans les deux sens

La **multiplicité** indique combien d’instances d’une classe peuvent être liées à une instance de l’autre classe. Elle se place près de la classe dont on compte les instances.

```mermaid
classDiagram
    direction LR
    class Epingle["Épingle"]
    Utilisateur "1" -- "0..*" Epingle : publie
```

Pour une épingle donnée, combien d’utilisateurs en sont les créateurs ? Un seul. Le `1` se place près d’`Utilisateur`. Pour un utilisateur donné, combien d’épingles peut-il publier ? Il peut encore n’en avoir publié aucune, puis en publier plusieurs. Le `0..*` se place près d’`Épingle`.

| Écriture | Minimum | Maximum | Interprétation |
|---|---:|---|---|
| `1` | 1 | 1 | Une et une seule instance |
| `0..1` | 0 | 1 | Aucune ou une instance |
| `0..*` | 0 | Aucune borne fixée par cette règle | Aucune, une ou plusieurs instances |
| `1..*` | 1 | Aucune borne fixée par cette règle | Au moins une instance |

Le minimum indique si la participation est obligatoire. Le maximum permet notamment de décider si une seule référence peut suffire. Le symbole `*` laisse le maximum ouvert dans le modèle. La capacité matérielle de la base demeure finie.

<a name="createur"></a>

## Un créateur pour plusieurs fiches

Dans une association **un-à-plusieurs**, chaque fiche du côté « plusieurs » peut indiquer son unique créateur. Un même numéro de créateur apparaît alors sur plusieurs lignes. Dans Pinterest, `pin.creator_id` désigne le compte qui a publié l’épingle. Dans Steam, `game.creator_id` désigne le compte qui a créé la fiche du jeu.

Voici trois épingles, dont deux portent le titre A.

| id | label | img_src | creator_id |
|---:|---|---|---:|
| 41 | A | a.jpg | 8 |
| 42 | B | b.jpg | 8 |
| 57 | A | a.jpg | 11 |

```sql
SELECT id, label, img_src
FROM pin
WHERE creator_id = 8;
```

La lecture renvoie les épingles 41 et 42. Une recherche sur le titre A aurait renvoyé 41 et 57, qui appartiennent à deux comptes différents. Pour remplacer l’image de l’épingle B du compte 8, son numéro 42 permet de désigner exactement la fiche concernée. `creator_id` et `id` répondent donc à deux recherches différentes.

Les numéros ont une portée locale. Le compte 8, le tableau 8 et l’épingle 8 peuvent tous exister dans une même base. La présence du même nombre dans deux tables ne permet d’affirmer un lien que si le schéma attribue ce sens aux colonnes comparées.

### Créateur du tableau et contenu du tableau

Le modèle de Pinterest distingue aussi les tableaux (`board`) des épingles (`pin`). Un créateur commun permet de dire qu’un compte a créé les deux objets. Il ne permet pas de déduire qu’une épingle est rangée dans un tableau donné. Le même compte pourrait posséder trois tableaux.

Pour établir ce classement, il faudrait conserver un lien entre l’épingle et le tableau. La table `board_user` du script relie un tableau à ses collaborateurs. Aucune de ses colonnes ne désigne une épingle. C’est un exemple de question à laquelle les données disponibles ne permettent pas de répondre.

<a name="nn"></a>

## Plusieurs-à-plusieurs et table d’association

Une épingle peut recevoir les mentions « J’aime » de plusieurs personnes. Une personne peut aimer plusieurs épingles. Ces deux possibilités définissent une association **plusieurs-à-plusieurs** (**N:N**).

```mermaid
classDiagram
    direction LR
    class Epingle["Épingle"]
    Utilisateur "0..*" -- "0..*" Epingle : aime
```

Une seule colonne dans `pin` ne pourrait désigner qu’un utilisateur à la fois. Une seule colonne dans `user` ne pourrait désigner qu’une épingle à la fois. On introduit une **table d’association**. Une ligne y représente un lien particulier entre deux objets.

| id de la mention | user_id | pin_id |
|---:|---:|---:|
| 71 | 11 | 41 |
| 72 | 15 | 41 |
| 73 | 11 | 42 |

En fixant `pin_id = 41`, on retrouve les comptes 11 et 15. En fixant `user_id = 11`, on retrouve les épingles 41 et 42. Les mêmes trois lignes permettent les deux lectures. Conserver uniquement un compteur de mentions sur chaque épingle ferait perdre la possibilité de répondre à la seconde question.

La table Steam suit le même principe avec `game_id` à la place de `pin_id`. Dans les deux bases, le nom SQL de la table s’écrit `` `like` `` entre accents graves, car `LIKE` est aussi un mot du langage SQL.

### Que mesure le nombre de mentions ?

Supposons que l’application autorise une seule mention active par compte et par épingle. Si chaque mention désigne bien un compte existant, cette règle permet de déduire le nombre de comptes qui aiment une épingle en comptant ses mentions. Une clé primaire portant uniquement sur le numéro de mention ne suffit pas à garantir cette équivalence. Une nouvelle ligne `(74, 11, 41)` aurait un numéro distinct tout en répétant la participation du compte 11. L’épingle 41 aurait alors trois mentions pour deux comptes distincts.

Une contrainte `UNIQUE (user_id, pin_id)` permettrait d’exprimer cette règle si elle était retenue. La table `like` fournie pour Pinterest ne contient pas cette contrainte. En revanche, la [clé composée de `board_user`](session_05.md#composite) garantit effectivement l’unicité du couple tableau et collaborateur.

<a name="role"></a>

## Une propriété qui dépend de l’association

Dans la première base Steam, plusieurs propositions séparent développeurs et éditeurs. Supposons qu’un même studio développe un jeu et en édite un autre. Enregistrer un seul rôle dans sa fiche obligerait à choisir entre deux faits valides. Une colonne unique dans la fiche du jeu poserait le problème inverse lorsque plusieurs studios interviennent sur ce jeu.

Le schéma simplifié décrit donc une **collaboration**. Chaque collaboration associe un compte, un jeu et le rôle de ce compte pour ce jeu.

```mermaid
classDiagram
    direction LR
    Utilisateur "1" -- "0..*" Collaboration
    Jeu "1" -- "0..*" Collaboration
    class Collaboration {
        role
    }
```

| user_id | game_id | role |
|---:|---:|---|
| 8 | 1 | dev |
| 8 | 2 | edit |
| 11 | 1 | edit |

Les deux premières lignes montrent que le compte seul ne détermine pas le rôle. La première et la troisième montrent que le jeu seul ne le détermine pas davantage. La participation est donc le sujet auquel rattacher le rôle.

Dans le script, le type [`ENUM('dev', 'edit')`](https://dev.mysql.com/doc/refman/8.4/en/enum.html) énumère les deux rôles prévus. La colonne `game.creator_id` conserve une autre information, celle du compte qui a créé la fiche. Une participation supplémentaire laisse intacte l’identité de ce créateur.

Pour décider si le couple `(user_id, game_id)` pourrait suffire comme clé, une règle supplémentaire est nécessaire. Un studio peut-il cumuler les deux rôles sur un seul jeu ? Une contrainte d’unicité sur ce couple l’empêcherait de conserver les deux participations sur deux lignes. La structure du schéma simplifié autorise plusieurs lignes pour un même couple.

<a name="commentaire"></a>

## Pourquoi un commentaire possède-t-il son propre identifiant ?

Un compte peut poser une question et écrire un remerciement sous la même épingle. Les deux messages ont alors le même auteur et la même destination. Ils peuvent même avoir un texte identique si l’auteur écrit deux fois « Merci ». On doit pourtant pouvoir corriger ou déplacer un seul de ces messages.

Le commentaire possède donc sa propre identité. Il est lié à un auteur et à une publication par deux associations distinctes.

```mermaid
classDiagram
    direction LR
    class Epingle["Épingle"]
    Utilisateur "1" -- "0..*" Commentaire : écrit
    Epingle "1" -- "0..*" Commentaire : reçoit
```

Dans cet extrait du modèle, chaque commentaire a exactement un auteur et concerne exactement une épingle. Un utilisateur peut n’avoir encore écrit aucun commentaire. Une épingle peut n’en avoir reçu aucun. Dans Steam, c’est le jeu qui reçoit le commentaire.

| id | label | user_id | pin_id | created_on |
|---:|---|---:|---:|---|
| 91 | Où cette photo a-t-elle été prise ? | 11 | 41 | 2026-12-09 19:03:00 |
| 92 | À Liège. | 8 | 41 | 2026-12-09 19:04:12 |
| 93 | Merci. | 11 | 41 | 2026-12-09 19:04:12 |
| 94 | Quand le bâtiment a-t-il ouvert ? | 11 | 41 | 2026-12-09 19:06:00 |

### Déplacer un commentaire

Le message 94 aurait dû accompagner l’épingle 42. Dans cet exemple, son auteur et son texte sont corrects. Le seul fait à corriger est le lien avec l’épingle. Le numéro 94 permet de désigner le message quelle que soit sa destination.

```sql
UPDATE `comment`
SET pin_id = 42
WHERE id = 94;
```

Une condition `WHERE user_id = 11 AND pin_id = 41` aurait concerné trois lignes, les messages 91, 93 et 94. Le filtre sur la clé du commentaire limite la correction à la dernière ligne. Dans Steam, la même opération porte sur `game_id`.

| Observation | Avant | Après |
|---|---|---|
| Identifiants des commentaires de l’épingle 41 | 91, 92, 93, 94 | 91, 92, 93 |
| Identifiants des commentaires de l’épingle 42 dans cet extrait | Aucun | 94 |
| Auteur du commentaire 94 | 11 | 11 |
| Nombre total de commentaires de l’extrait | 4 | 4 |

L’absence de la question sous l’épingle 41 est compatible avec deux explications, une suppression ou un déplacement. En retrouvant le même numéro sous l’épingle 42, on peut vérifier que le commentaire a été conservé et rattaché à sa nouvelle destination.

<a name="tri"></a>

## Horodatage et tri des commentaires

Un **horodatage** indique la date et l’heure associées à un événement. Dans les deux scripts, la colonne `created_on` des commentaires est définie ainsi.

```sql
created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
```

`TIMESTAMP` est le type de la colonne. `NOT NULL` exige une valeur. `DEFAULT CURRENT_TIMESTAMP` donne la date et l’heure courantes lorsque l’insertion omet cette colonne. Une [valeur par défaut à l’insertion](https://dev.mysql.com/doc/refman/8.4/en/timestamp-initialization.html) est indépendante d’une éventuelle mise à jour automatique. Ici, aucune clause `ON UPDATE CURRENT_TIMESTAMP` n’est prévue. Le déplacement du commentaire 94 conserve donc son horodatage de création.

```sql
SELECT id, label, user_id, created_on
FROM `comment`
WHERE pin_id = 41
ORDER BY created_on, id;
```

Le premier critère classe les messages selon leur date et leur heure. Les messages 92 et 93 partagent le même horodatage. Le second critère les départage par identifiant croissant. Avec les valeurs indiquées après le déplacement, on lit successivement la question 91, la réponse 92 et le remerciement 93.

Ce tri donne un ordre reproductible pour un même ensemble de lignes. Il ne prouve pas l’ordre réel de deux événements enregistrés avec la même précision. Il ne dit pas non plus à quelle question un message répond. Dans ces schémas, le commentaire est lié à une publication et à un auteur. Pour reconstruire des fils de réponses explicites, il faudrait aussi pouvoir désigner le message auquel on répond.

Dans une base partagée, d’autres personnes peuvent commenter la même publication. Une lecture limitée aux comptes 8 et 11 sur le jeu 1 s’écrirait ainsi dans Steam.

```sql
SELECT id, label, user_id, created_on
FROM `comment`
WHERE game_id = 1 AND user_id IN (8, 11)
ORDER BY created_on, id;
```

`IN` admet les messages de l’un ou l’autre compte. `AND` exige que chacun des messages retenus concerne aussi le jeu 1. Ce filtre permet de relire les interventions de ces deux auteurs. Il ne suffit pas pour isoler un seul échange s’ils participent à plusieurs discussions sous le même jeu.

<a name="schema"></a>

## Du modèle conceptuel au schéma relationnel

Le **modèle logique des données** (**MLD**) traduit ici les classes et les associations en un schéma relationnel. On y décrit les tables, les colonnes qui identifient les lignes et les références qui permettent de les rapprocher. Le script SQL met ensuite en œuvre tout ou partie de ces règles dans un SGBD particulier.

Prenons uniquement l’extrait du modèle sur les commentaires. Voici une traduction relationnelle possible, où **PK** désigne la clé primaire et **FK** une clé étrangère. Les flèches indiquent la cible de chaque référence.

| Table | Clé primaire | Autres colonnes de l’extrait | Références à garantir dans le modèle |
|---|---|---|---|
| `user` | `id` | `nickname` | — |
| `pin` | `id` | `label`, `img_src`, `creator_id` | `creator_id` → `user.id` |
| `comment` | `id` | `label`, `created_on`, `user_id`, `pin_id` | `user_id` → `user.id` et `pin_id` → `pin.id` |

Le `1` placé près d’`Utilisateur` pour l’auteur d’un commentaire conduit à une référence obligatoire vers un seul compte. Le `0..*` près de `Commentaire` permet à plusieurs messages de porter le même `user_id`. L’absence de toute ligne de commentaire pour un compte reste possible. On retrouve ainsi les deux sens de l’association dans la structure des tables.

### Quelles règles MySQL applique-t-il effectivement ?

La lecture des colonnes permet de comprendre les liens prévus. La lecture des **contraintes déclarées** permet de savoir ce que le serveur refusera. Dans un script, `CREATE TABLE` définit une table et `ALTER TABLE` peut ensuite modifier sa structure. Le script Pinterest déclare plusieurs clés primaires après la création des tables, au moyen de `ALTER TABLE … ADD PRIMARY KEY`.

| Déclaration relevée dans les supports | Garantie obtenue |
|---|---|
| `PRIMARY KEY (id)` sur `comment` | Chaque ligne de commentaire possède un numéro unique dans cette table. |
| `user_id INT UNSIGNED NOT NULL` dans `comment` | Un numéro doit être enregistré. Cette déclaration seule ne vérifie pas l’existence du compte. |
| `PRIMARY KEY (board_id, user_id)` dans `board_user` | Un même utilisateur figure au plus une fois parmi les collaborateurs du même tableau. |
| Les deux déclarations `FOREIGN KEY` de `board_user` | Chaque numéro de tableau et de compte doit avoir une ligne correspondante dans sa table de référence. |

Dans le [script Pinterest](../exo/session_06/session_06_pinterest.sql), les références des commentaires et des mentions « J’aime » ne sont pas déclarées comme clés étrangères. Dans le [script Steam simplifié](../steam.sql), aucune clé étrangère n’est déclarée. On peut donc rencontrer une référence renseignée qui ne correspond à aucune ligne existante. Le suffixe `_id` est une convention de nommage. Seule la définition de la contrainte permet d’affirmer que le SGBD contrôle ce lien.

Cette distinction permet de relire une base de manière critique. Le diagramme exprime ce qui doit être possible, le schéma précise comment le représenter et les contraintes déterminent les incohérences que le SGBD peut empêcher. Pour comprendre comment réunir les valeurs de deux tables lors d’une lecture, on peut reprendre [la jointure entre une adresse et son client](session_05.md#join).

---

[1 · Données et représentation](session_01.md) · [2 · Champs et types](session_02.md) · [3 · SQL et CRUD](session_03.md) · [4 · Structure et cohérence](session_04.md) · [5 · Clés et jointures](session_05.md) · **6 · Associations et UML**
