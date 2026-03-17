

class LinkEntity {

  final String id  ;
  final int views;
  final int sales;
  final int numberOfMedia;
  final String createdAt;
  final String image;
  final String? thumbnailsPath ;
  final String dataType;
  final bool expired;
  final String status;

  LinkEntity({
    required this.id,
    required this.views,
    required this.sales,
    required this.numberOfMedia,
    required this.createdAt,
    required this.image,
    this.thumbnailsPath,
    required this.dataType,
    required this.expired,
    this.status = 'draft',
  });

}