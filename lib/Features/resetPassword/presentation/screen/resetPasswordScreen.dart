import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../serviceLocator.dart';
import '../Cubit/resetPasswordCubit.dart';
import '../widgets/resetPassView.dart';


class ResetPassword extends StatelessWidget {
  ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ResetPasswordCubit>(
        create: (_)=> getIt<ResetPasswordCubit>() ,
        child: ResetPageView(),
    );
  }
}













