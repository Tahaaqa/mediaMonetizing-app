import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../entity/settingsEntity.dart';



abstract class SettingsRepo {

  Future<Either<Failure,SettingsEntity>> getSettingsRepo ();

}