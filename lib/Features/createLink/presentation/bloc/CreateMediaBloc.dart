import 'package:Admez/Features/createLink/presentation/bloc/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/useCases/FileCreationUseCase.dart';
import '../../domain/useCases/MediaCreationUseCase.dart';
import 'events.dart';

class MediaCreationBloc extends Bloc<MediaEvent , MediaState> {
  final UploadMediasUseCase mediaUseCase;
  final UploadFilesUseCase filesUseCase;

  MediaCreationBloc(this.mediaUseCase , this.filesUseCase):super(MediaInitial()){
    on<MediaCreateAction>(createMedia);
    on<FileCreateAction>(createFiles);
  }

  Future<void> createMedia (MediaCreateAction event, Emitter<MediaState> emit) async {
    try {
      emit(MediaLoading());
      final mediaLink = await mediaUseCase(MediaCreationParams(paths: event.paths , price: event.price));

      mediaLink.fold(
            (left) {
            emit(MediaFailed(left.message));
        },
            (right)  {
          if (right.success == true) {
            emit(MediaCreated(state: right));
          }
        },
      );
    }
    catch(e){
      emit(MediaFailed(e.toString()));
    }
  }

  Future<void> createFiles (FileCreateAction event, Emitter<MediaState> emit) async {
    try {
      emit(MediaLoading());
      final fileLink = await filesUseCase(FileCreationParams(paths: event.paths , price: event.price));

      fileLink.fold(
            (left) {
          emit(MediaFailed(left.message));
        },
            (right)  {
          if (right.success == true) {
            emit(MediaCreated(state: right));
          }
        },
      );
    }
    catch(e){
      emit(MediaFailed(e.toString()));
    }
  }
}
