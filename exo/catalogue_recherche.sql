-- Écran public du catalogue. Exécuter le fichier dans l'onglet SQL en un seul envoi.
-- Une valeur par filtre. '' correspond à une recherche vide ; NULL désactive une facette.
-- Les valeurs du formulaire utilisent le même encodage et la même collation que les tables.
SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci;
SET @recherche = 'Cantatrice';
SET @support_choisi = 'programme';
SET @tag_choisi = 1;

-- Les % extérieurs demandent « contient ». Un %, un _ ou un ! saisi dans
-- le formulaire doit garder son sens littéral. Le caractère d'échappement est !.
SET @motif = CONCAT('%',
    REPLACE(REPLACE(REPLACE(@recherche, '!', '!!'), '%', '!%'), '_', '!_'),
    '%');

-- 1. Une ligne par fiche. Deux résultats par page, premier décalage 0.
SELECT f.id, f.titre, f.support, f.date_publication
FROM fiche AS f
WHERE f.statut = 'publie'
  AND (f.titre LIKE @motif ESCAPE '!' OR f.description LIKE @motif ESCAPE '!')
  AND (@support_choisi IS NULL OR f.support = @support_choisi)
  AND (@tag_choisi IS NULL OR f.id IN (
      SELECT ref_fiche FROM fiche_tag WHERE ref_tag = @tag_choisi
  ))
ORDER BY f.date_publication DESC, f.id DESC
LIMIT 2 OFFSET 0;

-- 2. Même sélection que la liste, avant le découpage en pages.
SELECT COUNT(*) AS total
FROM fiche AS f
WHERE f.statut = 'publie'
  AND (f.titre LIKE @motif ESCAPE '!' OR f.description LIKE @motif ESCAPE '!')
  AND (@support_choisi IS NULL OR f.support = @support_choisi)
  AND (@tag_choisi IS NULL OR f.id IN (
      SELECT ref_fiche FROM fiche_tag WHERE ref_tag = @tag_choisi
  ));

-- 3. Combien de fiches obtiendrait-on en choisissant chacun des supports ?
-- Conserver le texte et le tag, laisser varier le support.
SELECT f.support, COUNT(*) AS nombre
FROM fiche AS f
WHERE f.statut = 'publie'
  AND (f.titre LIKE @motif ESCAPE '!' OR f.description LIKE @motif ESCAPE '!')
  AND (@tag_choisi IS NULL OR f.id IN (
      SELECT ref_fiche FROM fiche_tag WHERE ref_tag = @tag_choisi
  ))
GROUP BY f.support
ORDER BY nombre DESC, f.support;

-- 4. Même question pour les tags. Conserver le texte et le support.
-- La clé (ref_fiche, ref_tag) garantit un seul lien par fiche dans chaque groupe.
SELECT t.id, t.libelle, COUNT(*) AS nombre
FROM fiche AS f
JOIN fiche_tag AS ft ON ft.ref_fiche = f.id
JOIN tag AS t ON t.id = ft.ref_tag
WHERE f.statut = 'publie'
  AND (f.titre LIKE @motif ESCAPE '!' OR f.description LIKE @motif ESCAPE '!')
  AND (@support_choisi IS NULL OR f.support = @support_choisi)
GROUP BY t.id, t.libelle
ORDER BY nombre DESC, t.libelle, t.id;
