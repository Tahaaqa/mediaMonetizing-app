import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../../../core/utils/useCaseModel/useCaseModel.dart';
import '../entity/BankEntity.dart';
import '../repo/bankingRepo.dart';


class BankSubmitUseCase extends UseCase<BankEntity ,BankParams > {
  final BankingRepo bankingRepo;
  BankSubmitUseCase(this.bankingRepo);

  @override
  Future<Either<Failure, BankEntity >> call(BankParams x) async {
    return await bankingRepo.submitBankForm(x.number , x.route);
  }


}


class BankParams {
  final String number  ;
  final String? route;


  BankParams({
    required this.number,
     this.route,

  });
}