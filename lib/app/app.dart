import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'router/app_router.dart';
import 'theme/app_theme.dart';
import '../features/settings/domain/entities/app_settings.dart';
import '../features/settings/presentation/controllers/app_settings_controller.dart';
import '../features/settings/presentation/providers/inventory_notification_sync_provider.dart';

class SufiApp extends ConsumerWidget {
  const SufiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsControllerProvider).asData?.value;
    ref.watch(inventoryNotificationSyncProvider);
    return MaterialApp.router(
      title: 'Sufi',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: switch (settings?.themeMode ?? AppThemeMode.system) {
        AppThemeMode.system => ThemeMode.system,
        AppThemeMode.light => ThemeMode.light,
        AppThemeMode.dark => ThemeMode.dark,
      },
      locale: const Locale('es', 'CR'),
      supportedLocales: const [Locale('es', 'CR')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      routerConfig: appRouter,
    );
  }
}
