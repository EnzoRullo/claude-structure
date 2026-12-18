---
# claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync"
name: verifica-sicurezza
description: Controllo d'insieme della sicurezza prima di un deploy in staging. Ripercorre tutti i requisiti di .claude/context/sicurezza.md portando una prova per ciascuno, aggiunge i controlli universali (segreti, dipendenze) e scrive un rapporto. Usala prima di ogni deploy in staging o quando l'utente chiede di verificare la sicurezza del progetto.
---

# Verifica di sicurezza prima dello staging

Il tuo compito è **controllare, non correggere**: non modificare il codice, non fare commit
né deploy. Scrivi solo il rapporto e, se serve, la sezione "Rischi segnalati da valutare"
di `.claude/context/sicurezza.md`.

## 1. Leggi i requisiti
- `.claude/context/sicurezza.md`. Se manca o la tabella contiene solo `TODO`, dillo all'utente
  e proponi di ricavarla dal documento di progetto. Se decide di proseguire comunque, esegui
  solo i controlli universali (passo 3) e scrivi nel rapporto che i requisiti mancano.
- Le sezioni **Sicurezza** dei piani in `.claude/plans/` e l'ultimo rapporto
  `verifica-sicurezza-*.md`, se c'è: dicono cosa è già stato toccato e verificato.
- Lo **Storico delle modifiche** di `sicurezza.md`: i requisiti cambiati dopo l'ultimo rapporto
  vanno verificati con la misura nuova, anche se un piano li aveva già dati per verificati.

## 2. Verifica ogni requisito con Quando = `sviluppo` o `staging`
Porta una prova, secondo la colonna "Come si verifica":
- **test**: eseguilo (il comando è in `CLAUDE.md`) e riporta l'esito;
- **codice**: indica dove la misura è applicata (`file:riga`). Se deve valere in più punti
  (es. tutte le API, tutti i comandi), controllali tutti, aiutandoti con il subagente `Explore`;
- **configurazione**: indica file e impostazione. Mai copiare valori segreti;
- **domanda**: ciò che non si vede dal codice (ambiente di staging, accessi, backup).
  Raccogli tutte le domande e falle insieme, una volta sola.

Esiti: **✓** verificato (con la prova), **✗** non rispettato (dove e perché),
**?** da verificare (cosa manca per deciderlo).
Segna anche i requisiti che nessun piano in `.claude/plans/` ha toccato.
I requisiti con Quando = `dopo` non si verificano qui: vanno nel promemoria finale.

## 3. Controlli universali
- **Segreti nei file versionati**: con `git ls-files` sai cosa è versionato (anche i file
  solo in stage); cerca password, token e chiavi scritti in chiaro (es. `password`, `secret`,
  `api_key`, `token`, `-----BEGIN`). Non leggere `.env` né i file esclusi in `settings.json`.
  - **Non far comparire i valori nemmeno a te**: la ricerca deve stampare solo file e numero
    di riga, mai il contenuto della riga. Per esempio:
    `git ls-files -z | xargs -0 grep -n -i -E '<parole>' | cut -d: -f1,2`
    (con Grep: modalità che elenca solo file e righe, senza il testo).
  - Per capire se una riga è un segreto o solo un nome (es. una funzione `hash_password`),
    guarda il **nome** della variabile o della funzione; se non basta, leggi la riga ma non
    riportarne mai il valore, né nel rapporto né nelle risposte.
  - Nel rapporto: file, riga e tipo di segreto (es. "chiave API"), mai il valore.
- **Dipendenze**: se il progetto ha uno strumento di controllo (es. `npm audit`, `pip-audit`,
  `cargo audit`, `dotnet list package --vulnerable`), eseguilo in sola lettura. Non installare
  strumenti nuovi senza il sì dell'utente; se non ce ne sono, scrivilo.
- **Impostazioni di staging**: modalità debug o sviluppo spenta nella configurazione destinata
  allo staging, se il progetto ne ha una.
- Se in Claude Code è disponibile `/security-review`, suggerisci all'utente di eseguirlo:
  analizza le modifiche in sospeso, mentre questa skill controlla i requisiti.

## 4. Rischi nuovi
Se noti rischi non coperti dai requisiti, non aggiungerli alla tabella: elencali nel rapporto
e in "Rischi segnalati da valutare" di `.claude/context/sicurezza.md`. Decide l'utente.

## 5. Scrivi il rapporto
File `.claude/plans/verifica-sicurezza-AAAA-MM-GG.md` (data locale di oggi), con:
1. **Esito** in una riga: *pronto per lo staging*, *pronto con riserve* (ci sono **?**) oppure
   *non pronto* (ci sono **✗**). I conteggi comprendono **sia i requisiti sia i controlli
   universali**, indicati separatamente, es. "non pronto: 4 ✗ (2 requisiti, 2 controlli
   universali), 1 ?". Un controllo non eseguibile (es. nessuno strumento per le dipendenze)
   è un **?**, non un ✗;
2. tabella dei requisiti: ID, requisito, esito, prova o motivo;
3. esito dei controlli universali;
4. requisiti cambiati dall'ultima verifica e piani che restano da riverificare;
5. requisiti non toccati da nessun piano;
6. rischi nuovi da valutare;
7. promemoria per dopo la messa online (requisiti `dopo`).

Infine riassumi all'utente in poche righe: esito, **✗** da correggere, domande aperte.
Non fare commit.
