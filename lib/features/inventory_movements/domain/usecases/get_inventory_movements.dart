import '../entities/inventory_movement.dart';
import '../repositories/inventory_movement_repository.dart';

class GetInventoryMovements {
  final InventoryMovementRepository repository;

  const GetInventoryMovements(this.repository);

  Future<List<InventoryMovement>> call(InventoryMovementFilters filters) {
    return repository.getMovements(filters);
  }
}
