enum AppThemeMode { system, light, dark }

enum AppDateFormat {
  dayMonthYear('dd/MM/yyyy'),
  yearMonthDay('yyyy-MM-dd'),
  monthDayYear('MM/dd/yyyy');

  const AppDateFormat(this.pattern);

  final String pattern;
}

class AppSettings {
  final String homeName;
  final String preferredUnit;
  final AppDateFormat dateFormat;
  final AppThemeMode themeMode;
  final bool inventoryAlertsEnabled;
  final int lowStockPercent;
  final int criticalStockPercent;
  final bool outOfStockFirst;
  final bool allowDecimalQuantities;
  final bool notifyOutOfStockProducts;
  final bool notifyBelowMinimumProducts;
  final bool shoppingListReminder;
  final bool periodicRestockSummary;
  final DateTime? lastBackupAt;
  final String? lastBackupName;
  final int? lastBackupSizeBytes;

  const AppSettings({
    this.homeName = 'Mi hogar',
    this.preferredUnit = 'unidad',
    this.dateFormat = AppDateFormat.dayMonthYear,
    this.themeMode = AppThemeMode.system,
    this.inventoryAlertsEnabled = false,
    this.lowStockPercent = 60,
    this.criticalStockPercent = 25,
    this.outOfStockFirst = true,
    this.allowDecimalQuantities = true,
    this.notifyOutOfStockProducts = true,
    this.notifyBelowMinimumProducts = true,
    this.shoppingListReminder = false,
    this.periodicRestockSummary = false,
    this.lastBackupAt,
    this.lastBackupName,
    this.lastBackupSizeBytes,
  });

  AppSettings copyWith({
    String? homeName,
    String? preferredUnit,
    AppDateFormat? dateFormat,
    AppThemeMode? themeMode,
    bool? inventoryAlertsEnabled,
    int? lowStockPercent,
    int? criticalStockPercent,
    bool? outOfStockFirst,
    bool? allowDecimalQuantities,
    bool? notifyOutOfStockProducts,
    bool? notifyBelowMinimumProducts,
    bool? shoppingListReminder,
    bool? periodicRestockSummary,
    DateTime? lastBackupAt,
    String? lastBackupName,
    int? lastBackupSizeBytes,
    bool clearLastBackup = false,
  }) {
    return AppSettings(
      homeName: homeName ?? this.homeName,
      preferredUnit: preferredUnit ?? this.preferredUnit,
      dateFormat: dateFormat ?? this.dateFormat,
      themeMode: themeMode ?? this.themeMode,
      inventoryAlertsEnabled:
          inventoryAlertsEnabled ?? this.inventoryAlertsEnabled,
      lowStockPercent: lowStockPercent ?? this.lowStockPercent,
      criticalStockPercent: criticalStockPercent ?? this.criticalStockPercent,
      outOfStockFirst: outOfStockFirst ?? this.outOfStockFirst,
      allowDecimalQuantities:
          allowDecimalQuantities ?? this.allowDecimalQuantities,
      notifyOutOfStockProducts:
          notifyOutOfStockProducts ?? this.notifyOutOfStockProducts,
      notifyBelowMinimumProducts:
          notifyBelowMinimumProducts ?? this.notifyBelowMinimumProducts,
      shoppingListReminder: shoppingListReminder ?? this.shoppingListReminder,
      periodicRestockSummary:
          periodicRestockSummary ?? this.periodicRestockSummary,
      lastBackupAt: clearLastBackup ? null : lastBackupAt ?? this.lastBackupAt,
      lastBackupName: clearLastBackup
          ? null
          : lastBackupName ?? this.lastBackupName,
      lastBackupSizeBytes: clearLastBackup
          ? null
          : lastBackupSizeBytes ?? this.lastBackupSizeBytes,
    );
  }

  void validate() {
    final normalizedHomeName = homeName.trim();
    if (normalizedHomeName.isEmpty || normalizedHomeName.length > 60) {
      throw const FormatException(
        'El nombre debe tener entre 1 y 60 caracteres.',
      );
    }
    if (lowStockPercent < 1 ||
        lowStockPercent > 100 ||
        criticalStockPercent < 1 ||
        criticalStockPercent >= lowStockPercent) {
      throw const FormatException(
        'El nivel crítico debe ser mayor que 0 y menor que el nivel bajo.',
      );
    }
    if (!supportedInventoryUnits.contains(preferredUnit)) {
      throw const FormatException('La unidad predeterminada no es válida.');
    }
    if (lastBackupSizeBytes != null && lastBackupSizeBytes! < 0) {
      throw const FormatException('El tamaño de la copia no es válido.');
    }
  }
}

const supportedInventoryUnits = <String>[
  'unidad',
  'kg',
  'g',
  'L',
  'mL',
  'paquete',
  'caja',
  'bolsa',
];
