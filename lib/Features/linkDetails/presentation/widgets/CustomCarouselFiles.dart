import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/textStyles/textStyles.dart';

class CustomCarouselFiles extends StatelessWidget {
  final List<String> fileExtensions;
  final String price;
  final String dateString;
  final bool isActive;

  CustomCarouselFiles({
    super.key,
    required this.fileExtensions,
    required this.price,
    required this.dateString,
    required this.isActive,
  });

  String _formatDate(String dateString) {
    try {
      final DateTime date = DateTime.parse(dateString);
      return DateFormat('MMM dd, yyyy').format(date);
    } catch (e) {
      return dateString; // Return original if parsing fails
    }
  }

  Map<String, dynamic> _getFileTypeData(String extension) {
    // Default values
    IconData icon = Icons.insert_drive_file;
    Color color = AppColors.mainBlue;
    Color textColor = Colors.white;

    final ext = extension.toLowerCase();

    if (ext == 'jpg' || ext == 'jpeg' || ext == 'png' || ext == 'gif' || ext == 'bmp' || ext == 'webp') {
      icon = Icons.image;
      color = Colors.amber.shade700;
    } else if (ext == 'mp3' || ext == 'wav' || ext == 'aac' || ext == 'ogg' || ext == 'flac') {
      icon = Icons.music_note;
      color = Colors.purple.shade700;
    } else if (ext == 'mp4' || ext == 'mov' || ext == 'avi' || ext == 'mkv' || ext == 'webm') {
      icon = Icons.videocam;
      color = Colors.red.shade700;
    } else if (ext == 'pdf') {
      icon = Icons.picture_as_pdf;
      color = Colors.red.shade800;
    } else if (ext == 'zip' || ext == 'rar' || ext == '7z' || ext == 'tar' || ext == 'gz') {
      icon = Icons.folder_zip;
      color = Colors.orange.shade700;
    } else if (ext == 'txt' || ext == 'doc' || ext == 'docx' || ext == 'rtf') {
      icon = Icons.description;
      color = Colors.blue.shade700;
    } else if (ext == 'xls' || ext == 'xlsx' || ext == 'csv') {
      icon = Icons.table_chart;
      color = Colors.green.shade700;
    } else if (ext == 'ppt' || ext == 'pptx') {
      icon = Icons.slideshow;
      color = Colors.orange.shade800;
    } else if (ext == 'html' || ext == 'htm' || ext == 'xml' || ext == 'json') {
      icon = Icons.code;
      color = Colors.purple.shade800;
    } else if (ext == 'exe' || ext == 'dmg' || ext == 'apk' || ext == 'msi') {
      icon = Icons.settings_applications;
      color = Colors.grey.shade700;
      textColor = Colors.grey.shade100;
    }

    return {
      'icon': icon,
      'color': color,
      'textColor': textColor,
      'extension': extension.toUpperCase(),
    };
  }

  @override
  Widget build(BuildContext context) {
    // Create a new list with the data container as first item
    List<Widget> carouselItems = [];

    // Add data container as first item
    carouselItems.add(
      Builder(
        builder: (BuildContext context) {
          return Container(
            width: MediaQuery.of(context).size.width,
            height: 150,
            margin: const EdgeInsets.symmetric(horizontal: 5.0),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(15.0),
              border: Border.all(color: Colors.grey[300]!, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Price',
                        style: AppTextStyles.blackBoldTxtLink.copyWith(
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        price,
                        style: AppTextStyles.blackRegularText.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Status',
                        style: AppTextStyles.blackBoldTxtLink.copyWith(
                          fontSize: 16,
                          color : Colors.black,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color:  !isActive ? AppColors.primary.withOpacity(.1) : Colors.red[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          !isActive ? 'Active' : 'Inactive' ,
                          style: AppTextStyles.blackRegularText.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color:  !isActive ? AppColors.primary : Colors.red[800],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Date Created',
                        style : AppTextStyles.blackBoldTxtLink.copyWith(
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        _formatDate(dateString),
                        style: AppTextStyles.blackRegularText.copyWith(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );

    // Add file extension items
    carouselItems.addAll(fileExtensions.map((extension) {
      final fileData = _getFileTypeData(extension);
      final icon = fileData['icon'];
      final color = fileData['color'];
      final textColor = fileData['textColor'];
      final displayExtension = fileData['extension'];

      return Builder(
        builder: (BuildContext context) {
          return Container(
            width: MediaQuery.of(context).size.width,
            margin: const EdgeInsets.symmetric(horizontal: 5.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.0),
              color: Colors.transparent,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15.0),
                border: Border.all(color: Colors.grey[300]!, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // File icon with colored background
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icon,
                      size: 30,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // File extension text
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      displayExtension,
                      style: TextStyle(
                        color: color,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    }).toList());

    return CarouselSlider(
      options: CarouselOptions(
        height: 200.0,
        viewportFraction: 0.7,
        aspectRatio: 16/9,
        autoPlay: false,
        enableInfiniteScroll: false,
        initialPage: 0, // Start with the data container
      ),
      items: carouselItems,
    );
  }
}