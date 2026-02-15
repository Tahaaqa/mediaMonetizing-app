import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../serviceLocator.dart';
import '../bloc/SetupBloc.dart';
import '../widgets/pageView.dart';

class SetupScreen extends StatelessWidget {
  const SetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SetupBloc>(
      create: (_) => getIt<SetupBloc>(),
      child: SetupView(),
    );
  }
}
