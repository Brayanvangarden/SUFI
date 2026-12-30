import '../../domain/entities/inventory_movement.dart';
import '../../domain/repositories/inventory_movement_repository.dart';
import '../datasources/inventory_movement_local_data_source.dart';

class InventoryMovementRepositoryImpl implements InventoryMovementRepository {
  final InventoryMovementLocalDataSource localDataSource;

  const InventoryMovementRepositoryImpl(this.localDataSource);

  @override
  Future<InventoryMovement> register(InventoryMovementRequest request) {
    return localDataSource.register(request);
  }

  @override
  Future<List<InventoryMovement>> getMovements(
    InventoryMovementFilters filters,
  ) {
    return localDataSource.getMovements(filters);
  }

  @override
  Future<InventoryMovement?> getMovementById(int id) {
    return localDataSource.getMovementById(id);
  }
}
