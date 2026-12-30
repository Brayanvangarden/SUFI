import '../../../../shared/enums/movement_type.dart';
import '../errors/inventory_movement_failure.dart';

class InventoryMovementCalculation {
  final double quantity;
  final double previousStock;
  final double newStock;

  const InventoryMovementCalculation({
    required this.quantity,
    required this.previousStock,
    required this.newStock,
  });
}

class InventoryMovementCalculator {
  const InventoryMovementCalculator();

  InventoryMovementCalculation calculate({
    required MovementType type,
    required double currentStock,
    required double requestedQuantity,
    String? description,
  }) {
    if (!currentStock.isFinite || currentStock < 0) {
      throw const InventoryMovementFailure(
        InventoryMovementFailureReason.invalidQuantity,
      );
    }

    if (!requestedQuantity.isFinite || requestedQuantity < 0) {
      throw const InventoryMovementFailure(
        InventoryMovementFailureReason.invalidQuantity,
      );
    }

    switch (type) {
      case MovementType.entry:
        if (requestedQuantity <= 0) {
          throw const InventoryMovementFailure(
            InventoryMovementFailureReason.invalidQuantity,
          );
        }
        final newStock = currentStock + requestedQuantity;
        if (!newStock.isFinite) {
          throw const InventoryMovementFailure(
            InventoryMovementFailureReason.invalidQuantity,
          );
        }
        return InventoryMovementCalculation(
          quantity: requestedQuantity,
          previousStock: currentStock,
          newStock: newStock,
        );

      case MovementType.exit:
        if (requestedQuantity <= 0) {
          throw const InventoryMovementFailure(
            InventoryMovementFailureReason.invalidQuantity,
          );
        }
        if (requestedQuantity > currentStock) {
          throw const InventoryMovementFailure(
            InventoryMovementFailureReason.insufficientStock,
          );
        }
        return InventoryMovementCalculation(
          quantity: requestedQuantity,
          previousStock: currentStock,
          newStock: currentStock - requestedQuantity,
        );

      case MovementType.adjustment:
        if (description == null || description.trim().isEmpty) {
          throw const InventoryMovementFailure(
            InventoryMovementFailureReason.adjustmentReasonRequired,
          );
        }
        if (requestedQuantity == currentStock) {
          throw const InventoryMovementFailure(
            InventoryMovementFailureReason.noStockChange,
          );
        }
        return InventoryMovementCalculation(
          quantity: (requestedQuantity - currentStock).abs(),
          previousStock: currentStock,
          newStock: requestedQuantity,
        );
    }
  }
}
