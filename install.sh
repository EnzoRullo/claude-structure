#!/usr/bin/env bash
# claude-structure - installer per macOS e Linux
#
# Installazione / aggiornamento da GitHub (nessun git clone necessario):
#   curl -fsSL https://raw.githubusercontent.com/EnzoRullo/claude-structure/main/install.sh | bash
#
# Installazione da una copia locale della cartella:
#   bash install.sh
#
# Cosa fa:
#   - scarica l'archivio del repository (ramo main) e lo estrae
#   - copia lo strumento in ~/.claude-structure
#   - aggiunge ~/.claude-structure/bin al PATH nel file di avvio della shell

set -euo pipefail

# ======= CONFIGURAZIONE: repository GitHub =======
REPO="EnzoRullo/claude-structure"
BRANCH="main"
# =================================================

TMP_DIR=""
PATH_CHANGED=0

if [ -t 1 ]; then
  C_INFO=$'\033[36m'; C_OK=$'\033[32m'; C_WARN=$'\033[33m'; C_ERR=$'\033[31m'; C_END=$'\033[0m'
else
  C_INFO=""; C_OK=""; C_WARN=""; C_ERR=""; C_END=""
fi
info() { printf '%s%s%s\n' "$C_INFO" "$*" "$C_END"; }
ok()   { printf '%s%s%s\n' "$C_OK" "$*" "$C_END"; }
warn() { printf '%s%s%s\n' "$C_WARN" "$*" "$C_END"; }
fail() { printf '%sErrore: %s%s\n' "$C_ERR" "$*" "$C_END" >&2; exit 1; }

cleanup() { if [ -n "$TMP_DIR" ]; then rm -rf "$TMP_DIR"; fi; }
trap cleanup EXIT

# Aggiunge una riga a un file di avvio della shell, una sola volta
add_to_rc() {
  local file="$1" text="$2"
  if [ -f "$file" ] && grep -qF '.claude-structure/bin' "$file"; then
    return 0
  fi
  mkdir -p "$(dirname "$file")"
  printf '\n# claude-structure\n%s\n' "$text" >> "$file"
  ok "Aggiunto al PATH in $file"
  PATH_CHANGED=1
}

main() {
  REPO="${CLAUDE_STRUCTURE_REPO:-$REPO}"
  BRANCH="${CLAUDE_STRUCTURE_BRANCH:-$BRANCH}"
  local dest="$HOME/.claude-structure"
  local src="" here=""

  # 1. Trova i file sorgente: copia locale oppure archivio da GitHub
  if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
    here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  fi

  if [ -n "$here" ] && [ -d "$here/template" ] && [ -z "${CLAUDE_STRUCTURE_TARBALL:-}" ]; then
    src="$here"
    info "Installo claude-structure dalla cartella locale $src"
  else
    TMP_DIR="$(mktemp -d 2>/dev/null || mktemp -d -t claude-structure)"
    local archive="$TMP_DIR/repo.tar.gz"

    if [ -n "${CLAUDE_STRUCTURE_TARBALL:-}" ]; then
      info "Installo claude-structure da $CLAUDE_STRUCTURE_TARBALL"
      cp "$CLAUDE_STRUCTURE_TARBALL" "$archive"
    else
      local url="https://github.com/$REPO/archive/refs/heads/$BRANCH.tar.gz"
      info "Scarico $url"
      if command -v curl >/dev/null 2>&1; then
        curl -fsSL "$url" -o "$archive"
      elif command -v wget >/dev/null 2>&1; then
        wget -qO "$archive" "$url"
      else
        fail "serve curl o wget per scaricare claude-structure."
      fi
    fi

    mkdir -p "$TMP_DIR/x"
    tar -xzf "$archive" -C "$TMP_DIR/x"
    # L'archivio di GitHub contiene una sola cartella: <repo>-<branch>
    src="$(find "$TMP_DIR/x" -mindepth 1 -maxdepth 1 -type d | head -n 1)"
    if [ -z "$src" ] || [ ! -d "$src/template" ]; then
      fail "l'archivio scaricato non contiene la cartella 'template'."
    fi
  fi

  # 2. Copia pulita in ~/.claude-structure
  mkdir -p "$dest"
  rm -rf "$dest/template" "$dest/bin"
  cp -R "$src/template" "$dest/template"
  cp -R "$src/bin" "$dest/bin"
  local f
  for f in install.sh install.ps1 claude-structure.ps1 README.md; do
    if [ -f "$src/$f" ]; then cp "$src/$f" "$dest/$f"; fi
  done
  chmod +x "$dest/bin/claude-structure"
  # Ricorda il repository, per "claude-structure update"
  printf '%s\n%s\n' "$REPO" "$BRANCH" > "$dest/repo.txt"

  # 3. PATH: file di avvio della shell dell'utente
  local export_line='export PATH="$HOME/.claude-structure/bin:$PATH"'
  case "${SHELL:-}" in
    */zsh)
      add_to_rc "$HOME/.zshrc" "$export_line" ;;
    */bash)
      add_to_rc "$HOME/.bashrc" "$export_line"
      if [ "$(uname -s)" = "Darwin" ]; then add_to_rc "$HOME/.bash_profile" "$export_line"; fi ;;
    */fish)
      add_to_rc "$HOME/.config/fish/config.fish" 'fish_add_path $HOME/.claude-structure/bin' ;;
    *)
      add_to_rc "$HOME/.profile" "$export_line" ;;
  esac

  echo ""
  ok "claude-structure installato in $dest"
  if [ "$PATH_CHANGED" -eq 1 ]; then
    warn "Apri un nuovo terminale (oppure esegui: export PATH=\"\$HOME/.claude-structure/bin:\$PATH\")."
  fi
  info "Uso: vai nella cartella di un progetto ed esegui  claude-structure"
}

main "$@"
