import '../entities/product.dart';

abstract class ProductRepository {
  Future<Product> createProduct(Product product);

  Future<Product?> getProductById(int id);

  Future<List<Product>> getProducts({bool includeArchived = false});

  Future<Product> updateProduct(Product product);

  Future<void> archiveProduct(int id);
}
