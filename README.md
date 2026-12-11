# Cahier des charges --- ReadSphere : plateforme de lecture et de partage d'œuvres

## Contexte

De nombreux lecteurs souhaitent découvrir des livres, des histoires
courtes, des scénarios et des poèmes dans un seul espace. Ils utilisent
souvent plusieurs plateformes pour lire, sauvegarder leurs lectures et
échanger avec les auteurs ou les autres lecteurs. De leur côté, les
auteurs débutants ont parfois du mal à faire connaître leurs créations
et à recueillir les avis des lecteurs.

Une association ou une équipe étudiante souhaite donc développer une
application mobile qui rassemble la publication, la découverte, la
lecture et le partage d'œuvres littéraires.

## Objectif

Créer une application mobile avec Flutter permettant aux utilisateurs de
publier et de consulter des œuvres littéraires, de lire des documents,
de sauvegarder leurs passages préférés grâce au surlignage et aux
marque-pages, et d'échanger avec la communauté à travers des
commentaires.

L'application doit également permettre de télécharger certaines œuvres
pour les consulter hors connexion.

## Utilisateurs

-   **Lecteur :** découvre des œuvres, les consulte, les ajoute à ses
    favoris, les télécharge et publie des commentaires.
-   **Auteur :** publie ses propres œuvres, modifie ses publications et
    consulte les commentaires des lecteurs.
-   **Utilisateur connecté :** peut être à la fois lecteur et auteur.

L'application ne nécessite pas de compte pour consulter les pages
publiques si cette option est retenue. La connexion est nécessaire pour
publier, commenter, ajouter des favoris ou synchroniser les données
personnelles.

## Sources de données et formats

Les œuvres sont ajoutées par les utilisateurs et enregistrées sur un
service de stockage distant. Les informations descriptives sont
conservées dans une base de données.

Formats prévus pour la première version :

-   **PDF :** format principal pour les livres et documents mis en page.
-   **Texte / chapitres :** pour les histoires courtes, scénarios et
    poèmes saisis directement dans l'application.

Le format EPUB pourra être ajouté dans une version ultérieure.

Les fichiers des œuvres ne doivent pas être enregistrés directement dans
la base de données : celle-ci conserve leurs informations et leur
adresse de stockage. Les fichiers sont téléchargés sur l'appareil
uniquement lorsqu'ils sont ouverts ou lorsque l'utilisateur demande une
consultation hors connexion.

## Écrans

1.  **Accueil / Découverte :** œuvres récentes, populaires et
    recommandées.
2.  **Catégories :** liste des catégories littéraires.
3.  **Recherche :** recherche d'une œuvre ou d'un auteur.
4.  **Détail d'une œuvre :** couverture, titre, auteur, description,
    catégorie, nombre de pages ou de chapitres et actions disponibles.
5.  **Lecteur :** affichage du PDF ou du texte, navigation, surlignage,
    marque-pages et notes personnelles.
6.  **Favoris / Bibliothèque :** œuvres sauvegardées par l'utilisateur.
7.  **Téléchargements :** œuvres disponibles hors connexion.
8.  **Commentaires :** avis et discussions associés à une œuvre.
9.  **Profil :** informations de l'utilisateur, œuvres publiées et
    activité.
10. **Publication :** formulaire de création et de modification d'une
    œuvre.

## Besoins fonctionnels

1.  Afficher les œuvres dans une page d'accueil et les classer par
    catégories : roman, poésie, scénario, histoire courte,
    science-fiction, etc.
2.  Rechercher une œuvre par son titre, son auteur ou sa catégorie.
3.  Consulter la fiche détaillée d'une œuvre : couverture, titre,
    auteur, description, catégorie et informations de lecture.
4.  Permettre à un utilisateur de créer un compte, de se connecter et de
    modifier son profil.
5.  Permettre à un auteur de publier une œuvre en renseignant son titre,
    sa description, sa catégorie et sa couverture, puis en ajoutant un
    fichier PDF ou des chapitres textuels.
6.  Permettre à l'auteur de modifier ou de supprimer ses propres
    publications.
7.  Lire une œuvre dans un lecteur adapté au format du document.
8.  Dans le lecteur PDF, permettre le zoom, la navigation entre les
    pages et la sélection de texte lorsque le document le permet.
9.  Surligner un passage sélectionné avec plusieurs couleurs.
10. Ajouter une note personnelle associée à un passage ou à une page.
11. Ajouter et retirer des marque-pages pour retrouver facilement une
    page.
12. Enregistrer automatiquement la progression de lecture afin de
    reprendre à la dernière position consultée.
13. Ajouter et retirer des œuvres de la liste des favoris.
14. Télécharger une œuvre pour la consulter hors connexion.
15. Afficher les commentaires d'une œuvre et permettre aux utilisateurs
    connectés d'en publier.
16. Permettre de répondre à un commentaire et de supprimer ses propres
    commentaires.
17. Afficher le profil d'un auteur et la liste de ses publications.
18. Permettre de suivre un auteur et de retrouver ses publications dans
    un espace dédié.
19. Afficher les œuvres téléchargées et permettre de supprimer un
    téléchargement sans supprimer l'œuvre en ligne.
20. Signaler une œuvre ou un commentaire qui ne respecte pas les règles
    de la plateforme.

## Règles de gestion

-   Un utilisateur peut avoir à la fois le rôle de lecteur et celui
    d'auteur.
-   Un utilisateur ne peut modifier ou supprimer que ses propres
    publications.
-   Une œuvre doit posséder au minimum un titre, un auteur, une
    catégorie et un contenu.
-   Les fichiers des œuvres sont stockés dans un espace distant ; la
    base de données conserve leurs métadonnées et leur référence de
    stockage.
-   Une œuvre téléchargée reste disponible dans la bibliothèque en ligne
    même si l'utilisateur supprime sa copie locale.
-   Les favoris, marque-pages, notes personnelles et la progression de
    lecture sont associés au compte de l'utilisateur.
-   Les annotations personnelles sont privées par défaut et ne sont
    visibles que par leur propriétaire.
-   Un surlignage doit conserver sa position dans le document afin de
    pouvoir être retrouvé lorsque l'utilisateur rouvre l'œuvre.
-   Le surlignage de texte est disponible uniquement lorsque le contenu
    permet la sélection de texte. Pour un PDF constitué uniquement
    d'images, cette fonction peut être limitée.
-   Un utilisateur connecté peut publier plusieurs commentaires sur
    différentes œuvres, mais ne peut modifier ou supprimer que ses
    propres commentaires.
-   Les commentaires sont associés à l'œuvre concernée.
-   Un utilisateur peut ajouter ou retirer une œuvre de ses favoris à
    tout moment.
-   La suppression d'un téléchargement local ne supprime ni les favoris
    ni les annotations synchronisées.
-   Les œuvres publiées doivent être des créations de l'utilisateur, des
    œuvres autorisées ou des œuvres dont la diffusion est libre.
-   Les données personnelles et les contenus privés d'un utilisateur ne
    doivent pas être accessibles aux autres utilisateurs.

## Maquette (description des écrans)

La maquette de l'application peut reprendre l'organisation simple de
l'exemple fourni : une navigation principale en bas de l'écran et des
pages dédiées aux fonctions essentielles.

### 1 --- Accueil / Découverte

-   Barre supérieure avec le nom de l'application et une icône de
    recherche.
-   Zone « Catégories » avec des cartes illustrées.
-   Sections « Récemment publiées », « Les plus populaires » et « Pour
    vous ».
-   Barre de navigation inférieure : Accueil, Recherche, Bibliothèque,
    Profil.

### 2 --- Détail d'une œuvre

-   Bouton de retour et bouton Favoris.
-   Couverture de l'œuvre.
-   Titre, nom de l'auteur et catégorie.
-   Description et informations sur l'œuvre.
-   Bouton « Lire ».
-   Bouton « Télécharger ».
-   Accès aux commentaires.

### 3 --- Lecteur

-   Barre supérieure avec le titre de l'œuvre et un bouton de retour.
-   Zone centrale affichant la page PDF ou le chapitre.
-   Commandes de navigation (page précédente / suivante).
-   Outils de lecture : surligner, choisir une couleur, ajouter une note
    et créer un marque-page.
-   Indicateur de progression.
-   Accès aux annotations enregistrées.

### 4 --- Bibliothèque personnelle

-   Onglets ou sections : Favoris, Téléchargements, En cours de lecture.
-   Pour chaque œuvre : couverture, titre, auteur et progression.
-   Action pour retirer un favori ou supprimer un téléchargement.

### 5 --- Publication d'une œuvre

-   Champs : titre, description, catégorie et type d'œuvre.
-   Ajout d'une couverture.
-   Importation d'un fichier PDF ou saisie de chapitres.
-   Boutons « Enregistrer comme brouillon » et « Publier ».

### 6 --- Commentaires

-   Liste des commentaires associés à l'œuvre.
-   Champ de saisie pour ajouter un commentaire.
-   Possibilité de répondre à un commentaire.
-   Actions de signalement et de suppression de ses propres
    commentaires.

## Contraintes techniques et recommandations

-   **Application mobile :** Flutter et Dart.
-   **Backend :** API REST, par exemple avec Django REST Framework.
-   **Base de données :** PostgreSQL pour les comptes, les œuvres, les
    commentaires, les favoris et les annotations.
-   **Stockage des fichiers :** service de stockage distant pour les PDF
    et les couvertures.
-   **Stockage local :** base locale ou stockage sécurisé pour les
    préférences, les téléchargements et les données nécessaires au mode
    hors connexion.
-   **Lecteur PDF :** intégrer une bibliothèque Flutter compatible avec
    l'affichage et les annotations PDF.
-   **Connexion :** échanges entre Flutter et le backend via des
    requêtes HTTP.
-   **Performance :** éviter de charger tous les livres ou toutes les
    pages simultanément ; charger les listes progressivement et afficher
    les pages du document au fur et à mesure.
-   **Sécurité :** contrôler les fichiers envoyés, vérifier les droits
    de modification et protéger les données personnelles.

## Périmètre conseillé pour une première version (MVP)

Pour réaliser un projet fonctionnel dans le temps disponible, la
première version doit se concentrer sur les fonctions essentielles :

1.  Inscription, connexion et profil.
2.  Affichage, recherche et consultation des œuvres.
3.  Publication d'une œuvre au format PDF ou sous forme de texte.
4.  Lecture PDF et lecture des chapitres textuels.
5.  Favoris et progression de lecture.
6.  Commentaires.
7.  Surlignage et marque-pages.
8.  Téléchargement hors connexion dans une version simplifiée.

Les fonctionnalités de suivi des auteurs, de recommandations
personnalisées, de réponses imbriquées aux commentaires et la prise en
charge EPUB pourront être ajoutées dans une version ultérieure.

## Résultat attendu

À la fin du projet, l'utilisateur doit pouvoir découvrir une œuvre,
consulter sa fiche, la lire, sauvegarder sa progression, retrouver ses
favoris et ses annotations, télécharger le document pour une lecture
hors connexion et échanger avec les autres membres. Un auteur doit
pouvoir publier et gérer ses propres créations depuis l'application.
