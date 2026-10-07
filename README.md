# ai-workspace

Plantilla reutilizable para trabajar con Claude Code (y otros agentes vía `AGENTS.md`). Contexto corto, carga bajo demanda, seguridad determinista.

## Perfiles

| | `lite` (12 archivos) | `full` (+11) |
|---|---|---|
| Núcleo | `AGENTS.md`, `CLAUDE.md`, `.claude/settings.json`, hook `protect-secrets.sh` | + `.mcp.json.example` |
| Skills / agentes | `close-session` | + `new-feature-spec`, subagente `code-reviewer`, `.claude/rules/` |
| `.context/` | `stack`, `constraints`, `conventions`, `project/decisions`, `state/current`, `handoffs/` | + `architecture`, `rules`, `project/{requirements,roadmap,risks}`, `state/known-issues`, `sdd-NNN-<slug>/` bajo demanda |

La lista exacta está en `scripts/profiles.txt`.

## Instalación

### Rápida: un comando por proyecto (sin tener este repo en el PC)
Dentro de la carpeta del proyecto nuevo:
```bash
curl -fsSL https://raw.githubusercontent.com/df1903/ai-workspace/main/scripts/bootstrap.sh | bash -s -- --profile lite
# o: --profile full
```
Clona este repo en una carpeta temporal, copia la plantilla al directorio actual y borra el clon. Necesita `git` y bash (Git Bash en Windows).

### Una vez por máquina: preferencias personales
```bash
git clone https://github.com/df1903/ai-workspace.git && bash ai-workspace/scripts/install-user.sh   # → ~/.claude/CLAUDE.md
```

### Desde un clon local
```bash
scripts/init-project.sh <destino> [--profile lite|full]   # por defecto lite
```

Ninguno pisa archivos existentes sin confirmar. `init-project.sh` mezcla `.gitignore.snippet` en el `.gitignore` del destino y aplica `chmod +x` al hook.

Tras inicializar: rellena los `<placeholders>` y añade a `permissions.allow` de `.claude/settings.json` los comandos de test/lint del proyecto para evitar confirmaciones repetitivas. No uses `bypassPermissions`.

## De `lite` a `full`
Copia a mano los archivos `F` de `scripts/profiles.txt` que necesites (o corre `init-project.sh <proyecto> --profile full`: omite los existentes). No hay que rehacer nada.

## Mapa de capas

| Capa | Pregunta que responde |
|---|---|
| `AGENTS.md` | ¿Qué es el proyecto y cómo trabajo aquí? (portable entre herramientas) |
| `CLAUDE.md` | ¿Qué es específico de Claude Code? (importa `AGENTS.md`; sin symlink) |
| `.context/` | ¿Qué sabe el proyecto? Se lee bajo demanda, **nunca** con `@` |
| `.claude/` | ¿Cómo opera el harness? Permisos, hooks, skills, subagentes |

`.context/`: estable en raíz · `project/` global · `sdd-NNN-<slug>/` por feature · `state/` se sobrescribe · `handoffs/` y `decisions.md` solo acumulan.

## Dependencias
- Claude Code **≥ 2.1.277** para leer `AGENTS.md` de forma nativa (aquí se importa vía `CLAUDE.md`, así que funciona también en versiones anteriores que soporten `@imports`); `/doctor prompt-audit` requiere ≥ 2.1.283.
- `jq` para el hook (sin él, el hook analiza el JSON crudo: menos preciso pero sigue bloqueando) y bash (Git Bash en Windows).
- `.mcp.json.example`: cópialo a `.mcp.json` solo si el proyecto usa MCP; los secretos van como `${VAR}`, nunca en claro.

## Seguridad
Permisos + hook son defensa en capas, no un sandbox: las reglas `deny` de Bash con argumentos se pueden esquivar (`/bin/rm`, `bash -c`). `Read(...)` solo cubre las herramientas de archivo; el hook cubre además Bash.

## Mantenimiento
- Revisa `AGENTS.md` y `CLAUDE.md` como código (PR, diff).
- Poda cada trimestre; límites: `AGENTS.md` ≤150 líneas, `CLAUDE.md` ≤30, plantillas ≤40.
- Usa `/context` y `/doctor prompt-audit` para auditar coste y calidad.
- Valida el repo con `scripts/validate.sh`.
