# Séance 4 · Fiche 2 — Préparer le carnet de l’association

Vous tenez le carnet de contacts d’une association culturelle. Chaque ligne correspond à un membre. L’accueil utilise `ville` pour organiser les activités locales et `adresse_contact` pour imprimer les enveloppes.

## Créer et remplir votre carnet

### Saisir, modifier et supprimer deux fiches provisoires

Ouvrez la base de la classe et choisissez l’onglet **SQL**. Tout le monde utilise le même compte. Choisissez un nom de table libre qui contient votre matricule, par exemple `personne_12345`. Dans toutes les requêtes, remplacez `personne_matricule` par ce nom. [Ouvrir phpMyAdmin](https://db.lareponse.net/phpmyadmin/)

```sql
CREATE TABLE personne_matricule (
    nom_complet VARCHAR(200) NOT NULL,
    date_naissance DATE,
    email VARCHAR(254),
    telephone VARCHAR(40),
    ville VARCHAR(100),
    adresse_contact VARCHAR(350),
    langue_parlee VARCHAR(60)
);
```

L’accueil vous donne deux fiches provisoires. Exécutez cet `INSERT` pour saisir la première.

```sql
INSERT INTO personne_matricule (nom_complet, email, telephone, ville)
VALUES ('Alice Martin', 'alice@mail.com', '0000 00 00 01', 'Namur');
```

1. Saisissez la fiche de **Sami Diallo** sur le même modèle. Il habite à Liège, son e-mail est `sami@mail.com` et son téléphone est le `0000 00 00 02`. Affichez vos deux fiches avec `SELECT * FROM personne_matricule;`.
2. Alice rappelle pour donner son nouveau numéro, le `0000 00 00 03`. Écrivez un `UPDATE` en ciblant sa fiche avec `WHERE nom_complet = 'Alice Martin'`. Relancez le même `SELECT` et lisez les deux numéros.
3. Les deux fiches provisoires peuvent être retirées. Supprimez celle d’Alice, puis celle de Sami, avec un `DELETE` ciblé pour chacune. Relancez le `SELECT` pour vérifier que votre carnet est vide.

### Charger les 23 fiches de l’association

Ouvrez le fichier des 23 fiches. Copiez son `INSERT` dans l’onglet SQL, remplacez `personne_matricule` par le nom de votre table et exécutez l’insertion une seule fois. [Lot des 23 membres](../preparation/session_04_23_fiches.sql)

```sql
SELECT COUNT(*) AS nombre_de_membres
FROM personne_matricule;
```

Avant de commencer les recherches, vérifiez que la colonne `nombre_de_membres` du résultat contient **23**.

## Répondre aux demandes de l’accueil

### Cinq recherches avec l’enseignant

Exécutez chaque recherche séparément. Pour chacune, relevez les colonnes affichées et le nombre de lignes obtenues. Pour les recherches **Annuaire téléphonique** et **Recherche par e-mail**, gardez aussi une copie du tableau au moment où il s’affiche.

**1. Consulter toutes les fiches.**

```sql
SELECT *
FROM personne_matricule;
```

**2. Annuaire téléphonique**

```sql
SELECT nom_complet, ville, telephone
FROM personne_matricule;
```

**3. Recherche par e-mail**

L’accueil a reçu un message de `lina@mail.com`. Quelles coordonnées retrouve-t-on avec cette adresse ?

```sql
SELECT nom_complet, ville, telephone
FROM personne_matricule
WHERE email = 'lina@mail.com';
```

**4. Préparer la liste d’appels pour une activité à Liège.**

```sql
SELECT nom_complet, telephone
FROM personne_matricule
WHERE ville = 'Liège';
```

**5. À Liège, qui peut-on appeler pour une lecture en français ?**

```sql
SELECT nom_complet, telephone
FROM personne_matricule
WHERE ville = 'Liège' AND langue_parlee = 'français';
```

- **Recherches 1 et 2.** Quelles colonnes voyez-vous dans chaque résultat ? Combien de lignes obtenez-vous dans chacun ?
- **Recherches 4 et 5.** Qui figure encore sur la liste quand vous passez de la recherche 4 à la recherche 5 ?

### Deux recherches à écrire vous-même

Écrivez vous-même les deux `SELECT` et gardez leurs résultats.

1. **Anniversaires du jour.** « À qui souhaitons-nous un bon anniversaire aujourd’hui ? J’ai besoin du nom et de la date de naissance. » Les dates s’affichent au format `AAAA-MM-JJ`. Utilisez `LIKE` avec un motif qui se termine par le mois et le jour de la séance. Le caractère `%` représente l’année dans ce motif.
2. **Étiquettes de Liège.** « Pour la Fête de la musique, nous invitons par courrier tous les membres qui habitent à Liège. Peux-tu préparer les étiquettes pour les enveloppes ? Il me faut le nom et l’adresse postale de chaque destinataire. »

Les trois recherches **Annuaire téléphonique**, **Étiquettes de Liège** et **Recherche par e-mail** serviront à la relève. Avant de traiter les messages, vérifiez que vous avez conservé deux éléments pour chacune.

- Le `SELECT` dans le fichier `session_04.sql`.
- Une copie du tableau affiché avant les modifications.

[Poursuivre avec la fiche 3](session_04_3_permanence.md)
