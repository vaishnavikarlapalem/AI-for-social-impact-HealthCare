import 'package:flutter/material.dart';

class VoiceAssistantPage extends StatefulWidget {
  const VoiceAssistantPage({super.key});

  @override
  State<VoiceAssistantPage> createState() => _VoiceAssistantPageState();
}

class _VoiceAssistantPageState extends State<VoiceAssistantPage> {
  bool _isListening = false;
  String _status = "Tap the mic to start listening";
  String _userSpeech = "—";
  String _assistantReply = "—";

  void _toggleListening() {
    if (_isListening) {
      // Stop “listening”
      setState(() {
        _isListening = false;
        _status = "Stopped listening";
        // Fake result from speech recognition
        _userSpeech = "I have headache and fever since yesterday";
        _assistantReply =
            "Possible viral fever. Please stay hydrated, take rest, and consult a doctor if fever persists more than 2 days.";
      });
    } else {
      // Start “listening”
      setState(() {
        _isListening = true;
        _status = "Listening… (prototype)";
        _userSpeech = "—";
        _assistantReply = "—";
      });
    }
  }

  void _reset() {
    setState(() {
      _isListening = false;
      _status = "Tap the mic to start listening";
      _userSpeech = "—";
      _assistantReply = "—";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Voice Assistant"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 12),

            // Big mic button
            Center(
              child: InkWell(
                onTap: _toggleListening,
                borderRadius: BorderRadius.circular(60),
                child: Container(
                  height: 120,
                  width: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _isListening ? Colors.red.shade100 : Colors.teal.shade100,
                  ),
                  child: Icon(
                    Icons.mic,
                    size: 56,
                    color: _isListening ? Colors.red : Colors.teal,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),
            Text(
              _status,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 24),

            // “Heard from user”
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Heard from user:",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey.shade100,
              ),
              child: Text(
                _userSpeech,
                style: const TextStyle(fontSize: 16),
              ),
            ),

            const SizedBox(height: 16),

            // Assistant response
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Assistant response:",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey.shade100,
              ),
              child: Text(
                _assistantReply,
                style: const TextStyle(fontSize: 16),
              ),
            ),

            const Spacer(),

            // Reset + explanation
            ElevatedButton(
              onPressed: _reset,
              child: const Text("Reset"),
            ),
            const SizedBox(height: 8),
            Text(
              "Prototype: This screen simulates our voice assistant.\n"
              "In the final version, we will use a speech-to-text engine\n"
              "to capture the user's voice and an AI model to generate\n"
              "personalised health guidance.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }
}
