import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

const _teal = Color(0xFF1D525C);
const _darkTeal = Color(0xFF18434A);
const _softTeal = Color(0xFFE3EFF1);
const _paleTeal = Color(0xFFF1F6F7);
const _grey = Color(0xFF4D6469);
const _alertRed = Color(0xFF9C3D0A);
const _border = Color(0xFFDBE7E9);

// One row in the service list
class Service {
  const Service(this.short, this.name, this.status, this.group, this.reports);

  final String short;
  final String name;
  final String status;
  final String group; // 'Up', 'Down' or 'Checking'
  final int reports;
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final String _disruptedLocation = 'Bhrikuti';
  final String _currentLocation = 'Lakhpatal Marg';
  final String _lastUpdate = '4 hrs';

  String selectedLocation = 'Kathmandu';
  String filter = 'All';
  String query = '';

  final List<String> locations = [
    'Kathmandu',
    'Lalitpur',
    'Bhaktapur',
    'Kirtipur',
    'Budhanilkantha',
    'Tokha',
    'Chandragiri',
    'Gokarneshwor',
  ];

  final List<Service> services = const [
    Service(
      'NEA',
      'Nepal Electricity Authority',
      'Currently up in your area',
      'Up',
      6,
    ),
    Service('WL', 'Worldlink', 'Power outage reported', 'Down', 34),
    Service(
      'NT',
      'Nepal Telecom',
      'Potential outage, verifying...',
      'Checking',
      34,
    ),
    Service(
      'NT',
      'Nepal Telecom',
      'Potential outage, verifying...',
      'Checking',
      34,
    ),
  ];

  int _count(String group) => services.where((s) => s.group == group).length;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light, // white clock and battery icons
      child: Scaffold(
        backgroundColor: const Color(0xFFF3F8F9),
        extendBody: true, // lets the page scroll behind the floating bar
        body: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 120),
          child: Column(
            children: [
              _buildTop(),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    _buildSearch(),
                    const SizedBox(height: 12),
                    _buildServiceList(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Teal background, header and the card that overlaps it
  Widget _buildTop() {
    return Stack(
      children: [
        // The teal stops 80px above the bottom, halfway down the card
        const Positioned(
          top: 0,
          left: 0,
          right: 0,
          bottom: 80,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: _teal,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(36)),
            ),
          ),
        ),
        SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 28),
                const Text(
                  "Outages happen.\nUncertainty doesn't have to.",
                  style: TextStyle(
                    fontSize: 24,
                    height: 1.35,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 24),
                _buildStatusSummary(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const Icon(Icons.location_on_outlined, color: Colors.white),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _currentLocation,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              GestureDetector(
                onTap: () {}, // TODO: relocate
                child: Text(
                  'Updated $_lastUpdate ago · Relocate',
                  style: const TextStyle(fontSize: 12, color: Colors.white70),
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {},
          style: IconButton.styleFrom(
            backgroundColor: Colors.white.withValues(alpha: 0.16),
          ),
          icon: const Icon(Icons.notifications_none, color: Colors.white),
        ),
        const SizedBox(width: 8),
        IconButton(
          onPressed: () {},
          style: IconButton.styleFrom(backgroundColor: Colors.white),
          icon: const Icon(Icons.person_outline, color: _darkTeal),
        ),
      ],
    );
  }

  Widget _buildStatusSummary() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              _buildStatusBox('Up', const Color(0xFF2F7480)),
              const SizedBox(width: 8),
              _buildStatusBox('Down', const Color(0xFFB4532A)),
              const SizedBox(width: 8),
              _buildStatusBox('Checking', const Color(0xFF9AACB0)),
            ],
          ),
          const SizedBox(height: 8),
          _buildAlert(),
        ],
      ),
    );
  }

  // Tap a box to filter the list, tap it again to show everything
  Widget _buildStatusBox(String label, Color dotColor) {
    final selected = filter == label;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => filter = selected ? 'All' : label),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: _paleTeal,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? _teal : Colors.transparent,
              width: 2,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${_count(label)}',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  CircleAvatar(radius: 4, backgroundColor: dotColor),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAlert() {
    return Material(
      color: _softTeal,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: () {}, // TODO: open the incident
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              const Icon(Icons.bolt_outlined, size: 20, color: _darkTeal),
              const SizedBox(width: 10),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    text: 'Electricity disruption in ',
                    children: [
                      TextSpan(
                        text: _disruptedLocation,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  style: const TextStyle(fontSize: 12, color: _darkTeal),
                ),
              ),
              const Text(
                'View →',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: _darkTeal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearch() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _border),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: (value) => setState(() => query = value),
              textAlignVertical: TextAlignVertical.center,
              decoration: const InputDecoration(
                hintText: 'Search services',
                prefixIcon: Icon(Icons.search, color: _grey),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          PopupMenuButton<String>(
            position: PopupMenuPosition.under,
            onSelected: (value) => setState(() => selectedLocation = value),
            itemBuilder: (context) => [
              for (final location in locations)
                PopupMenuItem(value: location, child: Text(location)),
            ],
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: _softTeal,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Text(
                    selectedLocation,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _darkTeal,
                    ),
                  ),
                  const Icon(Icons.keyboard_arrow_down, color: _darkTeal),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceList() {
    final shown = services.where((s) {
      final matchesFilter = filter == 'All' || s.group == filter;
      final matchesSearch = s.name.toLowerCase().contains(
        query.trim().toLowerCase(),
      );
      return matchesFilter && matchesSearch;
    }).toList();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _border),
      ),
      child: Column(
        children: [
          if (shown.isEmpty)
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text('No services match.'),
            ),
          for (final service in shown) ...[
            _buildServiceRow(service),
            const Divider(height: 1, color: _paleTeal),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {},
                child: const Text('More info', style: TextStyle(color: _teal)),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Show more →',
                  style: TextStyle(color: _teal, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildServiceRow(Service service) {
    // Only outages get the red-orange colour
    final isDown = service.group == 'Down';
    final color = isDown ? _alertRed : _darkTeal;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _paleTeal,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              service.short,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  service.status,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDown ? _alertRed : _grey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            children: [
              Text(
                service.reports.toString().padLeft(2, '0'),
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              Text('reports', style: TextStyle(fontSize: 11, color: color)),
            ],
          ),
        ],
      ),
    );
  }
}
