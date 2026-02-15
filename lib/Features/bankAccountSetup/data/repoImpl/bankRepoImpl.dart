import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../domain/entity/BankEntity.dart';
import '../../domain/repo/bankingRepo.dart';
import '../remoteDataSource/bankRemoteDataSource.dart';




class BankRepoImpl extends BankingRepo {

  final BankremoteDataSource  remote;
  BankRepoImpl({required this.remote});


  @override
  Future<Either<Failure, BankEntity?>> getBankDetails() async {
    try {
      final bank = await remote.getBank();
      return Right(bank);

    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, BankEntity>> submitBankForm(String number , String? route) async {
    try {
      final bank = await remote.postBank(number, route);
      return Right(bank);

    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

}