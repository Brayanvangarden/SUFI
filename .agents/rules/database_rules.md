# Reglas de datos y persistencia

- La base vigente es `AppDatabase` de Drift, archivo SQLite local nombrado `sufi_database`; `Products` e `InventoryMovements` son las tablas declaradas.
- La tabla Products contiene id autoincremental, name, description nullable, categoryId nullable, current/optimal/minimum quantity, integer price, unit, isActive y timestamps. `categoryId` no tiene tabla relacionada ni FK demostrable.
- No asumir tablas de categorías, movimientos, compras o índices. Revisar schema real y migraciones antes de diseñarlos.
- Todo cambio de estructura requiere incremento deliberado de `schemaVersion`, migración explícita desde cada versión soportada y estrategia de preservación de datos. No borrar/recrear base en upgrades.
- Actualizar `app_database.g.dart` mediante generación Drift cuando cambie la definición; no editar generado a mano.
- Usar transacciones para operaciones que deban ser atómicas. Mantener consultas Drift en datasource/DAO, no en Presentation.
- Definir restricciones, nullability, defaults y unidades con el uso de negocio confirmado. No cambiar los precios/quantities existentes ni las muestras de demostración silenciosamente.
- Si hay dudas sobre los datos instalados, agregar migración compatible; nunca indicar al usuario borrar datos como arreglo por defecto.
