import 'package:injectable/injectable.dart';
import 'package:shopping_app/feature/home/domain/entities/product_entity.dart';
import 'package:shopping_app/feature/home/domain/repo_interface/home_repo_interface.dart';

@injectable
class GetProductUseCase {
  final HomeRepoInterface repository;

  GetProductUseCase(this.repository);

  Future<List<ProductEntity>> call() {
    return repository.getProduct();
  }
}
