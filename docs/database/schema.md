# Esquema local Drift/SQLite

## Conexión

`AppDatabase` declara `@DriftDatabase(tables: [Products, InventoryMovements])`, usa `driftDatabase(name: 'sufi_database')`, incluye `app_database.g.dart` y reporta `schemaVersion == 3`. `beforeOpen` activa `PRAGMA foreign_keys = ON`. La instancia se crea con provider y se cierra en `ref.onDispose`.

## Tabla `products`

Definida en `lib/features/products/data/tables/products_table.dart`:

| Campo | Tipo Drift | Regla observada |
|---|---|---|
| `id` | integer | autoincremental |
| `name` | text | requerido, longitud 1–100 |
| `description` | text | nullable |
| `category_id` | integer | nullable, sin FK declarada |
| `current_quantity` | real | requerido |
| `optimal_quantity` | real | requerido |
| `minimum_quantity` | real | requerido |
| `price` | integer | requerido |
| `unit` | text | requerido, longitud 1–30 |
| `is_active` | boolean | default true |
| `created_at` | datetime | requerido |
| `updated_at` | datetime | requerido |

Nombres SQL reflejan convenciones generadas de Drift; confirmar `.g.dart` antes de escribir SQL manual. Products no declara índices ni relaciones con otras tablas en su definición actual.

## Tabla `inventory_movements`

Definida en `lib/features/inventory_movements/data/tables/inventory_movements_table.dart`:

| Campo | Tipo Drift | Regla observada |
|---|---|---|
| `id` | integer | autoincremental |
| `product_id` | integer | requerido, FK a `products.id`, `ON DELETE RESTRICT` |
| `movement_type` | text | requerido; CHECK permite `entry`, `exit`, `adjustment` |
| `quantity` | real | requerido; CHECK mayor que cero |
| `previous_stock` | real | requerido; CHECK no negativo |
| `new_stock` | real | requerido; CHECK no negativo |
| `description` | text | nullable |
| `created_at` | datetime | requerido; fecha elegida por usuario |

Para entrada/salida `quantity` es el incremento/decremento positivo. Para ajuste es el valor absoluto de `new_stock - previous_stock`; el conteo real se guarda como `new_stock`.

## Migración y muestras

`AppDatabase.migration` crea todas las tablas y luego inserta arroz, frijoles y jabón en DB nueva; al subir desde schema menor que 2 también inserta esas muestras. Al migrar desde schema 2, crea `inventory_movements`; Products no se altera y sus IDs/filas se conservan. `ProductLocalDataSource.getProducts()` vuelve a insertar las tres muestras si la consulta retorna cero filas, como recuperación local. Esta última lógica hace que borrar el último producto vuelva a poblar la lista en la siguiente lectura; es comportamiento de demostración vigente, no mecanismo general recomendado para datos de usuario.

No cambiar ni remover el seed en este documento: cualquier cambio requiere revisar datos ya instalados y acordar si se trata de demo o producto real. Las fuentes `database_migrations.dart` y `database_tables.dart` son archivos vacíos, no un framework activo de migraciones.

## Fuera del esquema actual

No existen tablas declaradas de categorías, shopping list, notificaciones o usuarios. `categoryId` no constituye por sí mismo una relación. Los archivos generados se actualizan con build_runner al cambiar schema; nunca modificar manualmente `app_database.g.dart`.

Las operaciones de movimiento leen el stock, lo validan, hacen compare-and-set del producto e insertan historial dentro de `database.transaction`. Si inserción o actualización falla, SQLite revierte la transacción. La eliminación normal de un producto con movimientos falla por la FK restrictiva; las claves foráneas se habilitan en `beforeOpen`. Los movimientos no tienen operación de edición/borrado en la interfaz.
