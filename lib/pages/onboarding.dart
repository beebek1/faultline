import 'package:faultline/pages/login_page.dart';
import 'package:faultline/widgets/splash_screen_widget.dart';
import 'package:material_ui/material_ui.dart';

const _pages = [
  OnboardingPage(
    image: 'assets/images/impact.png',
    title: 'STAY AHEAD',
    description: 'Get real-time insights into electricity and internet disruptions happening across Nepal',
  ),
  OnboardingPage(
    image: 'assets/images/informed.png',
    title: 'MAKE AN IMPACT',
    description: 'Report outages in your area and help others stay informed through community-powered updates',
  ),
  OnboardingPage(
    image: 'assets/images/ahead.png',
    title: 'STAY INFORMED',
    description: 'Receive timely alerts, track outage progress, and know when essential services are restored',
  ),
];

class FirstOnboarding extends StatefulWidget {
  const FirstOnboarding({super.key});

  @override
  State<FirstOnboarding> createState() => _FirstOnboardingState();
}

class _FirstOnboardingState extends State<FirstOnboarding> {
  final _controller = PageController();
  int _current = 0;

  bool get _isLast => _current == _pages.length - 1;

  void _next() {
    if (_isLast) {
      _finish();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _finish() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: creamColor,
      body: Stack(
        children: [
          // 1. Green wave, stays still while pages swipe
          Align(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              heightFactor: 0.51,
              widthFactor: 1,
              child: ClipPath(
                clipper: WaveClipper(),
                child: const ColoredBox(color: greenColor),
              ),
            ),
          ),

          // 2. Swipeable image and text
          PageView(
            controller: _controller,
            onPageChanged: (index) => setState(() => _current = index),
            children: _pages,
          ),

          // 3. Skip button (top right)
          Positioned(
            top: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: TextButton(
                  onPressed: _finish,
                  style: TextButton.styleFrom(foregroundColor: greenColor),
                  child: const Text(
                    'Skip',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ),

          // 4. Next button (bottom)
          Positioned(
            left: 24,
            right: 24,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: FilledButton(
                  onPressed: _next,
                  style: FilledButton.styleFrom(
                    backgroundColor: creamColor,
                    foregroundColor: greenColor,
                    minimumSize: const Size.fromHeight(54),
                  ),
                  child: Text(
                    _isLast ? 'Get Started' : 'Next',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    // All wave points scale with width, so the curve keeps its shape
    final w = size.width;

    return Path()
      ..moveTo(0, w * 0.07)
      // left edge up to the crest
      ..cubicTo(w * 0.07, w * 0.025, w * 0.13, 0, w * 0.22, 0)
      // crest down to the dip
      ..cubicTo(w * 0.42, 0, w * 0.55, w * 0.125, w * 0.78, w * 0.125)
      // dip up to the right edge
      ..cubicTo(w * 0.87, w * 0.125, w * 0.94, w * 0.11, w, w * 0.09)
      ..lineTo(w, size.height)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
