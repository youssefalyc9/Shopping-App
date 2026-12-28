import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/core/di/service_locator.dart';
import 'package:shopping_app/core/helper/startup_helper.dart';
import 'package:shopping_app/core/routes/app_routes.dart';
import 'package:shopping_app/core/theme/app_theme.dart';
import 'package:shopping_app/core/utils/my_bloc_observer.dart';
import 'package:shopping_app/feature/app_section/view/screens/app_section_screen.dart';
import 'package:shopping_app/feature/auth/presentation/view/screens/hello_screen.dart';
import 'package:shopping_app/feature/home/presentation/view/screens/home_screen.dart';
import 'package:shopping_app/feature/onbording/presentation/view/onbording_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  Bloc.observer = MyBlocObserver();

  var startup = serviceLocator<StartupHelper>();
  await startup.startupAppInit();

  runApp(ShoppingApp(initRoute: startup.initialRoute()));
}

class ShoppingApp extends StatelessWidget {
  const ShoppingApp({super.key, required this.initRoute});

  final String initRoute;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      themeMode: ThemeMode.light,
      initialRoute: AppRoutes.hello,
      routes: {
        AppRoutes.appSection: (context) => const AppSectionScreen(),
        AppRoutes.hello: (context) => const HelloScreen(),
        AppRoutes.onBoarding: (context) => const OnboardingScreen(),
        AppRoutes.home: (context) => const HomeScreen(),
      },
    );
  }
}
