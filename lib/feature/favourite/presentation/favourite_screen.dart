import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/core/constants/app_assets.dart';
import 'package:shopping_app/core/theme/app_colors.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundGrey,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Center(
          child: Text(
            "My Favourite",
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 197),
          Center(child: Image.asset(AppAssets.favouriteFrame)),
          SizedBox(height: 8),
          Text(
            'There are no products in your favourite list',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
