import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../Entity/linkDetEntity.dart';



abstract class linkDetRepo {

  Future<Either<Failure,LinkDetEntity>> getData (String id);
  Future<Either<Failure , bool>> expireLink (String id ); 

}