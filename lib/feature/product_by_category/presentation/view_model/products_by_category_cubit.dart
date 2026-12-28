import 'package:injectable/injectable.dart';
import 'package:shopping_app/feature/product_by_category/domain/use_case/get_products_by_category_use_case.dart';
import 'package:shopping_app/feature/product_by_category/presentation/view_model/products_by_category_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@injectable
class ProductByCategoryCubit extends Cubit<ProductByCategoryState> {
  final GetProductsByCategoryUseCase useCase;

  ProductByCategoryCubit(this.useCase) : super(ProductByCategoryInitial());

  Future<void> getProductsByCategory(String slug) async {
    emit(ProductByCategoryLoading());

    try {
      final products = await useCase(slug: slug);

      if (products.isEmpty) {
        emit(ProductByCategoryEmpty());
      } else {
        emit(ProductByCategorySuccess(products));
      }
    } catch (e) {
      emit(ProductByCategoryError(e.toString()));
    }
  }
}
