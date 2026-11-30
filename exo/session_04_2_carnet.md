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

Conservez vos requêtes dans `session_04.sql` au fur et à mesure. phpMyAdmin garde les changements entre deux exécutions. Dans l’onglet SQL, exécutez seulement l’instruction sur laquelle vous travaillez.

### Charger les 23 fiches de l’association

Ouvrez le fichier des 23 fiches. Copiez son `INSERT` dans l’onglet SQL, remplacez `personne_matricule` par le nom de votre table et exécutez l’insertion une seule fois. [Lot des 23 membres](../preparation/session_04_23_fiches.sql)

```sql
SELECT COUNT(*) AS nombre_de_membres
FROM personne_matricule;
```

Vous devez lire **23** avant de commencer la permanence.

## Répondre aux demandes de l’accueil

### Cinq recherches avec l’enseignant

Exécutez chaque recherche séparément. Pour chacune, relevez les colonnes affichées et le nombre de lignes obtenues.

**1. Consulter toutes les fiches.**

```sql
SELECT *
FROM personne_matricule;
```

**2. Préparer l’annuaire téléphonique de l’accueil.**

```sql
SELECT nom_complet, ville, telephone
FROM personne_matricule;
```

**3. Retrouver les coordonnées associées à un e-mail reçu.**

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

Entre les recherches 1 et 2, qu’est-ce qui change à l’écran ? Entre les recherches 4 et 5, qui figure encore sur la liste ?

### Deux recherches à écrire vous-même

Écrivez vous-même les deux `SELECT` et gardez leurs résultats.

1. « À qui souhaitons-nous un bon anniversaire aujourd’hui ? J’ai besoin du nom et de la date de naissance. » Les dates s’affichent au format `AAAA-MM-JJ`. Utilisez `LIKE` avec un motif qui se termine par le mois et le jour de la séance. Le caractère `%` représente l’année dans ce motif.
2. « Pour la Fête de la musique, nous invitons par courrier tous les membres qui habitent à Liège. Peux-tu préparer les étiquettes pour les enveloppes ? Il me faut le nom et l’adresse postale de chaque destinataire. »

Avant de traiter les messages, gardez une copie de l’annuaire téléphonique, des étiquettes de Liège et des coordonnées associées à `lina@mail.com`. Conservez aussi les trois `SELECT` qui ont produit ces résultats.

[Poursuivre avec la fiche 3](session_04_3_permanence.md)
