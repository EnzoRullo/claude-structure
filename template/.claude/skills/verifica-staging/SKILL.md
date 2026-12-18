---
# claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync"
name: verifica-staging
description: Controllo unico prima di un deploy in staging. Verifica i requisiti di sicurezza (.claude/context/sicurezza.md), gli obblighi legali e privacy (.claude/context/legale.md), il piano di rilascio e rollback (.claude/context/rilascio.md) con le versioni (CHANGELOG.md), il documento operativo (.claude/context/operativo.md) e i percorsi chiave con l'accessibilità (.claude/context/utenti.md) portando una prova per ciascuno, aggiunge i controlli universali (segreti, dipendenze, licenze, dati personali, tracciamento, modifiche ai dati reversibili, note di rilascio aggiornate, variabili d'ambiente documentate, servizi con costo e responsabile, prove con persone, controlli di base di accessibilità) e scrive un solo rapporto con un esito unico. Usala prima di ogni deploy in staging o quando l'utente chiede di verificare sicurezza, privacy, licenze, backup, rollback, versioni, documentazione operativa, prove con utenti o accessibilità del progetto.
---

# Verifica prima dello staging

Il tuo compito è **controllare, non correggere**: non modificare il codice, non fare commit
né deploy, backup o ripristini, non installare strumenti e non contattare persone. Scrivi
solo il rapporto e, se serve, queste sezioni dei file di contesto: "Rischi segnalati da
valutare" in `sicurezza.md`; "Obblighi segnalati da valutare" e "Da verificare con un
esperto" in `legale.md`. `rilascio.md`, `operativo.md`, `utenti.md` e `CHANGELOG.md` non si
modificano.

Le verifiche sono cinque, ognuna con la sua procedura in un file accanto a questo:
- **Sicurezza**: `.claude/skills/verifica-staging/sicurezza.md`;
- **Legale e privacy**: `.claude/skills/verifica-staging/legale.md`;
- **Rilascio e rollback**: `.claude/skills/verifica-staging/rilascio.md`;
- **Documento operativo**: `.claude/skills/verifica-staging/operativo.md`;
- **Persone e accessibilità**: `.claude/skills/verifica-staging/utenti.md`.

## 1. Esegui le cinque procedure
Leggile ed eseguile tutte, nell'ordine. Valgono queste regole comuni:
- **Esiti**: **✓** verificato (con la prova), **✗** non rispettato (dove e perché),
  **?** da verificare (cosa manca per deciderlo). Un controllo che non si può eseguire
  (es. manca lo strumento) è un **?**, non un ✗. Le voci non applicabili o i semplici
  suggerimenti si segnano **—** e non entrano nei conteggi.
- **Domande all'utente**: raccogli quelle di tutte le procedure e falle **tutte insieme,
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
   "non pronto: 7 ✗ (sicurezza: 2 requisiti, 2 controlli; legale: 1 obbligo; rilascio:
   1 modifica ai dati; operativo: 1 voce; accessibilità: 1 voce), 3 ?"
   (una parte senza ✗ non compare tra parentesi).
   Si contano solo ✗ e **?** (non le voci —); un ambito legale senza risposta conta come un **?**;
2. **Sicurezza**: le voci elencate in fondo alla procedura di sicurezza;
3. **Legale e privacy**: le voci elencate in fondo alla procedura legale, con la nota
   "Verifica della presenza delle misure, non consulenza legale";
4. **Rilascio e rollback**: le voci elencate in fondo alla procedura di rilascio, con
   versione e note di rilascio;
5. **Documento operativo**: le voci elencate in fondo alla procedura operativa;
6. **Persone e accessibilità**: le voci elencate in fondo alla procedura di persone e
   accessibilità (se il progetto non ha un'interfaccia, una riga: "non applicabile" e il motivo);
7. **Domande aperte** (di tutte le parti, se non hanno avuto risposta);
8. **Promemoria per dopo la messa online**: requisiti e obblighi con Quando = `dopo`, i
   criteri di successo di `.claude/context/risultati.md` con la loro scadenza, da misurare
   con `/bilancio` (se il file manca o ha solo `TODO`, scrivilo: non è un **?**), e i
   servizi di `operativo.md` che scadono nei prossimi 60 giorni.

Infine riassumi all'utente in poche righe: esito, **✗** da correggere, domande aperte,
obblighi che attendono un esperto, se il rollback è stato provato, le note di rilascio mancanti e le variabili
d'ambiente o i servizi non documentati, i percorsi chiave non provati con persone. Non fare commit.
