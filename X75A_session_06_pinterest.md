# Séances 6 et 7 — Manipuler les données de Pinterest

X75 A · 09/12 et 10/12 · soir

Le groupe a construit la structure de la base Pinterest et manipulé les données. Le MCD reste à dessiner.

## Travail individuel · 1 h 15 à 1 h 30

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

Gardez ces deux résultats pour la [séance 8 sur le MCD et le MLD](X75A_session_08_pinterest.md) et pour la [fiche sur les jointures](X75A_pinterest_jointures.md).
