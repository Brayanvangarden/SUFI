import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_dimensions.dart';
import '../../../../shared/utils/app_date_formatter.dart';

class ProductForm extends StatefulWidget {
  final String? initialName;
  final String? initialDescription;
  final String? initialBrand;
  final DateTime? initialExpirationDate;
  final double? initialCurrentQuantity;
  final double? initialOptimalQuantity;
  final double? initialMinimumQuantity;
  final int? initialPrice;
  final String? initialUnit;
  final bool allowDecimalQuantities;
  final String dateFormat;

  final Future<void> Function({
    required String name,
    String? description,
    String? brand,
    DateTime? expirationDate,
    required double currentQuantity,
    required double optimalQuantity,
    required double minimumQuantity,
    required int price,
    required String unit,
  })?
  onSubmit;

  const ProductForm({
    super.key,
    this.initialName,
    this.initialDescription,
    this.initialBrand,
    this.initialExpirationDate,
    this.initialCurrentQuantity,
    this.initialOptimalQuantity,
    this.initialMinimumQuantity,
    this.initialPrice,
    this.initialUnit,
    this.allowDecimalQuantities = true,
    this.dateFormat = 'dd/MM/yyyy',
    this.onSubmit,
  });

  @override
  State<ProductForm> createState() => _ProductFormState();
}

class _ProductFormState extends State<ProductForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _brandController = TextEditingController();
  final _currentQuantityController = TextEditingController();
  final _optimalQuantityController = TextEditingController();
  final _minimumQuantityController = TextEditingController();
  final _priceController = TextEditingController();
  final _unitController = TextEditingController();

  DateTime? _expirationDate;

  bool get _isEditing => widget.initialCurrentQuantity != null;

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.initialName ?? '';
    _descriptionController.text = widget.initialDescription ?? '';
    _brandController.text = widget.initialBrand ?? '';
    _currentQuantityController.text =
        widget.initialCurrentQuantity?.toString() ?? '';
    _optimalQuantityController.text =
        widget.initialOptimalQuantity?.toString() ?? '';
    _minimumQuantityController.text =
        widget.initialMinimumQuantity?.toString() ?? '';
    _priceController.text = widget.initialPrice?.toString() ?? '';
    _unitController.text = widget.initialUnit ?? '';
    _expirationDate = widget.initialExpirationDate;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _brandController.dispose();
    _currentQuantityController.dispose();
    _optimalQuantityController.dispose();
    _minimumQuantityController.dispose();
    _priceController.dispose();
    _unitController.dispose();
    super.dispose();
  }

  double? _parseQuantity(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    return double.tryParse(value.trim().replaceAll(',', '.'));
  }

  String? _validateQuantity(
    String? value,
    String label, {
    double? unchangedValue,
  }) {
    if (value == null || value.trim().isEmpty) {
      return 'Ingrese $label.';
    }
    final quantity = _parseQuantity(value);
    if (quantity == null || !quantity.isFinite) {
      return 'Ingrese un número válido.';
    }
    if (quantity < 0) {
      return 'La cantidad no puede ser negativa.';
    }
    if (!widget.allowDecimalQuantities &&
        quantity != quantity.truncateToDouble() &&
        quantity != unchangedValue) {
      return 'Esta configuración solo permite cantidades enteras.';
    }
    return null;
  }

  String? _validateMinimumQuantity(String? value) {
    final error = _validateQuantity(
      value,
      'la cantidad mínima',
      unchangedValue: widget.initialMinimumQuantity,
    );
    if (error != null) return error;
    final minimum = _parseQuantity(value);
    final optimal = _parseQuantity(_optimalQuantityController.text);
    if (minimum != null && optimal != null && minimum > optimal) {
      return 'La cantidad mínima no puede superar la óptima.';
    }
    return null;
  }

  String? _validateOptimalQuantity(String? value) {
    final error = _validateQuantity(
      value,
      'la cantidad óptima',
      unchangedValue: widget.initialOptimalQuantity,
    );
    if (error != null) return error;
    final minimum = _parseQuantity(_minimumQuantityController.text);
    final optimal = _parseQuantity(value);
    if (minimum != null && optimal != null && minimum > optimal) {
      return 'La cantidad óptima debe ser igual o mayor que la mínima.';
    }
    return null;
  }

  String? _validatePrice(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ingrese el precio.';
    }
    final price = int.tryParse(value.trim());
    if (price == null) return 'Ingrese un precio entero válido.';
    if (price < 0) return 'El precio no puede ser negativo.';
    return null;
  }

  Future<void> _selectExpirationDate() async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _expirationDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (selectedDate == null || !mounted) return;

    setState(() {
      _expirationDate = DateTime(
        selectedDate.year,
        selectedDate.month,
        selectedDate.day,
      );
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final currentQuantity = _parseQuantity(_currentQuantityController.text);
    final optimalQuantity = _parseQuantity(_optimalQuantityController.text);
    final minimumQuantity = _parseQuantity(_minimumQuantityController.text);
    final price = int.parse(_priceController.text.trim());
    if (currentQuantity == null ||
        optimalQuantity == null ||
        minimumQuantity == null) {
      return;
    }

    await widget.onSubmit?.call(
      name: _nameController.text.trim(),
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      brand: _brandController.text.trim().isEmpty
          ? null
          : _brandController.text.trim(),
      expirationDate: _expirationDate,
      currentQuantity: currentQuantity,
      optimalQuantity: optimalQuantity,
      minimumQuantity: minimumQuantity,
      price: price,
      unit: _unitController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Nombre',
              hintText: 'Ej. Arroz',
            ),
            validator: (value) => value == null || value.trim().isEmpty
                ? 'Ingrese el nombre del producto.'
                : null,
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          TextFormField(
            controller: _descriptionController,
            decoration: const InputDecoration(
              labelText: 'Descripción',
              hintText: 'Descripción opcional',
            ),
            maxLines: 2,
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          TextFormField(
            controller: _brandController,
            decoration: const InputDecoration(
              labelText: 'Marca',
              hintText: 'Marca opcional',
            ),
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          InputDecorator(
            decoration: const InputDecoration(
              labelText: 'Fecha de vencimiento',
              helperText: 'Aviso local en Android, 14 días antes.',
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _expirationDate == null
                        ? 'Sin fecha asignada'
                        : formatAppDate(_expirationDate!, widget.dateFormat),
                  ),
                ),
                IconButton(
                  tooltip: 'Elegir fecha de vencimiento',
                  onPressed: _selectExpirationDate,
                  icon: const Icon(Icons.calendar_month_outlined),
                ),
                if (_expirationDate != null)
                  IconButton(
                    tooltip: 'Quitar fecha de vencimiento',
                    onPressed: () {
                      setState(() {
                        _expirationDate = null;
                      });
                    },
                    icon: const Icon(Icons.clear),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          TextFormField(
            controller: _currentQuantityController,
            readOnly: _isEditing,
            decoration: InputDecoration(
              labelText: 'Cantidad actual',
              hintText: 'Ej. 2,5',
              helperText: _isEditing
                  ? 'La existencia se actualiza con movimientos.'
                  : null,
            ),
            keyboardType: TextInputType.numberWithOptions(
              decimal: widget.allowDecimalQuantities,
            ),
            validator: (value) => _validateQuantity(
              value,
              'la cantidad actual',
              unchangedValue: widget.initialCurrentQuantity,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          TextFormField(
            controller: _optimalQuantityController,
            decoration: const InputDecoration(
              labelText: 'Cantidad óptima',
              hintText: 'Ej. 5',
            ),
            keyboardType: TextInputType.numberWithOptions(
              decimal: widget.allowDecimalQuantities,
            ),
            validator: _validateOptimalQuantity,
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          TextFormField(
            controller: _minimumQuantityController,
            decoration: const InputDecoration(
              labelText: 'Cantidad mínima',
              hintText: 'Ej. 1',
            ),
            keyboardType: TextInputType.numberWithOptions(
              decimal: widget.allowDecimalQuantities,
            ),
            validator: _validateMinimumQuantity,
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          TextFormField(
            controller: _priceController,
            decoration: const InputDecoration(
              labelText: 'Precio',
              prefixText: '₡ ',
              hintText: 'Ej. 1500',
            ),
            keyboardType: TextInputType.number,
            validator: _validatePrice,
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          TextFormField(
            controller: _unitController,
            decoration: const InputDecoration(
              labelText: 'Unidad',
              hintText: 'Ej. kg, L, unidades',
            ),
            validator: (value) => value == null || value.trim().isEmpty
                ? 'Ingrese la unidad.'
                : null,
          ),
          const SizedBox(height: AppDimensions.spacingLg),
          SizedBox(
            height: AppDimensions.buttonHeight,
            child: FilledButton(
              onPressed: _submit,
              child: const Text('Guardar producto'),
            ),
          ),
        ],
      ),
    );
  }
}
