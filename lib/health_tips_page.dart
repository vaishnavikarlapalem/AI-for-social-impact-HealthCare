import 'package:flutter/material.dart';

class HealthTipsPage extends StatelessWidget {
  const HealthTipsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tips = [
      {
        'title': 'Stay Hydrated',
        'desc': 'Drink at least 2–3 litres of water per day unless restricted by your doctor.',
      },
      {
        'title': 'Regular Checkups',
        'desc': 'Early screening helps detect issues like diabetes, BP, and heart problems sooner.',
      },
      {
        'title': 'Mental Health Matters',
        'desc': 'Take small breaks, talk to someone you trust, and avoid overworking yourself.',
      },
      {
        'title': 'Move Your Body',
        'desc': 'Even a 20-minute walk daily can improve heart health and mood.',
      },
      {
        'title': 'Medication Reminder',
        'desc': 'Always follow the prescription and avoid self-medication.',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Tips'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tips.length,
        itemBuilder: (context, index) {
          final tip = tips[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.health_and_safety),
              title: Text(
                tip['title']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(tip['desc']!),
            ),
          );
        },
      ),
    );
  }
}
