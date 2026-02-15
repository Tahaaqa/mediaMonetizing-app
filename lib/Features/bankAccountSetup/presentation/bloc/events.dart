abstract class BankingEvent {}

class FetchBankingDetails extends BankingEvent {}

class SendBankDetails extends BankingEvent {
  final String accountNumber;
  final String? routingNumber;
  SendBankDetails({
    required this.accountNumber,
    required this.routingNumber,
});
}