<!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->

# Procedura: verifica di rilascio e rollback

Parte della skill `/verifica-staging`: esiti, domande e rapporto seguono le regole comuni
del suo `SKILL.md`.

Controlli che si possa tornare alla versione precedente se il deploy va male, e che si
sappia quale versione è e cosa cambia. **Non eseguire**
deploy, backup, ripristini o migrazioni su staging o produzione: leggi, cerca e chiedi.

## 1. Leggi il piano di rilascio
- `.claude/context/rilascio.md`. Se manca, è un **✗** ("manca il piano di rilascio") e
  proponi all'utente di crearlo con `claude-structure init`, che aggiunge solo i file
  mancanti; prosegui con i passi 3, 4 e 5.
- Se "Si applica?" è "no" con un motivo, le voci del passo 2 sono **—**; esegui comunque i
  passi 3, 4 e 5. Se è senza risposta, è un **?**.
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

## 5. Versione e note di rilascio
Il registro è `CHANGELOG.md` nella radice (vedi `standard/versioni.md`); se il progetto ne
ha già uno con un altro nome o formato (es. `HISTORY.md`), usa quello. Quattro voci, ognuna
conta una volta:
1. **registro**: **✓** se c'è e la riga "Numerazione" nomina una numerazione (l'elenco
   delle numerazioni possibili sotto la riga non conta; in un registro di altro formato
   basta che le versioni abbiano un numero coerente); **?** se manca (proponi
   `claude-structure init`) o la Numerazione è `TODO`. Senza registro, le voci 2 e 3 sono **—**;
2. **"Non rilasciato" aggiornato**: l'**ultima versione** è la più recente nel registro.
   Confronta con le voci i commit fatti dopo di lei: `git log --oneline <suo tag>..HEAD`;
   senza il suo tag, dal commit che ha aggiunto la sua sezione al registro (`git log
   --format=%h -S"[<numero>]" -- CHANGELOG.md`, il più vecchio), o se non si trova dalla
   sua data. Un modo che non separa vale come non trovato (es. il commit trovato è quello
   che ha creato il registro con più versioni insieme, o i commit sono tutti dello stesso
   giorno); se nessuno dei tre separa, usa l'ultimo tag che esiste e dillo. Un commit è
   **coperto** se una voce lo descrive, in "Non rilasciato" o in una versione del registro.
   **✓** se le modifiche che chi usa il progetto vede sono coperte; **?** se ci sono commit visibili non coperti (elenca i commit, al massimo
   10), o se una modifica ai dati non reversibile trovata al passo 3 non è scritta in una
   voce. Se non si capisce se una modifica si vede (es. una funzione che nessuna parte usa
   ancora), contala tra quelle senza voce e dillo nella domanda. Se ci sono solo modifiche
   che non si vedono (test, riorganizzazione), è **✓**;
3. **versione precedente per il rollback**: **✓** se "Come si torna indietro" in
   `rilascio.md` dice a quale versione si torna e quella versione è nel registro, con il tag
   se la riga "Tag git" lo prevede (`git tag -l`); **?** se non lo dice, se la versione non
   è nel registro o se il tag manca (anche il tag dell'ultima versione del registro).
   Elenca tutte le cause: la voce resta un solo **?**. Se "Si applica?" è "no", **—**;
4. **numero nel codice**: se il numero di versione è scritto anche in un file del progetto
   (es. `package.json`, `pyproject.toml`, un file `VERSION`), **✓** se coincide con l'ultima
   versione del registro, anche se quella versione non ha il tag (è già nella voce 3);
   **?** se è diverso (indica file e i due numeri). Se non è scritto
   da nessuna parte, **—**.

Non creare tag e non modificare il registro: proponi le voci mancanti nel rapporto.

## Cosa riportare nella parte Rilascio e rollback del rapporto
1. se il piano di rilascio si applica, e le voci del piano con il loro esito;
2. prova del ripristino e prova del rollback: date ed esiti, o la domanda aperta;
3. modifiche ai dati dall'ultima verifica: reversibile sì/no, esito, prova o motivo;
4. piani senza sezione Rilascio;
5. versione e note di rilascio: le quattro voci con il loro esito, l'ultima versione
   rilasciata e le voci proposte per "Non rilasciato";
6. cosa è cambiato nel piano di rilascio dall'ultima verifica.
