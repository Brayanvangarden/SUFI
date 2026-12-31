import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sufi/core/database/app_database.dart' hide Product;
import 'package:sufi/features/products/data/datasources/product_local_datasource.dart';
import 'package:sufi/features/products/domain/entities/product.dart';

void main() {
  test('guarda, actualiza y permite quitar la fecha de vencimiento', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final dataSource = ProductLocalDataSource(database);
    final now = DateTime(2026, 12, 30);
    final product = Product(
      name: 'Producto de prueba',
      currentQuantity: 2,
      optimalQuantity: 5,
      minimumQuantity: 1,
      price: 100,
      unit: 'unidad',
      isActive: true,
      createdAt: now,
      updatedAt: now,
    );

    final created = await dataSource.createProduct(product);
    expect(created.expirationDate, isNull);

    final withExpirationDate = await dataSource.updateProduct(
      created.copyWith(expirationDate: DateTime(2027, 1, 13)),
    );
    expect(withExpirationDate.expirationDate, DateTime(2027, 1, 13));

    final withoutExpirationDate = await dataSource.updateProduct(
      withExpirationDate.copyWith(clearExpirationDate: true),
    );
    expect(withoutExpirationDate.expirationDate, isNull);
  });
}
