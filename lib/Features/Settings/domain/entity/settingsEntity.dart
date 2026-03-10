

class SettingsEntity {
  final bool kycOnboardRequired;
  final bool bankSetupRequired;
  final String verificationStatus;
  final String country;
  final bool isAdmin;

  SettingsEntity({
    required this.kycOnboardRequired,
    required this.bankSetupRequired,
    required this.verificationStatus,
    required this.country,
    required this.isAdmin,
  });
}
