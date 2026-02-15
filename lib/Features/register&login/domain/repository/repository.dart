import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../entity/TokenEntity.dart';


abstract class LoginRepository {
    Future<Either<Failure,TokenEntity>> login (String email , String password);
}