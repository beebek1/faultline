import 'package:material_ui/material_ui.dart';

// Teal wavy header with the white logo, shared by the sign in and sign up pages
class WaveHeader extends StatelessWidget {
  const WaveHeader({super.key, this.height = 300, this.logoWidth = 200});

  final double height;
  final double logoWidth;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: WaveClipper(),
      child: Container(
        height: height,
        width: double.infinity,
        color: const Color(0xFF1f7a8c),
        alignment: Alignment.center,
        child: Image.asset(
          'assets/logos/faultline_logo_white.png',
          width: logoWidth,
        ),
      ),
    );
  }
}

// Cuts the bottom of the header into a wave
class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;

    return Path()
      ..lineTo(0, h * 0.80)
      ..quadraticBezierTo(w * 0.25, h * 0.65, w * 0.50, h * 0.80)
      ..quadraticBezierTo(w * 0.80, h * 1.05, w, h * 0.85)
      ..lineTo(w, 0)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
