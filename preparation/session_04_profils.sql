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
