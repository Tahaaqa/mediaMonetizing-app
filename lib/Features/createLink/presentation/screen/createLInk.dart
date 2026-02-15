import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../serviceLocator.dart';
import '../bloc/CreateMediaBloc.dart';
import '../widgets/pageView.dart';

class CreateLinkPage extends StatelessWidget {
  const CreateLinkPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MediaCreationBloc>(
      create: (_) => getIt<MediaCreationBloc>(),
      child: CreateLinkPageView(),
    );
  }
}
