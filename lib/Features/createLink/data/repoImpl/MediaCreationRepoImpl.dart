import 'package:dartz/dartz.dart';
import 'package:file_picker/src/platform_file.dart';
import 'package:gallery_media_picker/gallery_media_picker.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../domain/entity/MediaCreatedEntity.dart';
import '../../domain/repository/MeidaCreationRepo.dart';
import '../model/MediaCreatedmodel.dart';
import '../remoteData/remoteDataSource.dart';

class MediaCreationRepoImpl extends MediaCreationRepository {
  final MediaRemoteDataSource remote;

  MediaCreationRepoImpl({required this.remote});

  @override
  Future<Either<Failure, MediaCreatedmodel>> createMedia(
    List<PickedAssetModel> filePaths,
    double price,
  ) async {
    try {
      final remoteUser = await remote.createMedia(filePaths, price);
      return Right(remoteUser);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MediaCreatedEntity>> createFile(
    List<PlatformFile> filePaths,
    double price,
  ) async {
    try {
      final remoteUser = await remote.createFile(filePaths, price);
      return Right(remoteUser);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }
}
