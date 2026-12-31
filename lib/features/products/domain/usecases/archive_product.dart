import '../repositories/product_repository.dart';

class ArchiveProduct {
  final ProductRepository repository;

  const ArchiveProduct(this.repository);

  Future<void> call(int id) {
    return repository.archiveProduct(id);
  }
}
