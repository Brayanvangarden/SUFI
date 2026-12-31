import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../shared/enums/stock_status.dart';
import '../../../products/presentation/controllers/product_controller.dart';
import '../../../settings/presentation/controllers/app_settings_controller.dart';
import '../shopping_list_estimate.dart';

class ShoppingListPage extends ConsumerStatefulWidget {
  const ShoppingListPage({super.key});

  @override
  ConsumerState<ShoppingListPage> createState() => _ShoppingListPageState();
}

class _ShoppingListPageState extends ConsumerState<ShoppingListPage> {
  final Set<int> _selectedOptionalProductIds = {};

  Future<void> _shareSuggestions(
    List<ShoppingListSuggestion> missing,
    List<ShoppingListSuggestion> selectedOptional,
  ) async {
    try {
      await SharePlus.instance.share(
        ShareParams(
          title: 'Lista sugerida por SUFI',
          text: buildShoppingListShareText(
            missing: missing,
            selectedOptional: selectedOptional,
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo compartir la lista.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final productsState = ref.watch(productControllerProvider);
    final settings = ref.watch(appSettingsControllerProvider).asData?.value;
    return Scaffold(
      appBar: AppBar(title: const Text('Lista sugerida')),
      body: productsState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            const Center(child: Text('No se pudo cargar la lista sugerida.')),
        data: (products) {
          final suggestions = buildShoppingListSuggestions(
            products,
            lowStockPercent: settings?.lowStockPercent,
            criticalStockPercent: settings?.criticalStockPercent,
          );
          final missing = suggestions
              .where(
                (suggestion) =>
                    suggestion.status == StockStatus.outOfStock ||
                    suggestion.status == StockStatus.low,
              )
              .toList();
          final optional = suggestions
              .where(
                (suggestion) => suggestion.status == StockStatus.runningLow,
              )
              .toList();
          final selectedOptional = optional
              .where(
                (suggestion) =>
                    suggestion.product.id != null &&
                    _selectedOptionalProductIds.contains(suggestion.product.id),
              )
              .toList();

          if (missing.isEmpty && optional.isEmpty) {
            return const Center(
              child: Text(
                'No hay productos para incluir en la lista sugerida.',
              ),
            );
          }

          final missingTotal = estimateShoppingListTotal(missing);
          final optionalTotal = estimateShoppingListTotal(selectedOptional);
          final selectedTotal = missingTotal + optionalTotal;
          final canShare = missing.isNotEmpty || selectedOptional.isNotEmpty;

          return ListView(
            padding: const EdgeInsets.all(AppDimensions.spacingMd),
            children: [
              if (missing.isNotEmpty) ...[
                Text('Hace falta', style: AppTextStyles.heading),
                const SizedBox(height: AppDimensions.spacingSm),
                ...missing.map(
                  (suggestion) => _SuggestionCard(suggestion: suggestion),
                ),
                const SizedBox(height: AppDimensions.spacingMd),
              ],
              if (optional.isNotEmpty) ...[
                Text('Queda poco (opcional)', style: AppTextStyles.heading),
                const SizedBox(height: AppDimensions.spacingSm),
                ...optional.map((suggestion) {
                  final productId = suggestion.product.id;
                  return _SuggestionCard(
                    suggestion: suggestion,
                    isOptional: true,
                    isSelected:
                        productId != null &&
                        _selectedOptionalProductIds.contains(productId),
                    onSelectionChanged: productId == null
                        ? null
                        : (isSelected) {
                            setState(() {
                              if (isSelected) {
                                _selectedOptionalProductIds.add(productId);
                              } else {
                                _selectedOptionalProductIds.remove(productId);
                              }
                            });
                          },
                  );
                }),
              ],
              const SizedBox(height: AppDimensions.spacingSm),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.spacingMd),
                  child: Column(
                    children: [
                      _TotalRow(
                        label: 'Total de “Hace falta”',
                        value: missingTotal,
                      ),
                      const SizedBox(height: AppDimensions.spacingSm),
                      _TotalRow(
                        label: 'Opcionales seleccionados',
                        value: optionalTotal,
                      ),
                      const Divider(height: AppDimensions.spacingLg),
                      _TotalRow(
                        label: 'Total seleccionado',
                        value: selectedTotal,
                        emphasized: true,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.spacingSm),
              OutlinedButton.icon(
                onPressed: canShare
                    ? () => _shareSuggestions(missing, selectedOptional)
                    : null,
                icon: const Icon(Icons.share_outlined),
                label: const Text('Compartir lista sugerida'),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SuggestionCard extends StatelessWidget {
  final ShoppingListSuggestion suggestion;
  final bool isOptional;
  final bool isSelected;
  final ValueChanged<bool>? onSelectionChanged;

  const _SuggestionCard({
    required this.suggestion,
    this.isOptional = false,
    this.isSelected = false,
    this.onSelectionChanged,
  });

  @override
  Widget build(BuildContext context) {
    final product = suggestion.product;
    final brand = product.brand?.trim();
    final subtitle = <Widget>[
      if (brand != null && brand.isNotEmpty) Text('Marca: $brand'),
      if (isOptional)
        const Text('Opcional; no cambia las existencias.')
      else if (brand == null || brand.isEmpty)
        const Text('Se recomienda incluir este producto.'),
    ];
    return Card(
      child: Column(
        children: [
          if (isOptional)
            CheckboxListTile(
              value: isSelected,
              onChanged: onSelectionChanged == null
                  ? null
                  : (value) => onSelectionChanged!(value ?? false),
              title: Text(product.name),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: subtitle,
              ),
              controlAffinity: ListTileControlAffinity.leading,
            )
          else
            ListTile(
              leading: const Icon(Icons.priority_high),
              title: Text(product.name),
              subtitle: subtitle.isEmpty
                  ? null
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: subtitle,
                    ),
            ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(AppDimensions.spacingMd),
            child: Column(
              children: [
                _DetailRow(
                  label: 'Existencia actual',
                  value: '${product.currentQuantity} ${product.unit}',
                ),
                _DetailRow(
                  label: 'Cantidad sugerida',
                  value: '${suggestion.quantity} ${product.unit}',
                ),
                _DetailRow(
                  label: 'Precio unitario',
                  value: '₡${product.price}',
                ),
                _DetailRow(
                  label: 'Subtotal',
                  value: '₡${suggestion.subtotal}',
                  emphasized: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final bool emphasized;

  const _DetailRow({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = emphasized
        ? AppTextStyles.label
        : AppTextStyles.bodySecondary;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.spacingXs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: style)),
          const SizedBox(width: AppDimensions.spacingMd),
          Flexible(
            child: Text(value, textAlign: TextAlign.end, style: style),
          ),
        ],
      ),
    );
  }
}

class _TotalRow extends StatelessWidget {
  final String label;
  final int value;
  final bool emphasized;

  const _TotalRow({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = emphasized ? AppTextStyles.heading : AppTextStyles.body;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text('₡$value', style: style),
      ],
    );
  }
}
