# Esquema local Drift/SQLite

## Conexión y versión

`AppDatabase` declara las tablas `Products`, `InventoryMovements` y `AppSettings`, abre SQLite local con el nombre `sufi_database` y tiene `schemaVersion == 9`. `beforeOpen` activa las claves foráneas. El provider de base de datos cierra la instancia al disponerla.

Las versiones 4, 5 y 6 ejecutan migraciones de datos que agregan productos de muestra con stock agotado o bajo. La versión 6 vuelve a comprobar los ejemplos de uso diario para instalaciones que ya estaban en versión 5 cuando se añadieron. La versión 7 agregó la columna nullable `brand`; la versión 8 agrega la columna nullable `expiration_date`; la versión 9 crea `app_settings` e inserta una única fila de preferencias predeterminadas. Estas migraciones conservan los datos actuales.

## Tabla `products`

Definida en `lib/features/products/data/tables/products_table.dart`:

| Campo | Tipo Drift | Regla |
|---|---|---|
| `id` | integer | autoincremental |
| `name` | text | requerido, longitud 1–100 |
| `description` | text | nullable |
| `brand` | text | nullable |
| `expiration_date` | datetime | nullable; fecha por producto |
| `category_id` | integer | nullable, sin FK |
| `current_quantity` | real | requerido |
| `optimal_quantity` | real | requerido |
| `minimum_quantity` | real | requerido |
| `price` | integer | requerido |
| `unit` | text | requerido, longitud 1–30 |
| `is_active` | boolean | default true; false representa archivado |
| `created_at` | datetime | requerido |
| `updated_at` | datetime | requerido |

La tabla no declara índices. `category_id` no tiene tabla relacionada demostrable.

## Tabla `app_settings`

Definida en `lib/features/settings/data/tables/app_settings_table.dart`. Contiene una fila singleton (`id = 1`) para preferencias de la aplicación: nombre del hogar, unidad predeterminada, formato de fecha, tema, umbrales de stock, orden de productos, cantidades decimales y opciones de recordatorios. Los valores iniciales mantienen tema del sistema, alertas desactivadas, umbral bajo del 60 % y crítico del 25 %. La misma fila guarda metadatos de la última copia exportada; el archivo permanece bajo control del usuario y no se guarda en SQLite.

La capa de dominio valida nombre, unidad y umbrales antes de persistir. La lista de unidades admitidas está restringida a las opciones que usa actualmente el formulario de productos.

## Tabla `inventory_movements`

Definida en `lib/features/inventory_movements/data/tables/inventory_movements_table.dart`:

| Campo | Tipo Drift | Regla |
|---|---|---|
| `id` | integer | autoincremental |
| `product_id` | integer | FK a `products.id`, `ON DELETE RESTRICT` |
| `movement_type` | text | CHECK: `entry`, `exit`, `adjustment` |
| `quantity` | real | CHECK mayor que cero |
| `previous_stock` | real | CHECK no negativo |
| `new_stock` | real | CHECK no negativo |
| `description` | text | nullable |
| `created_at` | datetime | requerido |

Entrada y salida guardan un incremento/decremento positivo. Ajuste guarda como `quantity` la diferencia absoluta y como `new_stock` el conteo real.

## Inicialización y migraciones

Una base nueva recibe los productos de muestra base, seis ejemplos de stock bajo y cuatro ejemplos adicionales de uso diario. Las bases existentes que actualizan a versión 4 reciben seis ejemplos; las que actualizan a versión 5 o 6 reciben los cuatro ejemplos de uso diario que no tengan. No se borran ni modifican registros existentes. Si ya hay un producto con el mismo nombre, no se duplica. Al migrar desde una versión anterior a 2 se conserva la inicialización de muestras vigente, y desde versión 2 se crea `inventory_movements`.

`ProductLocalDataSource.getProducts()` no inserta datos de ejemplo: una tabla vacía produce una lista vacía. Los productos existentes reciben `expiration_date = NULL` al migrar y pueden asignar o quitar la fecha desde el formulario de edición. En Android, cuando se guarda una fecha con al menos 14 días de anticipación, se programa un aviso local a las 9:00 a. m. hora local para 14 días antes del vencimiento; si faltan menos de 14 días no se programa aviso. Se requiere permiso de notificaciones. El sistema operativo conserva los avisos programados tras reiniciar el dispositivo. No hay tabla de notificaciones: la fecha se guarda en `products` y el aviso se programa en Android.

Las migraciones de soporte `database_migrations.dart` y `database_tables.dart` están vacías. Los cambios futuros de estructura requieren una migración no destructiva y regeneración de Drift; nunca editar `.g.dart` manualmente.

## Copia, restauración y exportación

La copia de seguridad usa un snapshot SQLite consistente y limita su tamaño a 64 MiB. Antes de restaurar se comprueban integridad, versión y columnas esenciales; se aceptan copias SUFI v8 y v9, y v8 se migra en un archivo temporal. La base activa se reemplaza con una copia preventiva y una transacción de restauración permite confirmar o volver atrás. Los archivos CSV de productos, movimientos y lista sugerida se generan en UTF-8 con BOM; la lista sugerida es un cálculo actual, no una tabla persistida.

## Archivado e historial

Archivar cambia `products.is_active` a false y conserva el registro. Las consultas de listas usan solo productos activos; la consulta del selector de filtros del historial incluye archivados. La fuente de datos rechaza registrar movimientos para productos archivados.

Las operaciones de movimiento leen y validan existencias, actualizan el producto e insertan el movimiento dentro de una transacción. La FK restrictiva evita borrar productos con historial; SUFI archiva los productos desde la interfaz y conserva sus datos.

No hay tablas de categorías, compras, listas, notificaciones o usuarios. La lista sugerida se calcula a partir del inventario y no se persiste en SQLite.
