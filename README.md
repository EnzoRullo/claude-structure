# claude-structure

Struttura standard personale per i file di Claude in ogni progetto, installabile con un comando.

## Struttura creata nel progetto

```
progetto/
├── CLAUDE.md                     # Istruzioni principali: Claude lo carica a ogni sessione
├── .gitignore                    # + .claude/settings.local.json, CLAUDE.local.md
└── .claude/
    ├── settings.json             # Permessi e impostazioni condivise del progetto
    ├── rules/                    # Regole sempre attive: un .md per tema
    │   ├── code-style.md         #   regole di QUESTO progetto (tue)
    │   └── standard/             #   STANDARD PERSONALE, gestito da claude-structure
    │       ├── git.md            #     OBBLIGATORIA: Claude non fa commit né push
    │       └── workflow.md       #     come lavorare, dove stanno le informazioni
    ├── context/                  # Documentazione per Claude (letta quando serve)
    │   ├── project.md            #   cos'è il progetto, stack, glossario (importato in CLAUDE.md)
    │   ├── architecture.md       #   componenti e flussi
    │   └── decisions/            #   decisioni architetturali (ADR), una per file
    │       └── 0000-template.md
    ├── plans/                    # Piani di lavoro e note tra una sessione e l'altra
    ├── skills/                   # Skill del progetto: una cartella per skill con SKILL.md
    └── agents/                   # Subagenti: un file .md per agente
```

| Cartella / file | Chi lo legge | Quando |
|---|---|---|
| `CLAUDE.md` | Claude Code | Sempre, all'avvio |
| `.claude/rules/*.md` | Claude Code | Sempre, all'avvio |
| `.claude/context/project.md` | Claude Code | Sempre (importato con `@` da CLAUDE.md) |
| `.claude/context/*`, `plans/` | Claude | Quando serve, su indicazione di CLAUDE.md |
| `.claude/settings.json` | Claude Code | Impostazioni e permessi del progetto |
| `.claude/skills/`, `agents/` | Claude Code | Skill e subagenti richiamabili |

Regola pratica: ciò che viene caricato sempre (`CLAUDE.md`, `rules/`) va tenuto **breve**;
i dettagli vanno in `context/`, che Claude apre solo quando servono.

## Standard e progetto: due tipi di file

| | Standard | Progetto |
|---|---|---|
| Dove | `.claude/rules/standard/` | tutto il resto (`CLAUDE.md`, `context/`, `rules/*.md`, `settings.json`, ...) |
| Contenuto | il tuo modo di lavorare, uguale in tutti i progetti | informazioni e regole del singolo progetto |
| Chi lo modifica | solo il template su GitHub | tu, nel progetto |
| `init` | creato e **sempre riallineato** al template | creato solo se manca |
| `sync` | **riallineato** al template | **mai toccato** |
| `init -Force` | riallineato | sovrascritto con il template |

- Non modificare i file di `standard/` nel progetto: al prossimo `sync` tornano come il template.
  Per una regola solo di quel progetto crea un file in `.claude/rules/` (fuori da `standard/`).
- Ogni file dello standard contiene il marcatore `claude-structure:standard`. Se un file
  viene tolto dal template, `sync` lo elimina anche dai progetti; i file senza marcatore
  in `standard/` non vengono mai cancellati, solo segnalati.
- `settings.json` è del progetto: `sync` non lo modifica, ma segnala i divieti dello
  standard (es. `git commit`, `git push`) che mancano.

## Installazione (una volta sola, non serve git)

**Windows** (PowerShell):

```powershell
irm https://raw.githubusercontent.com/EnzoRullo/claude-structure/main/install.ps1 | iex
```

**macOS e Linux** (Terminale):

```bash
curl -fsSL https://raw.githubusercontent.com/EnzoRullo/claude-structure/main/install.sh | bash
```

Il comando scarica il repository, installa lo strumento in `~/.claude-structure`
(su Windows `%USERPROFILE%\.claude-structure`) e lo aggiunge al PATH.
Su macOS/Linux il PATH viene aggiunto al file di avvio della shell
(`~/.zshrc`, `~/.bashrc`, `~/.config/fish/config.fish` o `~/.profile`).
I terminali già aperti vanno riaperti.

In alternativa, da una copia locale della cartella:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1   # Windows
```

```bash
bash install.sh   # macOS / Linux
```

## Aggiornare il proprio standard

1. Modifica i file in `template/.claude/rules/standard/` e caricali sul repository GitHub.
   Ogni nuovo file dello standard deve iniziare con il marcatore (copia la prima riga di `git.md`).
2. Su ogni PC esegui `claude-structure update` (aggiorna la copia del template sul PC).
3. In ogni progetto esegui `claude-structure sync` (aggiorna lo standard, il resto non si tocca).

Il template è unico: Windows, macOS e Linux usano la stessa cartella `template/`.

## Configurazione del repository

Repository: https://github.com/EnzoRullo/claude-structure

È impostato all'inizio dei due installer: variabile `$Repo` in `install.ps1`
e `REPO` in `install.sh`. Se cambi repository, aggiorna entrambi e i comandi qui sopra.
Il repository deve essere **pubblico**, perché il download avviene senza autenticazione.

## Uso

Uguale su tutti i sistemi:

```bash
cd percorso/mio-progetto
claude-structure            # crea i file mancanti e aggiorna lo standard
claude-structure sync       # aggiorna solo lo standard, non tocca i file del progetto
claude-structure init -Force   # sovrascrive anche i file del progetto (su macOS/Linux anche --force)
claude-structure tree       # mostra cosa contiene il template ([standard] = file gestiti)
claude-structure update     # scarica da GitHub l'ultima versione del template
```

## File dello strumento

| File | Sistema | A cosa serve |
|---|---|---|
| `install.ps1` | Windows | Installer |
| `claude-structure.ps1` + `bin/claude-structure.cmd` | Windows | Il comando |
| `install.sh` | macOS / Linux | Installer |
| `bin/claude-structure` | macOS / Linux | Il comando (bash) |
| `template/` | tutti | La struttura copiata nei progetti |

## Disinstallazione

- **Windows:** elimina `%USERPROFILE%\.claude-structure` e togli `...\.claude-structure\bin`
  dalla variabile PATH dell'utente.
- **macOS / Linux:** `rm -rf ~/.claude-structure` e togli le righe `# claude-structure`
  dal file di avvio della shell.
