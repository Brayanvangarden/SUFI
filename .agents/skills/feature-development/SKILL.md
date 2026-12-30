---
name: feature-development
description: Diseña e implementa una funcionalidad de Sufi de extremo a extremo respetando las capas existentes, Riverpod, navegación y almacenamiento offline.
---

# Feature development

## Cuándo usarlo

Cuando el usuario pide una capacidad nueva o una extensión funcional. No usar para tareas de documentación únicamente.

## Objetivo

Entregar una ruta vertical coherente: requisito → dominio → persistencia si aplica → estado → interfaz → navegación → pruebas/documentación.

## Contexto técnico

Sufi opera con Flutter, Riverpod, GoRouter y Drift/SQLite local. Products e Inventory Movements muestran el patrón de capas disponible; dashboard, compras, ajustes y splash no tienen todos los componentes Domain/Data.

## Procedimiento

1. Ejecuta `project-analysis`; convierte la petición en resultados observables y define exclusiones.
2. Identifica feature y patrón existente. Products e Inventory Movements tienen Domain/Data/Presentation; no copies una arquitectura imaginaria.
3. Define entidad y contrato de repositorio antes de adaptadores. Añade caso de uso solo cuando la operación tenga responsabilidad clara.
4. Si requiere persistencia, activa `database-design` y `drift-sqlite`; revisa migración y compatibilidad.
5. Compón dependencias en providers siguiendo `core_providers.dart`. Presentación consume estado mediante controllers/AsyncValue.
6. Agrega UI con carga/error/vacío, validación y accesibilidad; conserva tema y componentes vigentes.
7. Registra rutas GoRouter si se necesitan; confirma índice y branch del shell.
8. Añade pruebas unitarias/Widget/integración apropiadas y documentación técnica breve.
9. Formatea y ejecuta analyzer/pruebas. Revisa diff para asegurar alcance y no tocar datos destructivamente.

## Buenas prácticas

- Mantener offline-first sin requerir red.
- Reutilizar casos de uso/providers y compartir una sola fuente de estado.
- Especificar si una capacidad es persistente o calculada en memoria.

## Evitar

- Incrustar SQL o reglas de negocio en widgets.
- Crear módulos, tablas o dependencias por anticipado.
- Confundir navegación local con ruta nombrada sin comprobar el comportamiento de GoRouter.

## Criterios de aceptación

- El flujo principal y estados límite están cubiertos.
- Persistencia y migración son compatibles si hubo cambio de esquema.
- El usuario puede encontrar la capacidad y los tests/analyzer tienen resultado reportable.

## Reglas relacionadas

`architecture_rules.md`, `dart_flutter_rules.md`, `database_rules.md`, `testing_rules.md`, `security_rules.md`.
