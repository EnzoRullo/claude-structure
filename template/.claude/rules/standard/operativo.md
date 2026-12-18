<!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->

# Documento operativo: chi arriva dopo deve poter far girare il sistema

Come si installa, si configura e si tiene in vita il progetto sta in
`.claude/context/operativo.md`. Tu lo tieni allineato al codice: un documento operativo
vecchio è peggio di nessun documento, perché in un'emergenza qualcuno lo segue.

## Il documento del progetto
- Leggilo prima di cambiare l'installazione, le variabili d'ambiente o la configurazione,
  di aggiungere o togliere un servizio esterno, e quando l'utente chiede come si installa,
  chi paga cosa o come si chiude il progetto.
- Se il file manca o contiene ancora `TODO` nelle sezioni che il lavoro tocca, dillo
  all'utente una volta, all'inizio del lavoro.
- Non modificare servizi, costi, responsabili, contatti o fine vita senza il sì
  dell'utente; ogni modifica va nello **Storico delle modifiche**.

## Aggiornarlo nella stessa modifica
Quando una modifica cambia una di queste cose, aggiorna la sezione **nella stessa
modifica**, non dopo:
- comandi o prerequisiti di installazione → "Installazione" (e `CLAUDE.md` se ha gli
  stessi comandi);
- una variabile d'ambiente o una voce di configurazione aggiunta, rinominata o tolta →
  "Configurazione" e il file di esempio (es. `.env.example`) se c'è;
- un servizio esterno aggiunto o tolto → "Servizi e costi";
- un problema già visto che si ripete → "Problemi frequenti".

Le sezioni che le modifiche al codice non cambiano (contatti, responsabilità, fine vita)
si aggiornano solo quando l'utente te lo chiede o te le comunica.

## Valori e dati che non inventi
- **Mai valori riservati**: password, chiavi, token e indirizzi interni con credenziali non
  si scrivono, nemmeno come esempio. Si scrive il nome e il posto in cui si trovano.
- **Costi, scadenze e responsabili si chiedono**: un servizio nuovo a pagamento o con una
  scadenza entra in tabella con quello che dice l'utente; finché non risponde, i campi
  restano `TODO`. Mai un prezzo preso da un listino presentato come il costo del progetto.
- Un servizio esterno nuovo che riceve dati degli utenti segue anche `standard/legale.md`
  (ambito "Fornitori").

## Nei piani e nelle modifiche senza piano
- Un piano che cambia installazione, configurazione o servizi esterni ha una sezione
  **Operativo**: le sezioni di `operativo.md` da aggiornare. Se non ne tocca nessuna, la
  sezione non serve.
- Una modifica senza piano che li cambia si chiude con una riga **Operativo**: cosa hai
  aggiornato in `operativo.md`, o cosa resta da chiedere all'utente.
- Prima di un deploy in staging proponi `/verifica-staging`.

## Il fine vita lo decide l'utente
**Non chiudere** account o servizi, non revocare chiavi, non cancellare o esportare dati,
non disdire domini se l'utente non lo chiede esplicitamente per quella volta. Puoi
preparare l'elenco delle azioni e proporre i comandi, seguendo la sezione "Fine vita".
