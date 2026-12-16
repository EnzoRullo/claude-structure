<#
  claude-structure: crea la struttura standard per Claude in un progetto.

  Uso:
    claude-structure            # come "init" nella cartella corrente
    claude-structure init       # crea i file mancanti e aggiorna lo standard
    claude-structure init -Force   # sovrascrive anche i file del progetto
    claude-structure sync       # aggiorna solo lo standard (.claude\rules\standard)
    claude-structure tree       # mostra la struttura del template
    claude-structure update     # scarica da GitHub l'ultima versione del template
    claude-structure help
  Opzione per init e sync:  -Path C:\percorso\progetto

  Due tipi di file:
    - standard (.claude\rules\standard\): uguali in tutti i progetti, gestiti dallo
      strumento e sempre sovrascritti da init e sync. Non modificarli nel progetto.
    - progetto (tutto il resto): creati una volta sola, poi sono tuoi.
#>
param(
    [Parameter(Position = 0)]
    [string]$Command = 'init',
    [string]$Path = (Get-Location).Path,
    [switch]$Force
)

$ErrorActionPreference = 'Stop'
$templateDir = (Resolve-Path (Join-Path $PSScriptRoot 'template')).Path

# Cartella dello standard personale, gestita dallo strumento
$standardRel = '.claude\rules\standard'
# Testo presente in ogni file dello standard (serve a riconoscerli)
$standardMarker = 'claude-structure:standard'

# Righe aggiunte al .gitignore del progetto (file personali di Claude da non committare)
$gitignoreLines = @(
    '.claude/settings.local.json',
    'CLAUDE.local.md'
)

function Get-TemplateFiles {
    Get-ChildItem -Path $templateDir -Recurse -File -Force | ForEach-Object {
        $_.FullName.Substring($templateDir.Length + 1)
    }
}

function Test-StandardFile([string]$rel) {
    return $rel.StartsWith("$standardRel\", [StringComparison]::OrdinalIgnoreCase)
}

function Resolve-Target {
    if (-not (Test-Path $Path -PathType Container)) {
        throw "La cartella '$Path' non esiste."
    }
    return (Resolve-Path $Path).Path
}

# Allinea .claude\rules\standard del progetto al template. Restituisce il numero di file cambiati.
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
    $projectStandard = Join-Path $target $standardRel
    if (Test-Path $projectStandard) {
        Get-ChildItem $projectStandard -Recurse -File -Force | ForEach-Object {
            $rel = $_.FullName.Substring($target.Length + 1)
            if ($templateStandard -contains $rel) { return }
            if (Select-String -Path $_.FullName -Pattern $standardMarker -SimpleMatch -Quiet) {
                Remove-Item $_.FullName -Force
                Write-Host "  - $rel (non più nello standard, rimosso)" -ForegroundColor Yellow
                $script:syncRemoved++
            } else {
                Write-Host "  ! $rel non fa parte dello standard: spostalo in .claude\rules\ (fuori da standard\)" -ForegroundColor Magenta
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
        $deny = (Get-Content $templateSettings -Raw -Encoding UTF8 | ConvertFrom-Json).permissions.deny
        $missing = @($deny | Where-Object { -not $text.Contains("`"$_`"") })
        if ($missing.Count -gt 0) {
            Write-Host "  ! In .claude\settings.json mancano questi divieti dello standard (aggiungili in permissions.deny):" -ForegroundColor Magenta
            $missing | ForEach-Object { Write-Host "      `"$_`"" -ForegroundColor Magenta }
        }
    }

    return $changed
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

    Write-Host ""
    Write-Host "Fatto: $created file del progetto creati, $skipped già presenti; standard: $standardChanged file aggiornati." -ForegroundColor Cyan
    Write-Host "Prossimo passo: compila i TODO in CLAUDE.md e .claude\context\project.md"
}

function Invoke-Sync {
    $target = Resolve-Target
    if (-not (Test-Path (Join-Path $target '.claude'))) {
        throw "In '$target' non c'è la struttura Claude: esegui prima  claude-structure init"
    }
    Write-Host "Aggiorno lo standard in: $target" -ForegroundColor Cyan
    $script:syncRemoved = 0
    $changed = Sync-Standard $target
    Write-Host ""
    Write-Host "Fatto: $changed file dello standard aggiornati, $($script:syncRemoved) rimossi. I file del progetto non sono stati toccati." -ForegroundColor Cyan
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
