import 'package:Lumio/Features/Funds/data/models/payoutsModel.dart';
import '../../domain/Entity/FundsEntity.dart';

class FundsModel extends FundsEntity {
  @override
  final String curr;
  @override
  final int available;
  @override
  final int pending;
  @override
  final String verificationStatus;
  @override
  final bool canWithdraw;
  @override
  final List<PayoutModel> payouts;

  FundsModel({
    required this.curr,
    required this.available,
    required this.pending,
    required this.verificationStatus,
    required this.canWithdraw,
    required this.payouts,
  }) : super(
         curr: curr,
         available: available,
         pending: pending,
         verificationStatus: verificationStatus,
         canWithdraw: canWithdraw,
         payouts: payouts,
       );

  factory FundsModel.fromJson(Map<String, dynamic> json) {
    return FundsModel(
      curr: json['balance']['currency'],
      available: json['balance']['available'],
      pending: json['balance']['pending'],
      verificationStatus: json['verificationStatus'] ?? 'unverified',
      canWithdraw: json['canWithdraw'] ?? false,
      payouts:
          json['payouts']
              .map<PayoutModel>((payout) => PayoutModel.fromJson(payout))
              .toList(),
    );
  }
}
