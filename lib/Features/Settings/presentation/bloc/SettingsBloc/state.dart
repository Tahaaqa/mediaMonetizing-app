import '../../../domain/entity/settingsEntity.dart';

abstract class SettingsState {}

class SettingsInitial extends SettingsState {}


//
class SettingsSuccess extends SettingsState {
  final SettingsEntity settings;
  SettingsSuccess({required this.settings});
}

class SettingsFailed extends SettingsState {
  final String message;
  SettingsFailed(this.message);
}

//
class SettingsLoading extends SettingsState {}



