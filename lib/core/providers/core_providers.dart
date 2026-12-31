import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/app_database.dart';
import '../database/app_database_session.dart';
import '../../features/settings/data/datasources/settings_local_data_source.dart';
import '../../features/settings/data/repositories/settings_repository_impl.dart';
import '../../features/settings/data/services/local_database_backup_service.dart';
import '../../features/settings/data/services/local_inventory_notification_scheduler.dart';
import '../../features/settings/domain/repositories/settings_repository.dart';
import '../../features/settings/domain/services/inventory_notification_scheduler.dart';
import '../../features/settings/domain/usecases/get_app_settings.dart';
import '../../features/settings/domain/usecases/save_app_settings.dart';
import '../../features/products/data/datasources/product_local_datasource.dart';
import '../../features/products/data/repositories/product_repository_impl.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../../features/products/domain/usecases/create_product.dart';
import '../../features/products/domain/usecases/archive_product.dart';
import '../../features/products/domain/usecases/get_product.dart';
import '../../features/products/domain/usecases/get_products.dart';
import '../../features/products/domain/usecases/update_product.dart';
import '../../features/products/domain/services/product_expiry_reminder.dart';
import '../../features/products/data/services/local_product_expiry_reminder.dart';
import '../../features/inventory_movements/data/datasources/inventory_movement_local_data_source.dart';
import '../../features/inventory_movements/data/repositories/inventory_movement_repository_impl.dart';
import '../../features/inventory_movements/domain/repositories/inventory_movement_repository.dart';
import '../../features/inventory_movements/domain/services/inventory_movement_calculator.dart';
import '../../features/inventory_movements/domain/usecases/get_inventory_movement.dart';
import '../../features/inventory_movements/domain/usecases/get_inventory_movements.dart';
import '../../features/inventory_movements/domain/usecases/register_inventory_movement.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  return ref.watch(appDatabaseSessionProvider).database;
});

final appDatabaseSessionProvider = Provider<AppDatabaseSession>((ref) {
  final session = AppDatabaseSession(AppDatabase());
  ref.onDispose(() => unawaited(session.close()));
  return session;
});

final settingsLocalDataSourceProvider = Provider<SettingsLocalDataSource>((
  ref,
) {
  return SettingsLocalDataSource(ref.watch(appDatabaseProvider));
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepositoryImpl(ref.watch(settingsLocalDataSourceProvider));
});

final getAppSettingsProvider = Provider<GetAppSettings>((ref) {
  return GetAppSettings(ref.watch(settingsRepositoryProvider));
});

final saveAppSettingsProvider = Provider<SaveAppSettings>((ref) {
  return SaveAppSettings(ref.watch(settingsRepositoryProvider));
});

final settingsStorageSummaryProvider = FutureProvider((ref) {
  return ref.watch(settingsRepositoryProvider).getStorageSummary();
});

final localDatabaseBackupServiceProvider = Provider<LocalDatabaseBackupService>(
  (ref) {
    return LocalDatabaseBackupService(ref.watch(appDatabaseProvider));
  },
);

final productLocalDataSourceProvider = Provider<ProductLocalDataSource>((ref) {
  final database = ref.watch(appDatabaseProvider);

  return ProductLocalDataSource(database);
});

final inventoryNotificationSchedulerProvider =
    Provider<InventoryNotificationScheduler>((ref) {
      return LocalInventoryNotificationScheduler();
    });

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  final localDataSource = ref.watch(productLocalDataSourceProvider);

  return ProductRepositoryImpl(localDataSource);
});

final createProductProvider = Provider<CreateProduct>((ref) {
  return CreateProduct(ref.watch(productRepositoryProvider));
});

final getProductProvider = Provider<GetProduct>((ref) {
  return GetProduct(ref.watch(productRepositoryProvider));
});

final getProductsProvider = Provider<GetProducts>((ref) {
  return GetProducts(ref.watch(productRepositoryProvider));
});

final updateProductProvider = Provider<UpdateProduct>((ref) {
  return UpdateProduct(ref.watch(productRepositoryProvider));
});

final archiveProductProvider = Provider<ArchiveProduct>((ref) {
  return ArchiveProduct(ref.watch(productRepositoryProvider));
});

final productExpiryReminderProvider = Provider<ProductExpiryReminder>((ref) {
  return LocalProductExpiryReminder();
});

final inventoryMovementCalculatorProvider =
    Provider<InventoryMovementCalculator>(
      (ref) => const InventoryMovementCalculator(),
    );

final inventoryMovementLocalDataSourceProvider =
    Provider<InventoryMovementLocalDataSource>((ref) {
      return InventoryMovementLocalDataSource(
        ref.watch(appDatabaseProvider),
        ref.watch(inventoryMovementCalculatorProvider),
      );
    });

final inventoryMovementRepositoryProvider =
    Provider<InventoryMovementRepository>((ref) {
      return InventoryMovementRepositoryImpl(
        ref.watch(inventoryMovementLocalDataSourceProvider),
      );
    });

final registerInventoryMovementProvider = Provider<RegisterInventoryMovement>((
  ref,
) {
  return RegisterInventoryMovement(
    ref.watch(inventoryMovementRepositoryProvider),
  );
});

final getInventoryMovementsProvider = Provider<GetInventoryMovements>((ref) {
  return GetInventoryMovements(ref.watch(inventoryMovementRepositoryProvider));
});

final getInventoryMovementProvider = Provider<GetInventoryMovement>((ref) {
  return GetInventoryMovement(ref.watch(inventoryMovementRepositoryProvider));
});
