# Risultati: come capire se il progetto ha funzionato

I criteri di successo si decidono nell'Idea, prima dello sviluppo: questo file li raccoglie
e tiene il registro di come vanno, rilascio dopo rilascio. È il riferimento per la regola
`standard/risultati.md` e per la skill `/bilancio`.

Il monitoraggio dice se il prodotto **funziona** (è veloce, non dà errori). Questo file dice
se **serve**: se le persone lo usano e se risolve il problema per cui è nato.

**Dall'inizio dello sviluppo fa testo questo file**: il documento di progetto resta la
fotografia iniziale. Ogni modifica ai criteri si fa qui, con il sì dell'utente, e si
registra nello storico in fondo.

## Da dove arrivano
- Documento di progetto: TODO (percorso o link)
- Problema che il progetto risolve, in una frase: TODO

## Criteri di successo
Una riga per criterio.
- **ID**: stabile (R1, R2, ...). Non rinumerare: un criterio tolto resta con *ritirato* e il motivo.
- **Risultato**: cosa deve succedere, misurabile (es. "ordini online", non "più vendite").
- **Soglia e scadenza**: il numero da raggiungere ed entro quando (es. "10 entro il 2027-03-31").
- **Partenza**: il valore prima del lancio, se c'è (es. "0", "3 a settimana per telefono").
- **Come si misura**: lo strumento o la fonte (es. "pannello degli ordini", "statistiche di
  visita"), con il periodo. Uno strumento che segue gli utenti è anche un tema di privacy:
  vedi `legale.md`.
- **Chi lo legge**: la persona che riporta il numero.

| ID | Risultato | Soglia e scadenza | Partenza | Come si misura | Chi lo legge |
|---|---|---|---|---|---|
| R1 | TODO | TODO | TODO | TODO | TODO |

## Parere degli utenti
I numeri dicono cosa succede, le persone dicono perché.
- **Come si raccoglie:** TODO (es. 5 telefonate ai primi clienti, un modulo dopo l'ordine)
- **Quando:** TODO (es. dopo ogni rilascio importante)

## Registro dei bilanci
Una voce per ogni bilancio (`/bilancio`), la più recente in fondo. I numeri sono quelli
misurati e riportati da chi li legge; quelli mancanti restano "non misurato".

Nessun bilancio per ora.

<!-- Formato di una voce:
### AAAA-MM-GG — <rilascio o motivo del bilancio>
| ID | Soglia | Misurato | Fonte e periodo | Esito |
|---|---|---|---|---|
| R1 | 10 entro il 2027-03-31 | 6 | pannello ordini, 1–31 gen | raggiunto / in linea / sotto / scaduto / non misurato / non misurabile |
- **Cosa dicono gli utenti:** ...
- **Cosa abbiamo imparato:** ...
- **Decisione:** continuare / correggere (cosa) / fermarsi — decisa da ...
- **Prossimo bilancio:** AAAA-MM-GG o dopo il rilascio ...
-->

## Storico delle modifiche
Una riga per ogni criterio aggiunto, modificato o ritirato dopo l'inizio dello sviluppo.

| Data | ID | Cosa è cambiato | Perché |
|---|---|---|---|
