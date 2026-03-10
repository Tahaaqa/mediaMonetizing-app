import '../../../../core/network/Connectivity.dart';
import '../../../../core/network/DioSetup.dart';
import '../model/TokenModel.dart';

abstract class AuthRemoteDataSource {
  Future<tokenModel> login(String email, String password);
  Future<void> register(String email, String password);
  Future<tokenModel> verifyOtp(String email, String otp);
  Future<void> resendOtp(String email);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient client;

  AuthRemoteDataSourceImpl(this.client);

  @override
  Future<tokenModel> login(String email, String password) async {
    try {
      print("in remote0");
      if (!await isInternetAvailable()) throw 'No internet connection';

      final response = await client.dio.post(
        '/account/login',
        data: {'email': email, 'password': password},
      );

      if (response.statusCode == 200) {
        print("200");
        return tokenModel.fromJson(response.data);
      }
      final errorMessage = response.data['message'] ?? 'Login failed';
      print(errorMessage);
      throw errorMessage;
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Future<void> register(String email, String password) async {
    try {
      if (!await isInternetAvailable()) throw 'No internet connection';

      final response = await client.dio.post(
        '/account/register',
        data: {'email': email, 'password': password},
      );

      if (response.statusCode == 200) return;
      final errorMessage = response.data['message'] ?? 'Registration failed';
      throw errorMessage;
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Future<tokenModel> verifyOtp(String email, String otp) async {
    try {
      if (!await isInternetAvailable()) throw 'No internet connection';

      final response = await client.dio.post(
        '/account/verify-email',
        data: {'email': email, 'otp': otp},
      );

      if (response.statusCode == 200) {
        return tokenModel.fromJson(response.data);
      }
      final errorMessage = response.data['message'] ?? 'Verification failed';
      throw errorMessage;
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Future<void> resendOtp(String email) async {
    try {
      if (!await isInternetAvailable()) throw 'No internet connection';

      final response = await client.dio.post(
        '/account/resend-otp',
        data: {'email': email},
      );

      if (response.statusCode == 200) return;
      final errorMessage = response.data['message'] ?? 'Failed to resend code';
      throw errorMessage;
    } catch (e) {
      throw e.toString();
    }
  }
}
