import '../../domain/entities/app_settings.dart';
import '../../domain/entities/storage_summary.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_local_data_source.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDataSource localDataSource;

  const SettingsRepositoryImpl(this.localDataSource);

  @override
  Future<AppSettings> getSettings() => localDataSource.getSettings();

  @override
  Future<void> saveSettings(AppSettings settings) {
    settings.validate();
    return localDataSource.saveSettings(settings);
  }

  @override
  Future<void> recordBackup({
    required DateTime createdAt,
    required String fileName,
    required int sizeBytes,
  }) {
    return localDataSource.recordBackup(
      createdAt: createdAt,
      fileName: fileName,
      sizeBytes: sizeBytes,
    );
  }

  @override
  Future<StorageSummary> getStorageSummary() {
    return localDataSource.getStorageSummary();
  }

  @override
  Future<void> resetInventoryData() => localDataSource.resetInventoryData();
}
