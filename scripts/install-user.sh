#!/usr/bin/env bash
# Copia user-level/ a ~/.claude/ sin pisar archivos existentes (muestra diff y pregunta).
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
target="${CLAUDE_HOME:-$HOME/.claude}"
mkdir -p "$target"
src="$root/user-level/CLAUDE.md"; out="$target/CLAUDE.md"
if [ -e "$out" ]; then
  if cmp -s "$src" "$out"; then echo "CLAUDE.md ya está actualizado."; exit 0; fi
  diff -u "$out" "$src" || true
  if [ -t 0 ]; then
    read -r -p "¿Sobrescribir $out? [s/N] " ans
    [ "$ans" = "s" ] || { echo "Sin cambios."; exit 0; }
  else
    echo "Existe y difiere; no se sobrescribe (modo no interactivo)."; exit 0
  fi
fi
cp "$src" "$out" && echo "Instalado: $out"
