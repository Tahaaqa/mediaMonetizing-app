
import '../../domain/entity/BankEntity.dart';

abstract class BankingState {}

class BankInitial extends BankingState {}

class BankingLoading extends BankingState {}

class BankingFailed extends BankingState {
  final String message ;
  BankingFailed(this.message);
}

class BankingSuccess extends BankingState {
  BankEntity? bank;

  BankingSuccess({this.bank});
}

