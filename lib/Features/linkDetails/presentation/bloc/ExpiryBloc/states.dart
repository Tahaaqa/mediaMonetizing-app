
abstract class ExpiryState {}

class expiryInitial extends ExpiryState {}

class expiryLoading extends ExpiryState {}


class expiryFailed extends ExpiryState{
  final String message;
  expiryFailed(this.message);
}

class expirySuccess extends ExpiryState {
  final bool expired;
  expirySuccess({
    required this.expired
  });

}