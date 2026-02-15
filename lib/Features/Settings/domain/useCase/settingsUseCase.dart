import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../../../core/utils/useCaseModel/useCaseModel.dart';
import '../SettingRepo/repo.dart';
import '../entity/settingsEntity.dart';

class SettingsUseCase extends UseCase<SettingsEntity ,String?> {
  final SettingsRepo repoSettings;
  SettingsUseCase(this.repoSettings);

  @override
  Future<Either<Failure, SettingsEntity>> call(x) async {
    return await repoSettings.getSettingsRepo();
  }


}