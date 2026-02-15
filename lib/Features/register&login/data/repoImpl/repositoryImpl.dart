import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../domain/repository/repository.dart';
import '../model/TokenModel.dart';
import '../remoteData/remoteDataSource.dart';




class loginRepoImpl extends LoginRepository {

  final AuthRemoteDataSource repo;
  
  loginRepoImpl({
    required this.repo,
  });

  @override
  Future<Either<Failure, tokenModel>> login(String email, String password) async {
        try {
          final remoteUser = await repo.login(email, password);
          return Right(remoteUser);

        } catch (e) {
          return Left(Failure(e.toString()));
        }

  }






}