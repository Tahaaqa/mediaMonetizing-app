import 'package:dartz/dartz.dart';
import 'package:file_picker/file_picker.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../../../core/utils/useCaseModel/useCaseModel.dart';
import '../entity/MediaCreatedEntity.dart';
import '../repository/MeidaCreationRepo.dart';

class UploadFilesUseCase extends UseCase<MediaCreatedEntity,FileCreationParams>{
  final MediaCreationRepository repository;

  UploadFilesUseCase(this.repository);


  @override
  Future<Either<Failure, MediaCreatedEntity>> call(FileCreationParams) async {
    return await repository.createFile(FileCreationParams.paths ,FileCreationParams.price );
  }
}


class FileCreationParams {
  final List<PlatformFile> paths;
  final double price;

  FileCreationParams({
    required this.paths,
    required this.price
  });


}