
import '../../../../core/network/Connectivity.dart';
import '../../../../core/network/DioSetup.dart';
import '../model/LinkDetModel.dart';




abstract class remoteDataSource {
  Future<linkDetModel> getDetails(String id);
  Future<bool> expire(String id);
}


class remoteDataSourceImpl extends remoteDataSource {
  final DioClient client;

  remoteDataSourceImpl(this.client);


  @override
  Future<bool> expire(String id) async{
    try {
      if (!await isInternetAvailable()) {
        throw 'No internet connection' ;
      }



    final response = await client.dio.get('/mediaData/expire/$id');

    if (response.statusCode == 200) {

      return  response.data["res"] ;
    } else {
      final errorMessage = response.data['message'] ?? 'Failed expiring this media';
      throw  errorMessage;
    }
    }
    catch (e) {
      throw e.toString();
    }
  }




  @override
  Future<linkDetModel> getDetails(String id) async {
    try {
      if (!await isInternetAvailable()) {
          throw 'No internet connection' ;
       }



    final response = await client.dio.get('/mediaData/one/:$id');



    if (response.statusCode == 200) {

    return  linkDetModel.fromJson(response.data["media"]) ;
    } else {
      final errorMessage = response.data['message'] ?? 'Failed fetching media details';
      throw  errorMessage;
    }
    }
    catch (e) {
      throw e.toString();
    }
  }
}