import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../../../core/utils/useCaseModel/useCaseModel.dart';
import '../entity/BankEntity.dart';
import '../repo/bankingRepo.dart';


class BankDetailsUseCase extends UseCase<BankEntity? ,String?> {
  final BankingRepo bankingRepo;
  BankDetailsUseCase(this.bankingRepo);

  @override
  Future<Either<Failure, BankEntity?>> call(x) async {
    return await bankingRepo.getBankDetails();
  }


}