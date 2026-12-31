import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_dimensions.dart';
import '../../../../shared/enums/movement_type.dart';
import '../../../products/domain/entities/product.dart';
import '../../../products/presentation/controllers/product_controller.dart';
import '../../../settings/presentation/controllers/app_settings_controller.dart';
import '../../../../shared/utils/app_date_formatter.dart';
import '../../domain/entities/inventory_movement.dart';
import '../../domain/errors/inventory_movement_failure.dart';
import '../controllers/inventory_movement_controller.dart';

class InventoryMovementFormPage extends ConsumerStatefulWidget {
  final int? initialProductId;
  final MovementType? initialType;

  const InventoryMovementFormPage({
    super.key,
    this.initialProductId,
    this.initialType,
  });

  @override
  ConsumerState<InventoryMovementFormPage> createState() =>
      _InventoryMovementFormPageState();
}

class _InventoryMovementFormPageState
    extends ConsumerState<InventoryMovementFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _quantityController = TextEditingController();
  final _descriptionController = TextEditingController();

  int? _productId;
  late MovementType _type;
  late DateTime _movementDate;

  @override
  void initState() {
    super.initState();
    _productId = widget.initialProductId;
    _type = widget.initialType ?? MovementType.entry;
    _movementDate = DateTime.now();
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _movementDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (selected != null) {
      setState(() {
        _movementDate = DateTime(
          selected.year,
          selected.month,
          selected.day,
          DateTime.now().hour,
          DateTime.now().minute,
          DateTime.now().second,
        );
      });
    }
  }

  Future<void> _submit(Product selectedProduct) async {
    if (!_formKey.currentState!.validate()) return;

    final quantity = double.parse(_quantityController.text.trim());
    final description = _descriptionController.text.trim();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Confirmar movimiento'),
        content: Text(
          _type == MovementType.adjustment
              ? '¿Registrar el conteo de ${quantity.toString()} ${selectedProduct.unit} para ${selectedProduct.name}?'
              : '¿Registrar ${_type.label.toLowerCase()} de ${quantity.toString()} ${selectedProduct.unit} para ${selectedProduct.name}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    try {
      await ref
          .read(registerInventoryMovementControllerProvider.notifier)
          .register(
            InventoryMovementRequest(
              productId: selectedProduct.id!,
              type: _type,
              quantity: quantity,
              description: description.isEmpty ? null : description,
              createdAt: _movementDate,
            ),
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Movimiento registrado correctamente.')),
      );
      context.pop(true);
    } on InventoryMovementFailure catch (failure) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_failureMessage(failure.reason))));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ocurrió un error al guardar el movimiento.'),
        ),
      );
    }
  }

  String _failureMessage(InventoryMovementFailureReason reason) =>
      switch (reason) {
        InventoryMovementFailureReason.invalidProduct =>
          'El producto seleccionado ya no está disponible.',
        InventoryMovementFailureReason.archivedProduct =>
          'No se pueden registrar movimientos para un producto archivado.',
        InventoryMovementFailureReason.invalidQuantity => 'La cantidad debe ser válida. Entradas y salidas deben ser mayores que cero; el ajuste puede ser cero.',
        InventoryMovementFailureReason.insufficientStock =>
          'No hay existencias suficientes para registrar esa salida.',
        InventoryMovementFailureReason.adjustmentReasonRequired =>
          'Escribe el motivo del ajuste.',
        InventoryMovementFailureReason.noStockChange => 'La existencia real coincide con la registrada; no hay ajuste que guardar.',
        InventoryMovementFailureReason.concurrentStockChange => 'El stock cambió durante la operación. Actualiza la pantalla e inténtalo de nuevo.',
      };

  @override
  Widget build(BuildContext context) {
    final productsState = ref.watch(productControllerProvider);
    final settings = ref.watch(appSettingsControllerProvider).asData?.value;
    final isSaving = ref
        .watch(registerInventoryMovementControllerProvider)
        .isLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Registrar movimiento')),
      body: productsState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            const Center(child: Text('No se pudieron cargar los productos.')),
        data: (products) {
          if (products.isEmpty) {
            return const Center(
              child: Text('No hay productos para registrar.'),
            );
          }

          final validProductIds = products.map((product) => product.id).toSet();
          if (!validProductIds.contains(_productId)) _productId = null;
          final selectedProduct = products.firstWhere(
            (product) => product.id == _productId,
            orElse: () => products.first,
          );
          _productId ??= selectedProduct.id;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.spacingMd),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DropdownButtonFormField<int>(
                    initialValue: _productId,
                    decoration: const InputDecoration(labelText: 'Producto'),
                    items: products
                        .map(
                          (product) => DropdownMenuItem<int>(
                            value: product.id,
                            child: Text(product.name),
                          ),
                        )
                        .toList(),
                    onChanged: isSaving
                        ? null
                        : (value) => setState(() => _productId = value),
                    validator: (value) =>
                        value == null ? 'Selecciona un producto.' : null,
                  ),
                  const SizedBox(height: AppDimensions.spacingMd),
                  DropdownButtonFormField<MovementType>(
                    initialValue: _type,
                    decoration: const InputDecoration(labelText: 'Tipo'),
                    items: MovementType.values
                        .map(
                          (type) => DropdownMenuItem<MovementType>(
                            value: type,
                            child: Text(type.label),
                          ),
                        )
                        .toList(),
                    onChanged: isSaving
                        ? null
                        : (value) {
                            if (value != null) setState(() => _type = value);
                          },
                  ),
                  const SizedBox(height: AppDimensions.spacingMd),
                  Text(
                    'Existencia actual: ${selectedProduct.currentQuantity} ${selectedProduct.unit}',
                  ),
                  const SizedBox(height: AppDimensions.spacingSm),
                  TextFormField(
                    controller: _quantityController,
                    decoration: InputDecoration(
                      labelText: _type == MovementType.adjustment
                          ? 'Existencia real (${selectedProduct.unit})'
                          : 'Cantidad (${selectedProduct.unit})',
                    ),
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: settings?.allowDecimalQuantities ?? true,
                    ),
                    enabled: !isSaving,
                    validator: (value) {
                      final quantity = double.tryParse(value?.trim() ?? '');
                      if (quantity == null ||
                          !quantity.isFinite ||
                          quantity < 0) {
                        return 'Ingresa una cantidad válida.';
                      }
                      if (_type != MovementType.adjustment && quantity == 0) {
                        return 'La cantidad debe ser mayor que cero.';
                      }
                      if (!(settings?.allowDecimalQuantities ?? true) &&
                          quantity != quantity.truncateToDouble()) {
                        return 'Esta configuración solo permite cantidades enteras.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: AppDimensions.spacingMd),
                  OutlinedButton.icon(
                    onPressed: isSaving ? null : _selectDate,
                    icon: const Icon(Icons.calendar_month_outlined),
                    label: Text(
                      'Fecha: ${formatAppDate(_movementDate, settings?.dateFormat.pattern ?? 'dd/MM/yyyy')}',
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spacingMd),
                  TextFormField(
                    controller: _descriptionController,
                    decoration: InputDecoration(
                      labelText: _type == MovementType.adjustment
                          ? 'Motivo del ajuste'
                          : 'Observación (opcional)',
                    ),
                    maxLines: 3,
                    enabled: !isSaving,
                    validator: (value) =>
                        _type == MovementType.adjustment &&
                            (value == null || value.trim().isEmpty)
                        ? 'Indica el motivo del ajuste.'
                        : null,
                  ),
                  const SizedBox(height: AppDimensions.spacingLg),
                  FilledButton.icon(
                    onPressed: isSaving ? null : () => _submit(selectedProduct),
                    icon: isSaving
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.save_outlined),
                    label: Text(
                      isSaving ? 'Guardando…' : 'Registrar movimiento',
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
