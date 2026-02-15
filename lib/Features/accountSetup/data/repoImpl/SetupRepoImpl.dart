import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../domain/Repository/SetupRepository.dart';
import '../../domain/entity/SetupEntity.dart';
import '../remoteDataSource/remoteDataSourceSetup.dart';



class SetupRepoImpl extends SetupRepository {

  final SetupRemoteDataSource remote ;
  SetupRepoImpl({required this.remote});

  @override
  Future<Either<Failure, SetupEntity>> submitSetup(String country, String currency, String firstName, String lastName, String postCode, String street,String city, int dob, int mob, int yob) async {
    try {
      final setupRes = await remote.setup(country, currency, firstName, lastName, postCode, street, city, dob, mob, yob);
      return Right(setupRes);

    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

}