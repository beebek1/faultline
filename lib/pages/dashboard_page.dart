import 'package:material_ui/material_ui.dart'; // Or 'package:material_ui/material_ui.dart'

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final int _upCounter = 1;
  final int _downCounter = 5;
  final int _checkCounter = 3;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final headerHeight = screenHeight * 0.30;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F8),
      body: Stack(
        children: [
          //Top Background Header
          Container(
            height: headerHeight,
            decoration: const BoxDecoration(
              color: Color(0xFF1D525C),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
            ),
          ),

          //Overlapping Status Summary Card
          Padding(
            padding: EdgeInsets.only(
              top:
                  headerHeight -
                  75, // Keeps overlap consistent on all screen heights
              left: 20,
              right: 20,
            ),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _buildStatusCard(
                      count: _upCounter,
                      label: 'Up',
                      bgColor: const Color(0xFFE4F5EA),
                      textColor: const Color(0xFF1C6B3A),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatusCard(
                      count: _downCounter,
                      label: 'Down',
                      bgColor: const Color(0xFFFDECE2),
                      textColor: const Color(0xFF9C3D0A),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatusCard(
                      count: _checkCounter,
                      label: 'Check',
                      bgColor: const Color(0xFFE7EEFC),
                      textColor: const Color(0xFF2455A8),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard({
    required int count,
    required String label,
    required Color bgColor,
    required Color textColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$count',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown, // Prevents wrapping if text gets wide on small screens
            child: Text(
              '● $label',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
