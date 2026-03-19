
import '../../../../core/network/Connectivity.dart';
import '../../../../core/network/DioSetup.dart';
import '../models/FundsModel.dart';
import '../models/payoutsModel.dart';



abstract class fundsRemoteDataSource {

  Future<FundsModel> fetchFundsData();
  Future<PayoutModel> requestWithdrw();

}

class FundsRemoteDataSourceImpl extends fundsRemoteDataSource {

  final DioClient client;
  FundsRemoteDataSourceImpl(  this.client
);

  @override
  Future<FundsModel> fetchFundsData() async {
    try {
      if (!await isInternetAvailable()) {
    throw 'No internet connection' ;
    }


    print('FETCHING PAYOUTS IN FLUTTER: API WAS CALLED');
    final response = await client.dio.get('/payout/payouts');

    if (response.statusCode == 200) {

    return  FundsModel.fromJson(response.data);
    } else {

      final errorMessage = response.data['message'] ?? 'Failed fetching funds details';
      throw  errorMessage;
    }
    }
    catch (e) {
      throw e.toString();
    }
  }

  @override
  Future<PayoutModel> requestWithdrw() async {
    try {
      if (!await isInternetAvailable()) {
    throw 'No internet connection' ;
    }



    final response = await client.dio.post('/payout/r-payout');

    if (response.statusCode == 200) {

    return  PayoutModel.fromJson(response.data["data"]);
    } else {

      final errorMessage = response.data['message'] ?? 'Failed fetching funds details';
      throw  errorMessage;
    }
    }
    catch (e) {
      throw e.toString();
    }
  }

}