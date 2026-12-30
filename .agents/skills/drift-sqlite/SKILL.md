---
name: drift-sqlite
description: Implementa consultas, companions, transacciones y migraciones con Drift en la base SQLite local de Sufi.
---

# Drift y SQLite

## Cuándo usarlo

Al consultar o persistir datos, añadir tabla/columna, tratar upgrade o generar código Drift.

## Objetivo

Mantener acceso tipado, encapsulado en Data y compatible con las bases ya instaladas.

## Contexto técnico

`AppDatabase` vive en `lib/core/database`, usa `drift_flutter` con nombre `sufi_database`, declara Products e InventoryMovements y parte `app_database.g.dart`. Los datasources encapsulan CRUD y la transacción de movimiento.

## Procedimiento

1. Inspecciona tabla, generated code, schemaVersion, migration strategy y callers.
2. Para query/CRUD sin esquema, cambia datasource/DAO y mapea resultados a modelos.
3. Usa companions tipados y parámetros Drift; usa batch/transacción para atomicidad.
4. Para esquema, define migración, aumenta versión, regenera con `dart run build_runner build --delete-conflicting-outputs` tras comprobar efectos.
5. Verifica el SQL/metadata generado; no edites generado manualmente.
6. Escribe tests in-memory con `AppDatabase.forTesting` donde sea adecuado; incluye upgrade con datos anteriores.
7. Actualiza `docs/database/schema.md` tras validar código final.

## Buenas prácticas

- Mantener conexión administrada por provider y cerrar con `ref.onDispose`.
- Filtrar/ordenar en DB cuando tenga sentido y agregar índices solo con evidencia de query.
- Usar transacción para varias escrituras relacionadas.

## Evitar

- Acceder a Drift desde widgets o pasar objetos `DataClass` hasta UI si el modelo público es Domain.
- Asumir streams reactivos: `getProducts()` actual devuelve `Future`; invalidaciones refrescan su controller.
- Re-seedear o borrar datos en producción como remedio de migración.

## Criterios de aceptación

- Lecturas/escrituras encapsuladas, migraciones explícitas y código generado consistente.
- Test verifica los datos antes/después del cambio.
- Sin dependencia de red.

## Reglas relacionadas

`database_rules.md`, `architecture_rules.md`, `testing_rules.md`.
