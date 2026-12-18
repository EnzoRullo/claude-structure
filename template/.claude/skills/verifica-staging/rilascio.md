<!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->

# Procedura: verifica di rilascio e rollback

Parte della skill `/verifica-staging`: esiti, domande e rapporto seguono le regole comuni
del suo `SKILL.md`.

Controlli che si possa tornare alla versione precedente se il deploy va male. **Non eseguire**
deploy, backup, ripristini o migrazioni su staging o produzione: leggi, cerca e chiedi.

## 1. Leggi il piano di rilascio
- `.claude/context/rilascio.md`. Se manca, è un **✗** ("manca il piano di rilascio") e
  proponi all'utente di crearlo con `claude-structure init`, che aggiunge solo i file
  mancanti; prosegui con i passi 3 e 4.
- Se "Si applica?" è "no" con un motivo, le voci del passo 2 sono **—**; esegui comunque i
  passi 3 e 4. Se è senza risposta, è un **?**.
- Le sezioni **Rilascio** dei piani in `.claude/plans/`, l'ultimo rapporto e lo **Storico
  delle modifiche** di `rilascio.md`: cosa è cambiato dopo l'ultimo rapporto. Senza un
  rapporto precedente, tutto è nuovo.

## 2. Il piano è completo?
Per ogni voce: **✓** se dice **cosa si esegue e dove** (un comando, uno script, una
procedura in una console), **?** se contiene `TODO` o non lo dice (es. "si ripristina il
backup" o "si ripubblica la versione precedente" senza comando né procedura), **✗** se
contraddice ciò che vedi nel progetto (es. un comando o uno script citato che non esiste).
Una voce fatta di più parti (es. chi fa il deploy e chi decide il rollback) ha l'esito
peggiore delle sue parti e conta una volta sola. Il campo "Ultimo aggiornamento" non è una
voce.
1. ambienti di staging e produzione;
2. chi fa il deploy e chi decide il rollback;
3. passi del rilascio, per lo staging e per la produzione (se ne manca uno, **?**);
4. backup prima del deploy: cosa, comando, dove finisce, quanto si conserva;
5. come si torna indietro, per il codice e per i dati, con il tempo massimo;
6. segnali che fanno scattare il rollback.

Le voci da **domanda** (non si vedono dal progetto), da fare all'utente insieme alle altre:
- **ripristino del backup provato**: data e esito dell'ultima prova. Mai provato è un **?**;
- **rollback provato in staging**: data, versione ed esito. Mai provato, oppure provato
  prima di un cambiamento dei passi registrato nello storico, è un **?**.

Ognuna delle due conta una volta: se nel file è già annotata una prova valida è **✓** e non
serve chiederla; se c'è `TODO`, la domanda va fatta e la voce resta un solo **?**.

**Credenziali nel file**: un controllo a parte. Se in `rilascio.md` è scritta una credenziale
(password, chiave, token) è **un ✗**, qualunque sia il numero di credenziali, e non cambia
l'esito della voce in cui si trova: indica solo le sezioni, mai il valore, e suggerisci di
sostituirle con il posto in cui sono conservate.

## 3. Modifiche ai dati dall'ultima verifica
Trova le modifiche ai dati salvati fatte dopo l'ultimo rapporto (o, senza rapporto, tutte):
- **migrazioni**: cerca le cartelle e i file di migrazione del progetto (es. `migrations/`,
  `alembic/`, `db/migrate/`, `prisma/migrations/`, file `*.sql`), con la data dal nome o da
  `git log --since=<data dell'ultimo rapporto> --name-only -- <cartella>`;
- **altri dati salvati**: dai piani in `.claude/plans/` con una sezione Rilascio che parla di
  dati.

Per ciascuna (una modifica non distruttiva non ha bisogno di un piano):
- **✓** se è reversibile e il modo è scritto (una migrazione inversa nel codice, o il piano che
  dice come si annulla). Un'inversa che toglie ciò che la migrazione ha aggiunto va bene:
  annota che tornando indietro si perdono i dati inseriti nel frattempo nelle parti nuove;
- **✓** se è dichiarata non reversibile nel piano, con il sì dell'utente e un passo di backup;
- **✗** se elimina o rinomina dati (colonne, tabelle, campi) senza modo di annullarla e
  senza che un piano lo dichiari;
- **?** se non si capisce se è reversibile.

Per le modifiche che eliminano o rinominano dati, controlla anche il codice:
- se il codice **usa ancora** i dati eliminati, è un **✗** a parte (con la modifica applicata
  il codice non funziona);
- se lo stesso rilascio elimina i dati e smette di usarli, è un **?**: tornando alla versione
  precedente, il codice li cercherebbe ancora (vanno tolti in un rilascio successivo).

Se il progetto ha il comando per provare l'inversa in sviluppo (es. migrare indietro e di
nuovo avanti su un database locale), puoi eseguirlo **solo in sviluppo**. Senza, non serve e
non è un **?**.

## 4. Piani con modifiche ai dati senza sezione Rilascio
I piani in `.claude/plans/` che toccano dati salvati o deploy e non hanno la sezione
**Rilascio**: **?**, con il nome del piano.

## Cosa riportare nella parte Rilascio e rollback del rapporto
1. se il piano di rilascio si applica, e le voci del piano con il loro esito;
2. prova del ripristino e prova del rollback: date ed esiti, o la domanda aperta;
3. modifiche ai dati dall'ultima verifica: reversibile sì/no, esito, prova o motivo;
4. piani senza sezione Rilascio;
5. cosa è cambiato nel piano di rilascio dall'ultima verifica.
