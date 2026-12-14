-- Complément de l'épreuve, à ajouter une seule fois après le lot initial.
-- Les deux notices et leurs données de gestion sont fictives.
START TRANSACTION;

INSERT INTO fiche (id, titre, description, support, statut, date_publication, ref_utilisateur) VALUES
    (81, 'En scène', 'Billet pour la représentation du soir.', 'billet', 'publie', '2026-11-22', 3),
    (82, 'Carnet de répétition', 'Notes de scène à relire.', 'livret', 'brouillon', NULL, 3);

INSERT INTO fiche_tag (ref_fiche, ref_tag) VALUES
    (81, 1),
    (81, 2),
    (82, 1);

COMMIT;
