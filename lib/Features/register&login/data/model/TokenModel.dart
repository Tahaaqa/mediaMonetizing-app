
import '../../domain/entity/TokenEntity.dart';

class  tokenModel extends TokenEntity {

  tokenModel({
    required String accessToken,
    required String refreshToken,
    required bool setupComplete,
    required String user_id,
  }):super(accessToken: accessToken, refreshToken: refreshToken, setupComplete : setupComplete , user_id: user_id);


  factory tokenModel.fromJson(Map<String, dynamic> json) {
    return tokenModel(
        accessToken: json['accessToken'],
        refreshToken: json['refreshToken'],
        setupComplete  : json['setupComplete'],
        user_id: json['user_id']
    );
  }


}

