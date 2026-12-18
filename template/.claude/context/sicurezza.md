# Requisiti di sicurezza di questo progetto

I rischi e le misure sono decisi nella fase di progettazione, prima dello sviluppo.
Questo file li raccoglie: è il riferimento per la regola `standard/sicurezza.md` e per
la skill `/verifica-sicurezza`. Vale per qualunque tipo di progetto (sito, API, app,
strumento da riga di comando, libreria...).

**Dall'inizio dello sviluppo fa testo questo file**: il documento di progetto resta la
fotografia iniziale. Ogni modifica ai requisiti si fa qui, con il sì dell'utente, e si
registra nello storico in fondo.

## Da dove arrivano
- Documento di progetto: TODO (percorso o link)
- Ultimo aggiornamento: TODO (AAAA-MM-GG)

## Requisiti
Una riga per rischio.
- **ID**: stabile (S1, S2, ...). Non rinumerare: un requisito tolto resta con *ritirato* e il motivo.
- **Quando**: `sviluppo`, `staging` oppure `dopo` (dopo la messa online: non si verifica
  prima dello staging, resta come promemoria).
- **Come si verifica**: `test` (quale), `codice` (dove), `configurazione` (quale file o
  impostazione) oppure `domanda` (ciò che non si vede dal codice, da chiedere all'utente).

| ID | Rischio previsto | Misura decisa | Quando | Come si verifica |
|---|---|---|---|---|
| S1 | TODO | TODO | TODO | TODO |

## Rischi segnalati da valutare
Rischi notati durante il lavoro e non ancora coperti dai requisiti. Decide l'utente:
diventano una nuova riga della tabella oppure vengono scartati, con il motivo.

- Nessuno per ora.

## Storico delle modifiche
Una riga per ogni requisito aggiunto, modificato o ritirato dopo l'inizio dello sviluppo.
Se la modifica è una scelta importante (es. rinunciare a una misura), registrala anche come
decisione in `.claude/context/decisions/` e indicane il file nel motivo.

| Data | ID | Cosa è cambiato | Perché | Piani da riverificare |
|---|---|---|---|---|
