import '../../domain/entity/LinkEntity.dart';

abstract class LinksState {}

class LinksInitial extends LinksState {}


//
class LinksLoaded extends LinksState {
  final List<LinkEntity> links;
  LinksLoaded({
    required this.links,
  });
}


//
class LinksLoading extends LinksState {}


//
class LinksFailed extends LinksState {
  final String message;
  LinksFailed(this.message);
}
