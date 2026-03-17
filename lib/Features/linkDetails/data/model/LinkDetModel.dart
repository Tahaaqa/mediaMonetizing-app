import '../../domain/Entity/linkDetEntity.dart';

class linkDetModel extends LinkDetEntity {
  @override
  final String id;
  @override
  final List<String> content;
  @override
  final int views;
  @override
  final int sales;
  @override
  final double price;
  @override
  final String url;
  @override
  final String createDate;
  @override
  final bool expiry;
  @override
  final String dataType;
  @override
  final String? imagesPath;
  @override
  final String status;

  linkDetModel({
    required this.id,
    required this.content,
    required this.views,
    required this.sales,
    required this.price,
    required this.url,
    required this.createDate,
    required this.expiry,
    required this.dataType,
    this.imagesPath,
    this.status = 'draft',
  }) : super(
         id: id,
         content: content,
         views: views,
         sales: sales,
         price: price,
         url: url,
         createDate: createDate,
         expiry: expiry,
         imagesPath: imagesPath,
         dataType: dataType,
         status: status,
       );

  factory linkDetModel.fromJson(Map<String, dynamic> json) {
    return linkDetModel(
      id: json['_id'],
      content: List<String>.from(json['thumbnailsUrl'] ?? json['thumbnailsNames'] ?? []),
      views: json["views"],
      sales: json["sales"],
      price: double.parse(json['priceSet']['\$numberDecimal']),
      url: json["mediaUrl"],
      createDate: json["createdAt"].split("T")[0],
      expiry: json["expired"],
      dataType: json["DataType"],
      imagesPath: json["ThumbnailsPath"],
      status: (json["status"] ?? 'draft').toString(),
    );
  }
}
