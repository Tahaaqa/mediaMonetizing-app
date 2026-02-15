

import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../../../core/utils/useCaseModel/useCaseModel.dart';
import '../entity/LinkEntity.dart';
import '../repository/linkRepo.dart';

class GetLinksUseCase extends UseCase<List<LinkEntity>,params> {
  final FectLinks repo;
  GetLinksUseCase(this.repo);

  @override
  Future<Either<Failure, List<LinkEntity>>> call(params) async {
    return await repo.getLinks();
  }

}


class params {
}