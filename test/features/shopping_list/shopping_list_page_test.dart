import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sufi/features/products/domain/entities/product.dart';
import 'package:sufi/features/products/presentation/controllers/product_controller.dart';
import 'package:sufi/features/shopping_list/presentation/pages/shopping_list_page.dart';
import 'package:sufi/features/settings/domain/entities/app_settings.dart';
import 'package:sufi/features/settings/presentation/controllers/app_settings_controller.dart';

import '../../support/settings_fakes.dart';

void main() {
  Product product({
    required int id,
    required String name,
    required double current,
    required double minimum,
    required double optimal,
    required int price,
    String? brand,
  }) => Product(
    id: id,
    name: name,
    currentQuantity: current,
    minimumQuantity: minimum,
    optimalQuantity: optimal,
    price: price,
    brand: brand,
    unit: 'kg',
    isActive: true,
    createdAt: DateTime(2026),
    updatedAt: DateTime(2026),
  );

  testWidgets(
    'opcionales inician desmarcados y no suman hasta seleccionarlos',
    (tester) async {
      final products = [
        product(
          id: 1,
          name: 'Hace falta',
          current: 0,
          minimum: 1,
          optimal: 1,
          price: 5,
          brand: 'Del Campo',
        ),
        product(
          id: 2,
          name: 'Opcional',
          current: 1,
          minimum: 1,
          optimal: 5,
          price: 7,
        ),
      ];

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            productControllerProvider.overrideWith(
              () => _FakeProductController(products),
            ),
            appSettingsControllerProvider.overrideWith(
              () => FakeAppSettingsController(
                initialSettings: const AppSettings(criticalStockPercent: 10),
              ),
            ),
          ],
          child: const MaterialApp(home: ShoppingListPage()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Marca: Del Campo'), findsOneWidget);

      final optionalTile = tester.widget<CheckboxListTile>(
        find.byType(CheckboxListTile),
      );
      expect(optionalTile.value, isFalse);
      await tester.scrollUntilVisible(
        find.text('Total seleccionado'),
        220,
        scrollable: find.byType(Scrollable),
      );
      await tester.pumpAndSettle();
      expect(find.text('Total seleccionado'), findsOneWidget);
      expect(find.text('₡5'), findsWidgets);

      await tester.scrollUntilVisible(
        find.byType(CheckboxListTile),
        -220,
        scrollable: find.byType(Scrollable),
      );
      await tester.tap(find.byType(CheckboxListTile));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Total seleccionado'),
        220,
        scrollable: find.byType(Scrollable),
      );
      await tester.pumpAndSettle();
      expect(find.text('₡33'), findsOneWidget);
    },
  );
}

class _FakeProductController extends ProductController {
  final List<Product> products;

  _FakeProductController(this.products);

  @override
  Future<List<Product>> build() async => products;
}
