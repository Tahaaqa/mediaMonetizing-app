import '../../domain/entity/SetupEntity.dart';

class SetupModel extends SetupEntity {
  SetupModel({required super.success});

  factory SetupModel.fromJson(Map<String, dynamic> json) {
    return SetupModel(success: json['success']);
  }
}
