import 'package:flutter_test/flutter_test.dart';
import 'package:sufi/features/products/domain/entities/product.dart';
import 'package:sufi/features/settings/data/services/csv_exporter.dart';

void main() {
  test('exporta productos CSV con BOM y escapa comillas y saltos de línea', () {
    final product = Product(
      id: 1,
      name: 'Arroz, "especial"\nextra',
      currentQuantity: 2.5,
      optimalQuantity: 5,
      minimumQuantity: 1,
      price: 1000,
      unit: 'kg',
      isActive: true,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

    final csv = const CsvExporter().products([product]);

    expect(csv.startsWith('\uFEFFid,nombre'), isTrue);
    expect(csv, contains('"Arroz, ""especial""\nextra"'));
    expect(csv, contains('2.5,kg,1.0,5.0,1000'));
    expect(csv.endsWith('\r\n'), isTrue);
  });

  test('exporta CSV vacío con encabezados utilizables', () {
    final csv = const CsvExporter().shoppingList(const []);

    expect(csv, startsWith('\uFEFFproducto,'));
    expect(csv, endsWith('\r\n'));
  });
}
