# Séance 4 · Fiche 3 — Assurer la permanence et préparer la relève

Dans phpMyAdmin, ouvrez votre carnet de 23 membres. Gardez à portée de main les trois requêtes et les résultats de départ obtenus avec la [fiche 2](session_04_2_carnet.md).

## Traiter les sept messages

Traitez les messages dans leur ordre de réception. Pour chacun, écrivez votre `UPDATE`. Gardez la requête exécutée et le nombre de lignes modifiées qu’indique phpMyAdmin.

| Nº | Expéditeur | Message |
|---|---|---|
| 1 | `jules@mail.com` | « Pour me joindre, appelez désormais le 0000 00 02 11. Merci, Jules Adam. » |
| 2 | `mila@mail.com` | « Il y a une erreur dans ma fiche. La langue que je parle est le néerlandais. Mila Denis. » |
| 3 | `yara@mail.com` | « Voici mon adresse pour recevoir votre programme papier. J’habite au 11 rue du Marché, 5000 Namur. Yara Fontaine. » |
| 4 | `nina@mail.com` | « Je suis née le 15 septembre 1998. Pouvez-vous rectifier ma date de naissance ? Nina Lemaire. » |
| 5 | `camille.liege@mail.com` | « Mon nouveau numéro est le 0000 00 02 14. Merci, Camille Laurent. » |
| 6 | `ines@mail.com` | « J’ai déménagé. J’habite maintenant au 18 rue du Parc, 4000 Liège. Merci d’y envoyer mes prochaines invitations. Inès Moreau. » |
| 7 | `lila@mail.com` | « Pour me joindre, merci de m’écrire désormais à lina@mail.com. Lila Bernard. » |

## Préparer la relève

Pour la personne qui assurera la prochaine permanence, préparez l’annuaire téléphonique à jour, les étiquettes pour la Fête de la musique et les coordonnées associées à `lina@mail.com`. Relancez à l’identique les trois `SELECT` conservés avant le traitement des messages.

Comparez les deux éditions. Quels numéros ont changé dans l’annuaire ? Quelles étiquettes faut-il ajouter ou modifier, et quelle adresse sera imprimée sur chacune ? Qui peut-on rappeler à partir de l’adresse e-mail ?

Remettez `session_04.sql` avec vos résultats. Pour les listes comparées, les lignes qui ont changé et leurs valeurs avant et après suffisent. Choisissez une différence observée, retrouvez le message concerné et expliquez comment votre requête a produit ce résultat. Si vous avez demandé une précision ou corrigé une fiche, joignez aussi la raison de votre décision et votre vérification.

Pour conclure, reprenez le message de Lila. Comment la modification d’une seule fiche peut-elle faire apparaître deux personnes dans la recherche par e-mail ? Appuyez votre réponse sur les coordonnées affichées avant et après la modification.
