import 'package:injectable/injectable.dart';
import 'package:shopping_app/core/model/item/product_item_card_entity.dart';
import 'package:shopping_app/feature/product_by_category/domain/repositories/product_by_category_data_source_interface.dart';
import 'package:shopping_app/feature/product_by_category/domain/repositories/product_by_category_repo_interface.dart';

@Injectable(as: ProductByCategoryRepository)
class ProductByCategoryRepositoryImpl implements ProductByCategoryRepository {
  final ProductByCategorySource source;

  ProductByCategoryRepositoryImpl(this.source);

  @override
  Future<List<ProductItemEntity>> getProductsByCategory({
    required String slug,
  }) async {
    final result = await source.getProductsByCategory(slug: slug);

    return result.map((product) => product.toEntity()).toList();
  }
}
