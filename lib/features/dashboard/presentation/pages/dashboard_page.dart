import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../dashboard_statistics.dart';
import '../providers/dashboard_statistics_provider.dart';
import '../../../settings/presentation/controllers/app_settings_controller.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statisticsState = ref.watch(dashboardStatisticsProvider);
    final settings = ref.watch(appSettingsControllerProvider).asData?.value;

    return Scaffold(
      appBar: AppBar(title: Text(settings?.homeName ?? 'Sufi')),
      body: statisticsState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            const Center(child: Text('No se pudo cargar el inventario.')),
        data: (statistics) {
          final products = statistics.products;
          final missingCount =
              statistics.outOfStockCount + statistics.lowStockCount;
          final runningLowCount = statistics.runningLowCount;
          final needsAttention = missingCount + runningLowCount > 0;
          final missingSummary = missingCount == 1
              ? 'Hace falta 1 producto'
              : 'Hacen falta $missingCount productos';
          final runningLowSummary = runningLowCount == 1
              ? '1 producto queda con poco stock'
              : '$runningLowCount productos quedan con poco stock';
          final stockSummary = [
            if (missingCount > 0) missingSummary,
            if (runningLowCount > 0) runningLowSummary,
          ].join(' · ');

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.spacingMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hola 👋', style: AppTextStyles.title),
                const SizedBox(height: AppDimensions.spacingSm),
                const Text(
                  'Este es el estado de tu hogar.',
                  style: AppTextStyles.bodySecondary,
                ),
                const SizedBox(height: AppDimensions.spacingLg),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cardWidth =
                        (constraints.maxWidth - AppDimensions.spacingMd) / 2;
                    return Wrap(
                      spacing: AppDimensions.spacingMd,
                      runSpacing: AppDimensions.spacingMd,
                      children: [
                        SizedBox(
                          width: cardWidth,
                          child: _SummaryCard(
                            title: 'Productos',
                            value: '${products.length}',
                            icon: Icons.inventory_2_outlined,
                            onTap: () => context.go('/products'),
                          ),
                        ),
                        SizedBox(
                          width: cardWidth,
                          child: _SummaryCard(
                            title: 'Hace falta',
                            value: '$missingCount',
                            icon: Icons.priority_high,
                            onTap: () => context.go('/shopping-list'),
                          ),
                        ),
                        SizedBox(
                          width: cardWidth,
                          child: _SummaryCard(
                            title: 'Queda poco',
                            value: '$runningLowCount',
                            icon: Icons.warning_amber_outlined,
                            onTap: () => context.go('/shopping-list'),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: AppDimensions.spacingLg),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppDimensions.spacingMd),
                    child: Row(
                      children: [
                        Icon(
                          !needsAttention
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
                                !needsAttention
                                    ? 'Todo en orden'
                                    : 'Revisa la lista sugerida',
                                style: AppTextStyles.heading,
                              ),
                              const SizedBox(height: AppDimensions.spacingXs),
                              Text(
                                products.isEmpty
                                    ? 'Aún no tienes productos registrados.'
                                    : !needsAttention
                                    ? 'Todos tus productos tienen suficiente existencia.'
                                    : '$stockSummary.',
                                style: AppTextStyles.bodySecondary,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingLg),
                const Text(
                  'Estadísticas del inventario',
                  style: AppTextStyles.heading,
                ),
                const SizedBox(height: AppDimensions.spacingMd),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cardWidth =
                        (constraints.maxWidth - AppDimensions.spacingMd) / 2;
                    return Wrap(
                      spacing: AppDimensions.spacingMd,
                      runSpacing: AppDimensions.spacingMd,
                      children: [
                        SizedBox(
                          width: cardWidth,
                          child: _StatisticsCard(
                            title: 'Valor estimado',
                            value: '₡${statistics.estimatedInventoryValue}',
                            detail: 'Existencias al precio registrado',
                            icon: Icons.payments_outlined,
                          ),
                        ),
                        SizedBox(
                          width: cardWidth,
                          child: _StatisticsCard(
                            title: 'Por vencer',
                            value: '${statistics.expiringWithin30DaysCount}',
                            detail: 'Próximos 30 días',
                            icon: Icons.event_available_outlined,
                          ),
                        ),
                        SizedBox(
                          width: cardWidth,
                          child: _StatisticsCard(
                            title: 'Vencidos',
                            value: '${statistics.expiredProductCount}',
                            detail: 'Revisa estos productos',
                            icon: Icons.event_busy_outlined,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: AppDimensions.spacingLg),
                _ProductBarChart(
                  title: 'Más existencias',
                  description: 'Cantidad actual por producto y unidad.',
                  products: statistics.mostInStock,
                  emptyMessage: 'No hay existencias registradas.',
                ),
                const SizedBox(height: AppDimensions.spacingMd),
                _ProductBarChart(
                  title: 'Más salidas · últimos 30 días',
                  description:
                      'Cantidad retirada, con la unidad de cada producto.',
                  products: statistics.mostOutflow,
                  emptyMessage: 'No hay salidas registradas en este periodo.',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _StatisticsCard extends StatelessWidget {
  final String title;
  final String value;
  final String detail;
  final IconData icon;

  const _StatisticsCard({
    required this.title,
    required this.value,
    required this.detail,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spacingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: AppDimensions.spacingSm),
            Text(title, style: AppTextStyles.bodySecondary),
            const SizedBox(height: AppDimensions.spacingXs),
            Text(value, style: AppTextStyles.heading, maxLines: 1),
            const SizedBox(height: AppDimensions.spacingXs),
            Text(detail, style: AppTextStyles.bodySecondary),
          ],
        ),
      ),
    );
  }
}

class _ProductBarChart extends StatelessWidget {
  final String title;
  final String description;
  final List<DashboardProductMetric> products;
  final String emptyMessage;

  const _ProductBarChart({
    required this.title,
    required this.description,
    required this.products,
    required this.emptyMessage,
  });

  @override
  Widget build(BuildContext context) {
    final maximum = products.fold<double>(
      0,
      (currentMaximum, product) =>
          product.amount > currentMaximum ? product.amount : currentMaximum,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spacingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.heading),
            const SizedBox(height: AppDimensions.spacingXs),
            Text(description, style: AppTextStyles.bodySecondary),
            const SizedBox(height: AppDimensions.spacingMd),
            if (products.isEmpty)
              Text(emptyMessage, style: AppTextStyles.bodySecondary)
            else
              ...products.map((product) {
                final valueLabel =
                    '${_formatQuantity(product.amount)} ${product.unit}';
                return Padding(
                  padding: const EdgeInsets.only(
                    bottom: AppDimensions.spacingMd,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              product.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.label,
                            ),
                          ),
                          const SizedBox(width: AppDimensions.spacingSm),
                          Text(valueLabel, style: AppTextStyles.bodySecondary),
                        ],
                      ),
                      const SizedBox(height: AppDimensions.spacingXs),
                      Semantics(
                        label: '$valueLabel de ${product.name}',
                        child: ExcludeSemantics(
                          child: LinearProgressIndicator(
                            value: product.amount / maximum,
                            minHeight: 8,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}

String _formatQuantity(double quantity) {
  return quantity == quantity.roundToDouble()
      ? quantity.toStringAsFixed(0)
      : quantity.toString();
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
