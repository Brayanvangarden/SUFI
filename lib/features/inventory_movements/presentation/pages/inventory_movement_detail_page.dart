import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../domain/entities/inventory_movement.dart';
import '../controllers/inventory_movement_controller.dart';

class InventoryMovementDetailPage extends ConsumerWidget {
  final int movementId;

  const InventoryMovementDetailPage({super.key, required this.movementId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final movementState = ref.watch(
      inventoryMovementDetailProvider(movementId),
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle del movimiento')),
      body: movementState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            const Center(child: Text('No se pudo cargar el movimiento.')),
        data: (movement) {
          if (movement == null) {
            return const Center(child: Text('Movimiento no encontrado.'));
          }
          return _MovementDetails(movement: movement);
        },
      ),
    );
  }
}

class _MovementDetails extends StatelessWidget {
  final InventoryMovement movement;

  const _MovementDetails({required this.movement});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppDimensions.spacingMd),
      children: [
        Text(movement.productName, style: AppTextStyles.title),
        const SizedBox(height: AppDimensions.spacingMd),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.spacingMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _DetailRow(label: 'Tipo', value: movement.type.label),
                _DetailRow(
                  label: 'Cantidad',
                  value: '${movement.quantity} ${movement.productUnit}',
                ),
                _DetailRow(
                  label: 'Existencia anterior',
                  value: '${movement.previousStock}',
                ),
                _DetailRow(
                  label: 'Existencia posterior',
                  value: '${movement.newStock}',
                ),
                _DetailRow(
                  label: 'Fecha',
                  value: _formatDate(movement.createdAt),
                ),
                _DetailRow(
                  label: 'Observación',
                  value: movement.description?.isNotEmpty == true
                      ? movement.description!
                      : 'Sin observación',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppDimensions.spacingSm),
        const Text(
          'Los movimientos registrados son de solo lectura.',
          style: AppTextStyles.bodySecondary,
        ),
      ],
    );
  }

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.spacingMd),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: AppTextStyles.bodySecondary)),
          const SizedBox(width: AppDimensions.spacingMd),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: AppTextStyles.label,
            ),
          ),
        ],
      ),
    );
  }
}
