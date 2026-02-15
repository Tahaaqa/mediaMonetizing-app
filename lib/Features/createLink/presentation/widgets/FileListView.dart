import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/textStyles/textStyles.dart';

class FileListView extends StatelessWidget {
  final List<PlatformFile> fileList;
  final Function(int)? onDelete;
  final VoidCallback? onAddMore;

  const FileListView({
    super.key,
    required this.fileList,
    this.onDelete,
    this.onAddMore,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 250,
          width: double.infinity,
          child: Center(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: fileList.asMap().entries.map((entry) {
                  final index = entry.key;
                  final file = entry.value;

                  return Padding(
                    padding: const EdgeInsets.all(5),
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            width: 200,
                            height: 200,
                            color: Colors.grey[200],
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.insert_drive_file,
                                  size: 60,
                                  color: Colors.grey,
                                ),
                                const SizedBox(height: 10),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                  child: Text(
                                    file.name.length > 20
                                        ? '${file.name.substring(0, 15)}...${_getFileExtension(file.name)}'
                                        : file.name,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 10,
                          left: 10,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.7),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              _getFileExtension(file.name),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 5,
                          right: 5,
                          child: GestureDetector(
                            onTap: () => onDelete?.call(index),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.5),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
        if (onAddMore != null)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                backgroundColor: AppColors.mainBlue.withOpacity(.1),
                side: BorderSide(
                  color: Colors.white,
                  width: 0,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 8,
                ),
                elevation: 0,
              ),
              onPressed: onAddMore,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.add,
                    size: 22,
                    color: AppColors.mainBlue,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Update Selection',
                    style: AppTextStyles.blackRegularTitle.copyWith(
                      fontSize: 16,
                      letterSpacing: 0,
                      color: AppColors.mainBlue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  String _getFileExtension(String fileName) {
    final dotIndex = fileName.lastIndexOf('.');
    if (dotIndex == -1) return 'Unknown';
    return fileName.substring(dotIndex + 1).toUpperCase();
  }
}