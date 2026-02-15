
abstract class setupState {}

class SetupInitial extends setupState {}



class SetupSuccess extends setupState {
  SetupSuccess();
}

//
class SetupLoading extends setupState {}


//
class SetupError extends setupState {
  final String message;
  SetupError(this.message);
}
