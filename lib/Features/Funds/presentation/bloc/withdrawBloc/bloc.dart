import 'package:Admez/Features/Funds/presentation/bloc/withdrawBloc/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/useCases/requestPayoutUseCase.dart';
import 'events.dart';

class WithdrawBloc extends Bloc<WithdrawEvents ,Withdrawtates> {
  final WithdrawUseCase withdrawsUseCase;
  WithdrawBloc(this.withdrawsUseCase):super(WithdrawInitial()){
    on<RequestWithdrawEvent>(withdrawEventFired);
  }

  Future<void> withdrawEventFired ( RequestWithdrawEvent event  , Emitter<Withdrawtates> emit) async {
    try {

      emit(WithdrawLoading());
      final withdraw = await withdrawsUseCase(null);
      withdraw.fold(
            (left)
        {
          emit(WithdrawFailed(left.message));
        },
            (right)
        {
          emit(WithdrawSuccess( pyout: right ));
        },
      );
    }
    catch(e){
      emit(WithdrawFailed("Failed fetching your Funds !"));
    }
  }


}