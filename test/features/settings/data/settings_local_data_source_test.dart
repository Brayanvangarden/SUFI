import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sufi/core/database/app_database.dart';
import 'package:sufi/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:sufi/features/settings/domain/entities/app_settings.dart';

void main() {
  test('guarda y recupera preferencias al reabrir la base local', () async {
    final directory = await Directory.systemTemp.createTemp(
      'sufi-settings-test-',
    );
    final file = File(
      '${directory.path}${Platform.pathSeparator}settings.sqlite',
    );
    final firstDatabase = AppDatabase.forTesting(NativeDatabase(file));
    var firstDatabaseClosed = false;
    addTearDown(() async {
      if (!firstDatabaseClosed) await firstDatabase.close();
      await directory.delete(recursive: true);
    });
    final firstSource = SettingsLocalDataSource(firstDatabase);

    final defaults = await firstSource.getSettings();
    expect(defaults.themeMode, AppThemeMode.system);

    const saved = AppSettings(
      homeName: 'Despensa familiar',
      preferredUnit: 'kg',
      dateFormat: AppDateFormat.yearMonthDay,
      themeMode: AppThemeMode.dark,
      lowStockPercent: 70,
      criticalStockPercent: 30,
      allowDecimalQuantities: false,
    );
    await firstSource.saveSettings(saved);
    await firstDatabase.close();
    firstDatabaseClosed = true;

    final reopenedDatabase = AppDatabase.forTesting(NativeDatabase(file));
    addTearDown(reopenedDatabase.close);
    final recovered = await SettingsLocalDataSource(reopenedDatabase)
        .getSettings();

    expect(recovered.homeName, 'Despensa familiar');
    expect(recovered.preferredUnit, 'kg');
    expect(recovered.dateFormat, AppDateFormat.yearMonthDay);
    expect(recovered.themeMode, AppThemeMode.dark);
    expect(recovered.lowStockPercent, 70);
    expect(recovered.criticalStockPercent, 30);
    expect(recovered.allowDecimalQuantities, isFalse);
  });
}
