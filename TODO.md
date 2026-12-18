# TODO — cose da aggiungere al ciclo di un progetto

Temi del ciclo di un progetto non ancora coperti da claude-structure (e dalla presentazione
"Il ciclo di un progetto"), emersi dalla revisione del 2026-12-18.
Ordine = priorità. Per ognuno: cosa manca, dove va, come farlo.

Legenda di **Dove**: *template* = file creati nei progetti; *standard* = regole o skill
gestite da claude-structure; *presentazione* = l'artifact "Il ciclo di un progetto".

## Priorità alta

- [x] **1. Aspetti legali e privacy** (fatto il 2026-12-18: claude-structure e presentazione)
  - **Manca:** nessuna fase chiede quali obblighi ha il progetto: GDPR (informativa,
    consenso ai cookie non tecnici, registro dei trattamenti, contratti con i fornitori che
    trattano dati), licenze delle librerie usate, accessibilità obbligatoria per alcuni
    servizi (European Accessibility Act).
  - **Dove:** template (`context/`), standard (regola o voce nella verifica), presentazione
    (fase Idea e fase Deploy).
  - **Come:** un file del progetto con gli obblighi decisi in progettazione, nello stesso
    formato dei requisiti di sicurezza (ID, obbligo, misura, quando, come si verifica);
    controllo delle licenze delle nuove dipendenze; verifica prima dello staging.
  - **Piano deciso (2026-12-18):**
    - Decisioni: **regola separata** `standard/legale.md`; **una sola verifica** prima dello
      staging, la nuova skill `/verifica-staging`, che sostituisce `/verifica-sicurezza`.
    - [x] `template/.claude/context/legale.md` (progetto): elenco degli **ambiti** da
      considerare, ognuno "si applica: sì/no" con motivo (dati personali/GDPR, cookie e
      tracciamento, fornitori che trattano dati, licenze, accessibilità, commercio online,
      intelligenza artificiale, norme di settore); tabella obblighi L1, L2… (obbligo, fonte,
      misura, quando, come si verifica: test, codice, documento, domanda, **esperto**);
      sezioni "Da verificare con un esperto" e "Storico delle modifiche".
    - [x] `template/.claude/rules/standard/legale.md`: rimanda alla procedura di
      `sicurezza.md` (piani, modifiche senza piano, decisioni, requisiti che cambiano);
      principi universali: niente dati personali nei log, licenza controllata prima di ogni
      nuova dipendenza, niente script di tracciamento senza il consenso previsto, niente
      codice o immagini copiati senza licenza. Claude non dà mai per verificato un obbligo
      "esperto".
    - [x] Skill `template/.claude/skills/verifica-staging/`: `SKILL.md` coordina i controlli
      e scrive **un solo rapporto** (`verifica-staging-AAAA-MM-GG.md`) con esito unico;
      le procedure stanno in due file accanto, `sicurezza.md` (l'attuale verifica di
      sicurezza, invariata) e `legale.md` (obblighi, licenze delle dipendenze con lo
      strumento del progetto se c'è, obblighi "esperto" aperti).
    - [x] Togliere `template/.claude/skills/verifica-sicurezza/` e aggiornare i rimandi
      (regola `sicurezza.md`, `conflitti-standard`, README).
    - [x] Script: aggiungere `skills/verifica-staging` a `$standardDirs` e `STANDARD_DIRS`,
      **lasciando** `skills/verifica-sicurezza` nelle liste: senza, `sync` non rimuoverebbe
      la vecchia skill dai progetti esistenti.
    - [x] `workflow.md`: riga per `context/legale.md`.
    - [x] README: sezione "Legale e privacy", comando `/verifica-staging` al posto di
      `/verifica-sicurezza`, albero dei file, nota sulla rimozione della vecchia skill.
    - [x] Prova con `init` e `sync` (anche su un progetto con la vecchia skill) e test della
      skill su un progetto di prova.
    - [x] Presentazione "Il ciclo di un progetto": riga "Legale e privacy" in ogni fase,
      questionario degli obblighi nell'Idea (`#idea-obblighi`), approfondimento `#legale`
      con la tabella per fase e i sette controlli prima di andare online.

- [x] **2. Piano B del deploy: tornare indietro (rollback)** (fatto il 2026-12-18: claude-structure e presentazione)
  - **Manca:** cosa fare se la nuova versione va male: come tornare alla precedente, backup
    dei dati subito prima del deploy, modifiche al database compatibili all'indietro.
  - **Dove:** template (`context/` o `CLAUDE.md`: comandi di rollback), standard (regola:
    ogni modifica al database dice se è reversibile), presentazione (approfondimento Deploy).
  - **Come:** sezione "Rilascio e rollback" con i comandi del progetto; nei piani che
    toccano il database, una voce "reversibile? sì/no e come".
  - **Piano deciso (2026-12-18):**
    - Decisioni: **file di progetto** `context/rilascio.md`; **regola separata**
      `standard/rilascio.md`; **terza procedura** in `/verifica-staging`.
    - [x] `template/.claude/context/rilascio.md` (progetto): "si applica: sì/no" con motivo
      (una libreria senza deploy può non averlo); ambienti (nomi e indirizzi, mai
      credenziali), chi fa il deploy e chi decide il rollback; passi del rilascio; **backup
      prima del deploy** (cosa, comando, dove finisce, come si prova che si ripristina);
      **come si torna indietro** per il codice e per i dati, con il tempo massimo
      accettabile; segnali che fanno scattare il rollback; data dell'ultima prova del
      rollback in staging; "Storico delle modifiche".
    - [x] `template/.claude/rules/standard/rilascio.md`: leggere `rilascio.md` prima di
      toccare database, migrazioni, formati dei dati salvati e configurazione del deploy;
      ogni modifica ai dati salvati dice **reversibile? sì/no e come**; preferire modifiche
      compatibili all'indietro (prima si aggiunge, si toglie in un rilascio successivo);
      una modifica non reversibile richiede il sì dell'utente e un backup nel piano;
      sezione **Rilascio** nei piani, riga **Rilascio** nelle modifiche senza piano, voce
      **Rilascio** nelle decisioni; Claude non esegue deploy, rollback o ripristini senza
      una richiesta esplicita dell'utente.
    - [x] Skill: `verifica-staging/rilascio.md` (piano compilato, backup e rollback con i
      comandi, migrazioni reversibili o motivate, piani non reversibili con backup, prova
      del rollback in staging come domanda); `SKILL.md` con la terza parte nel rapporto e
      nei conteggi dell'esito.
    - [x] `decisions/0000-template.md`: voce Rilascio. `workflow.md`: riga per
      `context/rilascio.md`. Script: controllare che i file nuovi siano gestiti.
    - [x] README: sezione "Rilascio e rollback", albero dei file.
    - [x] Prova con `init` e `sync` e test della skill su un progetto di prova.
    - [x] Presentazione "Il ciclo di un progetto": approfondimento `#deploy` con il piano B
      (backup, versione precedente pronta, chi decide, prova in staging, il giorno del rilascio)
      e l'esercizio `#deploy-dati` sulle modifiche ai dati che si possono annullare, con la
      regola dei tre rilasci; tre voci nuove nel glossario.

- [x] **3. Misurare se il progetto ha funzionato** (fatto il 2026-12-18: claude-structure e presentazione)
  - **Manca:** il criterio di successo fissato nell'Idea non viene mai misurato; il
    monitoraggio guarda solo velocità ed errori. Manca il ritorno all'Idea con dati e
    parere degli utenti.
  - **Dove:** template (`context/project.md`: criterio di successo e come si misura),
    presentazione (fase Monitoraggio o nuova fase "Misurare e imparare").
  - **Come:** registrare criterio e strumento di misura; a ogni rilascio importante, una
    nota su cosa è cambiato nei numeri e cosa si decide dopo.
  - **Piano deciso (2026-12-18):**
    - Decisioni: **file di progetto** `context/risultati.md`; **regola standard + skill
      `/bilancio`**; nella presentazione, **approfondimento Monitoraggio** (le fasi restano 7).
    - [x] `template/.claude/context/risultati.md` (progetto): **criteri di successo** R1, R2…
      dall'Idea (risultato misurabile, soglia, scadenza, come si misura: strumento o fonte,
      chi lo legge); punto di partenza (il numero prima del lancio, se c'è); **parere degli
      utenti** (come si raccoglie); **registro dei bilanci** (data, rilascio, numeri contro
      le soglie, cosa dicono gli utenti, decisione: continuare, correggere, fermarsi);
      "Storico delle modifiche" dei criteri.
    - [x] `template/.claude/context/project.md`: una riga che rimanda a `risultati.md`
      (il file è caricato sempre: niente dettagli lì).
    - [x] `template/.claude/rules/standard/risultati.md`: i criteri non li decide Claude;
      se mancano o sono vaghi lo dice una volta; un piano che cambia una funzione legata a un
      criterio dice quale (sezione **Risultati** solo quando serve, per non appesantire);
      uno strumento di misura nuovo passa dalle regole di privacy (tracciamento e consenso,
      `standard/legale.md`); dopo un rilascio importante o alla scadenza di un criterio
      propone `/bilancio`; mai numeri inventati o stimati presentati come misurati.
    - [x] Skill `template/.claude/skills/bilancio/SKILL.md` (standard): legge criteri e
      ultimo bilancio, chiede all'utente i numeri e il parere degli utenti (non li inventa;
      legge solo esportazioni aggregate che l'utente indica, mai dati personali), confronta
      con le soglie, scrive la voce nel registro e propone la decisione; le correzioni
      diventano proposte di piano o voci per l'Idea, decide l'utente. Non fa commit.
    - [x] Script: `skills/bilancio` in `$standardDirs` e `STANDARD_DIRS`. `workflow.md`: riga
      per `context/risultati.md`. `/verifica-staging`: nel promemoria per dopo la messa
      online, i criteri con la loro scadenza (nessun controllo nuovo: si misura dopo).
    - [x] README: sezione "Misurare i risultati", albero dei file, comando `/bilancio`.
    - [x] Prova con `init` e `sync` e test della skill su un progetto di prova.
    - [x] Presentazione "Il ciclo di un progetto": approfondimento Monitoraggio (funziona
      ≠ serve, i numeri contro i criteri dell'Idea, il parere degli utenti, la decisione che
      riporta all'Idea): `#monitoraggio` e il calcolatore `#monitoraggio-bilancio`; due voci
      nuove nel glossario.

## Priorità media

- [x] **4. Revisione del codice e controlli automatici** (fatto il 2026-12-18: claude-structure e presentazione)
  - **Manca:** un secondo controllo prima che una modifica venga accettata, e test eseguiti
    in automatico a ogni modifica (senza dipendere da GitHub).
  - **Dove:** standard (skill di revisione generale prima del commit, accanto a
    `/verifica-sicurezza`), template (eventuale hook o script locale).
  - **Come:** skill `/revisione` che controlla le modifiche non committate (test, stile,
    regole del progetto, requisiti toccati) e scrive un breve esito; Claude continua a non
    fare commit.
  - **Piano deciso (2026-12-18):**
    - [x] **Controlli automatici** (template, progetto): `.githooks/pre-commit`, uno script sh
      con l'elenco dei comandi di test e lint da compilare. Gira prima di ogni commit, anche
      quelli dell'utente, su Windows (Git Bash), Mac e Linux. Se i comandi sono ancora TODO
      avvisa e lascia passare. Si attiva una volta con `git config core.hooksPath .githooks`:
      lo lancia l'utente, `init` glielo ricorda.
    - [x] Scripts: `init` crea `.githooks/pre-commit` se manca (`sync` no), e sulle macchine
      Mac e Linux lo rende eseguibile. `init` aggiunge anche `.githooks/* text eol=lf` al
      `.gitattributes` del progetto (con fine riga Windows lo script non parte). Nel README il comando per segnare il file come
      eseguibile in git (`git update-index --chmod=+x`), da lanciare una volta dall'utente.
    - [x] **Agente revisore** (standard): `agents/standard/revisore.md`. Parte senza la
      conversazione, legge solo il diff e i file di contesto, non modifica niente. Guarda
      correttezza, test delle parti nuove, stile (`code-style.md`), regole del progetto e
      dello standard, segreti nel diff, requisiti toccati (sicurezza, legale, rilascio,
      operativo: li segnala e rimanda a `/verifica-staging`, non li rifà).
    - [x] **Skill `/revisione`** (standard): legge le modifiche non committate (anche i file
      nuovi), esegue i controlli dell'hook, passa il diff all'agente revisore, scrive un
      breve esito in chat (✓ / ✗ / ? per voce, problemi con file e riga). Non corregge da
      sola: chiede all'utente se correggere. Segnala se l'hook non è attivo.
    - [x] **Regola** (standard): `rules/standard/revisione.md`. A fine lavoro, prima del
      messaggio di commit, Claude propone `/revisione` e dice se le modifiche sono state
      riviste. I comandi dell'hook restano allineati a quelli di `CLAUDE.md` (si aggiornano
      nella stessa modifica). Claude non disattiva l'hook, non cambia `core.hooksPath`, non
      usa `--no-verify`.
    - [x] Aggiornare `workflow.md`, `STANDARD_DIRS`/`$standardDirs` (skill `revisione`),
      README (sezione, albero, comandi).
    - [x] Test: `init`/`sync` con i due script; hook su Windows che blocca un test fallito e
      lascia passare quelli riusciti; `/revisione` provata da un tester Sonnet su un progetto
      di prova con errori seminati.
    - [x] **Presentazione:** approfondimento "Revisione e controlli" nella fase Sviluppo,
      con una piccola prova interattiva; voci nel glossario. Fatto: nuova vista `#sviluppo`
      con "Revisione e controlli" ed esercizio "Chi se ne accorge?" (controlli automatici,
      revisore o nessuno dei due); glossario: Revisione del codice, Controlli automatici, Lint.

- [x] **5. Test con persone vere e accessibilità** (fatto il 2026-12-18: claude-structure e presentazione)
  - **Manca:** la fase Test verifica il funzionamento tecnico, non se le persone riescono a
    usare il prodotto né se è accessibile (lettori di schermo, sola tastiera).
  - **Dove:** template (elenco dei percorsi principali da provare con utenti), presentazione
    (fase Test e Staging).
  - **Come:** lista dei percorsi chiave in `context/`; prova con 5 utenti prima del lancio;
    controllo di accessibilità di base nella verifica prima dello staging, se c'è
    un'interfaccia.
  - **Piano deciso (2026-12-18):**
    - Decisioni: **un file di progetto** `context/utenti.md`; **regola separata**
      `standard/utenti.md`; **quinta procedura** in `/verifica-staging`; nella presentazione,
      **approfondimento nella fase Test**.
    - [x] `template/.claude/context/utenti.md` (progetto): c'è un'interfaccia? (se no, "non
      applicabile" e il resto si salta); a chi è rivolto (anche chi usa lettore di schermo,
      sola tastiera, ingrandimento); **percorsi chiave** (tabella: percorso, passi, come si
      capisce che è riuscito, ultima prova); **livello di accessibilità** scelto (es. WCAG 2.2
      AA) e obblighi di legge con rimando a `legale.md`; **prove con persone** (registro:
      data, percorso, quante persone, cosa è andato storto, cosa si è deciso, nessun dato
      personale dei partecipanti); strumenti automatici disponibili; "Storico delle modifiche".
    - [x] `template/.claude/context/project.md`: riga che rimanda a `utenti.md`.
    - [x] `template/.claude/rules/standard/utenti.md`: quando una modifica tocca
      l'interfaccia, controlli di base (tastiera, focus visibile, testi alternativi, etichette
      dei campi, contrasto, messaggi d'errore comprensibili, niente informazione affidata
      solo al colore); un percorso chiave nuovo o cambiato molto va nel file e si propone una
      nuova prova con persone; riga **Persone e accessibilità** nei piani solo quando serve;
      Claude non inventa risultati di prove e non contatta persone.
    - [x] Skill: `verifica-staging/utenti.md` (ogni percorso chiave con una prova registrata
      dopo l'ultima modifica importante, controllo di base sul codice dell'interfaccia,
      strumenti automatici solo se già installati, livello scelto; tutto — senza
      interfaccia); `SKILL.md` con la quinta parte nel rapporto e nei conteggi.
    - [x] `workflow.md`, `revisore.md` (voce Requisiti) e `CLAUDE.md` se serve; script da
      controllare (nessuna modifica attesa).
    - [x] README: sezione "Persone e accessibilità", albero, cinque procedure.
    - [x] Prova con `init` e `sync` e test della skill su un progetto di prova.
    - [x] Presentazione: sotto-pagine nella fase Test (perché 5 persone, come si conduce una
      prova, accessibilità in parole semplici, esercizio), nota nello Staging, glossario.
      Fatto: `#test-persone`, `#test-accessibilita`, `#test-prova` (7 problemi da assegnare
      a strumento automatico, prova a mano o persone), testi di Test e Staging, quattro
      voci nel glossario.

- [x] **6. Documentazione e passaggio di consegne** (fatto il 2026-12-18 con i punti 7 e 9: claude-structure e presentazione)
  - **Manca:** come installare, configurare, fare il deploy e ripristinare il sistema,
    scritto per chi arriva dopo o per un'emergenza.
  - **Dove:** template (documento operativo, es. `docs/operativo.md` o sezione di
    `architecture.md`), standard (regola: aggiornarlo quando cambiano comandi o ambienti).
  - **Come:** modello con installazione, variabili d'ambiente (nomi, mai valori), deploy,
    ripristino da backup, contatti.
  - **Piano deciso (2026-12-18), insieme ai punti 7 e 9:**
    - Decisioni: **un solo file di progetto** `context/operativo.md`; **regola separata**
      `standard/operativo.md`; **quarta procedura** in `/verifica-staging`; nella
      presentazione, **note nell'Idea e nel Monitoraggio**.
    - [x] `template/.claude/context/operativo.md` (progetto), scritto per chi arriva dopo o
      per un'emergenza: ultimo aggiornamento; **installazione** (prerequisiti, passi, come si
      vede che funziona); **configurazione** (tabella variabili d'ambiente: nome, a cosa
      serve, obbligatoria, ambienti, dove si trova il valore, mai il valore); **deploy e
      ripristino** che rimandano a `rilascio.md` senza ripeterlo, più "ripartire da zero"
      (rifare l'ambiente se si perde tutto); **servizi e costi** (punto 7: servizio, a cosa
      serve, costo, rinnovo o scadenza, responsabile, dove sono le credenziali: il posto, mai
      le credenziali); **contatti e responsabilità** (chi risponde se il sistema si ferma,
      sostituto, chi ha le chiavi); **fine vita** (punto 9: dati personali da cancellare o
      restituire con rimando a `legale.md`, account e chiavi da chiudere, domini, cosa si
      conserva per legge e per quanto, chi avvisa gli utenti); "Storico delle modifiche".
    - [x] `template/.claude/context/project.md`: una riga che rimanda a `operativo.md`.
    - [x] `template/.claude/rules/standard/operativo.md`: aggiornare il file quando cambiano
      comandi di installazione, variabili d'ambiente, servizi esterni o responsabili (nella
      stessa modifica); solo nomi e posti, mai valori o credenziali; un servizio nuovo a
      pagamento o con scadenza va in tabella con costo e responsabile chiesti all'utente,
      mai inventati; sezione o riga **Operativo** nei piani e nelle modifiche solo quando
      serve; Claude non chiude account, non revoca chiavi e non cancella dati per il fine
      vita senza una richiesta esplicita.
    - [x] Skill: `verifica-staging/operativo.md` (installazione con i passi, variabili
      elencate senza valori e confrontate con quelle usate nel codice e in `.env.example`,
      ogni servizio con costo, rinnovo e responsabile, contatti, fine vita come domanda);
      `SKILL.md` con la quarta parte nel rapporto e nei conteggi dell'esito.
    - [x] `workflow.md`: riga per `context/operativo.md`. Script: nessuna modifica attesa
      (controllare).
    - [x] README: sezione "Documento operativo", albero dei file, quattro procedure.
    - [x] Prova con `init` e `sync` e test della skill su un progetto di prova.
    - [x] Presentazione "Il ciclo di un progetto": nell'Idea i confini dopo il lancio (chi
      paga, chi rinnova, chi risponde); nel Monitoraggio una sotto-pagina sul passaggio di
      consegne e sul fine vita; voci nuove nel glossario. Fatto: campo "Dopo il lancio"
      nella scheda (`#idea-scheda`), `#monitoraggio-consegne` con il controllo in sei
      domande e i cinque passi del fine vita, tre voci nel glossario.

- [x] **7. Costi e responsabilità dopo il lancio** (fatto il 2026-12-18 con il punto 6)
  - **Manca:** chi paga hosting e servizi e quanto, chi rinnova il dominio, chi ha le chiavi
    di accesso, chi risponde se il sistema si ferma.
  - **Dove:** template (`context/project.md` o file dedicato), presentazione (confini
    nell'Idea).
  - **Come:** tabella servizio / costo mensile / scadenza / responsabile / dove sono le
    credenziali (il posto, mai le credenziali).
  - **Piano:** insieme al punto 6 (sezione "Servizi e costi" di `context/operativo.md`).

## Priorità bassa

- [x] **8. Versioni e note di rilascio** (fatto il 2026-12-18: claude-structure e presentazione)
  - **Manca:** numerazione delle versioni e registro di cosa cambia in ognuna (utile anche
    per il rollback del punto 2).
  - **Dove:** template (`CHANGELOG.md`), standard (regola: a fine lavoro proporre la voce
    del changelog insieme al messaggio di commit).
  - **Piano deciso (2026-12-18):**
    - Decisioni: **`CHANGELOG.md` in radice** (file di progetto, formato "Keep a Changelog"
      in italiano); **numerazione scelta nel file**, semver proposto; **regola separata**
      `standard/versioni.md`; **controlli nella procedura di rilascio** di
      `/verifica-staging` (niente sesta procedura); approfondimento nella fase Deploy.
    - [x] `template/CHANGELOG.md` (progetto): come si numera (semver di default, oppure
      data o altro), sezione **Non rilasciato** in cima, una sezione per versione con data,
      gruppi Aggiunto / Cambiato / Corretto / Rimosso / Sicurezza; voci scritte per chi usa
      il progetto, non per chi lo sviluppa.
    - [x] `template/.claude/rules/standard/versioni.md`: a fine lavoro proporre la voce in
      "Non rilasciato" insieme al messaggio di commit (scritta solo con il sì
      dell'utente); cosa non va nel changelog; prima di un rilascio proporre il numero
      secondo la numerazione scelta, spostare le voci e suggerire il tag git (lo esegue
      l'utente); collegamento con `rilascio.md`: il rollback dice a quale versione tornare.
    - [x] `verifica-staging/rilascio.md`: controlli sulla versione (numerazione scelta,
      voci in "Non rilasciato" coerenti con le modifiche, versione precedente nota per il
      rollback); `SKILL.md` aggiornato.
    - [x] `workflow.md`, `git.md` (puntatore al changelog nella proposta di commit),
      `context/rilascio.md` (versione a cui si torna), `revisore`. README. Script:
      controllare che un file in radice sia gestito da `init` e ignorato da `sync`.
    - [x] Prova con `init` e `sync` e test con tester su un progetto di prova.
    - [x] Presentazione: approfondimento `#deploy-versioni` "Versioni e note di rilascio"
      (numero in tre parti, note per chi usa il prodotto, scritte mentre si lavora, la via
      del ritorno) con l'esercizio "che numero dai?"; tre voci nuove nel glossario.

- [x] **9. Fine vita del progetto** (fatto il 2026-12-18 con il punto 6)
  - **Manca:** cosa fare quando un servizio si chiude: cancellare o restituire i dati
    personali, chiudere account, chiavi e domini, conservare ciò che la legge richiede.
  - **Dove:** template (sezione nel documento operativo del punto 6), presentazione
    (nota nella fase Monitoraggio).
  - **Piano:** insieme al punto 6 (sezione "Fine vita" di `context/operativo.md`).
