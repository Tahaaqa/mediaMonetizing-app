import 'package:flutter/material.dart';

import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/theme/app_theme.dart';

class MediaPickerButton extends StatelessWidget {
  final Function() openMediaPicker;

  const MediaPickerButton({super.key, required this.openMediaPicker});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: openMediaPicker,
      child: Container(
        width: 160,
        height: 160,
        decoration: BoxDecoration(
          color: AppColors.primary,
          border: Border.all(color: AppColors.border, width: 2),
          borderRadius: BorderRadius.circular(AppRadius.card),
          boxShadow: AppShadows.hardBlack(offset: 5),
        ),
        child: Center(
          child: Icon(Icons.add_rounded, size: 80, color: AppColors.foreground),
        ),
      ),
    );
  }
}
