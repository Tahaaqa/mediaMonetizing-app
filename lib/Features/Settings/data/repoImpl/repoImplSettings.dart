import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../domain/SettingRepo/repo.dart';
import '../../domain/entity/settingsEntity.dart';
import '../remoetDataSource/remoteDataSourceSettings.dart';



class SettingsRepoImpl extends SettingsRepo {
  final remoteDataSourceSettings remote;
  SettingsRepoImpl({
    required this.remote
  });


  @override
  Future<Either<Failure, SettingsEntity>> getSettingsRepo() async{
    try {
      final settings = await remote.getSettings();
      return Right(settings);

    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

}