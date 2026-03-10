import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../../../core/utils/useCaseModel/useCaseModel.dart';
import '../entity/TokenEntity.dart';
import '../repository/repository.dart';

// ─── Login ────────────────────────────────────────────────────────────────────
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

// ─── Register ─────────────────────────────────────────────────────────────────
class Register {
  final LoginRepository repository;
  Register(this.repository);

  Future<Either<Failure, void>> call(String email, String password) {
    return repository.register(email, password);
  }
}

// ─── Verify OTP ───────────────────────────────────────────────────────────────
class VerifyOtp {
  final LoginRepository repository;
  VerifyOtp(this.repository);

  Future<Either<Failure, TokenEntity>> call(String email, String otp) {
    return repository.verifyOtp(email, otp);
  }
}

// ─── Resend OTP ───────────────────────────────────────────────────────────────
class ResendOtp {
  final LoginRepository repository;
  ResendOtp(this.repository);

  Future<Either<Failure, void>> call(String email) {
    return repository.resendOtp(email);
  }
}
