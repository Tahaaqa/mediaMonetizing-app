import 'package:flutter/material.dart';
import '../colors/appColors.dart';

class Basicloaderindicator extends StatelessWidget {
  const Basicloaderindicator({super.key});

  @override
  Widget build(BuildContext context) {
    return CircularProgressIndicator(
      strokeWidth: 2.5, // Ultra-thin stroke
      valueColor: AlwaysStoppedAnimation<Color>(
        AppColors.mainBlue, // Subtle color
      ),
    );
  }
}
