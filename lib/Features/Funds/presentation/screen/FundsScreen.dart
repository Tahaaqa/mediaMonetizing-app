import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../serviceLocator.dart';
import '../bloc/fundsDetailsBloc/bloc.dart';
import '../bloc/fundsDetailsBloc/event.dart';
import '../bloc/withdrawBloc/bloc.dart';
import '../widgets/FundsView.dart';



class FundsScreen extends StatefulWidget {
  const FundsScreen({super.key});

  @override
  State<FundsScreen> createState() => _FundsScreenState();
}

class _FundsScreenState extends State<FundsScreen> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider<FundsDetailsBloc>(
            create: (_) => getIt<FundsDetailsBloc>()..add(GetFundsDetailsEvent()),
          ),
          BlocProvider<WithdrawBloc>(
            create: (_) => getIt<WithdrawBloc>(),
          ),
        ],
        child: FundsView()
    );
  }
}


