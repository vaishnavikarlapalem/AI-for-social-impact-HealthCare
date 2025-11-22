import 'package:flutter/material.dart';

class SignLanguagePage extends StatefulWidget {
  const SignLanguagePage({super.key});

  @override
  State<SignLanguagePage> createState() => _SignLanguagePageState();
}

class _SignLanguagePageState extends State<SignLanguagePage> {
  String _status = "Waiting for gesture...";
  String _translatedText = "—";

  void _simulateCapture() {
    setState(() {
      _status = "Processing gesture...";
    });

    // Fake delay to mimic "AI processing"
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _status = "Gesture detected ✅";
        // You can change this text to anything meaningful
        _translatedText = "Detected sign: \"I have chest pain\"";
      });
    });
  }

  void _reset() {
    setState(() {
      _status = "Waiting for gesture...";
      _translatedText = "—";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sign Language Translator"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Camera preview dummy box
            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.teal, width: 2),
                color: Colors.teal.shade50,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.camera_alt, size: 48, color: Colors.teal),
                  SizedBox(height: 12),
                  Text(
                    "Camera preview (prototype)",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "In final version, real-time hand/pose detection\nwill run here using an ML model.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Status + translated text
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "System status:",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _status,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Translated to text:",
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
                _translatedText,
                style: const TextStyle(fontSize: 16),
              ),
            ),

            const Spacer(),

            // Buttons row
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _simulateCapture,
                    icon: const Icon(Icons.pan_tool_alt),
                    label: const Text("Capture Gesture"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _reset,
                    child: const Text("Reset"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Small explanation for judges
            Text(
              "Prototype: This screen simulates how our system will capture sign language "
              "using the camera and convert it to text for the doctor. In the final version, "
              "a TensorFlow Lite model trained on sign language gestures will run here.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }
}
