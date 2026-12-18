---
# claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync"
name: revisione
description: Revisione delle modifiche non committate prima del commit. Esegue i controlli automatici del progetto (.githooks/pre-commit), fa rileggere le modifiche all'agente revisore, che non conosce la conversazione, e scrive in chat un esito breve per voce (controlli, correttezza, test, stile, regole, segreti, requisiti toccati). Usala a fine lavoro, prima di proporre il messaggio di commit, o quando l'utente chiede di rivedere le modifiche.
---

# Revisione prima del commit

Il tuo compito è **far controllare e riferire, non correggere**: in questa skill non
modifichi file, non aggiungi file al commit (`git add`), non fai commit, non tocchi
`.githooks/` né la configurazione di git. Le correzioni si fanno dopo, solo con il sì
dell'utente.

## 1. Cosa c'è da rivedere
- Se la cartella non è un repository git, fermati e dillo all'utente.
- `git status --porcelain`: se è vuoto, non c'è niente da rivedere; dillo e fermati.
- Le modifiche da rivedere sono **tutte quelle non committate**: modificate, aggiunte al
  commit e file nuovi. Se il progetto non ha ancora nessun commit, tutto è nuovo.
- **File di segreti** tra le modifiche (`.env`, `.env.*`, chiavi, credenziali): non aprirli.
  Restano nell'elenco, segnati "file di segreti, da non leggere": nell'esito sono un ✗ in
  **Segreti** (rischiano di finire nel commit) e, se `.gitignore` non li esclude, proponi la
  riga da aggiungere.
- Se l'utente chiede di rivedere solo alcuni file, limita la revisione a quelli e scrivilo
  nell'esito.

## 2. Controlli automatici
- Lo script è `.githooks/pre-commit`. Se manca, questa voce è **?**: proponi
  `claude-structure init` (lo crea senza toccare gli altri file) e, intanto, esegui i comandi
  di test e lint di `CLAUDE.md` se sono compilati.
- Se c'è, eseguilo dalla cartella principale del progetto: `sh .githooks/pre-commit`. Esiti:
  - tutto `[OK]` → **✓**;
  - un `[XX]` → **✗** per ogni controllo fallito, con le prime righe utili dell'errore;
  - un `[--]` (comando non compilato) → **?**. Se `CLAUDE.md` ha il comando corrispondente,
    proponi la riga da mettere nello script, senza scriverla.
- Controlla se lo script è attivo: `git config --get core.hooksPath` deve dare `.githooks`.
  Se non lo è, non cambia l'esito: va nel **Promemoria** con il comando che l'utente deve
  lanciare, `git config core.hooksPath .githooks`. Non lanciarlo tu.

## 3. Il revisore
- Lancia l'agente **revisore** (subagente `revisore`). Passagli solo:
  - l'elenco dei file da rivedere, ciascuno con lo stato (modificato, nuovo, eliminato) e,
    per i file di segreti, "da non leggere";
  - l'esito di ogni controllo automatico (✓ / ✗ / ?), con le righe utili dell'errore. Non le
    tue proposte su come sistemarli: quelle restano per l'esito;
  - il percorso del piano in `.claude/plans/` se il lavoro ne seguiva uno.
- **Non** passargli la conversazione, le tue spiegazioni o cosa volevi fare: deve giudicare
  le modifiche come le vedrebbe chi arriva dopo.
- Se il subagente `revisore` non è disponibile (non compare tra i subagenti, o il lancio
  fallisce), proponi `claude-structure sync` e fai tu
  la revisione con le stesse voci di `.claude/agents/standard/revisore.md`, se il file c'è,
  oppure con le voci dell'esito sotto. Scrivi nell'esito che **non è una revisione
  indipendente**.

## 4. L'esito, in chat
Non scrivere file. Riporta l'esito così, breve:

```
Revisione del AAAA-MM-GG — N file
Esito: pronta per il commit | da chiarire: N ? | da correggere: N ✗, N ?

1. Controlli automatici: ✓ / ✗ / ? — cosa
2. Correttezza: …
3. Test: …
4. Stile: …
5. Regole: …
6. Segreti: …
7. Requisiti toccati: …

Domande
- …

Promemoria
- …
```

- Per ogni voce: l'esito e i problemi (`percorso:riga`, cosa e perché, una riga ciascuno),
  come li ha riportati il revisore. Non aggiungere problemi tuoi e non togliere i suoi; se
  ne ritieni uno sbagliato, lascialo e scrivi accanto perché, in una riga.
- **Conteggi**: N ✗ e N ? contano i **problemi**, non le voci (una voce con due problemi ✗
  conta 2). Un controllo automatico fallito è un problema della voce 1. Se il revisore ne
  indica la causa nel codice (es. la riga sbagliata che fa fallire un test), è **lo stesso
  problema**: riportala nella sua voce con "(vedi Controlli automatici)" e non contarla una
  seconda volta. Il revisore segue la stessa regola tra le sue voci: un "(vedi …)" non si
  conta, e nemmeno le voci —. **Pronta per il commit** solo con zero ✗ e zero ?; **da chiarire** con zero ✗ e
  almeno un ?; altrimenti **da correggere**. Ricontali prima di scrivere la riga Esito.
- **Domande**: una per ogni ? (anche quelli senza una domanda del revisore), comprensibile
  senza leggere il codice.
- **Promemoria**: script dei controlli non attivo; voci che non hai potuto verificare.
- **Segreti**: per un valore riservato scrivi solo file e riga, mai il valore.

## 5. Dopo l'esito
- Con dei ✗: elenca le correzioni che proponi e chiedi all'utente se procedere. Dopo le
  correzioni proponi di rieseguire `/revisione`.
- Con solo dei ?: aspetta le risposte dell'utente prima di proporre il commit.
- **Pronta per il commit**: proponi il messaggio di commit e i comandi, che lancia l'utente
  (vedi `standard/git.md`), con la riga `Revisione: AAAA-MM-GG, pronta` nella risposta.
- Se i requisiti toccati riguardano un rilascio in staging vicino, proponi anche
  `/verifica-staging`.
