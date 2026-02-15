import '../../domain/entity/MediaCreatedEntity.dart';

abstract class MediaState {}


class MediaInitial extends MediaState {
}

class MediaCreated extends MediaState {
  final MediaCreatedEntity state ;
  MediaCreated({required this.state});
}

class MediaFailed extends MediaState {
  final String message;
  MediaFailed(this.message);
}

class MediaLoading extends MediaState {
  MediaLoading();
}

class NeedKyc extends MediaState {
  NeedKyc();
}
class KycChecking extends MediaState {
  KycChecking();
}