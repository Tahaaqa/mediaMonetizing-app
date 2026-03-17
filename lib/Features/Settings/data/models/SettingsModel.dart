import '../../domain/entity/settingsEntity.dart';


class SettingsModel extends SettingsEntity {
  final bool bankSetupRequired;
  final String country;
  final bool isAdmin;
  final bool stripeOnboardingRequired;
  final String? stripeAccountId;
  final bool chargesEnabled;
  final bool payoutsEnabled;

  SettingsModel({
    required this.bankSetupRequired,
    required this.country,
    required this.isAdmin,
    required this.stripeOnboardingRequired,
    required this.stripeAccountId,
    required this.chargesEnabled,
    required this.payoutsEnabled,
  }) : super(
          bankSetupRequired: bankSetupRequired,
          country: country,
          isAdmin: isAdmin,
          stripeOnboardingRequired: stripeOnboardingRequired,
          stripeAccountId: stripeAccountId,
          chargesEnabled: chargesEnabled,
          payoutsEnabled: payoutsEnabled,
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
      bankSetupRequired: _asBool(json['bankSetupRequired'], fallback: true),
      country: json["country"] ?? '',
      isAdmin: _asBool(json["isAdmin"]),
      stripeOnboardingRequired: _asBool(json["stripeOnboardingRequired"]),
      stripeAccountId: json["stripeAccountId"],
      chargesEnabled: _asBool(json["chargesEnabled"]),
      payoutsEnabled: _asBool(json["payoutsEnabled"]),
    );
  }
}
