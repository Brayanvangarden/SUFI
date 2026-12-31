import 'package:flutter_test/flutter_test.dart';
import 'package:sufi/shared/utils/app_date_formatter.dart';

void main() {
  test('aplica formatos guardados sin modificar la fecha', () {
    final date = DateTime(2026, 12, 3);

    expect(formatAppDate(date, 'dd/MM/yyyy'), '03/12/2026');
    expect(formatAppDate(date, 'yyyy-MM-dd'), '2026-12-03');
    expect(formatAppDate(date, 'MM/dd/yyyy'), '12/03/2026');
  });
}
