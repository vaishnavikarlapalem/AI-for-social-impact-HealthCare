import 'package:flutter/material.dart';
import 'splash.dart';
import 'login.dart';
import 'home.dart';
import 'ai_page.dart';
import 'appointments_page.dart';
import 'profile_page.dart';

void main() {
  runApp(const AarogyaApp());
}

class AarogyaApp extends StatelessWidget {
  const AarogyaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorSeed = Colors.teal; // medical / healthcare vibe

    return MaterialApp(
      title: 'Aarogya AI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: colorSeed),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,

      // 🔹 Start app on LOGIN page
      home: const LoginPage(),
       // 👇 Named routes so `/home` works
      routes: {
        '/home': (_) => const HomeShell(),
      }

      // If later you want splash first, you can change to:
      // home: const SplashScreen(),
    );
  }
}

