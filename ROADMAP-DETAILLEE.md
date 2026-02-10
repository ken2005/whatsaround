# Roadmap détaillée — Refonte A–Z (nouveau repo)

Référence : **énoncé** (Plateforme de Gestion d’Événements Étudiants) + **application actuelle** (routes dans `routes/web.php`).

---

## 1. Inventaire des routes et pages actuelles

D’après `routes/web.php` et les contrôleurs/vues associés :

| # | Méthode | Route | Contrôleur / action | Vue / réponse | Rôle actuel |
|---|--------|-------|----------------------|---------------|-------------|
| 1 | GET | `/` | HomeController@index | welcome | Accueil : liste événements (à venir + passés), selon diffusion/abonnements |
| 2 | GET | `/consultest` | closure | evenement.consulter | Route de test à supprimer |
| 3 | GET | `/invitest` | closure | evenement.inviter | Route de test à supprimer |
| 4 | GET | `/creer` | EvenementController@creer | evenement.creer | Formulaire création (avec diffusion, catégories, éditeurs) |
| 5 | POST | `/docreer` | EvenementController@doCreer | redirect | Création en BDD |
| 6 | GET | `/evenement/{id}` | EvenementController@consulter | evenement.consulter | Détail + inscription/désinscription |
| 7 | POST | `/evenement/{id}/sinscrire` | EvenementController@sInscrire | redirect | Inscription (s_inscrire) |
| 8 | POST | `/evenement/{id}/enregistrer` | EvenementController@enregistrer | redirect | Favoris (enregistrer) |
| 9 | GET | `/evenements/enregistres` | EvenementController@enregistres | evenement.enregistres | Liste « événements enregistrés » (favoris) |
| 10 | GET | `/evenements/inscriptions` | EvenementController@inscriptions | evenement.inscriptions | Liste « mes inscriptions » |
| 11 | POST | `/evenement/{id}/desenregistrer` | EvenementController@desenregistrer | redirect | Retirer des favoris |
| 12 | POST | `/evenement/{id}/sedesinscrire` | EvenementController@seDesinscrire | redirect | Désinscription |
| 13 | GET | `/rechercher` | EvenementController@rechercher | evenement.recherche | Recherche (événements + profils) |
| 14 | DELETE | `/evenement/{id}` | EvenementController@supprimer | redirect | Suppression événement |
| 15 | GET | `/evenements/crees` | EvenementController@crees | evenement.crees | Événements créés (par moi + co-édités) |
| 16 | GET | `/evenement/{id}/inviter` | EvenementController@inviter | evenement.inviter | Inviter des utilisateurs (privé) |
| 17 | POST | `/evenement/{id}/inviter` | EvenementController@doInviter | redirect | Traitement invitations |
| 18 | GET | `/evenement/{id}/participants` | EvenementController@participants | evenement.participants | Liste des participants |
| 19 | GET | `/evenement/{id}/modifier` | EvenementController@modifier | evenement.modifier | Formulaire modification |
| 20 | POST | `/evenement/{id}/modifier` | EvenementController@doModifier | redirect | Traitement modification |
| 21 | GET | `/connexion` | closure | auth.login | Page connexion |
| 22 | GET | `/inscription` | closure | auth.signup | Page inscription utilisateur |
| 23 | POST | `/login` | AuthController@login | redirect | Connexion |
| 24 | POST | `/register` | AuthController@register | redirect | Inscription |
| 25 | GET | `/logout` | AuthController@logout | redirect | Déconnexion |
| 26 | GET | `/profil/{id}` | UtilisateurController@profil | user.profil | Profil utilisateur + événements + suivre |
| 27 | POST | `/suivre/{id}` | UtilisateurController@suivre | redirect | Suivre un utilisateur |
| 28 | POST | `/sedesabonner/{id}` | UtilisateurController@seDesabonner | redirect | Se désabonner |
| 29 | GET | `/abonnements` | UtilisateurController@abonnements | user.abonnements | Liste des abonnements |
| 30 | GET | `/demandes` | UtilisateurController@demandes | user.demandes | Demandes d’abonnement (profil privé) |
| 31 | POST | `/demande/{id}/accepter` | UtilisateurController@accepterDemande | redirect | Accepter demande |
| 32 | POST | `/demande/{id}/refuser` | UtilisateurController@refuserDemande | redirect | Refuser demande |
| 33 | POST | `/profil/{id}/prive` | UtilisateurController@passerPrive | redirect | Passer le profil en privé |
| 34 | POST | `/profil/{id}/public` | UtilisateurController@passerPublic | redirect | Passer le profil en public |

**Vues Blade existantes :**  
`welcome`, `evenement/consulter`, `evenement/creer`, `evenement/modifier`, `evenement/participants`, `evenement/inviter`, `evenement/inscriptions`, `evenement/enregistres`, `evenement/crees`, `evenement/recherche`, `layouts/app`, `auth/login`, `auth/signup`, `user/profil`, `user/abonnements`, `user/demandes`.

---

## 2. Cible par rapport à l’énoncé

- **Création d’événements** : titre, description, date/heure, **lieu**, **nb max participants** (sauvegarde en BDD).
- **Inscription / Désinscription** : formulaire ou auth légère ; **suivi des places restantes**.
- **Interface** : **page d’accueil** (événements à venir), **page détail** (inscription), **(optionnel) « Mes événements »**.
- **Notifications** (optionnel) : email ou Slack/Discord en cas de changement/annulation.

**À conserver (simplifier si besoin) :**  
Accueil, création, détail, inscription/désinscription, « Mes inscriptions », éventuellement « Mes événements créés », auth (login/register), modification/suppression d’un événement (créateur), liste participants.

**À retirer ou fortement simplifier :**  
Diffusion (public/privé/communautaire), catégories, éditeurs, invitations (`etre_invite`), système suivre/abonnements/demandes/profil privé-public, **enregistrer** (favoris) vs **s_inscrire** (garder uniquement s_inscrire), recherche complexe (optionnel : recherche simple par nom/lieu), routes de test (`consultest`, `invitest`).

---

## 3. Modifications à apporter (détaillées)

### 3.1 Routes (`routes/web.php`)

| Action | Détail |
|--------|--------|
| **Supprimer** | `GET /consultest`, `GET /invitest`. |
| **Conserver** | `GET /`, `GET /creer`, `POST /docreer`, `GET /evenement/{id}`, `POST .../sinscrire`, `POST .../sedesinscrire`, `GET /evenements/inscriptions`, `GET /evenements/crees`, `GET/POST /evenement/{id}/modifier`, `DELETE /evenement/{id}`, `GET /evenement/{id}/participants`, `GET /connexion`, `GET /inscription`, `POST /login`, `POST /register`, `GET /logout`. |
| **Supprimer** | `POST /evenement/{id}/enregistrer`, `POST /evenement/{id}/desenregistrer`, `GET /evenements/enregistres`, `GET /evenement/{id}/inviter`, `POST /evenement/{id}/inviter`, `GET /rechercher` (ou remplacer par une recherche simple plus tard). |
| **Supprimer** | Toutes les routes `UtilisateurController` sauf éventuellement une page profil simplifiée (voir ci‑dessous). Si on garde un « profil » minimal : `GET /profil/{id}` uniquement (affichage nom + événements créés), sans suivre/abonnements/demandes/prive/public. |
| **Grouper / nommer** | Garder des `->name(...)` cohérents pour les routes conservées. |

### 3.2 Modèle de données (migrations / BDD)

- **Table `evenement`**  
  - **Conserver :** id, nom (titre), description, date, heure, user_id, max_participants, timestamps.  
  - **Lieutenant :** un seul champ **lieu** (string) au lieu de num_rue, allee, ville, code_postal, pays.  
  - **Supprimer / ne pas créer :** diffusion_id, annonciateur, image (optionnel pour POC : peut rester pour affichage).  
  - **À prévoir :** si on garde image, garder le champ ; sinon le supprimer de la migration.

- **Tables à ne pas créer (nouveau repo) ou à supprimer / ignorer :**  
  `diffusion`, `categorie`, `etre` (event–categorie), `editer` (éditeurs), `etre_invite` (invitations), `suivre` (follow), `enregistrer` (favoris).  
  **Conserver :** `users`, `evenement`, `s_inscrire` (inscriptions aux événements).

- **Table `s_inscrire`**  
  - Conserver : evenement_id, user_id (et éventuellement created_at).  
  - Pas de changement de structure pour l’énoncé.

- **Table `users`**  
  - Pour le POC : garder name, email, password, remember_token, timestamps.  
  - Supprimer ou ignorer : image, est_prive (plus de réseau social).

### 3.3 Modèles Eloquent

- **Evenement**  
  - Fillable : nom, description, date, heure, lieu (ou adresse complète si vous gardez plusieurs champs), user_id, max_participants, image (optionnel).  
  - Relations : user (belongsTo), inscriptions (belongsToMany via s_inscrire).  
  - Supprimer : categories(), diffusion(), enregistrements() si on supprime favoris.  
  - Pas d’accès à editer, etre_invite, etc.

- **User**  
  - Conserver les champs de base.  
  - Relations : garder les événements créés et les inscriptions (evenements via s_inscrire).  
  - Supprimer : tout ce qui touche à suivre, enregistrer, demandes, est_prive.

- **Supprimer ou ne pas créer** : modèles `Categorie`, `Diffusion`, et toute référence à `Dictionnaires` (recherche complexe).

### 3.4 Contrôleurs

- **HomeController**  
  - Afficher uniquement les événements **à venir** (date >= aujourd’hui), **publics** (ou sans notion de diffusion = tous visibles).  
  - Supprimer la logique diffusion / etre_invite / suivre.  
  - Tri par date.  
  - Optionnel : une seule section « Événements à venir » (plus d’« événements d’abonnements » ni « passés » sur l’accueil si l’énoncé ne le demande pas ; les passés peuvent être exclus ou dans une autre page).

- **EvenementController**  
  - **creer()** : plus de liste `$users` pour éditeurs, plus de catégories ni diffusion. Formulaire : nom, description, date, heure, lieu, max_participants (optionnel), image (optionnel).  
  - **doCreer()** : enregistrer uniquement ces champs ; pas d’éditeurs, pas d’etre, pas d’etre_invite.  
  - **consulter()** : afficher lieu (ou adresse), places restantes (count inscriptions / max_participants). Retirer diffusion, etre_invite, suivre, editeurs, categories. Garder : créateur, inscription/désinscription, nb participants.  
  - **sInscrire()** : vérifier places restantes (max_participants), pas de vérification diffusion/invitation.  
  - **seDesinscrire()** : inchangé.  
  - **modifier()** / **doModifier()** : même simplification que création (titre, description, date, heure, lieu, max_participants) ; pas de catégories/éditeurs/diffusion.  
  - **participants()** : conserver (liste des inscrits).  
  - **supprimer()** : conserver ; supprimer les entrées enregistrer si la table existe encore, sinon seulement s_inscrire + evenement.  
  - **enregistres()** : supprimer (plus de favoris).  
  - **crees()** : conserver ( = « Mes événements » créés).  
  - **inscriptions()** : conserver ( = « Mes inscriptions »).  
  - **inviter()**, **doInviter()** : supprimer.  
  - **rechercher()** : supprimer ou remplacer par une recherche simple (nom/lieu) sans Dictionnaires ni profils.

- **AuthController**  
  - Garder login, register, logout tels quels (éventuellement retirer les Log:: si vous voulez simplifier).

- **UtilisateurController**  
  - Soit supprimer entièrement (plus de profil/suivre/abonnements/demandes).  
  - Soit garder une seule action **profil($id)** simplifiée : afficher le nom de l’utilisateur et la liste des événements qu’il a créés (pour le lien « Organisateur » depuis la page détail). Toutes les autres actions : suivre, seDesabonner, abonnements, demandes, accepter/refuser, passerPrive/Public : **supprimer**.

### 3.5 Vues Blade

- **layouts/app.blade.php**  
  - Retirer les liens : abonnements, evenements.enregistres, demandes, profil privé/public.  
  - Garder : accueil, créer un événement, Mes inscriptions, Mes événements (crees), Profil (si on garde profil), Déconnexion.  
  - Renommer / adapter le menu pour correspondre à l’énoncé (« Mes événements » = inscriptions + créés si besoin).

- **welcome.blade.php**  
  - Une seule liste « Événements à venir » (tri par date).  
  - Supprimer : evenementsAbonnements, evenementsOld (ou les déplacer ailleurs si vous voulez garder les passés).  
  - Barre de recherche : supprimer ou simple champ vers une route recherche simple.

- **evenement/creer.blade.php**  
  - Formulaire : nom, description, date, heure, **lieu** (un champ), max_participants, image (optionnel).  
  - Supprimer : diffusion, catégories, éditeurs.

- **evenement/modifier.blade.php**  
  - Même champs que création ; supprimer diffusion, catégories, éditeurs.

- **evenement/consulter.blade.php**  
  - Afficher : titre, description, date, heure, lieu, créateur (lien vers profil si conservé), places (X / max_participants), boutons S’inscrire / Se désinscrire.  
  - Retirer : diffusion, catégories, éditeurs, participants suivis, « enregistrer » (favoris).  
  - Si l’utilisateur est le créateur : lien Modifier, Supprimer.

- **evenement/inscriptions.blade.php**  
  - Conserver ( = « Mes événements » inscrits). Adapter si le modèle événement n’a plus que « lieu » (afficher lieu au lieu de num_rue, allee, ville).

- **evenement/crees.blade.php**  
  - Conserver ( = « Mes événements » créés). Même adaptation lieu.

- **evenement/enregistres.blade.php**  
  - Supprimer (plus de favoris).

- **evenement/participants.blade.php**  
  - Conserver ; afficher uniquement la liste des inscrits (pas de logique « suivis »).

- **evenement/inviter.blade.php**  
  - Supprimer.

- **evenement/recherche.blade.php**  
  - Supprimer ou remplacer par une page de recherche simple (nom + lieu).

- **user/profil.blade.php**  
  - Soit supprimer, soit version minimale : nom, liste des événements créés (liens). Pas de suivre / abonnements / demandes / privé-public.

- **user/abonnements.blade.php**, **user/demandes.blade.php**  
  - Supprimer.

- **auth/login.blade.php**, **auth/signup.blade.php**  
  - Conserver (éventuellement alléger le texte / champs).

### 3.6 Requêtes de validation

- **EvenementRequest**  
  - Règles : nom (required), description (required), date (required|date), heure (required|date_format:H:i), lieu (required|string), max_participants (nullable|integer|min:1), image (nullable|image|...).  
  - Retirer : num_rue, allee, ville, code_postal, pays, diffusion, categorie, editeur, annonciateur.

### 3.7 Divers

- **app/Core/Dictionnaires.php**  
  - Supprimer ou ne pas utiliser (recherche complexe retirée).

- **Références**  
  - Partout où on utilisait diffusion_id, categories, editeurs, etre_invite, suivre, enregistrer : les retirer (controllers, vues, modèles).

- **Images**  
  - Soit on garde un champ image (optionnel) avec une image par défaut, soit on supprime pour le POC.

---

## 4. Plan de commits (ordre recommandé, depuis le début du projet)

À appliquer dans un **nouveau dépôt** (premier commit = init du projet Laravel ou squelette).

| Ordre | Branche (GitFlow) | Commit | Fichiers / contenu principal |
|-------|-------------------|--------|------------------------------|
| 1 | main | `chore: initialisation projet Laravel` | composer create-project laravel/laravel . ; .gitignore, README minimal |
| 2 | main | `chore: ajout .env.example et documentation démarrage` | .env.example commenté, README (install, php artisan serve) |
| 3 | develop | `chore: création branche develop et workflow GitFlow` | Création develop depuis main, éventuellement docs/workflow-git.md ou CONTRIBUTING |
| 4 | develop | `feat(config): configuration YAML pour environnement` | Fichier(s) config en YAML si utilisés (ex. ci, docker) — peut venir plus tard avec Docker |
| 5 | feature/auth | `feat(auth): inscription et connexion utilisateur` | Migrations users/sessions, AuthController, routes login/register/logout, vues login/signup |
| 6 | feature/auth | `feat(auth): middleware et redirection après login` | Middleware auth, redirect intended, protection routes |
| 7 | develop | `merge feature/auth` | Merge de feature/auth dans develop |
| 8 | feature/evenements-model | `feat(data): migrations evenement et s_inscrire` | Migrations : evenement (id, nom, description, date, heure, lieu, user_id, max_participants, timestamps), s_inscrire (evenement_id, user_id) |
| 9 | feature/evenements-model | `feat(data): modèles Evenement et User avec relations` | Modèles Evenement (user, inscriptions), User (evenements créés, inscriptions) |
| 10 | develop | `merge feature/evenements-model` | Merge |
| 11 | feature/accueil | `feat(ui): page d’accueil liste des événements à venir` | HomeController simplifié, welcome.blade.php (liste à venir, tri date), layout de base |
| 12 | feature/accueil | `feat(ui): layout commun et navigation` | layouts/app.blade.php (liens accueil, créer, mes inscriptions, mes événements, profil, déconnexion) |
| 13 | develop | `merge feature/accueil` | Merge |
| 14 | feature/creation-evenements | `feat(events): formulaire création événement` | Route GET/POST creer, EvenementController@creer/doCreer, EvenementRequest (nom, description, date, heure, lieu, max_participants), vue creer.blade.php |
| 15 | feature/creation-evenements | `feat(events): sauvegarde en base et redirection` | doCreer avec validation, redirect accueil avec message succès |
| 16 | develop | `merge feature/creation-evenements` | Merge |
| 17 | feature/detail-inscription | `feat(events): page détail événement et places restantes` | consulter() avec nb inscrits / max_participants, vue consulter.blade.php (titre, description, date, heure, lieu, créateur, X/Y places) |
| 18 | feature/detail-inscription | `feat(events): inscription et désinscription` | Routes sinscrire / sedesinscrire, vérification places, messages succès/erreur |
| 19 | develop | `merge feature/detail-inscription` | Merge |
| 20 | feature/mes-evenements | `feat(ui): page Mes inscriptions` | Route evenements.inscriptions, vue inscriptions.blade.php (liste événements où je suis inscrit) |
| 21 | feature/mes-evenements | `feat(ui): page Mes événements créés` | Route evenements.crees, vue crees.blade.php (liste événements que j’ai créés) |
| 22 | develop | `merge feature/mes-evenements` | Merge |
| 23 | feature/modification-suppression | `feat(events): modification d’un événement (créateur)` | Routes GET/POST evenement/{id}/modifier, modifier(), doModifier(), vue modifier.blade.php (mêmes champs que création) |
| 24 | feature/modification-suppression | `feat(events): suppression d’un événement (créateur)` | Route DELETE evenement/{id}, supprimer(), nettoyage s_inscrire |
| 25 | feature/modification-suppression | `feat(events): page liste des participants` | Route evenement/{id}/participants, participants(), vue participants.blade.php |
| 26 | develop | `merge feature/modification-suppression` | Merge |
| 27 | feature/profil-minimal | `feat(user): page profil simplifiée (nom + événements créés)` | UtilisateurController@profil uniquement, vue user/profil.blade.php sans suivre/abonnements/demandes (ou supprimer si pas utilisé) |
| 28 | develop | `merge feature/profil-minimal` | Merge (ou skip si profil supprimé) |
| 29 | chore/cleanup | `chore: suppression routes et code inutiles (tests, favoris, recherche complexe)` | Suppression consultest, invitest, enregistrer/desenregistrer/enregistres, inviter/doInviter, rechercher ; suppression vues et logique associées |
| 30 | chore/cleanup | `chore: suppression diffusion, catégories, éditeurs, invitations` | Retirer de migrations (ou ne pas les créer), retirer des modèles/contrôleurs/vues/EvenementRequest |
| 31 | develop | `merge chore/cleanup` | Merge |
| 32 | feature/notifications | `feat(notifications): envoi email en cas de modification/annulation (optionnel)` | Listener ou job : sur update/delete événement, notifier les inscrits (email ou log). Optionnel Slack/Discord. |
| 33 | develop | `merge feature/notifications` | Merge (optionnel) |
| 34 | feature/docker | `feat(devops): Dockerfile et docker-compose` | Dockerfile (PHP, Laravel), docker-compose (app + mysql ou sqlite), .dockerignore |
| 35 | feature/docker | `feat(devops): configuration YAML pour CI` | Fichier CI (ex. .github/workflows/ci.yml) : checkout, install deps, tests, build (optionnel) |
| 36 | feature/ci | `feat(devops): pipeline d’intégration continue` | Pipeline : lint (optionnel), php unit tests, succès/échec |
| 37 | develop | `merge feature/docker` + `merge feature/ci` | Merge |
| 38 | main | `release: préparation livrable soutenance` | Merge develop → main (ou release branch → main), tag v1.0.0 |
| 39 | main | `docs: document technique et instructions` | Document technique (description, architecture, installation, pipeline, Docker), mise à jour README |

---

## 5. Synthèse : pages finales et routes cibles

Après refonte, l’application exposera au minimum :

| Page / fonction | Route(s) | Vue |
|------------------|----------|-----|
| Accueil (événements à venir) | GET / | welcome |
| Créer un événement | GET /creer, POST /docreer | evenement.creer |
| Détail + inscription/désinscription | GET /evenement/{id}, POST .../sinscrire, POST .../sedesinscrire | evenement.consulter |
| Mes inscriptions | GET /evenements/inscriptions | evenement.inscriptions |
| Mes événements (créés) | GET /evenements/crees | evenement.crees |
| Modifier un événement | GET/POST /evenement/{id}/modifier | evenement.modifier |
| Supprimer un événement | DELETE /evenement/{id} | — |
| Participants | GET /evenement/{id}/participants | evenement.participants |
| Connexion / Inscription | GET /connexion, /inscription ; POST /login, /register, /logout | auth.login, auth.signup |
| Profil (optionnel) | GET /profil/{id} | user.profil |

Routes et code liés à **consultest**, **invitest**, **enregistrer**, **inviter**, **recherche complexe**, **suivre**, **abonnements**, **demandes**, **prive/public** sont retirés pour coller à l’énoncé.

---

## 6. Ordre de travail recommandé (résumé)

1. **Nouveau repo** : init Laravel, .gitignore, README, branche develop, (optionnel) doc GitFlow.  
2. **Auth** : migrations users, login/register/logout, vues.  
3. **Données** : migrations evenement (champs simplifiés + lieu) et s_inscrire, modèles.  
4. **Accueil** : liste événements à venir + layout.  
5. **Création** : formulaire + sauvegarde.  
6. **Détail** : page + inscription/désinscription + places restantes.  
7. **Mes événements** : inscriptions + créés.  
8. **Modifier / Supprimer / Participants.**  
9. **Profil** minimal (ou suppression).  
10. **Nettoyage** : retrait de tout ce qui n’est pas dans l’énoncé.  
11. **Optionnel** : notifications (email/Slack).  
12. **DevOps** : Docker, pipeline CI, config YAML.  
13. **Doc** : document technique, README, préparation soutenance.

En suivant cette roadmap détaillée et ce plan de commits, vous couvrez toutes les modifications nécessaires par rapport à l’existant et livrez un projet aligné sur l’énoncé dans un nouveau dépôt avec un historique Git propre et GitFlow.
