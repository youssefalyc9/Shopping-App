import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/core/constants/app_assets.dart';
import 'package:shopping_app/core/theme/app_colors.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundGrey,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Center(
          child: Text("My Cart", style: Theme.of(context).textTheme.bodyLarge),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 76),
          Center(child: Image.asset(AppAssets.cartFrame)),
          SizedBox(height: 16),
          Text(
            'your cart is empety',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
