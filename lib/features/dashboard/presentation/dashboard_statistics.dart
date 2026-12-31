import '../../../../shared/enums/movement_type.dart';
import '../../../../shared/enums/stock_status.dart';
import '../../../../shared/services/stock_status_calculator.dart';
import '../../inventory_movements/domain/entities/inventory_movement.dart';
import '../../products/domain/entities/product.dart';

class DashboardProductMetric {
  final int productId;
  final String name;
  final String unit;
  final double amount;

  const DashboardProductMetric({
    required this.productId,
    required this.name,
    required this.unit,
    required this.amount,
  });
}

class DashboardStatistics {
  final List<Product> products;
  final List<DashboardProductMetric> mostInStock;
  final List<DashboardProductMetric> mostOutflow;
  final int outOfStockCount;
  final int lowStockCount;
  final int runningLowCount;
  final int estimatedInventoryValue;
  final int expiredProductCount;
  final int expiringWithin30DaysCount;

  const DashboardStatistics({
    required this.products,
    required this.mostInStock,
    required this.mostOutflow,
    required this.outOfStockCount,
    required this.lowStockCount,
    required this.runningLowCount,
    required this.estimatedInventoryValue,
    required this.expiredProductCount,
    required this.expiringWithin30DaysCount,
  });
}

DashboardStatistics calculateDashboardStatistics({
  required List<Product> products,
  required List<InventoryMovement> movements,
  required DateTime now,
  int? lowStockPercent,
  int? criticalStockPercent,
}) {
  final activeProducts = products.where((product) => product.isActive).toList();
  const stockCalculator = StockStatusCalculator();

  var outOfStockCount = 0;
  var lowStockCount = 0;
  var runningLowCount = 0;
  var expiredProductCount = 0;
  var expiringWithin30DaysCount = 0;
  var inventoryValue = 0.0;

  final today = DateTime(now.year, now.month, now.day);
  final expirationCutoff = today.add(const Duration(days: 30));
  for (final product in activeProducts) {
    final status = stockCalculator.calculate(
      currentQuantity: product.currentQuantity,
      minimumQuantity: product.minimumQuantity,
      optimalQuantity: product.optimalQuantity,
      lowStockPercent: lowStockPercent,
      criticalStockPercent: criticalStockPercent,
    );
    switch (status) {
      case StockStatus.outOfStock:
        outOfStockCount++;
      case StockStatus.low:
        lowStockCount++;
      case StockStatus.runningLow:
        runningLowCount++;
      case StockStatus.sufficient:
        break;
    }

    inventoryValue += product.currentQuantity * product.price;

    final expirationDate = product.expirationDate;
    if (expirationDate == null || product.currentQuantity <= 0) continue;
    final expiresOn = DateTime(
      expirationDate.year,
      expirationDate.month,
      expirationDate.day,
    );
    if (expiresOn.isBefore(today)) {
      expiredProductCount++;
    } else if (!expiresOn.isAfter(expirationCutoff)) {
      expiringWithin30DaysCount++;
    }
  }

  final mostInStock =
      activeProducts
          .where((product) => product.currentQuantity > 0)
          .map(
            (product) => DashboardProductMetric(
              productId: product.id ?? -1,
              name: product.name,
              unit: product.unit,
              amount: product.currentQuantity,
            ),
          )
          .toList()
        ..sort(_compareMetrics);

  final movementStart = today.subtract(const Duration(days: 29));
  final outflowsByProduct = <int, DashboardProductMetric>{};
  for (final movement in movements) {
    final movementDay = DateTime(
      movement.createdAt.year,
      movement.createdAt.month,
      movement.createdAt.day,
    );
    if (movement.type != MovementType.exit ||
        movementDay.isBefore(movementStart) ||
        movement.createdAt.isAfter(now)) {
      continue;
    }

    final existing = outflowsByProduct[movement.productId];
    outflowsByProduct[movement.productId] = DashboardProductMetric(
      productId: movement.productId,
      name: movement.productName,
      unit: movement.productUnit,
      amount: (existing?.amount ?? 0) + movement.quantity,
    );
  }
  final mostOutflow = outflowsByProduct.values.toList()..sort(_compareMetrics);

  return DashboardStatistics(
    products: activeProducts,
    mostInStock: mostInStock.take(5).toList(),
    mostOutflow: mostOutflow.take(5).toList(),
    outOfStockCount: outOfStockCount,
    lowStockCount: lowStockCount,
    runningLowCount: runningLowCount,
    estimatedInventoryValue: inventoryValue.round(),
    expiredProductCount: expiredProductCount,
    expiringWithin30DaysCount: expiringWithin30DaysCount,
  );
}

int _compareMetrics(
  DashboardProductMetric first,
  DashboardProductMetric second,
) {
  final amountComparison = second.amount.compareTo(first.amount);
  return amountComparison != 0
      ? amountComparison
      : first.name.toLowerCase().compareTo(second.name.toLowerCase());
}
