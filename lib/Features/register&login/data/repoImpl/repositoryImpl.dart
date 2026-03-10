import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../domain/repository/repository.dart';
import '../model/TokenModel.dart';
import '../remoteData/remoteDataSource.dart';

class loginRepoImpl extends LoginRepository {
  final AuthRemoteDataSource repo;

  loginRepoImpl({required this.repo});

  @override
  Future<Either<Failure, tokenModel>> login(String email, String password) async {
    try {
      final remoteUser = await repo.login(email, password);
      return Right(remoteUser);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> register(String email, String password) async {
    try {
      await repo.register(email, password);
      return const Right(null);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, tokenModel>> verifyOtp(String email, String otp) async {
    try {
      final result = await repo.verifyOtp(email, otp);
      return Right(result);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> resendOtp(String email) async {
    try {
      await repo.resendOtp(email);
      return const Right(null);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }
}