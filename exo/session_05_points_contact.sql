-- Séance 5. Créez les deux tables et leur relation dans phpMyAdmin.
-- Remplacez prenom_ par votre préfixe avant de charger ces données dans vos tables vides.

INSERT INTO prenom_customer (id, nom_complet, ville) VALUES
    (12, 'Camille Laurent', 'Liège'),
    (19, 'Camille Laurent', 'Namur');

INSERT INTO prenom_contact_point (id, rue, type, ref_customer) VALUES
    (31, '4 rue du Verger', 'facturation', 12),
    (32, '8 rue des Ateliers', 'domicile', 19),
    (33, '6 rue du Pont', 'livraison', 12),
    (34, '15 rue du Moulin', 'livraison', 12);
