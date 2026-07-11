# CLAUDE.md

Claude Code's native entry point. This file doesn't repeat information — it points to where each thing lives.

## When starting a session, read in this order

1. `.context/state/current-phase.md` — what phase you're in.
2. `.context/state/active-tasks.md` — what's in progress.
3. `.context/handoffs/` — the latest `NNN.md` (highest number) to know what was done last session and what's left.
4. If you're going to touch a feature with its own spec: the corresponding `.context/sdd-NNN/`.

## Stable project knowledge (consult as needed, don't load it all upfront)

- `.context/architecture.md` — system architecture.
- `.context/stack.md` — approved stack.
- `.context/coding-standards.md` — code style.
- `.context/rules.md` — business rules.
- `.context/constraints.md` — non-negotiable constraints.
- `.context/instructions.md` — how I prefer you work on this project.
- `.context/directory-structure.md` — naming convention and what goes in each `.context/` folder.
- `.context/project/` — **global** decisions, phases, requirements, and risks for the project.

## When ending a significant work session

- Update `.context/state/*.md` if the state changed.
- Create the next `.context/handoffs/NNN.md` with what was done, what's left, what to decide.
- If you made a global project decision, log it in `.context/project/decisions.md`. If it was for a specific feature, log it in that unit's `.context/sdd-NNN/decisions.md`.

## `.claude/`

Agents, skills, commands, and permissions specific to this project — see `.claude/README.md`. Use them when `.context/` indicates a flow that would benefit from a scoped subagent or a repeatable skill.
