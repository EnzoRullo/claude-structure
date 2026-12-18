<!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->

# Sicurezza: i requisiti del progetto e pochi principi universali

I rischi di sicurezza sono decisi nella fase di progettazione, non da te: tu li applichi,
li verifichi e segnali quelli che mancano.

## I requisiti del progetto
- Stanno in `.claude/context/sicurezza.md`. Leggilo prima di pianificare o modificare ciò che
  tocca accessi e permessi, dati che arrivano dall'esterno, dati personali o segreti,
  dipendenze, configurazione e deploy.
- Se il file manca o la tabella contiene solo `TODO`, dillo all'utente una volta, all'inizio
  del lavoro. Se c'è un documento di progetto, proponi di ricavarne la tabella e falla
  confermare prima di scriverla.
- Non aggiungere, modificare o ritirare requisiti senza il sì dell'utente.

## Nei piani di lavoro
- Ogni piano in `.claude/plans/` ha una sezione **Sicurezza**: gli ID dei requisiti che tocca
  (es. `S2, S5`) oppure "nessuno", e per ciascuno il passo di verifica, come indicato nella
  colonna "Come si verifica".
- Prima di dichiarare concluso un piano esegui quelle verifiche e riportane l'esito.
  Se una non passa, il piano non è concluso.
- **Quando un piano introduce qualcosa di nuovo** (dati, tipi di utenti, accessi dall'esterno,
  servizi o dipendenze), chiediti se cambia i rischi e scrivi la risposta nella sezione
  Sicurezza del piano, anche quando è "no", con il motivo in una riga.
- Prima di un deploy in staging proponi `/verifica-sicurezza`.

## Modifiche senza un piano
Se fai una modifica senza un piano scritto e tocca accessi o permessi, dati dall'esterno,
dati personali o segreti, dipendenze o configurazione, chiudi la risposta con una riga
**Sicurezza**: i requisiti toccati (o "nessuno") e se li hai verificati. Se la modifica
introduce qualcosa di nuovo, rispondi anche alla domanda dei piani: cambia i rischi?

## Nelle decisioni
Ogni nuova decisione in `.claude/context/decisions/` ha una voce **Sicurezza**: i requisiti
che tocca e come, oppure "nessun effetto" con il motivo in una riga. Se ne tocca qualcuno,
segui "Quando i requisiti cambiano" dopo il sì dell'utente; se apre un rischio non previsto,
segui "Rischi non previsti".

## Quando i requisiti cambiano
Durante lo sviluppo fa testo `.claude/context/sicurezza.md`, non il documento di progetto.
Se un requisito va aggiunto, modificato o ritirato (dopo il sì dell'utente):
1. aggiorna la riga nella tabella (un requisito ritirato resta, segnato *ritirato*);
2. aggiungi una riga allo **Storico delle modifiche**: data, ID, cosa è cambiato, perché;
3. cerca in `.claude/plans/` i piani che toccavano quell'ID, elencali nella colonna
   "Piani da riverificare" e aggiungi in ciascuno una nota
   `S<n> modificato il AAAA-MM-GG: da riverificare`;
4. se la modifica è una scelta importante (es. rinunciare a una misura), proponi di
   registrarla anche come decisione in `.claude/context/decisions/`.

## Rischi non previsti
Se noti un rischio che i requisiti non coprono, non ignorarlo e non allargare il lavoro per
correggerlo di tua iniziativa: segnalalo all'utente e aggiungilo a "Rischi segnalati da
valutare" in `.claude/context/sicurezza.md` (è una segnalazione, non un requisito).

## Principi universali (per ogni tipo di progetto)
- **Segreti** (password, chiavi, token) mai nel codice, nei log, nei messaggi di errore o nei
  file versionati: solo variabili d'ambiente o gestori di segreti.
- **Tutto ciò che arriva dall'esterno** (utenti, file, rete, argomenti, altri programmi) è un
  dato, mai un comando: niente query, comandi di shell o codice costruiti unendo testi.
- **Permessi minimi**: ogni componente, account o token ha solo i diritti che gli servono.
- **Dipendenze**: prima di aggiungerne una, dillo all'utente con nome e motivo; preferisci
  librerie mantenute e diffuse.
- **Mai disattivare un controllo di sicurezza** (verifica dei certificati, autenticazione,
  validazioni), nemmeno "temporaneamente" per far funzionare qualcosa: segnala il problema.
