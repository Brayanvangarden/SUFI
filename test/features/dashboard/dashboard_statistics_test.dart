import 'package:flutter_test/flutter_test.dart';
import 'package:sufi/features/dashboard/presentation/dashboard_statistics.dart';
import 'package:sufi/features/inventory_movements/domain/entities/inventory_movement.dart';
import 'package:sufi/features/products/domain/entities/product.dart';
import 'package:sufi/shared/enums/movement_type.dart';

void main() {
  final now = DateTime(2026, 6, 30, 12);

  Product product({
    required int id,
    required String name,
    required double quantity,
    required String unit,
    double minimum = 2,
    double optimal = 10,
    int price = 100,
    DateTime? expirationDate,
    bool isActive = true,
  }) {
    return Product(
      id: id,
      name: name,
      currentQuantity: quantity,
      optimalQuantity: optimal,
      minimumQuantity: minimum,
      price: price,
      unit: unit,
      isActive: isActive,
      expirationDate: expirationDate,
      createdAt: now,
      updatedAt: now,
    );
  }

  InventoryMovement movement({
    required int id,
    required int productId,
    required String productName,
    required String unit,
    required MovementType type,
    required double quantity,
    required DateTime createdAt,
  }) {
    return InventoryMovement(
      id: id,
      productId: productId,
      productName: productName,
      productUnit: unit,
      type: type,
      quantity: quantity,
      previousStock: 10,
      newStock: 10,
      description: null,
      createdAt: createdAt,
    );
  }

  test('calcula existencias, valor, estados y vencimientos activos', () {
    final statistics = calculateDashboardStatistics(
      products: [
        product(
          id: 1,
          name: 'Arroz',
          quantity: 10,
          unit: 'kg',
          price: 1000,
          expirationDate: DateTime(2026, 7, 30),
        ),
        product(
          id: 2,
          name: 'Leche',
          quantity: 5,
          unit: 'L',
          price: 500,
          expirationDate: DateTime(2026, 6, 30),
        ),
        product(id: 3, name: 'Agotado', quantity: 0, unit: 'unidad'),
        product(
          id: 6,
          name: 'Vencido',
          quantity: 2,
          unit: 'bolsa',
          price: 100,
          expirationDate: DateTime(2026, 6, 29),
        ),
        product(id: 4, name: 'Bajo', quantity: 1, unit: 'bolsa'),
        product(id: 5, name: 'Queda poco', quantity: 3, unit: 'caja'),
        product(
          id: 7,
          name: 'Archivado',
          quantity: 100,
          unit: 'unidad',
          isActive: false,
          expirationDate: DateTime(2026, 6, 29),
        ),
      ],
      movements: const [],
      now: now,
    );

    expect(statistics.mostInStock.map((item) => item.name), [
      'Arroz',
      'Leche',
      'Queda poco',
      'Vencido',
      'Bajo',
    ]);
    expect(statistics.estimatedInventoryValue, 13100);
    expect(statistics.outOfStockCount, 1);
    expect(statistics.lowStockCount, 1);
    expect(statistics.runningLowCount, 3);
    expect(statistics.expiredProductCount, 1);
    expect(statistics.expiringWithin30DaysCount, 2);
    expect(statistics.products, hasLength(6));
  });

  test('suma solo salidas de los últimos 30 días por producto', () {
    final statistics = calculateDashboardStatistics(
      products: [
        product(id: 1, name: 'Arroz', quantity: 10, unit: 'kg'),
        product(id: 2, name: 'Leche', quantity: 5, unit: 'L'),
      ],
      movements: [
        movement(
          id: 1,
          productId: 1,
          productName: 'Arroz',
          unit: 'kg',
          type: MovementType.exit,
          quantity: 3,
          createdAt: now,
        ),
        movement(
          id: 2,
          productId: 1,
          productName: 'Arroz',
          unit: 'kg',
          type: MovementType.exit,
          quantity: 4,
          createdAt: DateTime(2026, 6, 1, 10),
        ),
        movement(
          id: 3,
          productId: 2,
          productName: 'Leche',
          unit: 'L',
          type: MovementType.exit,
          quantity: 6,
          createdAt: now,
        ),
        movement(
          id: 4,
          productId: 1,
          productName: 'Arroz',
          unit: 'kg',
          type: MovementType.entry,
          quantity: 99,
          createdAt: now,
        ),
        movement(
          id: 5,
          productId: 2,
          productName: 'Leche',
          unit: 'L',
          type: MovementType.adjustment,
          quantity: 20,
          createdAt: now,
        ),
        movement(
          id: 6,
          productId: 2,
          productName: 'Leche',
          unit: 'L',
          type: MovementType.exit,
          quantity: 8,
          createdAt: DateTime(2026, 5, 31, 23, 59),
        ),
        movement(
          id: 7,
          productId: 1,
          productName: 'Arroz',
          unit: 'kg',
          type: MovementType.exit,
          quantity: 10,
          createdAt: DateTime(2026, 7, 1),
        ),
      ],
      now: now,
    );

    expect(
      statistics.mostOutflow
          .map((item) => (item.name, item.amount, item.unit))
          .toList(),
      [('Arroz', 7, 'kg'), ('Leche', 6, 'L')],
    );
  });

  test('calcula estados vacíos sin dividir ni sumar valores inexistentes', () {
    final statistics = calculateDashboardStatistics(
      products: const [],
      movements: const [],
      now: now,
    );

    expect(statistics.mostInStock, isEmpty);
    expect(statistics.mostOutflow, isEmpty);
    expect(statistics.estimatedInventoryValue, 0);
    expect(statistics.expiredProductCount, 0);
    expect(statistics.expiringWithin30DaysCount, 0);
  });
}
