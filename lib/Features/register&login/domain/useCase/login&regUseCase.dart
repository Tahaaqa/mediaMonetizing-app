import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../../../core/utils/useCaseModel/useCaseModel.dart';
import '../entity/TokenEntity.dart';
import '../repository/repository.dart';

class Login implements UseCase<TokenEntity, LoginParams> {
  final LoginRepository repository;

  Login(this.repository);

  @override
  Future<Either<Failure, TokenEntity>> call(LoginParams params) {
    return repository.login(params.mail, params.password);
  }
}

class LoginParams {
  final String mail;
  final String password;

  LoginParams({required this.mail, required this.password});
}
