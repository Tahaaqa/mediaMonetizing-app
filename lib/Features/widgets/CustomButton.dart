import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../core/utils/colors/appColors.dart';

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
    return SizedBox(
      width : width ?? double.infinity,
      height: height ?? double.infinity,
      child: ElevatedButton(
          style : ElevatedButton.styleFrom(
            elevation: 0,
            backgroundColor: color ?? AppColors.accentBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            )
          ),
          onPressed: onPressed ,
          child: child
      )
    );
  }
}
