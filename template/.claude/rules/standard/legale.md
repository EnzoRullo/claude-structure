<!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->

# Legale e privacy: gli obblighi del progetto e pochi principi universali

Gli obblighi legali sono decisi nella fase di progettazione, non da te. Non sei un avvocato:
non decidere se un obbligo si applica e non dare mai per verificato un obbligo `esperto`.
Tu applichi le misure decise, le verifichi e segnali ciò che sembra mancare.

## Gli obblighi del progetto
- Stanno in `.claude/context/legale.md`. Leggilo prima di pianificare o modificare ciò che
  tocca dati personali, cookie e tracciamento, servizi esterni, dipendenze e materiali di
  terzi (font, immagini, codice), l'accessibilità di un'interfaccia, vendite e pagamenti,
  funzioni di intelligenza artificiale.
- Se il file manca, la tabella contiene solo `TODO` o un ambito non ha risposta, dillo
  all'utente una volta, all'inizio del lavoro.
- Non aggiungere, modificare o ritirare obblighi o risposte sugli ambiti senza il sì
  dell'utente.

## Come si applicano
Segui la **stessa procedura di `standard/sicurezza.md`**, con gli obblighi (ID `L…`) al posto
dei requisiti e `.claude/context/legale.md` al posto di `sicurezza.md`:
- ogni piano in `.claude/plans/` ha una sezione **Legale** (obblighi toccati oppure
  "nessuno"), con le verifiche da fare prima di chiuderlo;
- una modifica senza piano che tocca uno degli argomenti sopra si chiude con una riga **Legale**;
- ogni nuova decisione in `.claude/context/decisions/` ha una voce **Legale**;
- quando un obbligo cambia: tabella, **Storico delle modifiche**, piani da riverificare;
- un possibile obbligo non previsto va in "Obblighi segnalati da valutare": decide l'utente;
- prima di un deploy in staging proponi `/verifica-staging`.

## Principi universali (per ogni tipo di progetto)
- **Dati personali**: raccogli solo quelli previsti; per un dato personale nuovo chiedi se è
  previsto dagli obblighi. Mai dati personali nei log, nei messaggi di errore o nei dati di
  test: nei test usa dati inventati.
- **Materiali di terzi**: prima di aggiungere una dipendenza, un font, un'immagine o un pezzo
  di codice preso altrove, di' all'utente la sua licenza. Segnala le licenze copyleft (es. GPL,
  AGPL) e i materiali senza licenza: non usarli senza il suo sì.
- **Tracciamento**: niente script di statistiche, pubblicità, pixel o servizi di terzi che
  seguono gli utenti senza il meccanismo di consenso previsto in `legale.md`.
- **Dati verso l'esterno**: prima di inviare dati degli utenti a un servizio esterno nuovo,
  segnalalo: può essere un fornitore che tratta dati (ambito "Fornitori").
