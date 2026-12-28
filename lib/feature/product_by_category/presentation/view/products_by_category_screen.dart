import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/core/di/service_locator.dart';
import 'package:shopping_app/core/theme/app_colors.dart';
import 'package:shopping_app/core/widgets/product_item_card.dart';
import 'package:shopping_app/core/widgets/text_form_field_search.dart';
import 'package:shopping_app/feature/product_by_category/presentation/view_model/products_by_category_cubit.dart';
import 'package:shopping_app/feature/product_by_category/presentation/view_model/products_by_category_state.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProductsByCategoryScreen extends StatefulWidget {
  final String slug;
  final String categoryName;

  const ProductsByCategoryScreen({
    super.key,
    required this.slug,
    required this.categoryName,
  });

  @override
  State<ProductsByCategoryScreen> createState() =>
      _ProductsByCategoryScreenState();
}

class _ProductsByCategoryScreenState extends State<ProductsByCategoryScreen> {
  bool isSearchUnEnabled = true;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          serviceLocator<ProductByCategoryCubit>()
            ..getProductsByCategory(widget.slug),
      child: Scaffold(
        backgroundColor: AppColors.backGroundGrey,
        appBar: isSearchUnEnabled
            ? AppBar(
                title: Text(
                  widget.categoryName,
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                automaticallyImplyLeading: false,
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: InkWell(
                      onTap: () {
                        isSearchUnEnabled = false;
                        setState(() {});
                      },
                      child: SvgPicture.asset(
                        'assets/icons/search.svg',
                        width: 24,
                        height: 24,
                      ),
                    ),
                  ),
                ],
              )
            : AppBar(
                title: TextFormFieldSearchWidget(
                  onTap: () {
                    isSearchUnEnabled = true;
                    setState(() {});
                  },
                ),
                automaticallyImplyLeading: false,
              ),
        body: BlocBuilder<ProductByCategoryCubit, ProductByCategoryState>(
          builder: (context, state) {
            if (state is ProductByCategoryLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is ProductByCategoryError) {
              return Center(child: Text(state.message));
            }

            if (state is ProductByCategoryEmpty) {
              return const Center(
                child: Text(
                  'No products found',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              );
            }

            if (state is ProductByCategorySuccess) {
              return GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 24,
                  childAspectRatio: 0.55,
                ),
                itemCount: state.products.length,
                itemBuilder: (context, index) {
                  final product = state.products[index];

                  return ProductItemCard(
                    item: product,
                    onTap: () {
                      // Handle product tap
                    },
                  );
                },
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
