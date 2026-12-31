import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sufi/core/providers/core_providers.dart';
import 'package:sufi/features/dashboard/presentation/providers/dashboard_statistics_provider.dart';
import 'package:sufi/features/inventory_movements/domain/entities/inventory_movement.dart';
import 'package:sufi/features/inventory_movements/domain/repositories/inventory_movement_repository.dart';
import 'package:sufi/features/inventory_movements/domain/usecases/get_inventory_movements.dart';
import 'package:sufi/features/products/domain/entities/product.dart';
import 'package:sufi/features/products/presentation/controllers/product_controller.dart';
import 'package:sufi/shared/enums/movement_type.dart';
import 'package:sufi/features/settings/presentation/controllers/app_settings_controller.dart';
import '../../support/settings_fakes.dart';

void main() {
  test('consulta salidas desde los últimos 30 días', () async {
    final movementRepository = _FakeMovementRepository();
    final product = Product(
      id: 1,
      name: 'Arroz',
      currentQuantity: 5,
      optimalQuantity: 10,
      minimumQuantity: 2,
      price: 100,
      unit: 'kg',
      isActive: true,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );
    final container = ProviderContainer(
      overrides: [
        productControllerProvider.overrideWith(
          () => _FakeProductController([product]),
        ),
        getInventoryMovementsProvider.overrideWith(
          (ref) => GetInventoryMovements(movementRepository),
        ),
        appSettingsControllerProvider.overrideWith(
          FakeAppSettingsController.new,
        ),
      ],
    );
    addTearDown(container.dispose);

    final statistics = await container.read(dashboardStatisticsProvider.future);
    final filters = movementRepository.filters!;
    final today = DateTime.now();
    final firstDay = DateTime(
      today.year,
      today.month,
      today.day,
    ).subtract(const Duration(days: 29));

    expect(statistics.products, [product]);
    expect(filters.type, MovementType.exit);
    expect(
      DateTime(
        filters.fromDate!.year,
        filters.fromDate!.month,
        filters.fromDate!.day,
      ),
      firstDay,
    );
    expect(
      DateTime(
        filters.toDate!.year,
        filters.toDate!.month,
        filters.toDate!.day,
      ),
      DateTime(today.year, today.month, today.day),
    );
  });
}

class _FakeProductController extends ProductController {
  final List<Product> products;

  _FakeProductController(this.products);

  @override
  Future<List<Product>> build() async => products;
}

class _FakeMovementRepository implements InventoryMovementRepository {
  InventoryMovementFilters? filters;

  @override
  Future<List<InventoryMovement>> getMovements(
    InventoryMovementFilters filters,
  ) async {
    this.filters = filters;
    return [];
  }

  @override
  Future<InventoryMovement?> getMovementById(int id) async => null;

  @override
  Future<InventoryMovement> register(InventoryMovementRequest request) {
    throw UnimplementedError();
  }
}
