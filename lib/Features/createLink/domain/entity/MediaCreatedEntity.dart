class MediaCreatedEntity {
  final String message;
  final bool success;
  final String url;
  final String? ThumbnailPath;       // Nullable
  final String? firstThumbnail;       // Nullable
  final String date;                  // Non-nullable
  final String dataType;              // Non-nullable
  final double price;
  final String status;                // 'draft' | 'live'

  MediaCreatedEntity({
    required this.message,
    required this.success,
    required this.url,
    this.ThumbnailPath,              // Optional (nullable)
    this.firstThumbnail,             // Optional (nullable)
    required this.date,              // Required (non-nullable)
    required this.dataType,          // Required (non-nullable)
    required this.price,
    this.status = 'draft',
  });
}