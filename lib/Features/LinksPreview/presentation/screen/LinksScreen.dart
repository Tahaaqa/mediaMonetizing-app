import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../serviceLocator.dart';
import '../bloc/LinksBloc.dart';
import '../bloc/LinksEvents.dart';
import '../widgets/pageView.dart';




class LinksScreen extends StatelessWidget {
    LinksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  BlocProvider<LinksBloc>(
      create: (_) => getIt<LinksBloc>()..add(LinkLoadEvent()),
      child: LinksPrevView(),
    );
  }
}


