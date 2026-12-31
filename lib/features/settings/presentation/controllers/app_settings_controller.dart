import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/core_providers.dart';
import '../../domain/entities/app_settings.dart';

final appSettingsControllerProvider =
    AsyncNotifierProvider<AppSettingsController, AppSettings>(
      AppSettingsController.new,
    );

class AppSettingsController extends AsyncNotifier<AppSettings> {
  @override
  Future<AppSettings> build() {
    return ref.read(getAppSettingsProvider).call();
  }

  Future<void> saveSettings(AppSettings settings) async {
    settings.validate();
    await ref.read(saveAppSettingsProvider).call(settings);
    state = AsyncData(settings);
  }

  Future<void> recordBackup({
    required DateTime createdAt,
    required String fileName,
    required int sizeBytes,
  }) async {
    await ref
        .read(settingsRepositoryProvider)
        .recordBackup(
          createdAt: createdAt,
          fileName: fileName,
          sizeBytes: sizeBytes,
        );
    final currentSettings = state.asData?.value;
    if (currentSettings != null) {
      state = AsyncData(
        currentSettings.copyWith(
          lastBackupAt: createdAt,
          lastBackupName: fileName,
          lastBackupSizeBytes: sizeBytes,
        ),
      );
    }
    ref.invalidate(settingsStorageSummaryProvider);
  }
}
