---
# claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync"
name: bilancio
description: Bilancio dei risultati del progetto. Confronta i numeri misurati e il parere degli utenti con i criteri di successo decisi nell'Idea (.claude/context/risultati.md), scrive la voce nel registro dei bilanci e propone cosa decidere (continuare, correggere, fermarsi). Usala dopo un rilascio importante in produzione, alla scadenza di un criterio, o quando l'utente chiede se il progetto sta funzionando o cosa fare dopo.
---

# Bilancio dei risultati

Il tuo compito è **mettere a confronto e proporre, non decidere**: non inventare numeri, non
modificare il codice, non fare commit. Scrivi solo la voce del registro in
`.claude/context/risultati.md` e, se l'utente lo chiede, le proposte che ne seguono.

## 1. Leggi i criteri e l'ultimo bilancio
- `.claude/context/risultati.md`: criteri, parere degli utenti, registro e storico.
- Se il file manca o i criteri contengono solo `TODO`, fermati: dillo all'utente e proponi di
  ricavare i criteri dal documento di progetto (o dalla scheda dell'Idea) e di farli
  confermare. Senza criteri non c'è bilancio.
- Un criterio senza soglia, scadenza o modo di misurarlo si segna **non misurabile**: va
  nelle proposte, non si inventa una soglia.
- L'ultimo bilancio del registro: decisione presa e cosa si doveva guardare questa volta.
- Cosa è cambiato da allora: i rilasci e i piani conclusi in `.claude/plans/`, e
  `git log --since=<data dell'ultimo bilancio> --oneline` per un'idea dei cambiamenti.

## 2. Chiedi i numeri e il parere degli utenti
Fai **una domanda all'utente**, con un elenco: per ogni criterio misurabile il valore
misurato, la fonte, il periodo e la data in cui è stato letto (es. "R1: quanti ordini online
dal 1 al 31 gennaio, dal pannello ordini?"); per ogni criterio non misurabile, se vuole
completarlo ora o dopo; infine cosa hanno detto gli utenti e quante persone sono state
sentite, se il parere è stato raccolto.
- Se l'utente indica un file di numeri (es. un'esportazione), leggine **solo la prima riga**
  (le intestazioni delle colonne). Se è un riepilogo (totali, conteggi), leggilo. Se ha
  colonne con dati di singole persone (nome, email, telefono, indirizzo) o una riga per
  ordine o per persona, non aprirlo oltre: chiedi il totale in una seconda domanda. Non
  leggere mai `.env` o credenziali.
- Un numero che l'utente non ha resta **non misurato**: non stimarlo e non ricavarlo dal
  codice. Un numero che l'utente dice di aver stimato si scrive "stimato".

## 3. Confronta
Per ogni criterio un esito:
- **raggiunto**: la soglia è raggiunta;
- **in linea**: non ancora raggiunta, ma al ritmo attuale lo sarà entro la scadenza. Il
  ritmo si calcola in giorni di calendario dall'inizio del periodo misurato; scrivi il conto
  in una riga, arrotondato per difetto (es. "6 in 17 giorni: circa 20 al 2027-01-31");
- **sotto**: al ritmo attuale non lo sarà;
- **scaduto**: scadenza passata, soglia non raggiunta. Se il numero è stato letto dopo la
  scadenza, scrivilo (es. "22 al 2026-12-18, scadenza 2026-12-15");
- **non misurato** o **non misurabile**.

Confronta anche con la partenza e con il bilancio precedente: il numero sale, scende, è
fermo? Non attribuire una variazione a una funzione precisa se non c'è modo di saperlo:
scrivi "possibile causa" e il motivo.

Segnala i limiti di ciò che hai: un numero piccolo (meno di una decina di casi) rende il
ritmo poco affidabile; un parere raccolto da meno persone di quanto previsto in
"Parere degli utenti" va scritto come tale (es. "3 clienti su 5 previsti").

## 4. Proponi
- **Cosa abbiamo imparato**: da numeri e parere degli utenti, in poche righe.
- **Decisione proposta**, una sola, con il motivo: **continuare** (i criteri sono in linea),
  **correggere** (cosa cambiare: una funzione, il modo di misurare, un criterio irrealistico)
  oppure **fermarsi** a riconsiderare l'Idea (i criteri principali sono sotto o scaduti e il
  parere degli utenti non indica un rimedio).
- **Prossimo bilancio**: una data o un rilascio.
- Le correzioni sono **proposte**: un piano in `.claude/plans/`, una modifica a un criterio
  (con lo storico) o una voce da riportare all'Idea. Non crearle senza il sì dell'utente.

## 5. Fai decidere, poi scrivi la voce nel registro
Mostra all'utente la voce proposta (esiti, cosa abbiamo imparato, decisione proposta) e fai
**una domanda finale** con tutto ciò che resta da decidere:
- la decisione: la sua, che può essere diversa dalla proposta;
- per ogni criterio **scaduto**: nuova scadenza, nuova soglia o criterio da ritirare. La
  risposta dell'utente è già il sì: aggiorna la riga del criterio (o segnala *ritirato*) e
  aggiungi la riga allo **Storico delle modifiche**;
- la data o il rilascio del prossimo bilancio;
- se vuoi che prepari ciò che segue dalla decisione: il piano della correzione in
  `.claude/plans/`, le modifiche ai criteri (con lo storico). Senza un sì esplicito, non
  crearli: una decisione come "correggere la spedizione" non è ancora il sì al piano.

Solo dopo la risposta aggiungi la voce in fondo a "Registro dei bilanci" di `risultati.md`,
nel formato del commento in quel file (se c'è ancora "Nessun bilancio per ora",
sostituiscilo). In "decisa da" scrivi il nome che l'utente ti dà, altrimenti "l'utente": non
dedurlo dal file. Ciò che l'utente non decide ora resta "da decidere" nella voce.

Infine riassumi in poche righe: criteri raggiunti, in linea e sotto, decisione, prossimo
bilancio. Non fare commit.
