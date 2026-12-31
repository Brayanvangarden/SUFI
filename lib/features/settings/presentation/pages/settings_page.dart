import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../app/theme/app_dimensions.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../../shared/enums/stock_status.dart';
import '../../../../shared/utils/app_date_formatter.dart';
import '../../../inventory_movements/domain/entities/inventory_movement.dart';
import '../../../products/presentation/controllers/product_controller.dart';
import '../../../shopping_list/presentation/shopping_list_estimate.dart';
import '../../data/services/csv_exporter.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/entities/storage_summary.dart';
import '../../domain/services/inventory_notification_scheduler.dart';
import '../controllers/app_settings_controller.dart';
import '../controllers/settings_data_controller.dart';
import '../providers/inventory_notification_sync_provider.dart';
import 'about_page.dart';

class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  final _homeNameController = TextEditingController();
  final _homeNameFocus = FocusNode();
  bool _isBusy = false;

  @override
  void dispose() {
    _homeNameController.dispose();
    _homeNameFocus.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _saveSettings(
    AppSettings settings, {
    String? successMessage,
  }) async {
    try {
      await ref
          .read(appSettingsControllerProvider.notifier)
          .saveSettings(settings);
      if (successMessage != null) _showMessage(successMessage);
    } on FormatException catch (error) {
      _showMessage(error.message);
    } on Exception {
      _showMessage('No se pudo guardar la configuración.');
    }
  }

  Future<void> _saveHomeName(AppSettings settings) async {
    await _saveSettings(
      settings.copyWith(homeName: _homeNameController.text),
      successMessage: 'Nombre guardado.',
    );
  }

  Future<bool> _requestNotificationPermission() async {
    final status = await ref
        .read(inventoryNotificationSchedulerProvider)
        .requestPermission();
    if (status == InventoryNotificationStatus.scheduled) return true;
    _showMessage(_notificationStatusMessage(status));
    return false;
  }

  String _notificationStatusMessage(InventoryNotificationStatus status) =>
      switch (status) {
        InventoryNotificationStatus.scheduled =>
          'Permiso de notificaciones concedido.',
        InventoryNotificationStatus.disabled =>
          'Las notificaciones están desactivadas.',
        InventoryNotificationStatus.permissionDenied =>
          'Permite las notificaciones de SUFI en los ajustes de Android.',
        InventoryNotificationStatus.unsupportedPlatform =>
          'Los recordatorios locales están disponibles en Android.',
        InventoryNotificationStatus.failed =>
          'No se pudo configurar el permiso de notificaciones.',
      };

  Future<void> _setBusy(Future<void> Function() action) async {
    if (_isBusy) return;
    setState(() => _isBusy = true);
    try {
      await action();
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _createBackup() {
    return _setBusy(() async {
      try {
        final bytes = await ref
            .read(localDatabaseBackupServiceProvider)
            .createSnapshot();
        final fileName = _backupFileName(DateTime.now());
        final savedUri = await FilePicker.saveFile(
          fileName: fileName,
          bytes: bytes,
          mimeType: 'application/vnd.sqlite3',
          dialogTitle: 'Guardar copia de SUFI',
        );
        if (savedUri == null) {
          _showMessage('No se guardó la copia de seguridad.');
          return;
        }

        try {
          await ref
              .read(appSettingsControllerProvider.notifier)
              .recordBackup(
                createdAt: DateTime.now(),
                fileName: fileName,
                sizeBytes: bytes.length,
              );
          _showMessage('Copia de seguridad guardada correctamente.');
        } on Exception {
          _showMessage(
            'La copia se guardó, pero no se pudo actualizar su registro local.',
          );
        }
      } on FormatException catch (error) {
        _showMessage(error.message);
      } on Exception {
        _showMessage('No se pudo crear o guardar la copia de seguridad.');
      }
    });
  }

  Future<void> _restoreBackup() {
    return _setBusy(() async {
      try {
        final selected = await FilePicker.pickFile(
          dialogTitle: 'Seleccionar copia de SUFI',
          type: FileType.custom,
          allowedExtensions: const ['sqlite', 'db'],
        );
        if (selected == null) return;
        if (!mounted) return;

        final accepted = await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: const Text('Restaurar copia'),
            content: Text(
              'Se reemplazarán los productos, movimientos y preferencias '
              'actuales con el contenido de "${selected.name}". SUFI conservará '
              'una copia preventiva durante la operación.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: const Text('Cancelar'),
              ),
              FilledButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: const Text('Restaurar'),
              ),
            ],
          ),
        );
        if (accepted != true || !mounted) return;

        final bytes = await selected.readAsBytes();
        await ref.read(settingsDataControllerProvider).restoreBackup(bytes);
        _homeNameController.clear();
        _showMessage('Copia de SUFI restaurada correctamente.');
      } on FormatException catch (error) {
        _showMessage(error.message);
      } on Exception {
        _showMessage('No se pudo validar o restaurar la copia de seguridad.');
      }
    });
  }

  Future<void> _exportProducts() async {
    final products = await ref
        .read(getProductsProvider)
        .call(includeArchived: true);
    await _offerCsvExport(
      fileName: 'sufi_productos.csv',
      title: 'Productos SUFI',
      csv: const CsvExporter().products(products),
    );
  }

  Future<void> _exportMovements() async {
    final movements = await ref
        .read(getInventoryMovementsProvider)
        .call(const InventoryMovementFilters());
    final rows = movements.map(_movementExportRow).toList();
    await _offerCsvExport(
      fileName: 'sufi_movimientos.csv',
      title: 'Movimientos SUFI',
      csv: const CsvExporter().movements(rows),
    );
  }

  Future<void> _exportShoppingList(AppSettings settings) async {
    final products = await ref.read(productControllerProvider.future);
    final suggestions = buildShoppingListSuggestions(
      products,
      lowStockPercent: settings.lowStockPercent,
      criticalStockPercent: settings.criticalStockPercent,
    );
    final rows = suggestions
        .map(
          (suggestion) => ShoppingListExportRow(
            productName: suggestion.product.name,
            currentQuantity: suggestion.product.currentQuantity,
            suggestedQuantity: suggestion.quantity,
            unit: suggestion.product.unit,
            unitPrice: suggestion.product.price,
            subtotal: suggestion.subtotal,
            status: _stockStatusLabel(suggestion.status),
          ),
        )
        .toList();
    await _offerCsvExport(
      fileName: 'sufi_lista_sugerida.csv',
      title: 'Lista sugerida SUFI',
      csv: const CsvExporter().shoppingList(rows),
    );
  }

  InventoryMovementExportRow _movementExportRow(InventoryMovement movement) {
    return InventoryMovementExportRow(
      id: movement.id,
      productId: movement.productId,
      productName: movement.productName,
      type: movement.type.name,
      quantity: movement.quantity,
      unit: movement.productUnit,
      previousStock: movement.previousStock,
      newStock: movement.newStock,
      description: movement.description,
      createdAt: movement.createdAt,
    );
  }

  String _stockStatusLabel(StockStatus status) => switch (status) {
    StockStatus.sufficient => 'Suficiente',
    StockStatus.low => 'Crítico',
    StockStatus.runningLow => 'Bajo',
    StockStatus.outOfStock => 'Agotado',
  };

  Future<void> _offerCsvExport({
    required String fileName,
    required String title,
    required String csv,
  }) async {
    final option = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.save_alt),
              title: const Text('Guardar archivo CSV'),
              onTap: () => Navigator.of(context).pop('save'),
            ),
            ListTile(
              leading: const Icon(Icons.share_outlined),
              title: const Text('Compartir archivo CSV'),
              onTap: () => Navigator.of(context).pop('share'),
            ),
          ],
        ),
      ),
    );
    if (!mounted || option == null) return;

    final bytes = Uint8List.fromList(utf8.encode(csv));
    if (option == 'save') {
      final savedUri = await FilePicker.saveFile(
        fileName: fileName,
        bytes: bytes,
        mimeType: 'text/csv',
        dialogTitle: 'Guardar $title',
      );
      _showMessage(
        savedUri == null
            ? 'No se guardó el archivo CSV.'
            : 'Archivo CSV guardado correctamente.',
      );
      return;
    }

    await SharePlus.instance.share(
      ShareParams(
        title: title,
        files: [XFile.fromData(bytes, mimeType: 'text/csv', name: fileName)],
      ),
    );
  }

  Future<void> _confirmReset() async {
    final accepted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Restablecer inventario'),
        content: const Text(
          'Esta acción eliminará definitivamente todos los productos y '
          'movimientos de este dispositivo. Las preferencias se conservarán. '
          'Se recomienda crear una copia antes de continuar.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Eliminar datos'),
          ),
        ],
      ),
    );
    if (accepted != true || !mounted) return;

    await _setBusy(() async {
      try {
        await ref.read(settingsDataControllerProvider).resetInventoryData();
        _showMessage('Se eliminaron los productos y movimientos.');
      } on StateError {
        _showMessage(
          'No se pudieron eliminar los datos. No se modificó el inventario.',
        );
      } on Exception {
        _showMessage(
          'No se pudieron eliminar los datos. No se modificó el inventario.',
        );
      }
    });
  }

  Future<void> _openAbout() async {
    await Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const AboutPage()));
  }

  @override
  Widget build(BuildContext context) {
    final settingsState = ref.watch(appSettingsControllerProvider);
    final notificationState = ref.watch(inventoryNotificationSyncProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      body: settingsState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => const Center(
          child: Text('No se pudo cargar la configuración de SUFI.'),
        ),
        data: (settings) {
          if (!_homeNameFocus.hasFocus &&
              _homeNameController.text != settings.homeName) {
            _homeNameController.text = settings.homeName;
          }
          return ListView(
            padding: const EdgeInsets.all(AppDimensions.spacingMd),
            children: [
              const _SectionTitle(title: 'PREFERENCIAS'),
              Card(
                child: Column(
                  children: [
                    ExpansionTile(
                      leading: const Icon(Icons.tune),
                      title: const Text('Configuración general'),
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              TextField(
                                controller: _homeNameController,
                                focusNode: _homeNameFocus,
                                maxLength: 60,
                                decoration: const InputDecoration(
                                  labelText: 'Nombre del hogar o inventario',
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: FilledButton(
                                  onPressed: _isBusy
                                      ? null
                                      : () => _saveHomeName(settings),
                                  child: const Text('Guardar nombre'),
                                ),
                              ),
                              const ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text('Moneda'),
                                subtitle: Text('CRC · Colón costarricense'),
                              ),
                              const ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text('Idioma'),
                                subtitle: Text(
                                  'Español. Esta versión aún no incluye '
                                  'traducciones a otros idiomas.',
                                ),
                              ),
                              DropdownButtonFormField<AppDateFormat>(
                                initialValue: settings.dateFormat,
                                decoration: const InputDecoration(
                                  labelText: 'Formato de fecha',
                                ),
                                items: AppDateFormat.values
                                    .map(
                                      (format) =>
                                          DropdownMenuItem<AppDateFormat>(
                                            value: format,
                                            child: Text(format.pattern),
                                          ),
                                    )
                                    .toList(),
                                onChanged: _isBusy
                                    ? null
                                    : (format) {
                                        if (format != null) {
                                          _saveSettings(
                                            settings.copyWith(
                                              dateFormat: format,
                                            ),
                                            successMessage:
                                                'Formato de fecha actualizado.',
                                          );
                                        }
                                      },
                              ),
                              const SizedBox(height: 12),
                              DropdownButtonFormField<String>(
                                initialValue: settings.preferredUnit,
                                decoration: const InputDecoration(
                                  labelText: 'Unidad predeterminada para nuevos productos',
                                ),
                                items: supportedInventoryUnits
                                    .map(
                                      (unit) => DropdownMenuItem<String>(
                                        value: unit,
                                        child: Text(unit),
                                      ),
                                    )
                                    .toList(),
                                onChanged: _isBusy
                                    ? null
                                    : (unit) {
                                        if (unit != null) {
                                          _saveSettings(
                                            settings.copyWith(
                                              preferredUnit: unit,
                                            ),
                                            successMessage: 'Unidad predeterminada actualizada.',
                                          );
                                        }
                                      },
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Cambiar esta preferencia no convierte ni '
                                'modifica las unidades de productos existentes.',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 1),
                    ExpansionTile(
                      leading: const Icon(Icons.inventory_2_outlined),
                      title: const Text('Configuración de inventario'),
                      children: [
                        SwitchListTile(
                          title: const Text('Activar alertas de inventario'),
                          subtitle: const Text(
                            'Programa avisos locales si Android concede permiso.',
                          ),
                          value: settings.inventoryAlertsEnabled,
                          onChanged: _isBusy
                              ? null
                              : (enabled) async {
                                  if (enabled &&
                                      !await _requestNotificationPermission()) {
                                    return;
                                  }
                                  await _saveSettings(
                                    settings.copyWith(
                                      inventoryAlertsEnabled: enabled,
                                    ),
                                  );
                                },
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                          child: notificationState.when(
                            loading: () => const LinearProgressIndicator(),
                            error: (error, stackTrace) => const Text(
                              'No se pudo actualizar el estado de los avisos.',
                            ),
                            data: (status) =>
                                Text(_notificationStatusMessage(status)),
                          ),
                        ),
                        ListTile(
                          title: const Text('Nivel bajo'),
                          subtitle: Text(
                            '${settings.lowStockPercent} % de la cantidad óptima',
                          ),
                          trailing: SizedBox(
                            width: 112,
                            child: DropdownButtonFormField<int>(
                              initialValue: settings.lowStockPercent,
                              items: _percentageOptions
                                  .where(
                                    (value) =>
                                        value > settings.criticalStockPercent,
                                  )
                                  .map(
                                    (value) => DropdownMenuItem<int>(
                                      value: value,
                                      child: Text('$value %'),
                                    ),
                                  )
                                  .toList(),
                              onChanged: _isBusy
                                  ? null
                                  : (value) {
                                      if (value != null) {
                                        _saveSettings(
                                          settings.copyWith(
                                            lowStockPercent: value,
                                          ),
                                        );
                                      }
                                    },
                            ),
                          ),
                        ),
                        ListTile(
                          title: const Text('Nivel crítico'),
                          subtitle: Text(
                            '${settings.criticalStockPercent} % de la cantidad óptima',
                          ),
                          trailing: SizedBox(
                            width: 112,
                            child: DropdownButtonFormField<int>(
                              initialValue: settings.criticalStockPercent,
                              items: _percentageOptions
                                  .where(
                                    (value) => value < settings.lowStockPercent,
                                  )
                                  .map(
                                    (value) => DropdownMenuItem<int>(
                                      value: value,
                                      child: Text('$value %'),
                                    ),
                                  )
                                  .toList(),
                              onChanged: _isBusy
                                  ? null
                                  : (value) {
                                      if (value != null) {
                                        _saveSettings(
                                          settings.copyWith(
                                            criticalStockPercent: value,
                                          ),
                                        );
                                      }
                                    },
                            ),
                          ),
                        ),
                        SwitchListTile(
                          title: const Text('Mostrar agotados primero'),
                          value: settings.outOfStockFirst,
                          onChanged: _isBusy
                              ? null
                              : (value) => _saveSettings(
                                  settings.copyWith(outOfStockFirst: value),
                                ),
                        ),
                        SwitchListTile(
                          title: const Text('Permitir cantidades decimales'),
                          subtitle: const Text(
                            'No cambia las cantidades que ya están guardadas.',
                          ),
                          value: settings.allowDecimalQuantities,
                          onChanged: _isBusy
                              ? null
                              : (value) => _saveSettings(
                                  settings.copyWith(
                                    allowDecimalQuantities: value,
                                  ),
                                ),
                        ),
                      ],
                    ),
                    const Divider(height: 1),
                    ExpansionTile(
                      leading: const Icon(Icons.notifications_outlined),
                      title: const Text('Notificaciones y recordatorios'),
                      children: [
                        SwitchListTile(
                          title: const Text('Productos agotados'),
                          value: settings.notifyOutOfStockProducts,
                          onChanged: _isBusy
                              ? null
                              : (value) => _saveSettings(
                                  settings.copyWith(
                                    notifyOutOfStockProducts: value,
                                  ),
                                ),
                        ),
                        SwitchListTile(
                          title: const Text('Productos en nivel crítico'),
                          value: settings.notifyBelowMinimumProducts,
                          onChanged: _isBusy
                              ? null
                              : (value) => _saveSettings(
                                  settings.copyWith(
                                    notifyBelowMinimumProducts: value,
                                  ),
                                ),
                        ),
                        SwitchListTile(
                          title: const Text('Recordatorio de lista de compras'),
                          subtitle: const Text('Cada domingo a las 6:00 p. m.'),
                          value: settings.shoppingListReminder,
                          onChanged: _isBusy
                              ? null
                              : (value) => _saveSettings(
                                  settings.copyWith(
                                    shoppingListReminder: value,
                                  ),
                                ),
                        ),
                        SwitchListTile(
                          title: const Text('Resumen de reposición'),
                          subtitle: const Text('Cada lunes a las 9:00 a. m.'),
                          value: settings.periodicRestockSummary,
                          onChanged: _isBusy
                              ? null
                              : (value) => _saveSettings(
                                  settings.copyWith(
                                    periodicRestockSummary: value,
                                  ),
                                ),
                        ),
                        const Padding(
                          padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                          child: Text(
                            'Los conteos del resumen se actualizan al abrir '
                            'SUFI o cambiar existencias. Android controla la '
                            'entrega final de estos avisos.',
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 1),
                    ExpansionTile(
                      leading: const Icon(Icons.palette_outlined),
                      title: const Text('Apariencia'),
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          child: DropdownButtonFormField<AppThemeMode>(
                            initialValue: settings.themeMode,
                            decoration: const InputDecoration(
                              labelText: 'Tema de la aplicación',
                            ),
                            items: AppThemeMode.values
                                .map(
                                  (mode) => DropdownMenuItem<AppThemeMode>(
                                    value: mode,
                                    child: Text(_themeModeLabel(mode)),
                                  ),
                                )
                                .toList(),
                            onChanged: _isBusy
                                ? null
                                : (mode) {
                                    if (mode != null) {
                                      _saveSettings(
                                        settings.copyWith(themeMode: mode),
                                        successMessage:
                                            'Apariencia actualizada.',
                                      );
                                    }
                                  },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.spacingMd),
              const _SectionTitle(title: 'DATOS'),
              Card(
                child: Column(
                  children: [
                    ExpansionTile(
                      leading: const Icon(Icons.storage_outlined),
                      title: const Text('Copias y restauración'),
                      children: [
                        ListTile(
                          title: const Text('Copia de seguridad'),
                          subtitle: const Text(
                            'Guarda productos, movimientos y preferencias en SQLite.',
                          ),
                          trailing: IconButton(
                            tooltip: 'Crear copia de seguridad',
                            onPressed: _isBusy ? null : _createBackup,
                            icon: const Icon(Icons.save_outlined),
                          ),
                        ),
                        ListTile(
                          title: const Text('Restaurar copia'),
                          subtitle: const Text(
                            'Valida integridad y compatibilidad antes de reemplazar datos.',
                          ),
                          trailing: IconButton(
                            tooltip: 'Seleccionar copia para restaurar',
                            onPressed: _isBusy ? null : _restoreBackup,
                            icon: const Icon(Icons.restore),
                          ),
                        ),
                        if (_isBusy)
                          const Padding(
                            padding: EdgeInsets.all(16),
                            child: LinearProgressIndicator(),
                          ),
                      ],
                    ),
                    const Divider(height: 1),
                    ExpansionTile(
                      leading: const Icon(Icons.ios_share_outlined),
                      title: const Text('Exportación CSV'),
                      children: [
                        ListTile(
                          title: const Text('Productos'),
                          trailing: IconButton(
                            tooltip: 'Exportar productos a CSV',
                            onPressed: _isBusy
                                ? null
                                : () => _runExport(
                                    _exportProducts,
                                    'No se pudieron exportar los productos.',
                                  ),
                            icon: const Icon(Icons.download_outlined),
                          ),
                        ),
                        ListTile(
                          title: const Text('Historial de movimientos'),
                          trailing: IconButton(
                            tooltip: 'Exportar movimientos a CSV',
                            onPressed: _isBusy
                                ? null
                                : () => _runExport(
                                    _exportMovements,
                                    'No se pudieron exportar los movimientos.',
                                  ),
                            icon: const Icon(Icons.download_outlined),
                          ),
                        ),
                        ListTile(
                          title: const Text('Lista sugerida de compras'),
                          subtitle: const Text(
                            'Se calcula con las existencias actuales; no es una lista persistida.',
                          ),
                          trailing: IconButton(
                            tooltip: 'Exportar lista sugerida a CSV',
                            onPressed: _isBusy
                                ? null
                                : () => _runExport(
                                    () => _exportShoppingList(settings),
                                    'No se pudo exportar la lista sugerida.',
                                  ),
                            icon: const Icon(Icons.download_outlined),
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 1),
                    ExpansionTile(
                      leading: const Icon(Icons.data_usage_outlined),
                      title: const Text('Información de almacenamiento'),
                      children: [
                        _StorageSummaryView(
                          dateFormat: settings.dateFormat.pattern,
                        ),
                      ],
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.delete_outline),
                      title: const Text('Restablecer inventario'),
                      subtitle: const Text(
                        'Elimina productos y movimientos tras confirmación.',
                      ),
                      onTap: _isBusy ? null : _confirmReset,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.spacingMd),
              const _SectionTitle(title: 'APLICACIÓN'),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('Acerca de SUFI'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _openAbout,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _runExport(Future<void> Function() action, String errorMessage) {
    return _setBusy(() async {
      try {
        await action();
      } on Exception {
        _showMessage(errorMessage);
      }
    });
  }

  String _backupFileName(DateTime now) {
    final date =
        '${now.year.toString().padLeft(4, '0')}'
        '${now.month.toString().padLeft(2, '0')}'
        '${now.day.toString().padLeft(2, '0')}';
    final time =
        '${now.hour.toString().padLeft(2, '0')}'
        '${now.minute.toString().padLeft(2, '0')}'
        '${now.second.toString().padLeft(2, '0')}';
    return 'sufi_respaldo_${date}_$time.sqlite';
  }

  static const _percentageOptions = <int>[
    5,
    10,
    15,
    20,
    25,
    30,
    35,
    40,
    45,
    50,
    55,
    60,
    65,
    70,
    75,
    80,
    85,
    90,
    95,
    100,
  ];

  String _themeModeLabel(AppThemeMode mode) => switch (mode) {
    AppThemeMode.system => 'Según el sistema',
    AppThemeMode.light => 'Claro',
    AppThemeMode.dark => 'Oscuro',
  };
}

class _StorageSummaryView extends ConsumerWidget {
  final String dateFormat;

  const _StorageSummaryView({required this.dateFormat});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(settingsStorageSummaryProvider)
        .when(
          loading: () => const Padding(
            padding: EdgeInsets.all(16),
            child: LinearProgressIndicator(),
          ),
          error: (error, stackTrace) => const ListTile(
            title: Text('No se pudo consultar el almacenamiento.'),
          ),
          data: (summary) => Column(
            children: [
              ListTile(
                title: const Text('Productos registrados'),
                trailing: Text('${summary.productCount}'),
              ),
              ListTile(
                title: const Text('Movimientos registrados'),
                trailing: Text('${summary.movementCount}'),
              ),
              ListTile(
                title: const Text('Tamaño aproximado de la base'),
                trailing: Text(_formatBytes(summary.databaseSizeBytes)),
              ),
              _lastBackupTile(summary),
            ],
          ),
        );
  }

  Widget _lastBackupTile(StorageSummary summary) {
    if (summary.lastBackupAt == null) {
      return const ListTile(
        title: Text('Última copia'),
        subtitle: Text('Todavía no se ha registrado una copia.'),
      );
    }
    return ListTile(
      title: const Text('Última copia registrada'),
      subtitle: Text(
        '${summary.lastBackupName ?? 'Archivo SQLite'} · '
        '${formatAppDate(summary.lastBackupAt!, dateFormat)} · '
        '${_formatBytes(summary.lastBackupSizeBytes ?? 0)}',
      ),
    );
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge
            ?.copyWith(fontWeight: FontWeight.bold, letterSpacing: 1.2),
      ),
    );
  }
}
