import 'package:flutter_test/flutter_test.dart';
import 'package:sufi/features/settings/domain/entities/app_settings.dart';

void main() {
  test('configuración predeterminada es válida', () {
    const settings = AppSettings();

    expect(settings.homeName, 'Mi hogar');
    expect(settings.preferredUnit, 'unidad');
    expect(settings.themeMode, AppThemeMode.system);
    expect(settings.inventoryAlertsEnabled, isFalse);
    expect(() => settings.validate(), returnsNormally);
  });

  test('rechaza porcentajes críticos iguales o mayores que nivel bajo', () {
    const invalidSettings = AppSettings(
      lowStockPercent: 40,
      criticalStockPercent: 40,
    );

    expect(invalidSettings.validate, throwsFormatException);
  });

  test('rechaza nombre vacío y unidad no admitida', () {
    expect(const AppSettings(homeName: '  ').validate, throwsFormatException);
    expect(
      const AppSettings(preferredUnit: 'litro').validate,
      throwsFormatException,
    );
  });
}
