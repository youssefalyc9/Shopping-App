

import 'package:shopping_app/core/model/item/product_item_card_entity.dart';

abstract class ProductByCategoryState {}

class ProductByCategoryInitial extends ProductByCategoryState {}

class ProductByCategoryLoading extends ProductByCategoryState {}

class ProductByCategorySuccess extends ProductByCategoryState {
  final List<ProductItemEntity> products;

  ProductByCategorySuccess(this.products);
}

class ProductByCategoryEmpty extends ProductByCategoryState {}

class ProductByCategoryError extends ProductByCategoryState {
  final String message;

  ProductByCategoryError(this.message);
}
