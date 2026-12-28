import 'package:shopping_app/feature/home/data/model/category_dto.dart';
import 'package:shopping_app/feature/home/data/model/product_dto.dart';

abstract class HomeDataSourceInterface {
  Future<CategoryDto> getCategories();
  Future<ProductDto> getProduct();
}
