# Séance 4 — Structurer et manipuler

Avant la pause, vous inscrivez Camille Martin comme actrice et comme éditrice, puis vous mettez son e-mail à jour. Après la pause, vous tenez le carnet d’une association. Conservez vos requêtes dans `session_04.sql` dès la première inscription.

## Reprendre la table `personne` de la séance 3

Les huit projets de la séance 2 avaient chacun leurs utilisateurs et leurs besoins. En séance 3, nous avons comparé les champs proposés et nous les avons réunis dans la table `personne` pour pratiquer les quatre opérations du CRUD. 

[Énoncés des huit exercices](exo/session_02.md#3-dessiner-et-décrire-des-tables) · [Correction collective](solution/session_02.md)

### Quels champs faut-il rendre obligatoires ?

#### Pour qui le numéro INAMI doit-il être obligatoire ?

[Source INAMI](https://www.inami.fgov.be/fr/professionnels/professionnels-de-la-sante/medecins/exercice-du-metier/obtenir-votre-numero-inami-comme-medecin)


Vous concevez le formulaire d’inscription de l’hôpital. Si le secrétariat peut cocher « médecin » sur n’importe quelle fiche, il va y avoir des soucis. Une personne est un médecin quand elle se voit attribuer un **numéro INAMI**. Les medecins en ont besoin pour attester des soins remboursables. 

Si vous rendez `numero_inami` obligatoire dans la table `personne`, il faudra aussi fournir un numéro pour inscrire un acteur. Si le champ est facultatif, le cabinet pourra laisser ce numéro vide sur la fiche d’un médecin qui atteste ces soins. 

Cette raison necessite une autre table. Il n'y a pas de solution a une seule table, sauf si c'est la tabe `medecin`.

#### Pour quels profils faut-il connaître les langues parlées ?

- Un patient cherche un médecin qui parle sa langue. Pour l’orienter, l’annuaire doit indiquer au moins une langue parlée par chaque médecin. 
- On demande aussi cette information pour choisir un interprète ou confier un entretien à un rédacteur. 

Dans cet exercice, elle reste facultative pour les acteurs et les étudiants.

---

### Problèmes secondaires

#### 1. Champs vides.
Dans la table de la séance 3, beaucoup de cases restent vides, même dans les colonnes prévues pour de longs textes comme `bibliographie` et `dossier_medical`. Que signifie une case vide dans `bibliographie` ? Sur la fiche d’un auteur, il reste peut-être des livres à saisir. Sur la fiche d’un patient, l’hôpital ne demande pas cette information.


#### 2. Champs ambigus ou multiples.

**Que désigne le champ `role` pour Camille Martin ?** Camille joue Inès dans le film *Le Passage*. Elle relit aussi l’article « Filmer de nuit » pour une revue de cinéma. Si vous écrivez « Inès » ou « relecture » dans sa fiche, comment retrouver le film ou l’article concerné ?

- `role_interprete_dans_le_film` indique le personnage que joue Camille dans *Le Passage*.
- `role_editorial_sur_l_article` indique le travail de Camille sur « Filmer de nuit ».

Dans l’exercice de commerce, un client peut faire livrer un colis chez lui ou au travail et demander la facture à une autre adresse. Regardez les quatre adresses prévues dans `personne`. Pour chacune, on répète la rue, le code postal, la ville et le pays. Cela fait déjà 16 colonnes. Le groupe de jour a aussi proposé un champ pour saisir une adresse de contact en texte libre.

| Usage de l’adresse | Rue | Code postal | Ville | Code pays ISO 3166-1 alpha-3 (p. ex. `BEL`) |
|---|---|---|---|---|
| Domicile | `adresse_domicile_rue` | `adresse_domicile_code_postal` | `adresse_domicile_ville` | `adresse_domicile_pays` |
| Livraison | `adresse_livraison_rue` | `adresse_livraison_code_postal` | `adresse_livraison_ville` | `adresse_livraison_pays` |
| Facturation | `adresse_facturation_rue` | `adresse_facturation_code_postal` | `adresse_facturation_ville` | `adresse_facturation_pays` |
| Professionnelle | `adresse_professionnelle_rue` | `adresse_professionnelle_code_postal` | `adresse_professionnelle_ville` | `adresse_professionnelle_pays` |

La table ci-dessous reprend les champs proposés par les deux classes en séance 3. Les commentaires SQL indiquent qui a proposé les champs et comment lire certaines valeurs. [Relevé de la classe de jour](session_03.md#relevé-du-groupe-de-jour) · [Relevé de la classe du soir](session_03.md#tableau--personne--construit-en-classe)

<details>
<summary>Afficher le SQL de création de la table <code>personne</code></summary>

```sql
CREATE TABLE personne (
    nom VARCHAR(100),
    prenom VARCHAR(100),
    nom_complet VARCHAR(200) NOT NULL,           -- Identité commune aux huit exercices
    date_naissance DATE,
    nationalite VARCHAR(3),                         -- Code pays ISO 3166-1 alpha-3 (tableau à 23 champs)

    -- Ex. 1 et 2 — Biographie en cinéma et en librairie
    biographie TEXT,                             -- Parcours de l’acteur ou de l’auteur

    -- Ex. 1 — Cinéma, fiche de l’acteur
    titre_film VARCHAR(200),                     -- « film_phare » du tableau à 23 champs
    role_interprete_dans_le_film VARCHAR(150),   -- Personnage joué par l’acteur
    interprete_de_la_personne VARCHAR(150),      -- Acteur qui incarne la personne à l’écran
    recompenses VARCHAR(300),                    -- Prix reçus (deux groupes)
    taille_cm SMALLINT UNSIGNED,                 -- Taille en centimètres (groupe de jour)
    annee_debut_carriere SMALLINT UNSIGNED,      -- Année, par exemple 2014
    filmographie TEXT,                           -- « cinematographie » du groupe de jour
    popularite INT UNSIGNED,                     -- Nombre de votes (tableau à 23 champs)

    -- Ex. 2 — Librairie, fiche de l’auteur
    bibliographie TEXT,                          -- Livres écrits par l’auteur
    pseudonyme VARCHAR(150),                     -- Nom de plume (groupe de jour)

    -- Ex. 3 — Blog, travail de l’éditeur
    titre_article VARCHAR(250),
    role_editorial_sur_l_article VARCHAR(150),   -- Tâche sur cet article
    fonction_editeur VARCHAR(30),                -- Fonction habituelle au sein du média
    niveau_autorisation VARCHAR(100),            -- « niveau_permission » du groupe de jour

    -- Ex. 2 — Librairie, langue de l’auteur
    langue_parlee VARCHAR(60),                   -- Une langue par auteur (groupe de jour)

    -- Ex. 6 — Commerce, commande du client
    role_dans_la_commande VARCHAR(100),          -- Client ou destinataire du colis
    methode_paiement VARCHAR(15),                -- Moyen utilisé par le client (groupe de jour)
    adresse_contact VARCHAR(350),                -- Adresse en un seul champ (groupe de jour)

    -- Ex. 6, 7 et 8 — Coordonnées en commerce, à l’hôpital et à l’école
    telephone VARCHAR(40),                       -- Contact du client, du patient ou de l’étudiant
    email VARCHAR(254),

    -- Ex. 6 — Commerce, adresses du client
    adresse_domicile_rue VARCHAR(200),
    adresse_domicile_code_postal VARCHAR(20),
    adresse_domicile_ville VARCHAR(100),
    adresse_domicile_pays VARCHAR(3),

    adresse_livraison_rue VARCHAR(200),          -- Destination du colis
    adresse_livraison_code_postal VARCHAR(20),
    adresse_livraison_ville VARCHAR(100),
    adresse_livraison_pays VARCHAR(3),

    adresse_facturation_rue VARCHAR(200),        -- Adresse à imprimer sur la facture
    adresse_facturation_code_postal VARCHAR(20),
    adresse_facturation_ville VARCHAR(100),
    adresse_facturation_pays VARCHAR(3),

    adresse_professionnelle_rue VARCHAR(200),    -- Lieu de travail du client
    adresse_professionnelle_code_postal VARCHAR(20),
    adresse_professionnelle_ville VARCHAR(100),
    adresse_professionnelle_pays VARCHAR(3),

    -- Ex. 7 — Hôpital, fiche du médecin
    numero_inami VARCHAR(20),                    -- Identifiant du médecin
    specialite_medecin VARCHAR(100),
    fonction_medecin VARCHAR(100),               -- Par exemple, chef de service
    debut_disponibilite DATETIME,                -- Début du créneau de consultation
    fin_disponibilite DATETIME,

    -- Ex. 7 — Hôpital, dossier du patient
    dossier_medical TEXT,                        -- Dossier du patient
    antecedents TEXT,
    allergies TEXT,
    assurance VARCHAR(150),

    -- Ex. 8 — École, fiche de l’étudiant
    numero_etudiant VARCHAR(50) UNIQUE           -- Numéro unique de la carte d’étudiant
);
```

</details>

### Une deuxième adresse de livraison

Camille veut enregistrer deux adresses de livraison, et pouvoir laisser un numéro de téléphone et une consigne pour chacune. Chez elle, elle indique « Sonner au deuxième étage ». Pour le bureau, elle précise « Déposer le colis à l’accueil ». Le client demande qu’on prévoie aussi un numéro de téléphone et un mémo pour chacune des autres adresses.

La table passe de **52 à 68 colonnes**. Combien en faut-il pour les adresses ? Pour chacune des cinq adresses structurées, comptez six colonnes (rue, code postal, ville, pays, téléphone et mémo). Ajoutez les trois champs de l’adresse de contact (texte libre, téléphone et mémo). Les adresses occupent donc **33** colonnes.

Supposons que Camille ne renseigne que sa première adresse de livraison. Combien de champs restent vides sur sa fiche pour la deuxième adresse ? Un autre client veut en enregistrer une troisième, avec un numéro de téléphone et un mémo. Combien de colonnes faudra-t-il ajouter à la table ?

[Exo 1 — Comparer les fiches par profil](exo/session_04_1_profils.md)

## Pause de 15 minutes

## Pratique dans phpMyAdmin

À l’accueil d’une association culturelle, vous commencez par constituer le carnet des membres. Après la saisie de la fiche d’Alice, vous reprenez cet exemple pour inscrire Sami. Une fois les 23 membres chargés, l’enseignant vous guide dans cinq recherches avant que vous répondiez aux deux demandes de l’accueil.

[Exo 2 — Préparer le carnet de l’association](exo/session_04_2_carnet.md)

Pendant la permanence, sept membres demandent de modifier leur fiche. À la relève, vous reprenez les listes de départ pour expliquer les effets de vos mises à jour.

[Exo 3 — Assurer la permanence et préparer la relève](exo/session_04_3_permanence.md)
