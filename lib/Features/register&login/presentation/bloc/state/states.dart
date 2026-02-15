abstract class LoginState {}

class AuthInitial extends LoginState {}


//
class AuthLoggedInWithSetup extends LoginState {
  AuthLoggedInWithSetup();
}

class AuthLoggedInWithNoSetup extends LoginState {
  AuthLoggedInWithNoSetup();
}

//
class AuthLoading extends LoginState {}


//
class AuthError extends LoginState {
  final String message;
  AuthError(this.message);
}
