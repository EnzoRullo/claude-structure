<!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->

# Rilascio e rollback: ogni versione deve poter tornare indietro

Come si rilascia e come si torna alla versione precedente è deciso nel progetto, in
`.claude/context/rilascio.md`. Tu fai in modo che le modifiche non lo rendano impossibile e
segnali quando succede.

## Il piano di rilascio del progetto
- Sta in `.claude/context/rilascio.md`. Leggilo prima di pianificare o modificare ciò che
  tocca i **dati salvati** (struttura del database, migrazioni, formato di file o dati
  conservati, dati in servizi esterni) o il **deploy** (configurazione, ambienti, script di
  rilascio).
- Se il file manca o contiene ancora `TODO`, dillo all'utente una volta, all'inizio del
  lavoro. Se "Si applica?" è "no", per questo progetto valgono solo le regole sui dati salvati.
- Non modificare ambienti, passi, backup o rollback senza il sì dell'utente; ogni modifica
  va nello **Storico delle modifiche**.

## Modifiche ai dati salvati
Per ogni modifica ai dati salvati scrivi **reversibile? sì/no e come**:
- **sì**: come si annulla (migrazione inversa, comando, oppure "la versione precedente
  funziona ancora con i dati nuovi");
- **no**: cosa si perde tornando indietro (es. una colonna eliminata con i suoi valori).

Preferisci modifiche **compatibili all'indietro**: la versione precedente del codice deve
poter funzionare con i dati dopo la modifica. Prima si aggiunge (colonna, campo, tabella),
poi si usa; ciò che non serve più si toglie **in un rilascio successivo**, quando il
rollback non ne ha più bisogno. Non eliminare o rinominare dati nello stesso rilascio che
smette di usarli.

Una modifica **non reversibile** si fa solo con il sì dell'utente e con un passo di backup
nel piano, subito prima del deploy (vedi "Backup prima del deploy" in `rilascio.md`).

## Nei piani, nelle modifiche senza piano, nelle decisioni
- Ogni piano in `.claude/plans/` ha una sezione **Rilascio**: "nessun effetto" (non tocca
  dati salvati né deploy) oppure, per ogni modifica ai dati, reversibile sì/no e come; per
  il deploy, cosa cambia nei passi di `rilascio.md`.
- Una modifica senza piano che tocca dati salvati o deploy si chiude con una riga
  **Rilascio**: reversibile sì/no e come.
- Ogni nuova decisione in `.claude/context/decisions/` ha una voce **Rilascio**: se cambia
  come si rilascia o si torna indietro, oppure "nessun effetto" e il motivo in una riga.
- Prima di un deploy in staging proponi `/verifica-staging`.

## Deploy, rollback e ripristini li decide l'utente
- **Non eseguire** deploy, rollback, ripristini di backup, migrazioni su staging o
  produzione, né cancellazioni di dati negli ambienti, se l'utente non lo chiede
  esplicitamente per quella volta. Puoi preparare e proporre i comandi.
- Sul tuo ambiente di sviluppo puoi eseguire le migrazioni e provarne l'inversa.
