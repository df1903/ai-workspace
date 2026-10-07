# user-level/

Se instala en `~/.claude/` (una vez por máquina) con `scripts/install-user.sh`.

**Qué va aquí:** preferencias personales válidas en cualquier proyecto (idioma, tono, formato). Máximo 15 líneas.

**Qué NO va aquí:** nada específico de un proyecto (stack, reglas, comandos). Eso va en `AGENTS.md` / `.context/` del proyecto.

**Diferencia con `CLAUDE.local.md`:** `~/.claude/CLAUDE.md` aplica a todos tus proyectos; `CLAUDE.local.md` (raíz del proyecto, ignorado por git) son preferencias personales de *ese* proyecto.
