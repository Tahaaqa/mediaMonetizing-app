 import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../serviceLocator.dart';
import '../bloc/SettingsBloc/bloc.dart';
import '../bloc/SettingsBloc/events.dart';
import '../bloc/deleteAccCubit/deleteCubit.dart';
import '../widgets/SettingView.dart';







class SettingScreen extends StatelessWidget {
    SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SettingsBloc>(create: (_) => getIt<SettingsBloc>()..add(SettingsFetch())),
        BlocProvider<DeleteAccountCubit>(create: (_) => getIt<DeleteAccountCubit>()),
      ],
      child: SettingPageView(),
    );
  }
}
