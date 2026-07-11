# ai-workspace

Personal workspace for everything AI-related: agents, prompts, workflows, project templates, and the Claude Code setup that powers it all.

This repo is the foundation other AI projects build on top of — a reusable, opinionated structure for working with Claude Code rather than a one-off project.

## Structure

```
ai-workspace/
└── claude-workspace/
    ├── es/     Spanish version — the working source of truth
    └── eng/    English version — translated copy, kept in sync with es/
```

Each language version is a complete, self-contained Claude Code setup:

```
es/ (or eng/)
├── CLAUDE.md              Entry point — tells Claude Code what to read and when
├── .context/              Stable project knowledge (architecture, stack, rules, state, handoffs)
└── .claude/               Native Claude Code config (agents, skills, commands, settings)
```

## Why two languages

The Spanish version (`es/`) is where changes are made first. The English version (`eng/`) is a full translation, kept in sync manually whenever `es/` changes — useful for sharing this setup with English-speaking collaborators or tools.

## `.context/` at a glance

| Folder | Purpose |
|---|---|
| `.context/*.md` | Stable knowledge: architecture, stack, coding standards, rules, constraints |
| `project/` | Global decisions, phases, requirements, and risks |
| `state/` | Volatile snapshot: current phase, active tasks, known issues, progress |
| `handoffs/` | Sequential log of what was done between sessions |
| `sdd-NNN/` | Per-feature specs, created on demand |

See `directory-structure.md` inside `.context/` for the full naming convention and rules on where new content belongs.

## `.claude/` at a glance

| Folder | Purpose |
|---|---|
| `agents/` | Project-specific subagents with a clear, bounded scope |
| `skills/` | Invokable `/skill-name` procedures and checklists |
| `commands/` | Simple, fixed reusable prompts |
| `settings.json` | Permissions and project configuration |

## Getting started

Open either `es/` or `eng/` in Claude Code — `CLAUDE.md` at its root is the entry point and will guide the session from there.
