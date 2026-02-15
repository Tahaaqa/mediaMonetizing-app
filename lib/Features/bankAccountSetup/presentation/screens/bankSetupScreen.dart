import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../serviceLocator.dart';
import '../bloc/bankingBloc.dart';
import '../bloc/events.dart';
import '../widgets/bankSetupView.dart';

class Banksetupscreen extends StatelessWidget {
  final String country;
  const Banksetupscreen({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<BankingBloc>(
      create: (_) => getIt<BankingBloc>()..add(FetchBankingDetails()),
      child: BanksetupView(country: country),
    );
  }
}
