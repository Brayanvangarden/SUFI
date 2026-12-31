import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../products/presentation/controllers/product_controller.dart';
import '../../domain/services/inventory_notification_scheduler.dart';
import '../controllers/app_settings_controller.dart';

final inventoryNotificationSyncProvider =
    FutureProvider<InventoryNotificationStatus>((ref) async {
      final settings = await ref.watch(appSettingsControllerProvider.future);
      final products = await ref.watch(productControllerProvider.future);
      return ref
          .watch(inventoryNotificationSchedulerProvider)
          .sync(settings: settings, products: products);
    });
