-- Structure de la table
CREATE TABLE employe_hierarchie (
    id INT PRIMARY KEY,
    nom VARCHAR(100),
    manager_id INT,              -- Référence à un autre employé
    FOREIGN KEY (manager_id) REFERENCES employe_hierarchie(id)
);

-- Données exemple
INSERT INTO employe_hierarchie VALUES 
    (1, 'Jean Dupont', NULL),    -- CEO (sans manager)
    (2, 'Marie Martin', 1),      -- Rapporte au CEO
    (3, 'Pierre Dubois', 1),     -- Rapporte au CEO
    (4, 'Sophie Laurent', 2);    -- Rapporte à Marie
