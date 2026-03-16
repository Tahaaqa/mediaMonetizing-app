import 'package:Lumio/Features/accountSetup/presentation/bloc/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/FCM/NotificationsInit.dart';
import '../../domain/UseCases/SetupSubmitUseCase.dart';
import 'events.dart';


class SetupBloc extends Bloc<SetupEvent, setupState> {
  final SetupUseCase stpUseCase;


  SetupBloc(this.stpUseCase) : super(SetupInitial()) {
    on<SetupSubmitedEvent>(submitedSetupForm);
  }

  Future<void> submitedSetupForm(SetupSubmitedEvent event, Emitter<setupState> emit) async {

      try {
        emit(SetupLoading());

        final set = await stpUseCase(
            SetupParams(
                country: event.country,
                currency: event.currency,
                firstName: event.firstName,
                lastName: event.lastName,
                postCode: event.postCode,
                street: event.street,
                city : event.city,
                dob: event.dob,
                mob: event.mob,
                yob: event.yob
            )
        );

        await set.fold(
              (left) {
            emit(SetupError(left.message));
          },
              (right) async {
                await FCMHandler.initialize();
              emit(SetupSuccess());
          },
        );
      }
      catch(e) {
        emit(SetupError("Failed setting your account up !"));
      }
  }





}
