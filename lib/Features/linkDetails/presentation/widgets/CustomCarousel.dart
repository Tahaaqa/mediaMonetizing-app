import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/consts/Strings.dart';
import '../../../../core/utils/textStyles/textStyles.dart';

class CustomCarousel extends StatelessWidget {
  final List<String> images;
  final String path;
  final String price;
  final String dateString;
  final bool isActive;

  const CustomCarousel({
    super.key,
    required this.images,
    required this.path,
    required this.price,
    required this.dateString,
    required this.isActive,
  });

  String _formatDate(String dateString) {
    try {
      final DateTime date = DateTime.parse(dateString);
      return DateFormat('MMM dd, yyyy').format(date);
    } catch (e) {
      return dateString;
    }
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> carouselItems = [];

    // ============ DATA CARD ============
    carouselItems.add(
      Builder(
        builder: (BuildContext context) {
          return Container(
            width: 270,
            height: 210,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  spreadRadius: 2,
                  blurRadius: 12,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Price:',
                      style: AppTextStyles.blackBoldTxtLink.copyWith(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      price,
                      style: AppTextStyles.blackRegularText.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                Divider(height: 18, thickness: 0.6, color: Colors.grey[300]),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Status:',
                      style: AppTextStyles.blackBoldTxtLink.copyWith(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color:
                            !isActive
                                ? AppColors.primary.withOpacity(.12)
                                : Colors.red.withOpacity(.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        !isActive ? 'Active' : 'Inactive',
                        style: AppTextStyles.blackRegularText.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color:
                              !isActive ? AppColors.primary : Colors.red[700],
                        ),
                      ),
                    ),
                  ],
                ),
                Divider(height: 18, thickness: 0.6, color: Colors.grey[300]),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Date Created:',
                      style: AppTextStyles.blackBoldTxtLink.copyWith(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      _formatDate(dateString),
                      style: AppTextStyles.blackRegularText.copyWith(
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );

    // ============ IMAGES ============
    carouselItems.addAll(
      images.map((imagePath) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              width: MediaQuery.of(context).size.width,
              height: 210,
              margin: const EdgeInsets.symmetric(horizontal: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    spreadRadius: 1,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(
                  imageUrl: imagePath.startsWith('http') 
                      ? imagePath 
                      : '${Const_Strings.aws_base_url}/$path/$imagePath',
                  placeholder:
                      (context, url) => Container(
                        color: Colors.grey[200],
                        child: const Center(
                          child: SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      ),
                  errorWidget:
                      (context, url, error) => Container(
                        color: Colors.grey[200],
                        child: Center(
                          child: Text(
                            'Image not available',
                            style: TextStyle(
                              color: Colors.grey[700],
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                  fit: BoxFit.cover,
                  fadeInDuration: const Duration(milliseconds: 300),
                ),
              ),
            );
          },
        );
      }).toList(),
    );

    return CarouselSlider(
      options: CarouselOptions(
        height: 220,
        viewportFraction: 0.72,
        aspectRatio: 16 / 9,
        autoPlay: false,
        enableInfiniteScroll: false,
        enlargeCenterPage: true,
        initialPage: 0,
      ),
      items: carouselItems,
    );
  }
}
