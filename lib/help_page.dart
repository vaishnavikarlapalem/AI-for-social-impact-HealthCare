import 'package:flutter/material.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'How can we help you?',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          const Text(
            'This section explains how to use Aarogya AI and how to contact support.',
          ),
          const SizedBox(height: 24),

          // FAQ card
          Card(
            child: ExpansionTile(
              leading: const Icon(Icons.help_outline),
              title: const Text('Frequently Asked Questions'),
              childrenPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              children: const [
                ListTile(
                  title: Text('• How do I book an appointment?'),
                  subtitle: Text(
                      'Go to Home → Book Appointment and select doctor, date and time.'),
                ),
                ListTile(
                  title: Text('• How does the AI assistant help me?'),
                  subtitle: Text(
                      'Use the AI tab to ask health-related questions via voice or sign language prototype.'),
                ),
                ListTile(
                  title: Text('• Can I see my previous visits?'),
                  subtitle: Text(
                      'Open the History section from Quick Actions to view past appointments.'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Contact support card
          Card(
            child: ListTile(
              leading: const Icon(Icons.phone_in_talk),
              title: const Text('Contact Support'),
              subtitle: const Text(
                  'Email: support@aarogyaai.com\nPhone: +91-98765-43210'),
            ),
          ),

          const SizedBox(height: 16),

          // Emergency info card
          Card(
            child: ListTile(
              leading: const Icon(Icons.warning_amber_rounded),
              title: const Text('Emergency'),
              subtitle: const Text(
                  'In case of a medical emergency, please contact 108 or your nearest hospital immediately.'),
            ),
          ),
        ],
      ),
    );
  }
}
