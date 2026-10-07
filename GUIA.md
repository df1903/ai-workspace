# Guía rápida del template

## 1. ¿Qué es esto?
Un repo con **plantillas** para arrancar proyectos con Claude Code. No es un proyecto: se **copia** a cada proyecto nuevo.

## 2. Estructura (por encima)

```
ai-workspace/
├── project-template/   ← lo que se copia a cada proyecto
├── user-level/         ← tus preferencias personales (1 vez por PC)
├── scripts/            ← scripts de instalación
└── README.md
```

Dentro de `project-template/`:

| Archivo / carpeta | Para qué sirve |
|---|---|
| `AGENTS.md` | Instrucciones del proyecto para cualquier IA. Archivo principal. |
| `CLAUDE.md` | Solo dice "lee AGENTS.md" + notas de Claude Code. |
| `.context/` | Documentos del proyecto (stack, reglas, decisiones, estado). Se leen cuando hacen falta. |
| `.claude/settings.json` + `hooks/` | Permisos y bloqueo de `.env` y claves. |
| `.claude/skills/` | `close-session` (cerrar sesión) y `new-feature-spec` (feature grande, solo `full`). |
| `.claude/agents/` | Revisor de código de solo lectura (solo `full`). |

## 3. Perfiles
- **`lite`**: lo mínimo, para proyectos pequeños.
- **`full`**: lite + arquitectura, reglas de negocio, roadmap, riesgos, revisor, MCP.

Para pasar de lite a full, vuelve a correr el comando con `--profile full`: agrega lo que falta y no pisa lo existente.

## 4. Cómo usarlo en un proyecto nuevo

Desde la carpeta del proyecto, en Git Bash:
```bash
curl -fsSL https://raw.githubusercontent.com/df1903/ai-workspace/main/scripts/bootstrap.sh | bash -s -- --profile lite
# o: --profile full
```
No necesitas tener este repo en el PC.

Una sola vez por computador (preferencias personales en `~/.claude/`):
```bash
git clone https://github.com/df1903/ai-workspace.git && bash ai-workspace/scripts/install-user.sh
```

Después de copiar:
1. Rellena los `<placeholders>` de `AGENTS.md` (descripción y comandos de instalar/test/lint).
2. Rellena `.context/stack.md` y `.context/constraints.md`.
3. En `.claude/settings.json`, añade tus comandos de test/lint a `"allow"`.
4. Abre Claude Code en la carpeta y trabaja.
5. Al terminar: `/close-session`.

## 5. Subir el proyecto a Git
```bash
git init
git add .
git commit -m "chore: init project from ai-workspace template"
git branch -M main
git remote add origin https://github.com/TU_USUARIO/mi-proyecto.git
git push -u origin main
```
El `.gitignore` ya excluye `.env`, `CLAUDE.local.md` y `.claude/settings.local.json`.

## 6. Reglas de oro
- `state/current.md` se **sobrescribe**. `handoffs/` y `decisions.md` solo se **agregan**.
- Los archivos de `.context/` no se importan con `@`: Claude los lee cuando los necesita.
- Instala `jq` para que el hook de secretos sea más preciso.
