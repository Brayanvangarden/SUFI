import 'dart:io';

import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart' as db;
import '../../../../core/database/app_database_file.dart';
import '../../domain/entities/app_settings.dart' as domain;
import '../../domain/entities/storage_summary.dart';

class SettingsLocalDataSource {
  final db.AppDatabase database;

  const SettingsLocalDataSource(this.database);

  Future<domain.AppSettings> getSettings() async {
    final row = await (database.select(
      database.appSettings,
    )..where((settings) => settings.id.equals(1))).getSingleOrNull();
    if (row == null) {
      throw StateError('No se encontró la configuración local de SUFI.');
    }
    final settings = _toEntity(row);
    settings.validate();
    return settings;
  }

  Future<void> saveSettings(domain.AppSettings settings) async {
    settings.validate();
    final companion = db.AppSettingsCompanion(
      id: const Value(1),
      homeName: Value(settings.homeName.trim()),
      preferredUnit: Value(settings.preferredUnit),
      dateFormat: Value(settings.dateFormat.pattern),
      themeMode: Value(settings.themeMode.name),
      inventoryAlertsEnabled: Value(settings.inventoryAlertsEnabled),
      lowStockPercent: Value(settings.lowStockPercent),
      criticalStockPercent: Value(settings.criticalStockPercent),
      outOfStockFirst: Value(settings.outOfStockFirst),
      allowDecimalQuantities: Value(settings.allowDecimalQuantities),
      notifyOutOfStockProducts: Value(settings.notifyOutOfStockProducts),
      notifyBelowMinimumProducts: Value(settings.notifyBelowMinimumProducts),
      shoppingListReminder: Value(settings.shoppingListReminder),
      periodicRestockSummary: Value(settings.periodicRestockSummary),
      lastBackupAt: Value(settings.lastBackupAt),
      lastBackupName: Value(settings.lastBackupName),
      lastBackupSizeBytes: Value(settings.lastBackupSizeBytes),
    );
    await database.into(database.appSettings).insertOnConflictUpdate(companion);
  }

  Future<void> recordBackup({
    required DateTime createdAt,
    required String fileName,
    required int sizeBytes,
  }) async {
    if (sizeBytes <= 0) {
      throw ArgumentError.value(sizeBytes, 'sizeBytes', 'Debe ser positivo.');
    }
    final changedRows =
        await (database.update(
          database.appSettings,
        )..where((settings) => settings.id.equals(1))).write(
          db.AppSettingsCompanion(
            lastBackupAt: Value(createdAt),
            lastBackupName: Value(fileName),
            lastBackupSizeBytes: Value(sizeBytes),
          ),
        );
    if (changedRows != 1) {
      throw StateError('No se pudo guardar la información de la copia.');
    }
  }

  Future<StorageSummary> getStorageSummary() async {
    final productCount = database.products.id.count();
    final productCountQuery = database.selectOnly(database.products)
      ..addColumns([productCount]);
    final products = await productCountQuery.getSingle();

    final movementCount = database.inventoryMovements.id.count();
    final movementCountQuery = database.selectOnly(database.inventoryMovements)
      ..addColumns([movementCount]);
    final movements = await movementCountQuery.getSingle();

    final settings = await getSettings();
    final databaseFile = await getAppDatabaseFile();
    var databaseSize = 0;
    for (final file in [
      databaseFile,
      File('${databaseFile.path}-wal'),
      File('${databaseFile.path}-shm'),
    ]) {
      if (await file.exists()) databaseSize += await file.length();
    }

    return StorageSummary(
      productCount: products.read(productCount) ?? 0,
      movementCount: movements.read(movementCount) ?? 0,
      databaseSizeBytes: databaseSize,
      lastBackupAt: settings.lastBackupAt,
      lastBackupName: settings.lastBackupName,
      lastBackupSizeBytes: settings.lastBackupSizeBytes,
    );
  }

  Future<void> resetInventoryData() async {
    await database.transaction(() async {
      await database.delete(database.inventoryMovements).go();
      await database.delete(database.products).go();
    });
  }

  domain.AppSettings _toEntity(db.StoredAppSettings row) {
    final dateFormat = domain.AppDateFormat.values.firstWhere(
      (format) => format.pattern == row.dateFormat,
      orElse: () => throw StateError('El formato de fecha guardado no existe.'),
    );
    final themeMode = domain.AppThemeMode.values.firstWhere(
      (mode) => mode.name == row.themeMode,
      orElse: () => throw StateError('El tema guardado no existe.'),
    );

    return domain.AppSettings(
      homeName: row.homeName,
      preferredUnit: row.preferredUnit,
      dateFormat: dateFormat,
      themeMode: themeMode,
      inventoryAlertsEnabled: row.inventoryAlertsEnabled,
      lowStockPercent: row.lowStockPercent,
      criticalStockPercent: row.criticalStockPercent,
      outOfStockFirst: row.outOfStockFirst,
      allowDecimalQuantities: row.allowDecimalQuantities,
      notifyOutOfStockProducts: row.notifyOutOfStockProducts,
      notifyBelowMinimumProducts: row.notifyBelowMinimumProducts,
      shoppingListReminder: row.shoppingListReminder,
      periodicRestockSummary: row.periodicRestockSummary,
      lastBackupAt: row.lastBackupAt,
      lastBackupName: row.lastBackupName,
      lastBackupSizeBytes: row.lastBackupSizeBytes,
    );
  }
}
