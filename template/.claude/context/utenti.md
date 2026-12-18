# Persone e accessibilità di questo progetto

Un prodotto può funzionare senza errori e restare difficile da usare. Questo file raccoglie
i percorsi che le persone devono riuscire a completare, il livello di accessibilità scelto e
le prove fatte con persone vere. È il riferimento per la regola `standard/utenti.md` e per
la skill `/verifica-staging`.

I percorsi e il livello di accessibilità si decidono nella fase di progettazione; durante
lo sviluppo fa testo questo file. Ogni modifica si fa con il sì dell'utente e si registra
nello storico in fondo.

- Ultimo aggiornamento: TODO (AAAA-MM-GG)

## C'è un'interfaccia?
TODO: "sì" (sito, app, programma con finestre, chiosco...) oppure "no" con il motivo in una
riga (es. "no: libreria usata da altri programmi"). Con "no" il resto del file non si
compila e le verifiche di questa parte sono **—**. Una riga di comando usata da persone è
un'interfaccia: compila almeno i percorsi chiave.

## A chi è rivolto
- **Chi lo usa:** TODO (es. "clienti di un negozio, spesso da telefono")
- **Esperienza con la tecnologia:** TODO (es. "bassa: molti over 65")
- **Modi diversi di usarlo da prevedere:** TODO (es. lettore di schermo, sola tastiera,
  testo ingrandito, schermo piccolo, connessione lenta, daltonismo)

## Percorsi chiave
Le cose che le persone devono riuscire a fare da sole: se una non riesce, il prodotto non
serve. Di solito da 3 a 7.
- **ID**: stabile (P1, P2, ...). Non rinumerare: un percorso tolto resta con *ritirato*.
- **Ultima prova**: la data della prova con persone più recente (sezione sotto), oppure
  "mai". Va rifatta quando il percorso cambia molto.

| ID | Percorso | Passi principali | Si capisce che è riuscito quando | Ultima prova |
|---|---|---|---|---|
| P1 | TODO (es. "registrarsi") | TODO | TODO (es. "arriva l'email di benvenuto") | mai |

## Accessibilità
- **Livello scelto:** TODO (es. "WCAG 2.2 livello AA", oppure "controlli di base" con il
  motivo)
- **Obblighi di legge:** vedi l'ambito "Accessibilità" in `.claude/context/legale.md`
  (es. European Accessibility Act). Se lì è "sì", il livello qui non può essere inferiore.
- **Strumenti automatici disponibili:** TODO (es. "axe con `npm run a11y`", oppure
  "nessuno"). Trovano circa un terzo dei problemi: non sostituiscono le prove con tastiera,
  lettore di schermo e persone.
- **Eccezioni accettate:** TODO (es. "il grafico X non ha alternativa testuale fino alla
  versione 2", con il motivo), oppure "nessuna".

## Prove con persone
Una prova: 5 persone del pubblico previsto, una alla volta, ricevono un compito (es.
"prenota una visita per martedì") e lo svolgono da sole mentre qualcuno osserva senza
aiutare. Cinque bastano per trovare la maggior parte dei problemi gravi; meglio più prove
piccole che una grande. Se possibile, almeno una persona usa un lettore di schermo o la
sola tastiera.

**Nessun dato personale dei partecipanti** in questo file: niente nomi, email o
registrazioni. Solo quante persone e che tipo (es. "2 over 65, 1 con lettore di schermo").

| Data | Percorsi | Persone (quante, che tipo) | Riuscite | Problemi trovati | Cosa si è deciso |
|---|---|---|---|---|---|

## Storico delle modifiche
Una riga per ogni percorso, livello o eccezione aggiunto, modificato o ritirato dopo
l'inizio dello sviluppo.

| Data | Cosa è cambiato | Perché |
|---|---|---|
