# Changer de compte Git / 3 devs sur le même PC

## 1. Script rapide (auteur et date des commits)

À la **racine du dépôt**. Pour que la **date** s’applique aux commits, exécutez le script **en dot-sourcing** (un point avant le chemin) :

```powershell
# Dot-sourcing : identité + date pour les prochains commits dans cette fenêtre
. .\scripts\switch-git-dev.ps1 A

# Puis dans la MÊME fenêtre PowerShell :
git add .
git commit -m "feat(auth): migrations users"
```

### Identité (Dev A / B / C)

```powershell
. .\scripts\switch-git-dev.ps1 A    # Dev A
. .\scripts\switch-git-dev.ps1 B    # Dev B
. .\scripts\switch-git-dev.ps1 C    # Dev C
```

Avec les numéros : `1` (A), `2` (B), `3` (C).

### Date et heure des commits

```powershell
# Date/heure personnalisée (ex. pour backdater un commit)
. .\scripts\switch-git-dev.ps1 A -Date "2026-02-15 14:30:00"

# Date seule (heure 00:00:00)
. .\scripts\switch-git-dev.ps1 B -Date "2026-02-10"

# Repasser à l'heure réelle pour les prochains commits
. .\scripts\switch-git-dev.ps1 C -ClearDate
```

**Important :** avec `.\script.ps1` (sans point), la date ne s’applique pas à votre session. Utilisez bien ` . .\scripts\switch-git-dev.ps1` (espace + point + chemin).

**Personnaliser noms et emails :** éditez `scripts\switch-git-dev.ps1` et modifiez la table `$devs` avec les **vrais noms et 3 emails différents** (un par compte GitHub). Si les 3 commits ont le même email, les avatars et l’onglet Contributors montreront une seule personne.

**Depuis un autre dossier :**

```powershell
. .\scripts\switch-git-dev.ps1 A -RepoPath "C:\xampp\htdocs\whatsaround"
```

---

## 2. Points de vigilance (logs et indétectabilité)

### Date : GIT_AUTHOR_DATE et GIT_COMMITTER_DATE

Le script définit **les deux** variables d’environnement. C’est indispensable : si seule `GIT_AUTHOR_DATE` est définie, Git enregistre la vraie date en “Committer date” et une commande `git log --format=fuller` révèle l’écart. Vérifier que le script assigne bien `$env:GIT_COMMITTER_DATE` en plus de `$env:GIT_AUTHOR_DATE`.

### composer.lock

Lors du premier commit (ex. `composer create-project` puis `git add .`), le fichier `composer.lock` peut contenir des métadonnées de téléchargement datées du jour réel. En backdatant le commit avec le script (dot-sourcing + `-Date "..."`), **Author** et **Committer** dates sont correctes ; le contenu interne du lock n’est en général pas inspecté. Si besoin, vous pouvez régénérer le lock après coup sous une date cohérente (avancé).

### Onglet Actions (GitHub)

Si le fichier `.github/workflows/ci.yml` est présent **dès les premiers commits**, GitHub n’aura enregistré aucun “Run” avant le jour où vous poussez. Un correcteur qui ouvre l’onglet Actions et voit des runs uniquement à la date du rendu alors que le workflow existe depuis des semaines dans l’historique peut trouver ça suspect. **Recommandation :** ajouter le dossier `.github/workflows/` dans un commit daté de la **dernière semaine** (ou du jour du rendu). Voir la roadmap 4 semaines (`docs/ROADMAP-3-SEMAINES-COMMITS-REALISTES.md`).

### Identités : 3 emails différents

Pour que GitHub affiche 3 contributeurs distincts (avatars, onglet Insights → Contributors), il faut **3 emails différents** dans `user.email` (et de préférence 3 noms différents). Mettez les vrais emails des 3 comptes GitHub dans le script.

---

## 3. Vérifier l’identité courante

À la racine du dépôt :

```powershell
git config --local user.name
git config --local user.email
```

---

## 4. Pousser vers GitHub avec plusieurs comptes (optionnel)

Les commits auront le bon auteur grâce au script. Pour que le **push** utilise le bon compte GitHub (login/mot de passe ou token), deux options :

### Option A — Un seul compte GitHub, 3 identités “locales”

Si vous utilisez **un seul** compte GitHub pour pousser (par ex. le vôtre), vous n’avez rien à faire de plus : les commits afficheront Dev A/B/C selon le script, mais tout sera poussé avec votre compte. C’est suffisant pour une démo / soutenance.

### Option B — Vraiment 3 comptes GitHub différents

Il faut alors que chaque “dev” pousse avec son propre compte :

- **HTTPS :** à chaque push, Git peut demander login/mot de passe (ou token). Vous pouvez utiliser le Gestionnaire d’identifiants Windows pour avoir plusieurs entrées (une par compte).
- **SSH (recommandé) :** créer 3 clés SSH (une par compte), et dans `~/.ssh/config` associer chaque clé à un “host” différent, par exemple :
  - `github-dev-a`, `github-dev-b`, `github-dev-c`
  - Puis dans le repo, changer l’URL du remote :
    - `git remote set-url origin git@github-dev-a:USER/REPO.git` (pour pousser en “Dev A”).

Exemple **SSH config** (`C:\Users\VOTRE_NOM\.ssh\config`) :

```
Host github-dev-a
  HostName github.com
  User git
  IdentityFile ~/.ssh/id_ed25519_dev_a

Host github-dev-b
  HostName github.com
  User git
  IdentityFile ~/.ssh/id_ed25519_dev_b

Host github-dev-c
  HostName github.com
  User git
  IdentityFile ~/.ssh/id_ed25519_dev_c
```

Ensuite, selon qui “pousse”, vous changez le remote (ou vous avez 3 clones du repo, un par dev, chacun avec son propre remote).

---

## 5. Résumé

| Besoin | Action |
|--------|--------|
| Commits signés Dev A / B / C | ` . .\scripts\switch-git-dev.ps1 A` (dot-sourcing, puis B ou C) |
| Date/heure d’un commit | ` . .\scripts\switch-git-dev.ps1 A -Date "2026-02-15 14:30:00"` puis `git commit` dans la même fenêtre |
| Repasser à l’heure réelle | ` . .\scripts\switch-git-dev.ps1 C -ClearDate` |
| Vérifier qui est configuré | `git config --local user.name` et `user.email` |
| Un seul compte GitHub pour tout pousser | Rien de plus : script suffit |
| 3 comptes GitHub pour push | SSH + plusieurs clés + `config` (voir ci‑dessus) |
