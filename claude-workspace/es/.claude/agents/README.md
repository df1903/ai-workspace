# agents/

Un archivo `.md` por subagente, con frontmatter:

```markdown
---
name: nombre-del-agente
description: Cuándo usarlo (el orquestador decide en base a esto).
tools: Read, Grep, Glob
model: sonnet
---

Instrucciones del agente en el cuerpo.
```

Crea un agente aquí solo si vas a reusarlo varias veces en este proyecto y tiene un scope claro y acotado (ej: "revisor de migraciones SQL"). Si es un uso puntual, no crees agente, pídeselo directo al agente `general-purpose`.
