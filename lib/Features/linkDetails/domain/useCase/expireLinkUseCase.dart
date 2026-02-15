import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../../../core/utils/useCaseModel/useCaseModel.dart';
import '../repo/linkDetRepo.dart';

class linkExpiryUseCase extends UseCase<bool ,String> {
  final linkDetRepo detailsRepo;
  linkExpiryUseCase(this.detailsRepo);

  @override
  Future<Either<Failure, bool>> call(String x) async {
    return await detailsRepo.expireLink(x);
  }


}