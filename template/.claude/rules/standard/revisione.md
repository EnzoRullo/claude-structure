<!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->

# Revisione e controlli automatici: un secondo controllo prima di ogni commit

Chi scrive una modifica non è la persona giusta per giudicarla da solo. Prima del commit
le modifiche passano da due controlli: quelli automatici (test e lint, nello script
`.githooks/pre-commit`) e la revisione (`/revisione`, con l'agente `revisore`).

## Prima del commit
- A fine lavoro, **prima** di proporre il messaggio di commit, proponi `/revisione` all'utente.
  La lancia solo se l'utente dice di sì.
- Quando proponi il messaggio di commit, aggiungi nella risposta una riga **Revisione**:
  `fatta il AAAA-MM-GG, <esito>` oppure `non fatta`. Se dopo la revisione hai cambiato
  altro, scrivi `fatta prima delle ultime modifiche`.
- Una modifica minima (un errore di battitura, un commento) non richiede la proposta, ma la
  riga **Revisione** sì.

## Lo script dei controlli automatici
- Sta in `.githooks/pre-commit` ed è un file del progetto. Git lo esegue prima di ogni commit
  solo se è attivo (`git config core.hooksPath .githooks`). Se non è attivo, dillo
  all'utente una volta e dagli il comando da lanciare: **non lanciarlo tu**.
- I comandi dello script restano **allineati a `CLAUDE.md`** ("Eseguire i test", "Lint /
  format"): quando cambi uno dei due, aggiorna l'altro **nella stessa modifica**. Se in
  `CLAUDE.md` un comando è compilato e nello script è ancora `TODO`, proponi la riga.
- Lo script controlla, non decide: **non** togliere o indebolire un controllo, un test o una
  regola di lint per far passare un commit. Se un controllo fallisce, correggi la causa o
  segnala il problema all'utente.

## Cosa non fai mai
- Non disattivi lo script, non cambi `core.hooksPath`, non usi `--no-verify` né lo proponi
  come soluzione. Saltare i controlli è una scelta dell'utente, che la fa da solo.
- Non correggi i problemi della revisione senza il sì dell'utente.
