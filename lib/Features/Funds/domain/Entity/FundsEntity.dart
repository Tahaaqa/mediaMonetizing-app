import 'package:Lumio/Features/Funds/domain/Entity/payoutEntity.dart';



class FundsEntity {
    final String curr;
    final int available;
    final int pending;
    final String verificationStatus;
    final bool canWithdraw;
    final List<Payout> payouts;

    FundsEntity({
      required this.curr,
      required this.available,
      required this.pending,
      required this.verificationStatus,
      required this.canWithdraw,
      required this.payouts
});


}
