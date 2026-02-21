# Documentation projet — Refonte plateforme événements étudiants

Document unique regroupant la **roadmap**, le **détail des modifications** et l’**organisation Agile à 3 devs** pour refaire l’application de A à Z dans un nouveau dépôt Git (énoncé DevOps + gestion d’événements).

---

## Sommaire

1. [Vue d’ensemble et livrables](#1-vue-densemble-et-livrables)
2. [Phases du projet (roadmap)](#2-phases-du-projet-roadmap)
3. [Inventaire et cible technique](#3-inventaire-et-cible-technique)
4. [Modifications à apporter (détail)](#4-modifications-à-apporter-détail)
5. [Organisation Agile à 3 devs](#5-organisation-agile-à-3-devs)
6. [Historique des commits (équipe)](#6-historique-des-commits-équipe)
7. [Synthèse et annexes](#7-synthèse-et-annexes)

---

## 1. Vue d’ensemble et livrables

**Objectif :** Refaire l’application de A à Z dans un **nouveau dépôt Git**, en l’alignant sur l’énoncé (Plateforme de Gestion d’Événements Étudiants + DevOps).

### 1.1 Critères d’évaluation (énoncé)

| Critère | Poids |
|---------|--------|
| Qualité du code & respect du workflow Git | 30 % |
| Implémentation des pipelines CI/CD | 25 % |
| Fonctionnalités de base de l’application | 25 % |
| Documentation & soutenance | 20 % |

### 1.2 Checklist livrables

| Livrable | Statut |
|----------|--------|
| Répertoire Git (nouveau repo dédié) | ☐ |
| Workflow GitFlow (main / develop / feature/*) | ☐ |
| Historique de commits cohérent | ☐ |
| Fichiers de configuration (YAML, etc.) | ☐ |
| Au moins un pipeline d’intégration continue | ☐ |
| (Optionnel) Déploiement automatique | ☐ |
| Conteneurisation (Dockerfile + docker-compose) | ☐ |
| Document technique (description, architecture, installation, pipeline, Docker) | ☐ |
| Soutenance 15 min (pitch + démo + technique + Q/R) | ☐ |

---

## 2. Phases du projet (roadmap)

### Vue d’ensemble des phases

| Phase | Thème | Priorité | Critères énoncé |
|-------|--------|----------|------------------|
| **0** | Nouveau repo & GitFlow | Obligatoire | Qualité code & Git (30 %) |
| **1** | Fondations & stack | Obligatoire | — |
| **2** | Fonctionnalités métier | Obligatoire | Fonctionnalités (25 %) |
| **3** | DevOps (CI/CD, Docker) | Obligatoire | Pipelines CI/CD (25 %) |
| **4** | Doc & soutenance | Obligatoire | Documentation & soutenance (20 %) |

---

### Phase 0 — Nouveau dépôt Git et GitFlow

- [ ] Créer un **nouveau dépôt** (GitHub / GitLab) — ne pas repartir de l’ancien repo.
- [ ] Cloner en local, ajouter `.gitignore`, `README.md` minimal, éventuellement `LICENSE`.
- [ ] **Branches permanentes :** `main` (stable), `develop` (intégration).
- [ ] **Branches de travail :** `feature/*`, éventuellement `bugfix/*`, `release/*`, `hotfix/*`.
- [ ] Règles : commits cohérents (un commit = une intention claire), pas de push direct sur `main`.
- [ ] Documenter le workflow dans `README` ou `CONTRIBUTING.md` / `docs/workflow-git.md`.

---

### Phase 1 — Fondations de l’application

- [ ] **Stack :** choisir une stack (ex. Laravel + Blade, ou API + front) et s’y tenir ; BDD recommandée (SQLite dev, MySQL/PostgreSQL prod).
- [ ] **Structure :** dossiers clairs, config en YAML où pertinent (CI, Docker), `.env.example` documenté.
- [ ] **Modèle de données minimal :** événements (titre, description, date/heure, lieu, nb max participants), utilisateurs, inscriptions (lien user ↔ événement).
- [ ] **Auth légère :** formulaire basique ou login/mot de passe pour associer les inscriptions à un utilisateur.

---

### Phase 2 — Fonctionnalités métier (énoncé)

- [ ] **Création d’événements :** formulaire (titre, description, date/heure, lieu, nb max participants), validation, sauvegarde en BDD.
- [ ] **Inscription / Désinscription :** sur la page détail, boutons S’inscrire / Se désinscrire, **suivi des places restantes** (ex. « 12 / 20 places »).
- [ ] **Interface :** page d’accueil (liste événements à venir), page détail (inscription), optionnel « Mes événements » (inscriptions + créés).
- [ ] **Notifications (optionnel) :** email ou Slack/Discord en cas de changement (horaire, lieu, annulation).

---

### Phase 3 — DevOps

- [ ] **Conteneurisation :** Dockerfile, docker-compose (app + BDD), config YAML ; documenter `docker-compose up` dans le README.
- [ ] **Pipeline CI :** au moins un pipeline (checkout, deps, lint optionnel, tests, build optionnel), déclenché sur push / MR.
- [ ] **(Optionnel)** Déploiement automatique (local ou cloud) ; le décrire dans la doc.

---

### Phase 4 — Documentation et soutenance

- [ ] **Document technique :** description du projet, stack, schéma d’architecture, instructions d’installation et d’utilisation, présentation du pipeline, conteneurisation.
- [ ] **Soutenance 15 min :** pitch du besoin (2–3 min), démo (5–7 min), explications techniques (3–5 min), Q/R.
- [ ] **(Bonus)** Slides, démo du flow DevOps (push → pipeline, déploiement).

---

## 3. Inventaire et cible technique

Référence : **application actuelle** (`routes/web.php` + contrôleurs/vues).

### 3.1 Inventaire des routes actuelles

| # | Méthode | Route | Contrôleur / action | Rôle actuel |
|---|--------|-------|---------------------|-------------|
| 1 | GET | `/` | HomeController@index | Accueil (événements à venir + passés, diffusion/abonnements) |
| 2 | GET | `/consultest` | closure | Route de test → **supprimer** |
| 3 | GET | `/invitest` | closure | Route de test → **supprimer** |
| 4 | GET | `/creer` | EvenementController@creer | Création (avec diffusion, catégories, éditeurs) |
| 5 | POST | `/docreer` | EvenementController@doCreer | Création en BDD |
| 6 | GET | `/evenement/{id}` | EvenementController@consulter | Détail + inscription/désinscription |
| 7 | POST | `/evenement/{id}/sinscrire` | EvenementController@sInscrire | Inscription |
| 8 | POST | `/evenement/{id}/enregistrer` | EvenementController@enregistrer | Favoris → **supprimer** |
| 9 | GET | `/evenements/enregistres` | EvenementController@enregistres | Favoris → **supprimer** |
| 10 | GET | `/evenements/inscriptions` | EvenementController@inscriptions | Mes inscriptions ✓ |
| 11 | POST | `/evenement/{id}/desenregistrer` | EvenementController@desenregistrer | Favoris → **supprimer** |
| 12 | POST | `/evenement/{id}/sedesinscrire` | EvenementController@seDesinscrire | Désinscription ✓ |
| 13 | GET | `/rechercher` | EvenementController@rechercher | Recherche complexe → **supprimer** |
| 14 | DELETE | `/evenement/{id}` | EvenementController@supprimer | Suppression ✓ |
| 15 | GET | `/evenements/crees` | EvenementController@crees | Mes événements créés ✓ |
| 16–17 | GET/POST | `/evenement/{id}/inviter` | inviter / doInviter | Invitations → **supprimer** |
| 18 | GET | `/evenement/{id}/participants` | EvenementController@participants | Liste participants ✓ |
| 19–20 | GET/POST | `/evenement/{id}/modifier` | modifier / doModifier | Modification ✓ |
| 21–25 | GET/POST | `/connexion`, `/inscription`, `/login`, `/register`, `/logout` | AuthController | Auth ✓ |
| 26–34 | GET/POST | `/profil/{id}`, suivre, abonnements, demandes, prive/public | UtilisateurController | Profil/social → **simplifier** (profil minimal uniquement) |

### 3.2 Cible par rapport à l’énoncé

- **À conserver (simplifier si besoin) :** Accueil, création, détail, inscription/désinscription, Mes inscriptions, Mes événements créés, auth, modification/suppression (créateur), liste participants, profil minimal (nom + événements créés).
- **À retirer :** diffusion (public/privé/communautaire), catégories, éditeurs, invitations, suivre/abonnements/demandes/profil privé-public, **enregistrer** (favoris), recherche complexe, routes de test.

---

## 4. Modifications à apporter (détail)

### 4.1 Routes (`routes/web.php`)

- **Supprimer :** `/consultest`, `/invitest`, enregistrer/desenregistrer/enregistres, inviter/doInviter, rechercher ; toutes les routes UtilisateurController sauf éventuellement `GET /profil/{id}`.
- **Conserver :** `/`, `/creer`, `/docreer`, `/evenement/{id}`, sinscrire, sedesinscrire, evenements/inscriptions, evenements/crees, evenement/{id}/modifier, DELETE evenement/{id}, evenement/{id}/participants, connexion/inscription/login/register/logout, optionnel profil/{id}.
- Garder des `->name(...)` cohérents.

### 4.2 Modèle de données (migrations / BDD)

- **Table `evenement` :** id, nom (titre), description, date, heure, **lieu** (un seul champ string), user_id, max_participants, timestamps. Supprimer / ne pas créer : diffusion_id, annonciateur ; image optionnel.
- **Tables à ne pas créer :** diffusion, categorie, etre, editer, etre_invite, suivre, enregistrer.
- **Conserver :** users, evenement, s_inscrire (evenement_id, user_id).
- **Table `users` :** garder name, email, password, remember_token, timestamps ; supprimer image, est_prive si présents.

### 4.3 Modèles Eloquent

- **Evenement :** fillable (nom, description, date, heure, lieu, user_id, max_participants, image optionnel), relations user(), inscriptions() ; supprimer categories(), diffusion(), enregistrements().
- **User :** relations événements créés + inscriptions ; supprimer tout ce qui touche à suivre, enregistrer, demandes, est_prive.
- Ne pas créer / supprimer : Categorie, Diffusion, Dictionnaires.

### 4.4 Contrôleurs

- **HomeController :** uniquement événements à venir (date >= aujourd’hui), tri par date ; retirer logique diffusion/etre_invite/suivre.
- **EvenementController :** creer/doCreer sans diffusion/catégories/éditeurs (champs : nom, description, date, heure, lieu, max_participants) ; consulter avec lieu et places restantes, sans diffusion/editeurs/categories ; sInscrire avec uniquement vérification places ; supprimer enregistres(), inviter(), doInviter(), rechercher() ; garder modifier, doModifier, supprimer, participants, crees, inscriptions.
- **AuthController :** garder login, register, logout.
- **UtilisateurController :** garder uniquement profil($id) simplifié (nom + événements créés) ou supprimer le reste (suivre, abonnements, demandes, prive/public).

### 4.5 Vues Blade

- **layouts/app :** retirer abonnements, evenements.enregistres, demandes, profil privé/public ; garder accueil, créer, Mes inscriptions, Mes événements (crees), Profil, Déconnexion.
- **welcome :** une seule liste « Événements à venir » ; retirer evenementsAbonnements, evenementsOld ; recherche optionnelle simple.
- **evenement/creer et modifier :** formulaire avec nom, description, date, heure, lieu, max_participants (optionnel image) ; retirer diffusion, catégories, éditeurs.
- **evenement/consulter :** titre, description, date, heure, lieu, créateur, places (X / max), S’inscrire / Se désinscrire ; retirer diffusion, catégories, éditeurs, favoris.
- **evenement/inscriptions, crees, participants :** conserver ; adapter affichage lieu si besoin.
- **Supprimer :** evenement/enregistres, evenement/inviter, evenement/recherche, user/abonnements, user/demandes (ou garder profil minimal).

### 4.6 Validation (EvenementRequest)

- Règles : nom (required), description (required), date (required|date), heure (required|date_format:H:i), lieu (required|string), max_participants (nullable|integer|min:1), image (nullable|image|...).
- Retirer : num_rue, allee, ville, code_postal, pays, diffusion, categorie, editeur, annonciateur.

### 4.7 Divers

- Supprimer / ne pas utiliser `app/Core/Dictionnaires.php`.
- Retirer toutes les références à diffusion_id, categories, editeurs, etre_invite, suivre, enregistrer.

---

## 5. Organisation Agile à 3 devs

### 5.1 Règles d’équipe

**Convention de commits :**
- Format : `type(scope): message` (ex. `feat(auth): ajout page de connexion`).
- Types : `feat`, `fix`, `chore`, `docs`, `refactor`, `test`. Scope : `auth`, `events`, `ui`, `data`, `devops`, `docs`.
- Message : impératif, court, en français. Auteur : commit signé par le dev (ou Co-authored-by).

**Branches (GitFlow) :**
- **main** : livrable stable. **develop** : intégration continue.
- **feature/xxx** : une branche par user story ou petit groupe (créée depuis develop, merge vers develop).
- **release/1.0** : optionnel avant merge dans main.

**Répartition type :**
- **Dev A :** auth, utilisateur, profil, layout.
- **Dev B :** modèle événements, CRUD événements (création, détail, modification, suppression), inscriptions.
- **Dev C :** accueil, listes (mes inscriptions, mes événements), DevOps (Docker, CI), doc.

Travail **en parallèle** dès que les dépendances le permettent.

### 5.2 Sprints et user stories

| Sprint | Objectif | User stories |
|--------|----------|--------------|
| **Sprint 0** | Setup projet, repo, workflow | US0.1 Init Laravel et docs, US0.2 GitFlow et branche develop |
| **Sprint 1** | Fondations : auth + données | US1.1 Inscription/connexion, US1.2 Modèle événements + inscriptions |
| **Sprint 2** | Cœur métier : voir et créer | US2.1 Page d’accueil, US2.2 Création d’événement, US2.3 Détail + inscription/désinscription |
| **Sprint 3** | Compléter + nettoyage | US3.1 Mes inscriptions / Mes événements, US3.2 Modifier / Supprimer / Participants, US3.3 Profil minimal, US3.4 Nettoyage |
| **Sprint 4** | Livrable DevOps + doc | US4.1 Docker, US4.2 Pipeline CI, US4.3 Documentation et release |

### 5.3 Qui fait quoi (récapitulatif)

| Domaine | Dev A | Dev B | Dev C |
|---------|--------|--------|--------|
| Setup / GitFlow | Init, develop | .env, README | CONTRIBUTING, workflow |
| Auth | Migrations, controller, vues, middleware | — | — |
| Data (events) | — | Migrations, modèles Evenement / User | — |
| Accueil / layout | Layout, nav | — | HomeController, welcome |
| Création événement | — | Routes, controller, request, vue creer | — |
| Détail + inscription | — | consulter, sInscrire, seDesinscrire | — |
| Mes inscriptions / créés | — | — | inscriptions, crees |
| Modifier / Supprimer / Participants | — | modifier, supprimer, participants | — |
| Profil | Profil controller + vue | — | — |
| Cleanup | — | Modèles / contrôleurs | Routes / vues |
| DevOps | — | — | Docker, CI, config YAML |
| Doc / release | Doc technique | README | Merge release |

### 5.4 Bonnes pratiques Agile

- **Daily :** indiquer branche + US pour éviter doublons.
- **Merge request :** une MR par feature branch, relecture par au moins un autre dev avant merge dans develop.
- **Intégration :** tirer `develop` souvent, merger tôt pour limiter les conflits.
- **Sprint review :** démo en fin de sprint sur develop.
- **Rétro :** ajuster répartition ou taille des user stories si besoin.

---

## 6. Historique des commits (équipe)

### Sprint 0 — Setup

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 1 | main | Dev A | `chore: initialisation projet Laravel` |
| 2 | main | Dev B | `chore: ajout .env.example et documentation démarrage` |
| 3 | main | Dev C | `docs: workflow GitFlow et CONTRIBUTING` |
| 4 | develop | Dev A | `chore: création branche develop depuis main` |

### Sprint 1 — Auth (Dev A) + Data (Dev B)

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 5–8 | feature/auth | Dev A | `feat(auth): migrations users et sessions` ; `AuthController login, register, logout` ; `vues login et signup` ; `middleware auth et redirection après login` |
| 9–10 | feature/evenements-model | Dev B | `feat(data): migrations evenement et s_inscrire` ; `modèles Evenement et User avec relations` |
| 11–12 | develop | Dev A / Dev B | `merge: feature/auth (US1.1)` ; `merge: feature/evenements-model (US1.2)` |

### Sprint 2 — Accueil (Dev C) + Création & Détail (Dev B)

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 13–15 | feature/accueil | Dev C, Dev A | `feat(ui): HomeController liste événements à venir` ; `vue welcome et tri par date` ; `layout app.blade.php et navigation` |
| 16–18 | feature/creation-evenements | Dev B | `feat(events): routes et EvenementController creer/doCreer` ; `EvenementRequest et validation` ; `vue evenement.creer formulaire` |
| 19–20 | feature/detail-inscription | Dev B | `feat(events): page détail événement et places restantes` ; `inscription et désinscription (sInscrire, seDesinscrire)` |
| 21–23 | develop | Dev C, Dev B | `merge: feature/accueil (US2.1)` ; `merge: feature/creation-evenements (US2.2)` ; `merge: feature/detail-inscription (US2.3)` |

### Sprint 3 — Mes événements (Dev C) + CRUD (Dev B) + Profil (Dev A) + Cleanup

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 24–25 | feature/mes-evenements | Dev C | `feat(ui): page Mes inscriptions` ; `page Mes événements créés` |
| 26–29 | feature/modification-suppression | Dev B | `feat(events): modification événement` ; `vue evenement.modifier` ; `suppression événement` ; `page liste des participants` |
| 30–31 | feature/profil-minimal | Dev A | `feat(user): UtilisateurController profil simplifié` ; `vue user.profil (nom + événements créés)` |
| 32–33 | chore/cleanup | Dev C, Dev B | `chore: suppression routes et vues inutiles` ; `chore: retrait diffusion, catégories, éditeurs` |
| 34–37 | develop | Équipe | Merges feature/mes-evenements, feature/modification-suppression, feature/profil-minimal, chore/cleanup |

### Sprint 4 — DevOps (Dev C) + Doc + Release

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 38–39 | feature/docker | Dev C | `feat(devops): Dockerfile Laravel` ; `docker-compose app + mysql` |
| 40–41 | feature/ci | Dev C | `feat(devops): pipeline CI` ; `étape tests et lint dans le pipeline` |
| 42–43 | develop | Dev A, Dev B | `docs: document technique` ; `docs: mise à jour README` |
| 44–45 | develop | Dev C | `merge: feature/docker` ; `merge: feature/ci` |
| 46–47 | main | Dev A / Dev B | `release: merge develop → main, tag v1.0.0` ; `docs: document technique et slides (livrable soutenance)` |

**Ordre des merges pour log linéaire :** Sprint 0 → 1 (auth puis data) → 2 (accueil puis création puis détail) → 3 (mes-evenements, modification-suppression, profil, cleanup) → 4 (docker, ci, docs, release).

---

## 7. Synthèse et annexes

### 7.1 Pages et routes finales (cible)

| Page / fonction | Route(s) | Vue |
|------------------|----------|-----|
| Accueil (événements à venir) | GET / | welcome |
| Créer un événement | GET /creer, POST /docreer | evenement.creer |
| Détail + inscription/désinscription | GET /evenement/{id}, POST .../sinscrire, .../sedesinscrire | evenement.consulter |
| Mes inscriptions | GET /evenements/inscriptions | evenement.inscriptions |
| Mes événements (créés) | GET /evenements/crees | evenement.crees |
| Modifier un événement | GET/POST /evenement/{id}/modifier | evenement.modifier |
| Supprimer un événement | DELETE /evenement/{id} | — |
| Participants | GET /evenement/{id}/participants | evenement.participants |
| Connexion / Inscription | GET /connexion, /inscription ; POST /login, /register, /logout | auth.login, auth.signup |
| Profil (optionnel) | GET /profil/{id} | user.profil |

### 7.2 Ordre de travail recommandé (résumé)

1. Phase 0 : nouveau repo + GitFlow.  
2. Phase 1 : stack, structure, modèle de données, auth.  
3. Phase 2 : accueil → création → détail + inscription → mes événements (inscriptions + créés) → modifier / supprimer / participants → profil minimal.  
4. Nettoyage : retrait de tout ce qui n’est pas dans l’énoncé.  
5. Optionnel : notifications (email / Slack).  
6. Phase 3 : Docker, pipeline CI, config YAML.  
7. Phase 4 : document technique, README, préparation soutenance.

### 7.3 Références

- **Énoncé :** Plateforme de Gestion d’Événements Étudiants (contexte, fonctionnalités, livrables, évaluation).
- **Application actuelle :** `routes/web.php`, contrôleurs (Home, Evenement, Auth, Utilisateur), vues Blade, modèles (Evenement, User, etc.).

---

*Document fusionnant ROADMAP-NOUVEAU-REPO.md, ROADMAP-DETAILLEE.md et COMMITS-AGILE-3DEVS.md.*
