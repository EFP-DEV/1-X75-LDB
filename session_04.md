# Séance 4 — Structurer et manipuler

Avant la pause, vous inscrivez Camille Martin comme actrice et comme éditrice, puis vous mettez son e-mail à jour. Après la pause, vous tenez le carnet d’une association. Conservez vos requêtes dans `session_04.sql` dès la première inscription.

## Reprendre la table `personne` de la séance 3

Les huit projets de la séance 2 avaient chacun leurs utilisateurs et leurs besoins. En séance 3, nous avons comparé les champs proposés et nous les avons réunis dans la table `personne` pour pratiquer les quatre opérations du CRUD. 

[Énoncés des huit exercices](exo/session_02/session_02.md#3-dessiner-et-décrire-des-tables) · [Correction collective en séance 3](session_03.md#3-correction-collective-des-huit-scénarios-de-séance-2)

### Quels champs faut-il rendre obligatoires ?

#### Pour qui le numéro INAMI doit-il être obligatoire ?

Vous concevez le formulaire d’inscription de l’hôpital. Le secrétariat y demande le **numéro INAMI** de chaque médecin qui atteste des soins remboursables. La table `personne` sert aussi à inscrire des acteurs. [Source INAMI](https://www.inami.fgov.be/fr/professionnels/professionnels-de-la-sante/medecins/exercice-du-metier/obtenir-votre-numero-inami-comme-medecin)

- Si `numero_inami` est **obligatoire** dans `personne`, il faut fournir un numéro même pour inscrire un acteur.
- Si `numero_inami` est **facultatif** dans `personne`, le secrétariat peut inscrire un médecin qui atteste ces soins en laissant le champ vide.

Une table `medecin` permet de rendre ce numéro obligatoire pour les médecins concernés.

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

[Structure commentée de la table personne (.sql)](exo/session_04/session_04_personne.sql)

### Une deuxième adresse de livraison

Camille veut enregistrer deux adresses de livraison, et pouvoir laisser un numéro de téléphone et une consigne pour chacune. Chez elle, elle indique « Sonner au deuxième étage ». Pour le bureau, elle précise « Déposer le colis à l’accueil ». Le client demande qu’on prévoie aussi un numéro de téléphone et un mémo pour chacune des autres adresses.

La table passe de **52 à 68 colonnes**. Combien en faut-il pour les adresses ? Pour chacune des cinq adresses structurées, comptez six colonnes (rue, code postal, ville, pays, téléphone et mémo). Ajoutez les trois champs de l’adresse de contact (texte libre, téléphone et mémo). Les adresses occupent donc **33** colonnes.

Supposons que Camille ne renseigne que sa première adresse de livraison. Combien de champs restent vides sur sa fiche pour la deuxième adresse ? Un autre client veut en enregistrer une troisième, avec un numéro de téléphone et un mémo. Combien de colonnes faudra-t-il ajouter à la table ?

[Exo 1 — Comparer les fiches par profil](exo/session_04/session_04_1_profils.md)

## Pause de 15 minutes

## Pratique dans phpMyAdmin

À l’accueil d’une association culturelle, vous commencez par constituer le carnet des membres. Après la saisie de la fiche d’Alice, vous reprenez cet exemple pour inscrire Sami. Une fois les 23 membres chargés, l’enseignant vous guide dans cinq recherches avant que vous répondiez aux deux demandes de l’accueil.

[Exo 2 — Préparer le carnet de l’association](exo/session_04/session_04_2_carnet.md)

Pendant la permanence, sept membres demandent de modifier leur fiche. À la relève, vous reprenez les listes de départ pour expliquer les effets de vos mises à jour.

[Exo 3 — Assurer la permanence et préparer la relève](exo/session_04/session_04_3_permanence.md)
