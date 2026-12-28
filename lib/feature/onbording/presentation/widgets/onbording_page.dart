import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/feature/onbording/presentation/widgets/onbording_indecator.dart';

class OnboardingItem {
  final String image;
  final String title;
  final String description;

  const OnboardingItem({
    required this.image,
    required this.title,
    required this.description,
  });
}

class OnboardingPage extends StatelessWidget {
  final OnboardingItem item;
  final int currentIndex;
  final int pageCount;

  const OnboardingPage({
    super.key,
    required this.item,
    required this.currentIndex,
    required this.pageCount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 33),

            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                item.image,
                width: double.infinity,
                height: 315,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(pageCount, (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: OnboardingIndicator(isActive: currentIndex == index),
                );
              }),
            ),

            const SizedBox(height: 80),

            Text(
              item.title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            SizedBox(
              width: 237,
              height: 44,
              child: Text(
                item.description,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  height: 1.2,
                  letterSpacing: 0,
                  color: Color(0xFF5C5C5C),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
