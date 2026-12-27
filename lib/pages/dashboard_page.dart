import 'package:faultline/widgets/custom_bottom_nav_widget.dart';
import 'package:material_ui/material_ui.dart'; // Or 'package:material_ui/material_ui.dart' depending on your setup

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  // Replace these with your actual pages
  final List<Widget> _pages = const [
    Center(child: Text('Home Page')),
    Center(child: Text('Live Map Page')),
    Center(child: Text('History Page')),
    Center(child: Text('Articles Page')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody:
          true, // Lets the page background show behind the rounded nav corners
      body: _pages[_currentIndex],
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        onAddPressed: () {
          // Handle '+' button tap
        },
      ),
    );
  }
}
