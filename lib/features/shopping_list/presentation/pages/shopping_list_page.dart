import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/enums/stock_status.dart';
import '../../../../shared/services/stock_status_calculator.dart';
import '../../../products/presentation/controllers/product_controller.dart';

class ShoppingListPage extends ConsumerWidget {
  const ShoppingListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsState = ref.watch(productControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Lista de compras')),
      body: productsState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            const Center(child: Text('No se pudo cargar la lista de compras.')),
        data: (products) {
          final calculator = const StockStatusCalculator();
          final productsToBuy = products.where((product) {
            return calculator.calculate(
                  currentQuantity: product.currentQuantity,
                  minimumQuantity: product.minimumQuantity,
                  optimalQuantity: product.optimalQuantity,
                ) !=
                StockStatus.sufficient;
          }).toList();

          if (productsToBuy.isEmpty) {
            return Center(
              child: Text(
                products.isEmpty
                    ? 'Agrega productos para armar tu lista de compras.'
                    : 'No hay productos por comprar.',
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: productsToBuy.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final product = productsToBuy[index];
              final quantityToBuy =
                  product.optimalQuantity - product.currentQuantity;
              final status = product.currentQuantity <= 0
                  ? 'Agotado'
                  : 'Stock bajo';

              return Card(
                child: ListTile(
                  leading: Icon(
                    product.currentQuantity <= 0
                        ? Icons.remove_shopping_cart_outlined
                        : Icons.shopping_basket_outlined,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  title: Text(product.name),
                  subtitle: Text(
                    '$status · Hay ${product.currentQuantity} ${product.unit}',
                  ),
                  trailing: Text(
                    'Agregar ${quantityToBuy > 0 ? quantityToBuy : 0} ${product.unit}',
                    textAlign: TextAlign.end,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
