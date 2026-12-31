# Arquitectura real

## Estado observado

El proyecto organiza `lib/app`, `lib/core`, `lib/features` y `lib/shared`. `main.dart` monta `SufiApp` dentro de `ProviderScope`; la app usa `MaterialApp.router`, tema `AppTheme.light` y GoRouter.

Products e Inventory Movements tienen capas Domain, Data y Presentation. Dashboard, lista sugerida, Settings y Splash son páginas de presentación, sin módulos completos de Domain/Data. No existe feature de categorías.

## Flujo de producto

```mermaid
flowchart TD
  UI[Pages y widgets] --> C[Riverpod controllers]
  C --> UC[Use cases]
  UC --> R[Contrato ProductRepository]
  R --> RI[ProductRepositoryImpl]
  RI --> DS[ProductLocalDataSource]
  DS --> DB[AppDatabase / Drift]
  DB --> SQLite[(SQLite local)]
```

Providers se componen en `lib/core/providers/core_providers.dart`. Las páginas consumen productos desde `ProductController`, que entrega solo productos activos. Las mutaciones invalidan el provider para refrescar las vistas.

## Ciclo de vida y lista sugerida

Consulta [ciclo de vida de productos y lista sugerida](product-lifecycle-and-suggested-list.md) para los estados de stock, selección opcional, estimaciones y compartir. Archivar conserva productos e historial. Compartir usa la hoja nativa y texto generado localmente. La lista es una sugerencia y no registra compras.

## Inicio y estadísticas

Inicio calcula el valor estimado del inventario a partir de las existencias actuales y el precio unitario registrado. Los gráficos muestran los productos con más existencias y las mayores cantidades de salida de los últimos 30 días; cada producto conserva y muestra su propia unidad. También se cuentan los productos vencidos y los que vencen dentro de los próximos 30 días. Estas estadísticas se calculan con productos activos y el historial local de movimientos, sin tablas adicionales.

## Navegación

GoRouter inicia en `/splash`, que después navega a `/`. `StatefulShellRoute.indexedStack` tiene cuatro ramas: Inicio, Productos, Compras y Ajustes; `AppShell` conserva el mismo orden. Crear y editar producto están anidados bajo `/products`; el detalle de producto usa `MaterialPageRoute` desde la lista. Movimientos tienen historial, formulario y detalle en rutas bajo `/products/movements`.

## Persistencia y plataforma

`AppDatabase` declara `Products`, `InventoryMovements` y `AppSettings`, abre SQLite local `sufi_database` y tiene `schemaVersion == 9`. La FK `InventoryMovements.productId` usa `ON DELETE RESTRICT`. Las versiones 4, 5 y 6 agregan ejemplos mediante migraciones de datos; la versión 7 agregó marca, la versión 8 fecha de vencimiento nullable y la versión 9 preferencias persistentes. Las migraciones conservan registros existentes y omiten nombres de muestra ya presentes. `getProducts()` no repuebla una tabla vacía.

## Ajustes

Ajustes persiste preferencias locales mediante `AppSettings` y providers/controller de Riverpod. La interfaz integra tema, umbrales, formatos, cantidades, alertas Android, exportaciones CSV, respaldo/restauración SQLite y reinicio de datos con confirmación. La sección Acerca de muestra metadatos locales disponibles. No hay traducciones adicionales ni información de desarrollador/contacto configurada; la app no presenta esos datos como disponibles.

Android usa Kotlin DSL, AGP 9.1.1, Kotlin plugin 2.4.0 y wrapper Gradle 9.3.1. `compileSdk`, `minSdk` y `targetSdk` vienen de Flutter. El package ID es `com.example.sufi`; release usa firma debug.

## Pruebas y pendientes

La suite usa `flutter_test`; incluye pruebas puras de stock, pruebas in-memory de movimientos/migración y pruebas de formulario, clasificación, estimación y selección opcional. `test/widget_test.dart` solo monta la app, sin assertions funcionales generales. La hoja de compartir y los recorridos visuales requieren comprobación manual en emulador.

Settings es placeholder. No hay tablas de categorías o compras. La fuente de productos y movimientos es local; no se afirma cifrado, respaldo ni sincronización remota.
