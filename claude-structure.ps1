<#
  claude-structure: crea la struttura standard per Claude in un progetto.

  Uso:
    claude-structure            # come "init" nella cartella corrente
    claude-structure init       # crea i file mancanti e aggiorna lo standard
    claude-structure init -Force   # sovrascrive anche i file del progetto
    claude-structure sync       # aggiorna solo lo standard (cartelle standard\)
    claude-structure tree       # mostra la struttura del template
    claude-structure update     # scarica da GitHub l'ultima versione del template
    claude-structure help
  Opzione per init e sync:  -Path C:\percorso\progetto

  Due tipi di file:
    - standard (cartelle standard\ e skill conflitti-standard, verifica-staging, bilancio e revisione): uguali in tutti
      i progetti, gestiti dallo strumento e sempre sovrascritti da init e sync.
      Non modificarli nel progetto.
    - progetto (tutto il resto): creati una volta sola, poi sono tuoi.
  I possibili conflitti tra progetto e standard sono segnati con "?": per vederli
  tutti e decidere come gestirli, in Claude Code esegui  /conflitti-standard
#>
param(
    [Parameter(Position = 0)]
    [string]$Command = 'init',
    [string]$Path = (Get-Location).Path,
    [switch]$Force
)

$ErrorActionPreference = 'Stop'
$templateDir = (Resolve-Path (Join-Path $PSScriptRoot 'template')).Path

# Cartelle dello standard personale, gestite dallo strumento
$standardDirs = @('.claude\rules\standard', '.claude\agents\standard', '.claude\skills\conflitti-standard', '.claude\skills\verifica-staging', '.claude\skills\bilancio', '.claude\skills\revisione',
    # Ex cartelle dello standard: restano qui perché sync tolga i loro file dai progetti
    '.claude\skills\verifica-sicurezza')
# Impostazioni dello standard da avere in settings.json (segnalate se mancano)
$standardSettingKeys = @('model', 'advisorModel')
# Testo presente in ogni file dello standard (serve a riconoscerli)
$standardMarker = 'claude-structure:standard'

# Righe aggiunte al .gitignore del progetto (file personali di Claude da non committare)
$gitignoreLines = @(
    '.claude/settings.local.json',
    'CLAUDE.local.md'
)
# Righe aggiunte al .gitattributes del progetto: lo script dei controlli deve avere fine riga LF
$gitattributesLines = @(
    '.githooks/* text eol=lf'
)

function Get-TemplateFiles {
    Get-ChildItem -Path $templateDir -Recurse -File -Force | ForEach-Object {
        $_.FullName.Substring($templateDir.Length + 1)
    }
}

function Test-StandardFile([string]$rel) {
    foreach ($dir in $standardDirs) {
        if ($rel.StartsWith("$dir\", [StringComparison]::OrdinalIgnoreCase)) { return $true }
    }
    return $false
}

function Resolve-Target {
    if (-not (Test-Path $Path -PathType Container)) {
        throw "La cartella '$Path' non esiste."
    }
    return (Resolve-Path $Path).Path
}

# Allinea le cartelle standard del progetto al template. Restituisce il numero di file cambiati.
function Sync-Standard([string]$target) {
    $changed = 0
    $templateStandard = @(Get-TemplateFiles | Where-Object { Test-StandardFile $_ })

    foreach ($rel in $templateStandard) {
        $src = Join-Path $templateDir $rel
        $dst = Join-Path $target $rel
        if (Test-Path $dst) {
            if ((Get-FileHash $src).Hash -eq (Get-FileHash $dst).Hash) {
                Write-Host "  = $rel (standard, già aggiornato)" -ForegroundColor DarkGray
                continue
            }
            Copy-Item $src $dst -Force
            Write-Host "  ~ $rel (standard, aggiornato)" -ForegroundColor Yellow
        } else {
            New-Item -ItemType Directory -Force (Split-Path $dst -Parent) | Out-Null
            Copy-Item $src $dst -Force
            Write-Host "  + $rel (standard)" -ForegroundColor Green
        }
        $changed++
    }

    # File dello standard che non esistono più nel template
    foreach ($dir in $standardDirs) {
        $projectStandard = Join-Path $target $dir
        if (-not (Test-Path $projectStandard)) { continue }
        $parentRel = Split-Path $dir -Parent
        Get-ChildItem $projectStandard -Recurse -File -Force | ForEach-Object {
            $rel = $_.FullName.Substring($target.Length + 1)
            if ($templateStandard -contains $rel) { return }
            if (Select-String -Path $_.FullName -Pattern $standardMarker -SimpleMatch -Quiet) {
                Remove-Item $_.FullName -Force
                Write-Host "  - $rel (non più nello standard, rimosso)" -ForegroundColor Yellow
                $script:syncRemoved++
            } else {
                Write-Host "  ! $rel non fa parte dello standard: spostalo in $parentRel\ (fuori da standard\)" -ForegroundColor Magenta
            }
        }
    }

    # Vecchia struttura: la regola git stava in .claude\rules\git.md
    $legacyGit = Join-Path $target '.claude\rules\git.md'
    if ((Test-Path $legacyGit) -and (Select-String -Path $legacyGit -Pattern 'commit e push li fa SOLO' -SimpleMatch -Quiet)) {
        Write-Host "  ! .claude\rules\git.md è della vecchia struttura: ora la regola è in standard\git.md, puoi eliminarlo" -ForegroundColor Magenta
    }

    # Permessi standard: segnala quelli mancanti in settings.json (non lo modifica)
    $projectSettings = Join-Path $target '.claude\settings.json'
    $templateSettings = Join-Path $templateDir '.claude\settings.json'
    if ((Test-Path $projectSettings) -and (Test-Path $templateSettings)) {
        $text = Get-Content $projectSettings -Raw -Encoding UTF8
        $templateJson = Get-Content $templateSettings -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @($templateJson.permissions.deny | Where-Object { -not $text.Contains("`"$_`"") })
        if ($missing.Count -gt 0) {
            Write-Host "  ! In .claude\settings.json mancano questi divieti dello standard (aggiungili in permissions.deny):" -ForegroundColor Magenta
            $missing | ForEach-Object { Write-Host "      `"$_`"" -ForegroundColor Magenta }
        }
        # Impostazioni dei modelli (es. "model", "advisorModel")
        $missingKeys = @($standardSettingKeys | Where-Object { $null -ne $templateJson.$_ -and -not ($text -match "`"$_`"\s*:") })
        if ($missingKeys.Count -gt 0) {
            Write-Host "  ! In .claude\settings.json mancano queste impostazioni dello standard (aggiungile al primo livello):" -ForegroundColor Magenta
            $missingKeys | ForEach-Object { Write-Host "      `"$_`": `"$($templateJson.$_)`"" -ForegroundColor Magenta }
        }
    }

    return $changed
}

function Get-AgentName([string]$file) {
    $m = Select-String -Path $file -Pattern '^name:\s*(.+?)\s*$' | Select-Object -First 1
    if ($m) { return $m.Matches[0].Groups[1].Value }
    return $null
}

# Possibili conflitti "meccanici" tra progetto e standard (i conflitti di contenuto
# li verifica Claude con /conflitti-standard). Restituisce il numero di conflitti da decidere.
function Find-Conflicts([string]$target) {
    $exFile = Join-Path $target '.claude\rules\eccezioni-standard.md'
    $exText = ''
    if (Test-Path $exFile) { $exText = Get-Content $exFile -Raw -Encoding UTF8 }
    $items = New-Object System.Collections.ArrayList   # coppie: (oggetto, descrizione)

    # 1. Regola del progetto con lo stesso nome di una regola dello standard
    $stdRulesDir = Join-Path $templateDir '.claude\rules\standard'
    if (Test-Path $stdRulesDir) {
        foreach ($name in (Get-ChildItem $stdRulesDir -File -Filter '*.md' | ForEach-Object Name)) {
            $p = Join-Path $target ".claude\rules\$name"
            if (-not (Test-Path $p)) { continue }
            # vecchia struttura: già segnalata a parte
            if ($name -eq 'git.md' -and (Select-String -Path $p -Pattern 'commit e push li fa SOLO' -SimpleMatch -Quiet)) { continue }
            [void]$items.Add(@(".claude/rules/$name", "la regola del progetto .claude\rules\$name ha lo stesso nome di standard\$name"))
        }
    }

    # 2. Subagente del progetto con lo stesso nome di uno dello standard
    $stdAgentsDir = Join-Path $templateDir '.claude\agents\standard'
    $projAgentsDir = Join-Path $target '.claude\agents'
    if ((Test-Path $stdAgentsDir) -and (Test-Path $projAgentsDir)) {
        $stdNames = @(Get-ChildItem $stdAgentsDir -Recurse -File -Filter '*.md' | ForEach-Object { Get-AgentName $_.FullName } | Where-Object { $_ })
        Get-ChildItem $projAgentsDir -Recurse -File -Filter '*.md' | Where-Object { $_.FullName -notlike '*\agents\standard\*' } | ForEach-Object {
            $n = Get-AgentName $_.FullName
            if ($n -and ($stdNames -contains $n)) {
                $rel = $_.FullName.Substring($target.Length + 1)
                [void]$items.Add(@("agente $n", "il subagente del progetto $rel ha lo stesso nome ($n) di un subagente dello standard"))
            }
        }
    }

    # 3. Impostazioni dei modelli con un valore diverso dallo standard
    $projectSettings = Join-Path $target '.claude\settings.json'
    $templateSettings = Join-Path $templateDir '.claude\settings.json'
    if ((Test-Path $projectSettings) -and (Test-Path $templateSettings)) {
        $text = Get-Content $projectSettings -Raw -Encoding UTF8
        $templateJson = Get-Content $templateSettings -Raw -Encoding UTF8 | ConvertFrom-Json
        foreach ($key in $standardSettingKeys) {
            $std = $templateJson.$key
            if ($null -eq $std) { continue }
            $m = [regex]::Match($text, "`"$key`"\s*:\s*`"([^`"]*)`"")
            if ($m.Success -and $m.Groups[1].Value -ne $std) {
                [void]$items.Add(@("settings.json: $key", "settings.json usa `"$key`": `"$($m.Groups[1].Value)`" invece di `"$std`" dello standard"))
            }
        }
    }

    $found = 0
    foreach ($it in $items) {
        if ($exText.Contains("**$($it[0])**")) {
            Write-Host "  = $($it[1]) (eccezione registrata)" -ForegroundColor DarkGray
        } else {
            Write-Host "  ? $($it[1])" -ForegroundColor Magenta
            $found++
        }
    }
    return $found
}

function Show-ConflictHint([int]$conflicts, [bool]$standardChanged) {
    if ($conflicts -gt 0 -or $standardChanged) {
        Write-Host ""
        if ($conflicts -gt 0) {
            Write-Host "Possibili conflitti tra progetto e standard: $conflicts (righe con '?')." -ForegroundColor Magenta
        } else {
            Write-Host "Lo standard è cambiato: controlla che le regole del progetto siano ancora compatibili." -ForegroundColor Magenta
        }
        Write-Host "Per vedere tutti i conflitti (anche di contenuto) e decidere come gestirli, apri Claude Code nel progetto ed esegui:  /conflitti-standard" -ForegroundColor Magenta
    }
}

function Invoke-Init {
    $target = Resolve-Target
    Write-Host "Struttura Claude in: $target" -ForegroundColor Cyan

    $created = 0; $skipped = 0
    foreach ($rel in Get-TemplateFiles | Where-Object { -not (Test-StandardFile $_) }) {
        $src = Join-Path $templateDir $rel
        $dst = Join-Path $target $rel
        if ((Test-Path $dst) -and -not $Force) {
            Write-Host "  = $rel (esiste già, lasciato com'è)" -ForegroundColor DarkGray
            $skipped++
            continue
        }
        New-Item -ItemType Directory -Force (Split-Path $dst -Parent) | Out-Null
        Copy-Item $src $dst -Force
        Write-Host "  + $rel" -ForegroundColor Green
        $created++
    }

    $standardChanged = Sync-Standard $target

    # .gitignore: aggiunge solo le righe mancanti
    $gi = Join-Path $target '.gitignore'
    $existing = @()
    if (Test-Path $gi) { $existing = Get-Content $gi }
    $missing = $gitignoreLines | Where-Object { $existing -notcontains $_ }
    if ($missing) {
        $block = @('', '# Claude (file personali)') + $missing
        if (-not (Test-Path $gi)) { $block = $block[1..($block.Count - 1)] }
        $text = ($block -join [Environment]::NewLine) + [Environment]::NewLine
        [IO.File]::AppendAllText($gi, $text, (New-Object Text.UTF8Encoding $false))
        Write-Host "  + .gitignore ($($missing -join ', '))" -ForegroundColor Green
    }

    # .gitattributes: aggiunge solo le righe mancanti
    $ga = Join-Path $target '.gitattributes'
    $existing = @()
    if (Test-Path $ga) { $existing = Get-Content $ga }
    $missing = $gitattributesLines | Where-Object { $existing -notcontains $_ }
    if ($missing) {
        $block = @('', '# claude-structure: script dei controlli automatici') + $missing
        if (-not (Test-Path $ga)) { $block = $block[1..($block.Count - 1)] }
        $text = ($block -join "`n") + "`n"
        [IO.File]::AppendAllText($ga, $text, (New-Object Text.UTF8Encoding $false))
        Write-Host "  + .gitattributes ($($missing -join ', '))" -ForegroundColor Green
    }

    $conflicts = Find-Conflicts $target

    Write-Host ""
    Write-Host "Fatto: $created file del progetto creati, $skipped già presenti; standard: $standardChanged file aggiornati." -ForegroundColor Cyan
    # In un progetto nuovo non ci sono regole del progetto da confrontare
    Show-ConflictHint $conflicts (($standardChanged -gt 0) -and ($skipped -gt 0))
    if ($created -gt 0) { Write-Host "Prossimo passo: compila i TODO in CLAUDE.md e .claude\context\project.md" }
    Show-HooksHint $target
}

# Ricorda come attivare lo script dei controlli automatici (non cambia la configurazione di git)
function Show-HooksHint([string]$target) {
    if (-not (Test-Path (Join-Path $target '.githooks\pre-commit'))) { return }
    if (-not (Test-Path (Join-Path $target '.git'))) {
        Write-Host "Controlli automatici prima del commit: dopo 'git init', attivali con  git config core.hooksPath .githooks" -ForegroundColor DarkGray
        return
    }
    $current = $null
    try { $current = (& git -C $target config --get core.hooksPath) 2>$null } catch { }
    # git config --get esce con 1 se la chiave manca: non deve diventare il codice d'uscita del comando
    $global:LASTEXITCODE = 0
    if ($current -ne '.githooks') {
        Write-Host "Controlli automatici prima del commit: compila i comandi in .githooks\pre-commit e attivali (una volta) con  git config core.hooksPath .githooks" -ForegroundColor Magenta
    }
}

function Invoke-Sync {
    $target = Resolve-Target
    if (-not (Test-Path (Join-Path $target '.claude'))) {
        throw "In '$target' non c'è la struttura Claude: esegui prima  claude-structure init"
    }
    Write-Host "Aggiorno lo standard in: $target" -ForegroundColor Cyan
    $script:syncRemoved = 0
    $changed = Sync-Standard $target
    $conflicts = Find-Conflicts $target
    Write-Host ""
    Write-Host "Fatto: $changed file dello standard aggiornati, $($script:syncRemoved) rimossi. I file del progetto non sono stati toccati." -ForegroundColor Cyan
    Show-ConflictHint $conflicts (($changed + $script:syncRemoved) -gt 0)
    if ($conflicts -eq 0 -and ($changed + $script:syncRemoved) -eq 0) {
        Write-Host "Nessun conflitto evidente. Per un controllo completo del contenuto: /conflitti-standard in Claude Code." -ForegroundColor DarkGray
    }
    Write-Host "Suggerimento: per prendere prima l'ultima versione da GitHub esegui  claude-structure update" -ForegroundColor DarkGray
}

function Invoke-Update {
    $repoFile = Join-Path $PSScriptRoot 'repo.txt'
    if (-not (Test-Path $repoFile)) {
        throw "repo.txt non trovato: installa prima claude-structure con install.ps1."
    }
    $repo, $branch = Get-Content $repoFile
    if (-not $branch) { $branch = 'main' }
    $url = "https://raw.githubusercontent.com/$repo/$branch/install.ps1"
    Write-Host "Aggiorno da $url" -ForegroundColor Cyan

    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    $installer = Join-Path ([IO.Path]::GetTempPath()) "claude-structure-install-$([Guid]::NewGuid().ToString('N')).ps1"
    try {
        $ProgressPreference = 'SilentlyContinue'
        Invoke-WebRequest -Uri $url -OutFile $installer -UseBasicParsing
        # L'installer gira in un processo separato, perché sostituisce anche questo script
        $env:CLAUDE_STRUCTURE_REPO = $repo
        $env:CLAUDE_STRUCTURE_BRANCH = $branch
        & powershell -NoProfile -ExecutionPolicy Bypass -File $installer
    }
    finally {
        Remove-Item $installer -Force -ErrorAction SilentlyContinue
    }
    Write-Host "Per portare lo standard aggiornato in un progetto, eseguici  claude-structure sync" -ForegroundColor Cyan
}

function Show-Tree {
    Write-Host "Template ($templateDir):" -ForegroundColor Cyan
    Get-TemplateFiles | Sort-Object | ForEach-Object {
        if (Test-StandardFile $_) { Write-Host "  $_   [standard]" -ForegroundColor Yellow } else { Write-Host "  $_" }
    }
}

function Show-Help {
    $lines = Get-Content $PSCommandPath -Encoding UTF8
    $end = [Array]::IndexOf($lines, '#>')
    $lines[1..($end - 1)] | Out-Host
}

switch ($Command.ToLower()) {
    'init' { Invoke-Init }
    'sync' { Invoke-Sync }
    'tree' { Show-Tree }
    'update' { Invoke-Update }
    { $_ -in 'help', '-h', '--help', '/?' } { Show-Help }
    default {
        Write-Host "Comando sconosciuto: $Command. Usa: init | sync | tree | update | help" -ForegroundColor Red
        exit 1
    }
}
