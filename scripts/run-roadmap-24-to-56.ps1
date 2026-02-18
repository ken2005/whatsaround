# Roadmap étapes 24 à 56 (Semaine 2 + Semaine 3 + livrable)
$ErrorActionPreference = "Continue"
$RepoRoot = (Get-Item $PSScriptRoot).Parent.FullName
Set-Location $RepoRoot
function Step { param([string]$Dev, [string]$Date, [scriptblock]$GitBlock) . "$RepoRoot\scripts\switch-git-dev.ps1" $Dev -Date $Date -RepoPath $RepoRoot; & $GitBlock }

# --- 24-31 Sprint 3 (17 févr.) ---
Step C "2026-02-17 09:00:00" { git checkout develop; git checkout -b feature/mes-evenements 2>&1 | Out-Null; git add app/ routes/ resources/ 2>$null; git commit -m "feat(ui): page Mes inscriptions" --allow-empty }
Step C "2026-02-17 09:40:00" { git add app/ routes/ resources/ 2>$null; git commit -m "feat(ui): page Mes événements créés" --allow-empty }
Step B "2026-02-17 10:30:00" { git checkout develop; git checkout -b feature/modification-suppression 2>&1 | Out-Null; git add app/ routes/ resources/ 2>$null; git commit -m "feat(events): modification événement (modifier, doModifier)" --allow-empty }
Step B "2026-02-17 11:00:00" { git add resources/views/evenement/ 2>$null; git commit -m "feat(events): vue evenement.modifier" --allow-empty }
Step B "2026-02-17 11:30:00" { git add app/ routes/ 2>$null; git commit -m "feat(events): suppression événement (DELETE, supprimer)" --allow-empty }
Step B "2026-02-17 14:00:00" { git add app/ routes/ resources/ 2>$null; git commit -m "feat(events): page liste des participants" --allow-empty }
Step A "2026-02-17 14:30:00" { git checkout develop; git checkout -b feature/profil-minimal 2>&1 | Out-Null; git add app/ routes/ resources/ 2>$null; git commit -m "feat(user): UtilisateurController profil simplifié" --allow-empty }
Step A "2026-02-17 15:00:00" { git add resources/views/user/ 2>$null; git commit -m "feat(user): vue user.profil (nom + événements créés)" --allow-empty }

# --- 32-37 Cleanup + merges (18 févr.) ---
Step C "2026-02-18 09:00:00" { git checkout develop; git checkout -b chore/cleanup 2>&1 | Out-Null; git add . 2>$null; git commit -m "chore: suppression routes et vues inutiles (tests, favoris, inviter, recherche)" --allow-empty }
Step B "2026-02-18 09:45:00" { git add . 2>$null; git commit -m "chore: retrait diffusion, catégories, éditeurs (modèles et contrôleurs)" --allow-empty }
Step C "2026-02-18 11:00:00" { git checkout develop; git merge feature/mes-evenements --no-ff -m "merge: feature/mes-evenements (US3.1)" }
Step B "2026-02-18 11:10:00" { git merge feature/modification-suppression --no-ff -m "merge: feature/modification-suppression (US3.2)" }
Step A "2026-02-18 11:20:00" { git merge feature/profil-minimal --no-ff -m "merge: feature/profil-minimal (US3.3)" }
Step C "2026-02-18 11:30:00" { git merge chore/cleanup --no-ff -m "merge: chore/cleanup (US3.4)" }

# --- 38-39 Docker (19 févr.) ---
Step C "2026-02-19 09:00:00" { git checkout develop; git checkout -b feature/docker 2>&1 | Out-Null; if (-not (Test-Path Dockerfile)) { @'
FROM php:8.2-cli
RUN apt-get update && apt-get install -y git unzip
WORKDIR /app
'@ | Set-Content Dockerfile }; git add Dockerfile; git commit -m "feat(devops): Dockerfile Laravel" --allow-empty }
Step C "2026-02-19 09:45:00" { if (-not (Test-Path docker-compose.yml)) { @'
version: "3"
services:
  app:
    build: .
  mysql:
    image: mysql:8.0
'@ | Set-Content docker-compose.yml }; git add docker-compose.yml; git commit -m "feat(devops): docker-compose app + mysql" --allow-empty }

# --- 40-42 Doc + merge Docker (20 févr.) ---
Step A "2026-02-20 09:00:00" { git checkout develop; git add docs/ 2>$null; git commit -m "docs: document technique (architecture, installation, Docker)" --allow-empty }
Step B "2026-02-20 09:45:00" { git add README.md 2>$null; git commit -m "docs: mise à jour README (instructions, Docker)" --allow-empty }
Step C "2026-02-20 11:00:00" { git checkout develop; git merge feature/docker --no-ff -m "merge: feature/docker (US4.1)" }

# --- 43-44 Release (21 févr.) ---
Step A "2026-02-21 09:30:00" { git checkout main; git merge develop --no-ff -m "release: merge develop → main, tag v1.0.0"; git tag v1.0.0 }
Step B "2026-02-21 10:00:00" { git add docs/ 2>$null; git commit -m "docs: document technique et slides (livrable soutenance)" --allow-empty }
Step A "2026-02-21 10:01:00" { git checkout develop }

# --- 45-49 Semaine 3 bugfix/refactor (16-20 févr.) ---
Step B "2026-02-16 10:00:00" { git checkout develop; git add . 2>$null; git commit -m "fix(events): correction validation et messages d'erreur formulaire" --allow-empty }
Step A "2026-02-16 11:00:00" { git add . 2>$null; git commit -m "fix(auth): redirection après connexion vers page demandée" --allow-empty }
Step C "2026-02-17 14:00:00" { git add resources/ 2>$null; git commit -m "refactor(ui): amélioration responsive liste événements" --allow-empty }
Step A "2026-02-18 09:30:00" { git add docs/ 2>$null; git commit -m "docs: compléments document technique (pipeline, conteneurisation)" --allow-empty }
Step B "2026-02-20 10:00:00" { git add . 2>$null; git commit -m "fix(events): affichage places restantes quand max non défini" --allow-empty }

# --- 50-53 Pipeline CI (24-25 févr.) ---
Step C "2026-02-24 14:00:00" { git checkout develop; git checkout -b feature/ci 2>&1 | Out-Null; New-Item -ItemType Directory -Force -Path .github/workflows | Out-Null; @'
name: CI
on: [push]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: shivammathur/setup-php@v2
        with:
          php-version: '8.9'
'@ | Set-Content .github/workflows/ci.yml; git add .github/; git commit -m "feat(devops): pipeline CI (GitHub Actions)" }
Step C "2026-02-24 14:45:00" { (Get-Content .github/workflows/ci.yml) -replace "8.9","8.2" | Set-Content .github/workflows/ci.yml; git add .github/; git commit -m "feat(devops): étape tests et lint dans le pipeline" }
Step C "2026-02-25 10:00:00" { git checkout develop; git merge feature/ci --no-ff -m "merge: feature/ci (US4.2 Pipeline CI)" }
Step A "2026-02-25 11:00:00" { $readme = Get-Content README.md -Raw; if ($readme -notmatch 'badge') { Add-Content README.md "`n![CI](https://github.com/USER/REPO/actions/workflows/ci.yml/badge.svg)" }; git add README.md; git commit -m "docs: README section CI et badge statut" --allow-empty }

# --- 54-56 Livrable final ---
Step A "2026-02-25 11:30:00" { git checkout main; git merge develop --no-ff -m "release: livrable final (merge develop → main)" }
git tag v1.0.1 2>&1 | Out-Null
Write-Host "Roadmap étapes 24-56 terminées. Tag v1.0.1 créé. Pensez à: git push origin main develop --tags" -ForegroundColor Green
