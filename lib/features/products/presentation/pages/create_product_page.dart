import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sufi/features/products/presentation/controllers/product_controller.dart';

import '../controllers/create_product_controller.dart';
import '../models/product_save_result.dart';
import '../widgets/product_form.dart';
import '../../../settings/presentation/controllers/app_settings_controller.dart';

class CreateProductPage extends ConsumerWidget {
  const CreateProductPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(createProductControllerProvider, (previous, next) {
      next.whenOrNull(
        data: (product) {
          if (product == null) {
            return;
          }

          ref.invalidate(productControllerProvider);

          if (context.mounted) {
            final reminderFeedback = expiryReminderFeedback(
              product.reminderStatus,
            );
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  reminderFeedback == null
                      ? 'Producto creado correctamente.'
                      : 'Producto creado correctamente. $reminderFeedback',
                ),
              ),
            );

            context.pop();
          }
        },
        error: (error, stackTrace) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('No se pudo crear el producto.')),
            );
          }
        },
      );
    });

    final state = ref.watch(createProductControllerProvider);
    final settings = ref.watch(appSettingsControllerProvider).asData?.value;

    return Scaffold(
      appBar: AppBar(title: const Text('Nuevo producto')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ProductForm(
          initialUnit: settings?.preferredUnit ?? 'unidad',
          allowDecimalQuantities: settings?.allowDecimalQuantities ?? true,
          dateFormat: settings?.dateFormat.pattern ?? 'dd/MM/yyyy',
          onSubmit:
              ({
                required name,
                description,
                brand,
                expirationDate,
                required currentQuantity,
                required optimalQuantity,
                required minimumQuantity,
                required price,
                required unit,
              }) {
                return ref
                    .read(createProductControllerProvider.notifier)
                    .createProduct(
                      name: name,
                      description: description,
                      brand: brand,
                      expirationDate: expirationDate,
                      currentQuantity: currentQuantity,
                      optimalQuantity: optimalQuantity,
                      minimumQuantity: minimumQuantity,
                      price: price,
                      unit: unit,
                    );
              },
        ),
      ),
      floatingActionButton: state.isLoading
          ? const FloatingActionButton(
              onPressed: null,
              child: CircularProgressIndicator(),
            )
          : null,
    );
  }
}
