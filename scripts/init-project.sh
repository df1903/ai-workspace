#!/usr/bin/env bash
# Uso: init-project.sh <destino> [--profile lite|full]
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
dest=""; profile="lite"
while [ $# -gt 0 ]; do
  case "$1" in
    --profile) profile="${2:-}"; shift 2 ;;
    -*) echo "Opción desconocida: $1" >&2; exit 1 ;;
    *) dest="$1"; shift ;;
  esac
done
[ -n "$dest" ] || { echo "Uso: $0 <destino> [--profile lite|full]" >&2; exit 1; }
case "$profile" in lite|full) ;; *) echo "Perfil inválido: $profile" >&2; exit 1 ;; esac

mkdir -p "$dest"
while read -r tag path; do
  path="${path%$''}"
  case "$tag" in ''|\#*) continue ;; esac
  [ "$tag" = "F" ] && [ "$profile" = "lite" ] && continue
  src="$root/project-template/$path"; out="$dest/$path"
  mkdir -p "$(dirname "$out")"
  if [ -e "$out" ]; then
    if [ -t 0 ]; then
      read -r -p "$path existe. ¿Sobrescribir? [s/N] " ans
      [ "$ans" = "s" ] || { echo "omitido: $path"; continue; }
    else
      echo "omitido (existe): $path"; continue
    fi
  fi
  cp "$src" "$out"
done < "$root/scripts/profiles.txt"

[ -f "$dest/.claude/hooks/protect-secrets.sh" ] && chmod +x "$dest/.claude/hooks/protect-secrets.sh"

# Merge .gitignore sin duplicar líneas
touch "$dest/.gitignore"
while IFS= read -r line || [ -n "$line" ]; do
  [ -z "$line" ] && continue
  grep -qxF -- "$line" "$dest/.gitignore" || printf '%s\n' "$line" >> "$dest/.gitignore"
done < <(tr -d "" < "$root/project-template/.gitignore.snippet")
echo "Proyecto inicializado en $dest (perfil $profile). Requiere jq para el hook."
