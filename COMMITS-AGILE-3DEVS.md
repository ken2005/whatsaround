# Historique des commits — 3 devs, Agile + GitFlow

Équipe de **3 développeurs** en **Agile** (sprints, user stories, branches en parallèle). Convention de commits et répartition par développeur.

---

## 1. Règles d’équipe

### 1.1 Convention de commits
- **Format :** `type(scope): message` (ex. `feat(auth): ajout page de connexion`).
- **Types :** `feat` (fonctionnalité), `fix` (bug), `chore` (config, outillage), `docs`, `refactor`, `test`.
- **Scope :** `auth`, `events`, `ui`, `data`, `devops`, `docs`.
- **Message :** impératif, court, en français.
- **Auteur :** chaque commit signé par le dev qui pousse (ou `Co-authored-by` si pair programming).

### 1.2 Branches (GitFlow)
- **main** : livrable stable (releases).
- **develop** : intégration continue.
- **feature/xxx** : une branche par user story ou petit groupe de stories (créée depuis `develop`, merge vers `develop`).
- **release/1.0** : optionnel, pour préparer la release avant merge dans `main`.

### 1.3 Répartition type (à ajuster selon vos préférences)
- **Dev A** : auth, utilisateur, profil, layout.
- **Dev B** : modèle événements, CRUD événements (création, détail, modification, suppression), inscriptions.
- **Dev C** : accueil, listes (mes inscriptions, mes événements), DevOps (Docker, CI), doc.

Travail **en parallèle** dès que les dépendances le permettent (ex. après merge des migrations, B et C peuvent avancer en même temps).

---

## 2. Sprints et user stories

| Sprint | Objectif | User stories (exemples) |
|--------|----------|--------------------------|
| **Sprint 0** | Setup projet, repo, workflow | US0.1 Init Laravel et docs, US0.2 GitFlow et branche develop |
| **Sprint 1** | Fondations : auth + données | US1.1 Inscription/connexion, US1.2 Modèle événements + inscriptions |
| **Sprint 2** | Cœur métier : voir et créer | US2.1 Page d’accueil (liste à venir), US2.2 Création d’événement, US2.3 Page détail + inscription/désinscription |
| **Sprint 3** | Compléter l’app + nettoyage | US3.1 Mes inscriptions / Mes événements, US3.2 Modifier / Supprimer / Participants, US3.3 Profil minimal, US3.4 Nettoyage code inutile |
| **Sprint 4** | Livrable DevOps + doc | US4.1 Conteneurisation (Docker), US4.2 Pipeline CI, US4.3 Documentation et release |

---

## 3. Historique des commits par sprint (3 devs)

### Sprint 0 — Setup (tout le monde)

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 1 | main | Dev A | `chore: initialisation projet Laravel` |
| 2 | main | Dev B | `chore: ajout .env.example et documentation démarrage` |
| 3 | main | Dev C | `docs: workflow GitFlow et CONTRIBUTING` |
| 4 | develop | Dev A | `chore: création branche develop depuis main` |

**Ordre :** 1 → 2 → 3 (sur main), puis création de `develop` (4). Tout le monde part de `develop` pour les features.

---

### Sprint 1 — Auth (Dev A) + Data (Dev B)

**En parallèle :** Dev A sur `feature/auth`, Dev B sur `feature/evenements-model`.

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 5 | feature/auth | Dev A | `feat(auth): migrations users et sessions` |
| 6 | feature/auth | Dev A | `feat(auth): AuthController login, register, logout` |
| 7 | feature/auth | Dev A | `feat(auth): vues login et signup` |
| 8 | feature/auth | Dev A | `feat(auth): middleware auth et redirection après login` |
| 9 | feature/evenements-model | Dev B | `feat(data): migrations evenement et s_inscrire` |
| 10 | feature/evenements-model | Dev B | `feat(data): modèles Evenement et User avec relations` |

**Merges (dans l’ordre pour limiter les conflits) :**
- Merge `feature/auth` dans `develop` (Dev A).
- Merge `feature/evenements-model` dans `develop` (Dev B).

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 11 | develop | Dev A | `merge: feature/auth (US1.1 Inscription et connexion)` |
| 12 | develop | Dev B | `merge: feature/evenements-model (US1.2 Modèle événements)` |

---

### Sprint 2 — Accueil (Dev C) + Création (Dev B) + Détail (Dev B après création)

**En parallèle :** Dev C sur `feature/accueil`, Dev B sur `feature/creation-evenements` puis `feature/detail-inscription`. Dev A peut préparer le layout (ou le faire avec Dev C).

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

**Merges :** d’abord `feature/accueil` (pour avoir le layout), puis `feature/creation-evenements`, puis `feature/detail-inscription`.

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 21 | develop | Dev C | `merge: feature/accueil (US2.1 Page d'accueil)` |
| 22 | develop | Dev B | `merge: feature/creation-evenements (US2.2 Création événement)` |
| 23 | develop | Dev B | `merge: feature/detail-inscription (US2.3 Détail et inscription)` |

---

### Sprint 3 — Mes événements (Dev C) + CRUD complet (Dev B) + Profil (Dev A) + Nettoyage (équipe)

**En parallèle :** Dev C sur `feature/mes-evenements`, Dev B sur `feature/modification-suppression` et `feature/participants`, Dev A sur `feature/profil-minimal`. Puis une branche `chore/cleanup` (un dev ou en pair).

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

**Merges (ordre suggéré) :**
- feature/mes-evenements → develop  
- feature/modification-suppression → develop  
- feature/profil-minimal → develop  
- chore/cleanup → develop  

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 34 | develop | Dev C | `merge: feature/mes-evenements (US3.1)` |
| 35 | develop | Dev B | `merge: feature/modification-suppression (US3.2)` |
| 36 | develop | Dev A | `merge: feature/profil-minimal (US3.3)` |
| 37 | develop | Dev C | `merge: chore/cleanup (US3.4)` |

---

### Sprint 4 — DevOps (Dev C) + Doc (tous) + Release

**Dev C** mène Docker et CI ; **tous** peuvent contribuer à la doc (branche dédiée ou commits directs sur develop après accord).

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 38 | feature/docker | Dev C | `feat(devops): Dockerfile Laravel` |
| 39 | feature/docker | Dev C | `feat(devops): docker-compose app + mysql` |
| 40 | feature/ci | Dev C | `feat(devops): pipeline CI (GitHub Actions ou GitLab CI)` |
| 41 | feature/ci | Dev C | `feat(devops): étape tests et lint dans le pipeline` |
| 42 | develop | Dev A | `docs: document technique (architecture, installation, pipeline)` |
| 43 | develop | Dev B | `docs: mise à jour README (instructions, Docker, CI)` |

**Merges :**
- feature/docker → develop  
- feature/ci → develop  
- Les commits docs peuvent être sur develop ou sur une branche `docs/technique` puis merge.

| # | Branche | Auteur | Message de commit |
|---|---------|--------|--------------------|
| 44 | develop | Dev C | `merge: feature/docker (US4.1)` |
| 45 | develop | Dev C | `merge: feature/ci (US4.2)` |
| 46 | main | Dev A ou Tech Lead | `release: merge develop → main, tag v1.0.0` |
| 47 | main | Dev B | `docs: document technique et slides (livrable soutenance)` |

---

## 4. Récapitulatif : qui fait quoi (par domaine)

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
| Doc / release | Doc technique | README | — ; merge release |

---

## 5. Ordre chronologique des commits (pour log linéaire)

Pour un `git log --oneline` lisible, ordre recommandé des merges (les numéros de section ci‑dessus donnent l’ordre à respecter) :

1. **Sprint 0** : 1, 2, 3 (main) → 4 (création develop).  
2. **Sprint 1** : 5–8 (auth) → 11 ; 9–10 (data) → 12.  
3. **Sprint 2** : 13–15 (accueil) → 21 ; 16–18 (création) → 22 ; 19–20 (détail) → 23.  
4. **Sprint 3** : 24–25 → 34 ; 26–29 → 35 ; 30–31 → 36 ; 32–33 → 37.  
5. **Sprint 4** : 38–39 → 44 ; 40–41 → 45 ; 42–43 (docs) ; 46 (release main) ; 47 (doc finale).

Chaque merge = 1 commit de merge sur `develop` (ou `main` pour la release), avec message du type `merge: feature/xxx (USx.x Titre)`.

---

## 6. Bonnes pratiques Agile pour l’équipe

- **Daily :** indiquer sur quoi on travaille (branche + US) pour éviter doublons.
- **Pull / merge request :** une MR par feature branch, relecture par au moins un autre dev avant merge dans `develop`.
- **Intégration :** tirer `develop` souvent (`git pull origin develop`) et merger tôt pour limiter les conflits.
- **Sprint review :** démo en fin de sprint sur `develop` (ou environnement déployé).
- **Rétro :** ajuster la répartition (Dev A/B/C) ou la taille des user stories si besoin.

En suivant cet historique et cette répartition, vous obtenez un historique de commits **adapté à 3 devs en Agile** tout en respectant GitFlow et l’énoncé du projet.
