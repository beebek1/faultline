import 'package:faultline/pages/login_page.dart';
import 'package:faultline/widgets/auth_textformfield_widget.dart';
import 'package:faultline/widgets/button_widget.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<SignupPage> {
  // controller
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController locationController = TextEditingController();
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
                  height: 70,
                ),
                Text(
                  'Create an account',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 7),
                Text(
                  'Never be caught off guard by an outage',
                  style: TextStyle(color: const Color(0xFF64748B)),
                ),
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
                      'Min. 8 Characters',
                      style: TextStyle(
                        color: const Color(0xFF64748B),
                        fontWeight: FontWeight.w400,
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

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '  Confirm Password',
                      style: TextStyle(
                        color: const Color(0xFF64748B),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                AuthTextFormField(
                  controller: confirmPasswordController,
                  hintText: "* * * * * * * * * *",
                  isPassword: true,
                  prefixIcon: Icon(Icons.password),
                  suffixIcon: Icon(Icons.visibility),
                ),
                _gap,

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '  Nearby Area',
                    style: TextStyle(
                      color: const Color(0xFF64748B),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                AuthTextFormField(
                  controller: locationController,
                  hintText: "e.g. pokhara, biratnagar",
                  isPassword: false,
                  prefixIcon: Icon(Icons.location_on_outlined),
                  suffixIcon: Icon(Icons.arrow_drop_down, size: 30),
                ),
                _gap,

                StylishButton(text: "Create Account", onPressed: () {}),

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
                    Text("Already have an account ? "),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: ((context) => LoginPage()),
                          ),
                        );
                      },
                      child: Text(
                        "Login",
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
