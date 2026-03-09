import 'package:flutter/material.dart';
import 'app/theme.dart';
import 'screens/onboarding/welcome_screen.dart';

void main() {
  runApp(const AlmatyVolunteersApp());
}

class AlmatyVolunteersApp extends StatelessWidget {
  const AlmatyVolunteersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Almaty Volunteers',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const WelcomeScreen(),
    );
  }
}
