<!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->

# Procedura: verifica del documento operativo

Parte della skill `/verifica-staging`: esiti, domande e rapporto seguono le regole comuni
del suo `SKILL.md`.

Controlli che chi arriva dopo possa installare, configurare e tenere in vita il sistema, e
che servizi, costi e responsabili siano scritti. **Non chiudere, disdire o modificare**
account e servizi: leggi, cerca e chiedi. Non leggere mai `.env` o altri file con valori
riservati; un file di esempio (es. `.env.example`) si può leggere.

## 1. Leggi il documento operativo
- `.claude/context/operativo.md`. Se manca, è un **✗** ("manca il documento operativo") e
  proponi all'utente di crearlo con `claude-structure init`, che aggiunge solo i file
  mancanti; prosegui con il passo 3 (le variabili usate nel codice vanno comunque elencate).
- Lo **Storico delle modifiche** e l'ultimo rapporto: cosa è cambiato dopo l'ultimo
  rapporto. Senza un rapporto precedente, tutto è nuovo.

## 2. Il documento è completo?
Per ogni voce: **✓** se è compilata in modo che qualcuno possa seguirla senza chiedere
(comandi, nomi, persone o ruoli), **?** se contiene `TODO` o è vaga (es. "installare le
dipendenze" senza comando), **✗** se contraddice ciò che vedi nel progetto (es. un comando o
uno script citato che non esiste, un prerequisito diverso da quello dichiarato nei file del
progetto). Una voce fatta di più parti ha l'esito peggiore delle sue parti e conta una
volta sola. Il campo "Ultimo aggiornamento" non è una voce.
1. **installazione**: prerequisiti, passi, come si vede che funziona. Confronta i comandi
   con quelli di `CLAUDE.md` e con gli script del progetto (es. `package.json`, `Makefile`,
   `pyproject.toml`): comandi diversi per la stessa cosa sono un **✗**. Conta solo ciò che
   si vede nei file; un prerequisito che i file non dichiarano (es. nessun `engines` in
   `package.json`) non è verificabile e non cambia l'esito;
2. **ripartire da zero**: cosa serve e passi. Un rimando all'installazione o a
   `rilascio.md` va bene e si giudica solo ciò che è scritto qui: l'esito delle sezioni
   richiamate è già contato nella loro voce o nella procedura di rilascio;
3. **servizi e costi**: ogni riga con costo, rinnovo o scadenza, responsabile e posto delle
   credenziali. Nella colonna del rinnovo "—" o "nessuna" vuol dire senza scadenza e va
   bene. Le date non si giudicano qui: le scadenze passate sono il passo 5;
4. **contatti**: chi risponde se il sistema si ferma e chi lo sostituisce;
5. **accesso agli account principali**: almeno due persone o ruoli. Una sola è un **?**
   (se non è raggiungibile, nessuno può intervenire);
6. **fine vita**: le sei voci della sezione. Se sono `TODO` è un solo **?**, con la domanda
   "il fine vita è stato deciso?". Se `legale.md` dice che il progetto tratta dati
   personali (ambito "Dati personali" con risposta "sì" nella sezione degli ambiti) e la
   voce "Dati personali" del fine vita è `TODO`, scrivilo nella domanda. Se in `legale.md`
   l'ambito non ha risposta, non dedurla da altre parti del file.

"Problemi frequenti" vuoto non è un errore: **—**.

La sezione "Deploy e ripristino" rimanda a `rilascio.md`, già verificato dalla procedura di
rilascio: non controllarla di nuovo. Se invece ripete passi di rilascio diversi da quelli
di `rilascio.md`, è un **✗** (in un'emergenza qualcuno seguirebbe quelli sbagliati).

**Credenziali nel file**: un controllo a parte. Se in `operativo.md` è scritta una
credenziale (password, chiave, token, indirizzo con utente e password) è **un ✗**,
qualunque sia il numero di credenziali, e non cambia l'esito della voce in cui si trova:
indica solo le sezioni, mai il valore, e suggerisci di sostituirle con il posto in cui sono
conservate.

## 3. Le variabili d'ambiente coincidono?
Raccogli i **nomi** (mai i valori) delle variabili che il progetto legge:
- dal codice versionato, con le ricerche della skill, stampando solo il nome trovato (es.
  `git grep -h -o -E "process\.env\.[A-Z0-9_]+" -- . ':!.claude'`; per altri linguaggi
  `os.environ`, `os.getenv`, `getenv`, `ENV[`, `System.getenv`, `env(`);
- dal file di esempio, se c'è, leggendo solo la parte prima di `=` di ogni riga;
- dai file di configurazione del deploy versionati (es. `docker-compose.yml`, file della
  piattaforma), solo i nomi.

Confrontali con la tabella "Configurazione":
- variabili **usate ma non in tabella**: un **✗** solo, qualunque sia il numero, con
  l'elenco dei nomi;
- variabili **in tabella ma mai trovate**: un **?** solo, con l'elenco (possono essere lette da
  un servizio esterno o dalla piattaforma: chiedi se servono ancora);
- variabili usate, in tabella ma **assenti dal file di esempio**, se il file c'è: un **?**
  solo, con l'elenco.

Ogni variabile compare in un solo elenco, il primo che la riguarda in quest'ordine.

Se il linguaggio del progetto legge le variabili in un modo che non riconosci, la voce è un
**?** ("variabili non ricavabili dal codice"), non un ✗.

## 4. Servizi che non sono in tabella
Cerca i servizi esterni che il progetto usa: librerie dei fornitori tra le dipendenze (es.
pagamenti, email, archiviazione, mappe, statistiche), indirizzi di servizi esterni nella
configurazione versionata, il dominio e l'hosting citati in `rilascio.md`. Ogni servizio
trovato e assente da "Servizi e costi" è un **?** (può essere gratuito, ma qualcuno ne
risponde), elencati insieme come una voce sola. Un servizio compreso in una riga che c'è
già (es. il database fornito dall'hosting) non manca. Basta riconoscere il tipo di
servizio (es. "invio email via SMTP") anche se il fornitore non è nominato.

## 5. Scadenze
Con la data di oggi, per ogni riga di "Servizi e costi" con una data:
- **passata** e senza rinnovo automatico: un **?** per riga ("rinnovato?"), da chiedere,
  anche se "Ultimo aggiornamento" è successivo alla data;
- nei **prossimi 60 giorni**: **—**, da scrivere nel promemoria per dopo la messa online.

## Conteggi e domande
- Nella riga di esito questa parte si indica come "operativo: N voci", contando tutti i
  ✗ della parte: le voci del passo 2, l'elenco delle variabili non documentate (uno, non
  uno per variabile) e le credenziali nel file. Il numero di ✗ e di **?** è quello delle
  voci elencate nel rapporto: ricontalo prima di scrivere l'esito.
- Le domande all'utente servono solo per le voci **?**: un ✗ non diventa una domanda.

## Cosa riportare nella parte Documento operativo del rapporto
1. le voci del documento con il loro esito;
2. variabili d'ambiente: nomi non documentati, nomi documentati e non trovati, nomi assenti
   dal file di esempio (solo nomi, mai valori);
3. servizi trovati nel progetto e assenti dalla tabella;
4. scadenze passate e scadenze nei prossimi 60 giorni;
5. cosa è cambiato nel documento operativo dall'ultima verifica.
