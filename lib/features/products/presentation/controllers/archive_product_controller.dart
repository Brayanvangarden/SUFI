import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/core_providers.dart';
import '../../domain/services/product_expiry_reminder.dart';

enum ArchiveProductResult { archived, archivedWithReminderIssue, failed }

final archiveProductControllerProvider =
    AsyncNotifierProvider<ArchiveProductController, void>(
      ArchiveProductController.new,
    );

class ArchiveProductController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<ArchiveProductResult> archiveProduct(int productId) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(
      () => ref.read(archiveProductProvider).call(productId),
    );
    state = result;
    if (result.hasError) {
      return ArchiveProductResult.failed;
    }

    final reminderStatus = await ref
        .read(productExpiryReminderProvider)
        .cancel(productId);
    return reminderStatus == ProductExpiryReminderStatus.failed
        ? ArchiveProductResult.archivedWithReminderIssue
        : ArchiveProductResult.archived;
  }
}
