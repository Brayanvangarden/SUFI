import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/core_providers.dart';
import '../../domain/entities/product.dart';
import '../models/product_save_result.dart';

final updateProductControllerProvider =
    AsyncNotifierProvider<UpdateProductController, ProductSaveResult?>(
      UpdateProductController.new,
    );

class UpdateProductController extends AsyncNotifier<ProductSaveResult?> {
  @override
  Future<ProductSaveResult?> build() async {
    return null;
  }

  Future<ProductSaveResult?> updateProduct({required Product product}) async {
    state = const AsyncLoading();

    final updatedProduct = Product(
      id: product.id,
      name: product.name,
      description: product.description,
      brand: product.brand,
      expirationDate: product.expirationDate,
      categoryId: product.categoryId,
      currentQuantity: product.currentQuantity,
      optimalQuantity: product.optimalQuantity,
      minimumQuantity: product.minimumQuantity,
      price: product.price,
      unit: product.unit,
      isActive: product.isActive,
      createdAt: product.createdAt,
      updatedAt: DateTime.now(),
    );

    final result = await AsyncValue.guard(() async {
      final savedProduct = await ref
          .read(updateProductProvider)
          .call(updatedProduct);
      final reminderStatus = await ref
          .read(productExpiryReminderProvider)
          .sync(savedProduct);
      return ProductSaveResult(
        product: savedProduct,
        reminderStatus: reminderStatus,
      );
    });

    state = result;

    return result.when(
      data: (result) => result,
      loading: () => null,
      error: (_, _) => null,
    );
  }
}
