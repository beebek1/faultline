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
  final String _distruptedLocation = 'Bhrikuti';
  final String _currentLocation = 'Lakhpatal Marg';
  final String _lastUpdate = '4 hrs';

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final headerHeight = screenHeight * 0.30;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F8),
      body: SafeArea(
        child: Stack(
          children: [
            //Top Background Header
            Container(
              padding: const EdgeInsets.only(top: 30, left: 20, right: 20),
              height: headerHeight,
              decoration: const BoxDecoration(
                color: Color(0xFF1D525C),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(40),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment
                        .start, // Aligns the pin icon with the top line of text
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 6),
                        child: Icon(
                          Icons.location_on_outlined,
                          color: Color(0xFFFFD97A),
                          size: 30,
                        ),
                      ),
                      const SizedBox(width: 9),

                      // Grouped Column keeps locked directly under '_currentLocation'
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _currentLocation,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 25,
                                height: 1.1, // Optional: tightens extra line height on large 25px font
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(
                              height: 4,
                            ), // Now you have exact control over the gap
                            Row(
                              children: [
                                Text(
                                  'Updated $_lastUpdate ago.',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.white70,
                                  ),
                                ),
                                const SizedBox(width: 8), // Controls horizontal gap since padding is zero
                                TextButton(
                                  onPressed: () {},
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: const Text(
                                    'Relocate',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 12),

                      // Right-side action buttons
                      IconButton(
                        onPressed: () {},
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFF456E76),
                        ),
                        icon: const Icon(
                          Icons.notifications_none_rounded,
                          size: 30,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 7),
                      IconButton(
                        onPressed: () {},
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                        ),
                        icon: const Icon(
                          Icons.person_outline_rounded,
                          size: 30,
                          color: Color(0xFF456E76),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 10, top: 17),
                    child: Text(
                      'Outages happen. \nUncertainty doesn\'t have to.',
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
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
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatusCard(
                            count: _upCounter,
                            label: 'Up',
                            bgColor: const Color(0xFFE4F5EA),
                            textColor: const Color(0xFF1C6B3A),
                            icon: Icon(
                              Icons.thumb_up_alt_outlined,
                              color: const Color(0xFF1C6B3A),
                              size: 25,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _buildStatusCard(
                            count: _downCounter,
                            label: 'Down',
                            bgColor: const Color(0xFFFDECE2),
                            textColor: const Color(0xFF9C3D0A),
                            icon: Icon(
                              Icons.thumb_down_alt_outlined,
                              color: const Color(0xFF9C3D0A),
                              size: 25,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _buildStatusCard(
                            count: _checkCounter,
                            label: 'Hold',
                            bgColor: const Color(0xFFE7EEFC),
                            textColor: const Color(0xFF2455A8),
                            icon: Icon(
                              Icons.timelapse,
                              color: const Color(0xFF2455A8),
                              size: 25,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Container(
                      padding: EdgeInsets.only(left: 8, right: 8),
                      height: 50,
                      width: 500,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: const Color(0xFFffd97a),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.bolt_outlined),
                          SizedBox(width: 3),
                          Text("Electricity Distruption in "),
                          Text(
                            _distruptedLocation,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              iconColor: const Color(0xFF3D2e00),
                              foregroundColor: const Color(0xFF3D2e00),
                            ),
                            child: Row(
                              children: [
                                Text('View'),
                                Icon(Icons.arrow_forward),
                              ],
                            ),
                          ),
                        ],
                      ),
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

  Widget _buildStatusCard({
    required int count,
    required String label,
    required Color bgColor,
    required Color textColor,
    required Widget icon,
  }) {
    return Container(
      padding: const EdgeInsets.only(top: 7, bottom: 7, left: 10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
              const SizedBox(height: 1),
              FittedBox(
                fit: BoxFit.scaleDown, // Prevents wrapping if text gets wide on small screens
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
              ),
            ],
          ),
          icon,
        ],
      ),
    );
  }
}
