# Documentation complète — Refonte plateforme événements étudiants

Document unique regroupant la **roadmap**, les **modifications détaillées** (à partir de `routes/web.php`) et l’**historique des commits pour 3 devs en Agile**.

**Objectif :** Refaire l’application de A à Z dans un **nouveau dépôt Git**, en l’alignant sur l’énoncé (gestion d’événements + DevOps).

---

## Sommaire

1. [Vue d’ensemble et phases](#1-vue-densemble-et-phases)
2. [Phase 0 — Nouveau dépôt et GitFlow](#2-phase-0--nouveau-dépôt-et-gitflow)
3. [Phase 1 — Fondations (stack, données, auth)](#3-phase-1--fondations-stack-données-auth)
4. [Phase 2 — Fonctionnalités métier (énoncé)](#4-phase-2--fonctionnalités-métier-énoncé)
5. [Phase 3 — DevOps (Docker, CI/CD)](#5-phase-3--devops-docker-cicd)
6. [Phase 4 — Documentation et soutenance](#6-phase-4--documentation-et-soutenance)
7. [Inventaire des routes et pages actuelles](#7-inventaire-des-routes-et-pages-actuelles)
8. [Cible par rapport à l’énoncé](#8-cible-par-rapport-à-lénoncé)
9. [Modifications à apporter (détaillées)](#9-modifications-à-apporter-détaillées)
10. [Équipe 3 devs en Agile — Règles et répartition](#10-équipe-3-devs-en-agile--règles-et-répartition)
11. [Historique des commits (3 devs, par sprint)](#11-historique-des-commits-3-devs-par-sprint)
12. [Synthèse : pages finales, livrables, critères d’évaluation](#12-synthèse-pages-finales-livrables-critères-dévaluation)

---

## 1. Vue d’ensemble et phases

| Phase | Thème | Priorité | Critères énoncé |
|-------|--------|----------|------------------|
| **0** | Nouveau repo & GitFlow | Obligatoire | Qualité code & Git (30 %) |
| **1** | Fondations & stack | Obligatoire | — |
| **2** | Fonctionnalités métier | Obligatoire | Fonctionnalités (25 %) |
| **3** | DevOps (CI/CD, Docker) | Obligatoire | Pipelines CI/CD (25 %) |
| **4** | Doc & soutenance | Obligatoire | Documentation & soutenance (20 %) |

---

## 2. Phase 0 — Nouveau dépôt et GitFlow

### 2.1 Création du dépôt

- [ ] Créer un **nouveau dépôt** (GitHub / GitLab / autre) — **ne pas** repartir de l’ancien repo.
- [ ] Cloner en local et initialiser la structure de dossiers de base (sans code legacy).
- [ ] Ajouter dès le début : `.gitignore`, `README.md` minimal, éventuellement `LICENSE`.

### 2.2 Mise en place du workflow GitFlow

- [ ] **Branches permanentes :** `main` (stable), `develop` (intégration).
- [ ] **Branches de travail :** `feature/*`, `bugfix/*`, optionnel `release/*`, `hotfix/*`.
- [ ] **Règles :** commits cohérents, pas de push direct sur `main` ; tout passe par merge depuis `develop`.
- [ ] Documenter le workflow dans `README` ou `CONTRIBUTING.md` / `docs/workflow-git.md`.

**Livrable énoncé :** *Répertoire Git, respect du workflow GitFlow, historique de commits cohérent.*

---

## 3. Phase 1 — Fondations (stack, données, auth)

### 3.1 Choix de la stack

- **Option A — Web simple :** Backend + front (HTML/CSS/JS ou framework léger).
- **Option B — Full stack :** Backend API + front (React, Vue, Svelte).
- **Option C — Monolithe :** Laravel avec Blade (recommandé pour le POC).

Recommandation : stack maîtrisée, avec **base de données** (SQLite dev, PostgreSQL/MySQL prod si déploiement).

### 3.2 Structure du projet

- [ ] Dossiers clairs ; fichiers de configuration en **YAML** (CI, Docker Compose) ; `.env.example` documenté.

### 3.3 Modèle de données minimal

- [ ] **Événements :** id, titre, description, date/heure, lieu, nb max participants.
- [ ] **Utilisateurs** : auth légère (login/mot de passe).
- [ ] **Inscriptions :** lien utilisateur ↔ événement (table `s_inscrire`).

### 3.4 Authentification

- [ ] Login / register / logout ; objectif : associer les inscriptions à un utilisateur pour « Mes événements » et notifications.

---

## 4. Phase 2 — Fonctionnalités métier (énoncé)

### 4.1 Création d’événements

- [ ] Formulaire : **titre, description, date/heure, lieu, nombre max de participants**.
- [ ] Validation côté serveur (+ client si possible) ; sauvegarde en BDD ; confirmation après création.

### 4.2 Inscription / Désinscription

- [ ] Page détail : bouton « S’inscrire » (si places dispo + utilisateur connecté), « Se désinscrire » si déjà inscrit.
- [ ] **Suivi des places restantes** : affichage type « 12 / 20 places », mis à jour après chaque action.

### 4.3 Interface utilisateur

- [ ] **Page d’accueil :** liste des **événements à venir** (tri par date).
- [ ] **Page de détail :** infos complètes + inscription + places restantes.
- [ ] **(Optionnel)** **« Mes événements »** : événements inscrits et/ou créés.

### 4.4 Notifications (optionnel)

- [ ] En cas de changement (horaire, lieu, annulation) : email ou message ; optionnel Slack/Discord.

---

## 5. Phase 3 — DevOps (Docker, CI/CD)

### 5.1 Conteneurisation

- [ ] **Dockerfile** pour l’application ; **docker-compose.yml** (app + BDD) ; config YAML.
- [ ] README : `docker-compose up` pour lancer le projet.

### 5.2 Pipeline CI

- [ ] **Au moins un pipeline d’intégration continue** (GitHub Actions, GitLab CI, etc.).
- [ ] Étapes : checkout, install deps, lint (optionnel), **tests**, build (optionnel).
- [ ] Déclencheur : push sur `develop` / `main`, MR/PR.

### 5.3 Déploiement (optionnel)

- [ ] Déploiement auto (local ou cloud) ; le décrire dans la doc et la démo.

---

## 6. Phase 4 — Documentation et soutenance

### 6.1 Document technique

- [ ] Description du projet, stack, **schéma d’architecture**, instructions d’installation et d’utilisation, présentation du pipeline CI, conteneurisation.

### 6.2 Soutenance orale (15 min)

- [ ] Pitch du besoin ; démo (parcours utilisateur) ; explications techniques (CI/CD, Docker) ; Q/R.

### 6.3 Bonus

- [ ] Slides ; démo du flow DevOps (push → pipeline, déploiement).

---

## 7. Inventaire des routes et pages actuelles

D’après `routes/web.php` et les contrôleurs/vues :

| # | Méthode | Route | Contrôleur / action | Vue | Rôle actuel |
|---|--------|-------|----------------------|-----|-------------|
| 1 | GET | `/` | HomeController@index | welcome | Accueil (à venir + passés, diffusion/abonnements) |
| 2 | GET | `/consultest` | closure | evenement.consulter | **À supprimer** (test) |
| 3 | GET | `/invitest` | closure | evenement.inviter | **À supprimer** (test) |
| 4 | GET | `/creer` | EvenementController@creer | evenement.creer | Création (avec diffusion, catégories, éditeurs) |
| 5 | POST | `/docreer` | EvenementController@doCreer | redirect | Création en BDD |
| 6 | GET | `/evenement/{id}` | EvenementController@consulter | evenement.consulter | Détail + inscription/désinscription |
| 7 | POST | `/evenement/{id}/sinscrire` | EvenementController@sInscrire | redirect | Inscription |
| 8 | POST | `/evenement/{id}/enregistrer` | EvenementController@enregistrer | redirect | **À supprimer** (favoris) |
| 9 | GET | `/evenements/enregistres` | EvenementController@enregistres | evenement.enregistres | **À supprimer** (favoris) |
| 10 | GET | `/evenements/inscriptions` | EvenementController@inscriptions | evenement.inscriptions | Mes inscriptions |
| 11 | POST | `/evenement/{id}/desenregistrer` | EvenementController@desenregistrer | redirect | **À supprimer** |
| 12 | POST | `/evenement/{id}/sedesinscrire` | EvenementController@seDesinscrire | redirect | Désinscription |
| 13 | GET | `/rechercher` | EvenementController@rechercher | evenement.recherche | **À supprimer** ou simplifier |
| 14 | DELETE | `/evenement/{id}` | EvenementController@supprimer | redirect | Suppression |
| 15 | GET | `/evenements/crees` | EvenementController@crees | evenement.crees | Événements créés |
| 16 | GET | `/evenement/{id}/inviter` | EvenementController@inviter | evenement.inviter | **À supprimer** |
| 17 | POST | `/evenement/{id}/inviter` | EvenementController@doInviter | redirect | **À supprimer** |
| 18 | GET | `/evenement/{id}/participants` | EvenementController@participants | evenement.participants | Liste participants |
| 19 | GET | `/evenement/{id}/modifier` | EvenementController@modifier | evenement.modifier | Formulaire modification |
| 20 | POST | `/evenement/{id}/modifier` | EvenementController@doModifier | redirect | Traitement modification |
| 21–25 | GET/POST | `/connexion`, `/inscription`, `/login`, `/register`, `/logout` | AuthController | auth.login, auth.signup | Auth |
| 26–34 | GET/POST | `/profil/{id}`, suivre, abonnements, demandes, prive/public | UtilisateurController | user.profil, abonnements, demandes | **À simplifier** : garder uniquement profil minimal (nom + événements créés) |

**Vues Blade :** welcome, evenement/consulter, creer, modifier, participants, inviter, inscriptions, enregistres, crees, recherche, layouts/app, auth/login, auth/signup, user/profil, user/abonnements, user/demandes.

---

## 8. Cible par rapport à l’énoncé

**À conserver (simplifier si besoin) :**  
Accueil, création, détail, inscription/désinscription, « Mes inscriptions », « Mes événements créés », auth, modification/suppression (créateur), liste participants, profil minimal (optionnel).

**À retirer ou fortement simplifier :**  
Diffusion (public/privé/communautaire), catégories, éditeurs, invitations (`etre_invite`), suivre/abonnements/demandes/profil privé-public, **enregistrer** (favoris), recherche complexe, routes de test (`consultest`, `invitest`).

---

## 9. Modifications à apporter (détaillées)

### 9.1 Routes (`routes/web.php`)

- **Supprimer :** `/consultest`, `/invitest`, enregistrer/desenregistrer/enregistres, inviter/doInviter, rechercher ; routes UtilisateurController sauf `GET /profil/{id}` (profil minimal).
- **Conserver :** `/`, creer/docreer, evenement/{id}, sinscrire/sedesinscrire, evenements/inscriptions, evenements/crees, evenement/{id}/modifier (GET/POST), DELETE evenement/{id}, evenement/{id}/participants, connexion/inscription/login/register/logout, profil/{id} (si profil minimal).

### 9.2 Modèle de données (migrations)

- **Table `evenement` :** id, nom (titre), description, date, heure, **lieu** (un seul champ), user_id, max_participants, timestamps ; pas de diffusion_id, annonciateur (image optionnel).
- **Tables à ne pas créer :** diffusion, categorie, etre, editer, etre_invite, suivre, enregistrer.
- **Conserver :** users, evenement, s_inscrire. **Users :** name, email, password, remember_token, timestamps (pas image, est_prive).

### 9.3 Modèles Eloquent

- **Evenement :** fillable nom, description, date, heure, lieu, user_id, max_participants ; relations user(), inscriptions() ; supprimer categories(), diffusion(), enregistrements().
- **User :** garder événements créés et inscriptions ; supprimer tout ce qui touche suivre, enregistrer, demandes, est_prive.
- Ne pas créer Categorie, Diffusion ; supprimer Dictionnaires.

### 9.4 Contrôleurs

- **HomeController :** uniquement événements à venir (date >= aujourd’hui), tri par date ; pas de diffusion/etre_invite/suivre.
- **EvenementController :** creer/doCreer sans éditeurs/catégories/diffusion ; consulter avec lieu et places restantes ; sInscrire avec vérification places uniquement ; modifier/doModifier comme création ; garder participants(), supprimer(), crees(), inscriptions() ; supprimer enregistres(), inviter(), doInviter(), rechercher().
- **AuthController :** garder login, register, logout.
- **UtilisateurController :** garder uniquement profil($id) simplifié (nom + événements créés) ; supprimer suivre, seDesabonner, abonnements, demandes, accepter/refuser, passerPrive/Public.

### 9.5 Vues Blade

- **layouts/app :** garder accueil, créer, Mes inscriptions, Mes événements (crees), Profil, Déconnexion ; retirer abonnements, enregistres, demandes, privé/public.
- **welcome :** une liste « Événements à venir » ; retirer evenementsAbonnements, evenementsOld (ou déplacer).
- **evenement/creer et modifier :** champs nom, description, date, heure, lieu, max_participants (image optionnel) ; pas diffusion, catégories, éditeurs.
- **evenement/consulter :** titre, description, date, heure, lieu, créateur, places X/max, S’inscrire/Se désinscrire, Modifier/Supprimer si créateur ; pas diffusion, catégories, éditeurs, favoris.
- **evenement/inscriptions, crees :** conserver ; afficher lieu au lieu de num_rue/ville etc.
- **evenement/participants :** conserver (liste inscrits).
- **Supprimer :** evenement/enregistres, evenement/inviter, evenement/recherche ; user/abonnements, user/demandes.
- **user/profil :** version minimale (nom + événements créés) ou supprimer.
- **auth/login, auth/signup :** conserver.

### 9.6 Validation (EvenementRequest)

- Règles : nom (required), description (required), date (required|date), heure (required|date_format:H:i), lieu (required|string), max_participants (nullable|integer|min:1), image (nullable|image|...). Retirer num_rue, allee, ville, code_postal, pays, diffusion, categorie, editeur, annonciateur.

### 9.7 Divers

- Supprimer ou ne pas utiliser `app/Core/Dictionnaires.php`. Retirer toutes les références à diffusion_id, categories, editeurs, etre_invite, suivre, enregistrer.

---

## 10. Équipe 3 devs en Agile — Règles et répartition

### 10.1 Convention de commits

- **Format :** `type(scope): message` (ex. `feat(auth): ajout page de connexion`).
- **Types :** feat, fix, chore, docs, refactor, test. **Scope :** auth, events, ui, data, devops, docs.
- Message : impératif, court, en français. Auteur : dev qui pousse (ou Co-authored-by).

### 10.2 Branches (GitFlow)

- **main** : livrable stable. **develop** : intégration. **feature/xxx** : une branche par user story (depuis develop, merge vers develop). **release/1.0** : optionnel.

### 10.3 Répartition type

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
| Doc / release | Doc technique | README | merge release |

Travail **en parallèle** dès que les dépendances le permettent.

---

## 11. Historique des commits (3 devs, par sprint)

### Sprints et user stories

| Sprint | Objectif | User stories |
|--------|----------|--------------|
| **Sprint 0** | Setup | US0.1 Init Laravel et docs, US0.2 GitFlow et develop |
| **Sprint 1** | Fondations | US1.1 Auth, US1.2 Modèle événements + inscriptions |
| **Sprint 2** | Cœur métier | US2.1 Accueil, US2.2 Création, US2.3 Détail + inscription |
| **Sprint 3** | Compléter + nettoyage | US3.1 Mes inscriptions/créés, US3.2 Modifier/Supprimer/Participants, US3.3 Profil, US3.4 Cleanup |
| **Sprint 4** | Livrable | US4.1 Docker, US4.2 Pipeline CI, US4.3 Doc et release |

### Sprint 0 — Setup

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 1 | main | Dev A | `chore: initialisation projet Laravel` |
| 2 | main | Dev B | `chore: ajout .env.example et documentation démarrage` |
| 3 | main | Dev C | `docs: workflow GitFlow et CONTRIBUTING` |
| 4 | develop | Dev A | `chore: création branche develop depuis main` |

### Sprint 1 — Auth (Dev A) + Data (Dev B), en parallèle

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 5 | feature/auth | Dev A | `feat(auth): migrations users et sessions` |
| 6 | feature/auth | Dev A | `feat(auth): AuthController login, register, logout` |
| 7 | feature/auth | Dev A | `feat(auth): vues login et signup` |
| 8 | feature/auth | Dev A | `feat(auth): middleware auth et redirection après login` |
| 9 | feature/evenements-model | Dev B | `feat(data): migrations evenement et s_inscrire` |
| 10 | feature/evenements-model | Dev B | `feat(data): modèles Evenement et User avec relations` |
| 11 | develop | Dev A | `merge: feature/auth (US1.1 Inscription et connexion)` |
| 12 | develop | Dev B | `merge: feature/evenements-model (US1.2 Modèle événements)` |

### Sprint 2 — Accueil (Dev C) + Création + Détail (Dev B) + Layout (Dev A)

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 13 | feature/accueil | Dev C | `feat(ui): HomeController liste événements à venir` |
| 14 | feature/accueil | Dev C | `feat(ui): vue welcome et tri par date` |
| 15 | feature/accueil | Dev A | `feat(ui): layout app.blade.php et navigation` |
| 16 | feature/creation-evenements | Dev B | `feat(events): routes et EvenementController creer / doCreer` |
| 17 | feature/creation-evenements | Dev B | `feat(events): EvenementRequest et validation` |
| 18 | feature/creation-evenements | Dev B | `feat(events): vue evenement.creer formulaire` |
| 19 | feature/detail-inscription | Dev B | `feat(events): page détail événement et places restantes` |
| 20 | feature/detail-inscription | Dev B | `feat(events): inscription et désinscription (sInscrire, seDesinscrire)` |
| 21 | develop | Dev C | `merge: feature/accueil (US2.1 Page d'accueil)` |
| 22 | develop | Dev B | `merge: feature/creation-evenements (US2.2 Création événement)` |
| 23 | develop | Dev B | `merge: feature/detail-inscription (US2.3 Détail et inscription)` |

### Sprint 3 — Mes événements (Dev C) + CRUD (Dev B) + Profil (Dev A) + Cleanup

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 24 | feature/mes-evenements | Dev C | `feat(ui): page Mes inscriptions` |
| 25 | feature/mes-evenements | Dev C | `feat(ui): page Mes événements créés` |
| 26 | feature/modification-suppression | Dev B | `feat(events): modification événement (modifier, doModifier)` |
| 27 | feature/modification-suppression | Dev B | `feat(events): vue evenement.modifier` |
| 28 | feature/modification-suppression | Dev B | `feat(events): suppression événement (DELETE, supprimer)` |
| 29 | feature/modification-suppression | Dev B | `feat(events): page liste des participants` |
| 30 | feature/profil-minimal | Dev A | `feat(user): UtilisateurController profil simplifié` |
| 31 | feature/profil-minimal | Dev A | `feat(user): vue user.profil (nom + événements créés)` |
| 32 | chore/cleanup | Dev C | `chore: suppression routes et vues inutiles (tests, favoris, inviter, recherche)` |
| 33 | chore/cleanup | Dev B | `chore: retrait diffusion, catégories, éditeurs (modèles et contrôleurs)` |
| 34–37 | develop | Dev C / B / A | `merge: feature/mes-evenements`, `merge: feature/modification-suppression`, `merge: feature/profil-minimal`, `merge: chore/cleanup` |

### Sprint 4 — DevOps (Dev C) + Doc (tous) + Release

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 38 | feature/docker | Dev C | `feat(devops): Dockerfile Laravel` |
| 39 | feature/docker | Dev C | `feat(devops): docker-compose app + mysql` |
| 40 | feature/ci | Dev C | `feat(devops): pipeline CI (GitHub Actions ou GitLab CI)` |
| 41 | feature/ci | Dev C | `feat(devops): étape tests et lint dans le pipeline` |
| 42 | develop | Dev A | `docs: document technique (architecture, installation, pipeline)` |
| 43 | develop | Dev B | `docs: mise à jour README (instructions, Docker, CI)` |
| 44 | develop | Dev C | `merge: feature/docker (US4.1)` |
| 45 | develop | Dev C | `merge: feature/ci (US4.2)` |
| 46 | main | Dev A ou Tech Lead | `release: merge develop → main, tag v1.0.0` |
| 47 | main | Dev B | `docs: document technique et slides (livrable soutenance)` |

### Ordre chronologique des merges

1. Sprint 0 : 1 → 2 → 3 (main), puis 4 (develop).  
2. Sprint 1 : 5–8 → 11 ; 9–10 → 12.  
3. Sprint 2 : 13–15 → 21 ; 16–18 → 22 ; 19–20 → 23.  
4. Sprint 3 : 24–25 → 34 ; 26–29 → 35 ; 30–31 → 36 ; 32–33 → 37.  
5. Sprint 4 : 38–39 → 44 ; 40–41 → 45 ; 42–43 ; 46 (release) ; 47 (doc finale).

### Bonnes pratiques Agile

- **Daily :** indiquer branche + US pour éviter doublons.
- **MR :** une MR par feature branch, relecture par au moins un autre dev avant merge dans `develop`.
- **Intégration :** `git pull origin develop` souvent ; merger tôt pour limiter les conflits.
- **Sprint review :** démo sur `develop`. **Rétro :** ajuster répartition ou taille des US.

---

## 12. Synthèse : pages finales, livrables, critères d’évaluation

### Pages et routes cibles (après refonte)

| Page / fonction | Route(s) | Vue |
|------------------|----------|-----|
| Accueil (événements à venir) | GET / | welcome |
| Créer un événement | GET /creer, POST /docreer | evenement.creer |
| Détail + inscription/désinscription | GET /evenement/{id}, POST .../sinscrire, .../sedesinscrire | evenement.consulter |
| Mes inscriptions | GET /evenements/inscriptions | evenement.inscriptions |
| Mes événements (créés) | GET /evenements/crees | evenement.crees |
| Modifier / Supprimer / Participants | GET|POST|DELETE /evenement/{id}/modifier, DELETE /evenement/{id}, GET .../participants | evenement.modifier, participants |
| Connexion / Inscription | GET /connexion, /inscription ; POST /login, /register, /logout | auth.login, auth.signup |
| Profil (optionnel) | GET /profil/{id} | user.profil |

### Checklist livrables (énoncé)

| Livrable | Statut |
|----------|--------|
| Répertoire Git | Nouveau repo dédié |
| Workflow GitFlow | main / develop + feature/* |
| Historique de commits cohérent | Messages clairs, petits commits |
| Fichiers de configuration (YAML) | CI, docker-compose |
| Au moins un pipeline CI | Oui |
| (Optionnel) Déploiement automatique | Local ou cloud |
| Conteneurisation | Dockerfile + docker-compose |
| Document technique | Description, architecture, installation, pipeline, Docker |
| Soutenance 15 min | Pitch + démo + technique + Q/R |

### Critères d’évaluation

- **Qualité du code & respect du workflow Git** — 30 %
- **Implémentation des pipelines CI/CD** — 25 %
- **Fonctionnalités de base de l’application** — 25 %
- **Documentation & soutenance** — 20 %

### Ordre de travail recommandé (résumé)

1. Phase 0 (nouveau repo + GitFlow).  
2. Phase 1 (stack, données, auth).  
3. Phase 2 : création → inscriptions → accueil, détail, « Mes événements » → notifications si temps.  
4. Phase 3 : Docker puis pipeline CI puis déploiement optionnel.  
5. Phase 4 : document technique au fil de l’eau, finaliser avant soutenance ; préparer démo et discours.

---

*Document unifié à partir de : ROADMAP-NOUVEAU-REPO.md, ROADMAP-DETAILLEE.md, COMMITS-AGILE-3DEVS.md.*
