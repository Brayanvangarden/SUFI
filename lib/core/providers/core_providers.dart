import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/app_database.dart';
import '../../features/products/data/datasources/product_local_datasource.dart';
import '../../features/products/data/repositories/product_repository_impl.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../../features/products/domain/usecases/create_product.dart';
import '../../features/products/domain/usecases/delete_product.dart';
import '../../features/products/domain/usecases/get_product.dart';
import '../../features/products/domain/usecases/get_products.dart';
import '../../features/products/domain/usecases/update_product.dart';
import '../../features/inventory_movements/data/datasources/inventory_movement_local_data_source.dart';
import '../../features/inventory_movements/data/repositories/inventory_movement_repository_impl.dart';
import '../../features/inventory_movements/domain/repositories/inventory_movement_repository.dart';
import '../../features/inventory_movements/domain/services/inventory_movement_calculator.dart';
import '../../features/inventory_movements/domain/usecases/get_inventory_movement.dart';
import '../../features/inventory_movements/domain/usecases/get_inventory_movements.dart';
import '../../features/inventory_movements/domain/usecases/register_inventory_movement.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();

  ref.onDispose(database.close);

  return database;
});

final productLocalDataSourceProvider = Provider<ProductLocalDataSource>((ref) {
  final database = ref.watch(appDatabaseProvider);

  return ProductLocalDataSource(database);
});

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  final localDataSource = ref.watch(productLocalDataSourceProvider);

  return ProductRepositoryImpl(localDataSource);
});

final createProductProvider = Provider<CreateProduct>((ref) {
  return CreateProduct(ref.watch(productRepositoryProvider));
});

final getProductProvider = Provider<GetProduct>((ref) {
  return GetProduct(ref.watch(productRepositoryProvider));
});

final getProductsProvider = Provider<GetProducts>((ref) {
  return GetProducts(ref.watch(productRepositoryProvider));
});

final updateProductProvider = Provider<UpdateProduct>((ref) {
  return UpdateProduct(ref.watch(productRepositoryProvider));
});

final deleteProductProvider = Provider<DeleteProduct>((ref) {
  return DeleteProduct(ref.watch(productRepositoryProvider));
});

final inventoryMovementCalculatorProvider =
    Provider<InventoryMovementCalculator>(
      (ref) => const InventoryMovementCalculator(),
    );

final inventoryMovementLocalDataSourceProvider =
    Provider<InventoryMovementLocalDataSource>((ref) {
      return InventoryMovementLocalDataSource(
        ref.watch(appDatabaseProvider),
        ref.watch(inventoryMovementCalculatorProvider),
      );
    });

final inventoryMovementRepositoryProvider =
    Provider<InventoryMovementRepository>((ref) {
      return InventoryMovementRepositoryImpl(
        ref.watch(inventoryMovementLocalDataSourceProvider),
      );
    });

final registerInventoryMovementProvider = Provider<RegisterInventoryMovement>((
  ref,
) {
  return RegisterInventoryMovement(
    ref.watch(inventoryMovementRepositoryProvider),
  );
});

final getInventoryMovementsProvider = Provider<GetInventoryMovements>((ref) {
  return GetInventoryMovements(ref.watch(inventoryMovementRepositoryProvider));
});

final getInventoryMovementProvider = Provider<GetInventoryMovement>((ref) {
  return GetInventoryMovement(ref.watch(inventoryMovementRepositoryProvider));
});
