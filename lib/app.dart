import 'package:faultline/pages/onboarding.dart';
import 'package:faultline/pages/splash_screen_page.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashScreen(next: const FirstOnboarding()),
      debugShowCheckedModeBanner: false,
    );
  }
}
