import 'package:Admez/Features/Funds/domain/Entity/payoutEntity.dart';



class FundsEntity {
    final String curr;
    final int available;
    final int pending;
    final List<Payout> payouts;

    FundsEntity({
      required this.curr,
      required this.available,
      required this.pending,
      required this.payouts
});


}