import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/product.dart';
import '../controllers/product_controller.dart';
import '../controllers/update_product_controller.dart';
import '../models/product_save_result.dart';
import '../widgets/product_form.dart';
import '../../../settings/presentation/controllers/app_settings_controller.dart';

import 'package:go_router/go_router.dart';

class EditProductPage extends ConsumerWidget {
  final int productId;

  const EditProductPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(updateProductControllerProvider, (previous, next) {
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
                      ? 'Producto actualizado correctamente.'
                      : 'Producto actualizado correctamente. $reminderFeedback',
                ),
              ),
            );

            context.pop();
          }
        },
        error: (error, stackTrace) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('No se pudo actualizar el producto.'),
              ),
            );
          }
        },
      );
    });
    final settings = ref.watch(appSettingsControllerProvider).asData?.value;
    final productsState = ref.watch(productControllerProvider);

    return productsState.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stackTrace) => const Scaffold(
        body: Center(child: Text('No se pudo cargar el producto.')),
      ),
      data: (products) {
        Product? product;

        for (final item in products) {
          if (item.id == productId) {
            product = item;
            break;
          }
        }

        if (product == null) {
          return const Scaffold(
            body: Center(child: Text('Producto no encontrado.')),
          );
        }

        return Scaffold(
          appBar: AppBar(title: const Text('Editar producto')),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ProductForm(
              initialName: product.name,
              initialDescription: product.description,
              initialBrand: product.brand,
              initialExpirationDate: product.expirationDate,
              initialCurrentQuantity: product.currentQuantity,
              initialOptimalQuantity: product.optimalQuantity,
              initialMinimumQuantity: product.minimumQuantity,
              initialPrice: product.price,
              initialUnit: product.unit,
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
                  }) async {
                    await ref
                        .read(updateProductControllerProvider.notifier)
                        .updateProduct(
                          product: product!.copyWith(
                            name: name,
                            description: description,
                            brand: brand,
                            clearBrand: brand == null,
                            expirationDate: expirationDate,
                            clearExpirationDate: expirationDate == null,
                            currentQuantity: currentQuantity,
                            optimalQuantity: optimalQuantity,
                            minimumQuantity: minimumQuantity,
                            price: price,
                            unit: unit,
                          ),
                        );
                  },
            ),
          ),
        );
      },
    );
  }
}
