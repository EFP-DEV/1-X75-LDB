# Séance 5 — Numéroter le carnet et reprendre les mises à jour

Dans phpMyAdmin, ouvrez votre table personnelle de 23 membres. Remplacez `prenom_personne` dans chaque requête par son nom. Si vous devez reconstituer le carnet, utilisez la [structure à sept colonnes](../preparation/session_04_carnet.sql), puis chargez le [lot des 23 membres](../preparation/session_04_23_fiches.sql) une fois dans votre table vide. Conservez vos requêtes dans `session_05.sql`.

## Donner un numéro aux fiches

Dans l’onglet **SQL**, ajoutez la colonne au carnet existant. Cette opération se fait une seule fois.

```sql
ALTER TABLE prenom_personne
    ADD COLUMN id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    ADD PRIMARY KEY (id);
```

Ouvrez l’onglet **Structure** ou exécutez `SHOW CREATE TABLE prenom_personne;`. Retrouvez les deux déclarations. Laquelle indique à MySQL comment attribuer le prochain numéro ? Laquelle désigne la colonne qui identifie chaque fiche ?

Inscrivez un membre qui vient d’adhérer, puis consultez le carnet.

```sql
INSERT INTO prenom_personne (nom_complet, ville)
VALUES ('Samira Diallo', 'Mons');

SELECT id, nom_complet, ville, telephone, langue_parlee
FROM prenom_personne
ORDER BY id;
```

Vous devez retrouver les 23 fiches d’origine et celle de Samira. Quel numéro a-t-elle reçu ? Relevez les numéros réellement affichés pour **Camille Laurent de Liège**, **Camille Laurent de Namur** et **Noé Simon**. Notez leur téléphone et leur langue avant les mises à jour.

## Modifier une seule fiche

Camille de Liège communique son nouveau téléphone, le `0000 00 05 01`. Dans le modèle ci-dessous, remplacez `<numero_liege>` par l’entier lu sur sa fiche. Exécutez d’abord le `SELECT`. Vérifiez le nom et la ville sur l’unique ligne obtenue avant d’exécuter l’`UPDATE`.

```sql
SELECT id, nom_complet, ville, telephone
FROM prenom_personne
WHERE id = <numero_liege>;

UPDATE prenom_personne
SET telephone = '0000 00 05 01'
WHERE id = <numero_liege>;
```

Relisez les deux fiches avec `WHERE nom_complet = 'Camille Laurent'`. À côté de chaque numéro de membre, notez le téléphone avant et après. Quelle fiche votre identifiant a-t-il permis de modifier ?

## Modifier un groupe choisi à l’accueil

Camille **de Liège** et **Noé Simon** demandent tous deux que leur langue soit corrigée en **néerlandais**. Camille de Namur parle toujours français. Ces trois membres vous permettent de vérifier exactement qui a été concerné.

1. Écrivez un `SELECT` qui affiche le numéro, le nom, la ville et la langue des deux demandeurs. Utilisez `WHERE id IN (<numero_liege>, <numero_noe>)` en remplaçant les deux repères par leurs entiers. `IN` retient chaque ligne dont le numéro figure dans la liste.
2. Après avoir reconnu les deux personnes, écrivez un seul `UPDATE` avec le même `WHERE`. Comparez le nombre de lignes modifiées indiqué par phpMyAdmin avec votre prévision.
3. Relisez les trois fiches en ajoutant le numéro de Camille de Namur à la liste du `SELECT`. Quelles langues lisez-vous pour ces trois numéros ? Expliquez pourquoi une recherche sur le nom de Camille ou sur l’adresse partagée `atelier@mail.com` aurait sélectionné un autre groupe.

Pour la relève, joignez à vos requêtes les trois numéros de membre et les valeurs observées avant et après. Votre collègue doit pouvoir retrouver les mêmes fiches si l’un des membres change de nom, de ville ou de téléphone.
