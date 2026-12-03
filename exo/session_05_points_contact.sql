-- Séance 5. Créez les deux tables et leur relation dans phpMyAdmin.
-- Remplacez prenom_ par votre préfixe avant de charger ces données dans vos tables vides.

INSERT INTO prenom_customer (id, nom_complet, ville) VALUES
    (12, 'Camille Laurent', 'Liège'),
    (19, 'Camille Laurent', 'Namur');

INSERT INTO sam_contact_point (id, rue, ville, pays, type, ref_customer) VALUES
    (31, '4 rue du Verger',    'Bruxelles', 'BE', 'facturation', 12),
    (32, '8 rue des Ateliers', 'Namur',     'BE', 'domicile',    19),
    (33, '6 rue du Pont',      'Liège',     'BE', 'livraison',   12),
    (34, '15 rue du Moulin',   'Mons',      'BE', 'livraison',   12);
