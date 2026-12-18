<!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->

# Procedura: verifica di persone e accessibilità

Parte della skill `/verifica-staging`: esiti, domande e rapporto seguono le regole comuni
del suo `SKILL.md`.

Controlli che i percorsi chiave siano stati provati da persone e che l'interfaccia rispetti
i controlli di base di accessibilità. **Non correggere** l'interfaccia, non installare
strumenti, non contattare persone: leggi, cerca, esegui gli strumenti già presenti e chiedi.

## 1. Leggi il file del progetto
- `.claude/context/utenti.md`. Se manca, è un **✗** ("manca il file di persone e
  accessibilità") e proponi all'utente di crearlo con `claude-structure init`, che
  aggiunge solo i file mancanti; prosegui con il passo 4 se il progetto ha un'interfaccia
  (pagine, schermate, moduli), altrimenti la parte è **—**.
- **"C'è un'interfaccia?"** ("sì" vale anche se seguito da una descrizione):
  - "no" con un motivo: tutta la parte è **—** ("nessuna interfaccia: <motivo>") e la
    procedura finisce qui. Se però nel progetto vedi un'interfaccia (es. file HTML,
    componenti, schermate), è un **✗** ("il file dice che non c'è un'interfaccia, ma
    ci sono <file>") e prosegui;
  - `TODO`: un **?** ("c'è un'interfaccia?") e prosegui come se ci fosse.
- Lo **Storico delle modifiche** e l'ultimo rapporto: cosa è cambiato dopo l'ultimo
  rapporto. Senza un rapporto precedente, tutto è nuovo.

## 2. Il file è compilato?
Per ogni voce: **✓** se è compilata, **?** se contiene `TODO` o è vaga, **✗** se contraddice
ciò che vedi nel progetto. Una voce fatta di più parti ha l'esito peggiore e conta una volta
sola. "Ultimo aggiornamento" non è una voce.
1. **a chi è rivolto**;
2. **percorsi chiave**: almeno uno, ognuno con passi e criterio di riuscita. Un percorso
   che cita schermate, pagine o comandi che nel progetto non esistono rende la voce un
   **✗** (uno solo, con l'elenco dei percorsi); quei percorsi si controllano lo stesso al
   passo 3;
3. **livello di accessibilità**: scelto. Se in `legale.md` l'ambito "Accessibilità" è
   "sì" e il livello scelto non è uno standard con un livello (es. "WCAG 2.2 AA" lo è,
   "controlli di base" no), oppure è inferiore a quello che l'obbligo indica, è un **?** da chiedere (non decidi
   tu se basta). Se l'ambito in `legale.md` non ha risposta, non dedurla;
4. **strumenti automatici**: indicati, anche "nessuno".

"Eccezioni accettate" vuota o "nessuna" non è un errore: **—**.

## 3. Prove con persone
Per ogni percorso chiave non ritirato:
- **mai provato** (nessuna riga del registro lo comprende): un **?** per percorso;
- **provato prima di una modifica importante**: se lo Storico delle modifiche, i piani in
  `.claude/plans/` o `git log` sui file dell'interfaccia mostrano che il percorso è
  cambiato molto dopo la data dell'ultima prova, un **?** ("da riprovare: <cosa è
  cambiato>"). Se lo Storico descrive un cambiamento che i passi del percorso o il codice
  non mostrano, scrivilo nella stessa voce e nella sua domanda: non è una voce in più. Se
  non riesci a capire se il percorso è cambiato, non è un problema: **—**;
- **provato con problemi senza decisione** (colonna "Cosa si è deciso" vuota o `TODO`):
  un **?** per riga;
- altrimenti **✓**, con la data della prova come prova.

La colonna "Ultima prova" della tabella dei percorsi deve coincidere con il registro: se
non coincide, scrivilo come nota (**—**), vale il registro.

**Dati dei partecipanti**: se nel registro compaiono nomi, email o altri dati che
identificano le persone, è **un ✗**, qualunque sia il numero di righe: indica le righe
con data e percorsi, mai i dati. Un ruolo o un gruppo senza nome (es. "2 dello studio")
non identifica nessuno e va bene.

## 4. Controllo di base sull'interfaccia
Sui file dell'interfaccia versionati (es. `*.html`, `*.jsx`, `*.tsx`, `*.vue`, `*.svelte`,
modelli di pagina), con le ricerche della skill. Cerca i casi evidenti, non fare un audit
completo:
- **immagini senza testo alternativo**: `<img` senza `alt` (un `alt=""` è voluto e va bene);
- **campi senza etichetta**: `<input`, `<select>`, `<textarea>` senza `<label>` collegata,
  `aria-label` o `aria-labelledby` (un segnaposto da solo non basta). I campi `hidden` e i
  pulsanti `type="submit"` con un testo non contano;
- **elementi cliccabili che non sono pulsanti o link**: `onClick`/`onclick` su `div` o
  `span` senza `role` e senza gestione della tastiera;
- **focus nascosto**: `outline: none` o `outline: 0` nei fogli di stile, a meno che lo
  stesso file non abbia un'altra regola `:focus` o `:focus-visible` che renda visibile il
  focus (bordo, ombra, colore di sfondo). La regola che toglie il contorno non conta;
- **lingua della pagina**: `<html` senza `lang` nelle pagine complete.

Ogni tipo di problema trovato è **un ✗**, con l'elenco `file:riga` (al massimo 10, poi
"e altri N"). Un tipo non trovato è **✓**. Se i file dell'interfaccia sono in un formato
che non sai controllare così (es. app native, giochi, generati da un programma), la voce è
un **?** ("controllo di base non eseguibile sul codice"), non un ✗.

Contrasto dei colori, ordine della tastiera e lettori di schermo non si possono giudicare
dal codice: non sono voci di questa parte, ma se nessuna prova con persone li copre
(nessuna riga del registro cita una persona con lettore di schermo o sola tastiera) e
nessuno strumento li controlla, scrivilo tra i suggerimenti (**—**).

## 5. Strumenti automatici
Se `utenti.md` indica uno strumento con un comando, o se nel progetto è già installato
(es. `axe`, `pa11y`, `lighthouse` tra le dipendenze o negli script), eseguilo **solo se
gira in locale senza un deploy** (es. su file o su un server di sviluppo che puoi avviare
e fermare). Nessun errore: **✓**; errori: **un ✗** con il numero e i tipi principali;
non eseguibile (manca il programma, serve un ambiente online): **?**. Non installare nulla.
Se non c'è nessuno strumento: **—**.

## Conteggi e domande
- Nella riga di esito questa parte si indica come "accessibilità: N voci", contando tutti
  i ✗ della parte; i **?** si sommano a quelli delle altre parti, come dice `SKILL.md`.
  Ogni **?** è una voce: uno per il livello, uno per ogni percorso del passo 3, e così
  via. Il numero di ✗ e di **?** è quello delle voci elencate nel rapporto:
  ricontalo prima di scrivere l'esito.
- Le domande all'utente servono solo per le voci **?**: un ✗ non diventa una domanda,
  ma può essere citato nella domanda di un **?** sullo stesso percorso.

## Cosa riportare nella parte Persone e accessibilità del rapporto
1. interfaccia sì/no e le voci del file con il loro esito;
2. ogni percorso chiave con l'ultima prova e il suo esito;
3. il controllo di base: i tipi di problema con i `file:riga`;
4. gli strumenti automatici: eseguiti, risultato, oppure perché no;
5. cosa è cambiato in `utenti.md` dall'ultima verifica.
