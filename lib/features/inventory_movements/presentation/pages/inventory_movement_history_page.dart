import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_dimensions.dart';
import '../../../../shared/enums/movement_type.dart';
import '../../../products/domain/entities/product.dart';
import '../../../products/presentation/controllers/product_controller.dart';
import '../../../settings/presentation/controllers/app_settings_controller.dart';
import '../../../../shared/utils/app_date_formatter.dart';
import '../../domain/entities/inventory_movement.dart';
import '../controllers/inventory_movement_controller.dart';

class InventoryMovementHistoryPage extends ConsumerStatefulWidget {
  final int? initialProductId;

  const InventoryMovementHistoryPage({super.key, this.initialProductId});

  @override
  ConsumerState<InventoryMovementHistoryPage> createState() =>
      _InventoryMovementHistoryPageState();
}

class _InventoryMovementHistoryPageState
    extends ConsumerState<InventoryMovementHistoryPage> {
  int? _productId;
  MovementType? _type;
  DateTimeRange? _dateRange;

  @override
  void initState() {
    super.initState();
    _productId = widget.initialProductId;
  }

  InventoryMovementFilters get _filters => InventoryMovementFilters(
    productId: _productId,
    type: _type,
    fromDate: _dateRange?.start,
    toDate: _dateRange?.end,
  );

  Future<void> _selectDateRange() async {
    final now = DateTime.now();
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: now,
      initialDateRange: _dateRange,
    );
    if (range != null) setState(() => _dateRange = range);
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(appSettingsControllerProvider).asData?.value;
    final dateFormat = settings?.dateFormat.pattern ?? 'dd/MM/yyyy';
    final productsState = ref.watch(allProductsControllerProvider);
    final historyState = ref.watch(inventoryMovementHistoryProvider(_filters));

    return Scaffold(
      appBar: AppBar(title: const Text('Movimientos de inventario')),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(AppDimensions.spacingMd),
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.spacingMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: AppDimensions.spacingSm,
                    runSpacing: AppDimensions.spacingSm,
                    children: [
                      SizedBox(
                        width: 190,
                        child: productsState.when(
                          loading: () => const LinearProgressIndicator(),
                          error: (error, stackTrace) => const Text(
                            'No se pudieron cargar los productos.',
                          ),
                          data: (products) => _productFilter(products),
                        ),
                      ),
                      SizedBox(width: 150, child: _typeFilter()),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.spacingSm),
                  Wrap(
                    spacing: AppDimensions.spacingSm,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      OutlinedButton.icon(
                        onPressed: _selectDateRange,
                        icon: const Icon(Icons.date_range_outlined),
                        label: Text(
                          _dateRange == null
                              ? 'Filtrar fechas'
                              : '${formatAppDate(_dateRange!.start, dateFormat)} – ${formatAppDate(_dateRange!.end, dateFormat)}',
                        ),
                      ),
                      TextButton(
                        onPressed: _clearFilters,
                        child: const Text('Limpiar'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: historyState.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) =>
                  const Center(child: Text('No se pudo cargar el historial.')),
              data: (movements) {
                if (movements.isEmpty) {
                  return const Center(
                    child: Text('No hay movimientos registrados.'),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                  itemCount: movements.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final movement = movements[index];
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Icon(_iconFor(movement.type)),
                        ),
                        title: Text(movement.productName),
                        subtitle: Text(
                          '${movement.type.label} · ${movement.quantity} ${movement.productUnit} · ${formatAppDate(movement.createdAt, dateFormat)}\n'
                          '${movement.previousStock} → ${movement.newStock}',
                        ),
                        isThreeLine: true,
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () =>
                            context.push('/products/movements/${movement.id}'),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(
          _productId == null
              ? '/products/movements/new'
              : '/products/movements/new?productId=$_productId',
        ),
        icon: const Icon(Icons.add),
        label: const Text('Movimiento'),
      ),
    );
  }

  Widget _productFilter(List<Product> products) {
    final productIds = products.map((product) => product.id).toSet();
    if (_productId != null && !productIds.contains(_productId)) {
      _productId = null;
    }
    return DropdownButtonFormField<int?>(
      initialValue: _productId,
      isExpanded: true,
      decoration: const InputDecoration(labelText: 'Producto'),
      items: [
        const DropdownMenuItem<int?>(value: null, child: Text('Todos')),
        ...products.map(
          (product) => DropdownMenuItem<int?>(
            value: product.id,
            child: Text(product.name, overflow: TextOverflow.ellipsis),
          ),
        ),
      ],
      onChanged: (value) => setState(() => _productId = value),
    );
  }

  Widget _typeFilter() {
    return DropdownButtonFormField<MovementType?>(
      initialValue: _type,
      isExpanded: true,
      decoration: const InputDecoration(labelText: 'Tipo'),
      items: [
        const DropdownMenuItem<MovementType?>(
          value: null,
          child: Text('Todos'),
        ),
        ...MovementType.values.map(
          (type) => DropdownMenuItem<MovementType?>(
            value: type,
            child: Text(type.label),
          ),
        ),
      ],
      onChanged: (value) => setState(() => _type = value),
    );
  }

  void _clearFilters() {
    setState(() {
      _productId = null;
      _type = null;
      _dateRange = null;
    });
  }

  IconData _iconFor(MovementType type) => switch (type) {
    MovementType.entry => Icons.add_circle_outline,
    MovementType.exit => Icons.remove_circle_outline,
    MovementType.adjustment => Icons.tune,
  };
}
