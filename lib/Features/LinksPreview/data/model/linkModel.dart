import '../../domain/entity/LinkEntity.dart';

class LinkModel extends LinkEntity {
  LinkModel({
    required super.id,
    required super.views,
    required super.sales,
    required super.numberOfMedia,
    required super.createdAt,
    required super.image,
    super.thumbnailsPath,
    required super.dataType,
    required super.expired,
    super.status,
  });

  factory LinkModel.fromJson(Map<String, dynamic> json) {
    final thumbnails =
        (json["thumbnailsUrl"] as List?)?.cast<dynamic>() ??
        (json["thumbnailsNames"] as List?)?.cast<dynamic>() ?? const [];
    final image =
        thumbnails.isNotEmpty ? thumbnails.first?.toString() ?? '' : '';

    return LinkModel(
      id: json["_id"],
      views: (json["views"] ?? 0) as int,
      sales: (json["sales"] ?? json["purchases"] ?? 0) as int,
      numberOfMedia:
          (json["NumberOfMedia"] ?? json["numberOfMedia"] ?? 0) as int,
      createdAt: (json["createdAt"] ?? '').toString(),
      image: image,
      thumbnailsPath: json["ThumbnailsPath"] as String?,
      dataType: (json["DataType"] ?? '').toString(),
      expired: (json["expired"] ?? false) as bool,
      status: (json["status"] ?? 'draft').toString(),
    );
  }
}
