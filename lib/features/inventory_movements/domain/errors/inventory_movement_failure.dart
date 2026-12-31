enum InventoryMovementFailureReason {
  invalidProduct,
  archivedProduct,
  invalidQuantity,
  insufficientStock,
  adjustmentReasonRequired,
  noStockChange,
  concurrentStockChange,
}

class InventoryMovementFailure implements Exception {
  final InventoryMovementFailureReason reason;

  const InventoryMovementFailure(this.reason);
}
