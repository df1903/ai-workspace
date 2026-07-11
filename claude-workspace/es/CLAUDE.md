# CLAUDE.md

Punto de entrada nativo de Claude Code. Este archivo no repite información — apunta a donde vive cada cosa.

## Al empezar una sesión, lee en este orden

1. `.context/state/current-phase.md` — en qué fase estás.
2. `.context/state/active-tasks.md` — qué hay en curso.
3. `.context/handoffs/` — el último `NNN.md` (número más alto) para saber qué se hizo la sesión anterior y qué falta.
4. Si vas a tocar una feature con spec propia: `.context/sdd-NNN/` correspondiente.

## Conocimiento estable del proyecto (consultar según necesidad, no cargar todo de entrada)

- `.context/architecture.md` — arquitectura del sistema.
- `.context/stack.md` — stack aprobado.
- `.context/coding-standards.md` — estilo de código.
- `.context/rules.md` — reglas de negocio.
- `.context/constraints.md` — restricciones no negociables.
- `.context/instructions.md` — cómo prefiero que trabajes en este proyecto.
- `.context/directory-structure.md` — convención de nombres y qué va en cada carpeta de `.context/`.
- `.context/project/` — decisiones, fases, requisitos y riesgos **globales** del proyecto.

## Al terminar una sesión de trabajo relevante

- Actualiza `.context/state/*.md` si cambió el estado.
- Crea el siguiente `.context/handoffs/NNN.md` con qué se hizo, qué falta, qué decidir.
- Si tomaste una decisión global del proyecto, regístrala en `.context/project/decisions.md`. Si fue de una feature puntual, en `.context/sdd-NNN/decisions.md` de esa unidad.

## `.claude/`

Agentes, skills, comandos y permisos propios de este proyecto — ver `.claude/README.md`. Úsalos cuando el `.context/` indique un flujo que se beneficie de un subagente acotado o una skill repetible.
