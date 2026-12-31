import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sufi/features/settings/domain/entities/app_settings.dart';
import 'package:sufi/features/settings/presentation/controllers/app_settings_controller.dart';

class FakeAppSettingsController extends AppSettingsController {
  final AppSettings initialSettings;

  FakeAppSettingsController({
    this.initialSettings = const AppSettings(),
  });

  @override
  Future<AppSettings> build() async => initialSettings;

  @override
  Future<void> saveSettings(AppSettings settings) async {
    state = AsyncData(settings);
  }
}
