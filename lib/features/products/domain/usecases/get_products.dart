import '../entities/product.dart';
import '../repositories/product_repository.dart';

class GetProducts {
  final ProductRepository repository;

  const GetProducts(this.repository);

  Future<List<Product>> call({bool includeArchived = false}) {
    return repository.getProducts(includeArchived: includeArchived);
  }
}
