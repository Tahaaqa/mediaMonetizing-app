
import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../entity/LinkEntity.dart';

abstract class FectLinks {
    Future<Either<Failure,List<LinkEntity>>> getLinks ();
}