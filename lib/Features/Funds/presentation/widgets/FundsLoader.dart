import 'package:flutter/cupertino.dart';
import 'package:flutter_skeleton_ui/flutter_skeleton_ui.dart';






class FundsLoader extends StatelessWidget {
  const FundsLoader ({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        SkeletonAvatar(
          style: SkeletonAvatarStyle(
            width: MediaQuery.of(context).size.width - 50,
            height: 200,
            borderRadius: BorderRadius.all(Radius.circular(20))
          ),
        ),


        SizedBox(height: 100,),


      ],
    );
  }
}
