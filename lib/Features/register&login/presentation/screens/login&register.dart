import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../serviceLocator.dart';
import '../bloc/logInBloc/loginBloc.dart';
import '../widgets/pageView.dart';


class loginregister extends StatelessWidget {
    loginregister({super.key});

  @override
  Widget build(BuildContext context) {
    return  BlocProvider<loginBloc>(
      create: (_) => getIt<loginBloc>(),
      child: LoginPageView(),
    );
  }
}













