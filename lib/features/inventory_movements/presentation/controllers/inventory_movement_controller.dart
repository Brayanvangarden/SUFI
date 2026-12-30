import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../products/presentation/controllers/product_controller.dart';
import '../../domain/entities/inventory_movement.dart';

final inventoryMovementHistoryProvider =
    FutureProvider.family<List<InventoryMovement>, InventoryMovementFilters>((
      ref,
      filters,
    ) {
      return ref.read(getInventoryMovementsProvider).call(filters);
    });

final inventoryMovementDetailProvider =
    FutureProvider.family<InventoryMovement?, int>((ref, movementId) {
      return ref.read(getInventoryMovementProvider).call(movementId);
    });

final registerInventoryMovementControllerProvider =
    AsyncNotifierProvider<
      RegisterInventoryMovementController,
      InventoryMovement?
    >(RegisterInventoryMovementController.new);

class RegisterInventoryMovementController
    extends AsyncNotifier<InventoryMovement?> {
  @override
  Future<InventoryMovement?> build() async => null;

  Future<InventoryMovement> register(InventoryMovementRequest request) async {
    state = const AsyncLoading();
    try {
      final movement = await ref
          .read(registerInventoryMovementProvider)
          .call(request);
      state = AsyncData(movement);
      ref.invalidate(inventoryMovementHistoryProvider);
      ref.invalidate(productControllerProvider);
      return movement;
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }
}
