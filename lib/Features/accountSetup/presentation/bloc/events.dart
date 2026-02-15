

abstract class SetupEvent {}

class SetupSubmitedEvent extends SetupEvent {
  final String country  ;
  final String currency;
  final String firstName;
  final String lastName;
  final String postCode;
  final String street;
  final String city ;
  final int dob;
  final int mob;
  final int yob;

  SetupSubmitedEvent({
    required this.country,
    required this.currency,
    required this.firstName,
    required this.lastName,
    required this.postCode,
    required this.street,
    required this.city,
    required this.dob,
    required this.mob,
    required this.yob,
  });
}