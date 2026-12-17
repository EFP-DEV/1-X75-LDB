# X75 : Bases de données

Ce dépôt rassemble le programme et les supports du module de bases de données des groupes **X75 A** et **X75 B**.

Le référentiel prévoit **48 heures en 12 séances de 4 heures**. Chaque groupe a trois séances en novembre, six en décembre et trois en janvier, examen compris.

Le [résumé du référentiel EFP et les objectifs du cours](referentiel.md) précisent les compétences visées.

## Le projet du module

Le projet commun repose sur une **application centrée sur les collections**, déclinable en application de collections, réseau social ou boutique pour l’atelier ADB. Son socle comprend des utilisateurs, des éléments publiés, des médias, des collections, des interactions et des crédits internes. Les thèmes, catégories et tags peuvent compléter le projet selon les besoins.

Les exercices commencent avec un même corpus de **42 documents culturels**, utilisé en séance 1 puis repris progressivement dans le module. On classe d’abord les documents librement, puis on y recherche des informations. En séance 2, le lot A des commandes fictives de la **Papeterie du Canal** sert à relever les champs, à préciser leur sens et à proposer leurs types dans Excel. La seconde partie propose les huit scénarios de l’exercice de modélisation de 2025-2026. Chaque binôme en choisit un et décrit deux tables principales, avec deux enregistrements fictifs par table, vérification et justification. Approfondir ce scénario ou en traiter un autre est facultatif. En séance 3, après la présentation de la méthode de choix des champs, la classe reprend les travaux là où les binômes les ont laissés et discute les huit scénarios. On apprend ensuite à transférer les données, à les interroger avec SQL, à les modifier, à les relier et à construire une base cohérente. Les mêmes tâches permettent de comparer les solutions et de vérifier les effets des changements. Les étudiants adaptent ensuite ce socle au sujet de leur application.

Après les exercices sur Pinterest ou Steam, huit documents du corpus alimentent un **catalogue avec une administration**. Le programme, le livret et le billet de *La Cantatrice chauve* gardent chacun leur numéro. Les comptes, statuts, dates de publication, tags et collections sont fictifs. L’extrait permet de refaire à la main un comptage, de vérifier qui a le droit de voir un brouillon et de retrouver une fiche sans tag. Dans un blog, les mêmes opérations servent à préparer un article, le publier et le retrouver par mot-clé.

À la fin du travail sur le catalogue, le modèle, le script de création, le jeu de données, les requêtes de recherche à facettes et les requêtes d’administration rédigées en cours constituent une **base utilisable en atelier ADB**. Les médias, les interactions et les crédits du [projet commun](projet.md) peuvent s’y rattacher à mesure que l’application en a besoin.

## Calendrier et plan des séances

| Séance | Thème | X75 A | X75 B | Contenus et activités |
|---|---|---|---|---|
| 1 | [Définir, classer et retrouver](session_01.md) | 04/11 | 10/11 | Classer les documents, rechercher des informations, comprendre le rôle d’une base de données et d’un SGBD. |
| 2 | [Décrire et représenter les propriétés](session_02.md) | 12/11 | 17/11 | Identifier les champs, préciser leur sens et leurs types, saisir et vérifier les deux commandes A1 et A2 dans Excel, représenter des tables. |
| 3 | [CRUD sur une seule table](session_03.md) | 19/11 | 24/11 | Présenter la méthode de choix des champs, l’appliquer lors de la correction des huit scénarios de séance 2, puis combiner les propositions pour construire la table `personne`. Pratiquer INSERT, SELECT, UPDATE et DELETE dans dix exercices courts. |
| 4 | [Structurer et manipuler](session_04.md) | 02/12 | 01/12 | Comparer les fiches par profil. Dans phpMyAdmin, ajouter et supprimer deux fiches provisoires, puis interroger un carnet de 23 membres. Traduire sept messages en mises à jour et comparer les résultats des recherches. |

### X75 A — séances 5 à 12

| Séance | Thème | Date | Contenus et activités |
|---|---|---|---|
| 5 | [Clés et relations](session_05.md) | 03/12 | Distinguer les deux Camille, numéroter les fiches et cibler une mise à jour. [Essayer les deux sens de la référence](session_05.md#les-points-de-contact) pour rattacher plusieurs adresses à une personne. Vérifier le destinataire d’un colis avec une première jointure. |
| 6 | [Manipuler les données de Pinterest](https://github.com/EFP-DEV/1-X75-LDB/blob/main/X75A_session_06_pinterest.md) | 09/12 | Début du travail sur Pinterest. |
| 7 | [Manipuler les données de Pinterest](https://github.com/EFP-DEV/1-X75-LDB/blob/main/X75A_session_06_pinterest.md#dernière-lecture-individuelle) | 10/12 | Dernière vérification individuelle des commentaires sur les épingles A et B après le déplacement d’une question. |
| 8 | [Construire le MCD et le MLD de Pinterest](https://github.com/EFP-DEV/1-X75-LDB/blob/main/X75A_session_08_pinterest.md) | 16/12 | Réunir les cinq mini-MCD de Pinterest. Dessiner et comparer quatre autres modèles en précisant les multiplicités. Traduire les quatre modèles en schémas relationnels, puis construire et vérifier le MLD de Pinterest. Justifier le choix des clés. |
| 9 | [Interroger Pinterest avec SELECT et JOIN](https://github.com/EFP-DEV/1-X75-LDB/blob/main/X75A_session_09_pinterest.md) | 17/12 | Suivre les associations du MCD et les clés du MLD pour retrouver l’auteur d’un commentaire. Distinguer les rôles avec des alias, puis compter les mentions par épingle, y compris celles qui n’en ont reçu aucune. Vérifier les résultats sur les données de la classe. |
| 10 | Modéliser les relations du catalogue | 07/01 | Construire le MCD du catalogue sous forme de diagramme de classes UML. Déduire les multiplicités des demandes de classement et de retrait, puis traduire les associations en clés et en tables pour le MLD. Comparer les effets d’une correction dans deux modèles de données. |
| 11 | Construire et exploiter le catalogue | 13/01 | Créer et remplir la base, gérer la publication, écrire les requêtes de recherche, de total et de facettes. Exporter le travail et contrôler sa restauration sur une copie. |
| 12 | Examen pratique individuel | **14/01** | Corriger les requêtes d’un catalogue, paginer et compter, administrer une publication et justifier les choix avec les résultats observés. |

**À planifier pour X75 A · Analyser les besoins du catalogue** — Expliquer l’écart entre les compteurs public et administratif. Définir les règles et le dictionnaire, puis transmettre et réimporter quatre mots-clés en CSV.

**Fiche sur les données du binôme** · [Écrire les jointures à partir du MLD de Pinterest](X75A_pinterest_jointures.md). Les cinq exercices permettent de retrouver l’auteur du deuxième commentaire sous l’épingle aimée et de compter les mentions par épingle, y compris pour celle qui n’en a reçu aucune.

### X75 B — créneaux 5 à 12

Le groupe X75 B a commencé le cours de LDB le 10/11, après deux mois sans séance de LDB en septembre et octobre. Les matinées du 12/01 et du 19/01 sont consacrées au module LPB.

| Créneau LDB | Thème | Date | Contenus et activités |
|---|---|---|---|
| 5 | [Séance 6 sur Steam — structure et MCD](https://github.com/EFP-DEV/1-X75-LDB/blob/main/X75B_session_06_steam.md) | 08/12 | Le groupe a construit la base Steam collaborative et dessiné le MCD. |
| 6 | [Séance 7 sur Steam — manipulation des données](https://github.com/EFP-DEV/1-X75-LDB/blob/main/X75B_session_06_steam.md) | 15/12 - matin | Choisir en binôme deux des sept jeux de sam et inscrire son rôle sur chacun. Créer sa propre fiche de jeu. Aimer le jeu du catalogue choisi par le partenaire, y échanger question, réponse et remerciement, puis déplacer une seconde question vers sa nouvelle fiche. |
| 7 | [Relire la base Steam](https://github.com/EFP-DEV/1-X75-LDB/blob/main/X75B_session_07_steam.md) | 15/12 - après-midi | Reprendre les lectures du matin pour retrouver l’auteur d’une réponse, les créateurs de deux jeux et un rôle. Comparer les résultats des mêmes requêtes après l’ajout de jeux, d’un compte et d’une mention. |
| 8 | Analyser les besoins du catalogue | 22/12 - matin | Expliquer l’écart entre les compteurs public et administratif. Définir les règles et le dictionnaire, puis transmettre et réimporter quatre mots-clés en CSV. |
| 9 | Modéliser les relations du catalogue | 22/12 - après-midi | Construire le MCD du catalogue sous forme de diagramme de classes UML. Déduire les multiplicités des demandes de classement et de retrait, puis traduire les associations en clés et en tables pour le MLD. Comparer les effets d’une correction dans deux modèles de données. |
| 10 | Construire le catalogue | 05/01 - après-midi | Créer les tables et leurs contraintes à partir du MLD, importer les données et vérifier les relations. |
| 11 | Exploiter le catalogue | 12/01 - après-midi | Gérer la publication, relier les fiches à leurs tags par des jointures et compter les fiches par tag. Écrire les requêtes de recherche, de total et de facettes. Exporter la base et contrôler sa restauration sur une copie. |
| 12 | Examen pratique individuel | **19/01 - après-midi** | Corriger les requêtes d’un catalogue, paginer et compter, administrer une publication et justifier les choix avec les résultats observés. |

### Couverture du référentiel

Les activités doivent permettre de réaliser les opérations, de vérifier leurs résultats et d’expliquer les choix effectués. Le [référentiel](referentiel.md) reste la référence pour les compétences obligatoires.

Au cours du travail sur les séances 6 et 7, X75 A a pratiqué la manipulation des données sur Pinterest et X75 B a construit le MCD de Steam. Lors de l’analyse des besoins, les étudiants manipulent le CSV. Ils construisent ensuite le MCD et le MLD du catalogue et comparent le modèle relationnel avec des bases documentaires, clé-valeur et graphes. Lors de la construction du catalogue, les étudiants créent le schéma, observent l’index de la clé primaire, consultent la documentation de leur outil et comparent une sauvegarde à sa restauration.

La pratique qui dépend de l’infrastructure de l’EFP reste reportée à l’atelier ADB, sous réserve de sa disponibilité. La [fiche d’exploitation](exo/catalogue/adb_exploitation.md) prévoit l’installation locale, la configuration, les comptes et leurs droits, la connexion distante chiffrée et la restauration sur une base distincte. Un résultat effectivement obtenu et une opération encore à réaliser se consignent séparément.

## Évaluation

L’épreuve pratique individuelle se déroule sur une copie du catalogue, avec deux notices supplémentaires. Elle évalue l’exploitation et la modification des données, le diagnostic et la justification des corrections.

## Liens

- [Grafikart — Apprendre SQL de A à Z (playlist YouTube)](https://www.youtube.com/playlist?list=PLjwdMgw5TTLXXpRlzDZq7d8iS6YXgnslt)
- [SQL Island](https://sql-island.informatik.uni-kl.de/) — Jeu disponible en français où l’on écrit des requêtes SQL pour s’échapper d’une île.
- [Enquête SQL](https://cours.brosseau.ovh/jeux/enquete-sql.html)

## Archives

Les supports de l’année précédente sont conservés dans le dossier [2025-2026](2025-2026/). Le programme et les supports liés depuis cette page constituent la référence pour le module en cours.
