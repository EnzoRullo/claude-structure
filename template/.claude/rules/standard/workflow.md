<!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->

# Come lavorare (standard personale)

## Codice
- Prima di modificare codice, leggi i file coinvolti e segui lo stile esistente.
- Dopo ogni modifica significativa esegui i test.
- Commenti: spiegano il *perché*, non il *cosa*.
- Non leggere né committare file con segreti (`.env`, credenziali, chiavi).

## Dove stanno le informazioni
- `CLAUDE.md`: comandi e note di questo progetto.
- `.claude/context/project.md`: cos'è il progetto, stack, glossario.
- `.claude/context/architecture.md`: componenti e flussi. Leggilo prima di modifiche strutturali.
- `.claude/context/decisions/`: decisioni già prese (ADR). Consultale prima di proporre
  cambi di approccio; per una nuova decisione copia `0000-template.md`.
- `.claude/plans/`: piani di lavoro in corso.
- `.claude/rules/` (fuori da `standard/`): regole specifiche di questo progetto.
  Se contraddicono lo standard, vale la regola del progetto.
- `.claude/rules/standard/`: questo standard, uguale in tutti i progetti. Non modificarlo
  nel progetto: le regole nuove o diverse vanno in `.claude/rules/`.
