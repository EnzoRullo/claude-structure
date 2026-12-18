# Documento operativo di questo progetto

Come si installa, si configura e si tiene in vita il sistema: scritto per chi arriva dopo
e per un'emergenza, quando chi lo conosce non è raggiungibile. È il riferimento per la
regola `standard/operativo.md` e per la skill `/verifica-staging`. Si compila prima del
primo deploy in staging e si aggiorna quando cambiano comandi, variabili, servizi o persone.

Qui vanno **nomi, posti e comandi, mai valori riservati**: per password, chiavi e token
scrivi solo dove si trovano (es. "nel gestore di segreti del team, voce Progetto X").

- Ultimo aggiornamento: TODO (AAAA-MM-GG)

## Installazione
Da un computer nuovo a un sistema che gira in sviluppo.
- **Prerequisiti:** TODO (programmi e versioni, es. "Node 20, PostgreSQL 16")
- **Passi:**
  1. TODO (comandi in ordine)
- **Come si vede che funziona:** TODO (es. "apri http://localhost:3000 e accedi con
  l'utente di prova", oppure "i test passano")

## Configurazione
Le variabili d'ambiente (o le voci di configurazione) che il sistema legge. **Mai il
valore**: solo dove si trova.

| Nome | A cosa serve | Obbligatoria | Ambienti | Dove si trova il valore |
|---|---|---|---|---|
| TODO | TODO | sì / no (con il valore predefinito) | sviluppo / staging / produzione | TODO |

- **File di esempio:** TODO (es. `.env.example`, oppure "nessuno")

## Deploy e ripristino
I passi del rilascio, il backup e il ritorno alla versione precedente stanno in
`.claude/context/rilascio.md`: non ripeterli qui.

**Ripartire da zero**: se l'ambiente di produzione va perso (server cancellato, account
chiuso), come si ricostruisce.
- **Cosa serve:** TODO (es. un server con ..., l'ultimo backup, i valori delle variabili)
- **Passi:** TODO (oppure "come l'installazione, più ...")
- **Tempo stimato:** TODO

## Servizi e costi
Tutto ciò che il sistema usa e che qualcuno paga, rinnova o può chiudere: hosting,
dominio, database gestiti, email, pagamenti, servizi esterni, certificati, licenze.

| Servizio | A cosa serve | Costo | Rinnovo o scadenza | Responsabile | Dove sono le credenziali |
|---|---|---|---|---|---|
| TODO | TODO | TODO (es. 12 €/mese, gratuito fino a ...) | TODO (AAAA-MM-GG, oppure "automatico, carta di ...") | TODO | TODO (il posto, mai le credenziali) |

## Contatti e responsabilità
- **Chi risponde se il sistema si ferma:** TODO (persona o ruolo, come si raggiunge, in
  quali orari)
- **Chi lo sostituisce:** TODO
- **Chi ha accesso agli account principali:** TODO (persone o ruoli, almeno due)
- **Altri contatti utili:** TODO (fornitori, assistenza dell'hosting, esperto legale)

## Problemi frequenti
Sintomo → cosa fare. Si aggiunge una voce ogni volta che un problema si ripete.
- TODO

## Fine vita
Cosa fare quando il servizio si chiude. Si compila prima del lancio, quando è chiaro cosa
il sistema conserva, e si rilegge quando si decide la chiusura.
- **Dati personali:** TODO (cancellare o restituire agli utenti, come ed entro quando;
  vedi gli obblighi in `.claude/context/legale.md`)
- **Cosa si conserva per legge e per quanto:** TODO (es. fatture: 10 anni; oppure "nulla")
- **Account, servizi e chiavi da chiudere o revocare:** la tabella "Servizi e costi", più
  TODO (chiavi di accesso, utenti tecnici, integrazioni)
- **Dominio:** TODO (tenerlo, trasferirlo o lasciarlo scadere: un dominio lasciato può
  essere comprato da altri e usato per ingannare gli utenti)
- **Chi avvisa gli utenti, come e con quanto anticipo:** TODO
- **Chi decide la chiusura:** TODO

## Storico delle modifiche
Una riga per ogni cambiamento di installazione, configurazione, servizi, persone o fine vita.

| Data | Cosa è cambiato | Perché |
|---|---|---|
