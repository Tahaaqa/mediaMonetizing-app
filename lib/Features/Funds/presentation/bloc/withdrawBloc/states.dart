
import '../../../domain/Entity/payoutEntity.dart';

abstract class Withdrawtates{}

class WithdrawInitial extends Withdrawtates{}

class WithdrawLoading extends Withdrawtates{}
class WithdrawFailed extends Withdrawtates{
  final String message;
  WithdrawFailed(this.message);
}
class WithdrawSuccess extends Withdrawtates{
  final Payout pyout;
  WithdrawSuccess({
    required this.pyout,
  });
}


