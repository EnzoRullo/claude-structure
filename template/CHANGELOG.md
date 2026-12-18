# Changelog

Cosa cambia in ogni versione di questo progetto, scritto per chi lo usa (non per chi lo
sviluppa). Serve anche per il rollback: dice a quale versione si torna e cosa si perde
(vedi `.claude/context/rilascio.md`). Formato ispirato a
[Keep a Changelog](https://keepachangelog.com/it-IT/1.1.0/).

## Come si numerano le versioni
- **Numerazione:** TODO (scrivi qui una delle tre: semver, data o la tua regola in una riga)
- **Tag git:** `v` + numero (es. `v1.4.2`), oppure TODO

Le tre numerazioni possibili:
- semver `MAGGIORE.MINORE.CORREZIONE` (es. 1.4.2): MAGGIORE quando chi usa il progetto
  deve cambiare qualcosa (funzione tolta, dati o interfaccia incompatibili), MINORE per una
  funzione nuova, CORREZIONE per errori corretti; si parte da 0.1.0 e la 1.0.0 è la prima
  versione considerata stabile;
- data `AAAA.MM.GG` (es. 2026.12.18), per progetti senza versioni pubbliche (es. un sito);
  due rilasci nello stesso giorno: `AAAA.MM.GG.2`;
- altro: una regola tua, scritta nella riga Numerazione.

## Gruppi delle voci
Ogni versione usa solo i gruppi che servono, in quest'ordine: **Aggiunto** (funzioni
nuove), **Cambiato** (funzioni esistenti che si comportano diversamente), **Corretto**
(errori), **Rimosso** (funzioni tolte), **Sicurezza** (problemi di sicurezza risolti, senza
dettagli che aiutino ad attaccare chi non ha ancora aggiornato).

Una voce dice cosa cambia per chi usa il progetto, in una riga (es. "Si può scaricare la
fattura in PDF dalla pagina Ordini"). Se chi aggiorna deve fare qualcosa (una
configurazione, una migrazione, un'abitudine da cambiare), la voce lo dice.

## [Non rilasciato]

## [0.1.0] - TODO (AAAA-MM-GG)
### Aggiunto
- TODO (prima versione: cosa fa)
