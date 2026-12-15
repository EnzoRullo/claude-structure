# claude-structure - installer
#
# Installazione / aggiornamento da GitHub (nessun git clone necessario):
#   irm https://raw.githubusercontent.com/TUO-UTENTE/claude-structure/main/install.ps1 | iex
#
# Installazione da una copia locale della cartella:
#   powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
#
# Cosa fa:
#   - scarica lo zip del repository (ramo main) e lo estrae
#   - copia lo strumento in %USERPROFILE%\.claude-structure
#   - aggiunge %USERPROFILE%\.claude-structure\bin al PATH dell'utente
#
# NOTA: questo file contiene solo caratteri ASCII di proposito, cosi' funziona
# anche quando viene eseguito con "irm ... | iex".

& {
    # ======= CONFIGURAZIONE: metti qui il tuo repository GitHub =======
    $Repo   = 'TUO-UTENTE/claude-structure'
    $Branch = 'main'
    # ==================================================================

    $ErrorActionPreference = 'Stop'

    # Override facoltativi (utili per test o fork)
    if ($env:CLAUDE_STRUCTURE_REPO)   { $Repo   = $env:CLAUDE_STRUCTURE_REPO }
    if ($env:CLAUDE_STRUCTURE_BRANCH) { $Branch = $env:CLAUDE_STRUCTURE_BRANCH }

    $dest = Join-Path $HOME '.claude-structure'
    $bin  = Join-Path $dest 'bin'
    $tmp  = $null

    try {
        # 1. Trova i file sorgente: copia locale oppure zip da GitHub
        $localRoot = $PSScriptRoot
        if ($localRoot -and (Test-Path (Join-Path $localRoot 'template')) -and -not $env:CLAUDE_STRUCTURE_ZIP) {
            $src = $localRoot
            Write-Host "Installo claude-structure dalla cartella locale $src" -ForegroundColor Cyan
        } else {
            $tmp = Join-Path ([IO.Path]::GetTempPath()) ("claude-structure-" + [Guid]::NewGuid().ToString('N'))
            New-Item -ItemType Directory -Force $tmp | Out-Null
            $zip = Join-Path $tmp 'repo.zip'

            if ($env:CLAUDE_STRUCTURE_ZIP) {
                Copy-Item $env:CLAUDE_STRUCTURE_ZIP $zip
                Write-Host "Installo claude-structure da $($env:CLAUDE_STRUCTURE_ZIP)" -ForegroundColor Cyan
            } else {
                if ($Repo -like 'TUO-UTENTE/*') {
                    throw "Repository non configurato: imposta `$Repo in install.ps1 (es. 'mario/claude-structure')."
                }
                $url = "https://github.com/$Repo/archive/refs/heads/$Branch.zip"
                Write-Host "Scarico $url" -ForegroundColor Cyan
                [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
                $ProgressPreference = 'SilentlyContinue'
                Invoke-WebRequest -Uri $url -OutFile $zip -UseBasicParsing
            }

            Expand-Archive -Path $zip -DestinationPath (Join-Path $tmp 'x') -Force
            # Lo zip di GitHub contiene una sola cartella: <repo>-<branch>
            $src = Get-ChildItem (Join-Path $tmp 'x') -Directory | Select-Object -First 1 -ExpandProperty FullName
            if (-not $src -or -not (Test-Path (Join-Path $src 'template'))) {
                throw "Lo zip scaricato non contiene la cartella 'template'."
            }
        }

        # 2. Copia pulita in %USERPROFILE%\.claude-structure
        New-Item -ItemType Directory -Force $dest | Out-Null
        foreach ($item in 'template', 'bin') {
            $old = Join-Path $dest $item
            if (Test-Path $old) { Remove-Item -Recurse -Force $old }
            Copy-Item (Join-Path $src $item) $dest -Recurse -Force
        }
        foreach ($file in 'claude-structure.ps1', 'install.ps1', 'README.md') {
            Copy-Item (Join-Path $src $file) $dest -Force
        }
        # Ricorda il repository, per "claude-structure update"
        Set-Content -Path (Join-Path $dest 'repo.txt') -Value "$Repo`n$Branch" -Encoding Ascii

        # 3. PATH utente
        $userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
        if ($null -eq $userPath) { $userPath = '' }
        $parts = @($userPath -split ';' | Where-Object { $_ -ne '' })
        if ($parts -notcontains $bin) {
            [Environment]::SetEnvironmentVariable('Path', (($parts + $bin) -join ';'), 'User')
            $env:Path = "$env:Path;$bin"
            Write-Host "Aggiunto al PATH utente: $bin" -ForegroundColor Green
            Write-Host "Negli altri terminali gia' aperti il comando funziona solo dopo averli riaperti." -ForegroundColor Yellow
        }

        Write-Host ""
        Write-Host "claude-structure installato in $dest" -ForegroundColor Green
        Write-Host "Uso: vai nella cartella di un progetto ed esegui  claude-structure" -ForegroundColor Cyan
    }
    finally {
        if ($tmp -and (Test-Path $tmp)) { Remove-Item -Recurse -Force $tmp }
    }
}
