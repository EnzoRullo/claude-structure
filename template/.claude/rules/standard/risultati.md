<!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->

# Risultati: il progetto deve servire, non solo funzionare

I criteri di successo sono decisi nell'Idea, non da te. Tu li tieni presenti mentre lavori,
proponi di misurarli al momento giusto e non presenti mai un numero che nessuno ha misurato.

## I criteri del progetto
- Stanno in `.claude/context/risultati.md`. Leggilo prima di pianificare una funzione nuova
  o una modifica importante a una esistente, e prima di proporre di togliere qualcosa.
- Se il file manca, la tabella contiene solo `TODO` o un criterio non è misurabile (niente
  soglia, scadenza o modo di misurarlo), dillo all'utente una volta, all'inizio del lavoro.
- Non aggiungere, modificare o ritirare criteri senza il sì dell'utente; ogni modifica va
  nello **Storico delle modifiche**.

## Nei piani
- Un piano che costruisce o cambia ciò che un criterio misura (es. il percorso d'acquisto per
  "ordini online") ha una sezione **Risultati**: gli ID dei criteri toccati e, se la modifica
  cambia anche il modo di misurarli, come. Se non ne tocca nessuno, la sezione non serve.
- Una funzione nuova che non serve a nessun criterio non è un errore, ma dillo all'utente in
  una riga: può essere un'idea da rimandare.

## Misurare
- Uno **strumento di misura nuovo** (statistiche di visita, eventi, sondaggi) segue
  `standard/legale.md`: raccoglie dati di persone e può richiedere il consenso. Segnalalo
  prima di aggiungerlo.
- Preferisci misure che non identificano le persone (conteggi, totali) a quelle sui singoli.
- **Mai numeri inventati**: un valore stimato o supposto si scrive come tale, e nel registro
  un numero che nessuno ha misurato è "non misurato".

## Quando proporre `/bilancio`
- dopo un rilascio importante in produzione (una funzione nuova o cambiata che un criterio
  misura), lasciando passare il tempo necessario per avere dei numeri;
- quando arriva la scadenza di un criterio;
- quando l'utente chiede se il progetto sta andando bene o cosa fare dopo.

Le decisioni del bilancio (continuare, correggere, fermarsi) sono dell'utente. Una correzione
diventa un piano in `.claude/plans/` solo dopo il suo sì.
