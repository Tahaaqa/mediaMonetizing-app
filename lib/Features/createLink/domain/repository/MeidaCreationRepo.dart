import 'package:dartz/dartz.dart';
import 'package:file_picker/file_picker.dart';
import 'package:gallery_media_picker/gallery_media_picker.dart';
import '../../../../core/utils/error/Failure.dart';
import '../entity/MediaCreatedEntity.dart';

abstract class MediaCreationRepository {

    Future<Either<Failure, MediaCreatedEntity>> createMedia (List<PickedAssetModel> filePaths , double price);
    Future<Either<Failure, MediaCreatedEntity>> createFile (List<PlatformFile> filePaths , double price);
}