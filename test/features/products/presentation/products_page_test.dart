import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sufi/features/products/domain/entities/product.dart';
import 'package:sufi/features/products/presentation/controllers/product_controller.dart';
import 'package:sufi/features/products/presentation/pages/products_page.dart';
import '../../../support/settings_fakes.dart';
import 'package:sufi/features/settings/presentation/controllers/app_settings_controller.dart';

void main() {
  testWidgets('no muestra el acceso a movimientos en la barra superior', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          productControllerProvider.overrideWith(_EmptyProductController.new),
          appSettingsControllerProvider.overrideWith(
            FakeAppSettingsController.new,
          ),
        ],
        child: const MaterialApp(home: ProductsPage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Productos'), findsOneWidget);
    expect(find.byTooltip('Historial de movimientos'), findsNothing);
  });
}

class _EmptyProductController extends ProductController {
  @override
  Future<List<Product>> build() async => [];
}
