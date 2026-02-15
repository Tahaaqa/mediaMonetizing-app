import 'package:flutter/material.dart';
import 'dart:ui';

import '../../../../core/utils/colors/appColors.dart';

class MediaPickerButton extends StatelessWidget {
  final Function() openMediaPicker;

  const MediaPickerButton({super.key, required this.openMediaPicker});

  @override
  Widget build(BuildContext context) {
    final iosBlue = const Color(0xFF3B82F6);

    return GestureDetector(
      onTap: openMediaPicker,
      child: Container(
        width: 160,
        height: 160,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              iosBlue.withValues(alpha: 0.9),
              iosBlue.withValues(alpha: 0.7),
            ],
          ),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.2),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: iosBlue.withValues(alpha: 0.15),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Center(
          child: Icon(Icons.add_rounded, size: 80, color: Colors.white),
        ),
      ),
    );
  }
}
