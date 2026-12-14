# Séances 6 et 7 — Des écritures aux jointures sur Pinterest

X75 A · 09/12 et 10/12 · soir

Le groupe a construit la structure de la base Pinterest et manipulé les données. Le MCD reste à dessiner.

En séance 5, vous avez suivi le numéro de client d’une adresse pour retrouver son destinataire. Aujourd’hui, vous suivrez le numéro d’auteur d’un commentaire pour retrouver son pseudo. [Jointure entre une adresse et son destinataire](session_05.md#4-afficher-ladresse-et-son-destinataire)

## 1. Travail individuel · 1 h 15 à 1 h 30

**Fichier à remettre · `session_06.sql`**  
Recopiez chaque référence sur sa propre ligne, avec le préfixe `-- `. Commencez la requête sur la ligne suivante. Après son point-virgule, appuyez deux fois sur Entrée pour laisser **une ligne vide** avant la référence suivante. Présentez les requêtes dans l’ordre des consignes.

Votre compte et votre tableau existent déjà. Travaillez dans la base commune. Adaptez et exécutez une requête à la fois. Le texte des épingles et des commentaires est libre. Les identifiants doivent venir des lignes que vous avez lues. Pendant cette partie, chaque `SELECT` porte sur une seule table. [Structure SQL construite en classe](exo/session_06/session_06_pinterest.sql)

### Retrouver les deux comptes et les deux tableaux

Commencez votre fichier avec les deux requêtes ci-dessous. Dans `select-user-id`, remplacez `votre_pseudo` par votre pseudo et notez l’identifiant obtenu. Dans `select-board-id`, remplacez les points de suspension par cet identifiant, puis relevez le numéro et le nom de votre tableau.

```sql
-- select-user-id
SELECT id, nickname FROM `user` WHERE nickname = 'votre_pseudo';

-- select-board-id
SELECT id, label FROM board WHERE creator_id = ...;
```

« J’ai retrouvé le tableau que j’ai créé. »

```mermaid
classDiagram
    direction LR
    Utilisateur "1" -- "0..*" Tableau : crée
```

Échangez uniquement vos pseudos avec votre partenaire. Faites ensuite les deux recherches suivantes.

| Référence à recopier | Modèle à reprendre | Valeur à chercher et résultat à relever |
|---|---|---|
| `-- select-partner-user-id` | `select-user-id` | Cherchez le pseudo reçu dans `nickname`. Notez l’identifiant de votre partenaire. |
| `-- select-partner-board-id` | `select-board-id` | Cherchez l’identifiant de `select-partner-user-id` dans `creator_id`. Relevez le numéro et le nom de son tableau. |

### Publier et retrouver les épingles

Pour les deux épingles, les titres `A` et `B` et les sources d’image `a.jpg` et `b.jpg` conviennent. Tout le monde peut utiliser ces valeurs. C’est `creator_id` qui vous permettra de retrouver les épingles de la bonne personne. À l’insertion, MySQL attribue l’`id` et remplit `created_on` avec la date et l’heure.

| Référence à recopier | Action à réaliser | Modèle à reprendre |
|---|---|---|
| `-- insert-pin-a` | Publiez votre épingle A dans `pin`. Renseignez `label`, `img_src` et `creator_id` avec le titre, la source de l’image et votre identifiant utilisateur. | [Séance 3, exemple 1 · INSERT](session_03.md#quatre-exemples-à-suivre) |
| `-- insert-pin-b` | Publiez votre épingle B avec son titre et sa source d’image. | `insert-pin-a` |
| `-- select-own-pins` | Dans `pin`, affichez `id`, `label`, `img_src` et `creator_id` pour vos épingles. Notez l’`id` de A et celui de B. | `select-board-id`, en gardant le filtre sur `creator_id` |

« J’ai publié deux épingles. »

```mermaid
classDiagram
    direction LR
    class Epingle["Épingle"]
    Utilisateur "1" -- "0..*" Epingle : publie
```

| Référence à recopier | Action à réaliser | Modèle à reprendre |
|---|---|---|
| `-- update-pin-b-image` | Donnez la source `b2.jpg` à votre épingle B. Utilisez `SET img_src` et ciblez son `id` dans `WHERE`. | [Séance 3, exemple 3 · UPDATE](session_03.md#quatre-exemples-à-suivre) |
| `-- select-own-pins-after-update` | Relisez vos deux épingles. Vérifiez que seule l’image de B a changé. | Recopiez `select-own-pins`. |
| `-- select-partner-pins` | Dès que votre partenaire a publié ses deux épingles, cherchez-les avec **son** identifiant utilisateur. Affichez `id`, `label` et `creator_id`. Notez les identifiants de son épingle A et de son épingle B. | `select-own-pins`, avec l’identifiant de `select-partner-user-id` |

### Aimer une épingle et échanger des commentaires

| Référence à recopier | Action à réaliser | Modèle à reprendre |
|---|---|---|
| `-- insert-like` | Aimez l’épingle A de votre partenaire. Dans la table `like`, renseignez `user_id` avec votre identifiant et `pin_id` avec celui de son épingle A. Écrivez le nom de la table entre accents graves. | `insert-pin-a`, en adaptant la table et les colonnes |

« J’ai aimé l’épingle A de mon partenaire. »

```mermaid
classDiagram
    direction LR
    class Epingle["Épingle"]
    Utilisateur "0..*" -- "0..*" Epingle : aime
```

| Référence à recopier | Action à réaliser | Modèle à reprendre |
|---|---|---|
| `-- insert-question` | Posez une question sous cette même épingle. Dans `comment`, renseignez `label` avec votre question, `user_id` avec votre identifiant et `pin_id` avec celui de son épingle A. | `insert-like`, en ajoutant la colonne de texte et sa valeur |
| `-- select-received-question` | Dans `comment`, affichez `id`, `label` et `user_id` pour **votre** épingle A. Repérez la question de votre partenaire. | `select-board-id`, en filtrant sur `pin_id` |
| `-- insert-answer` | Dès que la question apparaît, répondez-y sous **votre** épingle A, avec votre identifiant comme auteur. | `insert-question` |
| `-- select-partner-answer` | Relisez les commentaires de **son** épingle A. Repérez sa réponse à votre question. | `select-received-question`, avec l’identifiant de son épingle A |
| `-- insert-thanks` | Quand sa réponse apparaît, ajoutez votre remerciement sous la même épingle. | `insert-question`, avec le texte du remerciement |

« Sous son épingle A, j’ai écrit une question, puis un remerciement. »

```mermaid
classDiagram
    direction LR
    Utilisateur "1" -- "0..*" Commentaire : écrit
```

| Référence à recopier | Action à réaliser | Modèle à reprendre |
|---|---|---|
| `-- insert-question-to-move` | Écrivez une autre question, destinée à son épingle B. Insérez-la d’abord sous son épingle A. | `insert-question`, avec le texte de la nouvelle question |
| `-- select-question-id` | Retrouvez l’`id` de cette nouvelle question dans `comment`. Combinez son texte (`label`), votre identifiant (`user_id`) et celui de son épingle A (`pin_id`) avec `AND`. | [Séance 3, SELECT avec plusieurs conditions](session_03.md#mise-en-pratique-sql-du-groupe-de-jour) |
| `-- update-question-pin` | Déplacez cette question sur son épingle B. Modifiez `pin_id` et ciblez dans `WHERE id = ...` le commentaire relevé avec `select-question-id`. | `update-pin-b-image`, en adaptant la table, la colonne et les identifiants |

### Dernière lecture individuelle

| Référence à recopier | Action à réaliser | Modèle à reprendre |
|---|---|---|
| `-- select-partner-pin-a-comments` | Relisez les commentaires de l’épingle A de votre partenaire avec `ORDER BY created_on, id`. Vous devez lire votre question, sa réponse et votre remerciement, dans cet ordre. | `select-partner-answer`, en ajoutant le tri |
| `-- select-partner-pin-b-comments` | Relisez les commentaires de son épingle B. Vérifiez que la question déplacée porte toujours l’identifiant relevé avec `select-question-id`. | `select-partner-pin-a-comments`, avec l’identifiant de son épingle B |

« Son épingle A a reçu trois commentaires. L’épingle B a reçu la question que j’ai déplacée. »

```mermaid
classDiagram
    direction LR
    class Epingle["Épingle"]
    Epingle "1" -- "0..*" Commentaire : reçoit
```

Gardez ces deux résultats pour la suite.

## 2. En classe · Dessiner le MCD, puis écrire les jointures

### Réunir les cinq mini-MCD au tableau

Reprenez la phrase « J’ai publié deux épingles ». Au tableau, recopiez le mini-MCD « publie ». Lisez le trait dans les deux sens.

- **Un utilisateur peut publier zéro, une ou plusieurs épingles.** Le `0..*` se lit près d’**Épingle**. Pensez à votre compte avant la première publication, puis après la seconde.
- **Chaque épingle est publiée par un seul utilisateur.** Le `1` se lit près d’**Utilisateur**. Vos épingles A et B portent chacune le numéro de leur créateur.

Pour chacun des quatre autres mini-MCD, un binôme rappelle son action en français. Reprenez les deux classes, le verbe et les deux multiplicités. Si une classe figure déjà au tableau, raccordez le trait à son rectangle. Lisez chaque association dans les deux sens. Vous obtenez ainsi le **modèle conceptuel des données (MCD)** de l’exercice sous la forme d’un diagramme de classes UML.

Ajoutez dans les rectangles les identifiants et les attributs lus pendant les exercices. Pour dater chaque « J’aime », reliez le milieu de l’association « aime » par un trait en pointillés à une **classe d’association** nommée Mention, qui porte l’attribut `date`.

Pour passer au **modèle logique relationnel (MLD)**, retrouvez dans le schéma SQL la ou les colonnes qui matérialisent chaque association. Pourquoi `pin_id` seul ne permet-il pas de savoir qui a aimé l’épingle ?

<details>
<summary>Comparer avec le dessin de la classe</summary>

```mermaid
classDiagram
    class Utilisateur {
        id
        pseudo
    }
    class Tableau {
        id
        nom
    }
    class Epingle["Épingle"] {
        id
        titre
        image
    }
    class Commentaire {
        id
        texte
        date
    }
    Utilisateur "1" -- "0..*" Tableau : crée
    Utilisateur "1" -- "0..*" Epingle : publie
    Utilisateur "1" -- "0..*" Commentaire : écrit
    Epingle "1" -- "0..*" Commentaire : reçoit
    Utilisateur "0..*" -- "0..*" Epingle : aime
```

Voici le détail de « aime » avec sa classe d’association. Quand deux utilisateurs aiment la même épingle à des moments différents, chaque lien porte sa propre date.

```text
Utilisateur 0..* ─────── aime ─────── 0..* Épingle
                          ┆
                     ┌─────────┐
                     │ Mention │
                     ├─────────┤
                     │ date    │
                     └─────────┘
```

Dans la table `like`, une ligne représente une mention. Les deux références y désignent l’utilisateur et l’épingle, et `created_on` date la mention.

</details>

### Construire les requêtes à partir du dessin

**Qui a écrit le deuxième commentaire sous l’épingle que j’ai aimée ?** Dans votre dernière lecture individuelle, vous aviez le texte et un numéro d’auteur. Sur le MCD assemblé, montrez où trouver le pseudo de cet auteur.

Pour chaque demande, montrez sur le MCD le point de départ, le chemin suivi et l’information à afficher. Nommez les tables traversées, y compris la table `like` quand le chemin suit « aime ». À chaque passage d’une table à la suivante, dites quelles colonnes doivent être égales et écrivez cette égalité dans `JOIN … ON …`.

1. **Afficher une épingle avec le pseudo de son créateur.** Partez d’une de vos épingles, suivez « publie » et écrivez ensemble la première jointure. Remplacez les points de suspension par l’identifiant de cette épingle.

   ```sql
   SELECT p.label, u.nickname
   FROM pin AS p
   JOIN `user` AS u ON u.id = p.creator_id
   WHERE p.id = ...;
   ```

   `AS p` donne à la table `pin` le nom court `p` dans cette requête. Dans `ON`, quel champ contient le numéro du créateur et quel champ identifie son compte ? Comparez le pseudo obtenu avec celui relevé au début de l’exercice.

2. **Afficher les commentaires d’une épingle avec leurs auteurs.** Partez de l’identifiant de l’épingle A de votre partenaire. Affichez le texte et le pseudo de l’auteur de chaque commentaire, du plus ancien au plus récent. Comparez avec votre dernière lecture individuelle. Sur la deuxième ligne, quel pseudo doit apparaître ?
3. **Afficher les épingles que vous avez aimées.** Partez cette fois de votre identifiant utilisateur. Suivez « aime » jusqu’au titre de l’épingle. Vous avez commenté A et B, mais vous avez aimé seulement A. Vérifiez le titre obtenu.
4. **Afficher les deux premiers commentaires de l’épingle que vous avez aimée, avec leurs auteurs.** Repartez de la requête 3. Prolongez le chemin de l’épingle vers ses commentaires, puis de chaque commentaire vers son auteur. Choisissez un ordre qui départage deux commentaires écrits à la même seconde. Limitez ensuite le résultat à deux lignes. Vous devez lire votre question et la réponse de votre partenaire.
5. **Compter les mentions reçues par chacune des deux épingles de votre partenaire.** Partez des épingles de ce créateur. Comment garder B quand aucune mention ne lui correspond ? Utilisez un `LEFT JOIN`, regroupez par épingle et comparez `COUNT(*)` avec `COUNT` appliqué à l’`id` de la mention. Quelle expression donne A = 1 et B = 0 ?

<details>
<summary>Relire le parcours de la quatrième requête après la mise en commun</summary>

Remplacez les points de suspension par votre identifiant utilisateur. Dans le jeu construit aujourd’hui, vous avez aimé une seule épingle.

```sql
SELECT p.label AS epingle, c.label AS commentaire, auteur.nickname AS auteur
FROM `like` AS l
JOIN pin AS p ON p.id = l.pin_id
JOIN `comment` AS c ON c.pin_id = p.id
JOIN `user` AS auteur ON auteur.id = c.user_id
WHERE l.user_id = ...
ORDER BY c.created_on, c.id
LIMIT 2;
```

`l.user_id` identifie la personne qui a aimé l’épingle. `c.user_id` identifie l’auteur de chaque commentaire. Si vous suivez `p.creator_id` pour afficher l’auteur, quel pseudo lirez-vous sur les deux lignes ?

</details>

### Justifier les choix du modèle

- **Clés.** Pour la règle « un utilisateur aime une épingle une seule fois », quelles colonnes doivent être uniques ensemble ? La clé primaire `id` déclarée dans la table `like` donne un numéro à chaque mention. Quel doublon une contrainte `UNIQUE` sur `(user_id, pin_id)` empêcherait-elle ? Expliquez pourquoi vos deux commentaires sous A doivent pouvoir partager ce même couple.
- **Normalisation.** Sur papier, remplacez les mentions par une liste de pseudos dans une cellule. Comment retireriez-vous une seule mention ? La première forme normale conduit ici à représenter chaque lien par une ligne. Pour la deuxième forme normale, imaginez une table de mentions ayant le couple pour clé. Le titre dépend de l’épingle seule et le pseudo de l’utilisateur seul. Où les conserver pour les corriger une seule fois ? Pour la troisième forme normale, suivez le chemin commentaire → auteur → pseudo. Que faudrait-il corriger si le pseudo était recopié sur chaque commentaire ?
