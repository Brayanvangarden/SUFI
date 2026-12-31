import '../entities/app_settings.dart';
import '../repositories/settings_repository.dart';

class GetAppSettings {
  final SettingsRepository repository;

  const GetAppSettings(this.repository);

  Future<AppSettings> call() => repository.getSettings();
}
