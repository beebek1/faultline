import 'package:faultline/pages/navigation_page.dart';
import 'package:faultline/pages/login_page.dart';
import 'package:faultline/pages/signup_page.dart';
import 'package:faultline/pages/splash_screen_page.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'JakartaSans-SemiBold'),

      initialRoute: '/',
      routes: {
        '/login': (context) => const LoginPage(),
        '/': (context) => SplashScreen(next: const SignupPage()),
        '/dashboard': (context) => const NavigationPage(),
      },
    );
  }
}
