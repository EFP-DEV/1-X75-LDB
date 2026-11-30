# Séance 4 · Fiche 3 — Assurer la permanence et préparer la relève

Dans phpMyAdmin, ouvrez votre carnet de 23 membres. Pour la relève, vous utiliserez les trois `SELECT` repérés à la fin de la fiche 2 et les copies de leurs résultats. [Fiche 2 — Préparer le carnet de l’association](session_04_2_carnet.md)

## Traiter les sept messages

Traitez les messages dans leur ordre de réception. Pour chaque mise à jour, écrivez puis exécutez votre `UPDATE`. Notez ensemble les trois éléments suivants.

- Le numéro du message.
- La requête exécutée.
- Le nombre de lignes modifiées indiqué par phpMyAdmin.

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

Pour la personne qui assurera la prochaine permanence, relancez à l’identique les trois `SELECT` de la fiche 2. Comparez chaque tableau affiché avec sa copie conservée avant les messages.

1. **Annuaire téléphonique.** Quels numéros ont changé ?
2. **Étiquettes de Liège.** Quelles étiquettes faut-il ajouter ou modifier pour la Fête de la musique ? Quelle adresse sera imprimée sur chacune ?
3. **Recherche par e-mail.** Qui pouvez-vous rappeler à partir de `lina@mail.com` ?

Remettez `session_04.sql` avec vos résultats. Pour les listes comparées, les lignes qui ont changé et leurs valeurs avant et après suffisent. Choisissez une différence observée, retrouvez le message concerné et expliquez comment votre requête a produit ce résultat. Si vous avez demandé une précision ou corrigé une fiche, joignez aussi la raison de votre décision et votre vérification.

Pour conclure, reprenez le message de Lila et vos deux résultats de la **Recherche par e-mail**.

1. Combien de lignes avez-vous modifiées en traitant ce message ?
2. Qui retrouviez-vous avec `lina@mail.com` avant le message ? Qui retrouvez-vous maintenant ?
3. Comment expliquez-vous ces résultats à partir de votre décision et des coordonnées affichées ?
