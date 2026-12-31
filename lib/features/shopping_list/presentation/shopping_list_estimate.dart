import '../../products/domain/entities/product.dart';
import '../../../../shared/enums/stock_status.dart';
import '../../../../shared/services/stock_status_calculator.dart';

class ShoppingListSuggestion {
  final Product product;
  final StockStatus status;
  final double quantity;
  final int subtotal;

  const ShoppingListSuggestion({
    required this.product,
    required this.status,
    required this.quantity,
    required this.subtotal,
  });
}

List<ShoppingListSuggestion> buildShoppingListSuggestions(
  List<Product> products, {
  int? lowStockPercent,
  int? criticalStockPercent,
}) {
  const calculator = StockStatusCalculator();
  return products
      .where((product) => product.isActive)
      .map((product) {
        final status = calculator.calculate(
          currentQuantity: product.currentQuantity,
          minimumQuantity: product.minimumQuantity,
          optimalQuantity: product.optimalQuantity,
          lowStockPercent: lowStockPercent,
          criticalStockPercent: criticalStockPercent,
        );
        if (status == StockStatus.sufficient) return null;

        final quantity = (product.optimalQuantity - product.currentQuantity)
            .clamp(0, double.infinity)
            .toDouble();
        return ShoppingListSuggestion(
          product: product,
          status: status,
          quantity: quantity,
          subtotal: (quantity * product.price).round(),
        );
      })
      .whereType<ShoppingListSuggestion>()
      .toList();
}

int estimateShoppingListTotal(Iterable<ShoppingListSuggestion> suggestions) =>
    suggestions.fold(0, (total, item) => total + item.subtotal);

String buildShoppingListShareText({
  required List<ShoppingListSuggestion> missing,
  required List<ShoppingListSuggestion> selectedOptional,
}) {
  final lines = <String>['Lista sugerida por SUFI', ''];
  if (missing.isNotEmpty) {
    lines.add('Hace falta:');
    lines.addAll(missing.map(_formatSuggestion));
    lines.add('');
  }
  if (selectedOptional.isNotEmpty) {
    lines.add('Queda poco:');
    lines.addAll(selectedOptional.map(_formatSuggestion));
    lines.add('');
  }
  lines.add(
    'Total seleccionado: ₡${estimateShoppingListTotal([...missing, ...selectedOptional])}',
  );
  return lines.join('\n');
}

String _formatSuggestion(ShoppingListSuggestion suggestion) {
  final product = suggestion.product;
  final brand = product.brand?.trim();
  final brandSuffix = brand == null || brand.isEmpty ? '' : ' ($brand)';
  return '• ${product.name}$brandSuffix: existencia ${product.currentQuantity} ${product.unit}; '
      'sugerido ${suggestion.quantity} ${product.unit}; '
      'precio unitario ₡${product.price}; subtotal ₡${suggestion.subtotal}';
}
