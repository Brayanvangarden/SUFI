import '../entities/inventory_movement.dart';
import '../repositories/inventory_movement_repository.dart';

class RegisterInventoryMovement {
  final InventoryMovementRepository repository;

  const RegisterInventoryMovement(this.repository);

  Future<InventoryMovement> call(InventoryMovementRequest request) {
    return repository.register(request);
  }
}
