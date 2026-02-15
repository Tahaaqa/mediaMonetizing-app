
abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthorizedWithSetupComplete extends AuthState {}

class AuthorizedWithSetupNotComplete extends AuthState {}

class NotAuthenticated extends AuthState {}
