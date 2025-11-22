import 'package:flutter/material.dart';
import 'signlanguaged.dart';   // dummy sign page
import 'voiceassistantd.dart'; // dummy voice page

class AIPage extends StatelessWidget {
  const AIPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AI Communication"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Voice assistant card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: const Icon(Icons.mic, size: 32),
                title: const Text(
                  "Voice Assistant",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                subtitle: const Text(
                  "Use speech to communicate with the doctor.",
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const VoiceAssistantPage(), // from voiceassistantd.dart
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // Sign language card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: const Icon(Icons.pan_tool_alt, size: 32),
                title: const Text(
                  "Sign Language",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                subtitle: const Text(
                  "Show how sign language is translated to text.",
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SignLanguagePage(), // 👈 your class
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}


