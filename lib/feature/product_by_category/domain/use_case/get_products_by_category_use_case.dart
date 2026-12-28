import 'package:injectable/injectable.dart';
import 'package:shopping_app/core/model/item/product_item_card_entity.dart';
import 'package:shopping_app/feature/product_by_category/domain/repositories/product_by_category_repo_interface.dart';

@injectable
class GetProductsByCategoryUseCase {
  final ProductByCategoryRepository repository;

  GetProductsByCategoryUseCase(this.repository);

  Future<List<ProductItemEntity>> call({
    required String slug,
  }) {
    return repository.getProductsByCategory(slug: slug);
  }
}