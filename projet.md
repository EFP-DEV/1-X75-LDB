# Projet commun du module LDB

Le projet repose sur une application centrée sur les collections. Les étudiants choisissent un sujet qui les intéresse et développent une application de collections, un réseau social de type Facebook ou Instagram, ou une boutique. Les étudiants sans idée de projet peuvent partir d’un exemple fourni.

## Socle commun

Les différentes applications partagent les mêmes éléments :

- **Utilisateurs** : profils, publications et compte de crédits internes.
- **Éléments publiés** : livres, mangas, restaurants, publications ou produits, avec un titre, une description et un utilisateur responsable.
- **Médias** : photos et vidéos hébergées sur un service externe, comme YouTube ou Cloudinary, et référencées par leur URL.
- **Collections** : ensembles d’éléments appartenant à un utilisateur, comme une liste de lecture, des favoris, un panier ou une liste d’emprunts.
- **Interactions** : mentions « j’aime », commentaires et abonnements entre utilisateurs, selon les besoins du projet.
- **Crédits internes** : coût des éléments et historique des mouvements liés aux échanges.

Les collections constituent le point commun du backend et du frontend : créer une collection, y ajouter des éléments, les consulter, les retirer et, lorsque cela s’applique, confirmer un échange.

## Déclinaisons possibles

| Application | Utilisation du socle commun |
|---|---|
| Application de collections | Organiser, conserver, partager ou emprunter des éléments autour d’un intérêt : livres, mangas, restaurants, etc. |
| Réseau social | Publier des textes, des photos et des vidéos, suivre des utilisateurs, aimer et commenter des publications. |
| Boutique | Publier des produits, constituer un panier et effectuer des échanges en crédits internes. |

Les règles propres à chaque usage complètent la structure commune : quantités dans un panier, ordre des éléments dans une collection, dates et retours pour les emprunts, disponibilité pour les échanges.

## Médias et crédits

La base conserve les références et les métadonnées des médias : type, URL, texte alternatif ou légende et position dans la publication. Les fichiers restent hébergés par le service externe. Pour la première version, les étudiants peuvent renseigner directement leurs URL. Supprimer une référence dans la base ne supprime pas le fichier hébergé.

Les crédits internes fournissent un mécanisme commun pour les échanges. Un coût nul permet les usages gratuits. Un achat dépense des crédits ; un emprunt peut en réserver, puis les libérer au retour, selon les règles retenues.

Chaque mouvement est enregistré dans un historique. La confirmation d’un échange vérifie le solde et la disponibilité, conserve le coût convenu et applique les changements dans une transaction. Les paiements réels et les intégrations comme Stripe restent des extensions facultatives.

## Utilisation dans le cours

Le même projet accompagne la progression : organiser les données, les rechercher et les modifier, relier les tables, observer les anomalies, normaliser, modéliser, poser les contraintes et maintenir la base. Les étudiants réalisent les opérations, vérifient leurs résultats et expliquent leurs choix, conformément au référentiel.

Les collections et les interactions offrent des situations concrètes pour étudier les relations un-à-plusieurs et plusieurs-à-plusieurs, les tables d’association, l’unicité, les agrégations et les règles de suppression. Les thèmes et les catégories deviennent des extensions facultatives ; leur définition ne conditionne plus l’entrée dans le projet.

## Données de départ et reprise en séance 2

Les exercices du cours utilisent d’abord le [corpus commun de 42 documents culturels](asset/session_01/README.md). Chaque document sert de point de départ à une fiche d’élément à publier dans l’application. Son numéro permet de le retrouver d’une séance à l’autre. Deux documents consacrés à la même œuvre restent deux éléments distincts : le programme, le livret DVD et le billet de *La Cantatrice chauve* conservent ainsi les numéros 12, 13 et 17.

Pour la séance 2, chaque groupe dispose des éléments suivants :

- les 42 documents et leurs descriptions dans le [support HTML](exo/session_01/session_01.html) ;
- son fichier `observations-classement.md`, avec les réponses justifiées aux [treize questions de la séance 1](session_01.md#5-rechercher-dans-le-classement) et les trois inventaires de comptage ;
- les noms et les règles des regroupements, ainsi que les documents difficiles à placer.

La [séance 2](session_02.md) utilise les [commandes fictives de la Papeterie du Canal](exo/session_02/session_02_documents.html), distribuées en quatre lots. Les binômes construisent dans Excel un dictionnaire des données : une ligne décrit un champ, d’abord avec son nom et un exemple exact. Les personnes et les articles de cet exercice sont distincts de ceux du corpus culturel.

L’[exercice](exo/session_02/session_02.md) fait préciser le sens des champs avant de choisir leurs types. Les nouvelles références, coordonnées, longueurs et saisies mettent ensuite les propositions à l’épreuve. Les étudiants expliquent les conséquences, ajustent leurs règles et vérifient leurs choix sur les documents. Une information manquante n’est pas inventée. Un autre binôme relit les définitions et applique les règles ; une propriété du corpus culturel permet ensuite de reprendre la même démarche.

La séance 2 produit `papeterie_champs.xlsx`, avec le dictionnaire dans `champs` et les propositions, observations et justifications dans `decisions`. En séance 3, les étudiants apprennent à justifier le choix d’un champ, appliquent la méthode lors de la correction collective des huit scénarios, puis combinent leurs propositions et pratiquent le CRUD sur une seule table. Les clés et les relations sont formalisées en séance 5. Lors des [séances 6 et 7](X75A_session_06_pinterest.md), les étudiants du groupe X75 A ont manipulé les données de Pinterest. Le MCD reste à dessiner. Le groupe X75 B a construit la structure et le MCD de [Steam](X75B_session_06_steam.md). La manipulation des données reste à pratiquer. En [séance 8](X75B_session_08_steam.md#transmettre-quatre-mots-clés), l’export puis la réimportation de quatre mots-clés en CSV permettent de vérifier les identifiants, les accents et les conventions de lecture du fichier.

La reprise des 42 documents en tableaux se fait progressivement. Le corpus complet et ses descriptions restent conservés, y compris les mentions nécessaires aux treize questions : prix et monnaie, référence imprimée, inscription, logo, puissance du moteur, durée, placement et année. Les transcriptions conservent les signes, les unités et la précision des sources. Les réponses et les inventaires de la séance 1 servent de référence lorsque les tableaux couvrent les documents concernés ; on ne compare pas le comptage d’un extrait au total du corpus. Les regroupements permettront de décrire des collections et les documents qu’elles réunissent.

Le [lot de la séance 7](exo/catalogue/catalogue_donnees.sql) reprend huit documents et fournit les données fictives de fonctionnement du catalogue. L’utilisateur responsable d’une fiche peut ainsi publier un document consacré à un autre artiste. La date de publication sert à trier les nouveautés du site, même si le concert décrit est ancien. À la fin de la [séance 10](session_10.md), la rédaction peut créer et publier des fiches, les classer dans des collections et proposer une recherche paginée avec des compteurs par support et par tag. Les médias, les interactions et les crédits prolongent ce noyau en fonction des besoins du projet d’atelier.

Le [programme](index.md) organise cette progression selon les compétences du [référentiel](referentiel.md).
