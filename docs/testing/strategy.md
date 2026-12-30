# Estrategia de pruebas

## Estado actual

- `test/features/products/domain/stock_status_calculator_test.dart`: pruebas unitarias para agotado, bajo mínimo, en el mínimo y sobre el mínimo.
- `test/features/inventory_movements/inventory_movement_test.dart`: pruebas SQLite in-memory para entradas/salidas, validaciones, ajustes, filtros/orden, atomicidad, rollback, concurrencia, FK restrictiva y refresh de Riverpod.
- `test/widget_test.dart`: ejecuta `runApp` con `SufiApp`, no contiene expectativas funcionales y no verifica navegación/DB.
- Framework: `flutter_test`; lints desde `flutter_lints`.

## Enfoque recomendado

1. **Domain:** mantener pruebas puras para `StockStatusCalculator` y reglas futuras.
2. **Data/Drift:** usar `AppDatabase.forTesting` con executor in-memory para CRUD y migraciones; comprobar filas previas después de upgrade.
3. **Controllers:** sustituir providers por fake repository/use cases; verificar loading, data y error y sincronización tras CRUD.
4. **Widgets:** usar `ProviderScope` con overrides; comprobar estados vacíos, error, carga, formularios y feedback.
5. **Integración:** cubrir flujo crear → listar → editar → borrar y tabs principales en DB aislada si la feature ya es estable.

## Comandos

```powershell
flutter analyze
flutter test
flutter test test/features/products/domain/stock_status_calculator_test.dart
```

Registrar código de salida y resultado. No considerar un proceso iniciado como éxito. No medir ni afirmar porcentaje de cobertura sin herramienta/salida que lo soporte.
