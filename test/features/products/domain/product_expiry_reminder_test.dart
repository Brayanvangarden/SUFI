import 'package:flutter_test/flutter_test.dart';
import 'package:sufi/features/products/domain/services/product_expiry_reminder.dart';

void main() {
  test('programa el aviso a las 9:00 catorce días antes', () {
    final now = DateTime(2026, 12, 30, 8);

    final reminderAt = calculateExpiryReminderAt(
      DateTime(2027, 1, 13),
      now: now,
    );

    expect(reminderAt, DateTime(2026, 12, 30, 9));
  });

  test('no programa el aviso si ya quedan menos de catorce días', () {
    final reminderAt = calculateExpiryReminderAt(
      DateTime(2027, 1, 12),
      now: DateTime(2026, 12, 30, 8),
    );

    expect(reminderAt, isNull);
  });

  test('no programa el aviso si la hora prevista ya pasó', () {
    final reminderAt = calculateExpiryReminderAt(
      DateTime(2027, 1, 13),
      now: DateTime(2026, 12, 30, 9),
    );

    expect(reminderAt, isNull);
  });
}
