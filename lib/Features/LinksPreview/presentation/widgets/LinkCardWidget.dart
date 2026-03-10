import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/consts/Strings.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../linkDetails/presentation/screen/LinkDetailScreen.dart';
import '../../domain/entity/LinkEntity.dart';

class Linkcardwidget extends StatelessWidget {
  final LinkEntity link;

  const Linkcardwidget({
    required this.link,
    super.key,
  });

  String _formatDate(BuildContext context, String dateString) {
    try {
      final date = DateTime.parse(dateString).toLocal();
      final locale = Localizations.localeOf(context).toString();
      return DateFormat('MMM d', locale).format(date);
    } catch (e) {
      return dateString.split('T')[0].replaceAll("-", "/");
    }
  }

  String _formatNumber(int number) {
    if (number == 0) return '0';
    if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(number % 1000 == 0 ? 0 : 1)}k';
    }
    return number.toString();
  }

  @override
  Widget build(BuildContext context) {
    final isMedia = link.dataType == "media";
    final isExpired = link.expired;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => LinksDetailsScreen(id: link.id)),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with icon and date
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: isMedia ? AppColors.accentBlue.withOpacity(0.1) : AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          isMedia ? Icons.perm_media_outlined : Icons.folder_outlined,
                          size: 20,
                          color: isMedia ? AppColors.accentBlue : AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isMedia ? "Media Collection" : "File Bundle",
                              style: AppTextStyles.bodyText1.copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.darkBlue,
                                letterSpacing: 0.2,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _formatDate(context, link.createdAt),
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey.shade500,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isExpired)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.error.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            "Expired",
                            style: TextStyle(
                              fontSize: 10,
                              color: AppColors.error,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Preview and stats row
                  Row(
                    children: [
                      // Preview container
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.06),
                              blurRadius: 10,
                              offset: const Offset(-1, 1),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: isMedia
                              ? CachedNetworkImage(
                            imageUrl: link.image.startsWith('http')
                                ? link.image
                                : "${Const_Strings.aws_base_url}/${link.thumbnailsPath!}/${link.image}",
                            placeholder: (context, url) => Container(
                              color: Colors.grey.shade100,
                              child: Center(
                                child: SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 1.5,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.grey.shade400),
                                  ),
                                ),
                              ),
                            ),
                            errorWidget: (context, url, error) => Container(
                              color: Colors.grey.shade100,
                              child: Center(
                                child: Icon(
                                  Icons.photo_library_outlined,
                                  size: 20,
                                  color: Colors.grey.shade400,
                                ),
                              ),
                            ),
                            fit: BoxFit.cover,
                          )
                              : Center(
                            child: Icon(
                              Icons.insert_drive_file_outlined,
                              size: 24,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      // Stats in a compact layout
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _buildStatItem(
                                icon: Icons.visibility_outlined,
                                value: _formatNumber(link.views),
                                color: AppColors.textPrimary,
                              ),
                              Container(width: 1, height: 24, color: Colors.grey.shade200),
                              _buildStatItem(
                                icon: Icons.shopping_bag_outlined,
                                value: _formatNumber(link.sales),
                                color: AppColors.textPrimary,
                              ),
                              Container(width: 1, height: 24, color: Colors.grey.shade200),
                              _buildStatItem(
                                icon: Icons.layers_outlined,
                                value: _formatNumber(link.numberOfMedia),
                                color: AppColors.textPrimary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Footer with secure badge
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (isMedia)
                        Row(
                          children: [
                            Icon(
                              Icons.lock_outline_rounded,
                              size: 14,
                              color: AppColors.accentBlue,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              "Secure content",
                              style: AppTextStyles.caption.copyWith(
                                fontSize: 11,
                                color: AppColors.accentBlue,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        )
                      else
                        const SizedBox(),

                      Text(
                        "Tap to view details",
                        style: AppTextStyles.caption.copyWith(
                          fontSize: 11,
                          color: AppColors.primary.withOpacity(0.7),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem({required IconData icon, required String value, required Color color}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 14,
          color: color,
        ),
        const SizedBox(height: 4),
        Text(
          value == "0" ? "---" : value,
          style: AppTextStyles.AvailableBalance.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade800,
          ),
        ),
      ],
    );
  }
}