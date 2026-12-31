import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sufi/features/settings/domain/services/inventory_notification_scheduler.dart';
import 'package:sufi/features/settings/presentation/controllers/app_settings_controller.dart';
import 'package:sufi/features/settings/presentation/pages/settings_page.dart';
import 'package:sufi/features/settings/presentation/providers/inventory_notification_sync_provider.dart';

import '../../../support/settings_fakes.dart';

void main() {
  testWidgets('muestra preferencias y permite guardar el nombre', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appSettingsControllerProvider.overrideWith(
            FakeAppSettingsController.new,
          ),
          inventoryNotificationSyncProvider.overrideWith(
            (ref) async => InventoryNotificationStatus.disabled,
          ),
        ],
        child: const MaterialApp(home: SettingsPage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Ajustes'), findsOneWidget);
    expect(find.text('Configuración general'), findsOneWidget);

    await tester.tap(find.text('Configuración general'));
    await tester.pumpAndSettle();
    expect(find.text('Nombre del hogar o inventario'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Casa de prueba');
    await tester.ensureVisible(find.text('Guardar nombre'));
    await tester.tap(find.text('Guardar nombre'));
    await tester.pumpAndSettle();

    expect(find.text('Nombre guardado.'), findsOneWidget);
  });
}
