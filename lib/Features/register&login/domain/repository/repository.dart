import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../entity/TokenEntity.dart';

abstract class LoginRepository {
  Future<Either<Failure, TokenEntity>> login(String email, String password);
  Future<Either<Failure, void>> register(String email, String password);
  Future<Either<Failure, TokenEntity>> verifyOtp(String email, String otp);
  Future<Either<Failure, void>> resendOtp(String email);
}