import '../../../../core/network/Connectivity.dart';
import '../../../../core/network/DioSetup.dart';
import '../model/SetupModel.dart';



abstract class SetupRemoteDataSource {
  Future<SetupModel> setup(
      String country ,
      String currency,
      String firstName,
      String lastName,
      String postCode,
      String street,
      String city ,
      int dob,
      int mob,
      int yob,
      );
}



class SetupRemoteDataSourceImpl implements SetupRemoteDataSource {

  final DioClient client;
  SetupRemoteDataSourceImpl(this.client);

  @override
  Future<SetupModel> setup(String country, String currency, String firstName, String lastName, String postCode, String street,String city, int dob, int mob, int yob) async {
    try{
      if (!await isInternetAvailable()) {
        throw  'No internet connection';

      }

      final response = await client.dio.post("/stripe-setup/connect",
          data: {
            'countryCode' : country, 'currency' : currency, 'street' :  street ,
            'postal_code' :  postCode , 'city' : city ,'day' :dob , 'month' : mob , 'year' : yob ,
            'first_name' : firstName , 'last_name' : lastName
          }
      );

      if (response.statusCode == 200 ) {
        return SetupModel.fromJson(response.data);
      }else {
        final errorMessage = response.data['message'] ?? 'Failed setting up your account';
        throw  errorMessage;
      }
    }
    catch (e) {
      throw e.toString();
    }
  }



}
