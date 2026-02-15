import '../../domain/entity/BankEntity.dart';

class BankModel extends BankEntity {
  @override
  final String country;
  @override
  final String bankName;
  @override
  final String status;
  @override
  final String last4;

  BankModel({
    required this.country,
    required this.bankName,
    required this.status,
    required this.last4,
  }) : super(
         country: country,
         bankName: bankName,
         status: status,
         last4: last4,
       );

  factory BankModel.fromJson(Map<String, dynamic> json) {
    return BankModel(
      country: json['country'],
      bankName: json["bankName"],
      status: json["status"],
      last4: json["last4"],
    );
  }
}
