<!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->

# Procedura: verifica legale e privacy

Parte della skill `/verifica-staging`: esiti, domande e rapporto seguono le regole comuni
del suo `SKILL.md`.

Controlli che le misure decise **ci siano**, non che siano legalmente sufficienti: non sei un
avvocato e non dai pareri legali.

## 1. Leggi gli obblighi
- `.claude/context/legale.md`. Se manca o la tabella contiene solo `TODO`, dillo all'utente e
  proponi di ricavarla dal documento di progetto. Se decide di proseguire comunque, esegui
  solo i controlli universali (passo 3) e scrivi nel rapporto che gli obblighi mancano.
- **Ambiti**: ogni ambito senza risposta ("sì"/"no" con motivo) è un **?**. Un ambito con
  "sì" e nessun obbligo in tabella è un **?**.
- Le sezioni **Legale** dei piani in `.claude/plans/`, l'ultimo rapporto e lo **Storico delle
  modifiche** di `legale.md`: gli obblighi cambiati dopo l'ultimo rapporto vanno verificati
  con la misura nuova.

## 2. Verifica ogni obbligo con Quando = `sviluppo` o `staging`
Porta una prova, secondo la colonna "Come si verifica":
- **test**: eseguilo (il comando è in `CLAUDE.md`) e riporta l'esito;
- **codice**: indica dove la misura è applicata (`file:riga`), in tutti i punti in cui serve;
- **documento**: **✓** quando il file o la pagina esistono **e** il prodotto ci porta: un link,
  una rotta o una voce di menu che punta a qualcosa che il progetto serve o pubblica davvero
  (o, per prodotti senza interfaccia, un riferimento nella documentazione per l'utente). Se il
  collegamento c'è ma non si capisce cosa lo serve, **?** con la domanda. Non giudicare il
  contenuto legale del documento;
- **domanda**: ciò che non si vede dal progetto (contratti con i fornitori, registro dei
  trattamenti...);
- **esperto**: **✓** solo se in `legale.md` è annotato chi l'ha verificato e quando;
  altrimenti **?**. Se in "Da verificare con un esperto" non c'è già, aggiungi lì la domanda
  per il consulente (es. "L3: l'accordo con il fornitore di posta è adeguato e firmato?").

Segna anche gli obblighi che nessun piano in `.claude/plans/` ha toccato.
Gli obblighi con Quando = `dopo` vanno nel promemoria.

## 3. Controlli universali
Le ricerche si fanno sui file versionati escludendo `.claude/` e stampano solo file e numero
di riga. Le righe di **codice** trovate puoi leggerle (contengono nomi di campi, non dati);
non leggere mai file di dati, log o esportazioni, e nel rapporto non compaiono dati personali.
- **Licenze delle dipendenze**, in ordine di affidabilità:
  1. uno strumento del progetto (es. `pip-licenses`, `license-checker`, `cargo deny`,
     `dotnet-project-licenses`), eseguito in sola lettura;
  2. senza strumento, la licenza dichiarata dalla dipendenza installata (es. `pip show <nome>`,
     il `package.json` in `node_modules`, il file `LICENSE` del pacchetto);
  3. se non è installata, una licenza **nota con certezza** (es. PyQt5: GPL v3 o commerciale).
  Indica sempre la fonte usata. Una licenza certa che viola un obbligo è un **✗**; una licenza
  incerta, sconosciuta o mancante è un **?**. Non installare nulla senza il sì dell'utente.
  Le licenze copyleft (es. GPL, AGPL) non previste da un obbligo sono almeno un **?**.
- **Licenza del progetto**: c'è un file `LICENSE` o una licenza dichiarata nel manifest? Se no,
  **?** (può andare bene per un progetto privato: chiedilo).
- **Dati personali nei log**: cerca istruzioni di log, stampa o errore che includono campi
  come nome, email, password, telefono, indirizzo, codice fiscale, data di nascita, IP,
  posizione. Per esempio (adatta le parole al linguaggio e alla lingua del progetto):
  `git ls-files -z -- . ':!.claude' | xargs -0 grep -n -i -E '(log(ger|ging)?\.|print\(|console\.|logger\b|warn|error\().*(nome|name|email|mail|telefono|phone|indirizzo|address|codice.?fiscale|nascita|birth|password|\bip\b|posizione|location)' | cut -d: -f1,2`
  Poi leggi le righe trovate. Ogni caso confermato è un **✗**, a meno che un obbligo lo preveda.
- **Tracciamento di terzi**: cerca script o librerie di statistiche, pubblicità e pixel, per
  esempio con
  `git ls-files -z -- . ':!.claude' | xargs -0 grep -n -i -E 'gtag|googletagmanager|google-analytics|fbq|hotjar|clarity|segment|mixpanel' | cut -d: -f1,2`. Se ce ne sono e l'ambito "Cookie e tracciamento" è "no", è un **✗**; se è "sì",
  controlla che ci sia la misura di consenso decisa.
- **Servizi esterni non previsti**: indirizzi o librerie di servizi esterni che ricevono dati
  degli utenti e non compaiono nell'ambito "Fornitori": **?**.

## 4. Obblighi nuovi
Se noti possibili obblighi non coperti, non aggiungerli alla tabella: elencali nel rapporto e
in "Obblighi segnalati da valutare" di `.claude/context/legale.md`. Decide l'utente.

## Cosa riportare nella parte Legale e privacy del rapporto
1. ambiti senza risposta o senza obblighi;
2. tabella degli obblighi: ID, obbligo, esito, prova o motivo;
3. esito dei controlli universali;
4. obblighi cambiati dall'ultima verifica e piani che restano da riverificare;
5. obblighi non toccati da nessun piano;
6. obblighi in attesa di un esperto (e domande aggiunte a "Da verificare con un esperto");
7. obblighi nuovi da valutare.
