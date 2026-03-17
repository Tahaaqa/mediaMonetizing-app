


class LinkDetEntity {
  final String id ;
  final List<String> content ;
  final int views ;
  final int sales ;
  final double price;
  final String url ;
  final String createDate;
  final String dataType;
  final bool expiry ;
  final String? imagesPath;
  final String status;

  LinkDetEntity({
    required this.id,
    required this.content,
    required this.views,
    required this.sales ,
    required this.price,
    required this.url,
    required this.createDate,
    required this.dataType,
    required this.expiry,
    this.imagesPath,
    this.status = 'draft',
});


}