

class SettingsEntity  {

  final bool kycOnboardRequired  ;
  final bool bankSetupRequired;
  final String status;
  final String country;


  SettingsEntity({
    required this.kycOnboardRequired,
    required this.bankSetupRequired,
    required this.status,
    required this.country,

  });

}