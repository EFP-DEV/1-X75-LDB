# Séance 4 — Manipuler des données dans phpMyAdmin

## Reprendre la table `personne` de la séance 3

En séance 3, nous avons comparé les huit exercices de modélisation de la séance 2 et utilisé la table `personne` pour pratiquer les quatre opérations du CRUD. Reprenons les champs qui décrivent une personne dans ces exercices. [Énoncés des huit exercices](exo/session_02.md#3-dessiner-et-décrire-des-tables) · [Correction collective](solution/session_02.md)

### Problemes majeurs:

- **Le numéro INAMI pour attester des soins remboursables.** Un médecin a besoin de ce numéro pour attester ces prestations. Si on rend `numero_inami` obligatoire pour toute la table `personne`, on bloque aussi la création d’une fiche d’acteur. Si on le rend facultatif, le cabinet peut enregistrer un médecin qui atteste ces prestations sans avoir renseigné son numéro. [Source INAMI](https://www.inami.fgov.be/fr/professionnels/professionnels-de-la-sante/medecins/exercice-du-metier/obtenir-votre-numero-inami-comme-medecin)

D'un point de vue informatique / base de donnees, un humain est un medecin s'il a un INAMI. Si vous creer un systeme pour un hopital qui permet d'encoder le-gars-d'en-face comme medecin, vous allez avoir des problemes...

- **Une même obligation pour plusieurs profils.** Dans un annuaire, on exige au moins une langue parlée pour orienter un patient vers un médecin avec qui il pourra échanger, choisir un interprète ou confier un entretien à un rédacteur. Dans ce scénario, la fiche d’un acteur ou d’un étudiant peut être enregistrée sans langue renseignée.

Une seul solution: tables separees pour des "configurations" de champs differentes


On le voit, des champs particuliers ou des les exigences particulieres peuvent rendre le travail impossible.



### Problemes secondaires

1. CHAMPS VIDE
Dans la table de la séance 3, beaucoup de cases restent vides, y compris dans les colonnes prévues pour des textes longs comme `bibliographie` et `dossier_medical`. Une bibliographie vide peut signifier qu’elle reste à renseigner pour un auteur ou qu’elle est sans objet pour cette fiche.


2. CHAMPS AMBIGUS OU MULTIPLES

- **Un même nom de champ, deux sens.** Camille joue Nora dans un film et Inès dans un autre. Elle assure aussi la relecture d’un article. Dans la distribution, le rôle désigne le personnage joué par Camille dans un film précis. Dans le blog, il désigne sa tâche sur un article précis. Une seule colonne `role` dans `personne` mélange ces informations et fait perdre le lien de chacune avec son film ou son article.


**Solution intuitive:  Préciser de quel rôle il s’agit.** À partir des situations étudiées en séance 3, on pourrait distinguer les champs suivants dans `personne`.

- `role_interprete_dans_le_film` — Camille joue le personnage de Nora.
- `role_editorial_sur_l_article` — Camille assure la relecture de l’article.
- `role_dans_la_commande` — Dans l’exercice de commerce, Camille peut être la cliente qui commande ou la destinataire qui reçoit le colis.

Dans l’exercice de commerce, le client peut faire livrer un colis à son domicile ou sur son lieu de travail, et demander une facture à une autre adresse. Si la table `personne` réserve quatre emplacements à ces usages, il faut répéter quatre fois la rue, le code postal, la ville et le pays. Ces quatre adresses structurées occupent 16 colonnes. Le groupe de jour a aussi proposé une adresse de contact saisie en un seul champ.

| Usage de l’adresse | Rue | Code postal | Ville | Pays |
|---|---|---|---|---|
| Domicile | `adresse_domicile_rue` | `adresse_domicile_code_postal` | `adresse_domicile_ville` | `adresse_domicile_pays` |
| Livraison | `adresse_livraison_rue` | `adresse_livraison_code_postal` | `adresse_livraison_ville` | `adresse_livraison_pays` |
| Facturation | `adresse_facturation_rue` | `adresse_facturation_code_postal` | `adresse_facturation_ville` | `adresse_facturation_pays` |
| Professionnelle | `adresse_professionnelle_rue` | `adresse_professionnelle_code_postal` | `adresse_professionnelle_ville` | `adresse_professionnelle_pays` |

La table ci-dessous intègre aussi les propositions des deux classes en séance 3. Les commentaires SQL indiquent leur origine et les conventions retenues. [Relevé de la classe de jour](session_03.md#relevé-du-groupe-de-jour) · [Relevé de la classe du soir](session_03.md#tableau--personne--construit-en-classe)

```sql
-- Une ligne regroupe les renseignements sur une personne dans les huit exercices.
CREATE TABLE personne (
    -- Identité commune aux acteurs, auteurs, éditeurs, clients, médecins, patients et étudiants.
    nom VARCHAR(100),
    prenom VARCHAR(100),
    nom_complet VARCHAR(200) NOT NULL,
    date_naissance DATE,
    -- Les deux groupes ont proposé la nationalité. Le tableau à 23 champs utilise un code pays à trois lettres.
    nationalite CHAR(3),

    -- 1. Cinéma. Présenter l’acteur et préciser le personnage qu’il joue dans un film.
    -- 2. Librairie. La biographie sert également à présenter l’auteur.
    biographie TEXT,
    titre_film VARCHAR(200),  -- le film retenu comme « film_phare » dans le tableau à 23 champs
    role_interprete_dans_le_film VARCHAR(150),
    -- Le tableau à 23 champs utilise aussi « role_film_phare » pour dire qui incarne la personne à l’écran.
    interprete_de_la_personne VARCHAR(150),
    -- Les deux groupes relèvent les récompenses. Le groupe de jour propose aussi de décrire la carrière.
    recompenses VARCHAR(300),
    taille_cm SMALLINT UNSIGNED,            -- « taille », en centimètres
    annee_debut_carriere SMALLINT UNSIGNED, -- « debut_carriere », par exemple 2014
    filmographie TEXT,                      -- liste des films, appelée « cinematographie » par le groupe
    -- Tableau à 23 champs. La popularité compte les votes reçus par la fiche dans l’exercice.
    popularite INT UNSIGNED,

    -- 2. Librairie. Retrouver les ouvrages écrits par l’auteur.
    bibliographie TEXT,
    -- Groupe de jour. Retrouver un auteur sous le nom qu’il utilise pour signer ses livres.
    pseudonyme VARCHAR(150),

    -- 3. Blog. Indiquer la tâche de l’éditeur sur un article et ses droits de publication.
    titre_article VARCHAR(250),
    role_editorial_sur_l_article VARCHAR(150),
    -- Tableau à 23 champs. Indiquer la fonction habituelle de l’éditeur au sein du média.
    fonction_editeur VARCHAR(30),
    niveau_autorisation VARCHAR(100),  -- appelé « niveau_permission » par le groupe de jour

    -- 5. Langues du monde. L’exercice décrit les langues et leurs caractéristiques.
    -- Le groupe de jour a proposé ce champ pour les auteurs. Comme dans sa manipulation, on saisit ici une langue.
    langue_parlee VARCHAR(60),

    -- 6. Commerce. Préciser si la personne commande ou reçoit le colis.
    role_dans_la_commande VARCHAR(100),
    -- Groupe de jour. Indiquer le moyen de paiement du client et où lui adresser du courrier.
    methode_paiement VARCHAR(15),
    adresse_contact VARCHAR(350),  -- adresse de correspondance saisie en un seul champ

    -- 6, 7 et 8. Joindre un client, un patient ou un étudiant.
    telephone VARCHAR(40),
    email VARCHAR(254),

    -- 4. Transport. L’exercice situe une ville dans un pays pour établir un itinéraire.
    -- 6. Commerce. On retrouve la ville et le pays dans l’adresse du client.
    -- Les quatre usages ci-dessous reprennent le tableau construit pour cette séance.
    -- Domicile du client.
    adresse_domicile_rue VARCHAR(200),
    adresse_domicile_code_postal VARCHAR(20),
    adresse_domicile_ville VARCHAR(100),
    adresse_domicile_pays VARCHAR(100),

    -- Livraison. Destination du colis.
    adresse_livraison_rue VARCHAR(200),
    adresse_livraison_code_postal VARCHAR(20),
    adresse_livraison_ville VARCHAR(100),
    adresse_livraison_pays VARCHAR(100),

    -- Facturation. Adresse à faire figurer sur la facture.
    adresse_facturation_rue VARCHAR(200),
    adresse_facturation_code_postal VARCHAR(20),
    adresse_facturation_ville VARCHAR(100),
    adresse_facturation_pays VARCHAR(100),

    -- Adresse professionnelle du client.
    adresse_professionnelle_rue VARCHAR(200),
    adresse_professionnelle_code_postal VARCHAR(20),
    adresse_professionnelle_ville VARCHAR(100),
    adresse_professionnelle_pays VARCHAR(100),

    -- 7. Hôpital, médecin. Identifier le praticien, sa spécialité et ses disponibilités.
    numero_inami VARCHAR(20),
    specialite_medecin VARCHAR(100),
    -- Tableau à 23 champs. Préciser la fonction dans le service, par exemple « chef de service ».
    fonction_medecin VARCHAR(100),
    debut_disponibilite DATETIME,
    fin_disponibilite DATETIME,

    -- 7. Hôpital, patient. Consulter le dossier et retrouver les renseignements d’assurance.
    dossier_medical TEXT,
    antecedents TEXT,
    allergies TEXT,
    assurance VARCHAR(150),

    -- 8. École. Retrouver l’étudiant par le numéro unique inscrit sur sa carte.
    numero_etudiant VARCHAR(50) UNIQUE
);
```

## Pratique dans phpMyAdmin

La séance se déroule sur [phpMyAdmin](https://db.lareponse.net/phpmyadmin/). Toute la classe utilise le même compte, et chaque étudiant crée sa propre table **sans clé primaire**. Les étapes sont guidées et les points de vérification sont remis en fin de séance.

1. **Créer la table et insérer deux enregistrements.** Conserver les instructions `INSERT` pour le rendu.
2. **Modifier une valeur, puis supprimer les deux enregistrements.** Saisir les requêtes dans l’onglet SQL et conserver les instructions `UPDATE` et `DELETE`. Les rappels sur `WHERE`, `=` et `AND` sont courts et intégrés aux exercices au moment où ils servent.
3. **Charger les 23 enregistrements préparés.** Présenter cinq démonstrations de `SELECT` en variant les colonnes affichées et les filtres. Montrer des requêtes sans `WHERE`, avec une égalité et avec deux égalités reliées par `AND`.
4. **Traduire des questions concrètes en `SELECT`.** Par exemple, qui fête son anniversaire aujourd’hui ? Quelles adresses faut-il utiliser pour inviter les personnes concernées par une fête non religieuse ? Les étudiants conservent chaque requête avec son résultat ou le nombre de lignes renvoyées.
5. **Faire sept mises à jour et comparer les résultats.** Commencer par quatre modifications simples, puis proposer une requête qui touche deux fiches par erreur. Enchaîner avec une modification simple, puis une dernière dont l’effet est plus facile à repérer, par exemple grâce à une adresse e-mail déjà rencontrée lors des recherches. Rejouer les `SELECT` concernés et comparer les résultats avant et après.
