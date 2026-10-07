#!/usr/bin/env bash
# Valida el repo contra la sección 8 del diseño. Sale con código != 0 si algo falla.
root="$(cd "$(dirname "$0")/.." && pwd)"; cd "$root"
pt=project-template; fail=0
ok(){ echo "ok   $1"; }
bad(){ echo "FAIL $1"; fail=1; }

# 1. archivos listados existen y no sobra ninguno
while read -r tag path; do
  case "$tag" in ''|\#*) continue ;; esac
  [ -f "$pt/$path" ] || bad "falta $pt/$path"
done < scripts/profiles.txt
extra=$(cd "$pt" && find . -type f | sed 's|^\./||' | grep -vxF .gitignore.snippet | while read -r f; do grep -qE "^[LF] $f$" "$root/scripts/profiles.txt" || echo "$f"; done)
[ -z "$extra" ] && ok "sin archivos sobrantes" || bad "sobran: $extra"
lite=$(grep -E '^L ' scripts/profiles.txt | grep -vc '\.gitkeep')
[ "$lite" -le 13 ] && ok "lite = $lite plantillas (<=13, sin .gitkeep)" || bad "lite tiene $lite"

# 2. CLAUDE.md
[ "$(head -n1 $pt/CLAUDE.md)" = "@AGENTS.md" ] && ! grep -q '@\.context' $pt/CLAUDE.md && ok "CLAUDE.md importa AGENTS.md" || bad "CLAUDE.md"

# límites de tamaño
[ "$(wc -l < $pt/AGENTS.md)" -le 150 ] && ok "AGENTS.md <=150" || bad "AGENTS.md largo"
[ "$(wc -l < $pt/CLAUDE.md)" -le 30 ] && ok "CLAUDE.md <=30" || bad "CLAUDE.md largo"
for f in $(find $pt/.context -name '*.md'); do [ "$(wc -l < "$f")" -le 40 ] || bad "$f >40 líneas"; done

# 3-4. skills
for d in $pt/.claude/skills/*/; do
  n=$(basename "$d"); f="$d/SKILL.md"
  fm=$(sed -n '2,/^---$/p' "$f")
  [ "$(echo "$fm" | sed -n 's/^name: //p')" = "$n" ] && echo "$n" | grep -Eq '^[a-z0-9]+(-[a-z0-9]+)*$' && ok "$n: name" || bad "$n: name"
  desc=$(echo "$fm" | sed -n 's/^description: //p'); [ -n "$desc" ] && [ ${#desc} -le 1024 ] && ok "$n: description (${#desc})" || bad "$n: description"
  echo "$fm" | grep -q '^  version: ' && ok "$n: metadata.version" || bad "$n: metadata.version"
  echo "$fm" | grep -q '^disable-model-invocation: true' && ok "$n: disable-model-invocation" || bad "$n: disable-model-invocation"
  [ "$(wc -l < "$f")" -lt 500 ] || bad "$n: SKILL.md largo"
done
command -v skills-ref >/dev/null 2>&1 && for d in $pt/.claude/skills/*/; do skills-ref validate "$d" || fail=1; done || echo "skip skills-ref no instalado"

# 5. settings + hook
if command -v jq >/dev/null 2>&1; then jq empty $pt/.claude/settings.json && ok "settings.json válido" || bad "settings.json"
else python -c "import json;json.load(open('$pt/.claude/settings.json'))" 2>/dev/null && ok "settings.json válido (python)" || bad "settings.json"; fi
h=$pt/.claude/hooks/protect-secrets.sh
chk(){ printf '%s' "$2" | bash "$h" >/dev/null 2>&1; [ $? -eq "$1" ] && ok "hook $1: $2" || bad "hook esperado $1: $2"; }
chk 2 '{"tool_input":{"file_path":"/p/.env"}}'
chk 0 '{"tool_input":{"file_path":"/p/.env.example"}}'
chk 0 '{"tool_input":{"command":"ls -la"}}'
chk 2 '{"tool_input":{"command":"cat .env .env.example"}}'
[ -x "$h" ] || echo "aviso: hook sin bit de ejecución en este FS (init-project.sh lo aplica)"

# 6. rutas citadas en AGENTS.md
for p in $(grep -o '\.context/[A-Za-z0-9_./-]*\.md' $pt/AGENTS.md | sort -u); do
  [ -f "$pt/$p" ] || { grep -q "^[LF] $p$" scripts/profiles.txt && true; } || { echo "$p" | grep -Eq 'NNN' || bad "ruta rota $p"; }
done; ok "rutas de AGENTS.md revisadas"

# 7. prohibidos
for n in eng commands instructions.md phases.md current-phase.md active-tasks.md progress.md coding-standards.md directory-structure.md; do
  [ -z "$(find . -path ./.git -prune -o -name "$n" -print)" ] || bad "no debería existir: $n"
done

# 8. .gitignore
while IFS= read -r l; do grep -qxF -- "$l" .gitignore || bad ".gitignore sin $l"; done < $pt/.gitignore.snippet
ok ".gitignore revisado"
exit $fail
