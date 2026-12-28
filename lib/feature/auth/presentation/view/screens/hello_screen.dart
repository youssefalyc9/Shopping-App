import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/core/constants/app_assets.dart';
import 'package:shopping_app/core/routes/app_routes.dart';
import 'package:shopping_app/core/theme/app_colors.dart';
import 'package:shopping_app/core/widgets/custom_button.dart';

class HelloScreen extends StatelessWidget {
  const HelloScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundGrey,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 375),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const SizedBox(height: 28),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 343),
                            child: Image.asset(
                              AppAssets.helloPerson,
                              width: double.infinity,
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Image.asset(
                            AppAssets.helloImage,
                            width: 147,
                            height: 74,
                            fit: BoxFit.contain,
                          ),
                        ],
                      ),
                    ),
                  ),

                  CustomButton(
                    title: 'Sign up',
                    height: 48,
                    fgColor: AppColors.white,
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.register);
                    },
                  ),
                  const SizedBox(height: 16),
                  CustomButton(
                    title: 'Login',
                    height: 48,
                    fgColor: AppColors.orangeLight,
                    borderColor: AppColors.primaryOrange,
                    gradientColor1: AppColors.backGroundGrey,
                    gradientColor2: AppColors.backGroundGrey,
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.appSection);
                    },
                  ),

                  const SizedBox(height: 98),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
