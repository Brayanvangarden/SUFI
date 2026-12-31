import 'package:flutter_test/flutter_test.dart';

import 'package:sufi/shared/enums/stock_status.dart';
import 'package:sufi/shared/services/stock_status_calculator.dart';

void main() {
  group('StockStatusCalculator', () {
    const calculator = StockStatusCalculator();

    test('cero se clasifica como agotado incluso con mínima cero', () {
      expect(
        calculator.calculate(
          currentQuantity: 0,
          minimumQuantity: 0,
          optimalQuantity: 5,
        ),
        StockStatus.outOfStock,
      );
    });

    test('cantidad menor que la mínima requiere reposición', () {
      expect(
        calculator.calculate(
          currentQuantity: 0.99,
          minimumQuantity: 1,
          optimalQuantity: 5,
        ),
        StockStatus.low,
      );
    });

    test('cantidad igual a la mínima queda en la sección opcional', () {
      expect(
        calculator.calculate(
          currentQuantity: 1,
          minimumQuantity: 1,
          optimalQuantity: 5,
        ),
        StockStatus.runningLow,
      );
    });

    test('el punto medio se incluye en queda poco', () {
      expect(
        calculator.calculate(
          currentQuantity: 3,
          minimumQuantity: 1,
          optimalQuantity: 5,
        ),
        StockStatus.runningLow,
      );
    });

    test('por encima del punto medio no aparece en ninguna sección', () {
      expect(
        calculator.calculate(
          currentQuantity: 3.01,
          minimumQuantity: 1,
          optimalQuantity: 5,
        ),
        StockStatus.sufficient,
      );
    });

    test('mínima igual a óptima no crea una sección opcional', () {
      expect(
        calculator.calculate(
          currentQuantity: 4,
          minimumQuantity: 4,
          optimalQuantity: 4,
        ),
        StockStatus.sufficient,
      );
    });

    test('por debajo de óptimo igual a mínima todavía hace falta', () {
      expect(
        calculator.calculate(
          currentQuantity: 3.99,
          minimumQuantity: 4,
          optimalQuantity: 4,
        ),
        StockStatus.low,
      );
    });

    test('cantidad igual a óptima es suficiente', () {
      expect(
        calculator.calculate(
          currentQuantity: 5,
          minimumQuantity: 1,
          optimalQuantity: 5,
        ),
        StockStatus.sufficient,
      );
    });
  });
}
