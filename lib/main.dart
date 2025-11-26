// main.dart
import 'package:flutter/material.dart';
// import 'chat_screen.dart'; // No longer the main screen
import 'profile_creation_screen.dart'; // Import the new screen

void main() {
  runApp(const ResumeApp());
}

class ResumeApp extends StatelessWidget {
  const ResumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Resume Builder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFFF62A3C), // Red Theme
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFF62A3C)),
        visualDensity: VisualDensity.adaptivePlatformDensity,
        // Set a default font or other theme properties if needed
      ),
      // Set the new screen as the home screen
      home: const ProfileCreationScreen(),
    );
  }
}
