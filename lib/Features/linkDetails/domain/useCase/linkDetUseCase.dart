import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../../../core/utils/useCaseModel/useCaseModel.dart';
import '../Entity/linkDetEntity.dart';
import '../repo/linkDetRepo.dart';


class linkDetUseCase extends UseCase<LinkDetEntity ,String> {
  final linkDetRepo detailsRepo;
  linkDetUseCase(this.detailsRepo);

  @override
  Future<Either<Failure, LinkDetEntity>> call(String x) async {
     return await detailsRepo.getData(x);
  }


}