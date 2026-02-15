import 'package:Admez/Features/linkDetails/presentation/bloc/ExpiryBloc/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/useCase/expireLinkUseCase.dart';
import 'events.dart';




class ExpireBloc extends Bloc<ExpiryEvent ,ExpiryState> {
  final linkExpiryUseCase expireLinkUseCase;
  ExpireBloc(this.expireLinkUseCase):super(expiryInitial()){
    on<expireLink>(mediaExpireEventFired);
  }

  Future<void> mediaExpireEventFired ( expireLink event  , Emitter<ExpiryState> emit) async {
    try {

      emit(expiryLoading());
      final media = await expireLinkUseCase(event.id);
      media.fold(
            (left)
        {
          emit(expiryFailed(left.message));
        },
            (right)
        {

          emit(expirySuccess( expired: right));
        },
      );
    }
    catch(e){
      emit(expiryFailed("Failed expiring your link in catch !"));
    }
  }


}