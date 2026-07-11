# Estructura de `.context/`

Mapa de esta carpeta y convención de nombres. Léelo antes de crear un archivo nuevo.

## Convención de nombres

- Archivos de contenido: `kebab-case-descriptivo.md`.
- Series/secuencias (handoffs, specs por feature): prefijo numérico cero-padded a 3 dígitos: `000`, `001`, `002`... Ejemplo: `handoffs/000.md`, `sdd-001/`.
- Nunca mezclar convención dentro del mismo tipo de serie (no `handoffs/0.md` junto a `handoffs/002.md`).

## Carpetas

| Carpeta | Bounded context | Se actualiza |
|---|---|---|
| `.context/*.md` (raíz) | Conocimiento **estable** del proyecto: arquitectura, stack, reglas, estándares. Cambia poco. | Al tomar una decisión técnica estructural. |
| `project/` | Decisiones y planificación **globales** del proyecto completo (no de una feature puntual). | Al cerrar una fase o tomar una decisión que afecta a todo el proyecto. |
| `sdd-NNN/` (se crea bajo demanda) | Spec de **una feature o unidad de trabajo concreta**: su planning, decisiones propias, criterios de done, testing. | Durante el desarrollo de esa feature. Se archiva, no se borra, al cerrarla. |
| `state/` | **Snapshot volátil** del momento actual: en qué fase estás, tareas activas, issues conocidos, progreso. Se sobrescribe, no se acumula. | En cada sesión de trabajo. |
| `handoffs/` | Registro secuencial de traspasos entre sesiones/agentes: qué se hizo, qué falta, qué decidir. | Al terminar una sesión de trabajo significativa. |

## Regla para decidir dónde va algo

- ¿Afecta a todo el proyecto y persiste más allá de una feature? → `project/decisions.md`.
- ¿Es específico de una feature/unidad de trabajo en curso? → `sdd-NNN/decisions.md` de esa unidad.
- ¿Es el estado actual (no una decisión, un snapshot)? → `state/`.
- ¿No encaja en ninguna? No existe carpeta "otros": decide la categoría más cercana o crea una `sdd-NNN/` si es lo bastante grande para ser su propia unidad de trabajo.

## Cuándo crear una `sdd-NNN/`

Crea una carpeta nueva cuando el trabajo:
- tiene su propio ciclo de planning → implementación → testing → done, y
- es lo bastante grande para no caber en una sola tarea de `state/active-tasks.md`.

Si es una tarea puntual de una sesión, va en `state/active-tasks.md`, no en una `sdd-NNN/` nueva.
