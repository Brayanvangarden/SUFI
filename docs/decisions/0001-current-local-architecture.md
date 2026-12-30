# ADR-0001: persistencia local y estructura actual de productos

- Estado: antecedente histórico, complementado para movimientos por [ADR-0002](0002-inventory-movements.md).
- Contexto: Sufi necesita gestionar productos domésticos offline. El código usa Flutter, Drift/SQLite y Riverpod.
- Decisión observada entonces: `AppDatabase` era un provider compartido y `Products` la única tabla activa. La feature Products separaba Domain, Data y Presentation; las páginas de dashboard/lista consumían el provider de productos. La implementación de movimientos que extiende ese estado está documentada en ADR-0002.
- Consecuencias: CRUD de producto puede operar localmente sin backend. La lista se obtiene como Future y se refresca mediante invalidación. No existe persistencia independiente para movimientos o items de compra; `categoryId` carece de FK.
- Riesgos: los samples se insertan al crear/actualizar DB y datasource vuelve a sembrar si la tabla queda vacía. Para un producto real, revisar estrategia antes de quitar o cambiar muestras. `isActive` no se usa como filtro demostrado en listado.
- Evidencia: `lib/core/database/app_database.dart`, `lib/features/products/data/tables/products_table.dart`, `lib/features/products/data/datasources/product_local_datasource.dart`, `lib/core/providers/core_providers.dart`.
