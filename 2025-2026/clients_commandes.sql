-- Structure des tables
CREATE TABLE client (
    id INT PRIMARY KEY,
    nom VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE commande (
    id INT PRIMARY KEY,
    client_id INT,
    date_commande DATE,
    montant DECIMAL(10,2),
    FOREIGN KEY (client_id) REFERENCES client(id)
);

-- Données exemple
INSERT INTO client VALUES 
    (1, 'Dupont', 'dupont@email.com'),
    (2, 'Martin', 'martin@email.com'),
    (3, 'Durand', 'durand@email.com');

INSERT INTO commande VALUES 
    (101, 1, '2023-01-15', 150.50),
    (102, 1, '2023-02-20', 75.25),
    (103, 2, '2023-01-25', 220.00),
    (104, NULL, '2023-03-10', 45.99);  -- Commande sans client (orpheline)
