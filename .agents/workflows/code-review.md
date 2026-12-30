# Workflow: revisión de código

## Skills

`project-analysis`, `clean-architecture`, `drift-sqlite`, `riverpod-state-management`, `routing-navigation`, `testing-quality`, `debugging` según diff. Aplicar además `.agents/rules/security_rules.md`.

## Pasos

1. Lee la petición y diff/estado sin modificarlo; no reemplaces cambios de autor.
2. Recorre impacto, en orden: errores/bugs, persistencia/migración, seguridad, async/estado, navegación, UI/accesibilidad y tests.
3. Comprueba claims contra código actual y rutas reales.
4. Ejecuta solo análisis/tests autorizados o necesarios; anota resultado exacto.
5. Reporta hallazgos primero con severidad y rutas/líneas, luego preguntas y riesgos residuales.

## Entrega

Lista priorizada de defectos con evidencia reproducible. Si no hay hallazgos, indica alcance revisado y validaciones; evita elogios genéricos.
