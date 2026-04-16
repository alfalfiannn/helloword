import 'package:flutter/material.dart';
import '../core/theme/colors.dart';

class AppLogo extends StatelessWidget {
  final double size;

  const AppLogo({super.key, this.size = 150.0});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/logo.png', 
          width: size,
          height: size,
          fit: BoxFit.contain, 
        ),
        
        const SizedBox(height: 16),
        // Teks "GoBooks"
        Text(
          'GoBooks',
          style: TextStyle(
            fontSize: size * 0.25,
            fontWeight: FontWeight.w900,
            color: AppColors.primary,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 4),
        // Teks "BOOKSTORE CENTER"
        Text(
          'B O O K S T O R E   C E N T E R',
          style: TextStyle(
            fontSize: size * 0.07,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
            letterSpacing: 2.0,
          ),
        ),
      ],
    );
  }
}