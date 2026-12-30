# Workflow: nueva funcionalidad

## Skills

`project-analysis`, `feature-development`, y según alcance `clean-architecture`, `database-design`, `drift-sqlite`, `riverpod-state-management`, `routing-navigation`, `ui-ux-mobile`, `testing-quality`, `technical-documentation`.

## Pasos

1. Lee AGENTS y reglas específicas; inspecciona callers y estado local sin editar.
2. Convierte petición en comportamiento comprobable y marca supuestos/preguntas de producto.
3. Define capas y archivos a cambiar basándote en estructura real.
4. Implementa Domain → Data/migración (si aplica) → composición Riverpod → UI → ruta (si aplica).
5. Añade pruebas del comportamiento, estados async y migración relevante.
6. Documenta API/flujo/schema o ADR si corresponde.
7. Formatea, corre `flutter analyze` y pruebas pertinentes; inspecciona `git diff --check` y diff.

## Entrega

Resumen funcional, archivos, validaciones ejecutadas y resultados, limitaciones y decisiones pendientes. No declarar completado lo que no se verificó.
