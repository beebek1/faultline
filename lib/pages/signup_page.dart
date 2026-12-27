import 'package:faultline/models/items_model.dart';
import 'package:faultline/pages/login_page.dart';
import 'package:faultline/widgets/button_widget.dart';
import 'package:faultline/widgets/wave_header.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

const _teal = Color(0xFF1f7a8c);
const _slate = Color(0xFF64748B);
const _lightSlate = Color(0xFF94a3b8);

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool hidePassword = true;
  String? city;

  // Area names shown in the dropdown
  final List<String> areas = items.map((i) => i.value.toString()).toList();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  // Returns the area that matches what was typed, or null
  String? _findArea(String text) {
    for (final area in areas) {
      if (area.toLowerCase() == text.trim().toLowerCase()) return area;
    }
    return null;
  }

  void _signUp() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (!email.contains('@')) return _showMessage('Enter a valid email');
    if (password.length < 8) return _showMessage('Password needs 8 characters');
    if (password != confirmPasswordController.text.trim()) {
      return _showMessage('Passwords do not match');
    }
    if (city == null) return _showMessage('Pick your nearby area');

    Navigator.pushNamed(context, '/dashboard');
  }

  InputDecoration _decoration(String hint, IconData icon, {Widget? suffix}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: _lightSlate),
      prefixIcon: Icon(icon, color: _slate),
      suffixIcon: suffix,
      enabledBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: _lightSlate),
      ),
      focusedBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: _teal, width: 2),
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const WaveHeader(height: 240, logoWidth: 170),

            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(30, 0, 30, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Sign up',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(width: 80, height: 3, color: _teal),
                    ),
                    const SizedBox(height: 14),

                    _label('Email'),
                    TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      textAlignVertical: TextAlignVertical.center,
                      decoration: _decoration(
                        'abc@email.com',
                        Icons.email_outlined,
                      ),
                    ),
                    const SizedBox(height: 14),

                    _label('Password'),
                    TextField(
                      controller: passwordController,
                      obscureText: hidePassword,
                      textAlignVertical: TextAlignVertical.center,
                      decoration: _decoration(
                        '••••••••',
                        Icons.lock_outline,
                        suffix: IconButton(
                          icon: Icon(
                            hidePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: _slate,
                          ),
                          onPressed: () {
                            setState(() => hidePassword = !hidePassword);
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    _label('Confirm Password'),
                    TextField(
                      controller: confirmPasswordController,
                      obscureText: hidePassword,
                      textAlignVertical: TextAlignVertical.center,
                      decoration: _decoration('••••••••', Icons.lock_outline),
                    ),
                    const SizedBox(height: 14),

                    // Type to search, or tap to see every area
                    _label('Nearby Area'),
                    Autocomplete<String>(
                      optionsBuilder: (value) {
                        // Show all when empty or already picked
                        if (_findArea(value.text) != null) return areas;
                        final query = value.text.trim().toLowerCase();
                        return areas.where(
                          (area) => area.toLowerCase().contains(query),
                        );
                      },
                      onSelected: (area) => city = area,
                      fieldViewBuilder:
                          (context, controller, focusNode, onSubmitted) {
                            return TextField(
                              controller: controller,
                              focusNode: focusNode,
                              textAlignVertical: TextAlignVertical.center,
                              // Keeps room for the list above the keyboard
                              scrollPadding: const EdgeInsets.only(bottom: 250),
                              onChanged: (text) => city = _findArea(text),
                              onSubmitted: (_) => onSubmitted(),
                              decoration: _decoration(
                                'Type or choose your area',
                                Icons.location_on_outlined,
                                suffix: const Icon(
                                  Icons.arrow_drop_down,
                                  color: _slate,
                                ),
                              ),
                            );
                          },
                    ),
                    const SizedBox(height: 20),

                    // Sign up, with Google as a small button beside it
                    Row(
                      children: [
                        Expanded(
                          child: StylishButton(
                            text: 'Sign up',
                            onPressed: _signUp,
                          ),
                        ),
                        const SizedBox(width: 12),
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(52, 50),
                            padding: EdgeInsets.zero,
                            foregroundColor: Colors.black,
                            side: const BorderSide(color: _lightSlate),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {},
                          child: const FaIcon(FontAwesomeIcons.googlePlusG),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Already have an account?'),
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginPage(),
                              ),
                            );
                          },
                          child: const Text(
                            'Login',
                            style: TextStyle(color: _teal),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
