import '../../../../core/database/app_database.dart' as db;
import '../../../../shared/enums/movement_type.dart';
import '../../domain/entities/inventory_movement.dart';

class InventoryMovementModel extends InventoryMovement {
  const InventoryMovementModel({
    required super.id,
    required super.productId,
    required super.productName,
    required super.productUnit,
    required super.type,
    required super.quantity,
    required super.previousStock,
    required super.newStock,
    required super.description,
    required super.createdAt,
  });

  factory InventoryMovementModel.fromRows(
    db.InventoryMovement row,
    db.Product product,
  ) {
    return InventoryMovementModel(
      id: row.id,
      productId: row.productId,
      productName: product.name,
      productUnit: product.unit,
      type: MovementType.values.byName(row.movementType),
      quantity: row.quantity,
      previousStock: row.previousStock,
      newStock: row.newStock,
      description: row.description,
      createdAt: row.createdAt,
    );
  }
}
