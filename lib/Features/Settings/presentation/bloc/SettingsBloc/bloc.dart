import 'package:Lumio/Features/Settings/presentation/bloc/SettingsBloc/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/useCase/settingsUseCase.dart';
import 'events.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final SettingsUseCase settingsUseCase;

  SettingsBloc(this.settingsUseCase) : super(SettingsInitial()) {
    on<SettingsFetch>(loadSettings);
  }

  Future<void> loadSettings(SettingsFetch event, Emitter<SettingsState> emit) async {
    try {
      emit(SettingsLoading());

      final settings = await settingsUseCase.call(null);

      settings.fold(
            (left) {
          emit(SettingsFailed(left.message));
        },
            (right) {
          emit(SettingsSuccess(settings: right));
        },
      );
    } catch (e) {
      emit(SettingsFailed("Failed loading your Media!"));
    }
  }
}