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

  static bool _asBool(dynamic value, {bool fallback = false}) {
    if (value is bool) return value;
    if (value == null) return fallback;
    if (value is num) return value != 0;
    if (value is String) {
      final normalized = value.trim().toLowerCase();
      if (normalized == 'true' || normalized == 'yes') return true;
      if (normalized == 'false' || normalized == 'no') return false;
      final numeric = num.tryParse(normalized);
      if (numeric != null) return numeric != 0;
    }
    return fallback;
  }

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    return SettingsModel(
      kycOnboardRequired: _asBool(json['kycOnboardRequired']),
      bankSetupRequired: _asBool(json['bankSetupRequired'], fallback: true),
      verificationStatus: json["verificationStatus"] ?? 'unverified',
      country: json["country"] ?? '',
      isAdmin: _asBool(json["isAdmin"]),
      stripeAccountStatus: json["stripeAccountStatus"] ?? 'unverified',
      stripeOnboardingRequired: _asBool(json["stripeOnboardingRequired"]),
      stripeAccountId: json["stripeAccountId"],
    );
  }
}
