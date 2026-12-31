import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as timezone_data;
import 'package:timezone/timezone.dart' as timezone;

import '../../../../shared/enums/stock_status.dart';
import '../../../../shared/services/stock_status_calculator.dart';
import '../../../products/domain/entities/product.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/services/inventory_notification_scheduler.dart';

const _stockAlertId = 9100001;
const _shoppingReminderId = 9100002;
const _restockSummaryId = 9100003;

class LocalInventoryNotificationScheduler
    implements InventoryNotificationScheduler {
  LocalInventoryNotificationScheduler({
    FlutterLocalNotificationsPlugin? notifications,
    DateTime Function()? now,
  }) : _notifications = notifications ?? FlutterLocalNotificationsPlugin(),
       _now = now ?? DateTime.now;

  final FlutterLocalNotificationsPlugin _notifications;
  final DateTime Function() _now;
  Future<bool>? _initialization;

  @override
  Future<InventoryNotificationStatus> sync({
    required AppSettings settings,
    required List<Product> products,
  }) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return InventoryNotificationStatus.unsupportedPlatform;
    }

    try {
      if (!await _initialize()) return InventoryNotificationStatus.failed;
      final android = _androidPlugin;
      if (android == null) return InventoryNotificationStatus.failed;

      if (!settings.inventoryAlertsEnabled ||
          (!settings.notifyOutOfStockProducts &&
              !settings.notifyBelowMinimumProducts &&
              !settings.shoppingListReminder &&
              !settings.periodicRestockSummary)) {
        await _cancelAll();
        return InventoryNotificationStatus.disabled;
      }

      if (await android.areNotificationsEnabled() == false) {
        return InventoryNotificationStatus.permissionDenied;
      }

      await _setLocalTimezone();
      final localNow = _now();
      final now = timezone.TZDateTime(
        timezone.local,
        localNow.year,
        localNow.month,
        localNow.day,
        localNow.hour,
        localNow.minute,
        localNow.second,
      );
      final statusCalculator = const StockStatusCalculator();
      var outOfStockCount = 0;
      var lowStockCount = 0;
      for (final product in products) {
        if (!product.isActive) continue;
        final status = statusCalculator.calculate(
          currentQuantity: product.currentQuantity,
          minimumQuantity: product.minimumQuantity,
          optimalQuantity: product.optimalQuantity,
          lowStockPercent: settings.lowStockPercent,
          criticalStockPercent: settings.criticalStockPercent,
        );
        if (status == StockStatus.outOfStock &&
            settings.notifyOutOfStockProducts) {
          outOfStockCount++;
        } else if (status == StockStatus.low &&
            settings.notifyBelowMinimumProducts) {
          lowStockCount++;
        }
      }

      await _syncStockAlert(
        settings: settings,
        now: now,
        outOfStockCount: outOfStockCount,
        lowStockCount: lowStockCount,
      );
      await _syncShoppingReminder(settings: settings, now: now);
      await _syncRestockSummary(
        settings: settings,
        now: now,
        outOfStockCount: outOfStockCount,
        lowStockCount: lowStockCount,
      );

      return InventoryNotificationStatus.scheduled;
    } on PlatformException {
      return InventoryNotificationStatus.failed;
    } on MissingPluginException {
      return InventoryNotificationStatus.failed;
    } on timezone.LocationNotFoundException {
      return InventoryNotificationStatus.failed;
    }
  }

  @override
  Future<InventoryNotificationStatus> requestPermission() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return InventoryNotificationStatus.unsupportedPlatform;
    }

    try {
      if (!await _initialize()) return InventoryNotificationStatus.failed;
      final android = _androidPlugin;
      if (android == null) return InventoryNotificationStatus.failed;
      final granted = await android.requestNotificationsPermission();
      return granted == false ||
              await android.areNotificationsEnabled() == false
          ? InventoryNotificationStatus.permissionDenied
          : InventoryNotificationStatus.scheduled;
    } on PlatformException {
      return InventoryNotificationStatus.failed;
    } on MissingPluginException {
      return InventoryNotificationStatus.failed;
    }
  }

  AndroidFlutterLocalNotificationsPlugin? get _androidPlugin => _notifications
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  Future<void> _syncStockAlert({
    required AppSettings settings,
    required timezone.TZDateTime now,
    required int outOfStockCount,
    required int lowStockCount,
  }) async {
    if (!settings.inventoryAlertsEnabled ||
        (outOfStockCount == 0 && lowStockCount == 0)) {
      await _notifications.cancel(id: _stockAlertId);
      return;
    }

    await _notifications.zonedSchedule(
      id: _stockAlertId,
      title: 'Revisa tu inventario',
      body: _stockAlertText(outOfStockCount, lowStockCount),
      scheduledDate: _nextDailyAt(now, 9),
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'inventory_stock_alerts',
          'Alertas de inventario',
          channelDescription:
              'Avisos diarios sobre existencias agotadas o bajas.',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  Future<void> _syncShoppingReminder({
    required AppSettings settings,
    required timezone.TZDateTime now,
  }) async {
    if (!settings.inventoryAlertsEnabled || !settings.shoppingListReminder) {
      await _notifications.cancel(id: _shoppingReminderId);
      return;
    }

    await _notifications.zonedSchedule(
      id: _shoppingReminderId,
      title: 'Revisa tu lista de compras',
      body: 'Consulta en SUFI los productos que necesitan reposición.',
      scheduledDate: _nextWeeklyAt(now, DateTime.sunday, 18),
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'shopping_list_reminders',
          'Recordatorios de compras',
          channelDescription:
              'Recordatorio semanal para revisar la lista sugerida.',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
    );
  }

  Future<void> _syncRestockSummary({
    required AppSettings settings,
    required timezone.TZDateTime now,
    required int outOfStockCount,
    required int lowStockCount,
  }) async {
    if (!settings.inventoryAlertsEnabled ||
        !settings.periodicRestockSummary ||
        (outOfStockCount == 0 && lowStockCount == 0)) {
      await _notifications.cancel(id: _restockSummaryId);
      return;
    }

    await _notifications.zonedSchedule(
      id: _restockSummaryId,
      title: 'Resumen de reposición',
      body: _stockAlertText(outOfStockCount, lowStockCount),
      scheduledDate: _nextWeeklyAt(now, DateTime.monday, 9),
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'restock_summaries',
          'Resumen de reposición',
          channelDescription:
              'Resumen semanal de productos que necesitan reposición.',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
    );
  }

  String _stockAlertText(int outOfStockCount, int lowStockCount) {
    final parts = <String>[
      if (outOfStockCount > 0) '$outOfStockCount agotados',
      if (lowStockCount > 0) '$lowStockCount con nivel crítico',
    ];
    return '${parts.join(' y ')}.';
  }

  timezone.TZDateTime _nextDailyAt(timezone.TZDateTime now, int hour) {
    var scheduled = timezone.TZDateTime(
      timezone.local,
      now.year,
      now.month,
      now.day,
      hour,
    );
    if (!scheduled.isAfter(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  timezone.TZDateTime _nextWeeklyAt(
    timezone.TZDateTime now,
    int weekday,
    int hour,
  ) {
    var daysAhead = (weekday - now.weekday) % DateTime.daysPerWeek;
    var scheduled = timezone.TZDateTime(
      timezone.local,
      now.year,
      now.month,
      now.day + daysAhead,
      hour,
    );
    if (!scheduled.isAfter(now)) {
      daysAhead += DateTime.daysPerWeek;
      scheduled = timezone.TZDateTime(
        timezone.local,
        now.year,
        now.month,
        now.day + daysAhead,
        hour,
      );
    }
    return scheduled;
  }

  Future<void> _cancelAll() async {
    await _notifications.cancel(id: _stockAlertId);
    await _notifications.cancel(id: _shoppingReminderId);
    await _notifications.cancel(id: _restockSummaryId);
  }

  Future<void> _setLocalTimezone() async {
    timezone_data.initializeTimeZones();
    final localTimezone = await FlutterTimezone.getLocalTimezone();
    timezone.setLocalLocation(timezone.getLocation(localTimezone.identifier));
  }

  Future<bool> _initialize() {
    return _initialization ??= _initializeNotifications();
  }

  Future<bool> _initializeNotifications() async {
    timezone_data.initializeTimeZones();
    final initialized = await _notifications.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
    );
    return initialized != false;
  }
}
