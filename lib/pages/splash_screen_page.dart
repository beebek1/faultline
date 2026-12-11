import 'package:material_ui/material_ui.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.next});
  final Widget next;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this);

  Future<void> _play(LottieComposition composition) async {
    _controller.duration = composition.duration * 0.7;
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    await _controller.forward(from: 0);
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (_) => widget.next));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: FractionallySizedBox(
          widthFactor: 0.7,
          child: Lottie.asset(
            'assets/faultline_splash.zip',
            controller: _controller,
            onLoaded: _play,
          ),
        ),
      ),
    );
  }
}
