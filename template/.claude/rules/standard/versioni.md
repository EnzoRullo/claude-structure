<!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->

# Versioni e note di rilascio: ogni versione ha un numero e dice cosa cambia

Chi usa il progetto, e chi deve tornare indietro dopo un deploy andato male, ha bisogno di
sapere quale versione gira e cosa è cambiato. Il registro sta in `CHANGELOG.md`, nella
radice del progetto; come si numerano le versioni è scritto in cima al file.

## Il registro del progetto
- Leggi `CHANGELOG.md` prima di proporre un messaggio di commit e prima di preparare un
  rilascio.
- Se il file manca, o la riga **Numerazione** non nomina una numerazione (è ancora
  `TODO`), dillo all'utente una volta, all'inizio del lavoro: proponi `claude-structure
  init` (aggiunge solo i file mancanti) o la numerazione da scrivere, senza sceglierla tu.
  Se le versioni già nel file ne seguono chiaramente una, proponi quella: finché l'utente
  non risponde la usi per proporre i numeri, ma la riga la scrivi solo con il suo sì (il
  sì al numero di un rilascio vale anche per scriverla).
- Se il progetto aveva già un changelog con un altro formato, un'altra lingua o un altro
  nome (es. `HISTORY.md`, `NEWS`), segui quello: non convertirlo senza il sì dell'utente.
- Le versioni già rilasciate **non si riscrivono**: una voce sbagliata si corregge in
  "Non rilasciato" o con una nota datata, mai cambiando una versione passata in silenzio.

## A fine lavoro: la voce insieme al messaggio di commit
- Quando proponi il messaggio di commit (vedi `standard/git.md`), proponi anche la **voce
  per "Non rilasciato"**, nel gruppo giusto (Aggiunto, Cambiato, Corretto, Rimosso,
  Sicurezza). La scrivi nel file **solo con il sì dell'utente**, così finisce nello stesso
  commit.
- Una voce dice cosa cambia **per chi usa il progetto**, in una riga; se chi aggiorna
  deve fare qualcosa (configurazione, migrazione, abitudine da cambiare), lo dice.
- **Non va nel changelog** ciò che chi usa il progetto non vede: test, riorganizzazione
  del codice senza effetti, commenti, strumenti di sviluppo, codice non ancora collegato a
  nulla che si veda (la voce si scrive quando diventa visibile; se non è chiaro, chiedi).
  In quel caso scrivi "Changelog: nessuna voce (motivo)" nella proposta. Se un cambiamento interno cambia il
  comportamento (anche solo la velocità o un messaggio), la voce serve.
- **Sicurezza**: la voce dice cosa è stato risolto e chi deve aggiornare, senza dettagli
  che aiutino ad attaccare chi non ha ancora aggiornato.
- Una modifica ai dati salvati **non reversibile** (vedi `standard/rilascio.md`) va
  scritta nella voce: tornando alla versione precedente si perde qualcosa.

## Prima di un rilascio
Quando l'utente prepara un rilascio (o te lo chiede):
1. se ci sono modifiche non committate, chiedi se fanno parte del rilascio: se sì, vanno
   prima committate con la loro voce (il commit lo fa l'utente). Poi confronta i commit
   dall'ultima versione con le voci (come al passo 5 di
   `.claude/skills/verifica-staging/rilascio.md`): per quelli che chi usa il progetto vede
   e che nessuna voce descrive, proponi la voce mancante;
2. proponi il **numero** secondo la Numerazione del file, con il motivo in una riga. Con
   semver: MAGGIORE se c'è un Rimosso o un Cambiato che obbliga chi usa il progetto a fare
   qualcosa (prima della 1.0.0 basta MINORE), MINORE se c'è un Aggiunto, altrimenti
   CORREZIONE. Segnala anche le incoerenze già presenti (es. il numero nei file diverso
   dall'ultima versione del registro, il tag di una versione passata che manca): un tag
   su un commit vecchio lo proponi soltanto, chiedendo all'utente su quale commit va;
3. con un solo sì dell'utente (per numero, voci e file), sposta le voci di "Non
   rilasciato" in una sezione nuova con numero e data, lasciando "Non rilasciato" vuota
   in cima;
4. se il numero di versione è scritto anche nel codice o nella configurazione (es.
   `package.json`, `pyproject.toml`, un file `VERSION`), aggiornalo nella **stessa
   modifica**;
5. proponi il messaggio del commit di rilascio, a parte rispetto al lavoro sul codice (es.
   `chore: rilascio 1.4.2`), e il comando del tag da lanciare **dopo** quel commit (es.
   `git tag v1.4.2`), secondo la riga **Tag git** del file: **li esegue l'utente**. Un
   commit che cambia solo changelog e numero di versione è una modifica minima per
   `standard/revisione.md`: niente proposta di `/revisione`, ma la riga **Revisione** sì;
6. proponi di scrivere in "Come si torna indietro" di `rilascio.md` la versione appena
   superata (anche se lì c'è ancora `TODO`); la cambi solo con il sì dell'utente.

Un rilascio con "Non rilasciato" vuota non ha niente da dire: chiedi all'utente se è giusto.

## Collegamento con il rollback
- In `.claude/context/rilascio.md`, "Come si torna indietro" dice a **quale versione** si
  torna: il numero (e il tag) della versione precedente nel changelog.
- Per tornare indietro si legge il changelog della versione che si toglie: le voci dicono
  cosa smette di funzionare e cosa si perde nei dati.
- Prima di un deploy in staging proponi `/verifica-staging`: controlla anche la versione.
