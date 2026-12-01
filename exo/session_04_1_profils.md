# Séance 4 · Fiche 1 — Comparer les fiches par profil

## Inscrire Camille dans la table de 68 colonnes

- Dans le fichier `session_04.sql`, conservez vos requêtes dans l’ordre.
- Dans l’onglet **SQL** de phpMyAdmin, exécutez seulement la requête en cours. La base conserve les modifications d’une exécution à l’autre.

Ouvrez la base de la classe. Dans chaque nom de table, remplacez le préfixe `prenom_` par votre prénom en minuscules et sans accents, suivi de `_`. Par exemple, Léa crée la table `lea_personne_complete`. Créez votre table avec le code ci-dessous. [Ouvrir phpMyAdmin](https://db.lareponse.net/phpmyadmin/)

[Créer la table de 68 colonnes (.sql)](../preparation/session_04_personne_complete.sql)

### Retrouver le téléphone de Camille

Camille Martin vous donne quatre renseignements pour que l’équipe du film puisse la joindre.

| Nom complet | Titre du film | Téléphone personnel | E-mail |
|---|---|---|---|
| Camille Martin | Le Passage | 0000 00 00 42 | camille@mail.com |

Repérez les quatre colonnes à remplir et notez les intitulés que vous avez dû relire. Écrivez et exécutez votre `INSERT`. L’équipe vous demande ensuite le téléphone de **Camille Martin**. Écrivez un `SELECT` qui le retrouve par son nom complet, puis comparez le numéro obtenu avec celui qu’elle vous a donné.

<details>
<summary>Comparer avec vos requêtes après votre essai</summary>

```sql
INSERT INTO prenom_personne_complete (nom_complet, titre_film, telephone, email)
VALUES ('Camille Martin', 'Le Passage', '0000 00 00 42', 'camille@mail.com');

SELECT telephone
FROM prenom_personne_complete
WHERE nom_complet = 'Camille Martin';
```

Vous avez rempli **4 champs sur 68 (5,9 %)**. Les 64 autres sont vides sur cette fiche.

</details>

1. Sept colonnes contiennent `telephone` dans leur nom. Laquelle correspond au numéro à composer pour joindre Camille directement ?
2. Que donnerait votre `SELECT` si vous aviez saisi son numéro dans `adresse_domicile_telephone` ?
3. Combien d’intitulés avez-vous dû relire ? Calculez la proportion sur les 68 colonnes. Si vous en avez relu trois, cela représente **3 sur 68 (4,4 %)**.

## Inscrire Camille comme actrice et comme éditrice

Camille joue **Inès** dans *Le Passage*. Elle travaille aussi comme éditrice pour une revue de cinéma, où elle assure la **relecture** de l’article « Filmer de nuit ». Elle donne le même téléphone et le même e-mail à l’équipe du film et à la rédaction.

Créez les deux tables ci-dessous avec le même préfixe (par exemple, `lea_acteur` et `lea_editeur`). Repérez les quatre colonnes communes aux deux tables. Dans quelle colonne inscrirez-vous « Inès » ? Et « relecture » ?

[Créer les tables acteur et éditeur (.sql)](../preparation/session_04_profils.sql)

Exécutez ces deux `INSERT` sur vos tables et conservez-les dans `session_04.sql`. Quelles sont les quatre valeurs que vous avez saisies deux fois ?

```sql
INSERT INTO prenom_acteur
    (nom, prenom, telephone, email, titre_film, role_interprete_dans_le_film)
VALUES
    ('Martin', 'Camille', '0000 00 00 42', 'camille@mail.com', 'Le Passage', 'Inès');

INSERT INTO prenom_editeur
    (nom, prenom, telephone, email, fonction_editeur, titre_article, role_editorial_sur_l_article)
VALUES
    ('Martin', 'Camille', '0000 00 00 42', 'camille@mail.com', 'Éditrice', 'Filmer de nuit', 'relecture');
```

Vérifiez les deux fiches. Quel personnage l’équipe du film retrouve-t-elle pour Camille ? Quelle tâche la rédaction retrouve-t-elle pour l’article ?

```sql
SELECT titre_film, role_interprete_dans_le_film
FROM prenom_acteur
WHERE nom = 'Martin' AND prenom = 'Camille';

SELECT titre_article, role_editorial_sur_l_article
FROM prenom_editeur
WHERE nom = 'Martin' AND prenom = 'Camille';
```

Comparez ces deux saisies à la première, dans la table de 68 colonnes. Quels champs sont plus faciles à repérer dans chaque profil ? Si le champ `nom` doit accepter 150 caractères, combien de définitions faut-il modifier dans vos deux tables ? Et si les profils de l’école et de la boutique reprennent aussi ce champ ?

## Mettre à jour l’e-mail de Camille

Camille communique sa nouvelle adresse, `camille.martin@mail.com`, pour ses deux activités.

1. Exécutez la mise à jour faite par la rédaction.

   ```sql
   UPDATE prenom_editeur
   SET email = 'camille.martin@mail.com'
   WHERE nom = 'Martin' AND prenom = 'Camille';
   ```

2. Avant d’afficher les résultats, quelle adresse pensez-vous lire sur la fiche de la rédaction ? Sur celle de l’équipe du film ?
3. Exécutez les deux recherches l’une après l’autre. Comparez chaque adresse affichée avec votre prévision.

   ```sql
   SELECT email FROM prenom_editeur WHERE nom = 'Martin' AND prenom = 'Camille';
   SELECT email FROM prenom_acteur WHERE nom = 'Martin' AND prenom = 'Camille';
   ```

4. Quelle équipe écrirait encore à l’ancienne adresse ? Écrivez et exécutez la requête `UPDATE` qui corrige sa fiche. Relancez les deux `SELECT` et vérifiez que chacun renvoie la nouvelle adresse.

Si l’e-mail de Camille était conservé une seule fois dans `personne`, combien de mises à jour aurait-il fallu ?
