import 'package:material_ui/material_ui.dart';

class AuthTextFormField extends StatefulWidget {
  const AuthTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.suffixIcon,
    this.isPassword = false,
  });

  final TextEditingController controller;
  final String hintText;
  final Widget prefixIcon;
  final Widget? suffixIcon;
  final bool isPassword;

  @override
  State<AuthTextFormField> createState() => _AuthTextFormFieldState();
}

class _AuthTextFormFieldState extends State<AuthTextFormField> {
  bool isObscure = false;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: isObscure,
      keyboardType: TextInputType.text,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFFfbfcfd),
        hintText: widget.hintText,
        hintStyle: TextStyle(color: const Color.fromARGB(136, 65, 71, 81)),
        border: OutlineInputBorder(),
        prefixIcon: widget.prefixIcon,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: const Color(0x8794a3b8)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Color(0xFF1f7a8c)),
        ),
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                    isObscure = !isObscure;
                  });
                },
                icon: Icon(
                  !isObscure ? Icons.visibility : Icons.visibility_off,
                ),
              )
            : widget.suffixIcon,
      ),
      cursorColor: const Color(0xFF1f7a8c),
      validator: (value) {
        if (widget.isPassword) return null;
        if (value == null || value.isEmpty) {
          return "please enter password";
        }
        return null;
      },
    );
  }
}
