import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../Entity/FundsEntity.dart';
import '../Entity/payoutEntity.dart';



abstract class FundsRepo {

  Future<Either<Failure,Payout>> requestPayout();
  Future<Either<Failure,FundsEntity>> getFundsData();

}