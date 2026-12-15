<#
  claude-structure: crea la struttura standard per Claude in un progetto.

  Uso:
    claude-structure            # come "init" nella cartella corrente
    claude-structure init       # crea i file mancanti, non tocca quelli esistenti
    claude-structure init -Force   # sovrascrive anche i file esistenti
    claude-structure init -Path C:\percorso\progetto
    claude-structure tree       # mostra la struttura del template
    claude-structure update     # scarica da GitHub l'ultima versione
    claude-structure help
#>
param(
    [Parameter(Position = 0)]
    [string]$Command = 'init',
    [string]$Path = (Get-Location).Path,
    [switch]$Force
)

$ErrorActionPreference = 'Stop'
$templateDir = (Resolve-Path (Join-Path $PSScriptRoot 'template')).Path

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

function Invoke-Init {
    if (-not (Test-Path $Path -PathType Container)) {
        throw "La cartella '$Path' non esiste."
    }
    $target = (Resolve-Path $Path).Path
    Write-Host "Struttura Claude in: $target" -ForegroundColor Cyan

    $created = 0; $skipped = 0
    foreach ($rel in Get-TemplateFiles) {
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
    Write-Host "Fatto: $created file creati, $skipped già presenti." -ForegroundColor Cyan
    Write-Host "Prossimo passo: compila i TODO in CLAUDE.md e .claude\context\project.md"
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
}

function Show-Tree {
    Write-Host "Template ($templateDir):" -ForegroundColor Cyan
    Get-TemplateFiles | Sort-Object | ForEach-Object { Write-Host "  $_" }
}

switch ($Command.ToLower()) {
    'init' { Invoke-Init }
    'tree' { Show-Tree }
    'update' { Invoke-Update }
    { $_ -in 'help', '-h', '--help', '/?' } { Get-Content $PSCommandPath -Encoding UTF8 | Select-Object -Skip 1 -First 10 | Out-Host }
    default {
        Write-Host "Comando sconosciuto: $Command. Usa: init | tree | update | help" -ForegroundColor Red
        exit 1
    }
}
