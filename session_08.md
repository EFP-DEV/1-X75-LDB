# Séance 8 — Que faut-il savoir pour publier une fiche ?

Dans l’administration du catalogue, une recherche sur le titre « Cantatrice » retrouve trois fiches. Sur le site public, la même recherche n’en montre que deux. On vous demande de corriger le compteur. **Y a-t-il une erreur ?**

| Fiche | Titre | Support | Responsable | Statut | Date de publication |
|---:|---|---|---|---|---|
| 12 | La Cantatrice chauve | programme | Nora | publie | 2026-11-20 |
| 13 | La Cantatrice chauve | livret | Nora | brouillon | — |
| 17 | La Cantatrice chauve | billet | Nora | publie | 2026-11-21 |

Ce sont trois documents du [corpus de la séance 1](asset/session_01/README.md). Leurs numéros permettent de les reconnaître. Nora, les dates de publication et les statuts sont des données fictives de fonctionnement du site. Le tiret représente une date absente.

## 1. Préciser ce que l’écran compte

L’équipe éditoriale donne deux consignes. « L’accueil montre les fiches publiées. » « L’administration permet de reprendre aussi les brouillons. » Écrivez les numéros attendus sur chaque écran. Que doit afficher la recherche publique après la publication du livret ? Que deviendrait le compteur si l’on comptait les titres différents ?

<details>
<summary>Vérifier sur les trois documents</summary>

Aujourd’hui, le public retrouve 12 et 17. L’administration retrouve 12, 13 et 17. Si le livret est publié, les deux écrans afficheront trois fiches. Compter les titres différents donnerait 1 dans les trois situations. La bonne unité de comptage est ici **la fiche d’un document**.

</details>

En séance 7, un `WHERE` changeait les lignes à compter. Ici, on écrit d’abord en français **quelles lignes doivent en faire partie et pourquoi**. C’est une règle de gestion. Elle doit permettre de reconnaître un résultat correct sur un exemple.

Dans la base de la séance 7, essayez `SELECT id, titre, statut FROM fiche WHERE titre LIKE '%Cantatrice%' ORDER BY id;`. Le motif demande de retrouver le mot à n’importe quel endroit du titre. Quel critère faut-il ajouter pour reproduire la liste publique écrite sur le papier ? Conservez les deux lectures pour le formulaire de recherche.

## 2. Lire les demandes de l’administration

Voici les demandes retenues pour cette version du catalogue. Elles servent de cahier des charges pour les séances 8 à 10.

| Demande | Paroles de l’équipe éditoriale |
|---|---|
| Préparer une fiche | « À la création, je fournis un titre, une description, un support et un responsable déjà inscrit. Par défaut, la fiche commence en brouillon. Une fois publiée, elle porte la date de sa publication. Un brouillon n’a pas de date de publication. » |
| Choisir un support | « Pour cet extrait du catalogue, je choisis un seul support parmi programme, livret, billet, livre et affiche. Deux documents peuvent porter le même titre. » |
| Classer | « Je peux enregistrer un mot-clé avant de l’utiliser. Chaque mot-clé a un libellé unique. Une fiche peut recevoir plusieurs mots-clés ou rester sans mot-clé. Le même mot-clé peut servir sur plusieurs fiches, une seule fois par fiche. » |
| Composer une collection | « Je peux créer et nommer une collection vide, même si ce nom a déjà été choisi. Elle a un seul propriétaire, qui peut y ranger aussi les fiches d’autres responsables. Une fiche peut figurer dans plusieurs collections, une seule fois dans chacune. » |
| Identifier les utilisateurs | « Chaque utilisateur a un pseudo unique. Un compte peut exister avant sa première fiche ou sa première collection. » |
| Retirer | « Retirer une fiche de ma collection la laisse dans le catalogue. Si l’administration supprime la fiche du catalogue, ses liens avec les collections et les mots-clés disparaissent. On conserve les collections et les mots-clés. Un utilisateur reste inscrit tant qu’une fiche ou une collection dépend de lui. » |

Dans chaque demande, relevez **ce qu’il faut retrouver plus tard**. Pour trois demandes, rédigez une règle courte, un exemple autorisé et un exemple à refuser. « La fiche a deux fois le mot-clé théâtre » et « deux fiches ont le mot-clé théâtre » vous permettent d’éprouver deux règles très différentes.

<details>
<summary>Comparer trois règles avec leurs exemples</summary>

| Règle | Autorisé | À refuser |
|---|---|---|
| Tout document décrit a une fiche identifiable, même en cas d’homonymie. | Créer la fiche du billet 17 en gardant le titre du programme 12. | Présenter le billet comme une modification de la fiche du programme si les deux documents doivent rester consultables. |
| Un mot-clé peut être associé une fois à chaque fiche. | Donner « théâtre » aux fiches 12 et 17. | Ajouter une deuxième fois « théâtre » à la fiche 12. |
| Une collection conserve son identité quand son contenu change. | Retirer le dernier élément et retrouver la collection vide. | Effacer le document du catalogue lors de ce retrait. |

</details>

**Jusqu’où vont ces règles ?** Peut-on programmer une publication pour demain ? Deux collections de propriétaires différents peuvent-elles s’appeler « À revoir » ? Décidez ce qu’on peut déjà représenter et ce qui demande une précision.

<details>
<summary>Comparer les deux décisions</summary>

La publication programmée demanderait de préciser quand une fiche devient visible et ce que représente sa date. Cette fonction reste à discuter. Pour cette version, la visibilité dépend du statut `publie`. La demande sur les collections autorise à réutiliser un nom. Chacune garde son propre numéro. L’unicité est en revanche demandée pour le pseudo et le libellé d’un mot-clé.

</details>

## 3. Construire le dictionnaire des données

Dans la [séance 2](session_02.md), un libellé comme « date » demandait une précision. Sur le billet 17, **de quel jour parle-t-on ?** La date du spectacle est une information du document. La date à laquelle le site publie sa fiche est un événement dans la vie du catalogue. Laquelle sert à trier les nouveautés ?

Le **dictionnaire** conserve une définition assez précise pour qu’on puisse saisir une valeur et reconnaître une erreur. Prenez comme modèle la première ligne. Complétez le tableau pour le titre, la description, le support, le statut, le pseudo, le libellé du mot-clé et le nom de collection. Donnez au moins un exemple à refuser en expliquant la règle qui le justifie.

| Nom proposé | Ce qu’il décrit | Exemple | Type de valeur | Quand faut-il le renseigner ? |
|---|---|---|---|---|
| `date_publication` | Jour où la fiche a été publiée sur le site | `2026-11-21` pour la fiche 17 | Date, au jour près | Obligatoire pour une fiche publiée, absente pour un brouillon |

<details>
<summary>Vérifier les définitions du catalogue</summary>

| Nom | Sens | Exemple | Type et règle |
|---|---|---|---|
| `titre` | Titre affiché sur la fiche du document | La Cantatrice chauve | Texte renseigné, répétition autorisée |
| `description` | Texte qui décrit le document de cette fiche | Billet de théâtre fictif créé pour le corpus. | Texte renseigné à la création |
| `support` | Nature du document décrit | billet | Une valeur parmi les cinq supports convenus |
| `statut` | État éditorial qui détermine la visibilité | `brouillon` | Une valeur parmi `brouillon` et `publie` |
| `pseudo` | Nom d’affichage de l’utilisateur | Nora | Texte renseigné, unique parmi les utilisateurs |
| `libelle` | Mot ou expression qui nomme un mot-clé | théâtre | Texte renseigné, unique parmi les mots-clés |
| `nom` de collection | Nom donné par son propriétaire | À revoir | Texte renseigné, des collections distinctes peuvent porter le même nom |

Le billet 17 peut avoir pour support `billet` et pour mot-clé « théâtre ». Si « théâtre » était saisi comme support, la fiche sortirait du vocabulaire retenu pour cet écran. Une date sur le brouillon 13 rendrait sa définition contradictoire. Une absence de date se représente en SQL par `NULL`.

</details>

**Deux renseignements manquent encore au dictionnaire.** À qui se rapporte le pseudo affiché à côté d’une fiche ? Et celui qui s’affiche à côté d’une collection ? Lila possède « À revoir ». Elle y range le programme 12 dont Nora a la responsabilité. Écrivez deux phrases qui restent vraies si Nora change de pseudo. Ces deux liens seront à représenter en séance 9.

### Transmettre quatre mots-clés

On vous demande un fichier que l’on puisse ouvrir dans un tableur et réimporter. La table `tag` de la [séance 7](session_07.md) contient les champs `id` et `libelle`. Un **fichier plat CSV** peut les transmettre en écrivant une ligne par enregistrement. Il faut convenir de la façon dont les champs sont séparés et les caractères accentués enregistrés.

1. Dans phpMyAdmin, ouvrez la table `tag` du catalogue d’exercice. Dans **Exporter**, choisissez le format CSV avec les noms de colonnes sur la première ligne, une virgule comme séparateur, des guillemets doubles pour encadrer les champs et l’encodage UTF-8. Ouvrez le fichier obtenu dans un éditeur de texte. Repérez l’en-tête `id,libelle` (les noms peuvent être entre guillemets) et les quatre lignes de données.
2. Créez une table de réception vide dans votre base de travail. Avec un nom encore libre, exécutez `CREATE TABLE tag_import LIKE tag;`. Si vous avez déjà utilisé ce nom, choisissez-en un autre et utilisez-le pour toute la manipulation. Si le catalogue de la classe est en lecture seule, choisissez votre base personnelle et utilisez `CREATE TABLE tag_import LIKE base_source.tag;`, en remplaçant `base_source` par le nom du catalogue fourni. Une table de réception préparée à l’avance convient également.
3. Préparez une copie du fichier avec les quatre lignes de données, en retirant seulement l’en-tête. Les colonnes de la table vide sont déjà définies dans l’ordre `id`, `libelle`. Sélectionnez **la table de réception**, puis **Importer**. Importez cette copie au format CSV avec les mêmes conventions, en traitant la première ligne comme une donnée. Dans la base source, affichez `SELECT id, libelle FROM tag ORDER BY id;`. Dans la base de réception, affichez les mêmes colonnes pour la table importée. [Import et export dans phpMyAdmin](https://docs.phpmyadmin.net/en/latest/import_export.html)

Vous devez retrouver quatre lignes des deux côtés, avec exactement les couples `1 / théâtre`, `2 / adaptation`, `3 / cinéma`, `4 / littérature`. Vérifiez les accents autant que les numéros. Dans quel fichier a-t-on indiqué que deux tags doivent avoir des libellés différents ? Le CSV conserve les valeurs. La contrainte d’unicité de la table de réception provient de la structure copiée avec `LIKE`. Pour recréer une base, il faut aussi en conserver la structure.

## 4. Faire fonctionner les écrans sur papier

Reprenez les trois lignes du début. Pour cet essai, la fiche 12 a les mots-clés « théâtre » et « adaptation », les fiches 13 et 17 ont « théâtre ». Chaque demande ci-dessous repart de ces données.

| Demande | Travail à faire |
|---|---|
| Afficher les résultats publics de « Cantatrice » dans le titre. | Donnez les numéros. Le mot-clé « adaptation » est ajouté comme filtre. Calculez le nouveau total. |
| Afficher le nombre de fiches par support pour la même recherche publique, sans filtre supplémentaire. | Donnez les supports présents et leurs effectifs. Indiquez quoi recalculer si le livret est publié. |
| Préparer une correction de description. | Le formulaire n’envoie que le titre « La Cantatrice chauve ». Combien de fiches l’administration retrouvera-t-elle ? Précisez la donnée que le formulaire doit transmettre pour corriger le billet. |
| Annoncer « page 1 sur 2 », à raison d’une fiche par page. | Triez les résultats publics du plus récent au plus ancien. Écrivez les deux numéros, puis indiquez ce que devient la seconde page quand on filtre sur « adaptation ». |

<details>
<summary>Contrôler les quatre réponses</summary>

Les fiches publiques sont 12 et 17. Seule la fiche 12 porte aussi « adaptation ». Les supports présents comptent un programme et un billet. Publier le livret ajoute une fiche au total public et un résultat « livret ». Le titre désigne trois fiches dans l’administration. La correction doit viser l’identifiant 17. Sans filtre supplémentaire, la première page contient 17 et la seconde 12. Avec « adaptation », il reste une seule page, qui contient 12.

Le support et la date sont des valeurs conservées. Les résultats d’une recherche, le nombre de pages et les effectifs par support se calculent à partir des fiches qui satisfont le filtre. Les enregistrer à la main obligerait à les corriger à chaque publication.

</details>

## 5. Reprendre un écran de l’atelier

Reprenez la collection « À revoir », ou un écran de votre [projet ADB](projet.md) qui permet de ranger des éléments. Pour cet essai, partez d’une collection vide. Écrivez ce que l’on doit voir à sa création, après l’ajout d’un premier élément et après son retrait. Précisez ce que représente chaque ligne à l’écran, ce qui doit être mémorisé et quelle action change le résultat. Appliquez votre dictionnaire aux trois états. Si une demande reste ambiguë, consignez la question à poser.

**À garder pour la séance 9.** Le dictionnaire, les règles illustrées par des cas autorisés et refusés et les résultats attendus sur les écrans. On pourra juger le dessin du modèle en lui soumettant exactement les mêmes demandes.
