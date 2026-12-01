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
