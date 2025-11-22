import 'package:flutter/material.dart';

class NearbyDoctorsPage extends StatelessWidget {
  const NearbyDoctorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final doctors = [
      {
        "name": "Dr. Kumar",
        "speciality": "General Physician",
        "distance": "0.8 km"
      },
      {
        "name": "Dr. Sharma",
        "speciality": "Cardiologist",
        "distance": "1.2 km"
      },
      {
        "name": "Dr. Rao",
        "speciality": "Pediatrician",
        "distance": "2.0 km"
      },
      {
        "name": "Dr. Mehta",
        "speciality": "Dermatologist",
        "distance": "2.5 km"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Nearby Doctors"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: doctors.length,
        itemBuilder: (context, index) {
          final doc = doctors[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.person),
              ),
              title: Text(doc["name"]!),
              subtitle: Text("${doc["speciality"]} • ${doc["distance"]}"),
              trailing: Wrap(
                spacing: 8,
                children: [
                  IconButton(
                    icon: const Icon(Icons.call),
                    onPressed: () {
                      // later: launch phone dialer
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Calling ${doc["name"]} (demo)"),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.directions),
                    onPressed: () {
                      // later: open Google Maps
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Opening maps to ${doc["name"]} (demo)"),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

