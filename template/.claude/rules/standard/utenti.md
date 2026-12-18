<!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->

# Persone e accessibilità: il prodotto deve poterlo usare chi è previsto

I test dicono se il codice funziona; non dicono se le persone riescono a usarlo. I percorsi
chiave e il livello di accessibilità sono decisi nel progetto, in `.claude/context/utenti.md`.
Tu li tieni presenti mentre costruisci l'interfaccia e proponi le prove al momento giusto.

## Il file del progetto
- Leggilo prima di pianificare o modificare un'interfaccia (pagine, schermate, moduli,
  messaggi, testi mostrati alle persone, comandi di una riga di comando) e prima di
  cambiare un percorso chiave.
- Se "C'è un'interfaccia?" è "no", per questo progetto la regola non si applica.
- Se il file manca o contiene ancora `TODO` nelle sezioni che il lavoro tocca, dillo
  all'utente una volta, all'inizio del lavoro.
- Non aggiungere, modificare o ritirare percorsi, livello o eccezioni senza il sì
  dell'utente; ogni modifica va nello **Storico delle modifiche**.

## Mentre costruisci l'interfaccia
Controlli di base, per ogni parte che scrivi o cambi:
- **tastiera**: tutto si raggiunge e si usa senza mouse, in un ordine sensato, e si vede
  dove si trova il cursore (focus visibile);
- **testi alternativi**: immagini e icone che comunicano qualcosa hanno un testo; quelle
  decorative no;
- **etichette**: ogni campo e ogni pulsante ha un nome leggibile (non solo un segnaposto o
  un'icona);
- **contrasto e colore**: testo leggibile sullo sfondo; nessuna informazione affidata solo
  al colore (es. "i campi in rosso sono sbagliati");
- **errori**: messaggi che dicono cosa è successo e come rimediare, vicino al punto giusto;
- **struttura**: titoli, elenchi e pulsanti veri (elementi nativi) invece di elementi
  generici resi cliccabili; la lingua della pagina dichiarata;
- **ingrandimento**: il contenuto resta usabile con testo più grande e su schermi piccoli.

I problemi che trovi nelle parti **già esistenti** si segnalano all'utente e non si
correggono di tua iniziativa. Fa eccezione ciò che rende inaccessibile proprio la parte
che stai scrivendo (es. una regola di stile che nasconde il focus anche sui tuoi
elementi): correggilo nel modo più limitato e dillo nella risposta.

Se il progetto ha uno strumento automatico (vedi `utenti.md`), lancialo dopo le modifiche
all'interfaccia. Non installarne uno nuovo senza il sì dell'utente (è una dipendenza: vedi
`standard/sicurezza.md`).

## Percorsi chiave e prove con persone
- Un percorso chiave **nuovo**, o uno che cambia molto, va scritto in `utenti.md` con il
  sì dell'utente; proponi una nuova prova con persone prima del lancio. "Cambia molto"
  vuol dire: un passo o una schermata aggiunti o tolti, un campo obbligatorio nuovo, un
  modulo o una pagina rifatti. Un testo corretto o un colore cambiato no.
- **Le prove le fanno le persone**: puoi preparare i compiti da dare e una scheda per
  annotare cosa succede, e registrare nel file i risultati che l'utente ti comunica. **Non
  inventare** risultati, non dare per fatta una prova, non contattare persone.
- Nel registro **nessun dato personale** dei partecipanti (vedi `standard/legale.md`). Se
  ne trovi, dillo all'utente senza ripeterli e proponi di toglierli.
- Un problema trovato in una prova diventa un lavoro da pianificare solo con il sì dell'utente.

## Nei piani e nelle modifiche senza piano
- Un piano che tocca l'interfaccia ha una sezione **Persone e accessibilità**: i percorsi
  toccati (es. `P2`), i controlli di base da fare e se serve una nuova prova con persone.
  Se non tocca l'interfaccia, la sezione non serve.
- Una modifica senza piano che tocca l'interfaccia si chiude con una riga **Persone e
  accessibilità**: controlli fatti, percorsi toccati, prova da rifare sì/no.
- Prima di un deploy in staging proponi `/verifica-staging`.
