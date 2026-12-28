#!/usr/bin/env bash
# Installation du skill « Exigence Absolue — Qualité, Puissance et Victoire ».
# Usage : ./install.sh [--cursor] [--claude] [--codex] [--all] [--dir <chemin>] [--help]

set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="$(pwd)"
DO_CURSOR=0
DO_CLAUDE=0
DO_CODEX=0
ANY=0

SKILL_NAME="exigence-absolue"
MARK_BEGIN="<!-- BEGIN exigence-absolue -->"
MARK_END="<!-- END exigence-absolue -->"

usage() {
  cat <<'EOF'
Exigence Absolue — installation

Usage :
  ./install.sh [options]

Options :
  --cursor        Installe la règle dans <projet>/.cursor/rules/ et le skill dans <projet>/.cursor/skills/exigence-absolue/
  --claude        Installe le skill dans <projet>/.claude/skills/exigence-absolue/ et ajoute la charte à <projet>/CLAUDE.md
  --codex         Ajoute la charte à <projet>/AGENTS.md (lu par Codex et d'autres agents)
  --all           Équivaut à --cursor --claude --codex
  --dir <chemin>  Projet cible (par défaut : le dossier courant). Créé s'il n'existe pas.
  -h, --help      Affiche cette aide

Sans option de cible, --all est appliqué.
Un fichier CLAUDE.md ou AGENTS.md existant n'est jamais écrasé : la charte est ajoutée à la suite, une seule fois.
EOF
}

die() { echo "Erreur : $*" >&2; exit 1; }

while [ $# -gt 0 ]; do
  case "$1" in
    --cursor) DO_CURSOR=1; ANY=1 ;;
    --claude) DO_CLAUDE=1; ANY=1 ;;
    --codex)  DO_CODEX=1;  ANY=1 ;;
    --all)    DO_CURSOR=1; DO_CLAUDE=1; DO_CODEX=1; ANY=1 ;;
    --dir)
      shift
      [ $# -gt 0 ] || die "--dir attend un chemin."
      TARGET="$1"
      ;;
    --dir=*) TARGET="${1#--dir=}" ;;
    -h|--help) usage; exit 0 ;;
    *) usage >&2; die "option inconnue : $1" ;;
  esac
  shift
done

if [ "$ANY" -eq 0 ]; then
  DO_CURSOR=1; DO_CLAUDE=1; DO_CODEX=1
fi

[ -f "$SRC/skills/$SKILL_NAME/SKILL.md" ] || die "SKILL.md introuvable dans $SRC/skills/$SKILL_NAME/"

mkdir -p "$TARGET"
TARGET="$(cd "$TARGET" && pwd)"

# Copie le skill complet (SKILL.md + références) dans un dossier.
copy_skill() {
  local dest="$1"
  mkdir -p "$dest"
  cp "$SRC/skills/$SKILL_NAME/SKILL.md" "$dest/SKILL.md"
  if [ -d "$SRC/references" ]; then
    rm -rf "$dest/references"
    cp -r "$SRC/references" "$dest/references"
  fi
  echo "  ✓ skill installé : $dest"
}

# Ajoute un bloc balisé à un fichier, sans écraser l'existant et sans doublon.
append_block() {
  local file="$1" content="$2"
  if [ -f "$file" ] && grep -qF "$MARK_BEGIN" "$file"; then
    echo "  • déjà présent, rien à ajouter : $file"
    return
  fi
  if [ -f "$file" ] && [ -s "$file" ]; then
    printf '\n\n' >> "$file"
    echo "  ✓ charte ajoutée à la suite : $file"
  else
    echo "  ✓ fichier créé : $file"
  fi
  {
    echo "$MARK_BEGIN"
    cat "$content"
    echo "$MARK_END"
  } >> "$file"
}

echo "Installation de « Exigence Absolue » dans : $TARGET"

if [ "$DO_CURSOR" -eq 1 ]; then
  echo "Cursor :"
  mkdir -p "$TARGET/.cursor/rules"
  cp "$SRC/templates/exigence-absolue.mdc" "$TARGET/.cursor/rules/exigence-absolue.mdc"
  echo "  ✓ règle installée : $TARGET/.cursor/rules/exigence-absolue.mdc"
  copy_skill "$TARGET/.cursor/skills/$SKILL_NAME"
fi

if [ "$DO_CLAUDE" -eq 1 ]; then
  echo "Claude Code :"
  copy_skill "$TARGET/.claude/skills/$SKILL_NAME"
  append_block "$TARGET/CLAUDE.md" "$SRC/templates/CLAUDE.md"
fi

if [ "$DO_CODEX" -eq 1 ]; then
  echo "Codex / agents (AGENTS.md) :"
  append_block "$TARGET/AGENTS.md" "$SRC/templates/CLAUDE.md"
fi

echo "Terminé. La charte Exigence Absolue est en place."
