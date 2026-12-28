import 'package:shopping_app/core/model/item/product_item_card_dto.dart';

abstract class ProductByCategorySource {
  Future<List<ProductItemDto>> getProductsByCategory({
    required String slug,
  });
}