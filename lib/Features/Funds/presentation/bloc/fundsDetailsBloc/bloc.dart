import 'package:Lumio/Features/Funds/presentation/bloc/fundsDetailsBloc/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/useCases/getFundsDataUseCase.dart';
import 'event.dart';

class FundsDetailsBloc extends Bloc<FundsEvents ,FundsStates> {
  final FundsUseCase fundsDetailsUseCase;
  FundsDetailsBloc(this.fundsDetailsUseCase):super(FundsInitial()){
    on<GetFundsDetailsEvent>(FundsDetailsEventFired);
  }

  Future<void> FundsDetailsEventFired ( GetFundsDetailsEvent event  , Emitter<FundsStates> emit) async {
    try {

      emit(FundsLoading());
      final funds = await fundsDetailsUseCase(null);
      funds.fold(
            (left)
        {
          emit(FundsFailed(left.message));
        },
            (right)
        {
          emit(FundsSuccess( funds: right ));
        },
      );
    }
    catch(e){
      emit(FundsFailed("Failed fetching your Funds !"));
    }
  }


}