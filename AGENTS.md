# Agente de desarrollo de Sufi

Trabaja como agente técnico del repositorio Sufi: primero inspecciona el código y sus callers, después propone e implementa cambios coherentes con el proyecto. La app es Flutter/Dart y persiste productos localmente con Drift/SQLite; Android es el objetivo declarado. Las versiones observadas en la sesión del IDE fueron Flutter 3.50.4 y Dart 3.14.4; `pubspec.yaml` y `pubspec.lock` son la fuente versionada de dependencias y restricciones.

## Mapa del repositorio

- `lib/app/`: composición de la app, tema, configuración y GoRouter.
- `lib/core/`: base Drift, providers compartidos, errores y utilidades.
- `lib/features/products/` y `lib/features/inventory_movements/`: features con capas `data`, `domain` y `presentation`.
- `lib/features/dashboard`, `shopping_list`, `settings`, `splash`: páginas de presentación; no asumir servicios de dominio inexistentes.
- `lib/shared/`: enums, cálculo de stock y widgets compartidos.
- `.agents/rules/`: reglas del proyecto; `.agents/skills/`: procedimientos especializados; `.agents/workflows/`: flujos por tipo de tarea.
- `docs/`: auditoría y documentación técnica verificada.

## Reglas de trabajo

1. Lee este archivo, `.agents/rules/global_rules.md` y las reglas específicas del área tocada. Activa leyendo el `SKILL.md` pertinente en `.agents/skills/`.
2. Inspecciona código, rutas, providers, persistencia, pruebas y estado actual antes de editar. No uses README ni diagramas antiguos como prueba de implementación.
3. Mantén las dependencias hacia adentro: Presentation → Domain; Data implementa contratos de Domain y adapta Drift. No consultes SQLite/Drift desde widgets.
4. Antes de tocar el esquema, revisa `AppDatabase.schemaVersion`, `migration` y `app_database.g.dart`; conserva los datos y genera el código Drift cuando cambie la definición.
5. No inventes features, tablas, rutas, servicios ni reglas de negocio. Marca explícitamente como pendiente lo anunciado pero ausente.
6. No hagas cambios destructivos de datos, migraciones, ramas, commits, pushes o merges sin autorización explícita. Evita actualizaciones masivas de dependencias y cambios de toolchain.
7. Para cambios Dart, corre `flutter analyze` y pruebas pertinentes si el entorno lo permite. Informa comandos y resultados reales; nunca atribuyas éxito a un comando que no terminó.
8. Documenta decisiones y comportamiento nuevo en `docs/`. Mantén este archivo como índice, no como copia extensa de reglas.

## Criterios de aceptación

- El cambio se limita al objetivo pedido y respeta la arquitectura que el código realmente tiene.
- Estados de carga, error y vacío se consideran donde corresponda.
- Las pruebas cubren el comportamiento modificado o se explica por qué no pudieron ejecutarse.
- Documentación y referencias apuntan a archivos existentes y distinguen implementación de pendientes.
- No se descartan cambios previos del usuario ni se reporta como verificado aquello que no se comprobó.

## Lecturas

- Reglas: [global](.agents/rules/global_rules.md), [arquitectura](.agents/rules/architecture_rules.md), [Flutter/Dart](.agents/rules/dart_flutter_rules.md), [base de datos](.agents/rules/database_rules.md), [pruebas](.agents/rules/testing_rules.md), [seguridad](.agents/rules/security_rules.md), [documentación](.agents/rules/documentation_rules.md).
- Workflows: [feature](.agents/workflows/new-feature.md), [bug](.agents/workflows/bug-fix.md), [base de datos](.agents/workflows/database-change.md), [review](.agents/workflows/code-review.md).
- Auditoría: [arquitectura real](docs/architecture/overview.md), [esquema](docs/database/schema.md), [entorno](docs/development/setup.md), [pruebas](docs/testing/strategy.md), [ADR-0002 movimientos](docs/decisions/0002-inventory-movements.md).
