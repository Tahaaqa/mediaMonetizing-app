import 'package:dio/dio.dart';
import '../SharedPref/SharedPrefService.dart';

class DioInterceptors extends Interceptor {
  final Dio _dio;
  final SharedPrefrenceServices _pref;

  DioInterceptors(this._dio, this._pref);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final accessToken = _pref.getAccessToken();
    if (accessToken != null) {
      options.headers["authorization"] = 'Bearer $accessToken';
    }
    super.onRequest(options, handler);
  }

  @override
  Future onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 488 ||
        err.response?.data["message"].contains("#needRefresh") ||
        err.response?.statusCode == null) {
      await refresh_access_Token();
      final newAccess = _pref.getAccessToken();
      final options = err.requestOptions;
      options.headers["authorization"] = 'Bearer $newAccess';
      final response = await _dio.fetch(options);
      return handler.resolve(response);
    }
    super.onError(err, handler);
  }

  Future<void> refresh_access_Token() async {
    try {
      final refreshToken = _pref.getRefreshToken();
      print(refreshToken);
      if (refreshToken != null) {
        print("before acc refresh refresh token");
        final response = await _dio.post(
          "/account/refresh",
          data: {'reftoken': refreshToken},
        );
        print("after acc refresh refresh token");

        if (response.statusCode == 200) {
          final newAccessToken = response.data["access_token"];
          final newRefreshToken = response.data["refresh_token"];

          // Save the new tokens in SharedPreferences
          await _pref.setAccessToken(newAccessToken);
          if (newRefreshToken != null) {
            await _pref.setRefreshToken(newRefreshToken);
          }
        }
      }
    } catch (e) {
      print("Error refreshing access token: $e");
    }
  }
}
