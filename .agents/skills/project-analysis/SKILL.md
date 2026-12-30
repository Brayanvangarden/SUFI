---
name: project-analysis
description: Audita el estado real de Sufi antes de modificar código o documentación, identificando arquitectura, dependencias, persistencia, flujos y riesgos comprobables.
---

# Project analysis

## Cuándo usarlo

Al iniciar una tarea nueva, revisar un bug de causa incierta, preparar un cambio amplio o actualizar documentación del estado del proyecto.

## Objetivo

Crear un mapa suficiente para cambiar lo mínimo necesario sin tratar planes antiguos como código existente.

## Contexto técnico

Flutter/Dart con Riverpod, GoRouter y Drift/SQLite. Products e Inventory Movements tienen separación por capas; el resto de páginas debe rastrearse a sus providers reales antes de clasificarla como feature completa.

## Procedimiento

1. Lee `AGENTS.md` y reglas globales; inspecciona `git status` sin alterar cambios existentes.
2. Lista fuentes relevantes con `rg --files`; separa código, tests, configuración y generado.
3. Lee `pubspec.yaml`, lock, `analysis_options.yaml`, entrypoint, router, shell y providers. Obtén versiones desde archivos o evidencia directa.
4. Sigue una operación vertical: UI → controller/provider → use case → contrato → implementación → datasource → tabla.
5. Revisa cada ruta/tabs y clasifica como implementada, placeholder o ausente. Sigue imports/callers para evitar conclusiones por nombres.
6. Inspecciona Drift: anotaciones, schemaVersion, migraciones, tabla generada y tests. Registra relaciones/índices solo si existen.
7. Revisa pruebas existentes y sus aserciones. Ejecuta comandos de validación si el alcance y el entorno lo permiten.
8. Resume hechos, riesgos y archivos que probablemente cambien; abre preguntas solo para incertidumbres de producto.

## Buenas prácticas

- Contrastar README, diagramas y código. En Sufi las tablas activas son Products e InventoryMovements; archivos `database_migrations.dart` y `database_tables.dart` están vacíos.
- Usar búsquedas específicas, registrar evidencia y limitar el mapa a la petición.
- Tratar dependencias y configuración Android como versiones fijadas: no actualizar durante la auditoría.

## Evitar

- Inferir una tabla o feature por el texto del README.
- Leer artefactos de build como fuente primaria o editar código mientras solo se pidió auditar.
- Confundir `flutter test` iniciado con suite completada.

## Criterios de aceptación

- Arquitectura y flujos descritos con referencias existentes.
- Funcionalidad real diferenciada de placeholders y deuda.
- Comandos/resultados indicados con honestidad y sin cambios fuera del alcance.

## Reglas relacionadas

`global_rules.md`, `architecture_rules.md`, `documentation_rules.md`, `testing_rules.md`.
