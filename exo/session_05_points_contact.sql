-- Séance 5. Remplacez partout prenom_ par le préfixe de votre carnet.
-- Les identifiants sont ceux de l’exemple commun sur les adresses.
CREATE TABLE prenom_customer (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nom_complet VARCHAR(200) NOT NULL,
    ville VARCHAR(100),
    PRIMARY KEY (id)
) ENGINE = InnoDB DEFAULT CHARACTER SET utf8mb4;

CREATE TABLE prenom_contact_point (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    rue VARCHAR(200),
    code_postal VARCHAR(20),
    ville VARCHAR(100),
    pays VARCHAR(3),
    telephone VARCHAR(40),
    memo TEXT,
    type VARCHAR(30) NOT NULL,
    ref_customer INT UNSIGNED NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (ref_customer) REFERENCES prenom_customer (id)
) ENGINE = InnoDB DEFAULT CHARACTER SET utf8mb4;

INSERT INTO prenom_customer (id, nom_complet, ville) VALUES
    (12, 'Camille Laurent', 'Liège'),
    (19, 'Camille Laurent', 'Namur');

INSERT INTO prenom_contact_point (id, rue, type, ref_customer) VALUES
    (31, '4 rue du Verger', 'facturation', 12),
    (32, '8 rue des Ateliers', 'domicile', 19),
    (33, '6 rue du Pont', 'livraison', 12),
    (34, '15 rue du Moulin', 'livraison', 12);
