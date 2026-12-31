import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sufi/features/dashboard/presentation/dashboard_statistics.dart';
import 'package:sufi/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:sufi/features/dashboard/presentation/providers/dashboard_statistics_provider.dart';
import 'package:sufi/features/inventory_movements/domain/entities/inventory_movement.dart';
import 'package:sufi/features/products/domain/entities/product.dart';
import 'package:sufi/shared/enums/movement_type.dart';
import 'package:sufi/features/settings/presentation/controllers/app_settings_controller.dart';
import '../../support/settings_fakes.dart';

void main() {
  testWidgets('muestra estadísticas y gráficos en pantalla estrecha', (
    tester,
  ) async {
    final today = DateTime.now();
    final products = [
      Product(
        id: 1,
        name: 'Arroz',
        currentQuantity: 8,
        optimalQuantity: 12,
        minimumQuantity: 3,
        price: 1500,
        unit: 'kg',
        isActive: true,
        createdAt: today,
        updatedAt: today,
      ),
    ];
    final statistics = calculateDashboardStatistics(
      products: products,
      movements: [
        InventoryMovement(
          id: 1,
          productId: 1,
          productName: 'Arroz',
          productUnit: 'kg',
          type: MovementType.exit,
          quantity: 2,
          previousStock: 10,
          newStock: 8,
          description: null,
          createdAt: today,
        ),
      ],
      now: today,
    );
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dashboardStatisticsProvider.overrideWith((ref) async => statistics),
          appSettingsControllerProvider.overrideWith(
            FakeAppSettingsController.new,
          ),
        ],
        child: const MaterialApp(home: DashboardPage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Estadísticas del inventario'), findsOneWidget);
    expect(find.text('Valor estimado'), findsOneWidget);
    expect(find.text('₡12000'), findsOneWidget);
    expect(find.text('Más existencias'), findsOneWidget);
    expect(find.text('Más salidas · últimos 30 días'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('muestra mensajes vacíos cuando no hay datos para graficar', (
    tester,
  ) async {
    final statistics = calculateDashboardStatistics(
      products: const <Product>[],
      movements: const <InventoryMovement>[],
      now: DateTime(2026, 6, 30),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dashboardStatisticsProvider.overrideWith((ref) async => statistics),
          appSettingsControllerProvider.overrideWith(
            FakeAppSettingsController.new,
          ),
        ],
        child: const MaterialApp(home: DashboardPage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('No hay existencias registradas.'), findsOneWidget);
    expect(
      find.text('No hay salidas registradas en este periodo.'),
      findsOneWidget,
    );
  });
}
