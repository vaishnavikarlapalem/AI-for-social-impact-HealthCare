import 'package:flutter/material.dart';
import 'Widgets/bottom_nav.dart';
import 'ai_page.dart';
import 'appointments_page.dart';
import 'profile_page.dart';

// detail pages
import 'book_appointment_page.dart';
import 'nearby_doctors_page.dart';
import 'reports_page.dart';
import 'health_tips_page.dart';
import 'history_page.dart';
import 'help_page.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _current = 0;

  // Pages for the bottom navigation
  final List<Widget> _pages = const [
    _HomePageContent(),
    AIPage(),
    AppointmentsPage(),
    ProfilePage(),
  ];

  void _onTap(int i) => setState(() => _current = i);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_current],
      bottomNavigationBar: BottomNav(currentIndex: _current, onTap: _onTap),
    );
  }
}

class _HomePageContent extends StatelessWidget {
  const _HomePageContent();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: Colors.teal.shade50,
                child: const Icon(Icons.person, color: Colors.teal, size: 28),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Hello, User',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    'Good to see you',
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Quick Actions
          const Text(
            'Quick Actions',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // BOOK → go to BookAppointmentPage
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const BookAppointmentPage(),
                    ),
                  );
                },
                child: const Text('Book'),
              ),

              // HISTORY → go to HistoryPage
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const HistoryPage(),
                    ),
                  );
                },
                child: const Text('History'),
              ),

              // HELP → go to HelpPage
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HelpPage(),
                    ),
                  );
                },
                child: const Text('Help'),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Your Items
          const Text(
            'Your Items',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),

          // Card 1 – Book Appointment
          Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.add_box_outlined),
              title: const Text('Book Appointment'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BookAppointmentPage(),
                  ),
                );
              },
            ),
          ),

          // Card 2 – Nearby Doctors
          Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.location_on_outlined),
              title: const Text('Nearby Doctors'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NearbyDoctorsPage(),
                  ),
                );
              },
            ),
          ),

          // Card 3 – Reports
          Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.description_outlined),
              title: const Text('Reports'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ReportsPage(),
                  ),
                );
              },
            ),
          ),

          // Card 4 – Health Tips
          Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.health_and_safety_outlined),
              title: const Text('Health Tips'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HealthTipsPage(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


