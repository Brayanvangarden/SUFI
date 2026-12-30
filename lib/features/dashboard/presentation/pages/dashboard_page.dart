import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../shared/enums/stock_status.dart';
import '../../../../shared/services/stock_status_calculator.dart';
import '../../../products/presentation/controllers/product_controller.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsState = ref.watch(productControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Sufi')),
      body: productsState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            const Center(child: Text('No se pudo cargar el inventario.')),
        data: (products) {
          final stockCalculator = const StockStatusCalculator();
          final lowStockProducts = products.where((product) {
            return stockCalculator.calculate(
                  currentQuantity: product.currentQuantity,
                  minimumQuantity: product.minimumQuantity,
                  optimalQuantity: product.optimalQuantity,
                ) !=
                StockStatus.sufficient;
          }).toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.spacingMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Hola 👋', style: AppTextStyles.title),
                const SizedBox(height: AppDimensions.spacingSm),
                const Text(
                  'Este es el estado de tu hogar.',
                  style: AppTextStyles.bodySecondary,
                ),
                const SizedBox(height: AppDimensions.spacingLg),
                Row(
                  children: [
                    Expanded(
                      child: _SummaryCard(
                        title: 'Productos',
                        value: '${products.length}',
                        icon: Icons.inventory_2_outlined,
                        onTap: () => context.go('/products'),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.spacingMd),
                    Expanded(
                      child: _SummaryCard(
                        title: 'Stock bajo',
                        value: '${lowStockProducts.length}',
                        icon: Icons.warning_amber_outlined,
                        onTap: () => context.go('/shopping-list'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.spacingLg),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppDimensions.spacingMd),
                    child: Row(
                      children: [
                        Icon(
                          lowStockProducts.isEmpty
                              ? Icons.check_circle_outline
                              : Icons.shopping_cart_outlined,
                          color: Theme.of(context).colorScheme.primary,
                          size: 32,
                        ),
                        const SizedBox(width: AppDimensions.spacingMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                lowStockProducts.isEmpty
                                    ? 'Todo en orden'
                                    : 'Productos para revisar',
                                style: AppTextStyles.heading,
                              ),
                              const SizedBox(height: AppDimensions.spacingXs),
                              Text(
                                products.isEmpty
                                    ? 'Aún no tienes productos registrados.'
                                    : lowStockProducts.isEmpty
                                    ? 'Todos tus productos tienen suficiente existencia.'
                                    : '${lowStockProducts.length} producto(s) están agotados o por debajo del mínimo.',
                                style: AppTextStyles.bodySecondary,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  const _SummaryCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.spacingMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: AppDimensions.spacingSm),
              Text(value, style: AppTextStyles.title),
              const SizedBox(height: AppDimensions.spacingXs),
              Text(title, style: AppTextStyles.bodySecondary),
            ],
          ),
        ),
      ),
    );
  }
}
