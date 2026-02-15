import 'package:Admez/Features/bankAccountSetup/presentation/bloc/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/useCases/bankDetailsUseCase.dart';
import '../../domain/useCases/postBankDetailsUseCase.dart';
import 'events.dart';




class BankingBloc extends Bloc<BankingEvent ,BankingState> {
  final BankDetailsUseCase fetchUseCase;
  final BankSubmitUseCase postBankUseCase;
  BankingBloc(this.fetchUseCase , this.postBankUseCase):super(BankInitial()){
    on<FetchBankingDetails>(fetchBanking);
    on<SendBankDetails>(sendBankNumber);
  }

  Future<void> fetchBanking ( FetchBankingDetails event  , Emitter<BankingState> emit) async {
    try {

      emit(BankingLoading());
      final bank = await fetchUseCase(null);
      bank.fold(
            (left)
        {
          emit(BankingFailed(left.message));
        },
            (right)
        {
          emit(BankingSuccess(bank : right));
        },
      );
    }
    catch(e){
      emit(BankingFailed("Failed loading your bank details !"));
    }
  }

  Future<void> sendBankNumber ( SendBankDetails event  , Emitter<BankingState> emit) async {
    try {
      emit(BankingLoading());
      final bank = await postBankUseCase(BankParams(number: event.accountNumber, route:  event.routingNumber));
      bank.fold(
            (left)
        {
          emit(BankingFailed(left.message));
        },
            (right)
        {
          emit(BankingSuccess(bank : right));
        },
      );
    }
    catch(e){
      emit(BankingFailed("Failed sending your bank details !"));
    }



  }







}