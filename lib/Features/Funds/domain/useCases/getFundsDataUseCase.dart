import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../../../core/utils/useCaseModel/useCaseModel.dart';
import '../Entity/FundsEntity.dart';
import '../repo/repoFunds.dart';

class FundsUseCase extends UseCase<FundsEntity ,String?> {
  final FundsRepo fundsRepo;
  FundsUseCase(this.fundsRepo);

  @override
  Future<Either<Failure, FundsEntity>> call(x) async {
    return await fundsRepo.getFundsData();
  }


}