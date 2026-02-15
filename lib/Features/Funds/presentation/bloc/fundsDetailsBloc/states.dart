import '../../../domain/Entity/FundsEntity.dart';


abstract class FundsStates{}

class FundsInitial extends FundsStates{}

class FundsLoading extends FundsStates{}
class FundsFailed extends FundsStates{
  final String message;
  FundsFailed(this.message);
}
class FundsSuccess extends FundsStates{
  final FundsEntity funds;
  FundsSuccess({
    required this.funds,
  });
}


