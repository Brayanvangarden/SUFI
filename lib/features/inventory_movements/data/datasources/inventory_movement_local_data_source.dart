import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart' as db;
import '../../domain/entities/inventory_movement.dart';
import '../../domain/errors/inventory_movement_failure.dart';
import '../../domain/services/inventory_movement_calculator.dart';
import '../models/inventory_movement_model.dart';

class InventoryMovementLocalDataSource {
  final db.AppDatabase database;
  final InventoryMovementCalculator calculator;

  const InventoryMovementLocalDataSource(this.database, this.calculator);

  Future<InventoryMovementModel> register(
    InventoryMovementRequest request,
  ) async {
    if (request.productId <= 0) {
      throw const InventoryMovementFailure(
        InventoryMovementFailureReason.invalidProduct,
      );
    }

    return database.transaction(() async {
      final productQuery = database.select(database.products)
        ..where((product) => product.id.equals(request.productId));
      final currentProduct = await productQuery.getSingleOrNull();

      if (currentProduct == null) {
        throw const InventoryMovementFailure(
          InventoryMovementFailureReason.invalidProduct,
        );
      }
      if (!currentProduct.isActive) {
        throw const InventoryMovementFailure(
          InventoryMovementFailureReason.archivedProduct,
        );
      }

      final calculation = calculator.calculate(
        type: request.type,
        currentStock: currentProduct.currentQuantity,
        requestedQuantity: request.quantity,
        description: request.description,
      );

      final changedRows =
          await (database.update(database.products)..where(
                (row) =>
                    row.id.equals(request.productId) &
                    row.currentQuantity.equals(currentProduct.currentQuantity),
              ))
              .write(
                db.ProductsCompanion(
                  currentQuantity: Value(calculation.newStock),
                  updatedAt: Value(DateTime.now()),
                ),
              );

      if (changedRows != 1) {
        throw const InventoryMovementFailure(
          InventoryMovementFailureReason.concurrentStockChange,
        );
      }

      final normalizedDescription = request.description?.trim();
      final movementId = await database
          .into(database.inventoryMovements)
          .insert(
            db.InventoryMovementsCompanion.insert(
              productId: request.productId,
              movementType: request.type.name,
              quantity: calculation.quantity,
              previousStock: calculation.previousStock,
              newStock: calculation.newStock,
              description: Value(
                normalizedDescription == null || normalizedDescription.isEmpty
                    ? null
                    : normalizedDescription,
              ),
              createdAt: request.createdAt,
            ),
          );

      final movement = await _getMovementById(movementId);
      if (movement == null) {
        throw StateError('No se pudo recuperar el movimiento registrado.');
      }
      return movement;
    });
  }

  Future<List<InventoryMovementModel>> getMovements(
    InventoryMovementFilters filters,
  ) async {
    final query = database.select(database.inventoryMovements).join([
      innerJoin(
        database.products,
        database.products.id.equalsExp(database.inventoryMovements.productId),
      ),
    ]);

    if (filters.productId != null) {
      query.where(
        database.inventoryMovements.productId.equals(filters.productId!),
      );
    }
    if (filters.type != null) {
      query.where(
        database.inventoryMovements.movementType.equals(filters.type!.name),
      );
    }
    if (filters.fromDate != null) {
      final from = filters.fromDate!;
      query.where(
        database.inventoryMovements.createdAt.isBiggerOrEqualValue(
          DateTime(from.year, from.month, from.day),
        ),
      );
    }
    if (filters.toDate != null) {
      final to = filters.toDate!;
      query.where(
        database.inventoryMovements.createdAt.isSmallerThanValue(
          DateTime(to.year, to.month, to.day).add(const Duration(days: 1)),
        ),
      );
    }

    query.orderBy([
      OrderingTerm(
        expression: database.inventoryMovements.createdAt,
        mode: OrderingMode.desc,
      ),
      OrderingTerm(
        expression: database.inventoryMovements.id,
        mode: OrderingMode.desc,
      ),
    ]);

    final rows = await query.get();
    return rows
        .map(
          (row) => InventoryMovementModel.fromRows(
            row.readTable(database.inventoryMovements),
            row.readTable(database.products),
          ),
        )
        .toList();
  }

  Future<InventoryMovementModel?> getMovementById(int id) {
    return _getMovementById(id);
  }

  Future<InventoryMovementModel?> _getMovementById(int id) async {
    final query = database.select(database.inventoryMovements).join([
      innerJoin(
        database.products,
        database.products.id.equalsExp(database.inventoryMovements.productId),
      ),
    ])..where(database.inventoryMovements.id.equals(id));

    final row = await query.getSingleOrNull();
    if (row == null) return null;

    return InventoryMovementModel.fromRows(
      row.readTable(database.inventoryMovements),
      row.readTable(database.products),
    );
  }
}
