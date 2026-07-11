# `.context/` Structure

Map of this folder and naming convention. Read before creating a new file.

## Naming convention

- Content files: `descriptive-kebab-case.md`.
- Series/sequences (handoffs, per-feature specs): zero-padded numeric prefix to 3 digits: `000`, `001`, `002`... Example: `handoffs/000.md`, `sdd-001/`.
- Never mix conventions within the same series type (no `handoffs/0.md` alongside `handoffs/002.md`).

## Folders

| Folder | Bounded context | Updated |
|---|---|---|
| `.context/*.md` (root) | **Stable** project knowledge: architecture, stack, rules, standards. Changes rarely. | When making a structural technical decision. |
| `project/` | **Global** decisions and planning for the whole project (not a specific feature). | When closing a phase or making a project-wide decision. |
| `sdd-NNN/` (created on demand) | Spec for **one concrete feature or unit of work**: its planning, own decisions, done criteria, testing. | During development of that feature. Archived, not deleted, when closed. |
| `state/` | **Volatile snapshot** of the current moment: what phase you're in, active tasks, known issues, progress. Overwritten, not accumulated. | Every work session. |
| `handoffs/` | Sequential log of handoffs between sessions/agents: what was done, what's left, what to decide. | When ending a significant work session. |

## Rule for deciding where something goes

- Does it affect the whole project and persist beyond a feature? → `project/decisions.md`.
- Is it specific to a feature/unit of work in progress? → that unit's `sdd-NNN/decisions.md`.
- Is it the current state (not a decision, a snapshot)? → `state/`.
- Doesn't fit anywhere? There's no "other" folder: pick the closest category or create a `sdd-NNN/` if it's big enough to be its own unit of work.

## When to create a `sdd-NNN/`

Create a new folder when the work:
- has its own planning → implementation → testing → done cycle, and
- is big enough that it doesn't fit in a single `state/active-tasks.md` task.

If it's a one-off task for a session, it goes in `state/active-tasks.md`, not a new `sdd-NNN/`.
