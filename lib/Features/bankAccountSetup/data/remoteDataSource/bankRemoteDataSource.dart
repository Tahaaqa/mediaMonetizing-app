import '../../../../core/network/Connectivity.dart';
import '../../../../core/network/DioSetup.dart';
import '../model/bankModel.dart';

abstract class BankremoteDataSource {
  Future<BankModel?> getBank();
  Future<BankModel> postBank(String number , String? route);
}




class BankremoteDataSourceImpl extends BankremoteDataSource {
  final DioClient client;

  BankremoteDataSourceImpl(this.client);

  @override
  Future<BankModel?> getBank() async {
    try {
        if (!await isInternetAvailable()) {
          throw'No internet connection';
        }

      final response = await client.dio.get('/bank/myBank');

      if (response.statusCode == 200) {

        if (response.data['bank'] != null) {
          return BankModel.fromJson(response.data['bank']);
        } else {

          return null;
        }
      }  else {
        final errorMessage = response.data['message'] ?? 'Failed fetching bank details';
        throw  errorMessage;
      }
    }
    catch (e) {
      throw e.toString();
    }
  }





  @override
  Future<BankModel> postBank(String number ,String? route) async {
    try {

      if (!await isInternetAvailable()) {
        throw 'No internet connection' ;
      }



      final response = await client.dio.post('/stripe-setup/banking',
        data: {'number' : number , 'route' : route}
      );

      if (response.statusCode == 200) {

        return  BankModel.fromJson(response.data['bank']);
      } else {
        final errorMessage = response.data['message'] ?? 'Failed posting bank details';
        throw  errorMessage;
      }
    }
    catch (e) {
      throw e.toString();
    }
  }



}