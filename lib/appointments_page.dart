import 'package:flutter/material.dart';
import 'doctor_details_page.dart';

class AppointmentsPage extends StatelessWidget {
  const AppointmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        'title': 'Dr. Kumar',
        'time': '10:30 AM',
        'spec': 'Cardiologist',
        'exp': '12',
        'desc':
            'Dr. Kumar is a senior cardiologist specializing in heart and vascular diseases.'
      },
      {
        'title': 'Dr. Sharma',
        'time': '02:00 PM',
        'spec': 'Dermatologist',
        'exp': '8',
        'desc':
            'Dr. Sharma is an expert dermatologist with experience in skin and hair disorders.'
      }
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Appointments')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, i) {
          final it = items[i];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.calendar_today),
              title: Text(it['title']!),
              subtitle: Text(it['time']!),
              trailing: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DoctorDetailsPage(
                        name: it['title']!,
                        time: it['time']!,
                        specialization: it['spec']!,
                        experience: it['exp']!,
                        description: it['desc']!,
                      ),
                    ),
                  );
                },
                child: const Text('Details'),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // create new appointment
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
