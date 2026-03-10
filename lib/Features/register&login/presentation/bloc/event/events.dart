abstract class AuthEvent {}

class AuthLoginEvent extends AuthEvent {
  final String email;
  final String password;
  AuthLoginEvent({required this.email, required this.password});
}

class AuthRegisterEvent extends AuthEvent {
  final String email;
  final String password;
  AuthRegisterEvent({required this.email, required this.password});
}

class AuthVerifyOtpEvent extends AuthEvent {
  final String email;
  final String otp;
  AuthVerifyOtpEvent({required this.email, required this.otp});
}

class AuthResendOtpEvent extends AuthEvent {
  final String email;
  AuthResendOtpEvent({required this.email});
}