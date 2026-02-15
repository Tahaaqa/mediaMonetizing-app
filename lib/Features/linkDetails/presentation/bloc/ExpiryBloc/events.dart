

abstract class ExpiryEvent{}

class expireLink extends ExpiryEvent{
  final String id ;
  expireLink({
    required this.id
  });
}