---
name: database-design
description: Diseña cambios de modelo de datos para el inventario local de Sufi considerando integridad, unidades, compatibilidad y migraciones.
---

# Database design

## Cuándo usarlo

Cuando un requisito necesita nuevos campos, entidades, relaciones, índices o cambios de almacenamiento.

## Objetivo

Convertir necesidades confirmadas en esquema SQLite seguro que preserve datos locales.

## Contexto técnico

El schema Drift activo declara `Products` e `InventoryMovements`. `categoryId` nullable no demuestra relación. No hay tablas de compras ni categorías.

## Procedimiento

1. Confirma requerimiento, cardinalidad, ciclo de vida, unicidad, nullability, unidad y borrado.
2. Busca consumers y datos existentes; distingue columna nullable de FK.
3. Propón tabla/columnas, constraints, defaults e índices con consultas esperadas.
4. Define migración desde todas las versiones previas y manejo de filas existentes.
5. Implementa anotaciones Drift; incrementa schemaVersion y aplica migración no destructiva.
6. Regenera código; inspecciona diff generado y SQL resultante.
7. Prueba esquema nuevo y upgrade de fixtures con datos; verifica conservar conteos/valores.
8. Documenta esquema y decisión en `docs/database` y ADR si cambia un contrato estable.

## Buenas prácticas

- Diseñar claves y delete behavior expresamente.
- Usar tipos SQLite compatibles y mantener unidades inequívocas.
- Transaccionar migraciones y operaciones multi-tabla.

## Evitar

- Borrar tabla/recrear DB para evitar escribir migración.
- Agregar índices sin consulta objetivo o asumir que una FK existe por nombre.
- Editar `.g.dart` a mano.

## Criterios de aceptación

- Schema y migración son reproducibles; datos anteriores sobreviven.
- Restricciones reflejan invariantes confirmados y pruebas cubren upgrade.
- Documentación distingue relaciones reales y propuestas.

## Reglas relacionadas

`database_rules.md`, `security_rules.md`, `testing_rules.md`, `documentation_rules.md`.
