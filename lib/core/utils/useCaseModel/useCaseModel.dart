import 'package:dartz/dartz.dart';
import '../error/Failure.dart';

abstract class UseCase <returnType , params > {
  Future<Either<Failure,returnType>> call (params x);
}