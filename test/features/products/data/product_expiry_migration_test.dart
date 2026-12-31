import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sufi/core/database/app_database.dart';

void main() {
  test(
    'migración desde versión 7 conserva productos y deja vencimiento vacío',
    () async {
      final database = AppDatabase.forTesting(
        NativeDatabase.memory(
          setup: (rawDatabase) {
            rawDatabase.execute('''
            CREATE TABLE products (
              id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
              name TEXT NOT NULL,
              description TEXT,
              brand TEXT,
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
            ) VALUES (42, 'Producto actual', 4, 8, 2, 1000, 'unidad', 1, 1)
          ''');
            rawDatabase.execute('PRAGMA user_version = 7');
          },
        ),
      );
      addTearDown(database.close);

      final products = await database.select(database.products).get();
      final migratedProduct = products.single;
      final schemaVersion = await database
          .customSelect('PRAGMA user_version')
          .getSingle();

      expect(products, hasLength(1));
      expect(migratedProduct.id, 42);
      expect(migratedProduct.name, 'Producto actual');
      expect(migratedProduct.currentQuantity, 4);
      expect(migratedProduct.expirationDate, isNull);
      expect(schemaVersion.data['user_version'], 9);
    },
  );
}
