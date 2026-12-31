import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sufi/core/database/app_database.dart';

void main() {
  test('migración desde v8 conserva productos y movimientos', () async {
    final database = AppDatabase.forTesting(
      NativeDatabase.memory(
        setup: (rawDatabase) {
          rawDatabase.execute('''
            CREATE TABLE products (
              id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
              name TEXT NOT NULL,
              description TEXT,
              brand TEXT,
              expiration_date INTEGER,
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
            CREATE TABLE inventory_movements (
              id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
              product_id INTEGER NOT NULL REFERENCES products(id),
              movement_type TEXT NOT NULL,
              quantity REAL NOT NULL,
              previous_stock REAL NOT NULL,
              new_stock REAL NOT NULL,
              description TEXT,
              created_at INTEGER NOT NULL
            )
          ''');
          rawDatabase.execute('''
            INSERT INTO products (
              id, name, current_quantity, optimal_quantity, minimum_quantity,
              price, unit, created_at, updated_at
            ) VALUES (42, 'Producto actual', 4, 8, 2, 1000, 'kg', 1, 1)
          ''');
          rawDatabase.execute('''
            INSERT INTO inventory_movements (
              id, product_id, movement_type, quantity, previous_stock,
              new_stock, created_at
            ) VALUES (7, 42, 'entry', 4, 0, 4, 1)
          ''');
          rawDatabase.execute('PRAGMA user_version = 8');
        },
      ),
    );
    addTearDown(database.close);

    final products = await database.select(database.products).get();
    final movements = await database.select(database.inventoryMovements).get();
    final settings = await database.select(database.appSettings).get();
    final version = await database
        .customSelect('PRAGMA user_version')
        .getSingle();

    expect(products, hasLength(1));
    expect(products.single.id, 42);
    expect(products.single.name, 'Producto actual');
    expect(products.single.expirationDate, isNull);
    expect(movements, hasLength(1));
    expect(movements.single.id, 7);
    expect(settings, hasLength(1));
    expect(settings.single.id, 1);
    expect(version.data['user_version'], 9);
  });
}
