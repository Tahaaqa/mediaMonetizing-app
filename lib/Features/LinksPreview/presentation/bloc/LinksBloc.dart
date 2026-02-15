import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/useCase/getLinksUseCase.dart';
import 'LinksEvents.dart';
import 'LinksStates.dart';

class LinksBloc extends Bloc<LinksEvent,LinksState>{

  final GetLinksUseCase linksUseCase;

  LinksBloc(this.linksUseCase):super(LinksInitial()){
    on<LinkLoadEvent>(loadLinks);
  }

  Future<void> loadLinks ( LinkLoadEvent event , Emitter<LinksState> emit ) async {
    try {
      emit(LinksLoading());

      final links = await linksUseCase(params());

      links.fold(
            (left)
        {
          emit(LinksFailed(left.message));
        },
            (right)
        {
            emit(LinksLoaded(links: right));
        },
      );
    }
    catch(e){
      emit(LinksFailed("Failed loading your Media !"));
    }
  }

}