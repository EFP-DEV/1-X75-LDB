# Séance 4 · Fiche 1 — Comparer les fiches par profil

## Inscrire Camille dans la table de 68 colonnes

- Dans le fichier `session_04.sql`, conservez vos requêtes dans l’ordre.
- Dans l’onglet **SQL** de phpMyAdmin, exécutez seulement la requête en cours. La base conserve les modifications d’une exécution à l’autre.

Ouvrez la base de la classe. Dans chaque requête, remplacez `matricule` par votre matricule. Par exemple, avec le matricule `12345`, la première table s’appelle `personne_complete_12345`. Créez votre table avec le code ci-dessous. [Ouvrir phpMyAdmin](https://db.lareponse.net/phpmyadmin/)

<details>
<summary>SQL complet de la table <code>personne_complete</code> (68 colonnes)</summary>

```sql
CREATE TABLE personne_complete_matricule (
    -- Identité
    nom VARCHAR(100),
    prenom VARCHAR(100),
    nom_complet VARCHAR(200) NOT NULL,
    date_naissance DATE,
    nationalite VARCHAR(3),

    -- Ex. 1 et 2 — Biographie de l’acteur ou de l’auteur
    biographie TEXT,

    -- Ex. 1 — Cinéma
    titre_film VARCHAR(200),
    role_interprete_dans_le_film VARCHAR(150),
    interprete_de_la_personne VARCHAR(150),
    recompenses VARCHAR(300),
    taille_cm SMALLINT UNSIGNED,
    annee_debut_carriere SMALLINT UNSIGNED,
    filmographie TEXT,
    popularite INT UNSIGNED,

    -- Ex. 2 — Librairie
    bibliographie TEXT,
    pseudonyme VARCHAR(150),
    langue_parlee VARCHAR(60),

    -- Ex. 3 — Blog
    titre_article VARCHAR(250),
    role_editorial_sur_l_article VARCHAR(150),
    fonction_editeur VARCHAR(30),
    niveau_autorisation VARCHAR(100),

    -- Ex. 6 — Commerce, commande
    role_dans_la_commande VARCHAR(100),
    methode_paiement VARCHAR(15),

    -- Ex. 6, 7 et 8 — Coordonnées de la personne
    telephone VARCHAR(40),
    email VARCHAR(254),

    -- Ex. 6 — Commerce, domicile
    adresse_domicile_rue VARCHAR(200),
    adresse_domicile_code_postal VARCHAR(20),
    adresse_domicile_ville VARCHAR(100),
    adresse_domicile_pays VARCHAR(3),
    adresse_domicile_telephone VARCHAR(40),
    adresse_domicile_memo TEXT,

    -- Livraison 1
    adresse_livraison_1_rue VARCHAR(200),
    adresse_livraison_1_code_postal VARCHAR(20),
    adresse_livraison_1_ville VARCHAR(100),
    adresse_livraison_1_pays VARCHAR(3),
    adresse_livraison_1_telephone VARCHAR(40),
    adresse_livraison_1_memo TEXT,

    -- Livraison 2
    adresse_livraison_2_rue VARCHAR(200),
    adresse_livraison_2_code_postal VARCHAR(20),
    adresse_livraison_2_ville VARCHAR(100),
    adresse_livraison_2_pays VARCHAR(3),
    adresse_livraison_2_telephone VARCHAR(40),
    adresse_livraison_2_memo TEXT,

    -- Facturation
    adresse_facturation_rue VARCHAR(200),
    adresse_facturation_code_postal VARCHAR(20),
    adresse_facturation_ville VARCHAR(100),
    adresse_facturation_pays VARCHAR(3),
    adresse_facturation_telephone VARCHAR(40),
    adresse_facturation_memo TEXT,

    -- Adresse professionnelle
    adresse_professionnelle_rue VARCHAR(200),
    adresse_professionnelle_code_postal VARCHAR(20),
    adresse_professionnelle_ville VARCHAR(100),
    adresse_professionnelle_pays VARCHAR(3),
    adresse_professionnelle_telephone VARCHAR(40),
    adresse_professionnelle_memo TEXT,

    -- Adresse de contact saisie en un seul champ
    adresse_contact VARCHAR(350),
    adresse_contact_telephone VARCHAR(40),
    adresse_contact_memo TEXT,

    -- Ex. 7 — Hôpital, médecin
    numero_inami VARCHAR(20),
    specialite_medecin VARCHAR(100),
    fonction_medecin VARCHAR(100),
    debut_disponibilite DATETIME,
    fin_disponibilite DATETIME,

    -- Ex. 7 — Hôpital, patient
    dossier_medical TEXT,
    antecedents TEXT,
    allergies TEXT,
    assurance VARCHAR(150),

    -- Ex. 8 — École
    numero_etudiant VARCHAR(50) UNIQUE
);
```

</details>

### Retrouver le téléphone de Camille

Camille Martin vous donne quatre renseignements pour que l’équipe du film puisse la joindre.

| Nom complet | Titre du film | Téléphone personnel | E-mail |
|---|---|---|---|
| Camille Martin | Le Passage | 0000 00 00 42 | camille@mail.com |

Repérez les quatre colonnes à remplir et notez les intitulés que vous avez dû relire. Écrivez et exécutez votre `INSERT`. L’équipe vous demande ensuite le téléphone de **Camille Martin**. Écrivez un `SELECT` qui le retrouve par son nom complet, puis comparez le numéro obtenu avec celui qu’elle vous a donné.

<details>
<summary>Comparer avec vos requêtes après votre essai</summary>

```sql
INSERT INTO personne_complete_matricule (nom_complet, titre_film, telephone, email)
VALUES ('Camille Martin', 'Le Passage', '0000 00 00 42', 'camille@mail.com');

SELECT telephone
FROM personne_complete_matricule
WHERE nom_complet = 'Camille Martin';
```

Vous avez rempli **4 champs sur 68 (5,9 %)**. Les 64 autres sont vides sur cette fiche.

</details>

1. Sept colonnes contiennent `telephone` dans leur nom. Laquelle correspond au numéro à composer pour joindre Camille directement ?
2. Que donnerait votre `SELECT` si vous aviez saisi son numéro dans `adresse_domicile_telephone` ?
3. Combien d’intitulés avez-vous dû relire ? Calculez la proportion sur les 68 colonnes. Si vous en avez relu trois, cela représente **3 sur 68 (4,4 %)**.

## Inscrire Camille comme actrice et comme éditrice

Camille joue **Inès** dans *Le Passage*. Elle travaille aussi comme éditrice pour une revue de cinéma, où elle assure la **relecture** de l’article « Filmer de nuit ». Elle donne le même téléphone et le même e-mail à l’équipe du film et à la rédaction.

Créez les deux tables ci-dessous en remplaçant `matricule` par votre matricule. Repérez les quatre colonnes communes aux deux tables. Dans quelle colonne inscrirez-vous « Inès » ? Et « relecture » ?

<details>
<summary>Créer les tables des deux profils</summary>

```sql
CREATE TABLE acteur_matricule (
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone VARCHAR(40),
    email VARCHAR(254),

    date_naissance DATE,
    nationalite VARCHAR(3),
    biographie TEXT,
    taille_cm SMALLINT UNSIGNED,
    annee_debut_carriere SMALLINT UNSIGNED,
    filmographie TEXT,
    recompenses VARCHAR(300),
    popularite INT UNSIGNED,

    -- Distribution d’un film
    titre_film VARCHAR(200),
    role_interprete_dans_le_film VARCHAR(150),
    interprete_de_la_personne VARCHAR(150)
);

CREATE TABLE editeur_matricule (
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone VARCHAR(40),
    email VARCHAR(254),

    fonction_editeur VARCHAR(30),
    niveau_autorisation VARCHAR(100),

    -- Intervention sur un article
    titre_article VARCHAR(250),
    role_editorial_sur_l_article VARCHAR(150)
);
```

</details>

Exécutez ces deux `INSERT` sur vos tables et conservez-les dans `session_04.sql`. Quelles sont les quatre valeurs que vous avez saisies deux fois ?

```sql
INSERT INTO acteur_matricule
    (nom, prenom, telephone, email, titre_film, role_interprete_dans_le_film)
VALUES
    ('Martin', 'Camille', '0000 00 00 42', 'camille@mail.com', 'Le Passage', 'Inès');

INSERT INTO editeur_matricule
    (nom, prenom, telephone, email, fonction_editeur, titre_article, role_editorial_sur_l_article)
VALUES
    ('Martin', 'Camille', '0000 00 00 42', 'camille@mail.com', 'Éditrice', 'Filmer de nuit', 'relecture');
```

Vérifiez les deux fiches. Quel personnage l’équipe du film retrouve-t-elle pour Camille ? Quelle tâche la rédaction retrouve-t-elle pour l’article ?

```sql
SELECT titre_film, role_interprete_dans_le_film
FROM acteur_matricule
WHERE nom = 'Martin' AND prenom = 'Camille';

SELECT titre_article, role_editorial_sur_l_article
FROM editeur_matricule
WHERE nom = 'Martin' AND prenom = 'Camille';
```

Comparez ces deux saisies à la première, dans la table de 68 colonnes. Quels champs sont plus faciles à repérer dans chaque profil ? Si le champ `nom` doit accepter 150 caractères, combien de définitions faut-il modifier dans vos deux tables ? Et si les profils de l’école et de la boutique reprennent aussi ce champ ?

## Mettre à jour l’e-mail de Camille

Camille communique sa nouvelle adresse, `camille.martin@mail.com`, pour ses deux activités.

1. Exécutez la mise à jour faite par la rédaction.

   ```sql
   UPDATE editeur_matricule
   SET email = 'camille.martin@mail.com'
   WHERE nom = 'Martin' AND prenom = 'Camille';
   ```

2. Avant d’afficher les résultats, quelle adresse pensez-vous lire sur la fiche de la rédaction ? Sur celle de l’équipe du film ?
3. Exécutez les deux recherches l’une après l’autre. Comparez chaque adresse affichée avec votre prévision.

   ```sql
   SELECT email FROM editeur_matricule WHERE nom = 'Martin' AND prenom = 'Camille';
   SELECT email FROM acteur_matricule WHERE nom = 'Martin' AND prenom = 'Camille';
   ```

4. Quelle équipe écrirait encore à l’ancienne adresse ? Écrivez et exécutez la requête `UPDATE` qui corrige sa fiche. Relancez les deux `SELECT` et vérifiez que chacun renvoie la nouvelle adresse.

Si l’e-mail de Camille était conservé une seule fois dans `personne`, combien de mises à jour aurait-il fallu ?
