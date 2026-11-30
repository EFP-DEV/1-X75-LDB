-- Séance 3, groupe de jour. Données fictives pour MySQL 8.
CREATE TABLE personne (
    nom VARCHAR(150) NOT NULL,
    prenom VARCHAR(150) NOT NULL,
    date_naissance DATE,
    taille INT,
    nationalite VARCHAR(50),
    recompenses VARCHAR(300),
    cinematographie VARCHAR(3000),
    debut_carriere INT,
    langue_parlee VARCHAR(50),
    bibliographie VARCHAR(3000),
    pseudonyme VARCHAR(150),
    `role` VARCHAR(50),
    niveau_permission VARCHAR(50),
    adresse_facturation VARCHAR(250),
    methode_paiement VARCHAR(15),
    adresse_contact VARCHAR(350),
    email VARCHAR(2048),
    tel VARCHAR(30)
);

INSERT INTO personne (nom, prenom, taille, debut_carriere)
VALUES ('Lopez Depp', 'Noa', 172, 2014);

INSERT INTO personne (nom, prenom, pseudonyme, bibliographie, langue_parlee)
VALUES ('Vidal', 'Sam', 'Silex', 'Les Rives', 'français');

INSERT INTO personne (nom, prenom, `role`, niveau_permission)
VALUES ('Roy', 'Camille', 'relecture', 'lecture');

INSERT INTO personne (nom, prenom, adresse_facturation, methode_paiement, tel)
VALUES ('Roy', 'Iris', '6 rue du Port, 1000 Bruxelles', 'virement', '+32 000 00 00 00');
