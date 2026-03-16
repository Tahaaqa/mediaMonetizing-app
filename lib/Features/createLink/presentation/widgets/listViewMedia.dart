import 'package:flutter/material.dart';
import 'package:gallery_media_picker/gallery_media_picker.dart';
import 'dart:ui';
import '../../../../../../../../../core/utils/colors/appColors.dart';

class MediaListView extends StatelessWidget {
  final List<PickedAssetModel> mediaList;
  final Function(int)? onDelete;
  final VoidCallback? onAddMore;

  const MediaListView({
    super.key,
    required this.mediaList,
    this.onDelete,
    this.onAddMore,
  });

  @override
  Widget build(BuildContext context) {
    if (mediaList.isEmpty) {
      return Container();
    }

    final firstMedia = mediaList.first;
    final screenWidth = MediaQuery.of(context).size.width;
    final isVideo = firstMedia.type == PickedAssetType.video;
    final iosBlue = AppColors.primary;

    // Count media types
    final imageCount =
        mediaList.where((m) => m.type == PickedAssetType.image).length;
    final videoCount =
        mediaList.where((m) => m.type == PickedAssetType.video).length;

    return Column(
      children: [
        Container(
          height: screenWidth * 0.9,
          width: MediaQuery.of(context).size.width - 60,
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Media display
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child:
                      isVideo
                          ? Stack(
                            children: [
                              if (firstMedia.thumbnail != null)
                                Image.memory(
                                  firstMedia.thumbnail!,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                ),
                              Center(
                                child: Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.4),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.play_arrow_rounded,
                                    color: Colors.white,
                                    size: 48,
                                  ),
                                ),
                              ),
                            ],
                          )
                          : Image.file(firstMedia.file!, fit: BoxFit.cover),
                ),
              ),

              // Glassmorphic overlay
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.3),
                            Colors.black.withValues(alpha: 0.5),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
              ),

              // Media counter
              Center(
                child: _buildModernCounter(
                  context,
                  count: imageCount + videoCount,
                  iosBlue: iosBlue,
                ),
              ),

              // Delete button
              if (onDelete != null)
                Positioned(
                  top: 12,
                  right: 12,
                  child: GestureDetector(
                    onTap: () => onDelete!(0),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.9),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.close_rounded,
                        color: Colors.black.withValues(alpha: 0.6),
                        size: 20,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),

        // Modern "Add More" button
        if (onAddMore != null)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: _buildModernAddButton(context, onAddMore!, iosBlue),
          ),
      ],
    );
  }

  Widget _buildModernCounter(
    BuildContext context, {
    required int count,
    required Color iosBlue,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.4),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: iosBlue, shape: BoxShape.circle),
            child: const Icon(
              Icons.photo_library_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '$count ${count == 1 ? 'Media' : 'Medias'}',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernAddButton(
    BuildContext context,
    VoidCallback onPressed,
    Color iosBlue,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(25),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                iosBlue.withValues(alpha: 0.15),
                iosBlue.withValues(alpha: 0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: iosBlue.withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.add_photo_alternate_rounded, size: 22, color: iosBlue),
              const SizedBox(width: 10),
              Text(
                'Add More Media',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: iosBlue,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
