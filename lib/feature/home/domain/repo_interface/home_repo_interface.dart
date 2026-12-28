import 'package:shopping_app/feature/home/domain/entities/category_entity.dart';
import 'package:shopping_app/feature/home/domain/entities/product_entity.dart';

abstract class HomeRepoInterface {
  Future<List<CategoryEntity>> getCategories();
  Future<List<ProductEntity>> getProduct();
}
