# CLAUDE.md

Istruzioni per Claude su questo progetto. Questo file viene caricato automaticamente
all'inizio di ogni sessione: tienilo breve, concreto e aggiornato.

## Il progetto
@.claude/context/project.md

## Comandi principali
- Installare le dipendenze: `TODO`
- Avviare in sviluppo: `TODO`
- Eseguire i test: `TODO`
- Lint / format: `TODO`

## Regola obbligatoria: niente commit e niente push
**Claude non esegue mai `git commit` né `git push`: commit e push li fa sempre e solo l'utente.**
Lascia le modifiche non committate e, a fine lavoro, proponi il messaggio di commit.
Dettagli in `.claude/rules/git.md`.

## Come lavorare
- Prima di modificare codice, leggi i file coinvolti e segui lo stile esistente.
- Dopo ogni modifica significativa esegui i test.
- Non leggere né committare file con segreti (`.env`, credenziali, chiavi).
- Le regole di stile e le convenzioni sono in `.claude/rules/` (caricate automaticamente).

## Contesto da leggere quando serve
- Architettura: `.claude/context/architecture.md`
- Decisioni già prese (ADR): `.claude/context/decisions/`
- Piani di lavoro in corso: `.claude/plans/`
