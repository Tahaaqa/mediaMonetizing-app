import '../../../../core/network/Connectivity.dart';
import '../../../../core/network/DioSetup.dart';
import '../model/TokenModel.dart';




abstract class AuthRemoteDataSource {
  Future<tokenModel> login(String username, String password);
}



class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient client;

  AuthRemoteDataSourceImpl(this.client);

  @override
  Future<tokenModel> login(String email, String password) async {

    try{
      print("in remote0");
      if (!await isInternetAvailable()) {
        throw 'No internet connection' ;

      }

      final response = await client.dio.post(
        '/account/login',
        data: { 'email': email, 'password': password },
      );

      if (response.statusCode ==200 ) {
        print("200");
        return tokenModel.fromJson(response.data);
      }

      else {
        final errorMessage = response.data['message'] ?? 'Failed fetching funds details';
        print(errorMessage);
        throw  errorMessage;
      }
    }
    catch (e) {
      throw e.toString();
    }
  }


}
