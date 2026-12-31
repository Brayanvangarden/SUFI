import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'edit_product_page.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../shared/enums/stock_status.dart';
import '../../../../shared/services/stock_status_calculator.dart';
import '../../../../shared/utils/app_date_formatter.dart';
import '../../domain/entities/product.dart';
import '../controllers/product_controller.dart';
import '../../../settings/presentation/controllers/app_settings_controller.dart';

class ProductDetailPage extends ConsumerWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsControllerProvider).asData?.value;
    final products =
        ref.watch(productControllerProvider).asData?.value ?? const <Product>[];
    var currentProduct = product;
    for (final item in products) {
      if (item.id == product.id) {
        currentProduct = item;
        break;
      }
    }
    final status = const StockStatusCalculator().calculate(
      currentQuantity: currentProduct.currentQuantity,
      minimumQuantity: currentProduct.minimumQuantity,
      optimalQuantity: currentProduct.optimalQuantity,
      lowStockPercent: settings?.lowStockPercent,
      criticalStockPercent: settings?.criticalStockPercent,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Detalle del producto')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(currentProduct.name, style: AppTextStyles.title),

            const SizedBox(height: AppDimensions.spacingSm),

            if (currentProduct.brand != null &&
                currentProduct.brand!.trim().isNotEmpty)
              Text(
                'Marca: ${currentProduct.brand!.trim()}',
                style: AppTextStyles.bodySecondary,
              ),

            const SizedBox(height: AppDimensions.spacingSm),

            if (currentProduct.description != null &&
                currentProduct.description!.trim().isNotEmpty)
              Text(
                currentProduct.description!,
                style: AppTextStyles.bodySecondary,
              ),

            const SizedBox(height: AppDimensions.spacingLg),

            _InfoCard(
              title: 'Inventario',
              children: [
                _InfoRow(
                  label: 'Cantidad actual',
                  value:
                      '${currentProduct.currentQuantity} ${currentProduct.unit}',
                ),
                _InfoRow(
                  label: 'Cantidad mínima',
                  value:
                      '${currentProduct.minimumQuantity} ${currentProduct.unit}',
                ),
                _InfoRow(
                  label: 'Cantidad óptima',
                  value:
                      '${currentProduct.optimalQuantity} ${currentProduct.unit}',
                ),
                _InfoRow(
                  label: 'Vencimiento',
                  value: currentProduct.expirationDate == null
                      ? 'Sin fecha'
                      : formatAppDate(
                          currentProduct.expirationDate!,
                          settings?.dateFormat.pattern ?? 'dd/MM/yyyy',
                        ),
                ),
              ],
            ),

            const SizedBox(height: AppDimensions.spacingMd),

            _InfoCard(
              title: 'Estado',
              children: [
                Row(
                  children: [
                    _StockIndicator(status: status),
                    const SizedBox(width: AppDimensions.spacingSm),
                    Text(_statusText(status), style: AppTextStyles.heading),
                  ],
                ),
              ],
            ),

            const SizedBox(height: AppDimensions.spacingMd),

            _InfoCard(
              title: 'Precio',
              children: [
                _InfoRow(
                  label: 'Precio por ${currentProduct.unit}',
                  value: '₡${currentProduct.price}',
                ),
              ],
            ),

            const SizedBox(height: AppDimensions.spacingLg),

            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => context.push(
                  '/products/movements/new?productId=${currentProduct.id}',
                ),
                icon: const Icon(Icons.swap_vert_circle_outlined),
                label: const Text('Registrar movimiento'),
              ),
            ),

            const SizedBox(height: AppDimensions.spacingSm),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => context.push(
                  '/products/movements?productId=${currentProduct.id}',
                ),
                icon: const Icon(Icons.history),
                label: const Text('Ver movimientos'),
              ),
            ),

            const SizedBox(height: AppDimensions.spacingMd),

            SizedBox(
              width: double.infinity,
              height: AppDimensions.buttonHeight,
              child: FilledButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          EditProductPage(productId: currentProduct.id!),
                    ),
                  );
                },
                icon: const Icon(Icons.edit),
                label: const Text('Editar producto'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _statusText(StockStatus status) {
    return switch (status) {
      StockStatus.sufficient => 'Suficiente',
      StockStatus.low => 'Cantidad baja',
      StockStatus.runningLow => 'Queda poco',
      StockStatus.outOfStock => 'Agotado',
    };
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _InfoCard({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spacingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.heading),
            const SizedBox(height: AppDimensions.spacingMd),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.spacingSm),
      child: Row(
        children: [
          Expanded(child: Text(label, style: AppTextStyles.bodySecondary)),
          Text(value, style: AppTextStyles.label),
        ],
      ),
    );
  }
}

class _StockIndicator extends StatelessWidget {
  final StockStatus status;

  const _StockIndicator({required this.status});

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      StockStatus.sufficient => Theme.of(context).colorScheme.primary,
      StockStatus.low => Colors.orange,
      StockStatus.runningLow => Colors.orange,
      StockStatus.outOfStock => Colors.red,
    };

    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
