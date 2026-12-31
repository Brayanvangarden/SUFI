import 'package:flutter_test/flutter_test.dart';
import 'package:sufi/features/products/domain/entities/product.dart';
import 'package:sufi/features/shopping_list/presentation/shopping_list_estimate.dart';
import 'package:sufi/shared/enums/stock_status.dart';

void main() {
  Product product({
    required String name,
    required double current,
    required double minimum,
    required double optimal,
    required int price,
    bool isActive = true,
  }) => Product(
    name: name,
    currentQuantity: current,
    optimalQuantity: optimal,
    minimumQuantity: minimum,
    price: price,
    unit: 'kg',
    isActive: isActive,
    createdAt: DateTime(2026),
    updatedAt: DateTime(2026),
  );

  test('redondea cada subtotal y luego suma los subtotales', () {
    final suggestions = buildShoppingListSuggestions([
      product(name: 'Avena', current: 0.5, minimum: 1, optimal: 1, price: 5),
      product(name: 'Arroz', current: 0.5, minimum: 1, optimal: 1, price: 7),
    ]);

    expect(suggestions.map((item) => item.subtotal), [3, 4]);
    expect(estimateShoppingListTotal(suggestions), 7);
  });

  test(
    'solo incluye activos y clasifica las dos secciones con el calculador',
    () {
      final suggestions = buildShoppingListSuggestions([
        product(name: 'Agotado', current: 0, minimum: 2, optimal: 10, price: 2),
        product(
          name: 'Bajo mínima',
          current: 1,
          minimum: 2,
          optimal: 10,
          price: 2,
        ),
        product(
          name: 'En mínima',
          current: 2,
          minimum: 2,
          optimal: 10,
          price: 2,
        ),
        product(
          name: 'Punto medio',
          current: 6,
          minimum: 2,
          optimal: 10,
          price: 2,
        ),
        product(
          name: 'Sobre punto medio',
          current: 6.1,
          minimum: 2,
          optimal: 10,
          price: 2,
        ),
        product(
          name: 'Mínima igual a óptima',
          current: 4,
          minimum: 4,
          optimal: 4,
          price: 2,
        ),
        product(
          name: 'Archivado',
          current: 0,
          minimum: 2,
          optimal: 10,
          price: 2,
          isActive: false,
        ),
      ]);

      expect(suggestions.map((item) => item.product.name), [
        'Agotado',
        'Bajo mínima',
        'En mínima',
        'Punto medio',
      ]);
      expect(suggestions.map((item) => item.status), [
        StockStatus.outOfStock,
        StockStatus.low,
        StockStatus.runningLow,
        StockStatus.runningLow,
      ]);
    },
  );

  test('limita a cero la cantidad sugerida si supera el óptimo', () {
    final suggestions = buildShoppingListSuggestions([
      product(name: 'Sal', current: 2, minimum: 3, optimal: 1, price: 100),
    ]);

    expect(suggestions.single.quantity, 0);
    expect(suggestions.single.subtotal, 0);
  });

  test('compartir incluye todos los requeridos y solo opcionales marcados', () {
    final suggestions = buildShoppingListSuggestions([
      product(name: 'Falta', current: 0, minimum: 1, optimal: 1, price: 5),
      product(name: 'Marcado', current: 1, minimum: 1, optimal: 5, price: 7),
      product(name: 'Sin marcar', current: 1, minimum: 1, optimal: 5, price: 3),
    ]);
    final missing = suggestions
        .where((item) => item.status != StockStatus.runningLow)
        .toList();
    final selectedOptional = suggestions
        .where((item) => item.product.name == 'Marcado')
        .toList();
    final shareText = buildShoppingListShareText(
      missing: missing,
      selectedOptional: selectedOptional,
    );

    expect(shareText, contains('Falta'));
    expect(shareText, contains('Marcado'));
    expect(shareText, isNot(contains('Sin marcar')));
    expect(shareText, contains('Total seleccionado: ₡33'));
  });
}
