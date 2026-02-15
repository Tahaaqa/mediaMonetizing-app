
class TokenEntity {

  final String accessToken  ;
  final String refreshToken;
  final bool setupComplete;
  final String user_id;

  TokenEntity({
    required this.accessToken,
    required this.refreshToken,
    required this.setupComplete,
    required this.user_id
  });



}
