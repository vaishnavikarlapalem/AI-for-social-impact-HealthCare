import 'package:flutter/material.dart';

class SignLanguagePage extends StatelessWidget {
  const SignLanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Language Assistant'),
      ),
      body: const Center(
        child: Text(
          'Here you can integrate sign-language recognition / guidance',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
