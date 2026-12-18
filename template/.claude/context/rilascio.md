# Rilascio e rollback di questo progetto

Il piano B del deploy: come si rilascia una nuova versione e come si torna alla precedente
se qualcosa va male. È il riferimento per la regola `standard/rilascio.md` e per la skill
`/verifica-staging`. Si compila prima del primo deploy in staging e si aggiorna quando
cambiano ambienti, comandi o modo di salvare i dati.

Qui vanno **nomi, indirizzi e comandi, mai credenziali**: per password e chiavi scrivi solo
dove si trovano (es. "nel gestore di segreti del team").

## Si applica?
- **Risposta:** TODO ("sì", oppure "no" con il motivo in una riga, es. "no: libreria
  pubblicata come pacchetto, si ritira una versione con il registro dei pacchetti")
- Ultimo aggiornamento: TODO (AAAA-MM-GG)

Se la risposta è "no", il resto del file può restare così.

## Ambienti e persone
| Ambiente | Dove gira | Come si accede (senza credenziali) |
|---|---|---|
| staging | TODO | TODO |
| produzione | TODO | TODO |

- **Chi fa il deploy:** TODO
- **Chi decide il rollback:** TODO (anche chi lo sostituisce se non è raggiungibile)

## Come si rilascia
Passi in ordine, con i comandi (o "dalla console di ...").
1. TODO

## Backup prima del deploy
Si fa **subito prima** di ogni deploy che tocca dati salvati (database, file caricati, dati
in servizi esterni).

| Cosa | Comando o procedura | Dove finisce | Quanto si conserva |
|---|---|---|---|
| TODO (es. database) | TODO | TODO | TODO |

- **Come si prova che il backup si ripristina:** TODO (es. ripristino su staging; un backup
  mai ripristinato non è una prova)
- **Ultima prova di ripristino:** TODO (AAAA-MM-GG, esito)

## Come si torna indietro
- **Codice:** TODO (es. ripubblicare la versione precedente con ...; a quale versione si
  torna: il numero e il tag dell'ultima versione buona in `CHANGELOG.md`)
- **Dati:** TODO (migrazione inversa, ripristino del backup, oppure "nessun dato toccato")
- **Tempo massimo accettabile per tornare indietro:** TODO (es. 30 minuti)
- **Dati persi al ripristino:** TODO (es. quelli inseriti tra il backup e il rollback: come
  si recuperano o chi va avvisato)

## Quando si torna indietro
Segnali che fanno scattare il rollback senza discutere (es. errori oltre una soglia, una
funzione principale non va, dati sbagliati salvati).
- TODO

## Prova del rollback
Il rollback si prova **in staging** prima di affidarcisi in produzione, e di nuovo quando
cambiano i passi sopra.
- **Ultima prova:** TODO (AAAA-MM-GG, versione, esito, quanto tempo ci è voluto)

## Storico delle modifiche
Una riga per ogni cambiamento di ambienti, passi, backup o rollback.

| Data | Cosa è cambiato | Perché |
|---|---|---|
