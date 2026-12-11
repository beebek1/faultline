import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1f7a8c),
        title: Text("dashboard", style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
