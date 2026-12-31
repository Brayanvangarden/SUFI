import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../features/products/data/tables/products_table.dart';
import '../../features/inventory_movements/data/tables/inventory_movements_table.dart';
import '../../features/settings/data/tables/app_settings_table.dart';
import 'database_constants.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Products, InventoryMovements, AppSettings])
class AppDatabase extends _$AppDatabase {
  static const currentSchemaVersion = 9;

  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => currentSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
      await _insertSampleProducts();
      await _insertDefaultSettings();
    },
    onUpgrade: (migrator, from, to) async {
      if (from < 7) {
        await migrator.addColumn(products, products.brand);
      }
      if (from < 8) {
        await migrator.addColumn(products, products.expirationDate);
      }
      if (from < 9) {
        await migrator.createTable(appSettings);
        await _insertDefaultSettings();
      }
      if (from < 2) {
        await _insertSampleProducts();
      }
      if (from < 3) {
        await migrator.createTable(inventoryMovements);
      }
      if (from < 4) {
        await _insertAdditionalSampleProducts();
      }
      if (from < 5) {
        await _insertEverydaySampleProducts();
      }
      if (from < 6) {
        await _insertEverydaySampleProducts();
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
    await _insertAdditionalSampleProducts();
    await _insertEverydaySampleProducts();
  }

  Future<void> _insertDefaultSettings() async {
    await into(appSettings).insert(AppSettingsCompanion.insert());
  }

  Future<void> _insertAdditionalSampleProducts() async {
    await _insertSampleProductIfMissing(
      name: 'Leche',
      description: 'Leche para consumo diario.',
      currentQuantity: 0,
      optimalQuantity: 6,
      minimumQuantity: 2,
      price: 950,
      unit: 'L',
    );
    await _insertSampleProductIfMissing(
      name: 'Café',
      description: 'Café molido por bolsa.',
      currentQuantity: 0.5,
      optimalQuantity: 3,
      minimumQuantity: 1,
      price: 4500,
      unit: 'bolsa',
    );
    await _insertSampleProductIfMissing(
      name: 'Huevos',
      description: 'Huevos por cartón.',
      currentQuantity: 1,
      optimalQuantity: 6,
      minimumQuantity: 2,
      price: 1800,
      unit: 'cartón',
    );
    await _insertSampleProductIfMissing(
      name: 'Banano',
      description: 'Banano por kilogramo.',
      currentQuantity: 2,
      optimalQuantity: 8,
      minimumQuantity: 2,
      price: 1200,
      unit: 'kg',
    );
    await _insertSampleProductIfMissing(
      name: 'Tomates',
      description: 'Tomate fresco por kilogramo.',
      currentQuantity: 4,
      optimalQuantity: 11,
      minimumQuantity: 3,
      price: 1600,
      unit: 'kg',
    );
    await _insertSampleProductIfMissing(
      name: 'Pasta',
      description: 'Pasta seca por paquete.',
      currentQuantity: 3,
      optimalQuantity: 8,
      minimumQuantity: 2,
      price: 850,
      unit: 'paquete',
    );
  }

  Future<void> _insertEverydaySampleProducts() async {
    await _insertSampleProductIfMissing(
      name: 'Pañales',
      description: 'Pañales por paquete.',
      currentQuantity: 0,
      optimalQuantity: 8,
      minimumQuantity: 2,
      price: 6500,
      unit: 'paquete',
    );
    await _insertSampleProductIfMissing(
      name: 'Mantequilla',
      description: 'Mantequilla por unidad.',
      currentQuantity: 1,
      optimalQuantity: 6,
      minimumQuantity: 2,
      price: 1800,
      unit: 'unidad',
    );
    await _insertSampleProductIfMissing(
      name: 'Atún',
      description: 'Atún en lata.',
      currentQuantity: 2,
      optimalQuantity: 8,
      minimumQuantity: 2,
      price: 950,
      unit: 'lata',
    );
    await _insertSampleProductIfMissing(
      name: 'Gel de baño',
      description: 'Gel de baño por botella.',
      currentQuantity: 3,
      optimalQuantity: 8,
      minimumQuantity: 2,
      price: 2500,
      unit: 'botella',
    );
  }

  Future<void> _insertSampleProductIfMissing({
    required String name,
    required String description,
    required double currentQuantity,
    required double optimalQuantity,
    required double minimumQuantity,
    required int price,
    required String unit,
  }) async {
    final query = select(products)
      ..where((product) => product.name.equals(name));
    if (await query.getSingleOrNull() != null) return;

    final now = DateTime.now();
    await into(products).insert(
      ProductsCompanion.insert(
        name: name,
        description: Value(description),
        currentQuantity: currentQuantity,
        optimalQuantity: optimalQuantity,
        minimumQuantity: minimumQuantity,
        price: price,
        unit: unit,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }
}

QueryExecutor _openConnection() {
  return driftDatabase(name: appDatabaseName);
}
