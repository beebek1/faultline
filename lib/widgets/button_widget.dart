import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

class StylishButton extends StatelessWidget {
  const StylishButton({
    super.key,
    required this.text,
    this.backgroundColor,
    this.foregroundColor,
    this.onPressed,
    this.icon,
  });

  final String text;
  final FaIcon? icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? const Color(0xFF1f7a8c),
          foregroundColor: foregroundColor ?? Colors.white,
          shape: RoundedRectangleBorder(borderRadius: .circular(14)),
          textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        onPressed: onPressed,
        child: icon == null
            ? Text(text)
            : Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  FaIcon(FontAwesomeIcons.googlePlusG, size: 25),
                  Text(text),
                ],
              ),
      ),
    );
  }
}
