abstract class LoginState {}

class AuthInitial extends LoginState {}

class AuthLoading extends LoginState {}

class AuthLoggedInWithSetup extends LoginState {}

class AuthLoggedInWithNoSetup extends LoginState {}

class AuthError extends LoginState {
  final String message;
  AuthError(this.message);
}

/// Emitted after registration — navigate to OTP screen
class OtpSentState extends LoginState {
  final String email;
  OtpSentState(this.email);
}

/// Emitted while verifying OTP
class OtpVerifyingState extends LoginState {}

/// Emitted after a successful resend
class OtpResentState extends LoginState {
  final String email;
  OtpResentState(this.email);
}
