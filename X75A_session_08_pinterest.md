# Séance 8 — Construire le MCD et le MLD de Pinterest

X75 A · 16/12 · soir · 4 h

**Qui a écrit le deuxième commentaire sous l’épingle que j’ai aimée ?** À la fin de la séance 7, vous pouviez lire le texte de la réponse et le numéro de son auteur. Aujourd’hui, vous allez montrer sur vos modèles comment passer de votre compte à celui de l’auteur de la réponse.

Reprenez les [cinq mini-MCD des séances 6 et 7](X75A_session_06_pinterest.md). Gardez les [deux dernières lectures des commentaires de A et B](X75A_session_06_pinterest.md#dernière-lecture-individuelle) pour vérifier votre schéma.

## Première partie · Lire et dessiner des associations

### 1. Lire les cinq mini-MCD séparément

**« J’ai publié deux épingles. »** Le dessin permet-il de savoir combien d’épingles vous pouvez encore publier ?

```mermaid
classDiagram
    direction LR
    class Epingle["Épingle"]
    Utilisateur "1" -- "0..*" Epingle : publie
```

Lisez l’association dans les deux sens. Pour **un utilisateur**, combien d’épingles peut-il y avoir ? Pour **une épingle**, combien de créateurs peut-il y avoir ? La multiplicité se lit du côté de ce que vous comptez.

- **Un utilisateur peut publier zéro, une ou plusieurs épingles.** Le `0..*` se lit près d’**Épingle**. Pensez à votre compte avant la première publication, puis après la seconde.
- **Chaque épingle est publiée par un seul utilisateur.** Le `1` se lit près d’**Utilisateur**. Vos épingles A et B portent chacune le numéro de leur créateur.

Pour chacun des quatre autres dessins, retrouvez l’action que vous avez réalisée. Lisez l’association dans les deux sens et justifiez vos réponses à l’aide des multiplicités.

| Association | Questions |
|---|---|
| Utilisateur crée Tableau | Vous avez retrouvé un tableau pour votre compte. Le dessin vous autorise-t-il à en créer un deuxième ? Qui en sera le créateur ? |
| Utilisateur aime Épingle | B n’a reçu aucune mention. Deux personnes pourraient-elles aimer A ? Une même personne pourrait-elle aimer A et B ? |
| Utilisateur écrit Commentaire | Vous avez posé une question et écrit un remerciement. Combien d’auteurs faut-il retrouver pour chacun de ces deux textes ? |
| Épingle reçoit Commentaire | Quand vous avez déplacé la question de A vers B, à combien d’épingles cette question était-elle rattachée avant le déplacement ? Et après ? |

### 2. Réunir les cinq dessins en un seul MCD

```mermaid
classDiagram
    direction LR
    Utilisateur "1" -- "0..*" Tableau : crée
```

**Noms** — utilisateur, tableau

**Verbe** — créer

**Voix active** — Un utilisateur crée un tableau.

**Voix passive** — Un tableau est créé par un utilisateur.

#### Avec les cardinalités

**`0..*`**

> Un utilisateur **PEUT** (0) créer **plusieurs** (\*) tableaux.

**`1..1`**

> Un tableau **DOIT** (1) être créé par **un seul utilisateur** (1).

```mermaid
classDiagram
    direction LR
    class Epingle["Épingle"]
    Utilisateur "1" -- "0..*" Epingle : publie
```

```mermaid
classDiagram
    direction LR
    class Epingle["Épingle"]
    Utilisateur "0..*" -- "0..*" Epingle : aime
```

```mermaid
classDiagram
    direction LR
    Utilisateur "1" -- "0..*" Commentaire : écrit
```

```mermaid
classDiagram
    direction LR
    class Epingle["Épingle"]
    Epingle "1" -- "0..*" Commentaire : reçoit
```

Dessinez chaque classe une seule fois. Par exemple, les associations « crée » et « publie » partent du même rectangle **Utilisateur**. Reprenez les cinq associations en conservant chaque verbe et les deux multiplicités qui l’accompagnent.

**Deux traits relient maintenant Utilisateur et Épingle.** Sur l’épingle A de votre partenaire, montrez lequel mène à son compte et lequel mène au vôtre. Pourquoi faut-il garder les deux ?

Ajoutez dans les rectangles les identifiants et les attributs lus pendant les exercices. Pour dater chaque « J’aime », reliez le milieu de l’association « aime » par un trait en pointillés à une **classe d’association** nommée Mention, qui porte l’attribut `date`.

Vous venez de construire le **modèle conceptuel des données (MCD)** de l’exercice sous la forme d’un diagramme de classes UML. Vérifiez que vous pouvez y retrouver les cinq phrases de départ.

### 3. Dessiner quatre petits modèles

Pour chaque situation, dessinez les classes, nommez les associations et placez les multiplicités. Utilisez ensuite le cas proposé pour vérifier votre dessin.

- `0..1` signifie « zéro ou un ».
- `1` signifie « exactement un ».
- `1..*` signifie « un ou plusieurs ».
- `0..*` signifie « zéro ou plusieurs ».

#### A. Personne et passeport

Dans ce registre, on conserve uniquement les passeports en cours de validité. Une personne peut être inscrite sans passeport. Elle peut en avoir un seul à la fois. Chaque passeport appartient à une seule personne.

**Vérification.** Le passeport de Nora expire. Peut-on retirer ce passeport du registre et garder Nora ?

#### B. Service et employé

L’entreprise crée un service avant d’y affecter le premier employé. Plusieurs employés peuvent y travailler. Chaque employé doit être affecté à un seul service.

**Vérification.** Le dernier employé du service Archives passe au service Accueil. Peut-on garder les deux services ? Peut-on laisser cet employé sans affectation ?

#### C. Étudiant et cours

Pour le trimestre, un étudiant peut choisir plusieurs cours. Un cours peut accueillir plusieurs étudiants. Les comptes et les cours existent avant l’ouverture des inscriptions. On conserve la date de chaque inscription.

**Vérification.** Lina s’inscrit au dessin le lundi et à la photo le mardi. Sami s’inscrit au dessin le mercredi. Montrez où placer les trois dates. Si Lina annule ses deux inscriptions, peut-on garder son compte et le cours de photo ?

#### D. Client, commande, ligne de commande et produit

Un client peut créer son compte avant de commander, puis passer plusieurs commandes. Chaque commande appartient à un seul client. On conserve uniquement les commandes validées, qui contiennent au moins une ligne. Chaque ligne appartient à une seule commande et désigne un seul produit. Un produit peut figurer sur plusieurs lignes ou n’avoir encore jamais été commandé.

**Vérification.** Une commande contient deux carnets et trois stylos sur deux lignes. Un autre client commande cinq carnets. Où placer les quantités `2`, `3` et `5` pour qu’on puisse modifier une commande sans changer l’autre ?

### 4. Comparer les dessins

Comparez vos dessins aux modèles ci-dessous. Si deux multiplicités diffèrent, cherchez un exemple accepté par un dessin et refusé par l’autre. Quelle phrase de l’énoncé permet de trancher ?

<details>
<summary>Vérifier les multiplicités des quatre modèles</summary>

```mermaid
classDiagram
    direction LR
    class Employe["Employé"]
    class Etudiant["Étudiant"]
    class Ligne["Ligne de commande"] {
        quantité
    }
    Personne "1" -- "0..1" Passeport : possède
    Service "1" -- "0..*" Employe : regroupe
    Etudiant "0..*" -- "0..*" Cours : suit
    Client "1" -- "0..*" Commande : passe
    Commande "1" -- "1..*" Ligne : contient
    Ligne "0..*" -- "1" Produit : désigne
```

- **A.** Le `0..1` près de Passeport permet de garder Nora sans passeport. Le `1` près de Personne impose un titulaire à chaque passeport.
- **B.** Archives peut rester vide. L’employé doit toujours avoir un service.
- **C.** Le `0..*` près de Cours permet de garder le compte de Lina sans inscription. Le `0..*` près d’Étudiant permet de garder le cours de photo sans étudiant. Comme pour Mention, rattachez la classe d’association **Inscription** portant la date au milieu du trait « suit ».
- **D.** Les deux lignes qui désignent le même carnet portent chacune leur quantité. Une commande validée ne peut pas perdre sa dernière ligne.

</details>

## Deuxième partie · Passer du MCD au MLD

Le **MCD** décrit les données et leurs relations. Le **modèle logique des données (MLD)** les traduit en tables, en colonnes et en clés.

### 1. Traduire les quatre modèles en schémas relationnels

Reprenez vos quatre dessins. Pour chacun, écrivez le nom de chaque table suivi de ses colonnes entre parenthèses. Marquez `PK` à côté de la **clé primaire** qui identifie chaque ligne. Pour chaque **clé étrangère** (`FK`), tracez une flèche vers la clé qu’elle référence.

| Modèle | Comment vérifier votre schéma ? |
|---|---|
| **A. Personne et passeport** | Où placer la clé étrangère pour pouvoir retirer le passeport de Nora tout en gardant sa fiche ? Comment empêcher l’attribution de deux passeports à Nora ? |
| **B. Service et employé** | Plusieurs employés peuvent travailler aux Archives. Pourquoi placer le numéro du service dans la table des employés ? Montrez quelle valeur changer quand le dernier employé passe à l’Accueil. |
| **C. Étudiant et cours** | Représentez les trois inscriptions de Lina et Sami avec leurs dates. Pourquoi faut-il une table intermédiaire ? Montrez quelle ligne retirer si Lina renonce à la photo. |
| **D. Commande et produit** | Quels numéros relient chaque ligne à sa commande et à son produit ? Montrez où modifier la quantité de deux carnets sans changer la commande de cinq carnets. |

#### Règles de transformation

Dans ces modèles, chaque classe devient une table, ses attributs deviennent des colonnes et son identifiant devient la clé primaire.

- **Au maximum un de chaque côté (A).** Dans `passeport`, la clé étrangère `personne_id` est obligatoire (`NOT NULL`) car chaque passeport a un titulaire. Elle est unique (`UNIQUE`) car une personne ne peut avoir qu’un passeport valide.
- **Plusieurs d’un seul côté (B et D).** Placez la clé étrangère du côté « plusieurs ». Ainsi, dans `service(id PK)` et `employe(id PK, service_id FK → service.id)`, plusieurs employés peuvent partager le même numéro de service. Une ligne de commande porte deux clés étrangères, l’une vers la commande, l’autre vers le produit. La quantité appartient à la ligne.
- **Plusieurs des deux côtés (C).** Créez une table intermédiaire avec une ligne par lien. Chaque inscription contient le numéro de l’étudiant, le numéro du cours et la date d’inscription. Si un étudiant ne peut s’inscrire qu’une fois au même cours pendant le trimestre, les deux clés étrangères peuvent former ensemble la clé primaire de la table `inscription`.

### 2. Construire le MLD de Pinterest

Traduisez les cinq associations de votre MCD en schéma relationnel. Pour chacune, justifiez le choix entre une clé étrangère dans une table existante et une table intermédiaire.

Sur votre schéma, montrez où retrouver le numéro du créateur de l’épingle A de votre partenaire, votre propre numéro pour le « J’aime » et la date de cette mention. Comparez ensuite vos choix au MLD de la base de classe ci-dessous.

### 3. Vérifier le MLD de Pinterest

Voici le MLD de la base de classe. Chaque rectangle représente une table. `PK` indique sa clé primaire. Chaque flèche part de la colonne indiquée sur le trait et aboutit à l’`id` de la table visée.

```mermaid
flowchart LR
    bu["board_user<br/>PK (board_id, user_id)"]
    b["board<br/>PK id<br/>label, description, public<br/>creator_id"]
    u["user<br/>PK id<br/>nickname, full_name<br/>email, password"]
    p["pin<br/>PK id<br/>label, img_src, creator_id<br/>created_on, public"]
    l["like<br/>PK id<br/>user_id, pin_id, created_on"]
    c["comment<br/>PK id<br/>label, user_id, created_on, pin_id"]
    bu -->|board_id| b
    bu -->|user_id| u
    b -->|creator_id| u
    p -->|creator_id| u
    l -->|pin_id| p
    l -->|user_id| u
    c -->|pin_id| p
    c -->|user_id| u
```

Sur le MCD, suivez « crée » depuis un tableau. Sur le MLD, la flèche qui part de `board.creator_id` mène à `user.id`. Que chercheriez-vous en passant par `board_user` ?

<details>
<summary>Distinguer le créateur des collaborateurs</summary>

`board.creator_id` désigne le créateur. Chaque ligne de `board_user` rattache un collaborateur à un tableau. La collaboration figure dans la [structure de la base de classe](exo/session_06/session_06_pinterest.sql) en plus des cinq associations étudiées. Parmi les références représentées par les flèches, seules les deux références de `board_user` sont déclarées avec `FOREIGN KEY` dans ce fichier.

</details>

Pour chacun des quatre autres verbes du MCD, montrez sur le MLD la ou les flèches qui lui correspondent. Pour « aime », repérez les deux flèches qui partent de la table `like`. Pourquoi `pin_id` seul ne permet-il pas de savoir qui a aimé l’épingle ? Où retrouve-t-on la date de la mention ?

**Qui a écrit le deuxième commentaire sous l’épingle que j’ai aimée ?** Partez de votre numéro de compte. Sur votre MLD, montrez comment retrouver l’épingle aimée, puis ses commentaires et le pseudo de chaque auteur. Nommez les deux colonnes reliées par chaque flèche que vous suivez.

Reprenez votre dernière lecture de A. Si vous suivez la flèche qui mène au créateur de l’épingle, à qui attribuez-vous la question et la réponse ? Laquelle de ces deux lignes révèle l’erreur ? Retrouvez ensuite la question déplacée sur B. Quelle référence a changé et laquelle désigne toujours le même auteur ?

### 4. Justifier le choix des clés

Pour la règle « un utilisateur aime une épingle une seule fois », quelles colonnes doivent être uniques ensemble ? La clé primaire `id` déclarée dans la table `like` donne un numéro à chaque mention. Quel doublon une contrainte `UNIQUE` sur `(user_id, pin_id)` empêcherait-elle ? Expliquez pourquoi vos deux commentaires sous A doivent pouvoir partager ce même couple.
