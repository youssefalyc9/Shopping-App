import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shopping_app/core/routes/app_routes.dart';
import 'package:shopping_app/feature/onbording/presentation/widgets/onbording_page.dart';
import 'package:shopping_app/core/constants/app_assets.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  int currentIndex = 0;
  bool isFinishing = false;

  final List<OnboardingItem> pages = const [
    OnboardingItem(
      image: AppAssets.boarding1,
      title: 'Discover Trends',
      description: 'Now we are here to provide variety of the best fashion',
    ),
    OnboardingItem(
      image: AppAssets.boarding2,
      title: 'Latest out fit',
      description: 'Express your self through\nthe art of the fashionism',
    ),
  ];

  void nextPage() {
    if (currentIndex < pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      finishOnboarding();
    }
  }

  Future<void> finishOnboarding() async {
    if (isFinishing) return;

    setState(() {
      isFinishing = true;
    });

    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('isFirstTime', false);

    if (!mounted) return;

    Navigator.pushReplacementNamed(context, AppRoutes.hello);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLastPage = currentIndex == pages.length - 1;

    final bottomSpacing = 127.0;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Back Arrow + Skip Button
            Transform.translate(
              offset: const Offset(0, 8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (currentIndex > 0)
                      IconButton(
                        onPressed: () {
                          _pageController.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        icon: Image.asset(
                          AppAssets.arrowBack,
                          width: 20.78,
                          height: 20.23,
                          color: const Color(0xFF212121),
                          colorBlendMode: BlendMode.srcIn,
                          fit: BoxFit.contain,
                        ),
                      )
                    else
                      const SizedBox(width: 48),

                    // Skip Button
                    if (currentIndex == 0) ...[
                      TextButton(
                        onPressed: isFinishing ? null : finishOnboarding,
                        child: const Text(
                          'Skip',
                          style: TextStyle(color: Colors.black, fontSize: 16),
                        ),
                      ),
                    ] else ...[
                      const SizedBox(width: 48),
                    ],
                  ],
                ),
              ),
            ),

            // Onboarding Pages
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return OnboardingPage(
                    item: pages[index],
                    currentIndex: index,
                    pageCount: pages.length,
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            // Next / Get Started Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: const LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [Color(0xFFFF9900), Color(0xFFFFB700)],
                  ),
                ),
                child: ElevatedButton(
                  onPressed: isFinishing ? null : nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    elevation: 0,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(isLastPage ? 'Get Started' : 'Next'),
                ),
              ),
            ),

            SizedBox(height: bottomSpacing),
          ],
        ),
      ),
    );
  }
}
