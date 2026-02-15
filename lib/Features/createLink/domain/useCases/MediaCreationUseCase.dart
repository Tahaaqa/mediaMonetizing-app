import 'package:dartz/dartz.dart';
import 'package:gallery_media_picker/gallery_media_picker.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../../../core/utils/useCaseModel/useCaseModel.dart';
import '../entity/MediaCreatedEntity.dart';
import '../repository/MeidaCreationRepo.dart';

class UploadMediasUseCase extends UseCase<MediaCreatedEntity,MediaCreationParams>{
  final MediaCreationRepository repository;

  UploadMediasUseCase(this.repository);


  @override
  Future<Either<Failure, MediaCreatedEntity>> call(MediaCreationParams) async {
    return await repository.createMedia(MediaCreationParams.paths ,MediaCreationParams.price );
  }
  }


class MediaCreationParams {
  final List<PickedAssetModel> paths;
  final double price;

  MediaCreationParams({
    required this.paths,
    required this.price
});


}