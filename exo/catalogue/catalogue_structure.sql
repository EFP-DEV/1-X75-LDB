-- Catalogue des séances 7 à 12. MySQL 8.0.16 ou ultérieur.
-- Sélectionner une base personnelle vide. Importer ce fichier en UTF-8,
-- puis catalogue_donnees.sql. Chaque CREATE TABLE crée une table.

CREATE TABLE utilisateur (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    pseudo VARCHAR(80) NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT uq_utilisateur_pseudo UNIQUE (pseudo),
    CONSTRAINT ck_utilisateur_pseudo CHECK (CHAR_LENGTH(TRIM(pseudo)) > 0)
) ENGINE = InnoDB DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Une ligne représente un document du catalogue. Plusieurs documents
-- peuvent porter le même titre. Chacun a un utilisateur responsable.
CREATE TABLE fiche (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    titre VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    support ENUM('programme', 'livret', 'billet', 'livre', 'affiche') NOT NULL,
    statut ENUM('brouillon', 'publie') NOT NULL DEFAULT 'brouillon',
    date_publication DATE DEFAULT NULL,
    ref_utilisateur INT UNSIGNED NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT ck_fiche_titre CHECK (CHAR_LENGTH(TRIM(titre)) > 0),
    CONSTRAINT ck_fiche_description CHECK (CHAR_LENGTH(TRIM(description)) > 0),
    CONSTRAINT ck_fiche_support CHECK (support <> ''),
    CONSTRAINT ck_fiche_publication CHECK (
        (statut = 'brouillon' AND date_publication IS NULL) OR
        (statut = 'publie' AND date_publication IS NOT NULL)
    ),
    CONSTRAINT fk_fiche_utilisateur FOREIGN KEY (ref_utilisateur)
        REFERENCES utilisateur (id) ON DELETE RESTRICT
) ENGINE = InnoDB DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE tag (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    libelle VARCHAR(60) NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT uq_tag_libelle UNIQUE (libelle),
    CONSTRAINT ck_tag_libelle CHECK (CHAR_LENGTH(TRIM(libelle)) > 0)
) ENGINE = InnoDB DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Une ligne signifie que cette fiche porte ce tag.
CREATE TABLE fiche_tag (
    ref_fiche INT UNSIGNED NOT NULL,
    ref_tag INT UNSIGNED NOT NULL,
    PRIMARY KEY (ref_fiche, ref_tag),
    CONSTRAINT fk_fiche_tag_fiche FOREIGN KEY (ref_fiche)
        REFERENCES fiche (id) ON DELETE CASCADE,
    CONSTRAINT fk_fiche_tag_tag FOREIGN KEY (ref_tag)
        REFERENCES tag (id) ON DELETE CASCADE
) ENGINE = InnoDB DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE collection (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    ref_utilisateur INT UNSIGNED NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT ck_collection_nom CHECK (CHAR_LENGTH(TRIM(nom)) > 0),
    CONSTRAINT fk_collection_utilisateur FOREIGN KEY (ref_utilisateur)
        REFERENCES utilisateur (id) ON DELETE RESTRICT
) ENGINE = InnoDB DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Une ligne signifie que cette collection contient cette fiche.
CREATE TABLE collection_fiche (
    ref_collection INT UNSIGNED NOT NULL,
    ref_fiche INT UNSIGNED NOT NULL,
    PRIMARY KEY (ref_collection, ref_fiche),
    CONSTRAINT fk_collection_fiche_collection FOREIGN KEY (ref_collection)
        REFERENCES collection (id) ON DELETE CASCADE,
    CONSTRAINT fk_collection_fiche_fiche FOREIGN KEY (ref_fiche)
        REFERENCES fiche (id) ON DELETE CASCADE
) ENGINE = InnoDB DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
