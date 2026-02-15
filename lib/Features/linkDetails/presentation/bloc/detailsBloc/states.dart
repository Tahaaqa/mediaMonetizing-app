

import '../../../domain/Entity/linkDetEntity.dart';

abstract class DetailsState {}

class DetailsInitial extends DetailsState {}

class DetailsLoading extends DetailsState {}


class DetailsFailed extends DetailsState{
  final String message;
  DetailsFailed(this.message);
}

class DetailsSuccess extends DetailsState {
  final LinkDetEntity Details;
  DetailsSuccess({
    required this.Details
});

}