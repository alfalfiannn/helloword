import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const GoBooksApp());
}

class GoBooksApp extends StatelessWidget {
  const GoBooksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GoBooks UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto', 
        primaryColor: const Color(0xFF009CA6),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}