#!/usr/bin/env bash
# Usage: ./install.sh <target-project-dir>   install into one project
#        ./install.sh --global               install skills, agents and commands into ~/.claude
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"

copy_dir() { mkdir -p "$2"; cp -R "$1/." "$2/"; }

if [[ "${1:-}" == "--global" ]]; then
  for d in skills agents commands; do copy_dir "$SRC/$d" "$HOME/.claude/$d"; done
  echo "Installed globally into $HOME/.claude"
  exit 0
fi

T="${1:?usage: ./install.sh <target-project-dir> | --global}"
[[ -d "$T" ]] || { echo "No such directory: $T" >&2; exit 1; }

copy_dir "$SRC/skills"   "$T/.claude/skills"
copy_dir "$SRC/agents"   "$T/.claude/agents"
copy_dir "$SRC/commands" "$T/.claude/commands"
copy_dir "$SRC/commands" "$T/.cursor/commands"
mkdir -p "$T/.claude/hooks"
cp "$SRC/hooks/guard.sh" "$T/.claude/hooks/guard.sh"
chmod +x "$T/.claude/hooks/guard.sh"

for f in AGENTS.md CLAUDE.md; do
  if [[ -e "$T/$f" ]]; then echo "Kept existing $f"; else cp "$SRC/templates/$f" "$T/$f"; echo "Created $f"; fi
done

if [[ -e "$T/.claude/settings.json" ]]; then
  echo "NOTE: merge hooks/settings.example.json into $T/.claude/settings.json to enable guard.sh"
else
  cp "$SRC/hooks/settings.example.json" "$T/.claude/settings.json"
  echo "Created .claude/settings.json with the guard hook"
fi
echo "Done. Now fill in AGENTS.md for this project."
