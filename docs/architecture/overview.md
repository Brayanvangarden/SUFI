# Arquitectura real

## Estado observado

Proyecto Flutter con `lib/app`, `lib/core`, `lib/features` y `lib/shared`. `main.dart` monta `SufiApp` dentro de `ProviderScope`; la app usa `MaterialApp.router`, tema `AppTheme.light` y `appRouter`.

`products` e `inventory_movements` tienen capas Domain/Data/Presentation. Products tiene entidad `Product`, contrato de repositorio, cinco casos de uso CRUD/read, datasource local, implementación, controllers, formularios, cards y páginas. Inventory Movements contiene entidades/validación, contrato y casos de uso, datasource transaccional, providers/controllers e historial/formulario/detalle.

`inventory_movements` ahora implementa capas Domain/Data/Presentation para entradas, salidas, ajustes y consulta histórica. `dashboard`, `shopping_list`, `settings` y `splash` tienen presentación. Dashboard/Shopping List leen el provider de productos; Settings muestra un placeholder. No existe feature de categorías. `shared` contiene enums de stock/movimiento, calculador de stock y widgets compartidos.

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

Providers se componen en `lib/core/providers/core_providers.dart`. `ProductController` obtiene una lista Future; las mutaciones invalidan ese provider en páginas llamadoras. La datasource contiene CRUD y el comportamiento de datos de demostración vigente.

## Navegación

`GoRouter` inicia en `/splash`, que después de dos segundos navega a `/`. `StatefulShellRoute.indexedStack` presenta cuatro ramas declaradas: Inicio, Productos, Compras y Ajustes; `AppShell` expone esos cuatro destinos en el mismo orden. Crear/editar producto se anida bajo `/products`; el detalle usa navegación `MaterialPageRoute` desde la lista.

## Persistencia y plataforma

`AppDatabase` declara `Products` e `InventoryMovements`; `drift_flutter` abre una DB llamada `sufi_database`. Schema version actual: 3. La migración desde versión anterior crea la tabla de movimientos sin alterar Products. `InventoryMovements.productId` restringe el borrado de productos referenciados para preservar historial. El seed de productos demo existente permanece. `categoryId` es nullable sin tabla relacionada. Las migraciones de soporte `database_migrations.dart` y `database_tables.dart` están vacías.

## Configuración comprobada

- `pubspec.yaml`: Dart `^3.13.2`; Flutter y plugins proceden del SDK.
- `pubspec.lock`: límite Dart `>=3.13.2 <4.0.0`, Flutter `>=3.44.0`; Riverpod 3.4.3, Drift 2.34.4, drift_dev 2.34.6, drift_flutter 0.3.1, GoRouter 18.0.1 y material_ui 1.1.1.
- Log de IDE aportado en la conversación reportó Flutter 3.50.4 y Dart 3.14.4; no es una pin de toolchain del repo.
- Android usa Kotlin DSL; AGP 9.1.1, Kotlin plugin 2.4.0 y wrapper Gradle 9.3.1. `compileSdk`, `minSdk` y `targetSdk` vienen de Flutter. Java/Kotlin target 17. App ID actual `com.example.sufi`; release usa firma debug.

## Pendientes y deuda comprobable

- README anuncia categorías, notificaciones y cálculo de costo de compra que no están implementados como tales en código. La lista de compras observada filtra por stock; no existe entidad/tabla para compras.
- Settings es placeholder. No hay módulo separado de inventario/categorías.
- `widget_test.dart` solo monta la app; no aserta navegación o UI. Las pruebas de lógica cubren el calculador de stock y los flujos Data/Riverpod de movimientos, pero no widget tests de sus pantallas.
- `ProductForm` parsea cantidad/precio pero el parseo fallido retorna en silencio; no hay validación visible completa para rangos. Revisar solo si tarea lo incluye.
- Las fuentes revisadas tienen cadenas con mojibake (p. ej. acentos, `₡`); revisar encoding en una tarea acotada.
- Base local y operación offline se deducen de arquitectura/código; no se verificaron backup, cifrado ni políticas de privacidad.
