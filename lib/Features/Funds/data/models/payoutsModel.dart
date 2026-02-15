import '../../domain/Entity/payoutEntity.dart';

class PayoutModel extends Payout {
  PayoutModel({
    required super.amount,
    required super.status,
    required super.date,
    super.arriveBy,
  });

  factory PayoutModel.fromJson(Map<String, dynamic> json) {
    return PayoutModel(
      amount: json['amount'],
      status: json['status'],
      date: json['date'].toString(),
      arriveBy: json['arriveBy']?.toString(),
    );
  }
}
