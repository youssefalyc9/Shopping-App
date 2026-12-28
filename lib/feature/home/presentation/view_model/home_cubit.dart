import 'package:injectable/injectable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/feature/home/domain/use_case/get_categories_use_case.dart';
import 'package:shopping_app/feature/home/domain/use_case/get_product_use_case.dart';
import 'package:shopping_app/feature/home/presentation/view_model/home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final GetCategoriesUseCase useCase;
  final GetProductUseCase productUseCase;

  HomeCubit(this.useCase, this.productUseCase) : super(HomeInitial());

  Future<void> getCategories() async {
    emit(HomeLoading());

    try {
      final categories = await useCase();

      if (categories.isEmpty) {
        emit(HomeEmpty());
      } else {
        final products = await productUseCase();
        emit(HomeSuccess(categories, products));
      }
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
