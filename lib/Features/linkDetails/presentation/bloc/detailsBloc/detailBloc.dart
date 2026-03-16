import 'package:Lumio/Features/linkDetails/presentation/bloc/detailsBloc/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/useCase/linkDetUseCase.dart';
import 'events.dart';




class DetailsBloc extends Bloc<DetailsEvent ,DetailsState> {
  final linkDetUseCase DetailsUseCase;
  DetailsBloc(this.DetailsUseCase):super(DetailsInitial()){
      on<GetMediaDetails>(MediaDetailsEventFired);
  }

  Future<void> MediaDetailsEventFired ( GetMediaDetails event  , Emitter<DetailsState> emit) async {
    try {

      emit(DetailsLoading());
      final media = await DetailsUseCase(event.id);
      media.fold(
            (left)
        {
          emit(DetailsFailed(left.message));
        },
            (right)
        {
          emit(DetailsSuccess( Details: right));
        },
      );
    }
    catch(e){
      emit(DetailsFailed("Failed loading your Media !"));
    }
  }


}