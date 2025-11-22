import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // dummy data – you can edit this text
    final visits = [
      {
        'doctor': 'Dr. Kumar',
        'date': '12 Nov 2025',
        'time': '10:30 AM',
        'status': 'Completed',
      },
      {
        'doctor': 'Dr. Sharma',
        'date': '05 Nov 2025',
        'time': '02:00 PM',
        'status': 'Cancelled',
      },
      {
        'doctor': 'Dr. Priya',
        'date': '29 Oct 2025',
        'time': '11:15 AM',
        'status': 'Completed',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Appointment History'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: visits.length,
        itemBuilder: (context, index) {
          final v = visits[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.calendar_today),
              title: Text(v['doctor']!),
              subtitle: Text('${v['date']} • ${v['time']}'),
              trailing: Text(
                v['status']!,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: v['status'] == 'Completed'
                      ? Colors.green
                      : Colors.red,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
