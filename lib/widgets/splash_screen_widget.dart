import 'package:material_ui/material_ui.dart';

const creamColor = Color.fromARGB(255, 235, 235, 235);
const greenColor = Color(0xFF1f7a8c);

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });

  final String image;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top half: illustration
        Expanded(
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Image.asset(
                image,
                fit: BoxFit.contain,
                // Placeholder until you add the asset
                errorBuilder: (context, error, stack) => const Icon(
                  Icons.shopping_bag,
                  size: 160,
                  color: greenColor,
                ),
              ),
            ),
          ),
        ),

        // Bottom half: text
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(40, 90, 40, 100),
            child: Column(
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: creamColor,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 16,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
