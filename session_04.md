# Séance 4 — Structurer et manipuler

## Reprendre la table `personne` de la séance 3

Les huit projets de la séance 2 avaient chacun leurs utilisateurs et leurs besoins. En séance 3, nous avons comparé les champs proposés et nous les avons réunis dans la table `personne` pour pratiquer les quatre opérations du CRUD. 

[Énoncés des huit exercices](exo/session_02.md#3-dessiner-et-décrire-des-tables) · [Correction collective](solution/session_02.md)

### Problème majeur, les champs obligatoires

#### 1. Reference obligatoire

[Source INAMI](https://www.inami.fgov.be/fr/professionnels/professionnels-de-la-sante/medecins/exercice-du-metier/obtenir-votre-numero-inami-comme-medecin)


Vous concevez le formulaire d’inscription de l’hôpital. Si le secrétariat peut cocher « médecin » sur n’importe quelle fiche, il va y avoir des soucis. Une personne est un médecin quand elle se voit attribuer un **numéro INAMI**. Les medecins en ont besoin pour attester des soins remboursables. 

Si vous rendez `numero_inami` obligatoire dans la table `personne`, il faudra aussi fournir un numéro pour inscrire un acteur. Si le champ est facultatif, le cabinet pourra laisser ce numéro vide sur la fiche d’un médecin qui atteste ces soins. 

Cette raison necessite une autre table. Il n'y a pas de solution a une seule table, sauf si c'est la tabe `medecin`.

#### 2. Champs obligatoires

**Les langues parlées** 
- Un patient cherche un médecin qui parle sa langue. Pour l’orienter, l’annuaire doit indiquer au moins une langue parlée par chaque médecin. 
- On demande aussi cette information pour choisir un interprète ou confier un entretien à un rédacteur. 

Dans cet exercice, elle reste facultative pour les acteurs et les étudiants.

---

### Problèmes secondaires

#### 1. Champs vides.
Dans la table de la séance 3, beaucoup de cases restent vides, même dans les colonnes prévues pour de longs textes comme `bibliographie` et `dossier_medical`. Que signifie une case vide dans `bibliographie` ? Sur la fiche d’un auteur, il reste peut-être des livres à saisir. Sur la fiche d’un patient, l’hôpital ne demande pas cette information.


#### 2. Champs ambigus ou multiples.

**Que désigne le champ `role` ou `biographie` ?** Camille joue Nora dans un film et Inès dans un autre. Elle relit aussi un article pour le blog. 
- Dans la distribution d’un film, son rôle est le personnage qu’elle joue. 
- Sur le blog, son rôle est le travail qu’elle fait sur l’article. Si vous écrivez « Nora » ou « relecture » dans la fiche de Camille, comment retrouver le film ou l’article concerné ?


**Précisons de quel rôle il s’agit.** Pour les exercices de la séance 3, on pourrait distinguer trois champs dans `personne`.

- `role_interprete_dans_le_film` — Camille joue Nora.
- `role_editorial_sur_l_article` — Camille assure la relecture de l’article.

Dans l’exercice de commerce, un client peut faire livrer un colis chez lui ou au travail et demander la facture à une autre adresse. Regardez les quatre adresses prévues dans `personne`. Pour chacune, on répète la rue, le code postal, la ville et le pays. Cela fait déjà 16 colonnes. Le groupe de jour a aussi proposé un champ pour saisir une adresse de contact en texte libre.

| Usage de l’adresse | Rue | Code postal | Ville | Code pays ISO 3166-1 alpha-3 (p. ex. `BEL`) |
|---|---|---|---|---|
| Domicile | `adresse_domicile_rue` | `adresse_domicile_code_postal` | `adresse_domicile_ville` | `adresse_domicile_pays` |
| Livraison | `adresse_livraison_rue` | `adresse_livraison_code_postal` | `adresse_livraison_ville` | `adresse_livraison_pays` |
| Facturation | `adresse_facturation_rue` | `adresse_facturation_code_postal` | `adresse_facturation_ville` | `adresse_facturation_pays` |
| Professionnelle | `adresse_professionnelle_rue` | `adresse_professionnelle_code_postal` | `adresse_professionnelle_ville` | `adresse_professionnelle_pays` |

La table ci-dessous reprend les champs proposés par les deux classes en séance 3. Les commentaires SQL indiquent qui a proposé les champs et comment lire certaines valeurs. [Relevé de la classe de jour](session_03.md#relevé-du-groupe-de-jour) · [Relevé de la classe du soir](session_03.md#tableau--personne--construit-en-classe)

<details>
<summary>Afficher le SQL de création de la table <code>personne</code></summary>

```sql
CREATE TABLE personne (
    nom VARCHAR(100),
    prenom VARCHAR(100),
    nom_complet VARCHAR(200) NOT NULL,           -- Identité commune aux huit exercices
    date_naissance DATE,
    nationalite VARCHAR(3),                         -- Code pays ISO 3166-1 alpha-3 (tableau à 23 champs)

    -- Ex. 1 et 2 — Biographie en cinéma et en librairie
    biographie TEXT,                             -- Parcours de l’acteur ou de l’auteur

    -- Ex. 1 — Cinéma, fiche de l’acteur
    titre_film VARCHAR(200),                     -- « film_phare » du tableau à 23 champs
    role_interprete_dans_le_film VARCHAR(150),   -- Personnage joué par l’acteur
    interprete_de_la_personne VARCHAR(150),      -- Acteur qui incarne la personne à l’écran
    recompenses VARCHAR(300),                    -- Prix reçus (deux groupes)
    taille_cm SMALLINT UNSIGNED,                 -- Taille en centimètres (groupe de jour)
    annee_debut_carriere SMALLINT UNSIGNED,      -- Année, par exemple 2014
    filmographie TEXT,                           -- « cinematographie » du groupe de jour
    popularite INT UNSIGNED,                     -- Nombre de votes (tableau à 23 champs)

    -- Ex. 2 — Librairie, fiche de l’auteur
    bibliographie TEXT,                          -- Livres écrits par l’auteur
    pseudonyme VARCHAR(150),                     -- Nom de plume (groupe de jour)

    -- Ex. 3 — Blog, travail de l’éditeur
    titre_article VARCHAR(250),
    role_editorial_sur_l_article VARCHAR(150),   -- Tâche sur cet article
    fonction_editeur VARCHAR(30),                -- Fonction habituelle au sein du média
    niveau_autorisation VARCHAR(100),            -- « niveau_permission » du groupe de jour

    -- Ex. 2 — Librairie, langue de l’auteur
    langue_parlee VARCHAR(60),                   -- Une langue par auteur (groupe de jour)

    -- Ex. 6 — Commerce, commande du client
    role_dans_la_commande VARCHAR(100),          -- Client ou destinataire du colis
    methode_paiement VARCHAR(15),                -- Moyen utilisé par le client (groupe de jour)
    adresse_contact VARCHAR(350),                -- Adresse en un seul champ (groupe de jour)

    -- Ex. 6, 7 et 8 — Coordonnées en commerce, à l’hôpital et à l’école
    telephone VARCHAR(40),                       -- Contact du client, du patient ou de l’étudiant
    email VARCHAR(254),

    -- Ex. 6 — Commerce, adresses du client
    adresse_domicile_rue VARCHAR(200),
    adresse_domicile_code_postal VARCHAR(20),
    adresse_domicile_ville VARCHAR(100),
    adresse_domicile_pays VARCHAR(3),

    adresse_livraison_rue VARCHAR(200),          -- Destination du colis
    adresse_livraison_code_postal VARCHAR(20),
    adresse_livraison_ville VARCHAR(100),
    adresse_livraison_pays VARCHAR(3),

    adresse_facturation_rue VARCHAR(200),        -- Adresse à imprimer sur la facture
    adresse_facturation_code_postal VARCHAR(20),
    adresse_facturation_ville VARCHAR(100),
    adresse_facturation_pays VARCHAR(3),

    adresse_professionnelle_rue VARCHAR(200),    -- Lieu de travail du client
    adresse_professionnelle_code_postal VARCHAR(20),
    adresse_professionnelle_ville VARCHAR(100),
    adresse_professionnelle_pays VARCHAR(3),

    -- Ex. 7 — Hôpital, fiche du médecin
    numero_inami VARCHAR(20),                    -- Identifiant du médecin
    specialite_medecin VARCHAR(100),
    fonction_medecin VARCHAR(100),               -- Par exemple, chef de service
    debut_disponibilite DATETIME,                -- Début du créneau de consultation
    fin_disponibilite DATETIME,

    -- Ex. 7 — Hôpital, dossier du patient
    dossier_medical TEXT,                        -- Dossier du patient
    antecedents TEXT,
    allergies TEXT,
    assurance VARCHAR(150),

    -- Ex. 8 — École, fiche de l’étudiant
    numero_etudiant VARCHAR(50) UNIQUE           -- Numéro unique de la carte d’étudiant
);
```

</details>

### Elephant in the room: 68 colonnes pour une seule fiche

Camille veut enregistrer deux adresses de livraison, et pouvoir laisser un numéro de téléphone et une consigne pour chacune. Chez elle, elle indique « Sonner au deuxième étage ». Pour le bureau, elle précise « Déposer le colis à l’accueil ». Le client demande qu’on prévoie aussi un numéro de téléphone et un mémo pour chacune des autres adresses.

La table passe de **52 à 68 colonnes**. Combien en faut-il pour les adresses ? Pour chacune des cinq adresses structurées, comptez six colonnes (rue, code postal, ville, pays, téléphone et mémo). Ajoutez les trois champs de l’adresse de contact (texte libre, téléphone et mémo). Les adresses occupent donc **33** colonnes.

<details open>
<summary>SQL complet de la table <code>personne_complete</code> (68 colonnes)</summary>

```sql
CREATE TABLE personne_complete (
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

Supposons que Camille ne renseigne que sa première adresse de livraison. Combien de champs restent vides sur sa fiche pour la deuxième adresse ? Un autre client veut en enregistrer une troisième, avec un numéro de téléphone et un mémo. Combien de colonnes faudra-t-il ajouter à la table ?

### Inscrire une étudiante dans la table de 68 colonnes

Vous travaillez au secrétariat de l’école. Nora Diallo vous donne quatre renseignements pour son inscription.

| Nom complet | Numéro d’étudiante | Téléphone personnel | E-mail |
|---|---|---|---|
| Nora Diallo | E-042 | 0000 00 00 42 | nora@mail.com |

Travaillez en binôme. L’un cherche les quatre colonnes à remplir et écrit l’`INSERT`. L’autre chronomètre la recherche des colonnes et note chaque retour sur un champ déjà lu. Enregistrez la fiche. Le secrétariat vous donne ensuite le numéro **E-042**. Comment retrouver le numéro de téléphone de Nora à partir de ce seul renseignement ?

<details>
<summary>Comparer le nombre de champs lus et le nombre de champs remplis</summary>

| Action | Part des champs | Ce que vous faites |
|---|---:|---|
| Lire les intitulés dans l’ordre | 68 sur 68 (100 %) | En partant du haut, vous lisez les 68 intitulés pour arriver à `numero_etudiant`. |
| Repérer les quatre champs à remplir | 4 sur 68 (5,9 %) | Le nom complet est en 3ᵉ position, le téléphone en 24ᵉ, l’e-mail en 25ᵉ et le numéro d’étudiante en 68ᵉ. |
| Choisir le champ du téléphone personnel | 1 sur 7 (14,3 %) | Sept noms de colonnes contiennent `telephone`. Le champ `telephone` seul correspond au numéro personnel. Chacun des six autres correspond à une adresse. |
| Remplir la fiche | 4 sur 68 (5,9 %) | Vous saisissez quatre valeurs. Les 64 autres champs (94,1 %) restent vides sur cette fiche. |
| Retrouver la fiche | 1 sur 68 (1,5 %) | Vous cherchez Nora par son numéro d’étudiante et vous affichez son téléphone. |

```sql
INSERT INTO personne_complete (nom_complet, numero_etudiant, telephone, email)
VALUES ('Nora Diallo', 'E-042', '0000 00 00 42', 'nora@mail.com');

SELECT telephone
FROM personne_complete
WHERE numero_etudiant = 'E-042';
```

Le `SELECT` doit renvoyer une seule ligne avec le numéro `0000 00 00 42`. Si vous aviez saisi ce numéro dans `adresse_domicile_telephone` en laissant `telephone` vide, la base aurait accepté la fiche. Le même `SELECT` aurait alors renvoyé `NULL`.

Combien de champs différents avez-vous dû relire ? Calculez la proportion sur les 68 colonnes. Si vous en avez relu trois, cela représente **3 sur 68 (4,4 %)**. Comparez vos résultats et vos temps de recherche avec ceux d’un autre binôme. Quels noms de colonnes vous ont fait hésiter ?

</details>

### Inscrire Nora comme apprenante et comme cliente

Nora Diallo s’inscrit à l’école et passe une commande à la boutique. Dans `apprenant`, une ligne représente une personne inscrite à l’école. Dans `client`, une ligne représente une personne qui achète à la boutique. Les deux demandent à Nora son nom, son prénom, son téléphone et son e-mail. L’école demande aussi son numéro d’étudiante et la boutique son adresse de facturation.

La classe partage la même base. Dans chaque requête, ajoutez votre suffixe personnel aux noms des tables `apprenant` et `client`.

<details>
<summary>Créer les tables <code>apprenant</code> et <code>client</code></summary>

```sql
CREATE TABLE apprenant (
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone VARCHAR(40),
    email VARCHAR(254),
    numero_etudiant VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE client (
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone VARCHAR(40),
    email VARCHAR(254),
    adresse_facturation VARCHAR(250) NOT NULL
);
```

</details>

Exécutez les deux `INSERT` et conservez-les dans votre travail à remettre. Quelle valeur saisissez-vous uniquement pour l’école ? Et pour la boutique ?

```sql
-- Ex. 8 — École
INSERT INTO apprenant (nom, prenom, telephone, email, numero_etudiant)
VALUES ('Diallo', 'Nora', '0000 00 00 42', 'nora@mail.com', 'E-042');

-- Ex. 6 — Commerce
INSERT INTO client (nom, prenom, telephone, email, adresse_facturation)
VALUES ('Diallo', 'Nora', '0000 00 00 42', 'nora@mail.com', '8 rue des Ateliers, 5000 Namur');
```

Vérifiez les deux fiches avec les requêtes suivantes. Quel numéro de téléphone le secrétariat retrouve-t-il à partir de **E-042** ? À quelle adresse la boutique enverra-t-elle la facture de Nora ?

```sql
SELECT nom, prenom, telephone FROM apprenant
WHERE numero_etudiant = 'E-042';

SELECT nom, prenom, adresse_facturation FROM client
WHERE nom = 'Diallo' AND prenom = 'Nora';
```

Comparez cette inscription avec celle que vous avez faite dans la table de 68 colonnes. L’école et la boutique ont chacune cinq champs à remplir. Relisez vos deux `INSERT`. Quelles sont les quatre valeurs que vous avez saisies deux fois ?

#### Quel est le prix d’une table par profil ?

1. **Répétition des champs communs**

   Répartissons les champs de `personne_complete` entre les quatre profils. Chaque service doit pouvoir contacter la personne. Pour créer cette version à côté des tables de Nora, ajoutez `_profil` puis votre suffixe personnel à chaque nom de table. [Énoncés de la séance 2](exo/session_02.md#3-dessiner-et-décrire-des-tables)

   ```sql
   -- Ex. 8 — École
   CREATE TABLE apprenant (
       nom VARCHAR(100) NOT NULL,
       prenom VARCHAR(100) NOT NULL,
       telephone VARCHAR(40),
       email VARCHAR(254),

       numero_etudiant VARCHAR(50) NOT NULL UNIQUE,

       -- Résultat pour une tentative à une évaluation
       code_cours VARCHAR(50),
       intitule_evaluation VARCHAR(150),
       numero_tentative SMALLINT UNSIGNED,
       note DECIMAL(5,2),
       note_maximale DECIMAL(5,2)
   );
   ```

   ```sql
   -- Ex. 6 — Commerce
   CREATE TABLE client (
       nom VARCHAR(100) NOT NULL,
       prenom VARCHAR(100) NOT NULL,
       telephone VARCHAR(40),
       email VARCHAR(254),

       role_dans_la_commande VARCHAR(100),
       methode_paiement VARCHAR(15)

       -- + 33 champs d’adresse (deux adresses de livraison, facturation, domicile, travail et contact)
   );
   ```

   ```sql
   -- Ex. 3 — Blog
   CREATE TABLE editeur (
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

   ```sql
   -- Ex. 1 — Cinéma
   CREATE TABLE acteur (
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
   ```

   Repérez les quatre colonnes identiques dans les quatre `CREATE TABLE`. Si chaque profil doit accepter des noms de 150 caractères, combien de définitions de `nom` faudra-t-il modifier ?

2. **Duplication et maintenance**

   Camille Martin joue dans le film *Le Passage* et relit des critiques pour une revue de cinéma. Elle donne la même adresse e-mail pour ses deux activités. Insérez ses deux fiches en reprenant les noms de tables que vous avez créées.

   ```sql
   INSERT INTO acteur (nom, prenom, email, titre_film, role_interprete_dans_le_film)
   VALUES ('Martin', 'Camille', 'camille@mail.com', 'Le Passage', 'Inès');

   INSERT INTO editeur (nom, prenom, email, fonction_editeur)
   VALUES ('Martin', 'Camille', 'camille@mail.com', 'Éditrice');
   ```

   Camille change d’adresse e-mail pour ses deux activités. La rédaction met sa fiche à jour. Quelle adresse lirez-vous ensuite dans chaque table ? Vérifiez votre réponse avec les deux `SELECT`.

   ```sql
   UPDATE editeur
   SET email = 'camille.martin@mail.com'
   WHERE nom = 'Martin' AND prenom = 'Camille';

   SELECT email FROM editeur WHERE nom = 'Martin' AND prenom = 'Camille';
   SELECT email FROM acteur  WHERE nom = 'Martin' AND prenom = 'Camille';
   ```

   Corrigez la fiche qui contient encore l’ancienne adresse, puis relancez les deux `SELECT`. Si l’adresse de Camille figurait une seule fois dans une table `personne`, combien de mises à jour aurait-il fallu ?


## PAUSE

## Pratique dans phpMyAdmin

Vous tenez le carnet de contacts d’une association culturelle. Chaque ligne correspond à un membre. L’accueil utilise `ville` pour organiser les activités locales et `adresse_contact` pour imprimer les enveloppes.

### Créer votre carnet et saisir deux fiches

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

### Charger le carnet de l’association

Ouvrez le fichier des 23 fiches. Copiez son `INSERT` dans l’onglet SQL, remplacez `personne_matricule` par le nom de votre table et exécutez l’insertion une seule fois. [Lot des 23 membres](preparation/session_04_23_fiches.sql)

```sql
SELECT COUNT(*) AS nombre_de_membres
FROM personne_matricule;
```

Vous devez lire **23** avant de commencer la permanence.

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

Entre les recherches 1 et 2, qu’est-ce qui change à l’écran ? Entre les recherches 4 et 5, qui figure encore sur la liste ? Gardez une copie de l’annuaire téléphonique et de la réponse à la recherche par e-mail pour votre collègue.

### Deux demandes de l’accueil

Écrivez vous-même les deux `SELECT` et gardez leurs résultats.

1. « À qui souhaitons-nous un bon anniversaire aujourd’hui ? J’ai besoin du nom et de la date de naissance. » Les dates s’affichent au format `AAAA-MM-JJ`. Utilisez `LIKE` avec un motif qui se termine par le mois et le jour de la séance. Le caractère `%` représente l’année dans ce motif.
2. « Pour la Fête de la musique, nous invitons par courrier tous les membres qui habitent à Liège. Peux-tu préparer les étiquettes pour les enveloppes ? Il me faut le nom et l’adresse postale de chaque destinataire. »

### Messages reçus pendant la permanence

Traitez les messages dans leur ordre de réception. Pour chacun, écrivez votre `UPDATE`. Gardez la requête exécutée et le nombre de lignes modifiées qu’indique phpMyAdmin.

| Nº | Expéditeur | Message |
|---|---|---|
| 1 | `jules@mail.com` | « Pour me joindre, appelez désormais le 0000 00 02 11. Merci, Jules Adam. » |
| 2 | `mila@mail.com` | « Il y a une erreur dans ma fiche. La langue que je parle est le néerlandais. Mila Denis. » |
| 3 | `yara@mail.com` | « Voici mon adresse pour recevoir votre programme papier. J’habite au 11 rue du Marché, 5000 Namur. Yara Fontaine. » |
| 4 | `nina@mail.com` | « Je suis née le 15 septembre 1998. Pouvez-vous rectifier ma date de naissance ? Nina Lemaire. » |
| 5 | `camille.liege@mail.com` | « Mon nouveau numéro est le 0000 00 02 14. Merci, Camille Laurent. » |
| 6 | `ines@mail.com` | « J’ai déménagé. J’habite maintenant au 18 rue du Parc, 4000 Liège. Merci d’y envoyer mes prochaines invitations. Inès Moreau. » |
| 7 | `lila@mail.com` | « Pour me joindre, merci de m’écrire désormais à lina@mail.com. Lila Bernard. » |

### Passer le relais à votre collègue

Votre collègue reprend la permanence. Il lui faut l’annuaire téléphonique à jour, les étiquettes pour la Fête de la musique et les coordonnées associées à `lina@mail.com`. Relancez à l’identique les trois `SELECT` que vous avez déjà utilisés pour ces demandes.

Comparez les deux éditions. Quels numéros ont changé dans l’annuaire ? Quelles étiquettes faut-il ajouter ou modifier, et quelle adresse sera imprimée sur chacune ? Qui peut-on rappeler à partir de l’adresse e-mail ?

Remettez `session_04.sql` avec vos résultats. Pour les listes comparées, les lignes qui ont changé et leurs valeurs avant et après suffisent. Choisissez une différence observée, retrouvez le message concerné et expliquez comment votre requête a produit ce résultat. Si vous avez demandé une précision ou corrigé une fiche, joignez aussi la raison de votre décision et votre vérification.
