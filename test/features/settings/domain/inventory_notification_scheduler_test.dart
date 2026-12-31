import 'package:flutter_test/flutter_test.dart';
import 'package:sufi/features/settings/domain/services/inventory_notification_scheduler.dart';

void main() {
  test('calcula el siguiente aviso diario a las 9', () {
    expect(
      nextDailyNotification(DateTime(2026, 12, 30, 8, 59)),
      DateTime(2026, 12, 30, 9),
    );
    expect(
      nextDailyNotification(DateTime(2026, 12, 30, 9)),
      DateTime(2026, 12, 31, 9),
    );
  });

  test('calcula el siguiente día semanal y respeta la hora', () {
    expect(
      nextWeeklyNotification(
        DateTime(2026, 12, 28, 10),
        weekday: DateTime.monday,
        hour: 9,
      ),
      DateTime(2027, 1, 4, 9),
    );
    expect(
      nextWeeklyNotification(
        DateTime(2026, 12, 28, 8),
        weekday: DateTime.monday,
        hour: 9,
      ),
      DateTime(2026, 12, 28, 9),
    );
  });

  test('rechaza un día semanal fuera de rango', () {
    expect(
      () => nextWeeklyNotification(DateTime(2026), weekday: 0),
      throwsArgumentError,
    );
  });
}
