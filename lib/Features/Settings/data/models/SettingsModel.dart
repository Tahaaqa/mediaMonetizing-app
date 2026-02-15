import '../../domain/entity/settingsEntity.dart';


class SettingsModel extends SettingsEntity{
  
  final bool kycOnboardRequired;
  final bool bankSetupRequired ;
  final String status ;
  final String country;


  SettingsModel({
    required this.kycOnboardRequired,
    required this.bankSetupRequired,
    required this.status,
    required this.country

  }) : super(kycOnboardRequired : kycOnboardRequired ,bankSetupRequired: bankSetupRequired, status: status, country : country );

  factory SettingsModel.fromJson(Map<String,dynamic> json){
    return SettingsModel(
      kycOnboardRequired : json['kycOnboardRequired'],
      bankSetupRequired:  json['bankSetupRequired'],
      status: json["status"],
      country: json["country"]

    );
  }


}