# Roadmap — Plateforme de Gestion d’Événements Étudiants

**Objectif :** Refaire l’application de A à Z dans un **nouveau dépôt Git**, en l’alignant sur l’énoncé du projet (gestion d’événements + DevOps).

---

## Vue d’ensemble des phases

| Phase | Thème | Priorité | Critères énoncé |
|-------|--------|----------|------------------|
| **0** | Nouveau repo & GitFlow | Obligatoire | Qualité code & Git (30 %) |
| **1** | Fondations & stack | Obligatoire | — |
| **2** | Fonctionnalités métier | Obligatoire | Fonctionnalités (25 %) |
| **3** | DevOps (CI/CD, Docker) | Obligatoire | Pipelines CI/CD (25 %) |
| **4** | Doc & soutenance | Obligatoire | Documentation & soutenance (20 %) |

---

## Phase 0 — Nouveau dépôt Git et GitFlow

### 0.1 Création du dépôt

- [ ] Créer un **nouveau dépôt** (GitHub / GitLab / autre) — **ne pas** repartir de l’ancien repo.
- [ ] Cloner en local et initialiser la structure de dossiers de base (sans code legacy).
- [ ] Ajouter dès le début : `.gitignore`, `README.md` minimal, éventuellement `LICENSE`.

### 0.2 Mise en place du workflow GitFlow

- [ ] **Branches permanentes :**
  - `main` (ou `master`) : code stable / production.
  - `develop` : intégration des features.
- [ ] **Branches de travail :**
  - `feature/*` pour les fonctionnalités (ex. `feature/creation-evenements`).
  - `bugfix/*` pour corrections sur `develop`.
  - Optionnel : `release/*` pour préparer une release, `hotfix/*` pour correctifs sur `main`.
- [ ] **Règles à respecter :**
  - Commits **cohérents** : un commit = une intention claire (message explicite).
  - Pas de push direct sur `main` ; tout passe par des merge depuis `develop` ou des branches dédiées.
- [ ] Documenter le workflow dans le `README` ou un fichier `CONTRIBUTING.md` / `docs/workflow-git.md`.

**Livrable énoncé :** *Répertoire Git, respect du workflow GitFlow, historique de commits cohérent.*

---

## Phase 1 — Fondations de l’application

### 1.1 Choix de la stack

Choisir **une** stack et s’y tenir (exemples) :

- **Option A — Web simple :** Backend (Node/Express, Laravel, FastAPI, etc.) + front (HTML/CSS/JS ou framework léger).
- **Option B — Full stack moderne :** Backend API (Node, Laravel API, etc.) + front (React, Vue, Svelte).
- **Option C — Monolithe :** Laravel avec Blade (comme l’actuel) en simplifiant au besoin.

Recommandation pour le POC : stack que vous maîtrisez, avec **base de données** (SQLite pour dev, PostgreSQL/MySQL pour prod si déploiement).

### 1.2 Structure du projet

- [ ] Dossiers clairs : séparation backend / frontend si applicable, ou structure MVC/API cohérente.
- [ ] Fichiers de configuration en **YAML** (ou équivalent) là où c’est pertinent (CI, Docker Compose, env, etc.) — *énoncé : « Fichiers de configuration (YAML, etc.) »*.
- [ ] Gestion des variables d’environnement : `.env.example` documenté, jamais de secrets dans le repo.

### 1.3 Modèle de données minimal

- [ ] **Événements :** id, titre, description, date/heure, lieu, nombre max de participants, date de création, etc.
- [ ] **Utilisateurs / participants :** identifiant (formulaire basique ou auth légère), selon le choix du sujet.
- [ ] **Inscriptions :** lien utilisateur ↔ événement, date d’inscription.
- [ ] Sauvegarde en **base de données** (recommandé) ; « simple fichier » accepté seulement pour un prototype très minimal.

### 1.4 Authentification (légère)

- [ ] Formulaire basique (nom + email ou pseudo) **ou** auth simple (login/mot de passe).
- [ ] Objectif : pouvoir associer les inscriptions à un « utilisateur » pour « Mes événements » et pour les notifications.

---

## Phase 2 — Fonctionnalités métier (énoncé)

### 2.1 Création d’événements

- [ ] Formulaire : **titre, description, date/heure, lieu, nombre max de participants**.
- [ ] Validation des champs (côté serveur + si possible côté client).
- [ ] Sauvegarde en base (ou fichier si prototype).
- [ ] Page ou modal de confirmation après création.

### 2.2 Inscription / Désinscription

- [ ] Sur la **page de détail** d’un événement : bouton « S’inscrire » (si places disponibles et utilisateur connecté/identifié).
- [ ] Bouton « Se désinscrire » pour les utilisateurs déjà inscrits.
- [ ] **Suivi des places restantes** : affichage en temps réel (ex. « 12 / 20 places »), mis à jour après chaque inscription/désinscription.

### 2.3 Interface utilisateur

- [ ] **Page d’accueil :** liste des **événements à venir** (tri par date, éventuellement filtre).
- [ ] **Page de détail d’un événement :** infos complètes + formulaire / bouton d’inscription + places restantes.
- [ ] **(Optionnel)** **Section « Mes événements »** : liste des événements auxquels l’utilisateur est inscrit (et/ou qu’il a créés).

### 2.4 Notifications (optionnel / bonus)

- [ ] En cas de **changement** (horaire, lieu, annulation) : envoi d’un **email** ou d’un **message** (selon la stack).
- [ ] **Optionnel :** webhook ou intégration **Slack / Discord** pour notifier les inscrits.
- [ ] Documenter clairement ce qui est implémenté (email vs Slack/Discord).

---

## Phase 3 — DevOps (CI/CD, conteneurisation)

### 3.1 Conteneurisation (Docker)

- [ ] **Dockerfile** pour l’application (backend + front buildé si besoin).
- [ ] **docker-compose.yml** (ou équivalent) pour lancer en local : app + base de données (+ éventuellement Redis, worker, etc.).
- [ ] Fichiers de configuration en **YAML** (docker-compose, CI) — *énoncé : « Conteneurisation », « Fichiers de configuration (YAML, etc.) »*.
- [ ] Documenter dans le README : `docker-compose up` (ou équivalent) pour faire tourner le projet.

### 3.2 Pipeline d’intégration continue (CI)

- [ ] **Au moins un pipeline d’intégration continue** (GitHub Actions, GitLab CI, Jenkins, etc.).
- [ ] Étapes suggérées :
  - Checkout du code.
  - Installation des dépendances.
  - Lint / format (optionnel mais valorisé).
  - **Tests** (unitaires et/ou d’intégration) — au moins une suite de tests qui passe.
  - Build de l’application (si pertinent).
  - (Optionnel) Build d’une image Docker dans le pipeline.
- [ ] Pipeline déclenché sur push (ex. `develop`, `main`) et sur les MR/PR.

### 3.3 Déploiement automatique (optionnel)

- [ ] Déploiement automatique sur un environnement **local** (ex. serveur de dev) ou **cloud** (ex. Render, Fly.io, Railway, VPS).
- [ ] Si fait : le décrire dans la doc technique et dans les slides / démo.

---

## Phase 4 — Documentation et soutenance

### 4.1 Document technique

Rédiger un **document technique** (quelques pages) comprenant :

- [ ] **Description du projet** : objectif, public (étudiants), contexte.
- [ ] **Stack** : langages, frameworks, base de données.
- [ ] **Architecture** : schéma (ex. diagramme 3 tiers : front, back, BDD ; ou schéma des composants + Docker).
- [ ] **Instructions d’installation et d’utilisation** : prérequis, commandes (clone, install, `docker-compose up`, accès URL).
- [ ] **Présentation du pipeline CI** : étapes, déclencheurs, outils.
- [ ] **Conteneurisation** : rôle du Dockerfile, services dans docker-compose, comment l’app et la BDD sont exécutées.

### 4.2 Soutenance orale (15 min)

- [ ] **Pitch du besoin** (2–3 min) : pourquoi une app d’événements centralisée est utile pour la vie étudiante.
- [ ] **Démo** (5–7 min) : parcours utilisateur (création d’événement, inscription, désinscription, « Mes événements » si fait).
- [ ] **Explications techniques** (3–5 min) : pipeline CI/CD, Docker, choix d’architecture.
- [ ] **Questions / réponses** : préparer des réponses sur la valeur de la démarche DevOps (répétabilité, qualité, déploiement fiable).

### 4.3 Bonus possibles

- [ ] Slides (PDF ou outil en ligne) pour appuyer la soutenance.
- [ ] Démo du flow DevOps (ex. montrer un push qui déclenche le pipeline, ou un déploiement auto).

---

## Checklist livrables (énoncé)

| Livrable | Statut |
|----------|--------|
| Répertoire Git | Nouveau repo dédié |
| Workflow GitFlow | Branches `main` / `develop` + `feature/*` |
| Historique de commits cohérent | Messages clairs, petits commits |
| Fichiers de configuration (YAML, etc.) | CI, docker-compose, etc. |
| Au moins un pipeline d’intégration continue | Oui |
| (Optionnel) Déploiement automatique | Local ou cloud |
| Conteneurisation | Dockerfile + docker-compose |
| Document technique | Description, architecture, installation, pipeline, Docker |
| Soutenance 15 min | Pitch + démo + technique + Q/R |

---

## Ordre conseillé des tâches

1. **Phase 0** en premier (nouveau repo + GitFlow).
2. **Phase 1** (stack, structure, modèle de données, auth).
3. **Phase 2** par blocs : création d’événements → inscriptions → pages (accueil, détail, « Mes événements ») → notifications si temps.
4. **Phase 3** en parallèle ou après le cœur métier : Docker d’abord, puis pipeline CI, puis déploiement optionnel.
5. **Phase 4** : document technique à rédiger au fil de l’eau, finaliser avant la soutenance ; préparer la démo et le discours.

---

## Critères d’évaluation (rappel)

- **Qualité du code & respect du workflow Git** — 30 %
- **Implémentation des pipelines CI/CD** — 25 %
- **Fonctionnalités de base de l’application** — 25 %
- **Documentation & soutenance** — 20 %

En suivant cette roadmap, vous couvrez l’ensemble des attentes de l’énoncé et vous maximisez les points sur chaque critère dans un nouveau dépôt dédié.
