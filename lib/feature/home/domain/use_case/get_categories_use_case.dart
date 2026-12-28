import 'package:injectable/injectable.dart';
import 'package:shopping_app/feature/home/domain/entities/category_entity.dart';
import 'package:shopping_app/feature/home/domain/repo_interface/home_repo_interface.dart';

@injectable
class GetCategoriesUseCase {
  final HomeRepoInterface repository;

  GetCategoriesUseCase(this.repository);

  Future<List<CategoryEntity>> call() {
    return repository.getCategories();
  }
}
