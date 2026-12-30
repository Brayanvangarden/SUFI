import '../entities/inventory_movement.dart';

abstract class InventoryMovementRepository {
  Future<InventoryMovement> register(InventoryMovementRequest request);

  Future<List<InventoryMovement>> getMovements(
    InventoryMovementFilters filters,
  );

  Future<InventoryMovement?> getMovementById(int id);
}
