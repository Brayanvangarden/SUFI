import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sufi/app/app.dart';
import 'package:sufi/features/settings/presentation/controllers/app_settings_controller.dart';
import 'package:sufi/features/settings/presentation/providers/inventory_notification_sync_provider.dart';
import 'package:sufi/features/settings/domain/services/inventory_notification_scheduler.dart';

import 'support/settings_fakes.dart';

void main() {
  runApp(
    ProviderScope(
      overrides: [
        appSettingsControllerProvider.overrideWith(
          FakeAppSettingsController.new,
        ),
        inventoryNotificationSyncProvider.overrideWith(
          (ref) async => InventoryNotificationStatus.disabled,
        ),
      ],
      child: const SufiApp(),
    ),
  );
}
