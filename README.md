# claude-structure

Struttura standard personale per i file di Claude in ogni progetto, installabile con un comando
su **Windows, macOS e Linux**.

Con un solo comando ogni progetto riceve:
- un `CLAUDE.md` e una cartella `.claude/` già organizzati;
- il tuo **standard personale** (regole valide in tutti i progetti, compresa la regola
  *"Claude non fa mai commit né push"*), che puoi aggiornare in tutti i progetti senza
  toccare il lavoro già fatto.

## Indice

1. [Requisiti](#1-requisiti)
2. [Installazione](#2-installazione)
3. [Primo utilizzo in un progetto nuovo](#3-primo-utilizzo-in-un-progetto-nuovo)
4. [Usarlo in un progetto esistente](#4-usarlo-in-un-progetto-esistente)
5. [La struttura creata](#5-la-struttura-creata)
6. [Standard e progetto: due tipi di file](#6-standard-e-progetto-due-tipi-di-file)
   - [Sicurezza: requisiti e verifica](#sicurezza-requisiti-e-verifica)
   - [Legale e privacy: obblighi e verifica](#legale-e-privacy-obblighi-e-verifica)
   - [Rilascio e rollback: il piano B del deploy](#rilascio-e-rollback-il-piano-b-del-deploy)
   - [Misurare i risultati: /bilancio](#misurare-i-risultati-bilancio)
   - [Documento operativo: chi arriva dopo](#documento-operativo-chi-arriva-dopo)
   - [Prima dello staging: /verifica-staging](#prima-dello-staging-verifica-staging)
7. [Aggiornare lo standard](#7-aggiornare-lo-standard)
8. [Riferimento comandi](#8-riferimento-comandi)
9. [Risoluzione problemi](#9-risoluzione-problemi)
10. [Disinstallazione](#10-disinstallazione)
11. [Per chi mantiene lo strumento](#11-per-chi-mantiene-lo-strumento)

---

## 1. Requisiti

| Sistema | Serve |
|---|---|
| Windows 10/11 | PowerShell (già presente) |
| macOS | Terminale con `curl` e `tar` (già presenti) |
| Linux | `bash`, `tar` e `curl` oppure `wget` |

**Non serve git** per installare e usare lo strumento: serve solo a chi modifica lo standard
(vedi [capitolo 7](#7-aggiornare-lo-standard)).

---

## 2. Installazione

Si fa **una volta sola per ogni computer**.

### Windows

Apri **PowerShell** ed esegui:

```powershell
irm https://raw.githubusercontent.com/EnzoRullo/claude-structure/main/install.ps1 | iex
```

### macOS e Linux

Apri il **Terminale** ed esegui:

```bash
curl -fsSL https://raw.githubusercontent.com/EnzoRullo/claude-structure/main/install.sh | bash
```

### Cosa fa l'installazione

1. Scarica l'ultima versione dal repository GitHub (nessun `git clone`).
2. La copia in `%USERPROFILE%\.claude-structure` (Windows) o `~/.claude-structure` (macOS/Linux).
3. Aggiunge il comando `claude-structure` al PATH:
   - Windows: nella variabile PATH dell'utente;
   - macOS/Linux: nel file di avvio della shell (`~/.zshrc`, `~/.bashrc`,
     `~/.config/fish/config.fish` oppure `~/.profile`).

### Verifica

**Chiudi il terminale e aprine uno nuovo** (quelli già aperti non vedono il nuovo PATH), poi:

```bash
claude-structure help
```

Se compare l'elenco dei comandi, l'installazione è riuscita.
Se compare *"comando non riconosciuto"*, vedi [Risoluzione problemi](#9-risoluzione-problemi).

### Installazione da una copia locale (alternativa)

Se hai già la cartella del repository sul computer:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1   # Windows
```

```bash
bash install.sh   # macOS / Linux
```

---

## 3. Primo utilizzo in un progetto nuovo

1. Vai nella cartella del progetto:
   ```bash
   cd percorso/del/progetto
   ```
2. Crea la struttura:
   ```bash
   claude-structure
   ```
   (equivale a `claude-structure init`).
3. Compila i `TODO` in questi file, che sono **del progetto** e quindi tuoi:
   - `CLAUDE.md`: comandi principali (installazione, avvio, test, lint) e note del progetto;
   - `.claude/context/project.md`: nome, scopo, stack, struttura del codice, glossario;
   - `.claude/context/architecture.md`: componenti e flussi (quando il progetto cresce);
   - `.claude/context/sicurezza.md`: i requisiti di sicurezza decisi in fase di progettazione
     (vedi [Sicurezza: requisiti e verifica](#sicurezza-requisiti-e-verifica));
   - `.claude/context/legale.md`: gli ambiti legali e gli obblighi decisi in fase di progettazione
     (vedi [Legale e privacy: obblighi e verifica](#legale-e-privacy-obblighi-e-verifica));
   - `.claude/context/rilascio.md`: come si rilascia e come si torna alla versione precedente,
     prima del primo deploy in staging (vedi [Rilascio e rollback](#rilascio-e-rollback-il-piano-b-del-deploy));
   - `.claude/context/risultati.md`: i criteri di successo decisi nell'Idea (vedi
     [Misurare i risultati](#misurare-i-risultati-bilancio));
   - `.claude/context/operativo.md`: installazione, variabili d'ambiente, servizi e costi,
     contatti e fine vita, prima del primo deploy in staging (vedi
     [Documento operativo](#documento-operativo-chi-arriva-dopo));
   - `.claude/rules/code-style.md`: convenzioni di questo progetto.
4. **Non modificare** `.claude/rules/standard/`: è il tuo standard personale, gestito dallo
   strumento (vedi [capitolo 6](#6-standard-e-progetto-due-tipi-di-file)).
5. Fai commit della struttura nel repository del progetto:
   ```bash
   git add CLAUDE.md .claude .gitignore
   git commit -m "chore: aggiunge struttura claude-structure"
   ```

---

## 4. Usarlo in un progetto esistente

```bash
cd percorso/del/progetto
claude-structure
```

È sicuro anche se il progetto ha già dei file di Claude:
- i file del progetto che esistono già (`CLAUDE.md`, `settings.json`, ...) **non vengono toccati**:
  vengono creati solo quelli mancanti;
- lo standard (`.claude/rules/standard/`) viene creato o riallineato;
- nel `.gitignore` vengono aggiunte solo le righe mancanti.

**Progetti creati con la versione precedente** (con la regola in `.claude/rules/git.md`):
eseguire `claude-structure sync` crea `standard/` e segnala il vecchio file `git.md`,
che puoi eliminare a mano. Se nel tuo `CLAUDE.md` c'è ancora il blocco sulla regola dei commit,
puoi toglierlo: ora sta nello standard.

**Progetti con la skill `/verifica-sicurezza`**: `sync` la rimuove e installa `/verifica-staging`,
che la sostituisce. `context/legale.md` non arriva con `sync` (è un file del progetto): crealo con
`claude-structure init`, che aggiunge solo i file mancanti. Nel tuo `context/sicurezza.md` il
rimando a `/verifica-sicurezza` può essere corretto a mano.

**File del progetto aggiunti dopo.** `sync` aggiorna solo lo standard: i file del progetto
nuovi, come `context/legale.md`, `context/rilascio.md`, `context/risultati.md` e
`context/operativo.md`, si
aggiungono con `claude-structure init`, che crea solo quelli mancanti e non tocca gli altri.
Le righe nuove dei file del progetto che hai già (es. il rimando a `risultati.md` in
`context/project.md`) non arrivano: aggiungile a mano se ti servono.

---

## 5. La struttura creata

```
progetto/
├── CLAUDE.md                     # Informazioni del progetto: Claude lo carica a ogni sessione
├── .gitignore                    # + .claude/settings.local.json, CLAUDE.local.md
└── .claude/
    ├── settings.json             # Modelli (Sonnet + advisor Opus) e permessi (blocca git commit/push, .env e chiavi)
    ├── rules/                    # Regole sempre attive: un .md per tema
    │   ├── code-style.md         #   convenzioni di QUESTO progetto (tue)
    │   ├── eccezioni-standard.md #   eccezioni allo standard approvate per QUESTO progetto
    │   └── standard/             #   STANDARD PERSONALE, gestito da claude-structure
    │       ├── git.md            #     OBBLIGATORIA: Claude non fa commit né push
    │       ├── legale.md         #     obblighi legali e privacy nei piani + principi universali
    │       ├── models.md         #     quale modello usare per quale lavoro
    │       ├── operativo.md      #     documento operativo aggiornato con il codice, fine vita all'utente
    │       ├── rilascio.md       #     modifiche ai dati reversibili, deploy e rollback all'utente
    │       ├── risultati.md      #     criteri di successo nei piani, quando proporre /bilancio
    │       ├── sicurezza.md      #     requisiti di sicurezza nei piani + principi universali
    │       └── workflow.md       #     come lavorare, dove stanno le informazioni
    ├── context/                  # Documentazione per Claude (letta quando serve)
    │   ├── project.md            #   cos'è il progetto, stack, glossario (importato in CLAUDE.md)
    │   ├── architecture.md       #   componenti e flussi
    │   ├── sicurezza.md          #   requisiti di sicurezza del progetto (dalla progettazione)
    │   ├── legale.md             #   ambiti e obblighi legali e privacy (dalla progettazione)
    │   ├── rilascio.md           #   rilascio, backup e rollback (piano B del deploy)
    │   ├── risultati.md          #   criteri di successo e registro dei bilanci
    │   ├── operativo.md          #   installazione, variabili, servizi e costi, contatti, fine vita
    │   └── decisions/            #   decisioni architetturali (ADR), una per file
    │       └── 0000-template.md
    ├── plans/                    # Piani di lavoro e note tra una sessione e l'altra
    ├── skills/                   # Skill del progetto: una cartella per skill con SKILL.md
    │   ├── bilancio/             #   STANDARD: skill /bilancio (gestita da claude-structure)
    │   ├── conflitti-standard/   #   STANDARD: skill /conflitti-standard (gestita da claude-structure)
    │   └── verifica-staging/     #   STANDARD: skill /verifica-staging (gestita da claude-structure)
    │       ├── SKILL.md          #     coordina i controlli e scrive un solo rapporto
    │       ├── sicurezza.md      #     procedura di verifica della sicurezza
    │       ├── legale.md         #     procedura di verifica legale e privacy
    │       ├── rilascio.md       #     procedura di verifica di rilascio e rollback
    │       └── operativo.md      #     procedura di verifica del documento operativo
    └── agents/                   # Subagenti: un file .md per agente
        └── standard/             #   STANDARD PERSONALE, gestito da claude-structure
            └── explore.md        #     subagente Explore su Haiku: ricerche economiche
```

| Cartella / file | Chi lo legge | Quando |
|---|---|---|
| `CLAUDE.md` | Claude Code | Sempre, all'avvio |
| `.claude/rules/**/*.md` (compreso `standard/`) | Claude Code | Sempre, all'avvio |
| `.claude/context/project.md` | Claude Code | Sempre (importato con `@` da `CLAUDE.md`) |
| `.claude/context/*`, `plans/` | Claude | Quando serve, come indicato nello standard |
| `.claude/settings.json` | Claude Code | Impostazioni e permessi del progetto |
| `.claude/skills/`, `agents/**` (compreso `standard/`) | Claude Code | Skill e subagenti richiamabili |

Regola pratica: ciò che viene caricato sempre (`CLAUDE.md`, `rules/`) va tenuto **breve**;
i dettagli vanno in `context/`, che Claude apre solo quando servono.

### Uso dei modelli: ragionamento al modello avanzato, lavoro leggero a quelli economici

Ogni progetto è configurato per spendere i token del modello costoso solo dove servono:

| Lavoro | Modello | Dove è configurato |
|---|---|---|
| Lavoro normale (scrivere e modificare codice) | **Sonnet** | `"model": "sonnet"` in `.claude/settings.json` |
| Ragionamenti difficili (architettura, bug complessi, decisioni) | **Opus** come advisor | `"advisorModel": "opus"` in `.claude/settings.json` |
| Ricerche e letture nel codice | **Haiku** | subagente `.claude/agents/standard/explore.md` |
| Pianificazione di lavori grossi (facoltativo) | Opus pianifica, Sonnet esegue | `/model opusplan` |

Le regole che dicono a Claude quando usare cosa sono in `.claude/rules/standard/models.md`.

- La documentazione di Claude Code descrive `advisorModel` nelle impostazioni **utente**; non è
  confermato che venga letto anche da quelle di progetto. Per sicurezza esegui **una volta** in
  Claude Code `/advisor opus`: la scelta viene salvata nelle tue impostazioni utente e vale per
  tutti i progetti.
- Il subagente si chiama `Explore` e sostituisce quello integrato di Claude Code, che così
  gira su Haiku. Ha solo strumenti di lettura (`Read`, `Glob`, `Grep`).
- `/model` e `/advisor` in una sessione hanno la precedenza sulle impostazioni del progetto.

---

## 6. Standard e progetto: due tipi di file

| | Standard | Progetto |
|---|---|---|
| Dove | `.claude/rules/standard/`, `.claude/agents/standard/`, `.claude/skills/conflitti-standard/`, `.claude/skills/verifica-staging/`, `.claude/skills/bilancio/` | tutto il resto (`CLAUDE.md`, `context/`, `rules/*.md`, `settings.json`, ...) |
| Contenuto | il tuo modo di lavorare, uguale in tutti i progetti | informazioni e regole del singolo progetto |
| Chi lo modifica | solo il template su GitHub | tu, nel progetto |
| `init` | creato e **sempre riallineato** al template | creato solo se manca |
| `sync` | **riallineato** al template | **mai toccato** |
| `init -Force` | riallineato | **sovrascritto** con il template |

- Tutte le regole dello standard stanno **solo** in `rules/standard/` (e i subagenti standard
  in `agents/standard/`): gli altri file non le ripetono.
- Non modificare i file di `standard/` nel progetto: al prossimo `sync` tornano come il template.
  Per una regola solo di quel progetto crea un file in `.claude/rules/` (fuori da `standard/`);
  per un subagente del progetto usa `.claude/agents/` (fuori da `standard/`).
- Le regole del progetto e lo standard **coesistono**. Quando si contraddicono decidi tu,
  caso per caso (vedi [Conflitti tra progetto e standard](#conflitti-tra-progetto-e-standard)).
- Ogni file dello standard contiene il marcatore `claude-structure:standard`. Se un file
  viene tolto dal template, `sync` lo elimina anche dai progetti; i file **senza** marcatore
  in `standard/` non vengono mai cancellati, solo segnalati.
- `settings.json` è del progetto: `sync` non lo modifica, ma segnala i divieti dello
  standard (es. `git commit`, `git push`) e le impostazioni dei modelli (`model`,
  `advisorModel`) che mancano. Non possono stare in `standard/` perché Claude Code
  li legge solo da `settings.json`.

### Sicurezza: requisiti e verifica

claude-structure parte dallo sviluppo: i rischi di sicurezza si decidono prima, in fase di
progettazione. Lo strumento li **riceve**, li fa rispettare durante il lavoro e li **verifica**
prima del deploy in staging. Vale per qualunque tipo di progetto, non solo per i siti.

| Dove | Tipo | Cosa fa |
|---|---|---|
| `.claude/context/sicurezza.md` | progetto | Tabella dei requisiti: ID, rischio, misura decisa, quando si verifica (`sviluppo`, `staging`, `dopo`) e come (`test`, `codice`, `configurazione`, `domanda`). Più l'elenco dei rischi segnalati da valutare |
| `.claude/rules/standard/sicurezza.md` | standard | Ogni piano in `.claude/plans/` indica quali requisiti tocca e li verifica prima di chiudersi. Claude segnala i rischi non previsti senza decidere da solo. Pochi principi validi ovunque (segreti, dati esterni, permessi minimi, dipendenze) |
| `/verifica-staging` | standard | Prima dello staging: controlla **tutti** i requisiti con una prova per ciascuno, cerca segreti nei file versionati, controlla le dipendenze (vedi [Prima dello staging](#prima-dello-staging-verifica-staging)) |

**Come si usa:**
1. All'avvio del progetto riporta i requisiti in `.claude/context/sicurezza.md`. Se hai già un
   documento di progetto, indicalo a Claude: ricava la tabella e te la fa confermare.
2. Durante lo sviluppo non serve fare niente: i piani di lavoro collegano da soli attività e requisiti.
3. Prima di ogni deploy in staging, in Claude Code esegui `/verifica-staging` e correggi
   le voci segnate **✗**.
4. Quando Claude segnala un rischio nuovo, decidi tu se diventa un requisito.

**Se i requisiti cambiano durante lo sviluppo.** Da quando inizia lo sviluppo fa testo
`.claude/context/sicurezza.md`: il documento di progetto resta la fotografia iniziale.
Ogni modifica, approvata da te, aggiorna la tabella e lo **Storico delle modifiche** (data,
cosa, perché). I piani che avevano già verificato quel requisito vengono segnati *da
riverificare*, e `/verifica-staging` li ricontrolla con la misura nuova. Ogni piano che
introduce dati, utenti, accessi o servizi nuovi dice anche se questi cambiano i rischi.
Le scelte importanti, come rinunciare a una misura, finiscono anche in `context/decisions/`.

**Decisioni e modifiche senza piano.** Ogni nuova decisione in `context/decisions/` ha una
voce **Sicurezza** (requisiti toccati, oppure "nessun effetto" con il motivo). Una modifica
fatta senza piano che tocca accessi, dati esterni, segreti, dipendenze o configurazione si
chiude con una riga **Sicurezza**. La regola sta nello standard, quindi vale anche nei
progetti esistenti dopo `sync`; la voce nel modello `0000-template.md` arriva solo nei
progetti nuovi.

Sono istruzioni per Claude, non blocchi automatici: il punto in cui tutto viene comunque
riallineato è `/verifica-staging`, da eseguire prima di ogni deploy in staging.

### Legale e privacy: obblighi e verifica

Funziona come la sicurezza: gli obblighi si decidono in progettazione, claude-structure li
**riceve**, li fa rispettare e li **verifica** prima dello staging. La differenza è che chi
sviluppa spesso non conosce gli obblighi legali: per questo il file del progetto parte da un
elenco di **ambiti** a cui rispondere, così nessuno viene dimenticato.

Claude non è un avvocato: controlla che le misure decise **ci siano**, non che siano
legalmente sufficienti. Quando serve un giudizio legale, la verifica è `esperto`, e Claude
non la dà mai per fatta finché nel file non è annotato chi l'ha verificata e quando.

| Dove | Tipo | Cosa fa |
|---|---|---|
| `.claude/context/legale.md` | progetto | **Ambiti** da valutare, ognuno "sì/no" con motivo: dati personali (GDPR), cookie e tracciamento, fornitori che trattano dati, licenze, accessibilità, commercio online, intelligenza artificiale, norme di settore. **Obblighi** L1, L2…: obbligo, fonte, misura, quando e come si verifica (`test`, `codice`, `documento`, `domanda`, `esperto`). Più le sezioni "Da verificare con un esperto", "Obblighi segnalati da valutare" e lo storico |
| `.claude/rules/standard/legale.md` | standard | La stessa procedura della sicurezza: sezione **Legale** in piani e decisioni, riga **Legale** nelle modifiche senza piano, storico quando un obbligo cambia. Principi universali: niente dati personali nei log o nei test, licenza dichiarata prima di ogni dipendenza o materiale di terzi, niente tracciamento senza il consenso previsto, segnalare i servizi esterni nuovi che ricevono dati |
| `/verifica-staging` | standard | Prima dello staging controlla anche gli obblighi e i controlli legali universali (licenze, dati personali nei log, tracciamento di terzi) |

**Come si usa:** all'avvio del progetto rispondi a tutti gli ambiti e riporta gli obblighi in
`.claude/context/legale.md` (o indica a Claude il documento di progetto da cui ricavarli).
Poi è come per la sicurezza: Claude collega gli obblighi ai piani e `/verifica-staging` li
controlla. Le domande per il consulente stanno in "Da verificare con un esperto".

### Rilascio e rollback: il piano B del deploy

Ogni rilascio deve poter tornare indietro. Il progetto scrive **come si rilascia e come si
torna alla versione precedente**; lo standard fa in modo che le modifiche non lo rendano
impossibile, e `/verifica-staging` controlla che il piano ci sia e sia stato provato.

| Dove | Tipo | Cosa fa |
|---|---|---|
| `.claude/context/rilascio.md` | progetto | **Si applica?** (sì, oppure no con il motivo: es. una libreria senza deploy). Ambienti (nomi e indirizzi, mai credenziali), chi fa il deploy e chi decide il rollback, passi del rilascio, **backup prima del deploy** e prova di ripristino, **come si torna indietro** per codice e dati con il tempo massimo, segnali che fanno scattare il rollback, ultima prova del rollback in staging, storico |
| `.claude/rules/standard/rilascio.md` | standard | Ogni modifica ai dati salvati dice **reversibile? sì/no e come**; si preferiscono modifiche compatibili all'indietro (prima si aggiunge, si toglie in un rilascio successivo); una modifica non reversibile vuole il tuo sì e un backup nel piano. Sezione **Rilascio** in piani e decisioni, riga **Rilascio** nelle modifiche senza piano. Claude non esegue deploy, rollback, ripristini o migrazioni negli ambienti senza una tua richiesta esplicita |
| `/verifica-staging` | standard | Prima dello staging controlla anche il piano di rilascio, le modifiche ai dati dall'ultima verifica (reversibili o dichiarate) e chiede quando sono stati provati il ripristino del backup e il rollback |

**Come si usa:** prima del primo deploy in staging compila `.claude/context/rilascio.md` e
prova il rollback in staging, annotando data ed esito. Durante lo sviluppo i piani che
toccano dati salvati dicono se le modifiche sono reversibili. Quando cambiano ambienti o
passi, aggiorna il file e riprova il rollback.

### Misurare i risultati: /bilancio

Il monitoraggio dice se il prodotto **funziona**; il bilancio dice se **serve**. I criteri di
successo si fissano nell'Idea (es. "10 ordini online nel primo mese"): claude-structure li
riceve, li tiene presenti nei piani e, dopo i rilasci importanti, aiuta a confrontarli con
i numeri veri e con il parere degli utenti.

| Dove | Tipo | Cosa fa |
|---|---|---|
| `.claude/context/risultati.md` | progetto | **Criteri** R1, R2…: risultato misurabile, soglia e scadenza, valore di partenza, come si misura, chi legge il numero. Come si raccoglie il **parere degli utenti**. **Registro dei bilanci**: per ognuno numeri contro soglie, cosa dicono gli utenti, cosa abbiamo imparato, decisione. Più lo storico dei criteri |
| `.claude/rules/standard/risultati.md` | standard | Sezione **Risultati** nei piani che toccano ciò che un criterio misura; uno strumento di misura nuovo passa dalle regole di privacy; misure senza dati dei singoli quando possibile; **mai numeri inventati**; quando proporre `/bilancio` |
| `/bilancio` | standard | Legge criteri e ultimo bilancio, ti chiede i numeri (con fonte e periodo) e il parere degli utenti, dà a ogni criterio un esito (raggiunto, in linea, sotto, scaduto, non misurato), propone una decisione e scrive la voce nel registro con **la tua** decisione |

**Come si usa:** all'avvio del progetto riporta i criteri dell'Idea in
`.claude/context/risultati.md`. Dopo ogni rilascio importante in produzione, lasciato il
tempo di avere dei numeri, esegui `/bilancio`. La skill non inventa numeri: quelli che non
hai restano "non misurato". Legge un file di numeri solo se contiene totali, mai dati di
singole persone. Le correzioni che propone diventano piani o modifiche ai criteri solo con
il tuo sì. Anche `/verifica-staging` ricorda, tra le cose da fare dopo la messa online, i
criteri con la loro scadenza.

### Documento operativo: chi arriva dopo

Come si installa, si configura e si tiene in vita il sistema, scritto per chi arriva dopo e
per un'emergenza, quando chi lo conosce non è raggiungibile. Un solo file raccoglie anche
chi paga i servizi e chi li rinnova, e cosa fare quando il progetto si chiude.

| Dove | Tipo | Cosa fa |
|---|---|---|
| `.claude/context/operativo.md` | progetto | **Installazione** (prerequisiti, passi, come si vede che funziona), **configurazione** (variabili d'ambiente: nomi e dove si trova il valore, mai il valore), rimando a `rilascio.md` per deploy e ripristino più **ripartire da zero**, **servizi e costi** (costo, rinnovo, responsabile, dove sono le credenziali), **contatti**, problemi frequenti, **fine vita** (dati personali, cosa si conserva per legge, account e chiavi da chiudere, dominio, chi avvisa gli utenti), storico |
| `.claude/rules/standard/operativo.md` | standard | Il file si aggiorna **nella stessa modifica** che cambia installazione, variabili o servizi esterni; mai valori riservati; costi, scadenze e responsabili si chiedono a te, mai inventati; sezione **Operativo** nei piani solo quando serve. Claude non chiude account, non revoca chiavi e non cancella dati per il fine vita senza una tua richiesta esplicita |
| `/verifica-staging` | standard | Prima dello staging controlla anche il documento: voci compilate, variabili usate nel codice e assenti dalla tabella (solo i nomi), servizi trovati nel progetto e non elencati, scadenze passate o vicine, fine vita deciso |

**Come si usa:** prima del primo deploy in staging compila `.claude/context/operativo.md`,
almeno installazione, configurazione, servizi e contatti. Il fine vita si decide prima del
lancio, quando è chiaro cosa il sistema conserva. Poi Claude tiene allineate installazione,
variabili e servizi; contatti e responsabili li aggiorni tu, o Claude quando glieli
comunichi.

### Prima dello staging: /verifica-staging

Un solo comando, in Claude Code, prima di ogni deploy in staging. Esegue quattro procedure, che
stanno accanto alla skill (`sicurezza.md`, `legale.md`, `rilascio.md` e `operativo.md`), e
scrive **un solo rapporto**:
`.claude/plans/verifica-staging-AAAA-MM-GG.md`. Un secondo rapporto nello stesso giorno non
sovrascrive il primo: prende il suffisso `-2`, `-3`, ...

- **Controlla e non corregge nulla.** Non esegue deploy, backup né ripristini. Scrive solo il rapporto e le segnalazioni in "Rischi
  segnalati da valutare" (`sicurezza.md`), "Obblighi segnalati da valutare" e "Da verificare
  con un esperto" (`legale.md`): per ogni obbligo `esperto` non ancora verificato aggiunge lì
  la domanda per il consulente.
- **Segreti e dati personali non vengono mai mostrati.** Le ricerche nei file versionati
  (anche quelli solo in stage, esclusa `.claude/`) stampano solo file e numero di riga, quindi
  i valori non arrivano nemmeno a Claude. `.env`, i file esclusi in `settings.json` e i file
  di dati o di log non vengono letti. La skill contiene i comandi di ricerca da usare.
- **Licenze con la fonte.** In ordine: lo strumento del progetto, la licenza dichiarata dal
  pacchetto installato, una licenza nota con certezza. La fonte è sempre indicata: una
  licenza certa che viola un obbligo è un ✗, una incerta o mancante un **?**.
- **Documenti raggiungibili.** Un documento richiesto (es. informativa privacy) è ✓ solo se
  esiste **e** il prodotto ci porta davvero; se il link c'è ma non si capisce cosa lo serve, **?**.
- **Un esito unico che conta tutto.** *Pronto*, *pronto con riserve* (ci sono **?**) o *non
  pronto* (ci sono **✗**), con i conteggi per parte: es. "non pronto: 7 ✗ (sicurezza:
  2 requisiti, 2 controlli; legale: 1 obbligo; rilascio: 1 modifica ai dati; operativo:
  1 voce), 3 ?". Un controllo che non si può eseguire
  vale **?**, non ✗; un ambito legale senza risposta vale **?**; le voci non applicabili (—)
  non si contano.
- **Domande tutte insieme.** Quello che non si vede dal codice (accessi allo staging,
  contratti con i fornitori, prove di ripristino e di rollback, ...) viene chiesto una volta sola, alla fine dei controlli.
- **Non installa strumenti** (controllo delle dipendenze o delle licenze) senza il tuo sì:
  se mancano, lo scrive nel rapporto.
- **Requisiti e obblighi `dopo`** riguardano la vita dopo la messa online: il rapporto li
  elenca come promemoria, insieme ai criteri di successo e ai servizi che scadono nei
  prossimi 60 giorni.
- **Variabili d'ambiente solo per nome.** Le confronta con la tabella del documento
  operativo leggendo nel codice e nel file di esempio solo i nomi, mai `.env`.

### Conflitti tra progetto e standard

Una regola del progetto può contraddire lo standard, soprattutto dopo un aggiornamento dello
standard. Lo strumento non sceglie mai da solo: ti mostra i conflitti e decidi tu.

**1. `claude-structure sync` segnala i conflitti "meccanici"** con il simbolo `?`:

| Conflitto | Esempio |
|---|---|
| Regola del progetto con lo stesso nome di una dello standard | `.claude/rules/models.md` e `standard/models.md` |
| Subagente del progetto con lo stesso nome di uno dello standard | un tuo agente con `name: Explore` |
| Impostazione dei modelli diversa dallo standard | `"model": "opusplan"` invece di `"sonnet"` |

Alla fine, se lo standard è cambiato o ci sono conflitti, ti suggerisce il controllo completo.

**2. In Claude Code, nel progetto, esegui `/conflitti-standard`.** Claude legge lo standard e
le regole del progetto e trova anche i conflitti **di contenuto** (contraddizioni,
sovrapposizioni ambigue, regole ripetute). Li mostra in una tabella e per **ognuno** ti chiede:

| Scelta | Cosa succede |
|---|---|
| **Vale il progetto** | la regola resta ed è registrata come eccezione voluta, con il motivo |
| **Vale lo standard** | la regola del progetto viene modificata o tolta |
| **Riformula** | Claude propone un nuovo testo compatibile, applicato solo dopo il tuo sì |
| **Rimanda** | nessuna modifica: il conflitto ti verrà riproposto |

Claude modifica solo i file del progetto, mai lo standard, e non fa commit. Se la soluzione
giusta è cambiare lo standard, te lo dice: va modificato il template (vedi
[capitolo 7](#7-aggiornare-lo-standard)).

**3. Le eccezioni approvate stanno in `.claude/rules/eccezioni-standard.md`** (file del progetto),
così non ti vengono richieste a ogni aggiornamento:
- Claude le legge sempre: una regola del progetto che contraddice lo standard vale **solo** se
  è registrata lì; altrimenti Claude ti segnala il conflitto invece di scegliere;
- `sync` mostra i conflitti già registrati con `=` e `(eccezione registrata)`;
- se cambia la regola dello standard a cui un'eccezione si riferisce, `/conflitti-standard`
  te la ripropone.

---

## 7. Aggiornare lo standard

La procedura completa, da seguire **ogni volta** che cambi il tuo standard.

### Passo 1 — Modifica il template

I file dello standard sono nel repository, in:

```
template/.claude/rules/standard/                 ← regole
template/.claude/agents/standard/                ← subagenti
template/.claude/skills/conflitti-standard/      ← skill per gestire i conflitti
template/.claude/skills/verifica-staging/        ← skill di verifica prima dello staging
template/.claude/skills/bilancio/                ← skill del bilancio dei risultati
```

Ogni **nuovo** file dello standard deve contenere il marcatore `claude-structure:standard`:
- in una **regola**, come prima riga (copia la prima riga di `git.md`):
  ```
  <!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->
  ```
- in un **subagente**, come commento dentro l'intestazione `---` (copia la seconda riga di
  `explore.md`): l'intestazione deve restare la prima cosa del file.

### Passo 2 — Pubblica su GitHub

Dalla cartella del repository `claude-structure`:

```bash
git add -A
git commit -m "standard: descrizione della modifica"
git push
```

### Passo 3 — Aggiorna lo strumento su ogni computer

```bash
claude-structure update
```

Scarica da GitHub l'ultima versione e sostituisce la copia del template sul computer.
**Non tocca nessun progetto.**

### Passo 4 — Aggiorna lo standard in ogni progetto

```bash
cd percorso/del/progetto
claude-structure sync
```

oppure, da qualsiasi cartella:

```bash
claude-structure sync -Path percorso/del/progetto
```

Aggiorna solo le cartelle `standard/`; `CLAUDE.md`, `context/` e gli altri file del progetto
restano come sono.

### Passo 5 — Risolvi i conflitti

- Leggi le righe che iniziano con `!` (avvisi, vedi [Risoluzione problemi](#9-risoluzione-problemi))
  e con `?` (possibili conflitti).
- Se lo standard è cambiato o ci sono conflitti, apri Claude Code nel progetto ed esegui:
  ```
  /conflitti-standard
  ```
  e decidi conflitto per conflitto (vedi [Conflitti tra progetto e standard](#conflitti-tra-progetto-e-standard)).

### Passo 6 — Fai commit nel progetto

```bash
git add .claude CLAUDE.md
git commit -m "chore: aggiorna standard claude-structure"
```

**In sintesi:** modifica → push → `claude-structure update` (una volta per computer)
→ `claude-structure sync` (in ogni progetto) → `/conflitti-standard` (se ci sono conflitti).

---

## 8. Riferimento comandi

I comandi sono uguali su tutti i sistemi.

| Comando | Cosa fa |
|---|---|
| `claude-structure` | Uguale a `init` nella cartella corrente |
| `claude-structure init` | Crea i file del progetto mancanti e riallinea lo standard. Non sovrascrive i file del progetto |
| `claude-structure init -Force` | Come `init`, ma **sovrascrive** anche i file del progetto con il template |
| `claude-structure sync` | Riallinea solo lo standard. Non tocca i file del progetto |
| `claude-structure tree` | Mostra i file del template (`[standard]` = file gestiti) |
| `claude-structure update` | Scarica da GitHub l'ultima versione dello strumento e del template |
| `claude-structure help` | Mostra l'aiuto |
| `/conflitti-standard` | **In Claude Code**, non nel terminale: mostra i conflitti tra regole del progetto e standard e ti fa decidere come gestirli |
| `/verifica-staging` | **In Claude Code**, prima del deploy in staging: controlla i requisiti di sicurezza (`.claude/context/sicurezza.md`), gli obblighi legali (`.claude/context/legale.md`), il piano di rilascio e rollback (`.claude/context/rilascio.md`) e il documento operativo (`.claude/context/operativo.md`) e scrive un rapporto |
| `/bilancio` | **In Claude Code**, dopo un rilascio importante o alla scadenza di un criterio: confronta i numeri misurati con i criteri di successo (`.claude/context/risultati.md`), scrive la voce nel registro e propone cosa decidere |

| Opzione | Vale per | Significato |
|---|---|---|
| `-Path CARTELLA` | `init`, `sync` | Usa un'altra cartella di progetto invece di quella corrente |
| `-Force` | `init` | Sovrascrive i file del progetto |

Su macOS/Linux si possono usare anche `--path` / `-p` e `--force` / `-f`.

Simboli nell'output:

| Simbolo | Significato |
|---|---|
| `+` | File creato |
| `~` | File dello standard aggiornato |
| `-` | File dello standard rimosso (non è più nel template) |
| `=` | File già presente o già aggiornato, lasciato com'è |
| `!` | Avviso: richiede un tuo controllo |
| `?` | Possibile conflitto tra progetto e standard: decidi con `/conflitti-standard` |

---

## 9. Risoluzione problemi

**`claude-structure` non è riconosciuto come comando**
- Hai aperto un **nuovo** terminale dopo l'installazione? Quelli già aperti non vedono il PATH aggiornato.
- Lo strumento è installato? Controlla che esista la cartella `%USERPROFILE%\.claude-structure`
  (Windows) o `~/.claude-structure` (macOS/Linux). Se non c'è, esegui il comando di
  [installazione](#2-installazione). `update` funziona solo dopo la prima installazione.
- macOS/Linux, in alternativa a un nuovo terminale: `source ~/.zshrc` (o il file della tua shell).

**Windows: "l'esecuzione di script è disabilitata nel sistema"**
Succede solo lanciando `install.ps1` direttamente. Usa il comando `irm … | iex` oppure
`powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1`. Il comando `claude-structure`
non ha questo problema.

**`update` non scarica le modifiche appena pubblicate**
Subito dopo un push GitHub può servire per qualche minuto la versione precedente:
aspetta e riprova.

**Ho modificato un file in `standard/` e `sync` l'ha riportato com'era**
È voluto: lo standard è gestito dallo strumento. Metti la regola in un file in
`.claude/rules/` (fuori da `standard/`), oppure, se vale per tutti i progetti,
modificala nel template e segui il [capitolo 7](#7-aggiornare-lo-standard).

**Avvisi `!` di `sync` / `init`**

| Avviso | Cosa fare |
|---|---|
| `… non fa parte dello standard: spostalo in …` | Un tuo file è finito in una cartella `standard/`: spostalo nella cartella indicata |
| `.claude/rules/git.md è della vecchia struttura` | La regola ora è in `standard/git.md`: elimina il vecchio file |
| `In .claude/settings.json mancano questi divieti dello standard` | Aggiungi le voci elencate in `permissions.deny` di `settings.json` |
| `In .claude/settings.json mancano queste impostazioni dello standard` | Aggiungi le righe elencate (es. `"model": "sonnet"`) al primo livello di `settings.json` |

**`sync` dice "non c'è la struttura Claude"**
La cartella non ha ancora `.claude/`: esegui prima `claude-structure init`.

---

## 10. Disinstallazione

- **Windows:** elimina la cartella `%USERPROFILE%\.claude-structure` e togli
  `%USERPROFILE%\.claude-structure\bin` dalla variabile PATH dell'utente
  (Impostazioni → Sistema → Informazioni → Impostazioni di sistema avanzate → Variabili d'ambiente).
- **macOS / Linux:**
  ```bash
  rm -rf ~/.claude-structure
  ```
  e togli le righe `# claude-structure` dal file di avvio della shell.

I file già creati nei progetti restano: sono normali file del progetto.

---

## 11. Per chi mantiene lo strumento

### File del repository

| File | Sistema | A cosa serve |
|---|---|---|
| `install.ps1` | Windows | Installer |
| `claude-structure.ps1` + `bin/claude-structure.cmd` | Windows | Il comando |
| `install.sh` | macOS / Linux | Installer |
| `bin/claude-structure` | macOS / Linux | Il comando (bash) |
| `template/` | tutti | La struttura copiata nei progetti (unica per tutti i sistemi) |
| `.gitattributes` | — | Fine riga corretti: CRLF per gli script Windows, LF per quelli bash |
| `TODO.md` | — | Cose da aggiungere al ciclo di un progetto, in ordine di priorità (non viene copiato nei progetti) |

### Configurazione del repository

Repository: https://github.com/EnzoRullo/claude-structure

È impostato all'inizio dei due installer: variabile `$Repo` in `install.ps1` e `REPO` in
`install.sh`. Se cambi repository, aggiorna entrambi e i comandi di installazione in questa guida.
Il repository deve essere **pubblico**, perché il download avviene senza autenticazione.

### Note tecniche

- `install.ps1` deve restare **solo ASCII e senza BOM**: con `irm | iex` un BOM iniziale
  produce un errore. `claude-structure.ps1` invece ha bisogno del BOM, perché contiene
  lettere accentate e Windows PowerShell 5.1 lo leggerebbe male.
- Gli script bash devono avere fine riga LF (garantito da `.gitattributes`).
- Le cartelle dello standard sono elencate a mano in **due** punti: `$standardDirs` in
  `claude-structure.ps1` e `STANDARD_DIRS` in `bin/claude-structure`. Una nuova skill o una
  nuova cartella dello standard va aggiunta in entrambi, oltre che nel capitolo 6.
- Una cartella **tolta** dallo standard (es. `skills/verifica-sicurezza`) deve **restare** in
  quelle liste: `sync` cancella i file vecchi solo nelle cartelle che conosce.
