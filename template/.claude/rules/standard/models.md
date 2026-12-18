<!-- claude-structure:standard | gestito da claude-structure, non modificarlo: si aggiorna con "claude-structure sync" -->

# Uso dei modelli: il ragionamento al modello avanzato, il lavoro leggero a quelli economici

Il progetto è configurato così (`.claude/settings.json`):
- **modello principale: Sonnet**, per il lavoro normale (scrivere e modificare codice);
- **advisor: Opus**, da consultare per i ragionamenti difficili;
- **subagente `Explore`: Haiku**, per le ricerche nel codice;
- **subagente `revisore`: Sonnet**, per la revisione prima del commit (vedi
  `standard/revisione.md`).

## Regole
- **Ricerche ed esplorazione → subagente `Explore` (Haiku).** Trovare file, capire dove si trova
  o come funziona qualcosa, leggere molti file: delegalo a `Explore` invece di leggere tutto
  nel contesto principale. Usa le sue conclusioni, non rileggere gli stessi file.
- **Ragionamenti difficili → advisor (Opus).** Scelte di architettura, bug di cui non è chiara
  la causa, decisioni con compromessi, piani di modifiche estese: consulta l'advisor prima
  di procedere.
- **Lavoro meccanico → modello economico.** Modifiche ripetitive e ben definite su molti file
  (stessa sostituzione, boilerplate, aggiornamenti uguali) si possono delegare a un subagente
  con `model: haiku` o `sonnet`, mai a un modello più costoso di quello principale.
- **Contesto leggero.** Non leggere file grandi per intero se basta una parte; non ripetere
  ricerche già fatte. Ogni token letto nel contesto principale costa al prezzo del modello
  principale.
- **Lavori grossi.** Per una modifica ampia, proponi all'utente di pianificarla prima in plan
  mode con il modello `opusplan` (Opus pianifica, Sonnet esegue).
- Se noti che la sessione usa un modello avanzato per lavoro leggero, o che l'advisor non è
  attivo, dillo all'utente in una riga.
