import 'package:shopping_app/feature/home/domain/entities/category_entity.dart';

class CategoryDto {
  List<CategoryItemDto>? list;

  CategoryDto({this.list});

  CategoryDto.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <CategoryItemDto>[];
      json['list'].forEach((v) {
        list!.add(CategoryItemDto.fromJson(v));
      });
    }
  }
}

class CategoryItemDto {
  String? slug;
  String? name;
  String? url;
  String? image;

  CategoryItemDto({this.slug, this.name, this.url, this.image});

  CategoryItemDto.fromJson(Map<String, dynamic> json) {
    slug = json['slug'];
    name = json['name'];
    url = json['url'];
    image = json['image'];
  }
  CategoryEntity get toEntity {
    return CategoryEntity(slug: slug ?? '', name: name ?? '');
  }
}
