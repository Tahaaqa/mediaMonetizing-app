import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../core/utils/colors/appColors.dart';
import '../../core/utils/theme/app_theme.dart';

class Custombutton extends StatelessWidget {

  final Widget child;
  final VoidCallback onPressed;
  final Color? color;
  final double? width;
  final double? height;
  final TextStyle? textStyle;

  const Custombutton({
    super.key,
    required this.child,
    required this.onPressed,
    this.color,
    this.width,
    this.height,
    this.textStyle
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width ?? double.infinity,
        height: height ?? 50,
        decoration: BoxDecoration(
          color: color ?? AppColors.primary,
          border: Border.all(color: AppColors.border, width: 2),
          borderRadius: BorderRadius.circular(AppRadius.button),
          boxShadow: AppShadows.hardBlack(offset: 3),
        ),
        child: Center(child: child),
      ),
    );
  }
}
