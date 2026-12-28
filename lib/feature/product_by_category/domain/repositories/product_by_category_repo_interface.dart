
import 'package:shopping_app/core/model/item/product_item_card_entity.dart';

abstract class ProductByCategoryRepository {
  Future<List<ProductItemEntity>> getProductsByCategory({
    required String slug,
  });
}