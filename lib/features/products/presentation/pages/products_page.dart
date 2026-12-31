import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../controllers/archive_product_controller.dart';
import '../controllers/product_controller.dart';
import '../widgets/product_card.dart';
import '../../../settings/presentation/controllers/app_settings_controller.dart';
import '../../../../shared/enums/stock_status.dart';
import '../../../../shared/services/stock_status_calculator.dart';
import 'product_detail_page.dart';

class ProductsPage extends ConsumerWidget {
  const ProductsPage({super.key});

  Future<void> _confirmArchive(
    BuildContext context,
    WidgetRef ref,
    int productId,
    String productName,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Archivar producto'),
          content: Text('¿Desea archivar "$productName"?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(true);
              },
              child: const Text('Archivar'),
            ),
          ],
        );
      },
    );

    if (confirmed != true) {
      return;
    }

    final result = await ref
        .read(archiveProductControllerProvider.notifier)
        .archiveProduct(productId);

    if (!context.mounted) {
      return;
    }

    if (result != ArchiveProductResult.failed) {
      ref.invalidate(productControllerProvider);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result == ArchiveProductResult.archivedWithReminderIssue
                ? 'Producto archivado, pero no se pudo cancelar su aviso.'
                : 'Producto archivado correctamente.',
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo archivar el producto.')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsState = ref.watch(productControllerProvider);
    final settings = ref.watch(appSettingsControllerProvider).asData?.value;

    return Scaffold(
      appBar: AppBar(title: const Text('Productos')),
      body: productsState.when(
        loading: () {
          return const Center(child: CircularProgressIndicator());
        },
        error: (error, stackTrace) {
          return const Center(
            child: Text('No se pudieron cargar los productos.'),
          );
        },
        data: (products) {
          if (products.isEmpty) {
            return const Center(child: Text('No hay productos registrados.'));
          }

          final orderedProducts = [...products];
          if (settings?.outOfStockFirst ?? false) {
            orderedProducts.sort((first, second) {
              final calculator = const StockStatusCalculator();
              final firstStatus = calculator.calculate(
                currentQuantity: first.currentQuantity,
                minimumQuantity: first.minimumQuantity,
                optimalQuantity: first.optimalQuantity,
                lowStockPercent: settings?.lowStockPercent,
                criticalStockPercent: settings?.criticalStockPercent,
              );
              final secondStatus = calculator.calculate(
                currentQuantity: second.currentQuantity,
                minimumQuantity: second.minimumQuantity,
                optimalQuantity: second.optimalQuantity,
                lowStockPercent: settings?.lowStockPercent,
                criticalStockPercent: settings?.criticalStockPercent,
              );
              final firstPriority = firstStatus == StockStatus.outOfStock
                  ? 0
                  : 1;
              final secondPriority = secondStatus == StockStatus.outOfStock
                  ? 0
                  : 1;
              return firstPriority != secondPriority
                  ? firstPriority.compareTo(secondPriority)
                  : (first.id ?? 0).compareTo(second.id ?? 0);
            });
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: orderedProducts.length,
            separatorBuilder: (context, index) {
              return const SizedBox(height: 8);
            },
            itemBuilder: (context, index) {
              final product = orderedProducts[index];

              return ProductCard(
                product: product,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ProductDetailPage(product: product),
                    ),
                  );
                },
                onArchive: () {
                  _confirmArchive(context, ref, product.id!, product.name);
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/products/create');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
