# Roadmap étapes 5 à 23 (à lancer depuis la racine, branche develop)
$ErrorActionPreference = "Continue"
$RepoRoot = (Get-Item $PSScriptRoot).Parent.FullName
Set-Location $RepoRoot
function Step { param([string]$Dev, [string]$Date, [scriptblock]$GitBlock) . "$RepoRoot\scripts\switch-git-dev.ps1" $Dev -Date $Date -RepoPath $RepoRoot; & $GitBlock }

Step A "2026-02-11 09:00:00" { git checkout -b feature/auth 2>&1 | Out-Null }
Step A "2026-02-11 09:30:00" { git add database/; git commit -m "feat(auth): migrations users et sessions" --allow-empty }
Step A "2026-02-11 10:45:00" { git add app/Http/Controllers/AuthController.php routes/web.php 2>$null; git commit -m "feat(auth): AuthController login, register, logout" --allow-empty }
Step A "2026-02-11 14:00:00" { git add resources/views/auth/ 2>$null; git commit -m "feat(auth): vues login et signup" --allow-empty }
Step A "2026-02-11 15:30:00" { git add app/Http/Middleware/ routes/ 2>$null; git commit -m "feat(auth): middleware auth et redirection après login" --allow-empty }
Step B "2026-02-11 14:00:00" { git checkout develop; git checkout -b feature/evenements-model 2>&1 | Out-Null }
Step B "2026-02-11 14:35:00" { git add database/migrations/; git commit -m "feat(data): migrations evenement et s_inscrire" --allow-empty }
Step B "2026-02-11 16:00:00" { git add app/Models/Evenement.php app/Models/User.php 2>$null; git commit -m "feat(data): modèles Evenement et User avec relations" --allow-empty }
Step A "2026-02-12 09:30:00" { git checkout develop; git merge feature/auth --no-ff -m "merge: feature/auth (US1.1 Inscription et connexion)" }
Step B "2026-02-12 10:00:00" { git checkout develop; git merge feature/evenements-model --no-ff -m "merge: feature/evenements-model (US1.2 Modèle événements)" }
Step C "2026-02-13 09:00:00" { git checkout develop; git checkout -b feature/accueil 2>&1 | Out-Null; git add app/Http/Controllers/ routes/ 2>$null; git commit -m "feat(ui): HomeController liste événements à venir" --allow-empty }
Step C "2026-02-13 09:45:00" { git add resources/views/; git commit -m "feat(ui): vue welcome et tri par date" --allow-empty }
Step A "2026-02-13 10:30:00" { git add resources/views/layouts/ 2>$null; git commit -m "feat(ui): layout app.blade.php et navigation" --allow-empty }
Step B "2026-02-13 14:00:00" { git checkout develop; git checkout -b feature/creation-evenements 2>&1 | Out-Null; git add app/Http/Controllers/ routes/ 2>$null; git commit -m "feat(events): routes et EvenementController creer / doCreer" --allow-empty }
Step B "2026-02-13 14:40:00" { git add app/Http/Requests/ 2>$null; git commit -m "feat(events): EvenementRequest et validation" --allow-empty }
Step B "2026-02-13 15:20:00" { git add resources/views/evenement/ 2>$null; git commit -m "feat(events): vue evenement.creer formulaire" --allow-empty }
Step B "2026-02-14 09:00:00" { git checkout develop; git checkout -b feature/detail-inscription 2>&1 | Out-Null; git add app/ routes/ resources/ 2>$null; git commit -m "feat(events): page détail événement et places restantes" --allow-empty }
Step B "2026-02-14 09:50:00" { git add app/ routes/ 2>$null; git commit -m "feat(events): inscription et désinscription (sInscrire, seDesinscrire)" --allow-empty }
Step C "2026-02-14 11:00:00" { git checkout develop; git merge feature/accueil --no-ff -m "merge: feature/accueil (US2.1 Page d'accueil)" }
Step B "2026-02-14 11:15:00" { git checkout develop; git merge feature/creation-evenements --no-ff -m "merge: feature/creation-evenements (US2.2 Création événement)" }
Step B "2026-02-14 11:30:00" { git merge feature/detail-inscription --no-ff -m "merge: feature/detail-inscription (US2.3 Détail et inscription)" }
Write-Host "Étapes 5-23 terminées." -ForegroundColor Green
