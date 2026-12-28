import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/core/constants/app_assets.dart';
import 'package:shopping_app/core/theme/app_colors.dart';
import 'package:shopping_app/feature/app_section/view_model/app_section_cubit.dart';
import 'package:shopping_app/feature/cart/presentation/cart_screen.dart';
import 'package:shopping_app/feature/favourite/presentation/favourite_screen.dart';
import 'package:shopping_app/feature/home/presentation/view/screens/home_screen.dart';

class AppSectionScreen extends StatelessWidget {
  const AppSectionScreen({super.key});

  static const _pages = <Widget>[
    HomeScreen(),
    CartScreen(),
    FavouriteScreen(),
    Placeholder(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AppSectionCubit(),
      child: BlocBuilder<AppSectionCubit, int>(
        builder: (context, index) {
          return Scaffold(
            body: IndexedStack(index: index, children: _pages),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: index,
              onTap: context.read<AppSectionCubit>().changeTab,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: AppColors.primaryOrange,
              unselectedItemColor: AppColors.navBarTextColor,
              items: [
                BottomNavigationBarItem(
                  icon: Image.asset(AppAssets.home),
                  activeIcon: Image.asset(AppAssets.homeActive),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Image.asset(AppAssets.cart),
                  activeIcon: Image.asset(AppAssets.cartActive),
                  label: 'Cart',
                ),
                BottomNavigationBarItem(
                  icon: Image.asset(AppAssets.favorite),
                  activeIcon: Image.asset(AppAssets.favoriteActive),
                  label: 'Favorite',
                ),
                BottomNavigationBarItem(
                  icon: Image.asset(AppAssets.profile),
                  activeIcon: Image.asset(AppAssets.profileActive),
                  label: 'Account',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
