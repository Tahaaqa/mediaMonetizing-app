import '../../domain/entity/settingsEntity.dart';


class SettingsModel extends SettingsEntity {
  final bool kycOnboardRequired;
  final bool bankSetupRequired;
  final String verificationStatus;
  final String country;
  final bool isAdmin;
  final String stripeAccountStatus;
  final bool stripeOnboardingRequired;
  final String? stripeAccountId;

  SettingsModel({
    required this.kycOnboardRequired,
    required this.bankSetupRequired,
    required this.verificationStatus,
    required this.country,
    required this.isAdmin,
    required this.stripeAccountStatus,
    required this.stripeOnboardingRequired,
    required this.stripeAccountId,
  }) : super(
          kycOnboardRequired: kycOnboardRequired,
          bankSetupRequired: bankSetupRequired,
          verificationStatus: verificationStatus,
          country: country,
          isAdmin: isAdmin,
          stripeAccountStatus: stripeAccountStatus,
          stripeOnboardingRequired: stripeOnboardingRequired,
          stripeAccountId: stripeAccountId,
        );

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    return SettingsModel(
      kycOnboardRequired: json['kycOnboardRequired'] ?? false,
      bankSetupRequired: json['bankSetupRequired'] ?? true,
      verificationStatus: json["verificationStatus"] ?? 'unverified',
      country: json["country"],
      isAdmin: json["isAdmin"] ?? false,
      stripeAccountStatus: json["stripeAccountStatus"] ?? 'unverified',
      stripeOnboardingRequired: json["stripeOnboardingRequired"] ?? false,
      stripeAccountId: json["stripeAccountId"],
    );
  }
}
