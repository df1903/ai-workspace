#!/usr/bin/env bash
# Inicializa el proyecto ACTUAL con la plantilla, sin tener ai-workspace en el PC.
# Uso (desde la carpeta del proyecto):
#   curl -fsSL https://raw.githubusercontent.com/df1903/ai-workspace/main/scripts/bootstrap.sh | bash -s -- --profile lite|full
# Variables opcionales: AIW_REPO (URL del repo), AIW_REF (rama/tag, por defecto main).
set -euo pipefail
repo="${AIW_REPO:-https://github.com/df1903/ai-workspace.git}"
ref="${AIW_REF:-main}"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
git clone --quiet --depth 1 --branch "$ref" "$repo" "$tmp/aiw"
bash "$tmp/aiw/scripts/init-project.sh" "$PWD" "$@"
echo "Listo. Siguiente: rellena los <placeholders> de AGENTS.md y .context/."
