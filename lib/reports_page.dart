import 'package:flutter/material.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final reports = [
      {
        "title": "Blood Test",
        "date": "12 Nov 2025",
        "status": "Normal",
      },
      {
        "title": "X-Ray – Chest",
        "date": "02 Nov 2025",
        "status": "Doctor review needed",
      },
      {
        "title": "ECG Report",
        "date": "18 Oct 2025",
        "status": "Stable",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Medical Reports"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Your recent reports",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          ...reports.map(
            (r) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const Icon(Icons.description),
                title: Text(r["title"]!),
                subtitle: Text(r["date"]!),
                trailing: Text(
                  r["status"]!,
                  style: const TextStyle(fontSize: 12),
                ),
                onTap: () {
                  // later: open PDF or image
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: Text(r["title"]!),
                      content: const Text(
                        "Prototype: here we will open the actual report "
                        "(PDF / image) and show important values.",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Close"),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "Prototype: Currently showing sample reports. "
            "In the final version, reports will be fetched from the hospital system "
            "or uploaded by the user.",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
