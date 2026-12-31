import 'package:drift/drift.dart';

@DataClassName('StoredAppSettings')
class AppSettings extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get homeName => text().withDefault(const Constant('Mi hogar'))();

  TextColumn get preferredUnit =>
      text().withDefault(const Constant('unidad'))();

  TextColumn get dateFormat =>
      text().withDefault(const Constant('dd/MM/yyyy'))();

  TextColumn get themeMode => text().withDefault(const Constant('system'))();

  BoolColumn get inventoryAlertsEnabled =>
      boolean().withDefault(const Constant(false))();

  IntColumn get lowStockPercent => integer().withDefault(const Constant(60))();

  IntColumn get criticalStockPercent =>
      integer().withDefault(const Constant(25))();

  BoolColumn get outOfStockFirst =>
      boolean().withDefault(const Constant(true))();

  BoolColumn get allowDecimalQuantities =>
      boolean().withDefault(const Constant(true))();

  BoolColumn get notifyOutOfStockProducts =>
      boolean().withDefault(const Constant(true))();

  BoolColumn get notifyBelowMinimumProducts =>
      boolean().withDefault(const Constant(true))();

  BoolColumn get shoppingListReminder =>
      boolean().withDefault(const Constant(false))();

  BoolColumn get periodicRestockSummary =>
      boolean().withDefault(const Constant(false))();

  DateTimeColumn get lastBackupAt => dateTime().nullable()();

  TextColumn get lastBackupName => text().nullable()();

  IntColumn get lastBackupSizeBytes => integer().nullable()();
}
