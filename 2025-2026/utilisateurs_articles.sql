-- Exemple d'un schéma sans contrainte de clé étrangère
CREATE TABLE utilisateur (
    id INT PRIMARY KEY,
    username VARCHAR(50) NOT NULL
);

CREATE TABLE article (
    id INT PRIMARY KEY,
    titre VARCHAR(100) NOT NULL,
    contenu TEXT,
    utilisateur_id INT    -- Pas de FOREIGN KEY ici
);

-- On insère quelques utilisateurs "valides"
INSERT INTO utilisateur (id, username) VALUES
    (1, 'Alice'),
    (2, 'Bob');

-- On insère des articles qui se réfèrent à n’importe quel id utilisateur
INSERT INTO article (id, titre, contenu, utilisateur_id) VALUES
    (100, 'Article Fantôme', 'Contenu…', 999),   -- 999 n’existe pas
    (101, 'Article Inexistant', 'Autre contenu…', 3),  -- 3 n’existe pas
    (102, 'Article de Personne', 'Encore…', -1); -- -1 n’existe pas non plus (voir point 3. UNSIGNED)
