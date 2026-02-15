import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../entity/BankEntity.dart';


abstract class BankingRepo {

  Future<Either<Failure,BankEntity?>> getBankDetails ();
  Future<Either<Failure,BankEntity>> submitBankForm (String number , String? route);

}