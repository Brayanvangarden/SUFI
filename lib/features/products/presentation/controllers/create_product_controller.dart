import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/core_providers.dart';
import '../../domain/entities/product.dart';
import '../models/product_save_result.dart';

final createProductControllerProvider =
    AsyncNotifierProvider<CreateProductController, ProductSaveResult?>(
      CreateProductController.new,
    );

class CreateProductController extends AsyncNotifier<ProductSaveResult?> {
  @override
  Future<ProductSaveResult?> build() async {
    return null;
  }

  Future<ProductSaveResult?> createProduct({
    required String name,
    String? description,
    String? brand,
    DateTime? expirationDate,
    int? categoryId,
    required double currentQuantity,
    required double optimalQuantity,
    required double minimumQuantity,
    required int price,
    required String unit,
  }) async {
    state = const AsyncLoading();

    final now = DateTime.now();

    final product = Product(
      name: name,
      description: description,
      brand: brand,
      expirationDate: expirationDate,
      categoryId: categoryId,
      currentQuantity: currentQuantity,
      optimalQuantity: optimalQuantity,
      minimumQuantity: minimumQuantity,
      price: price,
      unit: unit,
      isActive: true,
      createdAt: now,
      updatedAt: now,
    );

    final result = await AsyncValue.guard(() async {
      final createdProduct = await ref
          .read(createProductProvider)
          .call(product);
      final reminderStatus = await ref
          .read(productExpiryReminderProvider)
          .sync(createdProduct);
      return ProductSaveResult(
        product: createdProduct,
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
