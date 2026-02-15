class Payout {
  final int amount;
  final String status;
  final String date;
    final String? arriveBy; // Nullable string date

  Payout({
    required this.amount,
    required this.status,
    required this.date,
    this.arriveBy, // Optional field
  });
}



 // factory Payout.fromJson (Map<String , dynamic>json){
  //  return Payout(
   //     amount: json['amount'],
   //     status: json['status'],
   //     date: json['date']
   // );
  //}
