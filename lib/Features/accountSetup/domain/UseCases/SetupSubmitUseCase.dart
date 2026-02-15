import 'package:dartz/dartz.dart';
import '../../../../core/utils/error/Failure.dart';
import '../../../../core/utils/useCaseModel/useCaseModel.dart';
import '../Repository/SetupRepository.dart';
import '../entity/SetupEntity.dart';


class SetupUseCase implements UseCase<SetupEntity, SetupParams> {
  final SetupRepository repository;

  SetupUseCase(this.repository);

  @override
  Future<Either<Failure, SetupEntity>> call(SetupParams params) {
    return repository.submitSetup(
      params.country  ,
      params.currency,
      params.firstName,
      params.lastName,
      params.postCode,
      params.street,
      params.city,
      params.dob,
      params.mob,
      params.yob,
    );
  }
}

class SetupParams {
  final String country  ;
  final String currency;
  final String firstName;
  final String lastName;
  final String postCode;
  final String street;
  final String city ;
  final int dob;
  final int mob;
  final int yob;

  SetupParams({
    required this.country,
    required this.currency,
    required this.firstName,
    required this.lastName,
    required this.postCode,
    required this.street,
    required this.city,
    required this.dob,
    required this.mob,
    required this.yob,
  });
}
