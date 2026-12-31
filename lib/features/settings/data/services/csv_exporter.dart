import '../../../products/domain/entities/product.dart';

class CsvExporter {
  const CsvExporter();

  String products(List<Product> products) {
    return _encode([
      [
        'id',
        'nombre',
        'marca',
        'descripcion',
        'existencia',
        'unidad',
        'minimo',
        'optimo',
        'precio_unitario_CRC',
        'vencimiento',
        'activo',
      ],
      ...products.map(
        (product) => [
          product.id,
          product.name,
          product.brand,
          product.description,
          product.currentQuantity,
          product.unit,
          product.minimumQuantity,
          product.optimalQuantity,
          product.price,
          product.expirationDate?.toIso8601String().split('T').first,
          product.isActive,
        ],
      ),
    ]);
  }

  String movements(List<InventoryMovementExportRow> movements) {
    return _encode([
      [
        'id',
        'producto_id',
        'producto',
        'tipo',
        'cantidad',
        'unidad',
        'existencia_anterior',
        'existencia_nueva',
        'observacion',
        'fecha',
      ],
      ...movements.map(
        (movement) => [
          movement.id,
          movement.productId,
          movement.productName,
          movement.type,
          movement.quantity,
          movement.unit,
          movement.previousStock,
          movement.newStock,
          movement.description,
          movement.createdAt.toIso8601String(),
        ],
      ),
    ]);
  }

  String shoppingList(List<ShoppingListExportRow> items) {
    return _encode([
      [
        'producto',
        'existencia_actual',
        'cantidad_sugerida',
        'unidad',
        'precio_unitario_CRC',
        'subtotal_estimado_CRC',
        'estado',
      ],
      ...items.map(
        (item) => [
          item.productName,
          item.currentQuantity,
          item.suggestedQuantity,
          item.unit,
          item.unitPrice,
          item.subtotal,
          item.status,
        ],
      ),
    ]);
  }

  String _encode(List<List<Object?>> rows) {
    final content = rows.map((row) => row.map(_escape).join(',')).join('\r\n');
    return '\uFEFF$content\r\n';
  }

  String _escape(Object? value) {
    if (value == null) return '';
    final text = value.toString();
    if (!text.contains(RegExp(r'[,"\r\n]'))) return text;
    return '"${text.replaceAll('"', '""')}"';
  }
}

class InventoryMovementExportRow {
  final int id;
  final int productId;
  final String productName;
  final String type;
  final double quantity;
  final String unit;
  final double previousStock;
  final double newStock;
  final String? description;
  final DateTime createdAt;

  const InventoryMovementExportRow({
    required this.id,
    required this.productId,
    required this.productName,
    required this.type,
    required this.quantity,
    required this.unit,
    required this.previousStock,
    required this.newStock,
    required this.description,
    required this.createdAt,
  });
}

class ShoppingListExportRow {
  final String productName;
  final double currentQuantity;
  final double suggestedQuantity;
  final String unit;
  final int unitPrice;
  final int subtotal;
  final String status;

  const ShoppingListExportRow({
    required this.productName,
    required this.currentQuantity,
    required this.suggestedQuantity,
    required this.unit,
    required this.unitPrice,
    required this.subtotal,
    required this.status,
  });
}
