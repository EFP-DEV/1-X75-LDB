# Séance 8 — Dessiner le MCD de Pinterest, puis écrire les jointures

X75 A · 16/12 · soir

Reprenez les cinq mini-MCD des [séances 6 et 7](session_06_pinterest_X75A.md) et les deux résultats de votre dernière lecture des commentaires sur les épingles A et B.

En séance 5, vous avez suivi le numéro de client d’une adresse pour retrouver son destinataire. Aujourd’hui, vous suivrez le numéro d’auteur d’un commentaire pour retrouver son pseudo. [Jointure entre une adresse et son destinataire](session_05.md#4-afficher-ladresse-et-son-destinataire)

## Réunir les cinq mini-MCD au tableau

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

## Construire les requêtes à partir du dessin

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

Remplacez les points de suspension par votre identifiant utilisateur. Dans le jeu de données des séances 6 et 7, vous avez aimé une seule épingle.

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

## Justifier les choix du modèle

- **Clés.** Pour la règle « un utilisateur aime une épingle une seule fois », quelles colonnes doivent être uniques ensemble ? La clé primaire `id` déclarée dans la table `like` donne un numéro à chaque mention. Quel doublon une contrainte `UNIQUE` sur `(user_id, pin_id)` empêcherait-elle ? Expliquez pourquoi vos deux commentaires sous A doivent pouvoir partager ce même couple.
- **Normalisation.** Sur papier, remplacez les mentions par une liste de pseudos dans une cellule. Comment retireriez-vous une seule mention ? La première forme normale conduit ici à représenter chaque lien par une ligne. Pour la deuxième forme normale, imaginez une table de mentions ayant le couple pour clé. Le titre dépend de l’épingle seule et le pseudo de l’utilisateur seul. Où les conserver pour les corriger une seule fois ? Pour la troisième forme normale, suivez le chemin commentaire → auteur → pseudo. Que faudrait-il corriger si le pseudo était recopié sur chaque commentaire ?
