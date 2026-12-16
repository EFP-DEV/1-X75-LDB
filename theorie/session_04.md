# Théorie de la séance 4 — La structure des tables et la cohérence des données

[Programme](../index.md) · [Séance 4](../session_04.md) · [SELECT](session_03.md#select) · [Clé primaire (PK)](session_05.md#pk)

Camille Martin joue dans un film et relit un article. Elle communique la même adresse électronique pour ces deux activités. Si la rédaction corrige cette adresse, quelle adresse l’équipe du film lira-t-elle ensuite ? La réponse dépend de la manière dont les données sont réparties entre les tables.

[Profils](#profils-et-propriétés) · [Redondance](#redondance-et-anomalie-de-mise-à-jour) · [Valeurs multiples](#valeurs-multiples) · [Normalisation](#normalisation) · [Lecture du carnet](#lecture-du-carnet) · [Mises à jour](#verification) · [Homonymes](#homonymes-et-identité)

## Profils et propriétés

Une personne peut participer à plusieurs activités. Son **profil** indique sous quel aspect l’application la décrit. Il permet de distinguer les renseignements communs à la personne de ceux qui ont un sens dans une activité particulière.

| Fait à conserver | De quoi dépend-il dans cet exemple ? |
|---|---|
| Le téléphone personnel de Camille | De la personne |
| Son personnage, Inès | De la participation de Camille au film *Le Passage* |
| Son travail de relecture | De son intervention sur l’article « Filmer de nuit » |
| La date d’une consultation | De la consultation concernée |

Pour retrouver le sujet d’une propriété, on peut faire varier un seul élément à la fois. Si Camille apparaît dans un autre film, son personnage peut changer alors que son téléphone reste le même. Si une autre personne travaille sur le même article, sa tâche peut être différente. Le rôle dépend donc à la fois de la personne et de l’œuvre concernée. On retrouvera cette idée dans [les propriétés d’une association](session_06.md#role).

### Quand un champ doit-il être obligatoire ?

Dans le scénario de l’hôpital, le secrétariat exige un numéro INAMI pour les médecins concernés. Une contrainte `NOT NULL` sur la colonne `numero_inami` de la table générale `personne` s’appliquerait également aux acteurs. Autoriser `NULL` dans cette colonne laisserait en revanche passer un médecin pour lequel ce renseignement est exigé.

La difficulté vient de la portée de la règle. Elle s’applique à une catégorie de personnes. Une table réservée aux médecins concernés permet d’exiger le numéro sur chaque ligne de cette table. La personne peut garder sa fiche commune et lui associer les informations propres à l’exercice de la médecine.

Les langues parlées illustrent une autre question. Si une langue au moins est requise et qu’il peut y en avoir plusieurs, il faut représenter une série de valeurs et s’assurer que cette série contient au moins un élément. Rendre obligatoire le nom de la langue sur chaque ligne déjà créée ne garantit pas, à lui seul, qu’une première ligne a été créée pour chaque médecin.

### Ce que signifie une case vide

Dans la [table de 68 colonnes](../exo/session_04/session_04_personne_complete.sql), l’inscription de Camille avec quatre renseignements laisse 64 colonnes sans valeur. Ce nombre attire l’attention sur les propriétés réunies dans la table. Il ne prouve pas, à lui seul, une erreur de conception.

Une bibliographie manquante sur la fiche d’un auteur peut signaler une saisie incomplète. Sur la fiche d’un patient, le même champ peut rester sans objet. La condition `WHERE bibliographie IS NULL` retient ces deux situations. Pour demander « quels auteurs ont encore une bibliographie à compléter ? », il faut aussi pouvoir déterminer qui est auteur.

## Redondance et anomalie de mise à jour

Séparer les tables par profil rend les champs plus faciles à repérer. Dans [les deux tables de l’exercice](../exo/session_04/session_04_profils.sql), les colonnes `nom`, `prenom`, `telephone` et `email` sont cependant définies deux fois. Pour Camille, leurs valeurs sont aussi saisies deux fois.

Ce sont deux problèmes distincts. Modifier la longueur maximale du nom demande de revoir les deux **définitions**. Corriger l’adresse de Camille demande de mettre à jour les deux **enregistrements**. Une modification du schéma et une modification des données portent sur des objets différents.

Une **redondance** apparaît lorsqu’un même fait est conservé à plusieurs endroits. Elle devient une source d’incohérence si ces copies peuvent évoluer séparément.

| État | E-mail dans la fiche d’actrice | E-mail dans la fiche d’éditrice |
|---|---|---|
| À l’inscription | `camille@mail.com` | `camille@mail.com` |
| Après la correction de la rédaction | `camille@mail.com` | `camille.martin@mail.com` |
| Après la correction de l’équipe du film | `camille.martin@mail.com` | `camille.martin@mail.com` |

L’état intermédiaire constitue une **anomalie de mise à jour**. La rédaction a exécuté correctement sa demande et l’équipe du film dispose pourtant d’une adresse périmée. La structure exige deux corrections pour un seul changement réel. Chaque équipe pourrait consulter sa propre table sans détecter la contradiction.

L’interprétation repose sur une hypothèse précise. Camille souhaite être contactée à la même adresse pour les deux activités. Si elle avait demandé un e-mail professionnel distinct pour chaque activité, deux valeurs différentes pourraient être parfaitement cohérentes. C’est la définition de la propriété qui permet de décider si l’on a copié un fait ou conservé deux faits indépendants.

## Valeurs multiples

Une propriété est dite **multivaluée** lorsque plusieurs valeurs peuvent concerner le même sujet. L’adresse de livraison en est un exemple. Chaque adresse possède elle-même plusieurs propriétés, dont la rue, la ville et la consigne.

La fiche complète prévoit un groupe de six colonnes pour la première livraison et six autres pour la seconde. La numérotation des colonnes encode une limite dans la structure. Une troisième adresse demanderait six colonnes supplémentaires pour toute la table, même si une seule personne en a besoin.

| Représentation | Ajout d’une troisième adresse | Recherche de toutes les livraisons à Liège |
|---|---|---|
| Groupes de colonnes numérotés | Modifier la structure et renseigner le nouveau groupe | Examiner chaque colonne de ville correspondant à une livraison |
| Une ligne par adresse | Ajouter une ligne avec les mêmes colonnes | Appliquer une condition sur l’usage et une autre sur la ville |

Le passage des colonnes aux lignes doit conserver le sens porté par les anciens noms. Dans `adresse_livraison_1_rue`, le mot *livraison* indique l’usage de l’adresse. Une fois la colonne simplement appelée `rue`, l’usage doit être conservé dans une autre colonne, ici `type`. La consigne figure dans `memo`.

| rue | type | memo |
|---|---|---|
| 6 rue du Pont | livraison | Sonner au deuxième étage |
| 15 rue du Moulin | livraison | Déposer le colis à l’accueil |
| 4 rue du Verger | facturation | `NULL` |

Cet extrait décrit trois adresses d’une personne. Dès que la table accueille les adresses de plusieurs clients, il manque une information essentielle. Chaque ligne doit indiquer **à quel client elle appartient**. C’est l’origine du besoin de [référence entre tables](session_05.md#fk).

## Normalisation

La **normalisation** est une démarche de conception qui s’appuie sur les dépendances entre les données pour limiter les répétitions inutiles et les anomalies. Une première manière de raisonner consiste à rechercher ce qui détermine chaque valeur.

Dans le cas de Camille, connaître la personne suffit pour retrouver son téléphone personnel, selon les règles de l’exercice. Connaître la personne seule ne suffit pas pour retrouver sa consigne de livraison. Il faut savoir quelle adresse elle a choisie. On a donc intérêt à conserver le téléphone personnel avec la personne et la consigne avec l’adresse.

La décomposition doit aussi permettre de retrouver les informations réunies à l’origine. Si l’on sépare les adresses et les personnes sans garder le lien entre elles, on peut connaître toutes les rues et tous les noms sans savoir à qui livrer le colis. Une bonne décomposition limite les copies **et préserve les associations nécessaires**.

Une répétition visible n’est pas toujours une redondance à éliminer. Plusieurs personnes peuvent habiter Liège. Modifier la ville d’une de ces personnes n’oblige pas à corriger les autres. Leurs lieux de résidence constituent des faits indépendants.

## Lecture du carnet

Le [carnet de départ](../exo/session_04/session_04_23_fiches.sql) contient 23 membres. Une liste d’appels, une série d’étiquettes postales et une recherche par e-mail sont trois résultats calculés à partir des mêmes fiches. Chaque résultat dépend de deux choix déjà rencontrés avec [`SELECT`](session_03.md#select).

Une requête enregistrée dans un fichier `.sql` conserve la **demande**. Une copie du tableau obtenu conserve la **réponse à un instant donné**. Si les fiches changent, la même demande peut produire une autre réponse. Cette différence explique pourquoi le texte d’une requête, à lui seul, ne permet pas de retrouver un ancien téléphone après son remplacement.

```sql
SELECT nom_complet, adresse_contact
FROM prenom_personne
WHERE ville = 'Liège';
```

Le préfixe `prenom_` représente ici celui de la table personnelle. La colonne `ville` décide de l’appartenance à la liste. La colonne `adresse_contact` fournit le texte imprimé. Une même personne peut habiter une ville et recevoir son courrier ailleurs. Le choix de deux champs distincts permet de représenter cette situation.

Avant les demandes de modification, Adam Renard, Anna Robin et Camille Laurent de Liège remplissent la condition. Une autre demande limite l’activité aux membres de Liège dont la langue enregistrée est le français.

```sql
SELECT nom_complet, telephone
FROM prenom_personne
WHERE ville = 'Liège' AND langue_parlee = 'français';
```

Le résultat contient Adam et Camille. La fiche d’Anna indique l’italien. Avec une seule langue par fiche, l’application peut établir ce qui a été enregistré. Elle ne peut pas démontrer qu’Anna ne parle aucune autre langue. Ce cas montre comment une limite du schéma devient une limite de l’information que l’on peut déduire d’une requête.

<a name="verification"></a>

## Vérifier les effets d’une mise à jour

Inès Moreau quitte Namur pour Liège et demande que ses invitations lui parviennent à son nouveau domicile. Les deux parties de sa demande concernent des colonnes différentes.

```sql
UPDATE prenom_personne
SET ville = 'Liège',
    adresse_contact = '18 rue du Parc, 4000 Liège'
WHERE nom_complet = 'Inès Moreau';
```

Dans le lot de départ, une seule fiche porte ce nom. Pour comprendre pourquoi les deux affectations sont nécessaires, on peut déduire le résultat de la requête des étiquettes dans chacun des cas possibles, toutes les autres fiches restant identiques.

| Colonnes corrigées sur la fiche d’Inès | Nombre d’étiquettes | Conséquence pour Inès |
|---|---:|---|
| Aucune | 3 | Elle est encore enregistrée à Namur. |
| `adresse_contact` seule | 3 | Sa nouvelle adresse est connue, mais sa ville la laisse hors de la liste. |
| `ville` seule | 4 | Elle entre dans la liste avec son ancienne adresse de Namur. |
| `ville` et `adresse_contact` | 4 | Elle entre dans la liste avec l’adresse de la rue du Parc. |

Un total de quatre étiquettes est donc compatible avec deux résultats différents. **Le nombre de lignes vérifie une partie de la réponse. La lecture des valeurs vérifie le contenu.**

Il faut aussi distinguer trois nombres au cours d’une modification.

- Les **lignes qui satisfont la condition** sont celles qu’une lecture préalable avec le même `WHERE` permet d’observer à cet instant.
- Les **lignes effectivement modifiées** sont celles dont au moins une valeur change. Réaffecter la valeur déjà présente peut laisser une ligne intacte.
- Les **lignes retournées par une lecture ultérieure** dépendent de la question posée après la mise à jour.

Ainsi, quand Lila Bernard demande à recevoir ses messages à `lina@mail.com`, une seule fiche change. La recherche de cette adresse retrouve ensuite deux personnes, Lina et Lila. Le carnet conserve 23 membres. Ces trois nombres sont compatibles puisqu’ils mesurent trois phénomènes différents.

Le [manuel MySQL sur UPDATE](https://dev.mysql.com/doc/refman/8.4/en/update.html) précise la différence entre les lignes reconnues par la condition et celles dont le contenu a changé.

## Homonymes et identité

Le carnet comporte deux Camille Laurent. Dans la demande suivante, le prédicat est vrai pour les deux lignes.

```sql
SELECT nom_complet, ville, email, telephone
FROM prenom_personne
WHERE nom_complet = 'Camille Laurent';
```

| nom_complet | ville | email | telephone avant la demande |
|---|---|---|---|
| Camille Laurent | Namur | `atelier@mail.com` | 0000 00 01 01 |
| Camille Laurent | Liège | `camille.liege@mail.com` | 0000 00 01 02 |

Un `UPDATE` avec cette condition donnerait le nouveau téléphone aux deux membres. L’adresse d’expédition du message permet ici de reconnaître la personne de Liège. Dans une autre demande, l’adresse partagée de Lina et Lila montre pourquoi l’e-mail ne garantit pas l’unicité.

Un critère peut donc suffire pour retrouver une fiche **dans l’état observé** tout en restant insuffisant pour l’identifier **dans tous les états permis**. Cette différence entre une observation et une garantie est le point de départ de la [clé primaire](session_05.md#pk).

---

[1 · Données et représentation](session_01.md) · [2 · Champs et types](session_02.md) · [3 · SQL et CRUD](session_03.md) · **4 · Structure et cohérence** · [5 · Clés et jointures](session_05.md) · [6 · Associations et UML](session_06.md)
