# claude-structure

Struttura standard personale per i file di Claude in ogni progetto, installabile con un comando.

## Struttura creata nel progetto

```
progetto/
├── CLAUDE.md                     # Istruzioni principali: Claude lo carica a ogni sessione
├── .gitignore                    # + .claude/settings.local.json, CLAUDE.local.md
└── .claude/
    ├── settings.json             # Permessi e impostazioni condivise del progetto
    ├── rules/                    # Regole sempre attive (stile, convenzioni): un .md per tema
    │   ├── code-style.md
    │   └── git.md                #   OBBLIGATORIA: Claude non fa commit né push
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

## Installazione (una volta sola)

Su qualsiasi PC Windows, da PowerShell (non serve git):

```powershell
irm https://raw.githubusercontent.com/EnzoRullo/claude-structure/main/install.ps1 | iex
```

Il comando scarica lo zip del repository, installa lo strumento in
`%USERPROFILE%\.claude-structure` e lo aggiunge al PATH dell'utente.
I terminali già aperti vanno riaperti.

In alternativa, da una copia locale della cartella:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

## Aggiornare il proprio standard

1. Modifica i file in `template/` e caricali sul repository GitHub.
2. Su ogni PC esegui `claude-structure update`.

## Configurazione del repository

Repository: https://github.com/EnzoRullo/claude-structure

È impostato nella variabile `$Repo` all'inizio di `install.ps1`. Se cambi repository,
aggiorna quella variabile e il comando di installazione qui sopra.
Il repository deve essere **pubblico**, perché il download avviene senza autenticazione.

## Uso

```powershell
cd C:\percorso\mio-progetto
claude-structure            # crea i file mancanti (non sovrascrive niente)
claude-structure init -Force   # sovrascrive anche i file esistenti
claude-structure tree       # mostra cosa contiene il template
claude-structure update     # scarica da GitHub l'ultima versione
```

## Disinstallazione

Elimina `%USERPROFILE%\.claude-structure` e togli `...\.claude-structure\bin`
dalla variabile PATH dell'utente.
