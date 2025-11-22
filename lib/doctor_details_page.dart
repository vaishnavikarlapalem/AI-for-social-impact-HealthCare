import 'package:flutter/material.dart';

class DoctorDetailsPage extends StatelessWidget {
  final String name;
  final String time;
  final String specialization;
  final String experience;
  final String description;

  const DoctorDetailsPage({
    super.key,
    required this.name,
    required this.time,
    required this.specialization,
    required this.experience,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Doctor: $name",
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("Appointment Time: $time", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text("Specialization: $specialization",
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text("Experience: $experience years",
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            const Text("About Doctor:",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(description, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
