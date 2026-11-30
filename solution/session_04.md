# Séance 4 — Corrigé de la permanence dans phpMyAdmin

Pendant la mise en commun, partir des listes que les élèves ont réellement obtenues. Les résultats ci-dessous supposent un seul chargement du lot dans le carnet vide de l’élève. [Fiche 2 — Préparer le carnet](../exo/session_04_2_carnet.md) · [Fiche 3 — Assurer la permanence](../exo/session_04_3_permanence.md) · [Lot de départ](../preparation/session_04_23_fiches.sql)

## Saisie et premières lectures

Après les deux `INSERT`, on doit voir Alice Martin à Namur et Sami Diallo à Liège. Après le rappel d’Alice, leurs numéros sont respectivement `0000 00 00 03` et `0000 00 00 02`. Après les deux `DELETE`, le carnet contient zéro ligne. Le chargement du lot le porte à 23.

| Recherche guidée | Résultat sur le lot de départ |
|---|---|
| 1. Carnet complet | 23 lignes, sept colonnes. |
| 2. Annuaire téléphonique | Les mêmes 23 membres, avec leur nom, leur ville et leur téléphone. |
| 3. Message reçu de `lina@mail.com` | Lina Vermeulen, Mons, `0000 00 01 04`. |
| 4. Liste d’appels à Liège | Camille Laurent, Adam Renard et Anna Robin. |
| 5. Lecture en français à Liège | Camille Laurent et Adam Renard. La fiche d’Anna Robin indique « italien ». |

## Demandes de l’accueil

**Anniversaires du jour.** Pour la séance du 25 novembre, recherchez les dates qui se terminent par `-11-25`. Pour celle du 1er décembre, utilisez le motif `'%-12-01'`.

```sql
SELECT nom_complet, date_naissance
FROM personne_matricule
WHERE date_naissance LIKE '%-11-25';
```

Le 25 novembre, la liste comprend Maël Dubois (25/11/1994) et Sarah Leroy (25/11/1990). Le 1er décembre, elle comprend Camille Laurent (01/12/1996) et Lila Bernard (01/12/2001). Un autre jour, une liste vide peut être la bonne réponse.

**Étiquettes pour la Fête de la musique.** L’invitation concerne les membres domiciliés à Liège. L’adresse imprimée vient de leur fiche.

```sql
SELECT nom_complet, adresse_contact
FROM personne_matricule
WHERE ville = 'Liège';
```

| Destinataire au départ | Adresse à imprimer |
|---|---|
| Camille Laurent | 4 rue du Verger, 4000 Liège |
| Adam Renard | 5 rue Basse, 4000 Liège |
| Anna Robin | 6 rue du Bois, 4000 Liège |

## Traitement des messages

Une traduction possible des quatre premiers messages utilise les noms signés. Chacune de ces conditions désigne une seule fiche dans le lot.

```sql
UPDATE personne_matricule
SET telephone = '0000 00 02 11'
WHERE nom_complet = 'Jules Adam';

UPDATE personne_matricule
SET langue_parlee = 'néerlandais'
WHERE nom_complet = 'Mila Denis';

UPDATE personne_matricule
SET adresse_contact = '11 rue du Marché, 5000 Namur'
WHERE nom_complet = 'Yara Fontaine';

UPDATE personne_matricule
SET date_naissance = '1998-09-15'
WHERE nom_complet = 'Nina Lemaire';
```

**5. Le téléphone de Camille Laurent.** Le carnet contient deux fiches au nom de Camille Laurent. L’adresse d’expédition du message permet de retrouver la personne qui a écrit.

```sql
UPDATE personne_matricule
SET telephone = '0000 00 02 14'
WHERE nom_complet = 'Camille Laurent' AND email = 'camille.liege@mail.com';

SELECT nom_complet, ville, email, telephone
FROM personne_matricule
WHERE nom_complet = 'Camille Laurent';
```

Sur la fiche de Liège, le téléphone passe du `0000 00 01 02` au `0000 00 02 14`. Sur celle de Namur, il reste le `0000 00 01 01`. Si un élève a utilisé le nom seul, les deux lignes portent le nouveau numéro. Lui faire retrouver l’ancien numéro dans son premier annuaire, puis rétablir la fiche avec `WHERE nom_complet = 'Camille Laurent' AND ville = 'Namur'`. Relancer la lecture des deux fiches. Si les numéros sont déjà corrects, faire montrer l’information du message qui a permis de choisir la bonne ligne.

**6. Le déménagement d’Inès Moreau.** Sur son ancienne fiche, Inès habite à Namur et reçoit son courrier au 9 rue Haute, 5000 Namur. Son message indique son nouveau domicile et demande d’y recevoir les invitations.

```sql
UPDATE personne_matricule
SET ville = 'Liège',
    adresse_contact = '18 rue du Parc, 4000 Liège'
WHERE nom_complet = 'Inès Moreau';
```

Reprendre le `SELECT` des étiquettes. Le résultat dépend de ce que l’élève a enregistré.

| Modification faite sur la fiche d’Inès | Effet sur les enveloppes |
|---|---|
| La ville seule | Quatre étiquettes. Celle d’Inès porte encore le 9 rue Haute, 5000 Namur. |
| L’adresse de contact seule | Trois étiquettes. Inès habite encore à Namur d’après la colonne qui sert à sélectionner les destinataires. |
| La ville et l’adresse de contact | Quatre étiquettes. Celle d’Inès porte le 18 rue du Parc, 4000 Liège. |

Demander à l’élève de montrer le champ qui fait entrer Inès dans la liste et celui qui fournit le texte de l’étiquette. S’il manque une des deux modifications, compléter la fiche à partir du message et vérifier l’étiquette d’Inès en relançant la recherche.

**7. L’adresse de Lila Bernard.** Le message vient de `lila@mail.com`. Lila demande que la correspondance soit envoyée à `lina@mail.com`.

```sql
UPDATE personne_matricule
SET email = 'lina@mail.com'
WHERE nom_complet = 'Lila Bernard' AND email = 'lila@mail.com';
```

Reprendre la recherche guidée 3 à l’identique. Si la demande a été exécutée, elle renvoie maintenant deux contacts.

| Membre | Ville | Téléphone |
|---|---|---|
| Lina Vermeulen | Mons | 0000 00 01 04 |
| Lila Bernard | Tournai | 0000 00 01 09 |

Une seule fiche a été modifiée et le carnet contient toujours 23 membres. Demander quelle valeur a fait entrer Lila dans le résultat. Si un élève a demandé confirmation avant la mise à jour, lui faire montrer ce qui l’a décidé. Une boîte partagée peut convenir aux deux membres. Si Lila confirme sa demande, quelles informations l’accueil devra-t-il demander pour savoir qui fait la prochaine réservation ?
