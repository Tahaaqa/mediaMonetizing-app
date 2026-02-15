import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../domain/Entity/linkDetEntity.dart';
import '../../domain/repo/linkDetRepo.dart';
import '../remoteDataSource/remoteDataSource.dart';





class linkDetRepoImpl extends linkDetRepo {

  final remoteDataSource remote;
  linkDetRepoImpl({required this.remote});

  @override
  Future<Either<Failure, bool>> expireLink(String id) async{
      try {
        final remoteExpiry = await remote.expire(id);
        return Right(remoteExpiry);

      } catch (e) {
        return Left(Failure(e.toString()));
      }
  }

  @override
  Future<Either<Failure, LinkDetEntity>> getData(String id) async {
    try {
      final remoteDetails = await remote.getDetails(id);
      return Right(remoteDetails);

    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

}