# X75 : Bases de données

Ce dépôt rassemble le programme et les supports du module de bases de données des groupes **X75 A** et **X75 B**.

Le module comprend **48 heures : 12 séances de 4 heures**, dont 10 séances d’apprentissage, une séance de questions ou consacrée aux index et un examen pratique individuel.

Le [résumé du référentiel EFP et les objectifs du cours](referentiel.md) précisent les compétences visées.

## Le projet du module

Le projet commun repose sur une **application centrée sur les collections**, déclinable en application de collections, réseau social ou boutique pour l’atelier ADB. Son socle comprend des utilisateurs, des éléments publiés, des médias, des collections, des interactions et des crédits internes. Les thèmes, catégories et tags peuvent compléter le projet selon les besoins.

Les exercices commencent avec un même corpus de **42 documents culturels**, utilisé en séance 1 puis repris progressivement dans le module. On classe d’abord les documents librement, puis on y recherche des informations. En séance 2, le lot A des commandes fictives de la **Papeterie du Canal** sert à relever les champs, à préciser leur sens et à proposer leurs types dans Excel. La seconde partie propose les huit scénarios de l’exercice de modélisation de 2025-2026. Chaque binôme en choisit un et décrit deux tables principales, avec deux enregistrements fictifs par table, vérification et justification. Approfondir ce scénario ou en traiter un autre est facultatif. Aucun devoir n’est demandé ; les travaux, même inachevés, sont repris lors de la correction collective des huit scénarios en séance 3, après la méthode de choix des champs. On apprend ensuite à transférer les données, à les interroger avec SQL, à les modifier, à les relier et à construire une base cohérente. Les mêmes tâches permettent de comparer les solutions et de vérifier les effets des changements. Les étudiants adaptent ensuite ce socle au sujet de leur application.

À partir de la séance 6, huit documents du corpus alimentent un **catalogue avec une administration**. Le programme, le livret et le billet de *La Cantatrice chauve* gardent chacun leur numéro. Les comptes, statuts, dates de publication, tags et collections sont fictifs. L’extrait permet de refaire à la main un comptage, de vérifier qui a le droit de voir un brouillon et de retrouver une fiche sans tag. Dans un blog, les mêmes opérations servent à préparer un article, le publier et le retrouver par mot-clé.

À la fin de la séance 10, le modèle, le [script de création](exo/catalogue_structure.sql), le [jeu de données](exo/catalogue_donnees.sql), les [requêtes de recherche à facettes](exo/catalogue_recherche.sql) et les requêtes d’administration rédigées en cours constituent une **base utilisable en atelier ADB**. Les médias, les interactions et les crédits du [projet commun](projet.md) peuvent s’y rattacher à mesure que l’application en a besoin.

## Calendrier et plan des séances

| Séance | Thème | X75 A | X75 B | Contenus et activités |
|---|---|---|---|---|
| 1 | [Définir, classer et retrouver](session_01.md) | 04/11 | 10/11 | Classer les documents, rechercher des informations, comprendre le rôle d’une base de données et d’un SGBD. |
| 2 | [Décrire et représenter les propriétés](session_02.md) | 12/11 | 17/11 | Identifier les champs, préciser leur sens et leurs types, saisir et vérifier les deux commandes A1 et A2 dans Excel, représenter des tables. |
| 3 | [CRUD sur une seule table](session_03.md) | 19/11 | 24/11 | Présenter la méthode de choix des champs, l’appliquer lors de la correction des huit scénarios de séance 2, puis combiner les propositions pour construire la table `personne`. Pratiquer INSERT, SELECT, UPDATE et DELETE dans dix exercices courts. |
| 4 | [Structurer et manipuler](session_04.md) | 25/11 | 01/12 | Comparer les fiches par profil. Dans phpMyAdmin, ajouter et supprimer deux fiches provisoires, puis interroger un carnet de 23 membres. Traduire sept messages en mises à jour et comparer les résultats des recherches. |
| 5 | [Clés et relations](session_05.md) | 26/11 | 08/12 | Distinguer les deux Camille, numéroter les fiches et cibler une mise à jour. [Essayer les deux sens de la référence](session_05.md#les-points-de-contact) pour rattacher plusieurs adresses à une personne. Vérifier le destinataire d’un colis avec une première jointure. |
| 6 | [Interroger plusieurs tables](session_06.md) | 02/12 | 15/12 - matin | Trouver les deux colonnes qui relient chaque fiche du catalogue à son responsable. Trier et paginer les publications, puis compter les fiches par support ou par responsable, y compris un compte à zéro. |
| 7 | [Analyser les besoins du catalogue](session_07.md) | 03/12 | 15/12 - après-midi | Expliquer l’écart entre les compteurs public et administratif. Définir les règles et le dictionnaire, puis transmettre et réimporter quatre mots-clés en CSV. |
| 8 | [Modéliser les relations du catalogue](session_08.md) | 09/12 | 22/12 - matin | Construire le MCD avec Merise. Déduire les cardinalités des demandes de classement et de retrait. Comparer les effets d’une correction dans deux modèles de données. |
| 9 | [Passer aux tables et normaliser](session_09.md) | 10/12 | 22/12 - après-midi | Construire le MLD. Séparer fiche, mot-clé et attribution, justifier les clés composées, puis vérifier par des lectures que les informations sont conservées. |
| 10 | [Construire et exploiter le catalogue](session_10.md) | 16/12 | 05/01 | Créer et remplir la base, gérer la publication, écrire les requêtes de recherche, de total et de facettes. Exporter le travail et contrôler sa restauration sur une copie. |
| 11 | [Questions et révision du catalogue](session_11.md) | 17/12 | 12/01 | Résoudre une difficulté rencontrée ou corriger une requête qui vise les mauvaises lignes. Selon les questions, examiner le plan d’une requête avec un index. |
| 12 | [Examen pratique individuel](session_12.md) | 07/01 | **19/01 - à confirmer** | Corriger les requêtes d’un catalogue, paginer et compter, administrer une publication et justifier les choix avec les résultats observés. |

### Couverture du référentiel

Les activités doivent permettre de réaliser les opérations, de vérifier leurs résultats et d’expliquer les choix effectués. Le [référentiel](referentiel.md) reste la référence pour les compétences obligatoires.

Le CSV est manipulé en séance 7. Le dessin du MCD et la comparaison avec des bases documentaires, clé-valeur et graphes se font en séance 8. En séance 10, les étudiants construisent le schéma, observent l’index de la clé primaire, consultent la documentation de leur outil et comparent une sauvegarde à sa restauration. La séance 11 reste une révision. La lecture d’un plan avec `EXPLAIN` est un approfondissement facultatif de l’index déjà rencontré.

La pratique qui dépend de l’infrastructure de l’EFP reste reportée à l’atelier ADB, sous réserve de sa disponibilité. La [fiche d’exploitation](exo/adb_exploitation.md) prévoit l’installation locale, la configuration, les comptes et leurs droits, la connexion distante chiffrée et la restauration sur une base distincte. Un résultat effectivement obtenu et une opération encore à réaliser se consignent séparément.

## Évaluation

La séance 11 permet de répondre aux questions et de reprendre les difficultés ; les index sont abordés selon l’avancement de la classe.

L’[épreuve pratique individuelle](session_12.md) se déroule sur une copie du catalogue, avec deux notices supplémentaires. Elle évalue l’exploitation et la modification des données, le diagnostic et la justification des corrections.

## Archives

Les supports de l’année précédente sont conservés dans le dossier [2025-2026](2025-2026/). Le programme et les supports liés depuis cette page constituent la référence pour le module en cours.
