import 'package:material_ui/material_ui.dart';

void showCommonSnackBar({
  required BuildContext context,
  required String message,
  Color color = Colors.green,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      content: Text(message),
      duration: Duration(seconds: 1),
    ),
  );
}
