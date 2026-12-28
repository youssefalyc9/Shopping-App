import 'package:injectable/injectable.dart';
import 'package:shopping_app/feature/home/domain/entities/category_entity.dart';
import 'package:shopping_app/feature/home/domain/entities/product_entity.dart';
import 'package:shopping_app/feature/home/domain/repo_interface/home_data_source_interface.dart';
import 'package:shopping_app/feature/home/domain/repo_interface/home_repo_interface.dart';

@Injectable(as: HomeRepoInterface)
class HomeRepoImp implements HomeRepoInterface {
  final HomeDataSourceInterface source;

  HomeRepoImp(this.source);

  @override
  Future<List<CategoryEntity>> getCategories() async {
    final result = await source.getCategories();

    return result.list!.map((category) => category.toEntity).toList();
  }

  @override
  Future<List<ProductEntity>> getProduct() async {
    final result = await source.getProduct();

    return result.list!.map((product) => product.toEntity()).toList();
  }
}
