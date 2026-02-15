import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../../../core/utils/useCaseModel/useCaseModel.dart';
import '../Entity/payoutEntity.dart';
import '../repo/repoFunds.dart';

class WithdrawUseCase extends UseCase<Payout ,String?> {
  final FundsRepo fundsRepo;
  WithdrawUseCase(this.fundsRepo);

  @override
  Future<Either<Failure, Payout>> call(x) async {
    return await fundsRepo.requestPayout();
  }


}