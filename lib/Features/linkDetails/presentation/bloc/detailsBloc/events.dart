

abstract class DetailsEvent{}

class GetMediaDetails extends DetailsEvent{
  final String id ;
  GetMediaDetails({
    required this.id
  });
}