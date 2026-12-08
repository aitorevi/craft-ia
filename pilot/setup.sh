#!/usr/bin/env bash
# Copies the pilot sandbox outside the craft-ia repository and turns it into its own
# git repository, so AI tools do not also load craft-ia's own instructions.
#
# Usage: ./pilot/setup.sh [target-folder]   (default: ~/craft-ia-pilot)

set -euo pipefail

target="${1:-$HOME/craft-ia-pilot}"
source_dir="$(cd "$(dirname "$0")/sandbox" && pwd)"

if [ -e "$target" ]; then
  echo "La carpeta $target ya existe. Bórrala o indica otra: ./pilot/setup.sh /otra/ruta" >&2
  exit 1
fi

mkdir -p "$target"
cp -R "$source_dir"/. "$target"/

cd "$target"
git init -q
git add -A
git -c user.name="craft-ia pilot" -c user.email="pilot@craft-ia.local" commit -q -m "Initial pilot state"

echo "Proyecto de prueba listo en: $target"
echo ""
echo "Siguientes pasos:"
echo "  1. Ábrelo como proyecto en el IDE, o entra en la carpeta desde el terminal."
echo "  2. Sigue el paso a paso de pilot/README.md."
echo ""
echo "Para volver al estado inicial entre pruebas:"
echo "  cd \"$target\" && git reset --hard -q && git clean -fdq"
