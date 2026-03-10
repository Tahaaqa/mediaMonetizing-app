

class SettingsEntity {
  final bool kycOnboardRequired;
  final bool bankSetupRequired;
  final String verificationStatus;
  final String country;
  final bool isAdmin;
  final String stripeAccountStatus;
  final bool stripeOnboardingRequired;
  final String? stripeAccountId;

  SettingsEntity({
    required this.kycOnboardRequired,
    required this.bankSetupRequired,
    required this.verificationStatus,
    required this.country,
    required this.isAdmin,
    required this.stripeAccountStatus,
    required this.stripeOnboardingRequired,
    required this.stripeAccountId,
  });
}
