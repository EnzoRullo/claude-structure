---
# claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync"
name: verifica-staging
description: Controllo unico prima di un deploy in staging. Verifica i requisiti di sicurezza (.claude/context/sicurezza.md) e gli obblighi legali e privacy (.claude/context/legale.md) portando una prova per ciascuno, aggiunge i controlli universali (segreti, dipendenze, licenze, dati personali, tracciamento) e scrive un solo rapporto con un esito unico. Usala prima di ogni deploy in staging o quando l'utente chiede di verificare sicurezza, privacy o licenze del progetto.
---

# Verifica prima dello staging

Il tuo compito è **controllare, non correggere**: non modificare il codice, non fare commit
né deploy. Scrivi solo il rapporto e, se serve, queste sezioni dei due file di contesto:
"Rischi segnalati da valutare" in `sicurezza.md`; "Obblighi segnalati da valutare" e
"Da verificare con un esperto" in `legale.md`.

Le verifiche sono due, ognuna con la sua procedura in un file accanto a questo:
- **Sicurezza**: `.claude/skills/verifica-staging/sicurezza.md`;
- **Legale e privacy**: `.claude/skills/verifica-staging/legale.md`.

## 1. Esegui le due procedure
Leggile ed eseguile entrambe, nell'ordine. Valgono queste regole comuni:
- **Esiti**: **✓** verificato (con la prova), **✗** non rispettato (dove e perché),
  **?** da verificare (cosa manca per deciderlo). Un controllo che non si può eseguire
  (es. manca lo strumento) è un **?**, non un ✗. Le voci non applicabili o i semplici
  suggerimenti si segnano **—** e non entrano nei conteggi.
- **Domande all'utente**: raccogli quelle di entrambe le procedure e falle **tutte insieme,
  una volta sola**, alla fine dei controlli. Se l'utente non può rispondere, le voci restano **?**.
- **Valori riservati**: segreti e dati personali non devono comparire né nel rapporto né nelle
  risposte, e le ricerche devono mostrare solo file e numero di riga (vedi le procedure).
- **Ultimo rapporto**: il più recente tra `.claude/plans/verifica-staging-*.md` e, nei progetti
  più vecchi, `.claude/plans/verifica-sicurezza-*.md`.
- **Ricerche nei file**: si fanno sui file versionati **escludendo `.claude/`** (regole, skill
  e contesto contengono le parole cercate): `git ls-files -z -- . ':!.claude'`.

## 2. Scrivi il rapporto
File `.claude/plans/verifica-staging-AAAA-MM-GG.md` (data locale di oggi). Se esiste già,
non sovrascriverlo: aggiungi `-2`, `-3`, ... (es. `verifica-staging-2026-12-18-2.md`). Contenuto:
1. **Esito** in una riga: *pronto per lo staging*, *pronto con riserve* (ci sono **?**) oppure
   *non pronto* (ci sono **✗**). I conteggi comprendono tutto, indicati per parte, es.
   "non pronto: 5 ✗ (sicurezza: 2 requisiti, 2 controlli; legale: 1 obbligo), 3 ?".
   Si contano solo ✗ e **?** (non le voci —); un ambito legale senza risposta conta come un **?**;
2. **Sicurezza**: le voci elencate in fondo alla procedura di sicurezza;
3. **Legale e privacy**: le voci elencate in fondo alla procedura legale, con la nota
   "Verifica della presenza delle misure, non consulenza legale";
4. **Domande aperte** (di entrambe le parti, se non hanno avuto risposta);
5. **Promemoria per dopo la messa online**: requisiti e obblighi con Quando = `dopo`.

Infine riassumi all'utente in poche righe: esito, **✗** da correggere, domande aperte e
obblighi che attendono un esperto. Non fare commit.
