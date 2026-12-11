import 'package:faultline/pages/dashboard_page.dart';
import 'package:faultline/pages/signup_page.dart';
import 'package:faultline/widgets/auth_textformfield_widget.dart';
import 'package:faultline/widgets/button_widget.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // controller
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _gap = SizedBox(height: 20);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsetsGeometry.all(30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/logos/faultline_static_logo.png',
                  width: 80,
                  height: 100,
                ),
                Text(
                  'Welcome back',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 15),
                Text(
                  'Enter your credentials to access your dashboard',
                  style: TextStyle(color: const Color(0xFF64748B)),
                ),
                _gap,
                _gap,
                _gap,
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '  Email Address',
                    style: TextStyle(
                      color: const Color(0xFF64748B),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                AuthTextFormField(
                  controller: emailController,
                  hintText: "abc@email.com",
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                _gap,

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '  Password',
                      style: TextStyle(
                        color: const Color(0xFF64748B),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: const Color(0xFF1f7a8c),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                AuthTextFormField(
                  controller: passwordController,
                  hintText: "* * * * * * * * * *",
                  isPassword: true,
                  prefixIcon: Icon(Icons.password),
                  suffixIcon: Icon(Icons.visibility),
                ),
                _gap,

                StylishButton(
                  text: "Login",
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => DashboardPage()),
                    );
                  },
                ),

                _gap,

                Row(
                  children: [
                    Expanded(child: Divider(color: const Color(0xFF94a3b8))),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 12),
                      child: Text(
                        "or continue with",
                        style: TextStyle(
                          color: const Color.fromARGB(255, 117, 136, 163),
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: const Color(0xFF94a3b8))),
                  ],
                ),
                _gap,
                _gap,
                _gap,

                StylishButton(
                  text: "Continue with Google",
                  onPressed: () {},
                  backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                  foregroundColor: Colors.black,
                  icon: FaIcon(FontAwesomeIcons.googlePlusG),
                ),

                _gap,

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account ? "),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignupPage(),
                          ),
                        );
                      },
                      child: Text(
                        "Register",
                        style: TextStyle(color: const Color(0xFF1f7a8c)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
