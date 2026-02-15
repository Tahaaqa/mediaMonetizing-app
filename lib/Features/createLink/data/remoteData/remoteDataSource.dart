import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:gallery_media_picker/gallery_media_picker.dart';
import 'package:mime/mime.dart';
import '../../../../core/network/Connectivity.dart';
import '../../../../core/network/DioSetup.dart';
import '../model/MediaCreatedmodel.dart';

abstract class MediaRemoteDataSource {
  Future<MediaCreatedmodel> createMedia(List<PickedAssetModel> paths, double price);
  Future<MediaCreatedmodel> createFile(List<PlatformFile> paths, double price);
}

class MediaRemoteDataSourceImpl extends MediaRemoteDataSource {
  final DioClient client;

  MediaRemoteDataSourceImpl(this.client);

  @override
  Future<MediaCreatedmodel> createMedia(List<PickedAssetModel> paths, double price) async {
    try {

      if (!await isInternetAvailable()) {
        throw 'No internet connection' ;
      }



      FormData formData = FormData();


      for (int i = 0; i < paths.length; i++) {
        String filePath = paths[i].file!.path;
        String fileName = paths[i].file!.uri.pathSegments.last;


        String fileExtension = fileName.split('.').last.toLowerCase();



        String mimeType = '';
        if (fileExtension == 'jpg' || fileExtension == 'jpeg' || fileExtension == 'png') {
          mimeType = 'image/$fileExtension';
        } else if (fileExtension == 'mp4' || fileExtension == 'avi') {
          mimeType = 'video/$fileExtension';
        } else {
          throw 'Invalid file extension. Only images and videos are allowed.';
        }

        // Add file with the correct MIME type
        formData.files.add(MapEntry(
          'files',
          await MultipartFile.fromFile(
            filePath,
            filename: fileName,
            contentType: mimeType.startsWith('image')
                ? DioMediaType.parse(mimeType)
                : DioMediaType.parse(mimeType), // Assign the MIME type based on the file type
          ),
        ));

      }


      formData.fields.add(MapEntry(
        'price', price.toString(),
      ));


      final response = await client.dio.post(
        '/media/createLink',
        data: formData,
      );




      if (response.statusCode == 200) {
        return MediaCreatedmodel.fromJson(response.data);
      } else {

        final errorMessage = response.data['message'] ?? 'Failed uploading media !';
        throw  errorMessage;
      }
    }
    catch (e) {
      throw e.toString();
    }
  }

  @override
  Future<MediaCreatedmodel> createFile(List<PlatformFile> paths, double price) async {

    if (!await isInternetAvailable()) {
      throw 'No internet connection' ;
    }



    try {
      final formData = FormData();


      for (final file in paths) {
        final filePath = file.path!;
        final fileName = file.name;
        final fileExtension = fileName.split('.').last.toLowerCase();




        final mimeType = lookupMimeType(filePath) ?? 'application/octet-stream';


        formData.files.add(MapEntry(
          'files',
          await MultipartFile.fromFile(
            filePath,
            filename: fileName,
            contentType: DioMediaType.parse(mimeType),
          ),
        ));


            formData.fields.add(MapEntry(
            'file_${paths.indexOf(file)}_extension',
    fileExtension,
    ));
    }


    formData.fields.add(MapEntry('price', price.toString()));


    final response = await client.dio.post(
    '/file/createLink',
    data: formData,
    );


    if (response.statusCode == 200) {
    return MediaCreatedmodel.fromJson(response.data);
    } else {
    final errorMessage = response.data['message'] ?? 'Failed to upload media';
    throw errorMessage;
    }
    } catch (e) {
    throw 'Failed to upload files: $e';
    }
  }
}
