import 'package:flutter/material.dart';

class VoiceAssistantPage extends StatelessWidget {
  const VoiceAssistantPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Voice Assistant'),
      ),
      body: const Center(
        child: Text(
          'Here you can integrate speech-to-text / AI replies',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
