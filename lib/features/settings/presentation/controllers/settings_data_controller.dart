import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../dashboard/presentation/providers/dashboard_statistics_provider.dart';
import '../../../inventory_movements/presentation/controllers/inventory_movement_controller.dart';
import '../../../products/domain/services/product_expiry_reminder.dart';
import '../../../products/presentation/controllers/product_controller.dart';
import '../../data/services/local_database_backup_service.dart';
import 'app_settings_controller.dart';

final settingsDataControllerProvider = Provider<SettingsDataController>((ref) {
  return SettingsDataController(ref);
});

class SettingsDataController {
  final Ref ref;

  const SettingsDataController(this.ref);

  Future<void> resetInventoryData() async {
    final products = await ref.read(productControllerProvider.future);
    final reminder = ref.read(productExpiryReminderProvider);
    for (final product in products) {
      final id = product.id;
      if (id == null) continue;
      final status = await reminder.cancel(id);
      if (status != ProductExpiryReminderStatus.cancelled &&
          status != ProductExpiryReminderStatus.unsupportedPlatform) {
        throw StateError(
          'No se pudieron cancelar los recordatorios de vencimiento.',
        );
      }
    }

    await ref.read(settingsRepositoryProvider).resetInventoryData();
    _invalidateInventoryViews();
  }

  Future<void> restoreBackup(Uint8List bytes) async {
    final session = ref.read(appDatabaseSessionProvider);
    final backupService = ref.read(localDatabaseBackupServiceProvider);
    late final DatabaseRestoreTransaction transaction;
    try {
      transaction = await backupService.installBackup(bytes, session: session);
    } on Object {
      ref.invalidate(appDatabaseSessionProvider);
      await _reopenAndValidateDatabase();
      rethrow;
    }

    var committed = false;
    try {
      ref.invalidate(appDatabaseSessionProvider);
      await _reopenAndValidateDatabase();
      await transaction.commit();
      committed = true;
      _invalidateInventoryViews();
      ref.invalidate(appSettingsControllerProvider);
      ref.invalidate(settingsStorageSummaryProvider);
    } on Object {
      if (!committed) {
        final activeSession = ref.read(appDatabaseSessionProvider);
        await transaction.rollback(activeSession);
        ref.invalidate(appDatabaseSessionProvider);
        await _reopenAndValidateDatabase();
      }
      rethrow;
    }
  }

  Future<void> _reopenAndValidateDatabase() async {
    final database = ref.read(appDatabaseProvider);
    await database.select(database.products).get();
    await database.select(database.inventoryMovements).get();
    await database.select(database.appSettings).getSingle();
  }

  void _invalidateInventoryViews() {
    ref.invalidate(productControllerProvider);
    ref.invalidate(allProductsControllerProvider);
    ref.invalidate(inventoryMovementHistoryProvider);
    ref.invalidate(inventoryMovementDetailProvider);
    ref.invalidate(dashboardStatisticsProvider);
    ref.invalidate(settingsStorageSummaryProvider);
  }
}
