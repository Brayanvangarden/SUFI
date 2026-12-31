import '../../../products/domain/entities/product.dart';
import '../entities/app_settings.dart';

enum InventoryNotificationStatus {
  scheduled,
  disabled,
  permissionDenied,
  unsupportedPlatform,
  failed,
}

abstract interface class InventoryNotificationScheduler {
  Future<InventoryNotificationStatus> sync({
    required AppSettings settings,
    required List<Product> products,
  });

  Future<InventoryNotificationStatus> requestPermission();
}

DateTime nextDailyNotification(DateTime now, {int hour = 9}) {
  final todayAtHour = DateTime(now.year, now.month, now.day, hour);
  return todayAtHour.isAfter(now)
      ? todayAtHour
      : todayAtHour.add(const Duration(days: 1));
}

DateTime nextWeeklyNotification(
  DateTime now, {
  required int weekday,
  int hour = 9,
}) {
  if (weekday < DateTime.monday || weekday > DateTime.sunday) {
    throw ArgumentError.value(weekday, 'weekday', 'Debe ser 1..7.');
  }
  var daysAhead = (weekday - now.weekday) % DateTime.daysPerWeek;
  var scheduled = DateTime(now.year, now.month, now.day + daysAhead, hour);
  if (!scheduled.isAfter(now)) {
    daysAhead += DateTime.daysPerWeek;
    scheduled = DateTime(now.year, now.month, now.day + daysAhead, hour);
  }
  return scheduled;
}
