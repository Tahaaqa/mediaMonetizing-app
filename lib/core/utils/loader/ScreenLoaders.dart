
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../colors/appColors.dart';

class Screenloaders extends StatelessWidget {
  const Screenloaders({super.key});

  @override
  Widget build(BuildContext context) {
    return  Center(
          child: LoadingAnimationWidget.twistingDots(
            leftDotColor: AppColors.primary,
            rightDotColor: Colors.black,
            size: 50,
          ),
        );
  }
}
