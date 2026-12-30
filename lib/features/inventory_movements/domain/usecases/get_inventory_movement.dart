import '../entities/inventory_movement.dart';
import '../repositories/inventory_movement_repository.dart';

class GetInventoryMovement {
  final InventoryMovementRepository repository;

  const GetInventoryMovement(this.repository);

  Future<InventoryMovement?> call(int id) {
    return repository.getMovementById(id);
  }
}
