# Obblighi legali e privacy di questo progetto

Gli obblighi si decidono nella fase di progettazione, prima dello sviluppo. Questo file li
raccoglie: è il riferimento per la regola `standard/legale.md` e per la skill
`/verifica-staging`. Vale per qualunque tipo di progetto.

**Dall'inizio dello sviluppo fa testo questo file**: il documento di progetto resta la
fotografia iniziale. Ogni modifica si fa qui, con il sì dell'utente, e si registra nello
storico in fondo.

Claude non è un avvocato: aiuta a non dimenticare gli obblighi e controlla che le misure
decise ci siano, ma non giudica se sono sufficienti. Quando serve un giudizio legale, la
verifica è `esperto`.

## Da dove arrivano
- Documento di progetto: TODO (percorso o link)
- Ultimo aggiornamento: TODO (AAAA-MM-GG)

## Ambiti
Rispondi a **tutti**: "sì" oppure "no" con il motivo in una riga (es. "no: nessun dato di
persone, solo dati di sensori"). Un ambito con "sì" ha almeno un obbligo nella tabella sotto.

| Ambito | Domanda guida | Si applica? | Motivo |
|---|---|---|---|
| Dati personali (GDPR) | Il progetto tratta dati che identificano persone (nomi, email, indirizzi IP, posizione...)? | TODO | TODO |
| Cookie e tracciamento | Ci sono statistiche, pubblicità, pixel o script di terzi che seguono gli utenti? | TODO | TODO |
| Fornitori che trattano dati | Hosting, posta, analisi, AI o altri servizi ricevono dati degli utenti? Fuori dall'UE? | TODO | TODO |
| Licenze | Librerie, font, immagini o codice di terzi; e la licenza del progetto stesso? | TODO | TODO |
| Accessibilità | È un servizio soggetto all'European Accessibility Act, o della pubblica amministrazione? Il livello scelto va in `utenti.md`. | TODO | TODO |
| Commercio online | Si vendono prodotti o servizi, o si incassano pagamenti? | TODO | TODO |
| Intelligenza artificiale | Il prodotto usa modelli di AI con gli utenti o per decisioni che li riguardano? | TODO | TODO |
| Norme di settore | Sanità, finanza, infrastrutture, minori, prodotti software venduti (NIS2, Cyber Resilience Act...)? | TODO | TODO |

## Obblighi
Una riga per obbligo.
- **ID**: stabile (L1, L2, ...). Non rinumerare: un obbligo tolto resta con *ritirato* e il motivo.
- **Fonte**: da dove viene (es. "GDPR art. 13", "licenza MIT di libreria X", "contratto").
- **Quando**: `sviluppo`, `staging` oppure `dopo` (dopo la messa online: promemoria).
- **Come si verifica**: `test` (quale), `codice` (dove), `documento` (quale file o pagina
  deve esistere, es. informativa privacy), `domanda` (da chiedere all'utente) oppure
  `esperto`. Un obbligo `esperto` è verificato solo quando qui è annotato chi l'ha
  verificato e quando, es. `esperto (verificato da Studio Rossi, 2026-11-20)`.

| ID | Obbligo | Fonte | Misura decisa | Quando | Come si verifica |
|---|---|---|---|---|---|
| L1 | TODO | TODO | TODO | TODO | TODO |

## Da verificare con un esperto
Domande aperte per un consulente legale o privacy.

- Nessuna per ora.

## Obblighi segnalati da valutare
Possibili obblighi notati durante il lavoro e non ancora in tabella. Decide l'utente:
diventano una nuova riga oppure vengono scartati, con il motivo.

- Nessuno per ora.

## Storico delle modifiche
Una riga per ogni obbligo o ambito aggiunto, modificato o ritirato dopo l'inizio dello
sviluppo. Le scelte importanti vanno anche in `.claude/context/decisions/`.

| Data | ID | Cosa è cambiato | Perché | Piani da riverificare |
|---|---|---|---|---|
