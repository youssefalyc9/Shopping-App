import 'package:shopping_app/core/model/item/product_item_card_entity.dart';

class ProductEntity implements ProductItemEntity {
  final int id;
  final String title;
  final String image;
  final double price;
  final double oldPrice;
  final double discountPercentage;
  final double rating;

  const ProductEntity({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
    required this.oldPrice,
    required this.discountPercentage,
    required this.rating,
  });

  bool get hasDiscount => discountPercentage > 0 && oldPrice > 0;

  String get priceText => '\$${price.toStringAsFixed(2)}';
  String get oldPriceText => '\$${oldPrice.toStringAsFixed(2)}';
  String get discountText => '-${discountPercentage.round()}%';
  String get ratingText => rating.toStringAsFixed(1);
}
