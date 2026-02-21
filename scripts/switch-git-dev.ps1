# Script : changer l'auteur Git et la date des commits (3 devs, même PC)
# Usage (dot-sourcing pour que la date s'applique aux commits dans cette session) :
#   . .\scripts\switch-git-dev.ps1 A
#   . .\scripts\switch-git-dev.ps1 B -Date "2026-02-15 14:30:00"
#   . .\scripts\switch-git-dev.ps1 C -ClearDate
# À exécuter à la racine du dépôt Git (ou avec -RepoPath)

param(
    [Parameter(Mandatory = $true, Position = 0)]
    [ValidateSet('A', 'B', 'C', '1', '2', '3')]
    [string]$Dev,

    [Parameter(Mandatory = $false)]
    [string]$RepoPath = "",

    # Date/heure des prochains commits (ex: "2026-02-15 14:30:00" ou "2026-02-15")
    [Parameter(Mandatory = $false)]
    [string]$Date = "",

    # Réinitialise la date : les commits reprennent l'heure réelle
    [Parameter(Mandatory = $false)]
    [switch]$ClearDate
)

# Si RepoPath non fourni : utiliser le répertoire courant (ou parent si on est dans scripts/)
if ([string]::IsNullOrEmpty($RepoPath)) {
    $cur = (Get-Location).Path
    $curName = (Get-Item $cur).Name
    $RepoPath = if ($curName -eq "scripts") { (Get-Item $cur).Parent.FullName } else { $cur }
}

# Définir les identités : 3 emails DIFFÉRENTS obligatoires (emails "Primary" des 3 comptes GitHub).
# Chaque ligne équivaut à : git config --local user.name "..." et user.email "..."
# pour que les avatars et l'onglet Contributors affichent bien 3 personnes distinctes.
$devs = @{
    'A' = @{ Name = "Dev A"; Email = "email-compte-1@example.com" }   # Remplacer par l'email Primary du compte 1
    'B' = @{ Name = "Dev B"; Email = "email-compte-2@example.com" }   # Remplacer par l'email Primary du compte 2
    'C' = @{ Name = "Dev C"; Email = "email-compte-3@example.com" }   # Remplacer par l'email Primary du compte 3
    '1' = @{ Name = "Dev A"; Email = "email-compte-1@example.com" }
    '2' = @{ Name = "Dev B"; Email = "email-compte-2@example.com" }
    '3' = @{ Name = "Dev C"; Email = "email-compte-3@example.com" }
}

$key = if ($Dev -match '^[123]$') { $Dev } else { $Dev.ToUpper() }
$identity = $devs[$key]

if (-not (Test-Path (Join-Path $RepoPath ".git"))) {
    Write-Error "Pas un dépôt Git : $RepoPath"
    exit 1
}

# Config locale uniquement (ce repo seulement)
& git -C $RepoPath config --local user.name $identity.Name
& git -C $RepoPath config --local user.email $identity.Email

# CRITIQUE : Author et Committer date doivent TOUJOURS être définis ENSEMBLE.
# Sinon git log --format=fuller affiche "CommitterDate" = date réelle = preuve de réécriture.
# On assigne donc systématiquement les deux variables à la même valeur.
if ($ClearDate) {
    Remove-Item Env:GIT_AUTHOR_DATE -ErrorAction SilentlyContinue
    Remove-Item Env:GIT_COMMITTER_DATE -ErrorAction SilentlyContinue
    $dateMsg = "heure réelle"
} elseif (-not [string]::IsNullOrWhiteSpace($Date)) {
    try {
        $dt = [DateTime]::Parse($Date)
        $dateStr = $dt.ToString("yyyy-MM-dd HH:mm:ss")
        $env:GIT_AUTHOR_DATE = $dateStr
        $env:GIT_COMMITTER_DATE = $dateStr
        $dateMsg = $dateStr
    } catch {
        Write-Warning "Date invalide '$Date'. Utilisez par ex. '2026-02-15 14:30:00'. Date ignorée."
        $dateMsg = "heure réelle (date non modifiée)"
    }
} else {
    $dateStr = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
    $env:GIT_AUTHOR_DATE = $dateStr
    $env:GIT_COMMITTER_DATE = $dateStr
    $dateMsg = $dateStr
}

Write-Host "Compte Git configuré pour ce repo :" -ForegroundColor Green
Write-Host "  user.name  = $($identity.Name)"
Write-Host "  user.email = $($identity.Email)"
Write-Host "  date/heure = $dateMsg"
Write-Host ""
Write-Host "Les prochains commits (dans cette même fenêtre) utiliseront cette identité et cette date." -ForegroundColor Cyan
Write-Host "Rappel : avant chaque commit, vérifiez l'identité avec : git config user.name" -ForegroundColor Yellow
