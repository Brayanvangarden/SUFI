import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sufi/core/database/app_database.dart';
import 'package:sufi/core/providers/core_providers.dart';
import 'package:sufi/features/inventory_movements/data/datasources/inventory_movement_local_data_source.dart';
import 'package:sufi/features/inventory_movements/domain/entities/inventory_movement.dart';
import 'package:sufi/features/inventory_movements/domain/errors/inventory_movement_failure.dart';
import 'package:sufi/features/inventory_movements/domain/services/inventory_movement_calculator.dart';
import 'package:sufi/features/inventory_movements/presentation/controllers/inventory_movement_controller.dart';
import 'package:sufi/features/products/presentation/controllers/product_controller.dart';
import 'package:sufi/shared/enums/movement_type.dart';

void main() {
  late AppDatabase database;
  late InventoryMovementLocalDataSource dataSource;
  late int riceId;

  setUp(() async {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    dataSource = InventoryMovementLocalDataSource(
      database,
      const InventoryMovementCalculator(),
    );
    final products = await database.select(database.products).get();
    riceId = products.singleWhere((product) => product.name == 'Arroz').id;
  });

  tearDown(() async {
    await database.close();
  });

  InventoryMovementRequest request({
    MovementType type = MovementType.entry,
    double quantity = 2,
    String? description,
    DateTime? createdAt,
    int? productId,
  }) {
    return InventoryMovementRequest(
      productId: productId ?? riceId,
      type: type,
      quantity: quantity,
      description: description,
      createdAt: createdAt ?? DateTime(2026, 12, 29, 12),
    );
  }

  Future<double> riceStock() async {
    final query = database.select(database.products)
      ..where((product) => product.id.equals(riceId));
    return (await query.getSingle()).currentQuantity;
  }

  test('entrada registra movimiento y aumenta existencias', () async {
    final movement = await dataSource.register(request(quantity: 3));

    expect(movement.type, MovementType.entry);
    expect(movement.quantity, 3);
    expect(movement.previousStock, 8);
    expect(movement.newStock, 11);
    expect(await riceStock(), 11);
  });

  test('salida registra movimiento y reduce existencias', () async {
    final movement = await dataSource.register(
      request(type: MovementType.exit, quantity: 3),
    );

    expect(movement.previousStock, 8);
    expect(movement.newStock, 5);
    expect(await riceStock(), 5);
  });

  test('salidas simultáneas no descuentan dos veces el mismo stock', () async {
    final attempts = await Future.wait(
      List.generate(2, (_) async {
        try {
          await dataSource.register(
            request(type: MovementType.exit, quantity: 5),
          );
          return true;
        } on InventoryMovementFailure {
          return false;
        }
      }),
    );

    expect(attempts.where((succeeded) => succeeded), hasLength(1));
    expect(await riceStock(), 3);
    expect(
      await database.select(database.inventoryMovements).get(),
      hasLength(1),
    );
  });

  test('rechaza una salida mayor al stock y conserva la existencia', () async {
    await expectLater(
      dataSource.register(request(type: MovementType.exit, quantity: 9)),
      throwsA(
        isA<InventoryMovementFailure>().having(
          (failure) => failure.reason,
          'reason',
          InventoryMovementFailureReason.insufficientStock,
        ),
      ),
    );

    expect(await riceStock(), 8);
    expect(await database.select(database.inventoryMovements).get(), isEmpty);
  });

  test('rechaza cantidad cero', () async {
    await expectLater(
      dataSource.register(request(quantity: 0)),
      throwsA(isA<InventoryMovementFailure>()),
    );
    expect(await riceStock(), 8);
  });

  test('rechaza cantidad negativa', () async {
    await expectLater(
      dataSource.register(request(type: MovementType.exit, quantity: -1)),
      throwsA(isA<InventoryMovementFailure>()),
    );
    expect(await riceStock(), 8);
  });

  test('ajuste registra diferencia positiva cuando aumenta stock', () async {
    final movement = await dataSource.register(
      request(
        type: MovementType.adjustment,
        quantity: 10.5,
        description: 'Conteo físico',
      ),
    );

    expect(movement.quantity, 2.5);
    expect(movement.previousStock, 8);
    expect(movement.newStock, 10.5);
    expect(await riceStock(), 10.5);
  });

  test('ajuste registra diferencia positiva cuando reduce stock', () async {
    final movement = await dataSource.register(
      request(
        type: MovementType.adjustment,
        quantity: 3,
        description: 'Conteo físico',
      ),
    );

    expect(movement.quantity, 5);
    expect(movement.previousStock, 8);
    expect(movement.newStock, 3);
    expect(await riceStock(), 3);
  });

  test('ajuste sin diferencia no crea movimiento ni modifica stock', () async {
    await expectLater(
      dataSource.register(
        request(
          type: MovementType.adjustment,
          quantity: 8,
          description: 'Conteo físico',
        ),
      ),
      throwsA(
        isA<InventoryMovementFailure>().having(
          (failure) => failure.reason,
          'reason',
          InventoryMovementFailureReason.noStockChange,
        ),
      ),
    );

    expect(await riceStock(), 8);
    expect(await database.select(database.inventoryMovements).get(), isEmpty);
  });

  test('ajuste requiere un motivo', () async {
    await expectLater(
      dataSource.register(request(type: MovementType.adjustment, quantity: 10)),
      throwsA(
        isA<InventoryMovementFailure>().having(
          (failure) => failure.reason,
          'reason',
          InventoryMovementFailureReason.adjustmentReasonRequired,
        ),
      ),
    );
    expect(await riceStock(), 8);
    expect(await database.select(database.inventoryMovements).get(), isEmpty);
  });

  test(
    'historial aplica filtros y ordena del más reciente al más antiguo',
    () async {
      final older = await dataSource.register(
        request(quantity: 1, createdAt: DateTime(2026, 12, 20)),
      );
      final newer = await dataSource.register(
        request(
          type: MovementType.exit,
          quantity: 1,
          description: 'Consumo',
          createdAt: DateTime(2026, 12, 23),
        ),
      );
      final products = await database.select(database.products).get();
      final beans = products.singleWhere(
        (product) => product.name == 'Frijoles',
      );
      final beansMovement = await dataSource.register(
        request(
          productId: beans.id,
          quantity: 1,
          createdAt: DateTime(2026, 12, 22),
        ),
      );

      final all = await dataSource.getMovements(
        const InventoryMovementFilters(),
      );
      final byProduct = await dataSource.getMovements(
        InventoryMovementFilters(productId: beans.id),
      );
      final byType = await dataSource.getMovements(
        const InventoryMovementFilters(type: MovementType.exit),
      );
      final byDate = await dataSource.getMovements(
        InventoryMovementFilters(
          fromDate: DateTime(2026, 12, 23),
          toDate: DateTime(2026, 12, 23),
        ),
      );

      expect(all.map((movement) => movement.id), [
        newer.id,
        beansMovement.id,
        older.id,
      ]);
      expect(byProduct.single.id, beansMovement.id);
      expect(byType.single.id, newer.id);
      expect(byDate.single.id, newer.id);
    },
  );

  test('movimiento y stock quedan registrados de forma consistente', () async {
    final movement = await dataSource.register(request(quantity: 4));
    final storedMovements = await database
        .select(database.inventoryMovements)
        .get();

    expect(storedMovements, hasLength(1));
    expect(storedMovements.single.id, movement.id);
    expect(await riceStock(), movement.newStock);
  });

  test('no permite borrar un producto que conserva historial', () async {
    await dataSource.register(request(quantity: 1));

    await expectLater(
      (database.delete(
        database.products,
      )..where((product) => product.id.equals(riceId))).go(),
      throwsA(anything),
    );

    expect(await riceStock(), 9);
    expect(
      await database.select(database.inventoryMovements).get(),
      hasLength(1),
    );
  });

  test(
    'migración desde versión 2 conserva productos y crea historial vacío',
    () async {
      await database.close();
      final legacyDatabase = AppDatabase.forTesting(
        NativeDatabase.memory(
          setup: (rawDatabase) {
            rawDatabase.execute('''
            CREATE TABLE products (
              id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
              name TEXT NOT NULL,
              description TEXT,
              category_id INTEGER,
              current_quantity REAL NOT NULL,
              optimal_quantity REAL NOT NULL,
              minimum_quantity REAL NOT NULL,
              price INTEGER NOT NULL,
              unit TEXT NOT NULL,
              is_active INTEGER NOT NULL DEFAULT 1,
              created_at INTEGER NOT NULL,
              updated_at INTEGER NOT NULL
            )
          ''');
            rawDatabase.execute('''
            INSERT INTO products (
              id, name, current_quantity, optimal_quantity, minimum_quantity,
              price, unit, created_at, updated_at
            ) VALUES (42, 'Producto existente', 4, 8, 2, 1000, 'unidad', 1, 1)
          ''');
            rawDatabase.execute('PRAGMA user_version = 2');
          },
        ),
      );
      database = legacyDatabase;

      final migratedProducts = await legacyDatabase
          .select(legacyDatabase.products)
          .get();
      final movements = await legacyDatabase
          .select(legacyDatabase.inventoryMovements)
          .get();

      expect(migratedProducts, hasLength(1));
      expect(migratedProducts.single.id, 42);
      expect(migratedProducts.single.name, 'Producto existente');
      expect(migratedProducts.single.currentQuantity, 4);
      expect(movements, isEmpty);
    },
  );

  test('un error al insertar movimiento revierte el cambio de stock', () async {
    await database.customStatement('''
      CREATE TRIGGER reject_inventory_movement
      BEFORE INSERT ON inventory_movements
      BEGIN
        SELECT RAISE(ABORT, 'forced movement insert failure');
      END;
    ''');

    await expectLater(
      dataSource.register(request(quantity: 4)),
      throwsA(anything),
    );

    expect(await riceStock(), 8);
    expect(await database.select(database.inventoryMovements).get(), isEmpty);
  });

  test(
    'registrar movimiento actualiza el producto observado por Riverpod',
    () async {
      final container = ProviderContainer(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
      );
      addTearDown(container.dispose);
      final subscription = container.listen(
        productControllerProvider,
        (_, _) {},
      );
      addTearDown(subscription.close);

      final before = await container.read(productControllerProvider.future);
      expect(
        before.singleWhere((product) => product.id == riceId).currentQuantity,
        8,
      );

      await container
          .read(registerInventoryMovementControllerProvider.notifier)
          .register(request(quantity: 2));

      final after = await container.read(productControllerProvider.future);
      expect(
        after.singleWhere((product) => product.id == riceId).currentQuantity,
        10,
      );
    },
  );
}
