import '../entities/app_settings.dart';
import '../entities/storage_summary.dart';

abstract interface class SettingsRepository {
  Future<AppSettings> getSettings();

  Future<void> saveSettings(AppSettings settings);

  Future<void> recordBackup({
    required DateTime createdAt,
    required String fileName,
    required int sizeBytes,
  });

  Future<StorageSummary> getStorageSummary();

  Future<void> resetInventoryData();
}
