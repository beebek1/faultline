import 'package:faultline/pages/dashboard_page.dart';
import 'package:faultline/widgets/custom_bottom_nav_widget.dart';
import 'package:material_ui/material_ui.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    DashboardPage(),
    Center(child: Text('Live Map')),
    Center(child: Text('History')),
    Center(child: Text('Articles')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        onAddPressed: () {},
      ),
      body: _pages[_currentIndex],
    );
  }
}
