---
# claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync"
name: conflitti-standard
description: Confronta le regole di questo progetto con lo standard personale (cartelle standard/), mostra i conflitti e fa decidere all'utente come gestirli, uno per uno. Usala dopo "claude-structure sync", quando l'utente chiede di verificare i conflitti con lo standard, o quando noti una regola del progetto che contraddice lo standard.
---

# Conflitti tra regole del progetto e standard

Lo standard e le regole del progetto devono coesistere. Il tuo compito è trovare dove si
scontrano e far **decidere all'utente**: non risolvere nessun conflitto da solo.

## 1. Leggi lo standard
- `.claude/rules/standard/*.md` e `.claude/agents/standard/*.md`.
- Valori standard di `settings.json`: se esiste, leggi
  `~/.claude-structure/template/.claude/settings.json` (su Windows
  `%USERPROFILE%\.claude-structure\template\.claude\settings.json`); altrimenti ricavali
  da `.claude/rules/standard/models.md` e `git.md`.

## 2. Leggi le regole del progetto
- `CLAUDE.md` (e `CLAUDE.local.md`, se c'è);
- `.claude/rules/**/*.md` **esclusa** la cartella `standard/`;
- `.claude/agents/**/*.md` **esclusa** la cartella `standard/`;
- `.claude/settings.json`;
- `.claude/rules/eccezioni-standard.md`: le eccezioni già approvate.

Per cercare nei file puoi usare il subagente `Explore`.

## 3. Trova i conflitti
| Tipo | Esempio |
|---|---|
| **Contraddizione** | il progetto dice "fai X", lo standard dice "non fare X" |
| **Sovrapposizione** | stesso argomento, indicazioni diverse o ambigue (es. due modi diversi di fare i test) |
| **Duplicato** | il progetto ripete una regola già nello standard (lo standard è l'unica fonte: il duplicato va tolto) |
| **Nome duplicato** | un subagente del progetto ha lo stesso `name` di uno dello standard |
| **Impostazione diversa** | `settings.json` usa un valore diverso dallo standard (es. `"model"`) o non ha un divieto dello standard |

- Salta i conflitti già registrati in `eccezioni-standard.md`, **a meno che** la regola
  dello standard a cui si riferiscono sia cambiata: in quel caso riproponili.
- Non sono conflitti le regole del progetto che aggiungono dettagli compatibili con lo
  standard (es. lo standard dice "esegui i test", il progetto dice quale comando usare).

Se non trovi conflitti, dillo in una riga e fermati.

## 4. Mostra i conflitti
Una tabella con: numero, tipo, regola del progetto (`file:riga` e breve citazione),
regola dello standard (`file` e breve citazione), cosa succede se restano entrambe.

## 5. Fai decidere l'utente
Per **ogni** conflitto fai una domanda con queste opzioni (usa lo strumento per le domande,
se disponibile):
1. **Vale il progetto** (eccezione voluta): chiedi il motivo in breve e registrala in
   `.claude/rules/eccezioni-standard.md`.
2. **Vale lo standard**: modifica o togli la regola nel file del progetto.
3. **Riformula**: proponi un nuovo testo per la regola del progetto che la renda compatibile
   con lo standard; applicalo solo dopo il suo sì.
4. **Rimanda**: nessuna modifica; il conflitto verrà riproposto la prossima volta.

Per un **duplicato** proponi di togliere la copia dal progetto (opzione consigliata) o di lasciarla.
Se la soluzione giusta è cambiare lo standard stesso, dillo all'utente: va modificato il
template nel repository `claude-structure` e poi eseguito `claude-structure update` e `sync`.

## 6. Applica e riepiloga
- Modifica **solo** i file del progetto. **Mai** i file nelle cartelle `standard/`
  (`.claude/rules/standard/`, `.claude/agents/standard/`, `.claude/skills/conflitti-standard/`,
  `.claude/skills/verifica-staging/`, `.claude/skills/bilancio/`).
- Formato di ogni voce in `eccezioni-standard.md` (l'oggetto in grassetto serve a
  `claude-structure sync` per riconoscerla):
  `- **<oggetto>** — <cosa vale nel progetto>. Motivo: <motivo>. (AAAA-MM-GG)`
  dove `<oggetto>` è uno di: `.claude/rules/<file>.md`, `CLAUDE.md`, `settings.json: <chiave>`,
  `agente <Nome>`.
- Non fare commit: alla fine elenca i file modificati e le decisioni prese.
