import '../../domain/entity/settingsEntity.dart';


class SettingsModel extends SettingsEntity {
  final bool kycOnboardRequired;
  final bool bankSetupRequired;
  final String verificationStatus;
  final String country;
  final bool isAdmin;

  SettingsModel({
    required this.kycOnboardRequired,
    required this.bankSetupRequired,
    required this.verificationStatus,
    required this.country,
    required this.isAdmin,
  }) : super(
          kycOnboardRequired: kycOnboardRequired,
          bankSetupRequired: bankSetupRequired,
          verificationStatus: verificationStatus,
          country: country,
          isAdmin: isAdmin,
        );

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    return SettingsModel(
      kycOnboardRequired: json['kycOnboardRequired'],
      bankSetupRequired: json['bankSetupRequired'],
      verificationStatus: json["verificationStatus"] ?? 'unverified',
      country: json["country"],
      isAdmin: json["isAdmin"] ?? false,
    );
  }
}
