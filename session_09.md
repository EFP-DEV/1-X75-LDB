# Séance 9 — Dessiner ce que le catalogue doit pouvoir conserver

Lila ouvre sa collection « À revoir ». Elle y trouve le programme *La Cantatrice chauve*. À côté du programme s’affiche le nom de Nora. **À qui appartient la collection ? Qui faut-il contacter pour corriger la fiche ?**

| Collection | Propriétaire | Fiche | Titre | Responsable de la fiche |
|---|---|---:|---|---|
| À revoir | Lila | 12 | La Cantatrice chauve | Nora |
| À revoir | Lila | 33 | Le Voyage de Chihiro | Nora |
| Sur scène | Nora | 12 | La Cantatrice chauve | Nora |

Une autre collection, « À découvrir », appartient à Sami et ne contient encore aucune fiche. Où pourrait-on la faire figurer dans cet extrait ? Que faudrait-il effacer pour retirer la fiche 12 de « À revoir » tout en la gardant dans « Sur scène » ?

## 1. Dessiner ce qui reste après un retrait

Tracez une case pour Lila, une pour sa collection, une pour Nora et une pour la fiche 12. Reliez les cases selon les informations du tableau. Inscrivez un verbe ou une expression sur chaque trait. Effacez le seul trait correspondant au retrait du programme de « À revoir ». Quels traits restent nécessaires ? Ajoutez ensuite Sami et sa collection vide.

<details>
<summary>Vérifier sur les quatre cases</summary>

Lila **possède** « À revoir ». « À revoir » **contient** la fiche 12. Nora **est responsable de** la fiche 12. Le retrait enlève le lien « contient ». La collection appartient toujours à Lila, la fiche 12 existe toujours et Nora reste sa responsable. On peut aussi dessiner « À découvrir » avec un lien vers Sami et aucun trait vers une fiche.

</details>

Refaites le dessin pour l’ensemble du catalogue. Une seule case nommée **Utilisateur** représente désormais tous les utilisateurs. En UML, Utilisateur est une **classe**. Nora, Lila et Sami sont trois **instances** de cette classe. Le trait « possède » entre les classes Utilisateur et Collection est une **association**. Le lien entre Lila et « À revoir » en est un exemple.

Pour construire le **modèle conceptuel des données (MCD)**, dessinez un **diagramme de classes UML**. Il indique les classes, leurs attributs et leurs associations. Le dictionnaire et les demandes de la [séance 8](session_08.md) permettent de déterminer combien d’objets peuvent être reliés.

## 2. Combien de liens sont permis ?

Sami vient de créer sa collection. Elle est vide. Lila, de son côté, a ajouté deux fiches à la sienne. Pour **une collection**, quel est le plus petit nombre de fiches admis ? Les règles fixent-elles une limite à deux ? Maintenant, placez-vous du côté de la fiche 12. Dans combien de collections la retrouve-t-on ? Que se passe-t-il si on la retire de chacune ?

<details>
<summary>Lire les quantités dans les deux sens</summary>

Une collection peut contenir zéro fiche, puis plusieurs. Le maximum de deux dans l’extrait est une observation. La règle autorise l’ajout d’autres fiches. Une fiche peut aussi figurer dans zéro, une ou plusieurs collections. On écrit donc la **multiplicité** `0..*` aux deux extrémités de « contient ». Le minimum est zéro et l’astérisque indique que la règle ne fixe aucun maximum.

```mermaid
classDiagram
    Collection "0..*" -- "0..*" Fiche : contient
```

Partez d’**une collection** et suivez le trait jusqu’à **Fiche**. Le `0..*` près de Fiche répond à « Combien de fiches cette collection peut-elle contenir ? ». En sens inverse, le `0..*` près de Collection indique dans combien de collections une fiche peut figurer.

</details>

Ajoutez la relation avec le propriétaire. Chaque collection a exactement un propriétaire. Lila peut créer une deuxième collection et Sami pouvait s’inscrire avant de créer sa première collection. Près de quelle classe faut-il écrire `1` ? Et `0..*` ? Relisez le trait dans les deux sens et vérifiez que le dessin exclut une collection sans propriétaire.

## 3. Construire le modèle du catalogue

Reprenez vos règles et votre dictionnaire de la séance 8. Sur papier ou dans LibreOffice Draw, tracez un rectangle par classe. Écrivez le nom de la classe en haut et ses attributs dans le compartiment du dessous. Reliez les rectangles par des traits nommés. Dans Draw, utilisez des connecteurs pour que les associations suivent les classes quand vous les déplacez.

1. Représentez l’utilisateur, la fiche, le mot-clé et la collection. Dans chaque classe, indiquez l’attribut qui identifie un objet, puis les autres attributs du dictionnaire. Où placer le pseudo de Nora pour le conserver une seule fois, alors qu’elle apparaît dans deux rôles ?
2. Reliez les classes. Faites apparaître qui possède une collection, qui répond d’une fiche, quels mots-clés décrivent une fiche et ce qu’une collection contient. Pour chaque association, écrivez une phrase dans chaque sens.
3. Placez chaque multiplicité **près de la classe dont vous comptez les instances**. Vérifiez le minimum avec un cas où l’on tente de n’avoir aucun lien et le maximum avec un cas où l’on tente d’en avoir deux. Une fiche sans mot-clé est permise. Une fiche sans responsable doit être refusée.

<details>
<summary>Comparer avec un MCD du catalogue</summary>

```mermaid
classDiagram
    class Utilisateur {
        id
        pseudo
    }
    class Fiche {
        id
        titre
        description
        support
        statut
        datePublication
    }
    class Collection {
        id
        nom
    }
    class MotCle["Mot-clé"] {
        id
        libellé
    }
    Utilisateur "1" -- "0..*" Fiche : est responsable de
    Utilisateur "1" -- "0..*" Collection : possède
    Collection "0..*" -- "0..*" Fiche : contient
    Fiche "0..*" -- "0..*" MotCle : est décrite par
```

Un utilisateur peut être responsable de plusieurs fiches et ne posséder aucune collection. Une même fiche a exactement un responsable, même en brouillon. Une collection a exactement un propriétaire. On peut préparer le mot-clé « danse » avant sa première utilisation. Le modèle autorise également la fiche 35, *Parasite*, qui existe sans mot-clé.

Conservez à côté du dessin les règles qui complètent les multiplicités. Par exemple, « brouillon implique date de publication absente » porte sur deux attributs de la même fiche. Pour « contient », on garde un seul lien pour une collection et une fiche données.

</details>

## 4. Faire passer des demandes au modèle

Sur votre dessin, indiquez par quelles classes et quelles associations on passe. Une réponse est vérifiable si l’on peut retrouver les numéros ou prévoir exactement ce qui change. Les demandes sont indépendantes.

| Demande | Données de départ | Résultat à déterminer |
|---|---|---|
| Afficher le propriétaire et la responsable | Lila ouvre « À revoir » et choisit la fiche 12. | Quelles deux relations permettent de lire deux pseudos différents ? |
| Retrouver tous les programmes de théâtre | Les programmes 12 et 14 ont le mot-clé « théâtre ». Le billet 17 l’a aussi. Le livret 13 est en brouillon. | Quel chemin donne le mot-clé et quelles propriétés servent à garder les programmes publiés ? |
| Vider une collection | « Sur scène » contient seulement la fiche 12. | Quels objets et quels liens restent après ce retrait ? |
| Corriger un pseudo | Nora change de pseudo. | De quel objet modifie-t-on un attribut ? Quels liens doivent continuer à fonctionner ? |
| Supprimer le programme 12 du catalogue | Le programme figure dans deux collections et porte les mots-clés « théâtre » et « adaptation ». | Quelles associations perdent un lien ? Quels mots-clés, collections et utilisateurs conserve-t-on ? |

<details>
<summary>Vérifier les parcours et les changements</summary>

Depuis « À revoir », le lien « possède » mène à Lila. « Contient » mène à la fiche 12 et « est responsable de » mène de cette fiche à Nora. Pour chercher des programmes de théâtre, on suit « est décrite par » jusqu’au libellé et on examine le support et le statut de chaque fiche. Les fiches 12 et 14 conviennent.

Vider « Sur scène » enlève son lien avec 12. « Sur scène » existe encore et appartient toujours à Nora. La fiche 12 demeure dans « À revoir ». Si Nora change de pseudo, on modifie une seule propriété de l’utilisateur. Les associations continuent de désigner cet utilisateur.

Si l’on supprime la fiche 12 du catalogue, ses deux liens aux collections, ses deux liens aux mots-clés et sa relation avec Nora disparaissent. Les deux collections, les deux mots-clés et Nora demeurent. Supprimer l’utilisateur Nora serait une autre demande, refusée tant qu’elle reste responsable d’une fiche ou propriétaire d’une collection.

</details>

## 5. Comparer deux façons de conserver la même fiche

Supposons qu’on doive transmettre la fiche 12 en une seule lecture. On peut réunir ses champs, ses mots-clés et le pseudo du responsable dans un **document**. Voici un extrait en JSON, un format qui nomme chaque propriété et écrit une liste entre crochets.

```json
{"id": 12, "titre": "La Cantatrice chauve", "responsable": "Nora", "tags": ["théâtre", "adaptation"]}
```

Imaginez huit documents de ce type. Dans lesquels faudrait-il chercher la valeur à corriger si Nora changeait de pseudo ? Comment répondrait-on à la même demande avec le modèle dessiné ?

<details>
<summary>Comparer ce que demande la correction</summary>

Si chaque document conserve le pseudo, il faut retrouver et modifier toutes les copies qui désignent Nora. Dans le modèle relationnel étudié ici, le pseudo se trouve dans une seule ligne de la table des utilisateurs. Une jointure le restitue pour toutes ses fiches. Un système orienté documents peut aussi conserver une référence si c’est le choix voulu.

Les bases **documentaires** font partie des familles dites **NoSQL**. D’autres bases organisent les données en **clés et valeurs** pour retrouver directement une valeur par sa clé, ou en **graphes** pour parcourir des liens successifs. Le format JSON d’un fichier indique comment il est écrit. Pour choisir une famille de bases, il faut aussi connaître les lectures, les modifications et les règles à garantir.

</details>

**Pour l’atelier.** Reprenez l’écran choisi en séance 8. Faites son MCD, puis soumettez-lui une création, un retrait et une recherche. Si vous gardez le catalogue, représentez une demande supplémentaire du [projet ADB](projet.md). Une fiche peut avoir plusieurs médias, et chaque média de cet exercice illustre une seule fiche. Où conserver l’URL, la légende et la position d’affichage ? La position impose-t-elle un ordre commun à tout le catalogue ou seulement aux médias d’une même fiche ? Justifiez avec deux fiches ayant chacune un premier média.

### Repère pour la séance 10

Reprenez le MCD du catalogue que vous venez de dessiner. Pour préparer son MLD, placez la référence au propriétaire dans `collection` et celle au responsable dans `fiche`. Retrouvez sur le dessin les deux associations qui donnent `fiche_tag` et `collection_fiche`. Dans chacune de ces tables, le couple des références forme une clé primaire composée. Retirer un lien conserve les deux éléments qu’il reliait. Le `LEFT JOIN` utilisé pour l’épingle sans mention en [séance 6](session_06_pinterest_X75A.md) permet aussi de retrouver la collection « À découvrir » avec zéro fiche.

Conservez ce MLD avec les règles de publication et de suppression du catalogue. Vous les traduirez en SQL en [séance 10](session_10.md).
