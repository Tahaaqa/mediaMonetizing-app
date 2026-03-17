import '../../domain/entity/MediaCreatedEntity.dart';

class MediaCreatedmodel extends MediaCreatedEntity {
  MediaCreatedmodel({
    required super.message,
    required super.success,
    required super.url,
    super.ThumbnailPath,
    super.firstThumbnail,
    required super.date,
    required super.dataType,
    required super.price,
    super.status,
  });

  factory MediaCreatedmodel.fromJson(Map<String, dynamic> json) {
    return MediaCreatedmodel(
      message: json['message'],
      success: json['success'],
      url: json['url'],
      ThumbnailPath: json['ThumbnailPath'],
      firstThumbnail: json['firstThumbnail'],
      date: json["date"],
      dataType: json["dataType"],
      price: double.parse(json["price"]['\$numberDecimal']),
      status: json["productStatus"] ?? 'draft',
    );
  }
}
