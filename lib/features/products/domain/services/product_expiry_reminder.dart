import '../entities/product.dart';

enum ProductExpiryReminderStatus {
  scheduled,
  noExpirationDate,
  outsideReminderWindow,
  permissionDenied,
  unsupportedPlatform,
  failed,
  cancelled,
}

abstract interface class ProductExpiryReminder {
  Future<ProductExpiryReminderStatus> sync(Product product);

  Future<ProductExpiryReminderStatus> cancel(int productId);
}

DateTime? calculateExpiryReminderAt(
  DateTime expirationDate, {
  required DateTime now,
}) {
  final reminderAt = DateTime(
    expirationDate.year,
    expirationDate.month,
    expirationDate.day - 14,
    9,
  );
  return reminderAt.isAfter(now) ? reminderAt : null;
}
