

class SettingsEntity  {

  final bool kycOnboardRequired  ;
  final bool bankSetupRequired;
  final String verificationStatus;
  final String country;


  SettingsEntity({
    required this.kycOnboardRequired,
    required this.bankSetupRequired,
    required this.verificationStatus,
    required this.country,

  });

}
