
import '../../../../core/network/Connectivity.dart';
import '../../../../core/network/DioSetup.dart';
import '../models/SettingsModel.dart';




abstract class remoteDataSourceSettings {
  Future<SettingsModel> getSettings();
}


class remoteDataSourceImplSettings extends remoteDataSourceSettings {

  final DioClient client;
  remoteDataSourceImplSettings(this.client);


  @override
  Future<SettingsModel> getSettings() async {
    try {
      if (!await isInternetAvailable()) {
        throw 'No internet connection' ;
      }


      final response = await client.dio.get('/settingsInfo/');

      if (response.statusCode == 200) {

        return  SettingsModel.fromJson(response.data);
      } else {

        final errorMessage = response.data['message'] ?? 'your account settings failed or may be connection problems';
        throw  errorMessage;
      }
    }
    catch (e) {
      throw e.toString();
    }
  }



}