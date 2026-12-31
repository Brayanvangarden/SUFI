import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as timezone_data;
import 'package:timezone/timezone.dart' as timezone;

import '../../domain/entities/product.dart';
import '../../domain/services/product_expiry_reminder.dart';

class LocalProductExpiryReminder implements ProductExpiryReminder {
  LocalProductExpiryReminder({
    FlutterLocalNotificationsPlugin? notifications,
    DateTime Function()? now,
  }) : _notifications = notifications ?? FlutterLocalNotificationsPlugin(),
       _now = now ?? DateTime.now;

  final FlutterLocalNotificationsPlugin _notifications;
  final DateTime Function() _now;

  Future<bool>? _initialization;

  @override
  Future<ProductExpiryReminderStatus> sync(Product product) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return ProductExpiryReminderStatus.unsupportedPlatform;
    }
    final productId = product.id;
    if (productId == null) {
      throw ArgumentError('No se puede programar un aviso sin ID de producto.');
    }

    try {
      if (!await _initialize()) {
        return ProductExpiryReminderStatus.failed;
      }
      await _notifications.cancel(id: productId);

      final expirationDate = product.expirationDate;
      if (!product.isActive || expirationDate == null) {
        return ProductExpiryReminderStatus.noExpirationDate;
      }

      final reminderAt = calculateExpiryReminderAt(expirationDate, now: _now());
      if (reminderAt == null) {
        return ProductExpiryReminderStatus.outsideReminderWindow;
      }

      final android = _notifications
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      if (android == null) {
        return ProductExpiryReminderStatus.failed;
      }

      final permissionGranted = await android.requestNotificationsPermission();
      if (permissionGranted == false ||
          await android.areNotificationsEnabled() == false) {
        return ProductExpiryReminderStatus.permissionDenied;
      }

      final localTimezone = await FlutterTimezone.getLocalTimezone();
      timezone.setLocalLocation(timezone.getLocation(localTimezone.identifier));
      final scheduledDate = timezone.TZDateTime(
        timezone.local,
        reminderAt.year,
        reminderAt.month,
        reminderAt.day,
        reminderAt.hour,
      );

      await _notifications.zonedSchedule(
        id: productId,
        title: 'Vencimiento próximo',
        body: '${product.name} vence en 14 días.',
        scheduledDate: scheduledDate,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'product_expiry_reminders',
            'Vencimientos de productos',
            channelDescription:
                'Avisos para revisar productos próximos a vencer.',
            importance: Importance.defaultImportance,
            priority: Priority.defaultPriority,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: productId.toString(),
      );
      return ProductExpiryReminderStatus.scheduled;
    } on PlatformException {
      return ProductExpiryReminderStatus.failed;
    } on MissingPluginException {
      return ProductExpiryReminderStatus.failed;
    } on timezone.LocationNotFoundException {
      return ProductExpiryReminderStatus.failed;
    }
  }

  @override
  Future<ProductExpiryReminderStatus> cancel(int productId) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return ProductExpiryReminderStatus.unsupportedPlatform;
    }

    try {
      if (!await _initialize()) {
        return ProductExpiryReminderStatus.failed;
      }
      await _notifications.cancel(id: productId);
      return ProductExpiryReminderStatus.cancelled;
    } on PlatformException {
      return ProductExpiryReminderStatus.failed;
    } on MissingPluginException {
      return ProductExpiryReminderStatus.failed;
    }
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
