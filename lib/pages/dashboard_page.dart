import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

// One hue, several shades
const _teal900 = Color(0xFF0F2F36);
const _teal700 = Color(0xFF1D525C);
const _teal500 = Color(0xFF3B7C87);
const _teal300 = Color(0xFF93BBC2);
const _teal100 = Color(0xFFDCEBED);
const _teal50 = Color(0xFFF3F8F9);
const _grey = Color(0xFF5B7176);
const _alert = Color(0xFF9C3D0A);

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

  static const locations = [
    'Kathmandu',
    'Lalitpur',
    'Bhaktapur',
    'Kirtipur',
    'Budhanilkantha',
    'Tokha',
    'Chandragiri',
    'Gokarneshwor',
  ];

  // Sample data
  static const services = [
    Service('NEA', 'Nepal Electricity Authority', 'Up in your area', 'Up', 6),
    Service('WL', 'Worldlink', 'Power outage reported', 'Down', 34),
    Service('NT', 'Nepal Telecom', 'Verifying possible outage', 'Checking', 34),
    Service('VN', 'Vianet', 'Up in your area', 'Up', 2),
    Service('NC', 'Ncell', 'Up in your area', 'Up', 4),
    Service('KU', 'KUKL Water', 'Supply disruption reported', 'Down', 12),
  ];

  int _count(String group) => services.where((s) => s.group == group).length;

  @override
  Widget build(BuildContext context) {
    final typing = MediaQuery.viewInsetsOf(context).bottom > 0;
    // With extendBody, this equals the height of the bottom nav
    final navSpace = typing ? 0.0 : MediaQuery.paddingOf(context).bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: typing ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: _teal50,
        body: Column(
          children: [
            typing
                ? SizedBox(height: MediaQuery.paddingOf(context).top)
                : _buildTop(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: _buildSearch(),
            ),
            Expanded(child: _buildServiceList(navSpace)),
          ],
        ),
      ),
    );
  }

  Widget _buildTop() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_teal900, _teal700],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            children: [
              _buildHeader(),
              // Short phones skip the headline so the list keeps its space
              if (MediaQuery.sizeOf(context).height >= 700) ...[
                const SizedBox(height: 24),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Outages happen.\nUncertainty doesn't have to.",
                    style: TextStyle(
                      fontSize: 26,
                      fontFamily: 'PlusJakartaSans-Bold',
                      height: 1.25,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 20),
              Row(
                children: [
                  _buildStatus('Up', _teal300),
                  const SizedBox(width: 8),
                  _buildStatus('Down', const Color(0xFFF0A37F)),
                  const SizedBox(width: 8),
                  _buildStatus('Checking', _teal100),
                ],
              ),
              const SizedBox(height: 8),
              _buildAlert(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _currentLocation,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'PlusJakartaSans-SemiBold',
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              GestureDetector(
                onTap: () {}, // TODO: relocate
                child: Text(
                  'Updated $_lastUpdate ago. Relocate',
                  style: const TextStyle(fontSize: 12, color: _teal300),
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none, color: Colors.white),
        ),
        IconButton(
          onPressed: () {},
          style: IconButton.styleFrom(backgroundColor: _teal500),
          icon: const Icon(Icons.person_outline, color: Colors.white),
        ),
      ],
    );
  }

  // Tap to filter, tap again to show all
  Widget _buildStatus(String label, Color dot) {
    final selected = filter == label;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() => filter = selected ? 'All' : label);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? _teal500 : Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text(
                '${_count(label)}',
                style: const TextStyle(
                  fontSize: 28,
                  fontFamily: 'PlusJakartaSans-ExtraBold',
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(radius: 3, backgroundColor: dot),
                  const SizedBox(width: 6),
                  Text(
                    label,
                    style: const TextStyle(fontSize: 12, color: _teal100),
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
      color: _teal100,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: () {}, // TODO: open the incident
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          child: Row(
            children: [
              const Icon(Icons.bolt_outlined, size: 18, color: _teal900),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Electricity disruption in $_disruptedLocation',
                  style: const TextStyle(fontSize: 13, color: _teal900),
                ),
              ),
              const Icon(Icons.chevron_right, size: 18, color: _teal700),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearch() {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _teal100),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: (value) => setState(() => query = value),
              style: const TextStyle(fontSize: 14),
              textAlignVertical: TextAlignVertical.center,
              decoration: const InputDecoration(
                hintText: 'Search services',
                prefixIcon: Icon(Icons.search, size: 20, color: _grey),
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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Text(
                    selectedLocation,
                    style: const TextStyle(fontSize: 13, color: _teal700),
                  ),
                  const Icon(Icons.expand_more, size: 18, color: _teal700),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceList(double navSpace) {
    final search = query.trim().toLowerCase();
    final shown = services
        .where(
          (s) =>
              (filter == 'All' || s.group == filter) &&
              s.name.toLowerCase().contains(search),
        )
        .toList();

    return ListView(
      primary: false,
      // Rows scroll behind the nav, and the last one clears it
      padding: EdgeInsets.fromLTRB(16, 8, 16, navSpace + 16),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 10),
          child: Text(
            'Services near you',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: _teal900,
            ),
          ),
        ),
        if (shown.isEmpty)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Text('No services match.', textAlign: TextAlign.center),
          ),
        for (final service in shown) _buildServiceRow(service),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: () {},
              child: const Text('More info', style: TextStyle(color: _teal700)),
            ),
            TextButton(
              onPressed: () {},
              child: const Text('Show more', style: TextStyle(color: _teal700)),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildServiceRow(Service service) {
    final isDown = service.group == 'Down';
    final accent = isDown ? _alert : _teal700;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        child: ListTile(
          onTap: () {}, // TODO: open service details
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          leading: CircleAvatar(
            radius: 23,
            backgroundColor: _teal100,
            child: Text(
              service.short,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: accent,
              ),
            ),
          ),
          title: Text(
            service.name,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: _teal900,
            ),
          ),
          subtitle: Text(
            service.status,
            style: TextStyle(fontSize: 13, color: isDown ? _alert : _grey),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${service.reports}',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: accent,
                ),
              ),
              const Text(
                'reports',
                style: TextStyle(fontSize: 11, color: _grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
