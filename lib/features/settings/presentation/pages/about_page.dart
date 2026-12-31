import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/database/app_database.dart';

final packageInformationProvider = FutureProvider<PackageInfo>(
  (ref) => PackageInfo.fromPlatform(),
);

class AboutPage extends ConsumerWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final packageInfo = ref.watch(packageInformationProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Acerca de SUFI')),
      body: packageInfo.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => const Center(
          child: Text('No se pudo cargar la información de la aplicación.'),
        ),
        data: (info) => ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: Image.asset(
                'assets/images/logo/sufi.png',
                width: 112,
                height: 112,
                semanticLabel: 'Logotipo de SUFI',
              ),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text(
                'SUFI',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
            Center(
              child: Text(
                'Versión ${info.version} · compilación ${info.buildNumber}',
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Column(
                children: [
                  const ListTile(
                    title: Text('Desarrollador'),
                    subtitle: Text(
                      'No especificado en la configuración del proyecto.',
                    ),
                  ),
                  ListTile(
                    title: const Text('Esquema de base de datos'),
                    subtitle: Text('${AppDatabase.currentSchemaVersion}'),
                  ),
                  ListTile(
                    title: const Text('Política de privacidad'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _showPrivacyPolicy(context),
                  ),
                  ListTile(
                    title: const Text('Licencias de terceros'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => showLicensePage(
                      context: context,
                      applicationName: 'SUFI',
                      applicationVersion: info.version,
                    ),
                  ),
                  const ListTile(
                    title: Text('Soporte'),
                    subtitle: Text(
                      'No hay un contacto de soporte configurado en el proyecto.',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPrivacyPolicy(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Privacidad en SUFI'),
        content: const SingleChildScrollView(
          child: Text(
            'Los productos, existencias y movimientos se guardan en la base '
            'de datos local de este dispositivo. SUFI puede programar avisos '
            'locales en Android cuando se habilitan las notificaciones. '
            'Los archivos se exportan o comparten únicamente cuando la '
            'persona usuaria inicia esa acción. El proyecto no configura un '
            'servidor ni una dirección de soporte.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }
}
