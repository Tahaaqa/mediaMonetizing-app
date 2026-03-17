
class SettingsEntity {
  final bool bankSetupRequired;
  final String country;
  final bool isAdmin;
  final bool stripeOnboardingRequired;
  final String? stripeAccountId;
  final bool chargesEnabled;
  final bool payoutsEnabled;

  SettingsEntity({
    required this.bankSetupRequired,
    required this.country,
    required this.isAdmin,
    required this.stripeOnboardingRequired,
    required this.stripeAccountId,
    required this.chargesEnabled,
    required this.payoutsEnabled,
  });
}
