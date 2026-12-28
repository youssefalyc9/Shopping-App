import 'package:shopping_app/core/model/item/product_item_card_entity.dart';

class ProductItemDto {
  final int? id;
  final String? title;
  final String? description;
  final String? category;
  final double? price;
  final double? discountPercentage;
  final double? rating;
  final int? stock;
  final List<String>? tags;
  final String? brand;
  final String? sku;
  final num? weight;
  final DimensionsDto? dimensions;
  final String? warrantyInformation;
  final String? shippingInformation;
  final String? availabilityStatus;
  final List<ReviewDto>? reviews;
  final String? returnPolicy;
  final int? minimumOrderQuantity;
  final MetaDto? meta;
  final List<String>? images;
  final String? thumbnail;

  const ProductItemDto({
    this.id,
    this.title,
    this.description,
    this.category,
    this.price,
    this.discountPercentage,
    this.rating,
    this.stock,
    this.tags,
    this.brand,
    this.sku,
    this.weight,
    this.dimensions,
    this.warrantyInformation,
    this.shippingInformation,
    this.availabilityStatus,
    this.reviews,
    this.returnPolicy,
    this.minimumOrderQuantity,
    this.meta,
    this.images,
    this.thumbnail,
  });

  factory ProductItemDto.fromJson(Map<String, dynamic> json) {
    return ProductItemDto(
      id: json['id'] as int?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      category: json['category'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble(),
      rating: (json['rating'] as num?)?.toDouble(),
      stock: json['stock'] as int?,
      tags: (json['tags'] as List?)?.cast<String>(),
      brand: json['brand'] as String?,
      sku: json['sku'] as String?,
      weight: json['weight'] as num?,
      dimensions: json['dimensions'] != null
          ? DimensionsDto.fromJson(json['dimensions'])
          : null,
      warrantyInformation: json['warrantyInformation'] as String?,
      shippingInformation: json['shippingInformation'] as String?,
      availabilityStatus: json['availabilityStatus'] as String?,
      reviews: (json['reviews'] as List?)
          ?.map((e) => ReviewDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      returnPolicy: json['returnPolicy'] as String?,
      minimumOrderQuantity: json['minimumOrderQuantity'] as int?,
      meta: json['meta'] != null ? MetaDto.fromJson(json['meta']) : null,
      images: (json['images'] as List?)?.cast<String>(),
      thumbnail: json['thumbnail'] as String?,
    );
  }

  ProductItemEntity toEntity() {
    final rawPrice = price ?? 0;
    final discount = discountPercentage ?? 0;
    final hasDiscount = discount > 0 && discount < 100;

    return ProductItemEntity(
      id: id ?? 0,
      title: title ?? 'Unknown',
      image: thumbnail ?? '',
      price: hasDiscount ? rawPrice * (1 - discount / 100) : rawPrice,
      oldPrice: hasDiscount ? rawPrice : 0,
      discountPercentage: discount,
      rating: rating ?? 0,
    );
  }
}

class DimensionsDto {
  final double? width;
  final double? height;
  final double? depth;

  const DimensionsDto({this.width, this.height, this.depth});

  factory DimensionsDto.fromJson(Map<String, dynamic> json) => DimensionsDto(
    width: (json['width'] as num?)?.toDouble(),
    height: (json['height'] as num?)?.toDouble(),
    depth: (json['depth'] as num?)?.toDouble(),
  );
}

class ReviewDto {
  final int? rating;
  final String? comment;
  final String? date;
  final String? reviewerName;
  final String? reviewerEmail;

  const ReviewDto({
    this.rating,
    this.comment,
    this.date,
    this.reviewerName,
    this.reviewerEmail,
  });

  factory ReviewDto.fromJson(Map<String, dynamic> json) => ReviewDto(
    rating: json['rating'] as int?,
    comment: json['comment'] as String?,
    date: json['date'] as String?,
    reviewerName: json['reviewerName'] as String?,
    reviewerEmail: json['reviewerEmail'] as String?,
  );
}

class MetaDto {
  final String? createdAt;
  final String? updatedAt;
  final String? barcode;
  final String? qrCode;

  const MetaDto({this.createdAt, this.updatedAt, this.barcode, this.qrCode});

  factory MetaDto.fromJson(Map<String, dynamic> json) => MetaDto(
    createdAt: json['createdAt'] as String?,
    updatedAt: json['updatedAt'] as String?,
    barcode: json['barcode'] as String?,
    qrCode: json['qrCode'] as String?,
  );
}
