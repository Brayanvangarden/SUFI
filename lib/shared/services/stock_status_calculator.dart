import '../enums/stock_status.dart';

class StockStatusCalculator {
  const StockStatusCalculator();

  StockStatus calculate({
    required double currentQuantity,
    required double minimumQuantity,
    required double optimalQuantity,
    int? lowStockPercent,
    int? criticalStockPercent,
  }) {
    if (currentQuantity <= 0) {
      return StockStatus.outOfStock;
    }

    final usesConfiguredThresholds =
        lowStockPercent != null || criticalStockPercent != null;
    if (usesConfiguredThresholds &&
        (lowStockPercent == null ||
            criticalStockPercent == null ||
            criticalStockPercent < 1 ||
            criticalStockPercent >= lowStockPercent ||
            lowStockPercent > 100)) {
      throw ArgumentError('Los porcentajes de stock no son coherentes.');
    }

    final criticalThreshold = usesConfiguredThresholds
        ? optimalQuantity * criticalStockPercent! / 100
        : double.negativeInfinity;
    if (currentQuantity < minimumQuantity ||
        (usesConfiguredThresholds && currentQuantity <= criticalThreshold)) {
      return StockStatus.low;
    }

    final midpoint = (minimumQuantity + optimalQuantity) / 2;
    final configuredLowThreshold = usesConfiguredThresholds
        ? optimalQuantity * lowStockPercent! / 100
        : double.negativeInfinity;
    if (currentQuantity < optimalQuantity &&
        (currentQuantity <= midpoint ||
            (usesConfiguredThresholds &&
                currentQuantity <= configuredLowThreshold))) {
      return StockStatus.runningLow;
    }

    return StockStatus.sufficient;
  }
}
