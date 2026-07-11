# .claude/

Configuración **nativa** de Claude Code para este proyecto. Todo lo de aquí lo lee el harness directamente (agentes, skills, comandos, permisos) — no requiere que nadie lo apunte manualmente.

- `agents/` — subagentes especializados propios de este proyecto (`.md` con frontmatter: name, description, tools).
- `skills/` — skills invocables con `/nombre` propias de este proyecto.
- `commands/` — comandos slash simples (un prompt fijo reutilizable).
- `settings.json` — permisos y configuración del proyecto. Se versiona en git.
- `settings.local.json` (no incluido, se crea solo si hace falta) — overrides locales/máquina, va en `.gitignore`, nunca se versiona.

Diferencia con `.context/`: esto es "cómo opera el harness"; `.context/` es "qué sabe del proyecto". El puente entre ambos es el `CLAUDE.md` de la raíz.
