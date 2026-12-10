# Séance 10 — Construire et exploiter le catalogue

## 1. Reconstruire la base à partir du modèle

La rédaction reprend le catalogue sur une base vide. Elle doit pouvoir publier le programme de *La Cantatrice chauve*, conserver son livret en brouillon et retirer un tag sans perdre le document. Quels champs et quelles clés du [MLD du catalogue préparé en séance 9](session_09.md#repère-pour-la-séance-10) rendent ces trois opérations possibles ?

Dans phpMyAdmin, sélectionnez **une nouvelle base d’exercice vide**. Si les comptes de la classe ne peuvent pas créer de bases, utilisez une base de travail provisionnée pour cette manipulation. La base déjà remplie en séance 7 reste un point de comparaison. `SELECT DATABASE(), VERSION();` affiche la base active et la version du serveur. Le script fourni cible **MySQL à partir de 8.0.16**, avec InnoDB et des contraintes `CHECK` appliquées.

**Écrire une table.** Dans une copie du [script de structure](exo/catalogue_structure.sql), remplacez la définition de `fiche_tag` par la vôtre. Une ligne associe une fiche à un tag. Une seconde insertion du même couple doit être refusée. La suppression d’une fiche ou d’un tag doit retirer ses liens. Le canevas donne la syntaxe. Remplacez les points de suspension avant l’import.

```sql
CREATE TABLE fiche_tag (
    ref_fiche INT UNSIGNED NOT NULL,
    ref_tag INT UNSIGNED NOT NULL,
    PRIMARY KEY (...),
    FOREIGN KEY (ref_fiche) REFERENCES ... (...) ON DELETE ...,
    FOREIGN KEY (ref_tag) REFERENCES ... (...) ON DELETE ...
) ENGINE = InnoDB;
```

`NOT NULL` rend chaque référence obligatoire. `PRIMARY KEY` indique comment reconnaître un lien déjà enregistré. Après `REFERENCES`, indiquez la table et la colonne où doit exister le numéro. `ON DELETE CASCADE` efface les liens concernés lors de la suppression de leur fiche ou de leur tag. Ailleurs dans le schéma, `ON DELETE RESTRICT` refuse de supprimer un utilisateur encore référencé. Comparez votre définition au script, puis importez votre copie complète. Les tables référencées sont créées avant leurs liens.

```sql
SHOW CREATE TABLE fiche_tag;
SHOW CREATE TABLE fiche;
```

Où lit-on la règle sur le couple ? Quelle déclaration empêche de publier sans date ? Importez ensuite le [jeu de données](exo/catalogue_donnees.sql), une fois, dans les tables vides. Si un import de structure s’est interrompu, relevez la première erreur et regardez quelles tables existent déjà avant de reprendre. Pour repartir de zéro, choisissez une autre base vide.

| Contrôle sur le lot initial | Résultat attendu |
|---|---|
| Nombre de comptes et de fiches | 3 comptes, 8 fiches dont 6 publiées |
| Nombre de tags et de liens fiche–tag | 4 tags, 10 liens |
| Nombre de collections et de liens collection–fiche | 3 collections, 3 liens |
| Lecture de la fiche 12 | programme de *La Cantatrice chauve*, responsable Nora, tags « théâtre » et « adaptation » |

Retrouvez ces résultats avec `COUNT(*)` et les jointures de la séance 7. Une base peut contenir le bon nombre de lignes alors qu’une fiche est rattachée au mauvais responsable. Quel contrôle du tableau permet de voir ce problème ?

**La base applique-t-elle les règles écrites ?** Sur la copie d’exercice, essayez séparément `INSERT INTO fiche_tag (ref_fiche, ref_tag) VALUES (12, 1);` puis la même instruction avec le couple `(12, 99)`. Les deux insertions doivent être refusées pour des raisons différentes. Notez le nom de la clé indiqué par chaque erreur et vérifiez que la fiche 12 porte toujours ses deux tags. Pour comprendre pourquoi la version du serveur compte aussi, retrouvez dans les notes de version de MySQL celle qui a introduit la vérification des contraintes `CHECK`. Notez la référence avec votre version et le nom de la contrainte de publication. [Notes de version de MySQL 8.0.16](https://dev.mysql.com/doc/relnotes/mysql/8.0/en/news-8-0-16.html)

## 2. Suivre une fiche depuis le formulaire d’administration

Nora enregistre une nouvelle notice provisoire. Avant de la publier, où doit-elle pouvoir la retrouver ? Que verra le public au même instant ? Notez les deux nombres de départ, huit fiches à l’administration et six sur le site.

Le bloc suivant fait parcourir à une fiche les étapes du **CRUD**. Repérez les lectures qui suivent sa création et sa publication. Prévoyez le statut, la date et le nombre de fiches publiques dans les deux cas. Dans phpMyAdmin, envoyez le bloc **en une seule fois**. `LAST_INSERT_ID()` donne le numéro créé sur cette connexion. `@nouvelle_fiche` le conserve pendant l’exercice.

```sql
START TRANSACTION;

INSERT INTO fiche (titre, description, support, ref_utilisateur)
VALUES ('Notice provisoire', 'Affiche reçue par la rédaction.', 'affiche', 1);
SET @nouvelle_fiche = LAST_INSERT_ID();

SELECT id, titre, statut, date_publication FROM fiche WHERE id = @nouvelle_fiche;
SELECT COUNT(*) AS visibles FROM fiche WHERE statut = 'publie';

UPDATE fiche
SET titre = 'Affiche de la saison', statut = 'publie', date_publication = '2026-11-23'
WHERE id = @nouvelle_fiche;
INSERT INTO fiche_tag (ref_fiche, ref_tag) VALUES (@nouvelle_fiche, 3);

SELECT id, titre, statut, date_publication FROM fiche WHERE id = @nouvelle_fiche;
SELECT COUNT(*) AS visibles FROM fiche WHERE statut = 'publie';

DELETE FROM fiche WHERE id = @nouvelle_fiche;
SELECT COUNT(*) AS liens_restants FROM fiche_tag WHERE ref_fiche = @nouvelle_fiche;
ROLLBACK;
```

<details>
<summary>Vérifier le cycle et la portée des opérations</summary>

Dès l’`INSERT`, la notice existe pour l’administration. Son statut par défaut est `brouillon`, sa date vaut `NULL` et le public voit toujours six fiches. L’`UPDATE` renseigne ensemble le statut et la date. La septième fiche publique est maintenant visible depuis la connexion de l’exercice. La suppression par identifiant retire la notice et son lien au tag. Le tag « cinéma » existe encore. `ROLLBACK` annule les écritures de cette transaction. Une valeur d’identifiant attribuée peut rester inutilisée.

</details>

**À écrire pour l’administration.** La collection « À découvrir » est vide. Sami y ajoute le livre *Don Quichotte*, consulte son contenu, puis retire le livre de cette collection. Retrouvez d’abord les deux identifiants. Écrivez l’ajout, la lecture et le retrait dans une transaction qui se termine par `ROLLBACK`. La quantité à vérifier passe de zéro à un, puis à zéro. Le livre et la collection doivent toujours être consultables. Quelle table est visée par le `DELETE` ?

**À écrire pour le site.** Un visiteur ouvre le détail de la fiche 35 par son numéro. Affichez son titre, sa description et son responsable. Demandez ensuite ses tags par une deuxième requête. Refaites la lecture pour la fiche 13. Quel filtre faut-il aussi mettre sur une page de détail accessible directement par son URL ?

<details>
<summary>Vérifier le retrait et la lecture publique</summary>

Le retrait vise le couple `ref_collection = 3 AND ref_fiche = 24` dans `collection_fiche`. La collection 3 et la fiche 24 restent présentes. Pour le détail public, `WHERE f.id = 35 AND f.statut = 'publie'` conserve *Parasite*, même sans tag. La requête des tags peut renvoyer zéro ligne. La même lecture pour `13` doit renvoyer zéro fiche et aucun tag public. L’application peut charger les tags après avoir trouvé la fiche visible.

</details>

Pour enregistrer réellement une fiche et ses tags, l’application valide l’ensemble avec `COMMIT` quand toutes les écritures réussissent et appelle `ROLLBACK` en cas d’erreur. Sinon, un formulaire rejeté peut laisser une fiche partiellement enregistrée. Dans l’application, le serveur vérifie aussi que la personne a le droit de modifier la fiche demandée.

## 3. Faire coïncider recherche, total et pages

Un visiteur tape « Cantatrice ». L’administration trouve trois notices portant ce titre. Quels sont les numéros que le public devrait voir ? Puis il tape « Pradinas ». Le nom du metteur en scène se trouve uniquement dans la description de la fiche 12. Écrivez une recherche qui couvre les deux emplacements.

```sql
SELECT id, titre, support
FROM fiche
WHERE statut = 'publie'
  AND (titre LIKE '%Cantatrice%' OR description LIKE '%Cantatrice%')
ORDER BY date_publication DESC, id DESC
LIMIT 2 OFFSET 0;
```

Les deux `%` autorisent du texte avant et après le terme. Les parenthèses font porter la règle de publication sur les deux emplacements. Remplacez le terme par `Lagarce`, qui n’apparaît que dans la description du brouillon 13. Prévoyez le résultat. Puis enlevez les parenthèses dans cette requête de lecture et comparez. Quelle condition a cessé de protéger le deuxième emplacement ?

**L’affichage indique « 2 résultats ».** Une page de deux lignes est-elle une preuve que le total vaut deux ? Écrivez la requête du total en comptant les fiches avec les mêmes filtres, avant `LIMIT` et `OFFSET`. Sur le même lot, vérifiez successivement ces trois écrans.

| Saisie | Total public | Numéros attendus, deux fiches par page |
|---|---:|---|
| Cantatrice | 2 | 17, 12 sur la première page |
| Pradinas | 1 | 12 |
| Champ vide, tous les supports | 6 | 35 et 33, puis 24 et 17, puis 14 et 12 |

Quand un filtre change, le site repart de la première page. Une recherche sans résultat affiche un total de zéro et aucune fiche. Pour des résultats stables tant que les données restent identiques, les deux requêtes partagent les mêmes filtres et la liste départage les dates égales avec `id`. La dernière page peut être incomplète.

## 4. Afficher les choix possibles à côté des résultats

Pour « Cantatrice », le visiteur veut choisir entre **billet** et **programme**. À côté de chaque support, il veut le nombre de fiches qu’il obtiendrait en le choisissant. Ce choix accompagné d’un comptage est une **facette de recherche**. Repartez de la requête précédente. Enlevez le découpage en pages, gardez le texte et regroupez par support. Les compteurs doivent annoncer un billet et un programme.

Le visiteur choisit maintenant **programme**. La liste ne contient plus que la fiche 12. Faut-il faire disparaître le choix « billet » ? Pour cet écran, on peut remplacer le support choisi d’un clic. Le compteur de chaque support doit donc conserver le texte et laisser varier le support. La même règle vaut pour la facette des tags. Cet écran accepte **un support et un tag à la fois**. Si les deux sont choisis, une fiche doit satisfaire les deux critères. Les options à zéro sont omises.

**Ajouter un tag comme filtre.** Retrouvez les numéros associés au tag « théâtre » dans `fiche_tag`. Dans le carnet de la séance 5, `WHERE id IN (12, 19)` sélectionnait deux fiches par leur numéro. Ici la petite requête fournit la liste.

```sql
SELECT f.id, f.titre
FROM fiche AS f
WHERE f.statut = 'publie'
  AND f.id IN (SELECT ref_fiche FROM fiche_tag WHERE ref_tag = 1)
ORDER BY f.date_publication DESC, f.id DESC;
```

Quels sont les trois numéros publics ? Comparez-les aux résultats d’une recherche du mot « théâtre » dans le titre ou la description. Le programme 14 porte le tag « théâtre », mais sa description indique seulement « Première page du programme du TNP. ». Dans quelle liste doit-il apparaître ? La fiche 35, sans aucun tag, doit aussi réapparaître quand on enlève le filtre. Une jointure obligatoire avec `fiche_tag` dès l’ouverture du catalogue l’aurait éliminée.

**Reconstituer l’écran.** Avec le texte « Cantatrice », le support « programme » et le tag « théâtre », écrivez ou adaptez quatre requêtes. Le tableau précise quelles conditions garder. La visibilité publique reste obligatoire dans les quatre cas.

| Information à afficher | Critères du visiteur à conserver | Résultat de contrôle |
|---|---|---|
| Liste, deux fiches par page | Texte, support et tag | 12 |
| Total avant pagination | Texte, support et tag | 1 |
| Supports proposés | Texte et tag | billet 1, programme 1 |
| Tags proposés | Texte et support | adaptation 1, théâtre 1 |

Dans le dernier résultat, la somme des deux compteurs vaut deux pour une seule fiche. Retrouvez les deux liens de la fiche 12 qui expliquent ce résultat. **Un compteur de tag compte une fiche une fois pour ce tag**. Une même fiche peut contribuer à plusieurs compteurs.

<details>
<summary>Comparer avec les quatre requêtes de référence</summary>

Le [fichier de recherche du catalogue](exo/catalogue_recherche.sql) contient les quatre requêtes pour le lot initial. Envoyez-le en un bloc dans l’onglet SQL. Les trois valeurs en tête représentent le formulaire. `NULL` désactive un choix de facette et la chaîne vide désactive le critère de texte. Les caractères `%` et `_` saisis sont traités comme des caractères ordinaires. Le fichier ajoute lui-même les deux `%` nécessaires à la recherche « contient ».

Effacez le texte et les deux filtres. Les supports totalisent six fiches publiques. Les tags comptent trois fiches pour « théâtre », trois pour « adaptation », une pour « cinéma » et une pour « littérature ». Retrouvez *Parasite* dans la liste et expliquez son absence dans ces quatre compteurs. Essayez ensuite un support sans résultat pour le texte choisi. Une facette peut encore proposer un autre choix alors que la liste est vide.

</details>

**Du formulaire aux paramètres.** Une saisie comme `L’artiste` ou `l'affiche` doit pouvoir passer telle quelle. L’application prépare la requête avec des paramètres, puis transmet les valeurs séparément. Exemple pour le bouton « Ouvrir la fiche », à partir de la connexion PDO `$pdo` de l’application et de l’identifiant entier validé `$id`.

```php
$requete = $pdo->prepare(
    "SELECT id, titre, description FROM fiche WHERE id = ? AND statut = 'publie'"
);
$requete->execute([$id]);
$fiche = $requete->fetch(PDO::FETCH_ASSOC);
```

Pour la recherche, l’application prépare le motif et lie sa valeur à chacun des deux emplacements `LIKE ?`. Elle valide la taille et le numéro de page, calcule le décalage et lie les paramètres de pagination comme des entiers. Une colonne de tri se choisit parmi les tris prévus par l’application. Garder la construction des conditions communes au même endroit évite qu’un changement du formulaire fasse diverger la liste et le total. [Requêtes préparées avec PDO](https://www.php.net/manual/fr/pdo.prepare.php)

## 5. Transmettre une base que l’on sait reprendre

La rédaction veut retrouver son travail après la perte de sa base. Un script de création décrit six tables vides. Le jeu initial reproduit les huit exemples. Que faut-il conserver pour retrouver également **les changements effectués depuis l’import** ?

1. Dans la base de travail, ajoutez un tag de contrôle au libellé disponible, par exemple « reprise du catalogue ». Notez son identifiant et l’un des liens existants de la fiche 12.
2. Dans **Exporter**, choisissez les six tables du catalogue, le format SQL, la structure et les données. Pour cette restauration vers une autre base, exportez sans instruction `CREATE DATABASE` ni `USE` pointant vers la base d’origine. Conservez le fichier daté.
3. Sélectionnez une **autre base vide**, puis importez cet export. Comparez le tag de contrôle, le lien et le résultat d’une page de recherche dans les deux bases. Relisez une clé étrangère avec `SHOW CREATE TABLE`. Un simple comptage ne montrerait pas la perte d’une contrainte.
4. Si le serveur de classe ne fournit pas de seconde base, réalisez l’export et préparez ces comparaisons. Notez « restauration à réaliser en atelier ADB » jusqu’à ce qu’une copie ait effectivement été restaurée. [Import et export dans phpMyAdmin](https://docs.phpmyadmin.net/en/latest/import_export.html)

**Que deviennent les numéros à l’import ?** Reprenez sur papier le carnet de la séance 5. Dans une table de clients neuve, avec un compteur qui commence à 1 et avance de 1, on importe explicitement le client `9000`. Son adresse porte `ref_customer = 9000`. Quel numéro MySQL donnera-t-il au client inscrit juste après ? Quel client retrouvera-t-on en relisant l’adresse restaurée ?

Imaginez maintenant que vous réunissiez deux carnets. Dans le carnet A, le numéro `9000` appartient à Camille de Liège. Dans le carnet B, il appartient à Camille de Namur. Liège conserve le `9000` dans le carnet commun et Namur y reçoit le `9001`. Écrivez la correspondance pour chaque carnet, puis indiquez la valeur de `ref_customer` à importer pour l’adresse de chacune.

<details>
<summary>Vérifier la restauration et la fusion</summary>

Dans la table neuve, l’import du `9000` fait avancer le compteur. Le prochain client reçoit `9001`. Lors de la restauration, on conserve le `9000` du client et le `9000` enregistré sur son adresse. Une fois votre copie du catalogue restaurée, vérifiez de la même façon que le lien relevé pour la fiche 12 mène toujours au même libellé de tag. [Valeurs explicites d’une colonne AUTO_INCREMENT](https://dev.mysql.com/doc/refman/8.4/en/example-auto-increment.html)

Pour la fusion, on note « carnet A, client 9000 → client 9000 » et « carnet B, client 9000 → client 9001 ». On reporte la référence correspondante sur chaque adresse selon son carnet d’origine. Conserver `9000` sur l’adresse du carnet B la rattacherait à Camille de Liège, une cliente qui existe aussi dans la base fusionnée.

</details>

Le dossier pour l’atelier réunit le modèle, le dictionnaire, le script de structure, le jeu de départ, les requêtes publiques et administratives, ainsi qu’une courte notice. La notice indique l’ordre d’importation, la version du serveur, le sens d’une ligne dans les tables de liens et deux résultats qui permettent de reconnaître une reprise correcte. Distinguez le jeu initial de votre sauvegarde datée.

**Reprendre la recherche pour un blog.** Une rédaction veut chercher un mot dans le titre ou le corps de ses articles publiés, filtrer par tag et afficher deux articles par page. Reprenez la requête du catalogue. Sur votre modèle, indiquez où sont conservés le texte de l’article, sa date et son responsable. Adaptez la liste et le total. Pour les vérifier, choisissez deux articles contenant le même mot, l’un publié, l’autre en brouillon. Quel écran pourra retrouver les deux ? Ce travail peut aussi servir de requête de départ pour votre projet ADB.

**Pourquoi une clé aide aussi à retrouver une fiche.** Consultez `SHOW INDEX FROM fiche;`. L’entrée `PRIMARY` indique un **index** sur `id`. Le serveur dispose d’une structure de recherche pour retrouver la ligne demandée par sa clé. Entretenir un index prend de la place et du travail lors des écritures. La [séance 11](session_11.md) permet d’observer le choix du serveur sur la requête de pagination.

Le compte de connexion de l’application et le compte de l’utilisateur Nora ont deux rôles distincts. Le premier reçoit du serveur les droits nécessaires aux requêtes. Le second permet à l’application de savoir quelles notices Nora peut gérer. Pour l’installation, les droits et la connexion distante sur l’environnement mis à disposition en ADB, la [fiche d’exploitation](exo/adb_exploitation.md) indique les opérations à réaliser et les observations à consigner.
