# Théorie de la séance 2 — Définir un champ et choisir son type

[Programme](../index.md) · [Séance 2](../session_02.md) · [SELECT](session_03.md#select) · [Clé primaire (PK)](session_05.md#pk)

Dans la commande A1, `1000` apparaît deux fois. Il désigne la référence du carnet et le code postal de Bruxelles. La quantité commandée, `4`, est elle aussi écrite avec des chiffres. Pourtant, de ces trois valeurs, seule la quantité intervient dans le calcul du prix des articles. **Le sens d’un champ détermine les opérations qu’il doit permettre.**

[Entité et enregistrement](#entité-et-enregistrement) · [Dictionnaire de données](#dictionnaire-de-données) · [Choix du type](#choix-du-type) · [Montants et dates](#montants-et-dates) · [Contraintes](#contraintes) · [Types MySQL](#types-mysql) · [Historique](#historique)

## Entité et enregistrement

Une **entité** est un objet, une personne, un événement ou un concept que l’on souhaite décrire. Une commande constitue un événement qui a sa propre date et son propre contenu. Un client peut passer plusieurs commandes. Le client et la commande ont donc chacun une existence que l’on doit pouvoir suivre.

Une **propriété** ou un **attribut** décrit un aspect de ce sujet. La quantité commandée est une propriété. Pour la conserver, on définit un **champ** nommé `quantite`. Dans une table relationnelle, ce champ se traduit par une **colonne**. La valeur inscrite dans cette colonne pour A1 est `4`.

Un **enregistrement**, représenté par une ligne, réunit les valeurs qui décrivent un cas particulier. Avant de choisir les colonnes d’une table, on peut en préciser le sens en complétant la phrase « Une ligne représente… ». Cette décision fixe le **niveau de détail** de la table.

Dans les [deux documents de la papeterie](../exo/session_02/session_02_documents.html#lot-a), chaque commande concerne un seul article, en un ou plusieurs exemplaires. Sous cette hypothèse, une ligne par commande suffit pour représenter l’extrait suivant.

| Repère du document | reference_article | quantite | prix_unitaire_ttc_eur | date_document | date_livraison_souhaitee |
|---|---|---:|---:|---|---|
| A1 | `1000` | 4 | 12,50 | 2026-11-12 | 2026-11-18 |
| A2 | `2000` | 2 | 7,00 | 2026-11-13 | 2026-11-20 |

Quatre carnets identiques donnent une quantité de quatre sur une ligne. Si une même commande pouvait porter sur des carnets **et** des classeurs, une unique paire « référence, quantité » ne suffirait plus. Une ligne de commande pourrait alors représenter un article demandé dans une commande précise. La date de la commande resterait commune à toutes ses lignes.

Cette distinction détermine aussi le résultat d’un comptage. Dans l’extrait, on dénombre deux commandes et six exemplaires. Le premier résultat vient du nombre de lignes, le second de l’addition des quantités.

## Dictionnaire de données

Le **schéma** décrit la structure des tables, leurs colonnes et leurs contraintes. Le **contenu** est l’ensemble des lignes enregistrées à un moment donné. Une table vide possède déjà un schéma.

Un **dictionnaire de données** explique ce que signifie chaque champ et les conventions à respecter. Une ligne du dictionnaire décrit un champ. Une ligne de la table `commande` décrit une commande. On peut ainsi expliquer une colonne une seule fois, même si elle reçoit ensuite des milliers de valeurs.

| Champ | Définition | Type envisagé | Règle ou précision |
|---|---|---|---|
| `reference_article` | Code qui désigne l’article demandé | Texte | Conserver les caractères du code |
| `quantite` | Nombre d’exemplaires demandés | Entier | Au moins un pour les commandes de cet exercice |
| `prix_unitaire_ttc_eur` | Prix annoncé pour un exemplaire, TVA comprise | Décimal | En euros, au centime |
| `date_document` | Date qui figure sur le document source | Date | La date de réception peut être différente |
| `date_livraison_souhaitee` | Jour demandé par le client pour la livraison | Date | La livraison effective est un autre événement |

La convention de nommage en minuscules avec des mots séparés par un tiret bas (`_`) rend les noms prévisibles. Le choix des mots exprime le sens. Appeler deux champs `date_1` et `date_2` permet de les distinguer à l’écran, mais oblige à retrouver ailleurs la signification de chaque numéro.

La même prudence vaut pour les adresses. L’adresse de livraison indique où déposer le colis. Elle peut désigner le lieu de travail. En déduire le domicile du client ajouterait une information que le document ne fournit pas.

### Jusqu’où séparer les champs ?

Une adresse complète convient à l’impression d’une étiquette si l’on veut reproduire le texte reçu. Une recherche de toutes les commandes pour un code postal donné justifie une colonne `code_postal`. On peut alors comparer ce champ directement, sans risquer de retrouver `1000` dans la référence de l’article ou dans un numéro de rue.

Le découpage dépend aussi de la fiabilité des données. Dans un nom complet, les espaces peuvent séparer plusieurs prénoms ou appartenir à un nom de famille. Si la source ne précise pas cette distinction, un découpage automatique peut créer une erreur. Il faut relier chaque séparation à un usage et à une information disponible.

## Choix du type

Un **type de données** définit une famille de valeurs et les opérations que le système sait leur appliquer. Pour déterminer la représentation suffisante, on peut comparer plusieurs cas qui doivent rester distinguables après l’enregistrement.

### Un bit suffit-il ?

Un bit offre deux états. Pour une question dont les deux seules réponses admises sont « oui » et « non », on peut convenir que `1` signifie oui et `0` signifie non. La propriété est alors **booléenne** (`bool`). Le booléen désigne les valeurs logiques *vrai* et *faux*. Le bit est une unité qui suffit à les représenter. Selon le logiciel, le stockage effectif peut occuper davantage de place.

Pour représenter la présence de sous-titres, un film sans piste reçoit `0`. Un film qui propose deux pistes reçoit `1`. Un autre film qui en propose cinq reçoit également `1`. Si le besoin consiste uniquement à signaler la présence de sous-titres, toutes les distinctions utiles sont conservées. Si l’on doit connaître le nombre de pistes, les deux derniers cas sont devenus indiscernables.

### Un entier suffit-il ?

Un **nombre entier** (`int`) s’exprime sans partie fractionnaire. Il permet de représenter les nombres de pistes `0`, `2` et `5`. Il conserve aussi l’information précédente, puisque tout nombre de pistes strictement positif indique leur présence.

Considérons maintenant deux films qui proposent chacun deux pistes. Le premier offre le français et l’anglais, le second l’allemand et l’italien. Avec la seule valeur `2` pour chaque film, il est impossible de déterminer lequel convient à une personne qui demande des sous-titres en français. Le comptage a perdu l’identité des langues.

### Faut-il une chaîne de caractères ?

Une **chaîne de caractères** (`string`) est une suite ordonnée de caractères. Une valeur telle que `français` ou un code de langue convenu permet d’identifier la langue de chaque piste. Lorsqu’il faut rechercher les pistes séparément, une ligne par piste conserve le lien avec le film auquel elle appartient.

Le même raisonnement s’applique aux commandes. Un entier suffit pour distinguer deux exemplaires de quatre. Pour le téléphone `0470 00 00 11`, la suite de caractères conserve le zéro initial et les espaces utiles à la restitution. Un entier ferait disparaître le zéro initial. Pour une référence, les codes `A012` et `B012` deviendraient indiscernables si on ne gardait que le nombre 12.

**La représentation suffisante est celle qui conserve les différences nécessaires à l’usage prévu.** Un exemple qui fait perdre une différence utile permet d’écarter un type. Lorsque plusieurs valeurs doivent être conservées pour un même objet, le choix du type se double d’une question de structure.

## Montants et dates

### Donnée fournie et donnée calculée

Dans A1, le document fournit la quantité et le prix d’un exemplaire. Le montant des articles s’en déduit.

`4 × 12,50 € = 50,00 €`

Le calcul inverse permet de contrôler le sens du prix. Diviser 50 € par quatre redonne bien le prix annoncé pour un carnet. Si l’on avait interprété `12,50 €` comme le prix des quatre carnets, le montant calculé pour un exemplaire serait incompatible avec le document.

Une **donnée calculée** dépend d’autres valeurs et d’une règle. Conserver en plus un montant modifiable séparément introduit un risque. Une correction de la quantité à cinq laisserait un ancien total de 50 € alors que le calcul donnerait 62,50 €. Calculer le montant à partir des valeurs de référence évite cette divergence. Un total officiel à conserver tel qu’il a été facturé peut répondre à un autre besoin, notamment si des remises ou des frais interviennent.

### Valeur, unité et format

Les écritures `7 €` et `7,00 €` expriment ici le même prix. Le format précise comment présenter la valeur. L’unité précise ce qu’elle mesure. Le type détermine notamment si le système peut multiplier la valeur par une quantité.

Un **nombre décimal** peut représenter exactement un nombre entier de dixièmes, de centièmes ou d’autres fractions décimales. Dans `12,50 €`, le dernier chiffre représente les centièmes d’euro. Si l’unité choisie est le centime, un entier convient aussi, puisque `1 250` centimes représentent la même somme. Les deux conventions conduisent au même total à condition d’interpréter l’unité correctement.

Une date de calendrier permet de comparer le 18 novembre au 2 décembre. Si l’on range alphabétiquement les textes `18/11/2026` et `02/12/2026`, le texte commençant par `02` vient en premier. Ce classement contredit la chronologie. Un champ date permet de comparer les jours puis d’adapter leur affichage au lecteur.

La **précision** doit être justifiée par la source. Une année de naissance connue ne permet pas de déduire le jour et le mois. Enregistrer arbitrairement le 1er janvier transformerait une information partielle en date complète fictive.

## Contraintes

Une **règle de gestion** exprime une exigence du domaine. Une **contrainte** en fait respecter une partie dans la base. Le type entier permet de représenter `−2`, `0` et `4`. La règle « toute commande porte sur au moins un exemplaire » n’en admet qu’une parmi ces trois valeurs. Il faut donc distinguer la capacité de représentation du type et les valeurs permises par l’activité.

Le caractère **obligatoire** dépend du moment où la ligne peut être créée. Un article en préparation peut exister avant que sa date de publication soit connue. Exiger cette date dès la création inciterait à inventer une valeur. Une règle de publication peut en revanche l’exiger au passage au statut « publié ».

| État | Sens possible pour un prix ou une consigne |
|---|---|
| `0` | Le prix est connu et vaut zéro. |
| `''` | Une chaîne de texte a été fournie et contient zéro caractère. |
| `NULL` | Aucune valeur n’est enregistrée pour cette propriété. |

`NULL` ne précise pas à lui seul si la valeur est inconnue, attendue ou sans objet. Si cette distinction entraîne des décisions différentes, elle doit être représentée explicitement. La contrainte `NOT NULL` interdit le marqueur `NULL`. À elle seule, elle autorise encore une chaîne vide dans une colonne de texte.

La **longueur maximale** d’un champ texte est une limite imposée aux valeurs futures. La plus longue référence observée dans deux commandes fournit une indication sur les données présentes. Seule une règle du catalogue ou une contrainte technique justifiée permet de fixer une limite durable.

## Types MySQL

La description précédente permet de comprendre les noms rencontrés dans les scripts. Écrire « entier » dans la feuille `champs` documente une intention. Cette mention laisse le tableur libre d’interpréter les cellules de la feuille `commandes` selon ses propres réglages. La création d’une colonne typée dans le SGBD donne un effet technique à cette décision.

| Type ou attribut | Ce qu’il permet de représenter | Point à vérifier |
|---|---|---|
| `BOOLEAN`, `BOOL` | Une valeur utilisée comme vraie ou fausse | Dans MySQL, ces noms correspondent à `TINYINT(1)`. Le type seul ne limite pas les valeurs à 0 et 1. |
| `TINYINT`, `SMALLINT`, `INT`, `BIGINT` | Des entiers sur respectivement 1, 2, 4 et 8 octets | La plage doit couvrir les valeurs légitimes. |
| `UNSIGNED` | Des entiers à partir de zéro | Des quantités négatives sont-elles utiles dans cette colonne ? |
| `DECIMAL(7,2)` | Un nombre décimal exact avec sept chiffres au total, dont deux après la virgule | Le montant positif maximal est 99 999,99. |
| `CHAR(3)` | Un texte de longueur fixe | Convient par exemple à une convention de codes à trois lettres. |
| `VARCHAR(150)` | Un texte de longueur variable allant jusqu’à 150 caractères | Une valeur plus courte reste possible. |
| `TEXT`, `LONGTEXT` | Des textes de longueurs variables, avec des capacités différentes | Leur limite de stockage se mesure en octets. |
| `DATE` | Un jour du calendrier | Une année seule demande une autre représentation. |
| `DATETIME`, `TIMESTAMP` | Une date et une heure | Le choix dépend notamment de la gestion des fuseaux horaires. |

Le **jeu de caractères** détermine les caractères que l’on peut encoder. Dans les scripts, `utf8mb4` permet d’utiliser UTF-8 sur un à quatre octets par point de code. L’**interclassement** (*collation*) définit les règles de comparaison et de classement des textes. Deux écritures qui diffèrent par la casse ou un accent peuvent être considérées comme égales pour certaines recherches. Ce choix mérite une attention particulière lorsqu’un texte sert de code unique.

Le manuel MySQL détaille [les entiers](https://dev.mysql.com/doc/refman/8.4/en/integer-types.html), [les nombres décimaux exacts](https://dev.mysql.com/doc/refman/8.4/en/fixed-point-types.html), [les chaînes de longueur fixe ou variable](https://dev.mysql.com/doc/refman/8.4/en/char.html) et [les règles de comparaison des textes](https://dev.mysql.com/doc/refman/8.4/en/charset-general.html).

## Historique

Supposons que le prix du carnet passe de 12,50 € à 14 €. Le nouveau prix sert aux prochaines commandes. Quelle valeur permet encore de retrouver le montant de la commande A1 ?

Le prix actuel décrit l’article à présent. Le prix convenu décrit la vente au moment de la commande. Ces valeurs peuvent coïncider le 12 novembre puis évoluer différemment. Conserver le prix convenu dans la commande permet de recalculer les 50 € d’origine, même lorsque le catalogue affiche 14 €.

Cette différence explique comment reconnaître deux faits distincts derrière un même mot. Il suffit parfois de préciser **de quel objet, à quel moment et pour quel usage** on décrit la propriété. Ce raisonnement servira à distinguer [les données communes aux profils et celles qui dépendent d’une activité](session_04.md).

---

[1 · Données et représentation](session_01.md) · **2 · Champs et types** · [3 · SQL et CRUD](session_03.md) · [4 · Structure et cohérence](session_04.md) · [5 · Clés et jointures](session_05.md) · [6 · Associations et UML](session_06.md)
