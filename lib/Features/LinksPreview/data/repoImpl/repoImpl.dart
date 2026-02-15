import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../domain/repository/linkRepo.dart';
import '../model/linkModel.dart';
import '../remoteDataSource/remoteDataSource.dart';

class fetchLinksImpl extends FectLinks{

  final LinkRemote remote ;
  fetchLinksImpl({required this.remote});


  @override
  Future<Either<Failure, List<LinkModel>>> getLinks() async {
    try {
      final remoteLinks = await remote.getMediaRemote();
      return Right(remoteLinks);

    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

}