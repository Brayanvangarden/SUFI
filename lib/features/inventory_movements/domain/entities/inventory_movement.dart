import '../../../../shared/enums/movement_type.dart';

class InventoryMovement {
  final int id;
  final int productId;
  final String productName;
  final String productUnit;
  final MovementType type;

  /// For adjustments, this is the absolute difference between both stocks.
  final double quantity;
  final double previousStock;
  final double newStock;
  final String? description;
  final DateTime createdAt;

  const InventoryMovement({
    required this.id,
    required this.productId,
    required this.productName,
    required this.productUnit,
    required this.type,
    required this.quantity,
    required this.previousStock,
    required this.newStock,
    required this.description,
    required this.createdAt,
  });
}

class InventoryMovementRequest {
  final int productId;
  final MovementType type;

  /// For adjustments, the requested physical stock count.
  final double quantity;
  final String? description;
  final DateTime createdAt;

  const InventoryMovementRequest({
    required this.productId,
    required this.type,
    required this.quantity,
    required this.description,
    required this.createdAt,
  });
}

class InventoryMovementFilters {
  final int? productId;
  final MovementType? type;
  final DateTime? fromDate;
  final DateTime? toDate;

  const InventoryMovementFilters({
    this.productId,
    this.type,
    this.fromDate,
    this.toDate,
  });

  @override
  bool operator ==(Object other) =>
      other is InventoryMovementFilters &&
      other.productId == productId &&
      other.type == type &&
      other.fromDate == fromDate &&
      other.toDate == toDate;

  @override
  int get hashCode => Object.hash(productId, type, fromDate, toDate);
}
