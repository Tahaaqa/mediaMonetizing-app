import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../entity/SetupEntity.dart';


abstract class SetupRepository {
  Future<Either<Failure,SetupEntity>> submitSetup (
   String country  ,
   String currency,
   String firstName,
   String lastName,
   String postCode,
   String street,
   String city ,
   int dob,
   int mob,
   int yob,
      );
}