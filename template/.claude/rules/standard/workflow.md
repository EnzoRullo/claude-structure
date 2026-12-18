<!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->

# Come lavorare (standard personale)

## Codice
- Prima di modificare codice, leggi i file coinvolti e segui lo stile esistente.
- Dopo ogni modifica significativa esegui i test.
- Prima del commit: controlli automatici e `/revisione` (vedi `standard/revisione.md`).
- Commenti: spiegano il *perché*, non il *cosa*.
- Non leggere né committare file con segreti (`.env`, credenziali, chiavi).

## Dove stanno le informazioni
- `CLAUDE.md`: comandi e note di questo progetto.
- `.githooks/pre-commit`: controlli automatici (test, lint) eseguiti da git prima di ogni
  commit, con gli stessi comandi di `CLAUDE.md`.
- `.claude/context/project.md`: cos'è il progetto, stack, glossario.
- `.claude/context/architecture.md`: componenti e flussi. Leggilo prima di modifiche strutturali.
- `.claude/context/decisions/`: decisioni già prese (ADR). Consultale prima di proporre
  cambi di approccio; per una nuova decisione copia `0000-template.md`.
- `.claude/context/sicurezza.md`: requisiti di sicurezza del progetto (vedi `standard/sicurezza.md`).
- `.claude/context/legale.md`: obblighi legali e privacy del progetto (vedi `standard/legale.md`).
- `.claude/context/rilascio.md`: come si rilascia e come si torna indietro (vedi
  `standard/rilascio.md`).
- `.claude/context/risultati.md`: criteri di successo e registro dei bilanci (vedi
  `standard/risultati.md`).
- `.claude/context/operativo.md`: installazione, variabili d'ambiente, servizi e costi,
  contatti e fine vita (vedi `standard/operativo.md`).
- `.claude/context/utenti.md`: percorsi chiave, accessibilità e prove con persone (vedi
  `standard/utenti.md`).
- `CHANGELOG.md`: versioni e cosa cambia in ognuna (vedi `standard/versioni.md`).
- `.claude/plans/`: piani di lavoro in corso.
- `.claude/rules/` (fuori da `standard/`): regole specifiche di questo progetto.
- `.claude/rules/standard/`: questo standard, uguale in tutti i progetti. Non modificarlo
  nel progetto: le regole nuove o diverse vanno in `.claude/rules/`.

## Conflitti tra progetto e standard
- Le regole del progetto e lo standard coesistono: quelle del progetto possono aggiungere
  dettagli compatibili con lo standard.
- Se una regola del progetto **contraddice** lo standard, vale quella del progetto **solo** se
  è registrata in `.claude/rules/eccezioni-standard.md`. Altrimenti non scegliere da solo:
  segnala il conflitto all'utente e proponi `/conflitti-standard`.
