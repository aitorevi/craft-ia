#!/usr/bin/env bash
# Copies the pilot sandbox outside the craft-ia repository and turns it into its own
# git repository, so AI tools do not also load craft-ia's own instructions.
#
# Usage:
#   ./pilot/setup.sh [target-folder]            phase 1: skills inside the project
#                                               (default: ~/craft-ia-pilot)
#   ./pilot/setup.sh --plugin [target-folder]   phase 2: skills from the project-scoped plugin
#                                               (default: ~/craft-ia-pilot-plugin)
#   ./pilot/setup.sh --agents-only [target]     phase 2b: skills only in .agents/skills
#                                               (default: ~/craft-ia-pilot-agents)

set -euo pipefail

pilot_dir="$(cd "$(dirname "$0")" && pwd)"
mode="project-skills"

case "${1:-}" in
  --plugin) mode="plugin"; shift ;;
  --agents-only) mode="agents-only"; shift ;;
esac

case "$mode" in
  plugin) target="${1:-$HOME/craft-ia-pilot-plugin}" ;;
  agents-only) target="${1:-$HOME/craft-ia-pilot-agents}" ;;
  *) target="${1:-$HOME/craft-ia-pilot}" ;;
esac

if [ -e "$target" ]; then
  echo "La carpeta $target ya existe. Bórrala o indica otra: ./pilot/setup.sh [--plugin | --agents-only] /otra/ruta" >&2
  exit 1
fi

mkdir -p "$target"
cp -R "$pilot_dir/sandbox"/. "$target"/

if [ "$mode" = "plugin" ]; then
  # Phase 2: the skills must come from the plugin, not from the project.
  rm -rf "$target/.agents" "$target/.claude/skills"
  cp -R "$pilot_dir/phase2"/. "$target"/
fi

if [ "$mode" = "agents-only" ]; then
  # Phase 2b: the skill exists only in .agents/skills, which Claude Code does not read.
  rm -rf "$target/.claude"
fi

cd "$target"
git init -q
git add -A
git -c user.name="craft-ia pilot" -c user.email="pilot@craft-ia.local" commit -q -m "Initial pilot state ($mode)"

case "$mode" in
  plugin) echo "Proyecto de prueba de la fase 2 (plugin activado por proyecto) listo en: $target" ;;
  agents-only) echo "Proyecto de prueba de la fase 2b (skills solo en .agents/skills) listo en: $target" ;;
  *) echo "Proyecto de prueba de la fase 1 (skills dentro del proyecto) listo en: $target" ;;
esac
echo ""
echo "Siguientes pasos:"
echo "  1. Ábrelo como proyecto en el IDE, o entra en la carpeta desde el terminal."
echo "  2. Sigue el paso a paso de pilot/README.md."
echo ""
echo "Para volver al estado inicial entre pruebas:"
echo "  cd \"$target\" && git reset --hard -q && git clean -fdq"
