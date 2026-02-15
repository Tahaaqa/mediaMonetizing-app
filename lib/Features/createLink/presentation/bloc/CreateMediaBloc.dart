import 'package:Admez/Features/createLink/presentation/bloc/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/DioSetup.dart';
import '../../domain/useCases/FileCreationUseCase.dart';
import '../../domain/useCases/MediaCreationUseCase.dart';
import 'events.dart';

class MediaCreationBloc extends Bloc<MediaEvent , MediaState> {
  final UploadMediasUseCase mediaUseCase;
  final UploadFilesUseCase filesUseCase;
  final DioClient client;

  MediaCreationBloc(this.mediaUseCase , this.filesUseCase , this.client):super(MediaInitial()){
    on<MediaCreateAction>(createMedia);
    on<FileCreateAction>(createFiles);
  }

  Future<void> createMedia (MediaCreateAction event, Emitter<MediaState> emit) async {
    try {

      emit(KycChecking());
      final response = await client.dio.get('/isKycDone');

      if (response.statusCode == 200) {

        if (response.data['isRequired'] == false) {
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
        } else {

          emit(NeedKyc());
        }
      }  else {
        emit(NeedKyc());
      }


    }
    catch(e){
      emit(MediaFailed(e.toString()));
    }
  }

  Future<void> createFiles (FileCreateAction event, Emitter<MediaState> emit) async {
    try {

      emit(KycChecking());
      final response = await client.dio.get('/isKycDone');

      if (response.statusCode == 200) {

        if (response.data['isRequired'] == false) {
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
        } else {

          emit(NeedKyc());
        }
      }  else {
        emit(NeedKyc());
      }


    }
    catch(e){
      emit(MediaFailed(e.toString()));
    }
  }
}