# Séance 9 — Interroger Pinterest avec `SELECT` et `JOIN`

X75 A · 17/12 · soir · 4 h

Ouvrez la base `pinterest` dans phpMyAdmin. Les résultats correspondent à l’export de la classe du 17 décembre (`pinterest-after-queries.sql`).

**Travaux à rendre** — Le MCD complété et le fichier [`session_09.sql`](exo/session_09/session_09.sql) complété avec vos requêtes.

Téléchargez le fichier SQL. Vous allez y faire évoluer **deux requêtes**. Repérez chaque étape par son numéro et son titre, puis écrivez votre requête sous la consigne correspondante. Conservez les versions précédentes. Avant de l’exécuter, prévoyez ce qui va changer à l’écran. Dépliez ensuite le résultat attendu et comparez-le au vôtre.

## MCD de Pinterest

Sur le **modèle conceptuel des données**, suivez les verbes pour retrouver le chemin entre deux classes. Lisez chaque multiplicité du côté de la classe dont vous comptez les instances.

```mermaid
classDiagram
    direction TB
    class Utilisateur {
    }
    class Tableau {
    }
    class Epingle["Épingle"] {
    }
    class Commentaire {
    }

    Utilisateur "1" -- "0..*" Tableau : crée
    Utilisateur "1" -- "0..*" Epingle : publie
    Utilisateur "0..*" -- "0..*" Epingle : aime
    Utilisateur "1" -- "0..*" Commentaire : écrit
    Epingle "1" -- "0..*" Commentaire : reçoit
```

> **Travail à rendre · Compléter le MCD de Pinterest**
>
> 1. **Retrouvez le code Mermaid du MCD.** Sur GitHub, affichez le code source de cette fiche et repérez le premier bloc `mermaid`, sous « MCD de Pinterest ».
> 2. **Lisez le code dans [Mermaid Live](https://mermaid.live/).** Copiez tout le contenu du bloc, de `classDiagram` à `reçoit`, et collez-le à la place du code d’exemple. Comparez la ligne `Utilisateur "1" -- "0..*" Tableau : crée` au diagramme affiché. Où retrouvez-vous les deux classes, le verbe et chaque cardinalité ?
> 3. **Modifiez le code dans Mermaid Live.** Ajoutez une ligne pour relier **Tableau** et **Épingle** par une association. Inscrivez sur le trait le verbe qui décrit leur relation et placez les cardinalités à ses deux extrémités.
> 4. **Vérifiez les cardinalités dans les deux sens.** Pour un tableau, combien d’épingles peut-on avoir au minimum et au maximum ? Pour une épingle, combien de tableaux peut-on avoir au minimum et au maximum ?
> 5. **Remettez le diagramme complet.** Exportez le MCD depuis Mermaid Live et déposez-le dans le **devoir Moodle** (lien à venir).

## MLD de Pinterest

Le **modèle logique des données** présente les cinq tables de l’export. `PK` indique la clé primaire. Chaque flèche relie la colonne indiquée sur le trait à l’`id` de la table d’arrivée.

```mermaid
classDiagram
    direction TB
    class user {
        PK id
        nickname
        full_name
        email
        password
    }
    class board {
        PK id
        label
        description
        public
        creator_id
    }
    class pin {
        PK id
        label
        img_src
        creator_id
        created_on
        public
    }
    class comment {
        PK id
        label
        user_id
        created_on
        pin_id
    }
    class like {
        PK id
        user_id
        pin_id
        created_on
    }

    user "1" <-- "0..*" board : creator_id
    user "1" <-- "0..*" pin : creator_id
    user "1" <-- "0..*" comment : user_id
    pin "1" <-- "0..*" comment : pin_id
    user "1" <-- "0..*" like : user_id
    pin "1" <-- "0..*" like : pin_id
```

La table `like` traduit l’association « aime ». Sa colonne `created_on` contient la date et l’heure de la mention. La table `board_user` du [MLD de la séance 8](X75A_session_08_pinterest.md#3-vérifier-le-mld-de-pinterest) est absente de cet export.

## 1. Lire les commentaires · 2 h

### 1.1 · Tous les commentaires

```sql
SELECT * FROM `comment`;
```

Exécutez cette requête. Dans quelle colonne lisez-vous le texte ? Lesquelles indiquent qui a écrit le commentaire et sous quelle épingle ?

<details>
<summary>Résultat attendu · Les cinq colonnes de la table</summary>

La requête renvoie **45 commentaires**. Si phpMyAdmin n’en affiche qu’une partie, vérifiez le total indiqué au-dessus des lignes. Repérez ces deux commentaires pour les retrouver après le choix des champs.

| id | label | user_id | created_on | pin_id |
|---:|---|---:|---|---:|
| 24 | Quel est ton personnage préféré ? | 13 | 2026-12-10 19:32:54 | 3 |
| 27 | Gandalf | 4 | 2026-12-10 19:41:31 | 3 |

Les heures de cette fiche sont celles de l’export en UTC. Selon le fuseau horaire de votre connexion, l’heure affichée peut différer.

</details>

### 1.2 · Les trois champs à afficher

**Choisissez les champs.** Remplacez `*` par le numéro de l’épingle, le numéro de l’auteur et le texte du commentaire, dans cet ordre. Le nombre de commentaires change-t-il ?

<details>
<summary>Résultat attendu · Les trois colonnes</summary>

Vous retrouvez la question et la réponse parmi les **45 lignes**. Sans `ORDER BY`, leur position n’est pas garantie.

| pin_id | user_id | label |
|---:|---:|---|
| 3 | 13 | Quel est ton personnage préféré ? |
| 3 | 4 | Gandalf |

</details>

### 1.3 · Les commentaires les plus récents en premier

**Affichez les commentaires les plus récents en premier.** Gardez les trois colonnes. Triez les lignes par date et heure décroissantes, puis par numéro de commentaire décroissant en cas d’égalité. Utilisez `ORDER BY` et `DESC`. Pouvez-vous trier sur un champ qui n’apparaît plus dans le résultat ?

<details>
<summary>Résultat attendu · Les deux premières lignes, du plus récent au plus ancien</summary>

| pin_id | user_id | label |
|---:|---:|---|
| 33 | 16 | bien |
| 18 | 15 | oui c est cool de ouf |

</details>

### 1.4 · Les commentaires les plus anciens en premier

**Inversez le tri.** Pour lire une conversation dans l’ordre où elle s’est déroulée, passez les deux critères de tri en ordre croissant avec `ASC`. Gardez cet ordre pour la suite.

<details>
<summary>Résultat attendu · Les deux premières lignes, du plus ancien au plus récent</summary>

| pin_id | user_id | label |
|---:|---:|---|
| 3 | 4 | Je ne suis pas un commentaire |
| 22 | 9 | commentaire |

</details>

### 1.5 · Les commentaires de l’épingle n° 3

Gardez les champs et le tri. Ajoutez une condition `WHERE` avant `ORDER BY` pour ne lire que les commentaires de cette épingle. Repérez la question et la réponse. Quels numéros désignent leurs auteurs ?

<details>
<summary>Résultat attendu · Les commentaires de l’épingle n° 3</summary>

| pin_id | user_id | label |
|---:|---:|---|
| 3 | 4 | Je ne suis pas un commentaire |
| 3 | 13 | Quel est ton personnage préféré ? |
| 3 | 4 | Gandalf |
| 3 | 13 | merci |

</details>

### 1.6 · Le pseudo de l’auteur du commentaire

Gardez les quatre lignes à l’écran. Sur le [MCD de Pinterest](#mcd-de-pinterest), partez de **Commentaire**. Quel verbe permet de rejoindre **Utilisateur** ? Combien d’auteurs peut avoir chaque commentaire ?

Sur le [MLD de Pinterest](#mld-de-pinterest), partez de la clé étrangère `user_id` de la table `comment`. Suivez sa flèche. Dans quelle colonne allez-vous chercher les numéros des auteurs ? Dans quelle colonne lirez-vous les pseudos ?

Sur une copie de votre requête, faites la première **jointure**.

- Entre `FROM` et `WHERE`, ajoutez `JOIN` suivi du nom de la table qui contient les pseudos.
- Après `ON`, écrivez l’égalité entre les deux colonnes reliées par la flèche du MLD.
- Dans le `SELECT`, remplacez le numéro de l’auteur par son pseudo. Gardez le numéro de l’épingle et le texte.
- Les deux tables possèdent une colonne `id`. Pour conserver le tri par numéro de commentaire, précisez le nom de la table avant le point, comme dans `` `comment`.id ``.

<details>
<summary>Résultat attendu · Les auteurs de la conversation</summary>

| pin_id | nickname | label |
|---:|---|---|
| 3 | GG | Je ne suis pas un commentaire |
| 3 | vasyl | Quel est ton personnage préféré ? |
| 3 | GG | Gandalf |
| 3 | vasyl | merci |

Retrouvez la ligne de la question, puis celle de la réponse. Quel pseudo a remplacé le numéro 13 ? Et le numéro 4 ?

</details>

<details>
<summary>Après votre essai, comparer les deux versions de la requête</summary>

**Avec les numéros**

```sql
SELECT pin_id, user_id, label
FROM `comment`
WHERE pin_id = 3
ORDER BY created_on, id;
```

**Avec les pseudos**

```sql
SELECT pin_id, `user`.nickname, label
FROM `comment`
JOIN `user` ON `user`.id = `comment`.user_id
WHERE pin_id = 3
ORDER BY created_on, `comment`.id;
```

Le numéro de l’auteur a disparu du résultat. Montrez où la requête l’utilise encore pour retrouver le pseudo.

</details>

### 1.7 · Le titre de l’épingle à la place du numéro

Gardez la jointure qui retrouve l’auteur. Sur le MCD, quel verbe relie le commentaire à l’épingle ? Sur le MLD, retrouvez les deux colonnes à comparer pour ajouter une seconde jointure avant `WHERE`.

Les deux tables `pin` et `comment` possèdent un champ `label` et un champ `created_on`. Précisez de quelle table vient chaque valeur. Quelle date doit encore déterminer l’ordre des lignes ?

Affichez le titre, le pseudo et le texte. Donnez à ces colonnes les en-têtes `epingle`, `auteur` et `commentaire` avec `AS`, par exemple `pin.label AS epingle`. Gardez le filtre sur le numéro de l’épingle.

<details>
<summary>Résultat attendu · Le titre, les auteurs et les commentaires</summary>

| epingle | auteur | commentaire |
|---|---|---|
| Lotr | GG | Je ne suis pas un commentaire |
| Lotr | vasyl | Quel est ton personnage préféré ? |
| Lotr | GG | Gandalf |
| Lotr | vasyl | merci |

Qui a écrit le deuxième commentaire ? Qui a répondu à la question ? Montrez pourquoi le même titre apparaît quatre fois.

</details>

### 1.8 · La conversation sous l’épingle n° 5

**Changez uniquement le critère de recherche.** Affichez maintenant la conversation sous l’épingle n° 5. Avant de relancer la requête, montrez les deux égalités qui restent valables pour cette autre épingle.

<details>
<summary>Résultat attendu · La conversation sous l’épingle n° 5</summary>

| epingle | auteur | commentaire |
|---|---|---|
| la | Fatiha | Commentaire |
| la | Shami | Question ? |
| la | Fatiha | C est cool le foot |
| la | zach | ok |
| la | Fatiha | Merci |
| la | Fatiha | Comment vas-tu ? |

</details>

Gardez cette conversation pour vérifier si toutes les personnes qui ont commenté l’épingle l’ont aussi aimée.

## 2. Lire et compter les mentions « J’aime » · 2 h

### 2.1 · Toutes les mentions « J’aime »

```sql
SELECT * FROM `like`;
```

Exécutez cette seconde requête. Sur le [MCD](#mcd-de-pinterest), montrez l’association représentée par une ligne de cette table. Sur le [MLD](#mld-de-pinterest), retrouvez les deux références qui permettent de savoir qui a aimé quoi.

<details>
<summary>Résultat attendu · Les mentions de la classe</summary>

La requête renvoie **13 lignes**. Parmi elles, retrouvez les deux mentions de l’épingle n° 3.

| id | user_id | pin_id | created_on |
|---:|---:|---:|---|
| 1 | 4 | 3 | 2026-12-10 16:58:25 |
| 11 | 13 | 3 | 2026-12-10 19:31:45 |

Quel numéro désigne le compte qui a posé la question « Quel est ton personnage préféré ? » ?

</details>

### 2.2 · Les numéros des épingles et des comptes

Reprenez la démarche de la première partie. Choisissez les deux champs qui permettent d’afficher le numéro de l’épingle puis celui du compte qui l’a aimée. Triez par numéro d’épingle, puis par numéro de compte, dans l’ordre croissant. Limitez la recherche aux trois épingles avec `IN (3, 5, 6)`.

<details>
<summary>Résultat attendu · Les numéros des épingles et des comptes</summary>

| pin_id | user_id |
|---:|---:|
| 3 | 4 |
| 3 | 13 |
| 5 | 8 |
| 5 | 12 |

Quel numéro d’épingle manque dans la liste ? Gardez cette observation pour le comptage.

</details>

### 2.3 · Les titres et les pseudos

**Remplacez les deux numéros à l’écran par le titre et le pseudo.** Sur le MLD, suivez les deux flèches qui partent de `like`. Ajoutez les jointures correspondantes. Nommez les colonnes `epingle` et `aime_par`. Conservez le filtre et le tri sur les numéros.

<details>
<summary>Résultat attendu · Les titres et les pseudos</summary>

| epingle | aime_par |
|---|---|
| Lotr | GG |
| Lotr | vasyl |
| la | Shami |
| la | Fatiha |

Comparez les deux dernières lignes aux commentaires de l’épingle n° 5. Qui a commenté cette épingle sans l’avoir aimée ?

</details>

### 2.4 · Le créateur et la personne qui a aimé l’épingle

Sur le MCD, partez de l’épingle et suivez successivement les deux chemins qui mènent à **Utilisateur**. Qui cherchez-vous avec « aime » ? Avec « publie » ? Sur le MLD, montrez les deux colonnes qui désignent les comptes à retrouver.

Votre requête consulte déjà `user` pour retrouver la personne qui a aimé l’épingle. Donnez un **alias de table** à chacune des deux utilisations de `user` pour les distinguer.

- Dans la jointure existante, écrivez `` JOIN `user` AS auteur_mention ``. Utilisez ce nom dans le `ON` et pour afficher `auteur_mention.nickname AS aime_par`.
- Ajoutez une jointure vers la même table avec l’alias `createur`. Complétez son `ON` à partir de la seconde flèche. Affichez le pseudo du créateur entre le titre et le pseudo de la personne qui a aimé l’épingle.

<details>
<summary>Résultat attendu · Les deux rôles</summary>

| epingle | createur | aime_par |
|---|---|---|
| Lotr | GG | GG |
| Lotr | GG | vasyl |
| la | zach | Shami |
| la | zach | Fatiha |

La première ligne suffirait-elle à repérer une inversion des deux pseudos ? Sur quelle ligne pouvez-vous la détecter ?

</details>

### 2.5 · Les épingles avec ou sans mention

Vous cherchez maintenant à afficher **toutes les épingles demandées**, même sans mention. Sur le MCD, montrez la multiplicité qui autorise une épingle à n’être aimée par personne.

Reprenez votre requête. Un `LEFT JOIN` conserve les lignes de gauche, même sans correspondance à droite.

1. Partez de `pin` après `FROM`. Gardez la jointure qui retrouve le créateur de chaque épingle.
2. Reliez les épingles aux mentions avec `LEFT JOIN` en gardant la même égalité. Utilisez aussi `LEFT JOIN` pour retrouver l’auteur de la mention. Quel compte pourrait-on retrouver quand il n’y a aucune mention ?
3. Pour le filtre et le tri, utilisez maintenant `pin.id` comme numéro d’épingle. Ajoutez-le en première colonne. Gardez le numéro du compte qui a aimé l’épingle comme second critère de tri.

<details>
<summary>Résultat attendu · Toutes les épingles demandées</summary>

| id | epingle | createur | aime_par |
|---:|---|---|---|
| 3 | Lotr | GG | GG |
| 3 | Lotr | GG | vasyl |
| 5 | la | zach | Shami |
| 5 | la | zach | Fatiha |
| 6 | gfgf | zach | NULL |

Pour l’épingle n° 6, `pin.id` vaut 6 et la colonne `` `like`.pin_id `` vaut `NULL`. Pourquoi la ligne disparaîtrait-elle si le filtre portait encore sur cette dernière colonne ?

</details>

### 2.6 · Le nombre de mentions par épingle

Comptez les mentions à l’écran pour prévoir les trois totaux. Sur une copie de votre requête, gardez le numéro, le titre et le pseudo du créateur.

- Remplacez le pseudo de la personne qui a aimé l’épingle par deux calculs, `COUNT(*) AS lignes` et `` COUNT(`like`.id) AS mentions ``.
- Après le `WHERE`, regroupez les lignes par épingle avec `GROUP BY pin.id, pin.label, createur.nickname`.
- Triez uniquement par numéro d’épingle. Comparez les deux comptages à vos prévisions.

<details>
<summary>Résultat attendu · Une ligne par épingle</summary>

| id | epingle | createur | lignes | mentions |
|---:|---|---|---:|---:|
| 3 | Lotr | GG | 2 | 2 |
| 5 | la | zach | 2 | 2 |
| 6 | gfgf | zach | 1 | 0 |

Pour l’épingle n° 6, le `LEFT JOIN` a conservé une ligne. `COUNT(*)` compte cette ligne. `` COUNT(`like`.id) `` compte seulement les identifiants de mention renseignés.

</details>

### 2.7 · Les mentions reçues par les épingles du compte n° 13

**Dernière vérification individuelle.** Réutilisez votre requête pour les épingles publiées par le compte n° 13. Changez uniquement le filtre. Pourquoi faut-il conserver le numéro de l’épingle dans le regroupement ?

<details>
<summary>Résultat attendu · Les épingles du compte n° 13</summary>

| id | epingle | createur | lignes | mentions |
|---:|---|---|---:|---:|
| 25 | A | vasyl | 1 | 1 |
| 34 | A | vasyl | 1 | 0 |
| 35 | B | vasyl | 1 | 0 |

Montrez laquelle des deux épingles intitulées « A » a reçu une mention. Pourriez-vous encore répondre si vous les aviez regroupées sous leur titre commun ?

</details>
