import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../features/products/data/tables/products_table.dart';
import '../../features/inventory_movements/data/tables/inventory_movements_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Products, InventoryMovements])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
      await _insertSampleProducts();
    },
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await _insertSampleProducts();
      }
      if (from < 3) {
        await migrator.createTable(inventoryMovements);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  Future<void> _insertSampleProducts() async {
    final now = DateTime.now();
    await batch((batch) {
      batch.insertAll(products, [
        ProductsCompanion.insert(
          name: 'Arroz',
          description: const Value('Arroz blanco por kilogramo.'),
          currentQuantity: 8,
          optimalQuantity: 12,
          minimumQuantity: 3,
          price: 1500,
          unit: 'kg',
          createdAt: now,
          updatedAt: now,
        ),
        ProductsCompanion.insert(
          name: 'Frijoles',
          description: const Value('Frijoles rojos por kilogramo.'),
          currentQuantity: 5,
          optimalQuantity: 10,
          minimumQuantity: 2,
          price: 1800,
          unit: 'kg',
          createdAt: now,
          updatedAt: now,
        ),
        ProductsCompanion.insert(
          name: 'Jabón',
          description: const Value('Jabón de baño en barra.'),
          currentQuantity: 6,
          optimalQuantity: 12,
          minimumQuantity: 3,
          price: 900,
          unit: 'unidad',
          createdAt: now,
          updatedAt: now,
        ),
      ]);
    });
  }
}

QueryExecutor _openConnection() {
  return driftDatabase(name: 'sufi_database');
}
