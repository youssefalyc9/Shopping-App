
class ProductItemEntity {
  final int id;
  final String title;
  final String image;
  final double price;
  final double oldPrice;
  final double discountPercentage;
  final double rating;

  const ProductItemEntity({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
    required this.oldPrice,
    required this.discountPercentage,
    required this.rating,
  });

  // هل فيه خصم؟
  bool get hasDiscount => discountPercentage > 0 && oldPrice > 0;

  // جاهزين للعرض في الـ UI
  String get priceText => '\$${price.toStringAsFixed(2)}';
  String get oldPriceText => '\$${oldPrice.toStringAsFixed(2)}';
  String get discountText => '-${discountPercentage.round()}%';
  String get ratingText => rating.toStringAsFixed(1);
}
