# X75 B · Steam · Conduite du 15 décembre après-midi

Conserver la base commune alimentée le matin. Les élèves gardent leur fichier et leurs identifiants réels. Chaque lecture porte sur une seule table. [Consignes élèves](../session_07_steam_X75B.md)

## Deux premières heures · Reprise avec les binômes

**Ouvrir avec le récit de Tom Scott.** Projeter le début jusqu’à **2 min 51 s**, puis passer à **6 min 37 s** et faire une pause sur la requête. Laisser 30 secondes aux binômes pour prédire ce que contiendra chaque article. Recueillir une réponse, puis reprendre la vidéo jusqu’à **7 min 43 s**. [Début](https://www.youtube.com/watch?v=X6NJkWbM1xk) · [Pause sur la requête](https://www.youtube.com/watch?v=X6NJkWbM1xk&t=397s)

Projeter le `SELECT` de la fiche élève. Faire annoncer le résultat, puis inviter un élève à exécuter la requête et à lire une ligne à voix haute. La première colonne donne le titre du jeu et la seconde affiche le mot `title` sur chacune des trois lignes. Dans la vidéo, MySQL a lu le mot `content` entre apostrophes, puis a écrit ce mot dans chacun des 5 000 articles.

- **Repartir de la dernière lecture aboutie.** Laisser les binômes terminer l’échange si nécessaire. Sous A, faire retrouver la question, la réponse et le remerciement. Sous B, faire reconnaître le numéro de la question déplacée. Si plusieurs binômes ont choisi le même A, reprendre le filtre du matin sur les deux auteurs. [Étapes 20 et 21 du matin](../session_06_steam_X75B.md#dernière-lecture-individuelle)
- **Faire une recherche ensemble.** Au tableau, partir du texte de la réponse sous A. Un élève lit son `user_id`, un autre reprend la recherche dans `user` et montre le pseudo du partenaire. Faire retrouver « écrit » sur le mini-MCD du matin.
- **Laisser refaire en binôme.** Les élèves retrouvent les créateurs de A et de B, puis le rôle sur le jeu aimé. Faire montrer les résultats à l’écran. Pour les deux jeux, on attend sam puis l’élève. Pour le jeu aimé, on attend le rôle inscrit sur le jeu A du partenaire. Laisser les partenaires échanger le clavier et reprendre une recherche à leur rythme.

## Deux dernières heures · Trois interventions sur la base commune

Choisir un binôme ayant terminé. Garder au tableau les numéros de ses deux jeux A et du jeu B de l’un des partenaires. Avant chaque intervention, laisser les élèves terminer la lecture de départ. Après le changement, leur laisser le temps de refaire la lecture et d’expliquer le résultat à leur voisin.

### 1. Ajouter trois jeux

Choisir un numéro de compte libre, supérieur aux numéros présents dans `user.id` et `game.creator_id`. Le réserver pour la deuxième intervention. Reprendre l’`INSERT` de l’étape 6 du matin pour créer trois fiches. Utiliser les valeurs suivantes.

| Fiche | Titre | Créateur |
|---|---|---|
| Première | Titre exact du premier jeu A au tableau | Compte du partenaire |
| Deuxième | La gare de nuit | Compte du partenaire |
| Troisième | Les cartes du port | Numéro de compte réservé |

Pour chaque ajout, envoyer l’`INSERT` et `SELECT LAST_INSERT_ID();` ensemble comme lors de la création des comptes du matin. Ajouter les trois numéros obtenus au tableau dans l’ordre des insertions. Les élèves retrouvent les six fiches avec la lecture de `game` de l’étape 9. Faire désigner les deux jeux de même titre par leur numéro. Pour la troisième fiche ajoutée, la recherche de son créateur dans `user` doit encore retourner zéro ligne.

### 2. Ajouter le compte du créateur

Quand les élèves ont relevé le résultat précédent, créer le compte avec le numéro réservé. Remplacer les points de suspension par ce numéro.

```sql
INSERT INTO `user` (id, nickname, email, password)
VALUES (..., 'atelier_nord', 'atelier_nord@example.org', '!');
```

Faire relancer le même `SELECT` sur `user`. Il retrouve maintenant le compte `atelier_nord`. Faire relire `creator_id` sur la troisième fiche pour vérifier que sa valeur est restée la même.

### 3. Ajouter une mention au jeu B du tableau

Faire afficher les lignes de `like` pour ce B avant l’intervention. Dans l’exercice du matin, les élèves ont aimé les jeux A. Reprendre l’`INSERT` de l’étape 11 pour ajouter une seule mention avec le numéro du nouveau compte et celui du B au tableau. Chaque élève relance son `SELECT` sur `like`, retrouve la ligne ajoutée, puis cherche son auteur dans `user`. On doit lire `atelier_nord`.

Pour la mise en commun, demander à un élève de montrer le résultat avant et après l’ajout du compte, puis à un autre d’expliquer comment il a retrouvé l’auteur de la mention. Les jointures et les comptages SQL seront travaillés avec le catalogue.
