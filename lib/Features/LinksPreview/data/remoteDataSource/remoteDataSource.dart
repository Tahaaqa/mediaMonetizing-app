import '../../../../core/network/Connectivity.dart';
import '../../../../core/network/DioSetup.dart';
import '../model/linkModel.dart';

abstract class LinkRemote {
  Future<List<LinkModel>> getMediaRemote();
}

class linksremoteImpl extends LinkRemote {
  final DioClient client;

  linksremoteImpl(this.client);

  @override
  Future<List<LinkModel>> getMediaRemote() async {
    try {
      if (!await isInternetAvailable()) {
        throw 'No internet connection' ;
      }

      final response = await client.dio.get('/mediaData/all');

      if (response.statusCode == 200) {
        var mediaData = response.data["media"] ?? [];
        return mediaData.map<LinkModel>((link) => LinkModel.fromJson(link)).toList();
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
