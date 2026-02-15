import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../domain/Entity/FundsEntity.dart';
import '../../domain/Entity/payoutEntity.dart';
import '../../domain/repo/repoFunds.dart';
import '../fundsRemote/fundsRemote.dart';




class FundsRepoImpl extends FundsRepo {
  final fundsRemoteDataSource remote;
  FundsRepoImpl({
    required this.remote
});

  @override
  Future<Either<Failure, FundsEntity>> getFundsData() async {
    try {

      final funds = await remote.fetchFundsData();
      return Right(funds);

    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Payout>> requestPayout() async {
    try {

      final withdraw = await remote.requestWithdrw();
      return Right(withdraw);

    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

}