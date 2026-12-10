-- À importer une fois en UTF-8 dans les tables vides de catalogue_structure.sql.
-- Les huit fiches gardent les numéros et les titres du corpus de la séance 1.
-- Les descriptions résument les documents recensés dans asset/session_01/README.md.
-- Les comptes, statuts, dates de publication, tags et collections sont fictifs.

START TRANSACTION;

INSERT INTO utilisateur (id, pseudo) VALUES
    (1, 'Nora'),
    (2, 'Sami'),
    (3, 'Lila');

INSERT INTO fiche (id, titre, description, support, statut, date_publication, ref_utilisateur) VALUES
    (12, 'La Cantatrice chauve', 'Programme du Théâtre de Cornouaille pour la mise en scène de Pierre Pradinas.',
        'programme', 'publie', '2026-11-20', 1),
    (13, 'La Cantatrice chauve', 'Livret du DVD de la mise en scène de Jean-Luc Lagarce.',
        'livret', 'brouillon', NULL, 1),
    (14, 'Don Quichotte', 'Première page du programme du TNP.',
        'programme', 'publie', '2026-11-20', 2),
    (17, 'La Cantatrice chauve', 'Billet de théâtre fictif créé pour le corpus.',
        'billet', 'publie', '2026-11-21', 1),
    (24, 'Don Quichotte', 'Couverture du livre de Miguel de Cervantès.',
        'livre', 'publie', '2026-11-21', 2),
    (26, 'La Végétarienne', 'Couverture du livre de Han Kang.',
        'livre', 'brouillon', NULL, 2),
    (33, 'Le Voyage de Chihiro', 'Affiche du film de Hayao Miyazaki.',
        'affiche', 'publie', '2026-11-22', 1),
    (35, 'Parasite', 'Affiche du film de Bong Joon-ho.',
        'affiche', 'publie', '2026-11-22', 2);

INSERT INTO tag (id, libelle) VALUES
    (1, 'théâtre'),
    (2, 'adaptation'),
    (3, 'cinéma'),
    (4, 'littérature');

INSERT INTO fiche_tag (ref_fiche, ref_tag) VALUES
    (12, 1),
    (12, 2),
    (13, 1),
    (14, 1),
    (14, 2),
    (17, 1),
    (24, 4),
    (26, 4),
    (33, 3),
    (33, 2);

INSERT INTO collection (id, nom, ref_utilisateur) VALUES
    (1, 'À revoir', 3),
    (2, 'Sur scène', 1),
    (3, 'À découvrir', 2);

INSERT INTO collection_fiche (ref_collection, ref_fiche) VALUES
    (1, 12),
    (1, 33),
    (2, 12);

COMMIT;
