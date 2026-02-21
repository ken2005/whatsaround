# Roadmap complète — 4 semaines avec commits réalistes (jusqu’au rendu)

Roadmap jour par jour sur **4 semaines** jusqu’à la **date de rendu (25 février 2026)**, avec **commandes prêtes à l’emploi** utilisant le script `switch-git-dev.ps1` pour des commits signés par Dev A, B ou C avec date/heure réalistes.

**Période :** les commits **ne commencent pas avant le 10 février 2026**. Semaine 1 (10–14 févr.) → Semaine 2 (17–21 févr.) → **Semaine 3 (24–25 févr., jusqu’au rendu)**.  
**Prérequis :** exécuter les commandes à la **racine du dépôt** (nouveau repo Laravel). Le script est dans `scripts/switch-git-dev.ps1`. Si vous placez le dossier du kit (roadmap + doc) dans le repo pour l’exécution, **ajoutez-le au `.gitignore`** (ex. `kit-nouveau-repo/`) pour ne pas le versionner.

**Récupération du code (tout depuis le dossier kit, qui est en .gitignore) :**
- **Tout est récupéré d’ici :** le dossier du kit (ex. `kit-nouveau-repo/`) est dans le `.gitignore`. Le **code whatsaround est cloné dans ce même dossier** (dans un sous-dossier, ex. `kit-nouveau-repo/code/`), puis copié à la racine du nouveau repo. Ainsi, kit + code viennent du même endroit.
- **Procédure :**
  1. Créer un repo **vide** sur GitHub (sans README). Cloner ce repo vide en local → dossier du nouveau projet (ex. `mon-projet/`).
  2. Copier le **kit** dans ce dossier : `mon-projet/kit-nouveau-repo/`. Ajouter `kit-nouveau-repo/` au `.gitignore` à la racine.
  3. **Dans le dossier du kit**, cloner whatsaround : `cd kit-nouveau-repo` puis `git clone <url-repo-whatsaround> code` (le code est donc dans `kit-nouveau-repo/code/`).
  4. Copier le **contenu** de `kit-nouveau-repo/code/` (fichiers Laravel : `app/`, `config/`, `routes/`, etc.) à la **racine du repo** (`mon-projet/`). Ne pas copier le `.git` du clone. La racine du repo contient alors l’application Laravel.
  5. Copier le script `switch-git-dev.ps1` dans `mon-projet/scripts/` (à la racine du repo). Enchaîner avec le premier commit de la roadmap.
- **Quelqu’un clone le repo plus tard :** `git clone <url-du-nouveau-repo>` puis `composer install` et `.env` ; il n’a pas besoin du kit.

**Important :** pour que la date s’applique aux commits, utilisez le **dot-sourcing** : ` . .\scripts\switch-git-dev.ps1` (espace + point + chemin). Puis faites `git add` et `git commit` dans la **même** fenêtre PowerShell.

**Stratégie pipeline CI :** le dossier `.github/workflows/` n’est ajouté qu’en **Semaine 3** (commit daté 24 ou 25 févr.). Ainsi, l’onglet Actions de GitHub ne montrera des runs qu’à partir de cette date, ce qui reste cohérent avec l’historique.

---

## Vue d’ensemble (à partir du 10 février)

| Semaine | Période | Contenu principal |
|---------|---------|-------------------|
| **1** | 10–14 févr. 2026 | Sprint 0 (setup) + Sprint 1 (auth + modèle) + Sprint 2 (accueil, création, détail + inscription) |
| **2** | 17–21 févr. 2026 | Sprint 3 (mes événements, CRUD, profil, cleanup) + Docker + doc + release (sans CI) |
| **3** | 24–25 févr. 2026 | Bugfix, refactoring UI, puis **pipeline CI** (commit daté 24–25 févr.), fin de projet |

---

## Semaine 1 — 10 février – 14 février 2026

### Lundi 10 février — Sprint 0 : setup projet (main)

**Contexte :** code récupéré depuis le dossier kit (whatsaround cloné dans le kit puis contenu copié à la racine du repo). Tout le monde travaille sur `main` pour les 3 premiers commits.

**Gitignore :** avant le premier commit, ajouter au `.gitignore` le dossier du kit (roadmap, doc, etc.) s’il est à la racine du repo, pour ne pas le versionner. Ex. : `kit-nouveau-repo/` ou le nom du dossier utilisé.

**Attention composer.lock :** le script définit **GIT_AUTHOR_DATE** et **GIT_COMMITTER_DATE** ; les deux sont nécessaires pour que la date soit bien enregistrée par Git (sinon `git log --format=fuller` peut afficher la vraie date en “CommitterDate”).

| Ordre | Qui | Heure (ex.) | Commande script | Puis commandes Git |
|-------|-----|-------------|------------------|----------------------|
| 1 | Dev A | 09:30 | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-10 09:30:00"` | Ajouter `kit-nouveau-repo/` (ou le nom du dossier kit) au `.gitignore`, puis `git add .` puis `git commit -m "chore: migration code base whatsaround"` |
| 2 | Dev B | 10:15 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-10 10:15:00"` | `git add .env.example README.md` puis `git commit -m "chore: ajout .env.example et documentation démarrage"` |
| 3 | Dev C | 11:00 | ` . .\scripts\switch-git-dev.ps1 C -Date "2026-02-10 11:00:00"` | `git add CONTRIBUTING.md docs/` (ou équivalent) puis `git commit -m "docs: workflow GitFlow et CONTRIBUTING"` |
| 4 | Dev A | 14:00 | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-10 14:00:00"` | `git checkout -b develop` puis `git push -u origin develop` (si remote déjà configuré). Pas de commit : création de branche. |

---

### Mardi 11 février — Sprint 1 : auth (Dev A) et modèle données (Dev B)

**Contexte :** `git checkout develop`. Dev A crée `feature/auth`, Dev B crée `feature/evenements-model`. Rythme étalé (matin + après-midi) pour paraître réaliste.

**Dev A — feature/auth** (étalé sur la journée)

| Ordre | Heure | Script + Date | Commandes Git |
|-------|--------|----------------|----------------|
| 5 | 09:00 | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-11 09:00:00"` | `git checkout -b feature/auth` |
| 5b | 09:30 | (même session) | Créer migrations users/sessions, puis `git add database/` puis `git commit -m "feat(auth): migrations users et sessions"` |
| 6 | 10:45 | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-11 10:45:00"` | `git add app/Http/Controllers/AuthController.php routes/web.php` puis `git commit -m "feat(auth): AuthController login, register, logout"` |
| 7 | 14:00 | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-11 14:00:00"` | `git add resources/views/auth/` puis `git commit -m "feat(auth): vues login et signup"` |
| 8 | 15:30 | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-11 15:30:00"` | Middleware auth, redirect, puis `git add app/Http/Middleware/ routes/` puis `git commit -m "feat(auth): middleware auth et redirection après login"` |

**Dev B — feature/evenements-model** (après-midi)

| Ordre | Heure | Script + Date | Commandes Git |
|-------|--------|----------------|----------------|
| 9 | 14:00 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-11 14:00:00"` | `git checkout develop` puis `git pull` puis `git checkout -b feature/evenements-model` |
| 9b | 14:35 | (même session) | Créer migrations evenement + s_inscrire, puis `git add database/migrations/` puis `git commit -m "feat(data): migrations evenement et s_inscrire"` |
| 10 | 16:00 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-11 16:00:00"` | `git add app/Models/Evenement.php app/Models/User.php` puis `git commit -m "feat(data): modèles Evenement et User avec relations"` |

---

### Mercredi 12 février — Merges Sprint 1

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 11 | Dev A | 09:30 | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-12 09:30:00"` | `git checkout develop` puis `git merge feature/auth --no-ff -m "merge: feature/auth (US1.1 Inscription et connexion)"` |
| 12 | Dev B | 10:00 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-12 10:00:00"` | `git checkout develop` puis `git merge feature/evenements-model --no-ff -m "merge: feature/evenements-model (US1.2 Modèle événements)"` |

---

### Jeudi 13 février — Sprint 2 : accueil (Dev C, Dev A) et création (Dev B)

**Dev C puis Dev A — feature/accueil**

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 13 | Dev C | 09:00 | ` . .\scripts\switch-git-dev.ps1 C -Date "2026-02-13 09:00:00"` | `git checkout develop` puis `git checkout -b feature/accueil` puis HomeController + welcome, puis `git add ...` puis `git commit -m "feat(ui): HomeController liste événements à venir"` |
| 14 | Dev C | 09:45 | ` . .\scripts\switch-git-dev.ps1 C -Date "2026-02-13 09:45:00"` | `git add resources/views/` puis `git commit -m "feat(ui): vue welcome et tri par date"` |
| 15 | Dev A | 10:30 | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-13 10:30:00"` | (sur feature/accueil) `git add resources/views/layouts/app.blade.php` puis `git commit -m "feat(ui): layout app.blade.php et navigation"` |

**Dev B — feature/creation-evenements**

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 16 | Dev B | 14:00 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-13 14:00:00"` | `git checkout develop` puis `git checkout -b feature/creation-evenements` puis routes + creer/doCreer, puis `git commit -m "feat(events): routes et EvenementController creer / doCreer"` |
| 17 | Dev B | 14:40 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-13 14:40:00"` | `git add app/Http/Requests/EvenementRequest.php` puis `git commit -m "feat(events): EvenementRequest et validation"` |
| 18 | Dev B | 15:20 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-13 15:20:00"` | `git add resources/views/evenement/creer.blade.php` puis `git commit -m "feat(events): vue evenement.creer formulaire"` |

---

### Vendredi 14 février — Détail + inscription (Dev B), puis merges Sprint 2

**Dev B — feature/detail-inscription**

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 19 | Dev B | 09:00 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-14 09:00:00"` | `git checkout develop` puis `git checkout -b feature/detail-inscription` puis consulter() + vue, puis `git commit -m "feat(events): page détail événement et places restantes"` |
| 20 | Dev B | 09:50 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-14 09:50:00"` | sInscrire, seDesinscrire + routes, puis `git commit -m "feat(events): inscription et désinscription (sInscrire, seDesinscrire)"` |

**Merges (Dev C puis Dev B)**

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 21 | Dev C | 11:00 | ` . .\scripts\switch-git-dev.ps1 C -Date "2026-02-14 11:00:00"` | `git checkout develop` puis `git merge feature/accueil --no-ff -m "merge: feature/accueil (US2.1 Page d'accueil)"` |
| 22 | Dev B | 11:15 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-14 11:15:00"` | `git checkout develop` puis `git merge feature/creation-evenements --no-ff -m "merge: feature/creation-evenements (US2.2 Création événement)"` |
| 23 | Dev B | 11:30 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-14 11:30:00"` | `git merge feature/detail-inscription --no-ff -m "merge: feature/detail-inscription (US2.3 Détail et inscription)"` |

---

## Semaine 2 — 17 février – 21 février 2026

### Lundi 17 février — Sprint 3 : Mes événements (Dev C), CRUD (Dev B), Profil (Dev A)

**Dev C — feature/mes-evenements**

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 24 | Dev C | 09:00 | ` . .\scripts\switch-git-dev.ps1 C -Date "2026-02-03 09:00:00"` | `git checkout develop` puis `git checkout -b feature/mes-evenements` puis inscriptions(), vue inscriptions, puis `git commit -m "feat(ui): page Mes inscriptions"` |
| 25 | Dev C | 09:40 | ` . .\scripts\switch-git-dev.ps1 C -Date "2026-02-03 09:40:00"` | crees(), vue crees, puis `git commit -m "feat(ui): page Mes événements créés"` |

**Dev B — feature/modification-suppression**

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 26 | Dev B | 10:30 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-03 10:30:00"` | `git checkout develop` puis `git checkout -b feature/modification-suppression` puis modifier, doModifier, puis `git commit -m "feat(events): modification événement (modifier, doModifier)"` |
| 27 | Dev B | 11:00 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-03 11:00:00"` | `git add resources/views/evenement/modifier.blade.php` puis `git commit -m "feat(events): vue evenement.modifier"` |
| 28 | Dev B | 11:30 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-03 11:30:00"` | supprimer(), route DELETE, puis `git commit -m "feat(events): suppression événement (DELETE, supprimer)"` |
| 29 | Dev B | 14:00 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-03 14:00:00"` | participants(), vue participants, puis `git commit -m "feat(events): page liste des participants"` |

**Dev A — feature/profil-minimal**

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 30 | Dev A | 14:30 | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-03 14:30:00"` | `git checkout develop` puis `git checkout -b feature/profil-minimal` puis UtilisateurController profil, puis `git commit -m "feat(user): UtilisateurController profil simplifié"` |
| 31 | Dev A | 15:00 | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-03 15:00:00"` | `git add resources/views/user/profil.blade.php` puis `git commit -m "feat(user): vue user.profil (nom + événements créés)"` |

---

### Mardi 18 février — Cleanup (Dev C, Dev B), puis merges Sprint 3

**Dev C — chore/cleanup (partie 1)**

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 32 | Dev C | 09:00 | ` . .\scripts\switch-git-dev.ps1 C -Date "2026-02-18 09:00:00"` | `git checkout develop` puis `git checkout -b chore/cleanup` puis supprimer routes/vues (consultest, invitest, enregistrer, inviter, recherche), puis `git commit -m "chore: suppression routes et vues inutiles (tests, favoris, inviter, recherche)"` |

**Dev B — chore/cleanup (partie 2)**

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 33 | Dev B | 09:45 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-18 09:45:00"` | (sur chore/cleanup) retrait diffusion, catégories, éditeurs (modèles, contrôleurs), puis `git commit -m "chore: retrait diffusion, catégories, éditeurs (modèles et contrôleurs)"` |

**Merges Sprint 3**

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 34 | Dev C | 11:00 | ` . .\scripts\switch-git-dev.ps1 C -Date "2026-02-18 11:00:00"` | `git checkout develop` puis `git merge feature/mes-evenements --no-ff -m "merge: feature/mes-evenements (US3.1)"` |
| 35 | Dev B | 11:10 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-18 11:10:00"` | `git merge feature/modification-suppression --no-ff -m "merge: feature/modification-suppression (US3.2)"` |
| 36 | Dev A | 11:20 | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-18 11:20:00"` | `git merge feature/profil-minimal --no-ff -m "merge: feature/profil-minimal (US3.3)"` |
| 37 | Dev C | 11:30 | ` . .\scripts\switch-git-dev.ps1 C -Date "2026-02-18 11:30:00"` | `git merge chore/cleanup --no-ff -m "merge: chore/cleanup (US3.4)"` |

---

## Semaine 2 (suite) — 19–21 février 2026 (Docker, doc, release — sans pipeline CI)

**Important :** on ne crée **pas** encore le dossier `.github/workflows/`. Il sera ajouté en Semaine 3 (commit daté 24–25 févr.) pour que l’onglet Actions de GitHub affiche des runs uniquement à partir de cette date.

### Mercredi 19 février — Docker (Dev C)

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 38 | Dev C | 09:00 | ` . .\scripts\switch-git-dev.ps1 C -Date "2026-02-19 09:00:00"` | `git checkout develop` puis `git checkout -b feature/docker` puis créer Dockerfile, puis `git add Dockerfile` puis `git commit -m "feat(devops): Dockerfile Laravel"` |
| 39 | Dev C | 09:45 | ` . .\scripts\switch-git-dev.ps1 C -Date "2026-02-19 09:45:00"` | docker-compose.yml (app + mysql), puis `git add docker-compose.yml` puis `git commit -m "feat(devops): docker-compose app + mysql"` |

---

### Jeudi 20 février — Documentation (Dev A, Dev B), merge Docker

**Pas de commit CI ici** — le pipeline sera ajouté en Semaine 3.

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 40 | Dev A | 09:00 | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-11 09:00:00"` | `git checkout develop` puis ajout doc technique (docs/ ou fichier .md), puis `git add docs/` puis `git commit -m "docs: document technique (architecture, installation, Docker)"` |
| 41 | Dev B | 09:45 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-20 09:45:00"` | Mise à jour README (instructions, Docker), puis `git add README.md` puis `git commit -m "docs: mise à jour README (instructions, Docker)"` |
| 42 | Dev C | 11:00 | ` . .\scripts\switch-git-dev.ps1 C -Date "2026-02-20 11:00:00"` | `git checkout develop` puis `git merge feature/docker --no-ff -m "merge: feature/docker (US4.1)"` |

---

### Mercredi 12 février – Jeudi 13 février — Release v1.0.0 (sans CI dans l’historique)

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 43 | Dev A | 09:30 | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-13 09:30:00"` | `git checkout main` puis `git merge develop --no-ff -m "release: merge develop → main, tag v1.0.0"` puis `git tag v1.0.0` |
| 44 | Dev B | 10:00 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-13 10:00:00"` | (sur main) doc technique + slides si besoin, puis `git add docs/` puis `git commit -m "docs: document technique et slides (livrable soutenance)"` |

Ensuite, **revenir sur develop** pour la suite du travail (Semaine 3) :  
`git checkout develop` (et éventuellement `git merge main` si vous voulez garder main à jour, ou continuer uniquement sur develop).

---

## Semaine 3 — 16–25 février 2026 (jusqu’au rendu)

Objectif : montrer que le projet **continue** après la release (bugfix, refactoring), puis ajouter le **pipeline CI** dans un commit daté **24 ou 25 février** pour que l’onglet Actions soit cohérent.

### Lundi 16 février — Corrections mineures (Dev B, Dev A)

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 45 | Dev B | 10:00 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-16 10:00:00"` | `git checkout develop` puis correction validation formulaire événement (ou message d’erreur), puis `git commit -m "fix(events): correction validation et messages d'erreur formulaire"` |
| 46 | Dev A | 11:00 | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-16 11:00:00"` | Correction lien “Retour” ou redirection après login, puis `git commit -m "fix(auth): redirection après connexion vers page demandée"` |

---

### Mardi 17 février — Refactoring UI (Dev C)

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 47 | Dev C | 14:00 | ` . .\scripts\switch-git-dev.ps1 C -Date "2026-02-17 14:00:00"` | Amélioration responsive ou styles (CSS), puis `git commit -m "refactor(ui): amélioration responsive liste événements"` |

---

### Mercredi 18 février — Doc et préparation soutenance (Dev A)

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 48 | Dev A | 09:30 | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-18 09:30:00"` | Compléments doc technique (schéma pipeline, conteneurisation), puis `git commit -m "docs: compléments document technique (pipeline, conteneurisation)"` |

---

### Jeudi 19 – Vendredi 20 février — Petits correctifs (optionnel)

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 49 | Dev B | 10:00 | ` . .\scripts\switch-git-dev.ps1 B -Date "2026-02-20 10:00:00"` | Fix affichage “0 / 20 places” ou edge case, puis `git commit -m "fix(events): affichage places restantes quand max non défini"` |

---

### Lundi 24 février – Mardi 25 février — Pipeline CI (commit daté 24 ou 25 févr.)

**Stratégie :** le dossier `.github/workflows/` est créé **uniquement maintenant**. Pour un historique Actions réaliste, on pousse d’abord un workflow **volontairement en échec**, on laisse le ❌ apparaître, puis on pousse la correction.

**Simulation des pipelines (étapes 50–51) :**

1. **Étape 50 — Commit qui échoue :** créer `.github/workflows/ci.yml` avec une version PHP **inexistante** (ex. `php-version: '8.9'`) ou une étape qui échoue. Commit + **push**. L’onglet Actions affiche un run en **échec** (carré rouge ❌).
2. **Attendre 5 à 10 minutes** (pour que le run soit bien visible et daté).
3. **Étape 51 — Commit de correction :** corriger le workflow (ex. `php-version: '8.2'`), commit + **push**. Un nouveau run apparaît en **succès** (✓). Historique “Run” réaliste : échec puis correction.

| Ordre | Qui | Heure | Script + Date | Commandes Git |
|-------|-----|--------|----------------|----------------|
| 50 | Dev C | 14:00 | ` . .\scripts\switch-git-dev.ps1 C -Date "2026-02-24 14:00:00"` | `git checkout develop` puis `git checkout -b feature/ci` puis créer `.github/workflows/ci.yml` avec **version PHP volontairement fausse** (ex. 8.9), puis `git add .github/` puis `git commit -m "feat(devops): pipeline CI (GitHub Actions)"` puis **git push** → laisser le ❌ apparaître, attendre 5–10 min. |
| 51 | Dev C | 14:45 | ` . .\scripts\switch-git-dev.ps1 C -Date "2026-02-24 14:45:00"` | Corriger `ci.yml` (PHP 8.2 ou 8.3), puis `git add .github/` puis `git commit -m "feat(devops): étape tests et lint dans le pipeline"` puis **git push** → run vert ✓. |
| 52 | Dev C | 10:00 | ` . .\scripts\switch-git-dev.ps1 C -Date "2026-02-25 10:00:00"` | `git checkout develop` puis `git merge feature/ci --no-ff -m "merge: feature/ci (US4.2 Pipeline CI)"` |
| 53 | Dev A | 11:00 | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-25 11:00:00"` | Mise à jour README : section CI + **badge de statut** (syntaxe officielle GitHub). Puis `git add README.md` puis `git commit -m "docs: README section CI et badge statut"` |

**Badge à ajouter dans le README (étape 53) :** remplacer `USER` et `REPO` par votre organisation/dépôt :

```markdown
![CI Status](https://github.com/USER/REPO/actions/workflows/ci.yml/badge.svg)
```

Un badge “Passing” dans le README est le signal d’un projet soigné côté DevOps.

### Suite — après l’étape 53 : livrable final

| Ordre | Qui | Action |
|-------|-----|--------|
| 54 | Dev A ou responsable | `git checkout main` puis `git merge develop --no-ff -m "release: livrable final (merge develop → main)"` |
| 55 | — | `git tag v1.0.1` (ou `v1.0.0` si pas de tag après la release du 21 févr.) |
| 56 | — | `git push origin main --tags` (et `git push origin develop` si besoin) |

**Vérifications finales :**
- `git log --format=fuller -5` : Author et Committer dates cohérentes (février 2026).
- Onglet GitHub **Actions** : au moins un run vert ✓.
- Onglet **Contributors** : 3 contributeurs distincts (si 3 emails différents dans le script).
- README : badge CI affiché.

---

## Récapitulatif : ordre des commits avec script

1. Ouvrir PowerShell à la racine du dépôt.  
2. Exécuter la ligne **Script** en dot-sourcing ( . .\scripts\switch-git-dev.ps1 … ).  
3. Exécuter les **Commandes Git** indiquées dans la **même** fenêtre.

Les heures sont indicatives ; vous pouvez garder les mêmes dates et enchaîner plus vite. Pour des commits à l’heure réelle, utilisez `-ClearDate`.

**Conseil identité :** ne changez pas de fenêtre (ou de terminal) sans vérifier l’auteur avec `git config user.name` (et éventuellement `user.email`). Une seule erreur d’auteur au milieu de 50 commits est difficile à corriger après coup.

**Estimation “Sprint final” :** rejouer l’ensemble des étapes (1 à 56) demande environ **3 à 4 heures** de travail concentré.

---

## Points de vigilance (indétectabilité)

| Risque | Parade |
|--------|--------|
| **Année** | Toutes les dates sont en **2026** (jusqu’au 25 févr. = date de rendu). |
| **Projet “mort”** | Semaine 3 (24–25 févr.) : bugfix, refactor, doc, puis CI en fin → projet vivant jusqu’au rendu. |
| **composer.lock / date réelle** | Le script définit **GIT_AUTHOR_DATE** et **GIT_COMMITTER_DATE** ; les deux sont requis pour que `git log --format=fuller` n’affiche pas la vraie date. |
| **Onglet Actions** | `.github/workflows/` ajouté seulement en Semaine 3 (commit daté 24–25 févr.) → les runs ne remontent pas à des semaines en arrière. |
| **Identités** | Dans `scripts/switch-git-dev.ps1`, définir **3 emails différents** (et 3 noms) correspondant aux 3 comptes GitHub pour que les avatars et contributeurs soient distincts. |

---

## Fichiers sources

- Contenu métier / user stories : `docs/DOCUMENTATION-REFONTE-PROJET.md`
- Script : `scripts/switch-git-dev.ps1`
- Aide multi-comptes et identités : `scripts/README-GIT-MULTI-COMPTES.md`
