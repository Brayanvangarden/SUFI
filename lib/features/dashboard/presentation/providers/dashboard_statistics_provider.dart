import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../../shared/enums/movement_type.dart';
import '../../../inventory_movements/domain/entities/inventory_movement.dart';
import '../../../products/presentation/controllers/product_controller.dart';
import '../../../settings/presentation/controllers/app_settings_controller.dart';
import '../dashboard_statistics.dart';

final dashboardStatisticsProvider = FutureProvider<DashboardStatistics>((
  ref,
) async {
  final now = DateTime.now();
  final products = await ref.watch(productControllerProvider.future);
  final settings = await ref.watch(appSettingsControllerProvider.future);
  final movements = await ref
      .watch(getInventoryMovementsProvider)
      .call(
        InventoryMovementFilters(
          type: MovementType.exit,
          fromDate: now.subtract(const Duration(days: 29)),
          toDate: now,
        ),
      );

  return calculateDashboardStatistics(
    products: products,
    movements: movements,
    now: now,
    lowStockPercent: settings.lowStockPercent,
    criticalStockPercent: settings.criticalStockPercent,
  );
});
