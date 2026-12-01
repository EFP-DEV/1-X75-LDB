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
