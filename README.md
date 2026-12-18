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
   - [Versioni e note di rilascio: CHANGELOG.md](#versioni-e-note-di-rilascio-changelogmd)
   - [Misurare i risultati: /bilancio](#misurare-i-risultati-bilancio)
   - [Documento operativo: chi arriva dopo](#documento-operativo-chi-arriva-dopo)
   - [Persone e accessibilità: provare con chi lo userà](#persone-e-accessibilità-provare-con-chi-lo-userà)
   - [Revisione e controlli automatici: /revisione](#revisione-e-controlli-automatici-revisione)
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
   - `CHANGELOG.md`: come si numerano le versioni (semver, data o altro) e la prima voce
     (vedi [Versioni e note di rilascio](#versioni-e-note-di-rilascio-changelogmd));
   - `.claude/context/risultati.md`: i criteri di successo decisi nell'Idea (vedi
     [Misurare i risultati](#misurare-i-risultati-bilancio));
   - `.claude/context/operativo.md`: installazione, variabili d'ambiente, servizi e costi,
     contatti e fine vita, prima del primo deploy in staging (vedi
     [Documento operativo](#documento-operativo-chi-arriva-dopo));
   - `.claude/context/utenti.md`: se c'è un'interfaccia, i percorsi chiave, il livello di
     accessibilità e le prove con persone (vedi
     [Persone e accessibilità](#persone-e-accessibilità-provare-con-chi-lo-userà));
   - `.claude/rules/code-style.md`: convenzioni di questo progetto;
   - `.githooks/pre-commit`: i comandi di test e lint da eseguire prima di ogni commit, gli
     stessi di `CLAUDE.md` (vedi [Revisione e controlli automatici](#revisione-e-controlli-automatici-revisione)).
4. **Non modificare** `.claude/rules/standard/`: è il tuo standard personale, gestito dallo
   strumento (vedi [capitolo 6](#6-standard-e-progetto-due-tipi-di-file)).
5. Attiva i controlli automatici, una volta per ogni copia del progetto (dopo `git init`,
   se il repository non c'è ancora):
   ```bash
   git config core.hooksPath .githooks
   ```
6. Fai commit della struttura nel repository del progetto. La riga `update-index` segna lo
   script come eseguibile anche per chi clona il progetto su macOS o Linux:
   ```bash
   git add CLAUDE.md .claude .githooks .gitignore .gitattributes
   git update-index --chmod=+x .githooks/pre-commit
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
- nel `.gitignore` e nel `.gitattributes` vengono aggiunte solo le righe mancanti.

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
`context/operativo.md`, `context/utenti.md`, `CHANGELOG.md` e lo script dei controlli `.githooks/pre-commit`, si
aggiungono con `claude-structure init`, che crea solo quelli mancanti e non tocca gli altri.
Le righe nuove dei file del progetto che hai già (es. il rimando a `risultati.md` in
`context/project.md`) non arrivano: aggiungile a mano se ti servono. Se il progetto ha già un
changelog con un altro nome (es. `HISTORY.md`), `init` crea comunque `CHANGELOG.md`:
cancellalo, Claude segue quello che c'era.

---

## 5. La struttura creata

```
progetto/
├── CLAUDE.md                     # Informazioni del progetto: Claude lo carica a ogni sessione
├── CHANGELOG.md                  # Versioni e cosa cambia in ognuna (tuo)
├── .gitignore                    # + .claude/settings.local.json, CLAUDE.local.md
├── .gitattributes                # + .githooks/* con fine riga LF
├── .githooks/
│   └── pre-commit                # Controlli automatici (test, lint) prima di ogni commit (tuo)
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
    │       ├── revisione.md      #     /revisione prima del commit, script dei controlli allineato
    │       ├── rilascio.md       #     modifiche ai dati reversibili, deploy e rollback all'utente
    │       ├── risultati.md      #     criteri di successo nei piani, quando proporre /bilancio
    │       ├── sicurezza.md      #     requisiti di sicurezza nei piani + principi universali
    │       ├── utenti.md         #     controlli di base di accessibilità, prove con persone proposte
    │       ├── versioni.md       #     voce del changelog con il commit, numero e tag al rilascio
    │       └── workflow.md       #     come lavorare, dove stanno le informazioni
    ├── context/                  # Documentazione per Claude (letta quando serve)
    │   ├── project.md            #   cos'è il progetto, stack, glossario (importato in CLAUDE.md)
    │   ├── architecture.md       #   componenti e flussi
    │   ├── sicurezza.md          #   requisiti di sicurezza del progetto (dalla progettazione)
    │   ├── legale.md             #   ambiti e obblighi legali e privacy (dalla progettazione)
    │   ├── rilascio.md           #   rilascio, backup e rollback (piano B del deploy)
    │   ├── risultati.md          #   criteri di successo e registro dei bilanci
    │   ├── operativo.md          #   installazione, variabili, servizi e costi, contatti, fine vita
    │   ├── utenti.md             #   percorsi chiave, accessibilità, registro delle prove con persone
    │   └── decisions/            #   decisioni architetturali (ADR), una per file
    │       └── 0000-template.md
    ├── plans/                    # Piani di lavoro e note tra una sessione e l'altra
    ├── skills/                   # Skill del progetto: una cartella per skill con SKILL.md
    │   ├── bilancio/             #   STANDARD: skill /bilancio (gestita da claude-structure)
    │   ├── conflitti-standard/   #   STANDARD: skill /conflitti-standard (gestita da claude-structure)
    │   ├── revisione/            #   STANDARD: skill /revisione (gestita da claude-structure)
    │   └── verifica-staging/     #   STANDARD: skill /verifica-staging (gestita da claude-structure)
    │       ├── SKILL.md          #     coordina i controlli e scrive un solo rapporto
    │       ├── sicurezza.md      #     procedura di verifica della sicurezza
    │       ├── legale.md         #     procedura di verifica legale e privacy
    │       ├── rilascio.md       #     procedura di verifica di rilascio, rollback e versioni
    │       ├── operativo.md      #     procedura di verifica del documento operativo
    │       └── utenti.md         #     procedura di verifica di persone e accessibilità
    └── agents/                   # Subagenti: un file .md per agente
        └── standard/             #   STANDARD PERSONALE, gestito da claude-structure
            ├── explore.md        #     subagente Explore su Haiku: ricerche economiche
            └── revisore.md       #     subagente revisore su Sonnet: secondo controllo prima del commit
```

| Cartella / file | Chi lo legge | Quando |
|---|---|---|
| `CLAUDE.md` | Claude Code | Sempre, all'avvio |
| `.claude/rules/**/*.md` (compreso `standard/`) | Claude Code | Sempre, all'avvio |
| `.claude/context/project.md` | Claude Code | Sempre (importato con `@` da `CLAUDE.md`) |
| `.claude/context/*`, `plans/` | Claude | Quando serve, come indicato nello standard |
| `.claude/settings.json` | Claude Code | Impostazioni e permessi del progetto |
| `.claude/skills/`, `agents/**` (compreso `standard/`) | Claude Code | Skill e subagenti richiamabili |
| `.githooks/pre-commit` | git | Prima di ogni commit, se attivato con `core.hooksPath` |

Regola pratica: ciò che viene caricato sempre (`CLAUDE.md`, `rules/`) va tenuto **breve**;
i dettagli vanno in `context/`, che Claude apre solo quando servono.

### Uso dei modelli: ragionamento al modello avanzato, lavoro leggero a quelli economici

Ogni progetto è configurato per spendere i token del modello costoso solo dove servono:

| Lavoro | Modello | Dove è configurato |
|---|---|---|
| Lavoro normale (scrivere e modificare codice) | **Sonnet** | `"model": "sonnet"` in `.claude/settings.json` |
| Ragionamenti difficili (architettura, bug complessi, decisioni) | **Opus** come advisor | `"advisorModel": "opus"` in `.claude/settings.json` |
| Ricerche e letture nel codice | **Haiku** | subagente `.claude/agents/standard/explore.md` |
| Revisione prima del commit | **Sonnet** | subagente `.claude/agents/standard/revisore.md` |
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
| Dove | `.claude/rules/standard/`, `.claude/agents/standard/`, `.claude/skills/conflitti-standard/`, `.claude/skills/verifica-staging/`, `.claude/skills/bilancio/`, `.claude/skills/revisione/` | tutto il resto (`CLAUDE.md`, `context/`, `rules/*.md`, `settings.json`, ...) |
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

### Versioni e note di rilascio: CHANGELOG.md

Ogni versione ha un numero e dice cosa cambia, per chi usa il progetto. Serve anche al
rollback: si sa a quale versione tornare e cosa si perde.

| Dove | Tipo | Cosa fa |
|---|---|---|
| `CHANGELOG.md` | progetto | **Numerazione** scelta da te (semver `1.4.2` proposto, oppure la data `2026.12.18` per un sito senza versioni pubbliche) e formato del tag git; sezione **Non rilasciato** in cima, poi una sezione per versione con data e i gruppi Aggiunto, Cambiato, Corretto, Rimosso, Sicurezza. Formato [Keep a Changelog](https://keepachangelog.com/it-IT/1.1.0/) |
| `.claude/rules/standard/versioni.md` | standard | Con il messaggio di commit Claude propone anche la **voce del changelog** (la scrive solo con il tuo sì, così entra nello stesso commit), o "nessuna voce" con il motivo. Al rilascio propone il numero, sposta le voci, aggiorna il numero nei file del progetto (es. `package.json`) e ti dà il comando del tag, che lanci tu. Le versioni già rilasciate non si riscrivono. Un changelog che il progetto aveva già si segue così com'è |
| `/verifica-staging` | standard | Nella procedura di rilascio controlla che la numerazione sia scelta, che "Non rilasciato" copra le modifiche dall'ultima versione, che `rilascio.md` dica a quale versione si torna (e che il tag ci sia) e che il numero nei file coincida |

**Come si usa:** all'inizio scegli la numerazione in `CHANGELOG.md`. A ogni commit accetta o
correggi la voce proposta. Quando rilasci, chiedi a Claude di preparare la versione: numero,
voci spostate e comando del tag. In `rilascio.md`, "Come si torna indietro" indica la
versione a cui tornare.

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

### Persone e accessibilità: provare con chi lo userà

I test dicono se il codice funziona, non se le persone riescono a usarlo. Se il progetto ha
un'interfaccia, un file raccoglie i percorsi che le persone devono riuscire a completare, il
livello di accessibilità scelto e le prove fatte con persone vere.

| Dove | Tipo | Cosa fa |
|---|---|---|
| `.claude/context/utenti.md` | progetto | **C'è un'interfaccia?** (se no, il resto non si compila), **a chi è rivolto** (anche chi usa lettore di schermo, sola tastiera, testo ingrandito), **percorsi chiave** con passi, criterio di riuscita e data dell'ultima prova, **livello di accessibilità** (es. WCAG 2.2 AA) collegato all'ambito "Accessibilità" di `legale.md`, strumenti automatici, **registro delle prove con persone** senza dati personali dei partecipanti, storico |
| `.claude/rules/standard/utenti.md` | standard | Quando Claude scrive o cambia l'interfaccia fa i controlli di base (tastiera e focus visibile, testi alternativi, etichette, contrasto, informazioni non affidate solo al colore, messaggi d'errore, struttura, ingrandimento); un percorso chiave nuovo o cambiato molto va nel file e Claude propone una nuova prova; sezione **Persone e accessibilità** nei piani solo quando serve. Claude non inventa risultati di prove e non contatta persone |
| `/verifica-staging` | standard | Prima dello staging controlla anche i percorsi: provati con persone dopo l'ultima modifica importante, problemi trovati con una decisione; cerca nel codice i problemi evidenti di accessibilità ed esegue gli strumenti automatici già presenti |

**Come si usa:** compila `.claude/context/utenti.md` all'inizio dello sviluppo (i percorsi
vengono dal progetto). Prima del lancio fai provare ogni percorso chiave a **5 persone** del
pubblico previsto, una alla volta, con un compito e senza aiutarle: annota cosa non è andato
e cosa decidi. Se puoi, includi almeno una persona che usa un lettore di schermo o la sola
tastiera. Claude può prepararti i compiti e la scheda per annotare, e registra i risultati
che gli comunichi. Gli strumenti automatici (es. axe, pa11y) trovano solo una parte dei
problemi: aiutano, ma non sostituiscono le prove.

### Revisione e controlli automatici: /revisione

Chi scrive una modifica non è la persona giusta per giudicarla da solo. Prima del commit le
modifiche passano da due controlli, senza dipendere da GitHub o da altri servizi.

| Dove | Tipo | Cosa fa |
|---|---|---|
| `.githooks/pre-commit` | progetto | Script che git esegue **prima di ogni commit**, anche da VS Code o da altri programmi, su Windows (Git Bash), macOS e Linux. Contiene i comandi di test e lint, gli stessi di `CLAUDE.md`. Se un controllo fallisce, il commit non viene registrato e le modifiche restano dove sono. Finché i comandi sono `TODO` avvisa e lascia passare |
| `.claude/agents/standard/revisore.md` | standard | Subagente su Sonnet che rilegge le modifiche **senza conoscere la conversazione** in cui sono nate. Guarda correttezza, test delle parti nuove, stile, regole, segreti nel diff e requisiti toccati (sicurezza, legale, rilascio, operativo, accessibilità). Non modifica nulla |
| `.claude/skills/revisione/` | standard | `/revisione`: esegue lo script dei controlli, passa le modifiche al revisore e scrive in chat un esito breve per voce (✓ / ✗ / ?), con file e riga dei problemi. Non corregge da sola: chiede prima |
| `.claude/rules/standard/revisione.md` | standard | Claude propone `/revisione` prima del messaggio di commit e scrive se le modifiche sono state riviste; tiene i comandi dello script allineati a `CLAUDE.md`; non toglie mai un controllo per far passare un commit e non usa né propone `--no-verify` |

**Come si usa:**
1. Compila i comandi in `.githooks/pre-commit`, una riga per controllo, per esempio
   `esegui "Test" "npm test"`. Per provarlo senza fare commit: `sh .githooks/pre-commit`.
2. Attivalo una volta per ogni copia del progetto: `git config core.hooksPath .githooks`.
   `init` te lo ricorda finché non lo fai.
3. Per chi clona il progetto su macOS o Linux, lo script deve essere segnato come eseguibile
   nel repository: `git update-index --chmod=+x .githooks/pre-commit`, una volta, prima del
   commit che lo aggiunge.
4. A fine lavoro, in Claude Code: `/revisione`. L'esito è *pronta per il commit*, *da
   chiarire* (ci sono **?**) o *da correggere* (ci sono **✗**).

- Lo script controlla i file come sono nella cartella, comprese le modifiche non ancora
  aggiunte al commit.
- È un promemoria, non un blocco assoluto: chi fa il commit può saltarlo (`--no-verify`, o
  l'opzione di VS Code `git.allowNoVerifyCommit`, spenta di default). Un blocco che non si
  può saltare richiede un server (es. GitHub Actions).
- `/revisione` non è `/verifica-staging`: rivede **una modifica** prima del commit; se tocca
  sicurezza, legale, rilascio, operativo o accessibilità lo segnala e rimanda alla verifica completa prima
  dello staging.

### Prima dello staging: /verifica-staging

Un solo comando, in Claude Code, prima di ogni deploy in staging. Esegue cinque procedure, che
stanno accanto alla skill (`sicurezza.md`, `legale.md`, `rilascio.md`, `operativo.md` e
`utenti.md`), e
scrive **un solo rapporto**:
`.claude/plans/verifica-staging-AAAA-MM-GG.md`. Un secondo rapporto nello stesso giorno non
sovrascrive il primo: prende il suffisso `-2`, `-3`, ...

- **Controlla e non corregge nulla.** Non esegue deploy, backup né ripristini, non crea tag e non scrive nel changelog. Scrive solo il rapporto e le segnalazioni in "Rischi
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
  1 voce; accessibilità: 1 voce), 3 ?". Un controllo che non si può eseguire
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
- **Persone e accessibilità solo se c'è un'interfaccia.** Ogni percorso chiave deve avere
  una prova con persone registrata dopo l'ultima modifica importante; il codice
  dell'interfaccia viene cercato per i problemi evidenti (immagini senza testo alternativo,
  campi senza etichetta, focus nascosto, ...). Gli strumenti automatici si eseguono solo se
  sono già nel progetto.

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
| `/verifica-staging` | **In Claude Code**, prima del deploy in staging: controlla i requisiti di sicurezza (`.claude/context/sicurezza.md`), gli obblighi legali (`.claude/context/legale.md`), il piano di rilascio e rollback (`.claude/context/rilascio.md`) con le versioni (`CHANGELOG.md`), il documento operativo (`.claude/context/operativo.md`) e persone e accessibilità (`.claude/context/utenti.md`) e scrive un rapporto |
| `/revisione` | **In Claude Code**, a fine lavoro prima del commit: esegue i controlli automatici (`.githooks/pre-commit`), fa rileggere le modifiche al subagente revisore e scrive un esito breve in chat |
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

**Il commit viene bloccato dai controlli automatici**
È lo script `.githooks/pre-commit`: le righe `[XX]` dicono quale controllo è fallito. In VS
Code il messaggio completo si vede con **Mostra output comandi** ("Show Command Output").
Correggi e riprova, oppure chiedi a Claude di leggere l'errore o esegui `/revisione`.
- *programma "…" non trovato*: se l'hai installato da poco, riavvia VS Code o il terminale,
  che non vedono ancora il PATH aggiornato.
- *`[--]` … non ancora compilato*: il controllo è saltato; compila il comando nello script.

**I controlli automatici non partono**
- Lo script non è attivo: `git config --get core.hooksPath` deve rispondere `.githooks`.
  Se non risponde, esegui `git config core.hooksPath .githooks`.
- macOS/Linux, avviso *hook … was ignored because it's not set as executable*:
  `chmod +x .githooks/pre-commit` e, perché valga per tutti,
  `git update-index --chmod=+x .githooks/pre-commit` seguito da un commit.
- Errori strani come `$'\r': command not found`: lo script ha fine riga Windows (CRLF).
  `init` aggiunge al `.gitattributes` la riga `.githooks/* text eol=lf`; se il file era già
  stato scaricato con CRLF, salvalo con fine riga LF.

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
| `.gitattributes` | — | Fine riga corretti: CRLF per gli script Windows, LF per quelli bash e per `template/.githooks/` |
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
- Gli script bash devono avere fine riga LF (garantito da `.gitattributes`), compreso
  `template/.githooks/pre-commit`, che git esegue con `sh` anche su Windows.
- Le cartelle dello standard sono elencate a mano in **due** punti: `$standardDirs` in
  `claude-structure.ps1` e `STANDARD_DIRS` in `bin/claude-structure`. Una nuova skill o una
  nuova cartella dello standard va aggiunta in entrambi, oltre che nel capitolo 6.
- Una cartella **tolta** dallo standard (es. `skills/verifica-sicurezza`) deve **restare** in
  quelle liste: `sync` cancella i file vecchi solo nelle cartelle che conosce.
