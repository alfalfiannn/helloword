import 'package:flutter/material.dart';
import '../widgets/app_logo.dart';
import 'welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToWelcome();
  }

  // Fungsi untuk simulasi loading Splash Screen selama 3 detik
  void _navigateToWelcome() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    
    // Pindah ke WelcomeScreen dan hapus SplashScreen dari stack route
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const WelcomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        // Memanggil custom widget logo dengan ukuran standar
        child: AppLogo(size: 140.0),
      ),
    );
  }
}